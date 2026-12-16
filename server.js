'use strict';

require('dotenv').config();

const fs = require('fs');
const path = require('path');
const express = require('express');
const cors = require('cors');
const compression = require('compression');
const { Pool } = require('pg');

const PORT = Number(process.env.PORT) || 3000;
const POSTGREST_PUBLIC_URL = (process.env.POSTGREST_PUBLIC_URL || 'https://api.serprima.store').replace(/\/+$/, '');
const HTML_PATH = fs.existsSync(path.join(__dirname, 'index.html'))
  ? path.join(__dirname, 'index.html')
  : path.join(__dirname, 'Serprimastore.html');
const INIT_SQL_PATH = path.join(__dirname, 'database', 'init_dokploy_full.sql');

const TABLE_SCHEMAS = {
  shop_settings: {
    conflictKey: 'id',
    columns: new Set(['id', 'settings_data', 'created_at', 'updated_at']),
    jsonColumns: new Set(['settings_data'])
  },
  products: {
    conflictKey: 'id',
    columns: new Set([
      'id', 'title', 'description', 'price', 'original_price', 'category',
      'image', 'images', 'image_url', 'variants', 'variants_data',
      'stock', 'rating', 'sold', 'currency', 'promo_label', 'custom_badge',
      'is_active', 'sort_order', 'created_at', 'updated_at'
    ]),
    jsonColumns: new Set(['images', 'image_url', 'variants_data'])
  },
  orders: {
    conflictKey: 'id',
    columns: new Set([
      'id', 'order_code', 'buyer_name', 'buyer_address', 'gps_location',
      'buyer_lat', 'buyer_lng', 'payment_method', 'payment_proof',
      'expedition', 'items', 'total_price', 'order_currency', 'status',
      'created_at', 'updated_at'
    ]),
    jsonColumns: new Set(['items'])
  }
};

function hasDatabaseConfig() {
  return Boolean(process.env.DATABASE_URL || process.env.PGHOST);
}

function createPool() {
  if (!hasDatabaseConfig()) return null;

  const useSsl = process.env.DATABASE_SSL === 'true' || process.env.PGSSL === 'true';
  const config = process.env.DATABASE_URL
    ? { connectionString: process.env.DATABASE_URL }
    : {
        host: process.env.PGHOST,
        port: Number(process.env.PGPORT) || 5432,
        user: process.env.PGUSER,
        password: process.env.PGPASSWORD,
        database: process.env.PGDATABASE
      };

  if (useSsl) {
    config.ssl = { rejectUnauthorized: false };
  }

  return new Pool(config);
}

const pool = createPool();

async function ensureDatabaseInitialized() {
  if (!pool) return false;

  const { rows } = await pool.query("SELECT to_regclass('public.products') AS tbl");
  if (rows[0] && rows[0].tbl) {
    return true;
  }

  if (process.env.AUTO_INIT_DB === 'false') {
    console.warn('[DB] Tabel belum ada dan AUTO_INIT_DB=false. Lewati inisialisasi otomatis.');
    return false;
  }

  if (!fs.existsSync(INIT_SQL_PATH)) {
    throw new Error(`File inisialisasi database tidak ditemukan: ${INIT_SQL_PATH}`);
  }

  console.log('[DB] Tabel belum ditemukan. Menjalankan database/init_dokploy_full.sql...');
  const sql = fs.readFileSync(INIT_SQL_PATH, 'utf8');
  await pool.query(sql);
  console.log('[DB] Skema & data awal Serprima Store berhasil diinisialisasi.');
  return true;
}

function serializeColumnValue(schema, column, value) {
  if (value === undefined) return null;
  if (value === null) return null;
  if (schema.jsonColumns.has(column)) {
    return typeof value === 'string' ? value : JSON.stringify(value);
  }
  return value;
}

