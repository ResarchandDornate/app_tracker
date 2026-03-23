import { getDb } from './db.js';

export default async function handler(req, res) {
  const sql = getDb();

  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
  if (req.method === 'OPTIONS') return res.status(200).end();

  try {
    if (req.method === 'GET') {
      const rows = await sql`SELECT * FROM apps ORDER BY id ASC`;
      return res.json(rows);
    }

    if (req.method === 'POST') {
      const b = req.body;
      const rows = await sql`
        INSERT INTO apps (app_name, app_type, tech_stack, environment, deployment_url, server_cloud, database_used, app_owner, status, notes, version, repo, ci_cd, last_updated)
        VALUES (${b.appName}, ${b.appType || 'Web App'}, ${b.techStack || ''}, ${b.environment || 'Development'}, ${b.deploymentUrl || ''}, ${b.serverCloud || ''}, ${b.database || ''}, ${b.appOwner || ''}, ${b.status || 'In Progress'}, ${b.notes || ''}, ${b.version || ''}, ${b.repo || ''}, ${b.ciCd || ''}, CURRENT_DATE)
        RETURNING *
      `;
      return res.status(201).json(rows[0]);
    }

    if (req.method === 'PUT') {
      const b = req.body;
      if (!b.id) return res.status(400).json({ error: 'id required' });
      const rows = await sql`
        UPDATE apps SET
          app_name = ${b.appName},
          app_type = ${b.appType || 'Web App'},
          tech_stack = ${b.techStack || ''},
          environment = ${b.environment || 'Development'},
          deployment_url = ${b.deploymentUrl || ''},
          server_cloud = ${b.serverCloud || ''},
          database_used = ${b.database || ''},
          app_owner = ${b.appOwner || ''},
          status = ${b.status || 'In Progress'},
          notes = ${b.notes || ''},
          version = ${b.version || ''},
          repo = ${b.repo || ''},
          ci_cd = ${b.ciCd || ''},
          last_updated = CURRENT_DATE
        WHERE id = ${b.id}
        RETURNING *
      `;
      if (!rows.length) return res.status(404).json({ error: 'App not found' });
      return res.json(rows[0]);
    }

    if (req.method === 'DELETE') {
      const id = req.query.id;
      if (!id) return res.status(400).json({ error: 'id required' });
      await sql`DELETE FROM apps WHERE id = ${id}`;
      return res.json({ deleted: true });
    }

    return res.status(405).json({ error: 'Method not allowed' });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: err.message });
  }
}
