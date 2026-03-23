import { getDb } from './db.js';

export default async function handler(req, res) {
  const sql = getDb();

  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
  if (req.method === 'OPTIONS') return res.status(200).end();

  try {
    if (req.method === 'GET') {
      const rows = await sql`SELECT * FROM change_log ORDER BY change_date DESC, id DESC`;
      return res.json(rows);
    }

    if (req.method === 'POST') {
      const b = req.body;
      const rows = await sql`
        INSERT INTO change_log (change_date, app_name, change_type, from_version, to_version, environment, changed_by, approved_by, description, rollback)
        VALUES (${b.date || new Date().toISOString().split('T')[0]}, ${b.appName}, ${b.changeType || 'Deployment'}, ${b.fromVersion || ''}, ${b.toVersion || ''}, ${b.environment || 'Production'}, ${b.changedBy || ''}, ${b.approvedBy || ''}, ${b.description || ''}, ${b.rollback || false})
        RETURNING *
      `;
      return res.status(201).json(rows[0]);
    }

    if (req.method === 'DELETE') {
      const id = req.query.id;
      if (!id) return res.status(400).json({ error: 'id required' });
      await sql`DELETE FROM change_log WHERE id = ${id}`;
      return res.json({ deleted: true });
    }

    return res.status(405).json({ error: 'Method not allowed' });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: err.message });
  }
}