function parseWhereClause(query, schema, startIndex = 1) {
  const conditions = [];
  const values = [];
  let idx = startIndex;

  for (const [key, rawVal] of Object.entries(query)) {
    if (!schema.columns.has(key) || typeof rawVal !== 'string') continue;

    if (rawVal.startsWith('eq.')) {
      conditions.push(`"${key}" = $${idx++}`);
      values.push(rawVal.slice(3));
    } else if (rawVal.startsWith('neq.')) {
      conditions.push(`"${key}" <> $${idx++}`);
      values.push(rawVal.slice(4));
    } else if (rawVal.startsWith('ilike.')) {
      conditions.push(`"${key}"::text ILIKE $${idx++}`);
      values.push(rawVal.slice(6).replace(/\*/g, '%'));
    }
  }

  return { conditions, values, nextIndex: idx };
}

function parseOrderClause(orderParam, schema) {
  if (!orderParam || typeof orderParam !== 'string') return '';
  const parts = orderParam.split(',');
  const clauses = [];

  for (const part of parts) {
    const [col, dir] = part.trim().split('.');
    if (!col || !schema.columns.has(col)) continue;
    const direction = dir && dir.toLowerCase() === 'desc' ? 'DESC' : 'ASC';
    clauses.push(`"${col}" ${direction}`);
  }

  return clauses.length > 0 ? `ORDER BY ${clauses.join(', ')}` : '';
}

function parseSelectColumns(selectParam, schema) {
  if (!selectParam || selectParam.trim() === '*') return '*';
  const requested = selectParam
    .split(',')
    .map((col) => col.trim())
    .filter((col) => schema.columns.has(col));

  return requested.length > 0 ? requested.map((c) => `"${c}"`).join(', ') : '*';
}

