'use strict';

require('dotenv').config();

const fs = require('fs');
const path = require('path');
const express = require('express');
const cors = require('cors');
const compression = require('compression');
const { Pool } = require('pg');

const PORT = Number(process.env.PORT) || 3000;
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

  app.use(compression());
  app.use(cors({
    origin: '*',
    methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization', 'apikey', 'Prefer', 'Accept', 'Range', 'x-client-info'],
    exposedHeaders: ['Content-Range']
  }));
  app.use(express.json({ limit: '25mb' }));

  app.get(['/', '/index.html', '/Serprimastore.html'], (req, res) => {
    try {
      res.type('html').send(getRenderedHtml());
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