function escapeHtmlText(val) {
  return String(val || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

function getRequestOrigin(req) {
  const fwdProto = String(req.headers['x-forwarded-proto'] || '').split(',')[0].trim();
  const proto = fwdProto || req.protocol || 'https';
  const fwdHost = String(req.headers['x-forwarded-host'] || '').split(',')[0].trim();
  const host = fwdHost || req.get('host') || 'www.serprima.store';
  return `${proto}://${host}`;
}

function parseOgImageField(raw) {
  const out = [];
  const pushClean = (val) => {
    if (typeof val !== 'string') return;
    const trimmed = val.trim();
    if (!trimmed) return;
    if (/^(https?:\/\/|data:image\/|\/)/i.test(trimmed) && !out.includes(trimmed)) {
      out.push(trimmed);
    }
  };
  if (Array.isArray(raw)) {
    raw.forEach((entry) => {
      if (typeof entry === 'string') pushClean(entry);
      else if (entry && typeof entry.url === 'string') pushClean(entry.url);
    });
    return out;
  }
  if (typeof raw === 'string') {
    const s = raw.trim();
    if (!s) return out;
    if (s.startsWith('[') || s.startsWith('{')) {
      try {
        const parsed = JSON.parse(s);
        if (Array.isArray(parsed)) return parseOgImageField(parsed);
        if (parsed && Array.isArray(parsed.urls)) return parseOgImageField(parsed.urls);
        if (parsed && typeof parsed.url === 'string') pushClean(parsed.url);
        return out;
      } catch (_) {}
    }
    pushClean(s);
  }
  return out;
}

function extractProductImages(product) {
  if (!product || typeof product !== 'object') return [];
  const combined = [];
  const appendUnique = (list) => {
    list.forEach((item) => {
      if (item && !combined.includes(item)) combined.push(item);
    });
  };
  appendUnique(parseOgImageField(product.images));
  appendUnique(parseOgImageField(product.image_url));
  appendUnique(parseOgImageField(product.image));

  let variants = product.variants_data ?? product.variants;
  if (typeof variants === 'string' && (variants.trim().startsWith('[') || variants.trim().startsWith('{'))) {
    try { variants = JSON.parse(variants); } catch (_) { variants = null; }
  }
  if (Array.isArray(variants)) {
    variants.forEach((v) => {
      if (!v || typeof v !== 'object') return;
      appendUnique(parseOgImageField(v.images));
      appendUnique(parseOgImageField(v.img));
      appendUnique(parseOgImageField(v.image));
    });
  }
  return combined;
}

async function fetchProductForOg(productId) {
  const cleanId = String(productId || '').trim();
  if (!cleanId) return null;

  if (pool) {
    try {
      const sql = `SELECT id, title, description, price, original_price, category, image, images, image_url, variants, variants_data, currency FROM public.products WHERE id::text = $1 LIMIT 1`;
      const { rows } = await pool.query(sql, [cleanId]);
      if (rows && rows[0]) return rows[0];
    } catch (err) {
      console.warn('[OG] Query pool gagal:', err.message);
    }
  }

  try {
    const endpoint = `${POSTGREST_PUBLIC_URL}/rest/v1/products?id=eq.${encodeURIComponent(cleanId)}&select=id,title,description,price,original_price,category,image,images,image_url,variants,variants_data,currency&limit=1`;
    const resp = await fetch(endpoint, {
      method: 'GET',
      headers: { Accept: 'application/json' },
      signal: AbortSignal.timeout(3500)
    });
    if (resp.ok) {
      const rows = await resp.json();
      if (Array.isArray(rows) && rows[0]) return rows[0];
    }
  } catch (err) {
    console.warn('[OG] Fallback PostgREST fetch gagal:', err.message);
  }
  return null;
}

function formatOgPrice(price, currency) {
  const num = parseFloat(price) || 0;
  if (String(currency || '').toUpperCase() === 'IDR') {
    return 'Rp ' + Math.round(num).toLocaleString('id-ID');
  }
  return '$ ' + num.toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}

function resolveOgProductImageUrl(origin, product, requestedIdx) {
  const images = extractProductImages(product);
  if (images.length === 0) return '';
  const idx = Number.isInteger(requestedIdx) && requestedIdx >= 0 && requestedIdx < images.length ? requestedIdx : 0;
  const rawImg = images[idx] || images[0];
  if (!rawImg) return '';
  if (/^https:\/\//i.test(rawImg)) {
    return rawImg;
  }
  const suffix = idx > 0 ? `?img=${idx}` : '';
  return `${origin}/og-image/product/${encodeURIComponent(product.id)}.jpg${suffix}`;
}

function injectProductOgHtml(html, req, product, requestedIdx = 0) {
  if (!product || typeof html !== 'string') return html;
  const origin = getRequestOrigin(req);
  const images = extractProductImages(product);
  const idx = Number.isInteger(requestedIdx) && requestedIdx >= 0 && requestedIdx < images.length ? requestedIdx : 0;
  const ogImg = resolveOgProductImageUrl(origin, product, idx);
  const cleanTitle = String(product.title || 'Serprima Store').trim();
  const cleanDescRaw = String(product.description || '')
    .replace(/\[BADGE:.*?\]\n?/g, '')
    .replace(/\[STOCK:.*?\]\n?/g, '')
    .replace(/\s+/g, ' ')
    .trim();
  const priceLabel = formatOgPrice(product.price, product.currency);
  const cleanDesc = cleanDescRaw ? `${priceLabel} — ${cleanDescRaw.slice(0, 150)}` : `${priceLabel} — ${cleanTitle}`;
  const langParam = typeof req.query.lang === 'string' && req.query.lang.trim() ? `&lang=${encodeURIComponent(req.query.lang.trim())}` : '';
  const imgParam = idx > 0 ? `&img=${idx}` : '';
  const pageUrl = `${origin}/?product=${encodeURIComponent(product.id)}${imgParam}${langParam}`;

  const escTitle = escapeHtmlText(cleanTitle);
  const escFullTitle = escapeHtmlText(`${cleanTitle} - Serprima`);
  const escDesc = escapeHtmlText(cleanDesc);
  const escUrl = escapeHtmlText(pageUrl);
  const escImg = escapeHtmlText(ogImg);

  let out = html
    .replace(/<title>[\s\S]*?<\/title>/i, `<title>${escFullTitle}</title>`)
    .replace(/<meta\s+name=["']description["'][^>]*>/i, `<meta name="description" content="${escDesc}">`)
    .replace(/<meta\s+property=["']og:title["'][^>]*>/i, `<meta property="og:title" content="${escTitle}">`)
    .replace(/<meta\s+property=["']og:description["'][^>]*>/i, `<meta property="og:description" content="${escDesc}">`)
    .replace(/<meta\s+property=["']og:url["'][^>]*>/i, `<meta property="og:url" content="${escUrl}">`)
    .replace(/<meta\s+name=["']twitter:title["'][^>]*>/i, `<meta name="twitter:title" content="${escTitle}">`)
    .replace(/<meta\s+name=["']twitter:description["'][^>]*>/i, `<meta name="twitter:description" content="${escDesc}">`);

  if (ogImg) {
    // Ganti seluruh hint gambar/logo di <head> dengan foto produk agar WhatsApp/Telegram/FB tidak memakai logo toko
    out = out
      .replace(/<link[^>]*rel=["']preload["'][^>]*as=["']image["'][^>]*>/gi, '')
      .replace(/<link[^>]*rel=["']apple-touch-icon["'][^>]*>/gi, '')
      .replace(/<link[^>]*rel=["']image_src["'][^>]*>/gi, '')
      .replace(/<meta\s+property=["']og:(url|image|image:secure_url|image:alt)["'][^>]*>/gi, '')
      .replace(/<meta\s+name=["']twitter:(image|card)["'][^>]*>/gi, '');

    const ogBlock = [
      `<link rel="preload" as="image" href="${escImg}" fetchpriority="high">`,
      `<meta property="og:url" content="${escUrl}">`,
      `<meta property="og:image" content="${escImg}">`,
      `<meta property="og:image:secure_url" content="${escImg}">`,
      `<meta property="og:image:alt" content="${escTitle}">`,
      `<meta name="twitter:card" content="summary_large_image">`,
      `<meta name="twitter:image" content="${escImg}">`,
      `<link rel="image_src" href="${escImg}">`
    ].join('\n    ');

    out = out.replace(/<meta\s+property=["']og:title["'][^>]*>/i, (match) => `${ogBlock}\n    ${match}`);
  }

  return out;
}

function getRenderedHtml() {
  const rawHtml = fs.readFileSync(HTML_PATH, 'utf8');
  const shouldUseLocalPg = pool && process.env.KEEP_EXTERNAL_SUPABASE !== 'true';
  if (!shouldUseLocalPg) return rawHtml;

  return rawHtml
    .replace(
      /const supabaseUrl = ['"][^'"]*['"];/,
      'const supabaseUrl = window.location.origin;'
    )
    .replace(
      /const supabaseKey = ['"][^'"]*['"];/,
      "const supabaseKey = 'dokploy-pg-local';"
    );
}

function createApp() {
  const app = express();
  app.set('trust proxy', true);

  app.use(compression());
  app.use(cors({
    origin: '*',
    methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization', 'apikey', 'Prefer', 'Accept', 'Range', 'x-client-info'],
    exposedHeaders: ['Content-Range']
  }));
  app.use(express.json({ limit: '25mb' }));

  app.get('/og-image/product/:rawId', async (req, res) => {
    try {
      const cleanId = String(req.params.rawId || '').replace(/\.(jpg|jpeg|png|webp|gif)$/i, '').trim();
      const product = await fetchProductForOg(cleanId);
      if (!product) {
        return res.status(404).send('Product not found');
      }
      const images = extractProductImages(product);
      if (images.length === 0) {
        return res.status(404).send('Product image not found');
      }
      const reqIdx = parseInt(req.query.img, 10);
      const selectedImg = images[Number.isInteger(reqIdx) && reqIdx >= 0 && reqIdx < images.length ? reqIdx : 0];

      const base64Match = selectedImg.match(/^data:(image\/[a-zA-Z0-9+.-]+);base64,(.+)$/);
      if (base64Match) {
        const buffer = Buffer.from(base64Match[2], 'base64');
        res.set('Content-Type', base64Match[1]);
        res.set('Cache-Control', 'public, max-age=300');
        return res.send(buffer);
      }

      if (/^https?:\/\//i.test(selectedImg)) {
        try {
          const upstream = await fetch(selectedImg, { signal: AbortSignal.timeout(4000) });
          if (upstream.ok) {
            const cType = upstream.headers.get('content-type') || 'image/jpeg';
            if (cType.startsWith('image/')) {
              const arrayBuf = await upstream.arrayBuffer();
              res.set('Content-Type', cType);
              res.set('Cache-Control', 'public, max-age=300');
              return res.send(Buffer.from(arrayBuf));
            }
          }
        } catch (_) {}
        return res.redirect(302, selectedImg);
      }

      return res.status(404).send('Unsupported image format');
    } catch (err) {
      return res.status(500).send('Failed to resolve product image');
    }
  });

  app.get(['/', '/index.html', '/Serprimastore.html'], async (req, res) => {
    try {
      let html = getRenderedHtml();
      const prodParam = typeof req.query.product === 'string' ? req.query.product.trim() : '';
      if (prodParam) {
        const product = await fetchProductForOg(prodParam);
        if (product) {
          const reqIdx = parseInt(req.query.img, 10);
          html = injectProductOgHtml(html, req, product, Number.isInteger(reqIdx) ? reqIdx : 0);
        }
      }
      res.type('html').send(html);
    } catch (err) {
      res.status(500).send(`Gagal memuat Serprimastore.html: ${err.message}`);
    }
  });

  app.get(['/health', '/api/health'], async (req, res) => {
    if (!pool) {
      return res.json({ status: 'ok', mode: 'static', database: 'not_configured' });
    }
    try {
      await pool.query('SELECT 1');
      res.json({ status: 'ok', mode: 'fullstack', database: 'connected' });
    } catch (err) {
      res.status(503).json({ status: 'error', database: 'disconnected', message: err.message });
    }
  });

  // PostgREST / Supabase-compatible REST endpoints for Serprimastore.html
  app.all('/rest/v1/:table', async (req, res) => {
    const table = req.params.table;
    const schema = TABLE_SCHEMAS[table];
    if (!schema) {
      return res.status(404).json({ message: `Tabel '${table}' tidak diizinkan atau tidak ditemukan.` });
    }
    if (!pool) {
      return res.status(503).json({ message: 'PostgreSQL belum dikonfigurasi (DATABASE_URL kosong).' });
    }

    try {
      if (req.method === 'GET') {
        const selectSql = parseSelectColumns(req.query.select, schema);
        const { conditions, values } = parseWhereClause(req.query, schema, 1);

        if (table === 'products') {
          conditions.push(`"title" <> '___SYSTEM_SETTINGS___'`);
        }

        const whereSql = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';
        const orderSql = parseOrderClause(req.query.order, schema);
        const limitVal = Number(req.query.limit);
        const limitSql = Number.isInteger(limitVal) && limitVal > 0 ? `LIMIT ${limitVal}` : '';

        const sql = `SELECT ${selectSql} FROM public."${table}" ${whereSql} ${orderSql} ${limitSql}`;
        const { rows } = await pool.query(sql, values);

        const wantsSingle = (req.headers.accept || '').includes('application/vnd.pgrst.object+json');
        if (wantsSingle) {
          if (rows.length !== 1) {
            return res.status(406).json({
              code: 'PGRST116',
              details: `The result contains ${rows.length} rows`,
              message: 'JSON object requested, multiple (or no) rows returned'
            });
          }
          return res.json(rows[0]);
        }

        return res.json(rows);
      }

      if (req.method === 'POST') {
        const rowsInput = Array.isArray(req.body) ? req.body : [req.body];
        if (rowsInput.length === 0 || !rowsInput[0] || typeof rowsInput[0] !== 'object') {
          return res.status(400).json({ message: 'Payload JSON tidak valid.' });
        }

        const prefer = String(req.headers.prefer || '');
        const isUpsert = prefer.includes('resolution=merge-duplicates') || Boolean(req.query.on_conflict);
        const conflictCol = schema.columns.has(req.query.on_conflict) ? req.query.on_conflict : schema.conflictKey;

        const insertedRows = [];
        for (const rowObj of rowsInput) {
          const cols = Object.keys(rowObj).filter((k) => schema.columns.has(k));
          if (cols.length === 0) continue;

          const colNames = cols.map((c) => `"${c}"`).join(', ');
          const placeholders = cols.map((_, i) => `$${i + 1}`).join(', ');
          const params = cols.map((c) => serializeColumnValue(schema, c, rowObj[c]));

          let sql = `INSERT INTO public."${table}" (${colNames}) VALUES (${placeholders})`;
          if (isUpsert) {
            const updateCols = cols.filter((c) => c !== conflictCol);
            if (updateCols.length > 0) {
              const setSql = updateCols.map((c) => `"${c}" = EXCLUDED."${c}"`).join(', ');
              sql += ` ON CONFLICT ("${conflictCol}") DO UPDATE SET ${setSql}`;
            } else {
              sql += ` ON CONFLICT ("${conflictCol}") DO NOTHING`;
            }
          }
          sql += ' RETURNING *';

          const { rows } = await pool.query(sql, params);
          insertedRows.push(...rows);
        }

        const wantsSingle = (req.headers.accept || '').includes('application/vnd.pgrst.object+json');
        return res.status(201).json(wantsSingle ? (insertedRows[0] || null) : insertedRows);
      }

      if (req.method === 'PATCH') {
        const payload = req.body;
        if (!payload || typeof payload !== 'object' || Array.isArray(payload)) {
          return res.status(400).json({ message: 'Payload UPDATE harus berupa objek JSON.' });
        }

        const cols = Object.keys(payload).filter((k) => schema.columns.has(k));
        if (cols.length === 0) {
          return res.status(400).json({ message: 'Tidak ada kolom valid untuk diperbarui.' });
        }

        const setClauses = cols.map((c, i) => `"${c}" = $${i + 1}`);
        const setValues = cols.map((c) => serializeColumnValue(schema, c, payload[c]));

        const { conditions, values: whereValues } = parseWhereClause(req.query, schema, cols.length + 1);
        if (conditions.length === 0) {
          return res.status(400).json({ message: 'Filter WHERE wajib disertakan pada PATCH.' });
        }

        const sql = `UPDATE public."${table}" SET ${setClauses.join(', ')} WHERE ${conditions.join(' AND ')} RETURNING *`;
        const { rows } = await pool.query(sql, [...setValues, ...whereValues]);
        return res.json(rows);
      }

      if (req.method === 'DELETE') {
        const { conditions, values } = parseWhereClause(req.query, schema, 1);
        if (conditions.length === 0) {
          return res.status(400).json({ message: 'Filter WHERE wajib disertakan pada DELETE.' });
        }

        const sql = `DELETE FROM public."${table}" WHERE ${conditions.join(' AND ')} RETURNING *`;
        const { rows } = await pool.query(sql, values);
        return res.json(rows);
      }

      return res.status(405).json({ message: `Metode ${req.method} tidak didukung.` });
    } catch (err) {
      console.error(`[API /rest/v1/${table}] Error:`, err);
      return res.status(500).json({ message: err.message, code: err.code || 'INTERNAL_ERROR' });
    }
  });

  return app;
}

async function startServer() {
  if (pool) {
    try {
      await ensureDatabaseInitialized();
    } catch (err) {
      console.error('[DB] Gagal inisialisasi database saat startup:', err.message);
    }
  } else {
    console.log('[Server] Menjalankan mode statis (DATABASE_URL tidak diset).');
  }

  const app = createApp();
  const server = app.listen(PORT, '0.0.0.0', () => {
    console.log(`Serprima Store berjalan di http://0.0.0.0:${PORT}`);
  });

  const shutdown = async () => {
    server.close(async () => {
      if (pool) await pool.end();
      process.exit(0);
    });
  };

  process.on('SIGTERM', shutdown);
  process.on('SIGINT', shutdown);
}

if (require.main === module) {
  startServer();
}

module.exports = {
  createApp,
  initDatabaseOnly: ensureDatabaseInitialized
};
