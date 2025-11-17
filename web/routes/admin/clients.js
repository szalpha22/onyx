const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { hashPassword } = require('../../utils/clientAuth');

router.get('/', async (req, res) => {
  try {
    const clients = await db.prepare(`
      SELECT c.*, 
             COUNT(DISTINCT cc.campaign_id) as campaign_count
      FROM clients c
      LEFT JOIN client_campaigns cc ON c.id = cc.client_id
      GROUP BY c.id, c.username, c.email, c.company_name, c.active, c.last_login, c.created_at, c.updated_at, c.password_hash
      ORDER BY c.created_at DESC
    `).all();

    const allCampaigns = await db.prepare('SELECT id, name, status FROM campaigns ORDER BY name').all([]);

    res.render('pages/admin/clients', {
      user: req.user,
      currentPage: 'clients',
      clients,
      allCampaigns
    });
  } catch (error) {
    console.error('Admin clients error:', error);
    res.status(500).send('Error loading clients');
  }
});

router.post('/create', async (req, res) => {
  try {
    const { username, email, password, company_name } = req.body;

    if (!username || !email || !password) {
      return res.json({ success: false, message: 'Username, email, and password are required' });
    }

    const existing = await db.prepare('SELECT id FROM clients WHERE username = ? OR email = ?').get([username, email]);
    if (existing) {
      return res.json({ success: false, message: 'Username or email already exists' });
    }

    const passwordHash = await hashPassword(password);

    const stmt = await db.prepare(`
      INSERT INTO clients (username, email, password_hash, company_name, active)
      VALUES (?, ?, ?, ?, 1)
      RETURNING id
    `);
    const result = await stmt.get([username, email, passwordHash, company_name || null]);

    res.json({ success: true, message: 'Client created successfully', clientId: result.id });
  } catch (error) {
    console.error('Create client error:', error);
    res.json({ success: false, message: 'Failed to create client' });
  }
});

router.post('/update/:id', async (req, res) => {
  try {
    const { username, email, company_name, active } = req.body;
    const clientId = req.params.id;

    if (!username || !email) {
      return res.json({ success: false, message: 'Username and email are required' });
    }

    const existing = await db.prepare('SELECT id FROM clients WHERE (username = ? OR email = ?) AND id != ?').get([username, email, clientId]);
    if (existing) {
      return res.json({ success: false, message: 'Username or email already exists' });
    }

    await db.prepare(`
      UPDATE clients 
      SET username = ?, email = ?, company_name = ?, active = ?, updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `).run([username, email, company_name || null, active === '1' ? 1 : 0, clientId]);

    res.json({ success: true, message: 'Client updated successfully' });
  } catch (error) {
    console.error('Update client error:', error);
    res.json({ success: false, message: 'Failed to update client' });
  }
});

router.post('/reset-password/:id', async (req, res) => {
  try {
    const { newPassword } = req.body;
    const clientId = req.params.id;

    if (!newPassword || newPassword.length < 6) {
      return res.json({ success: false, message: 'Password must be at least 6 characters' });
    }

    const passwordHash = await hashPassword(newPassword);

    await db.prepare(`
      UPDATE clients 
      SET password_hash = ?, updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `).run([passwordHash, clientId]);

    res.json({ success: true, message: 'Password reset successfully' });
  } catch (error) {
    console.error('Reset password error:', error);
    res.json({ success: false, message: 'Failed to reset password' });
  }
});

router.post('/assign-campaign/:id', async (req, res) => {
  try {
    const { campaignId } = req.body;
    const clientId = req.params.id;

    const existing = await db.prepare('SELECT id FROM client_campaigns WHERE client_id = ? AND campaign_id = ?')
      .get([clientId, campaignId]);

    if (existing) {
      return res.json({ success: false, message: 'Campaign already assigned to this client' });
    }

    await db.prepare('INSERT INTO client_campaigns (client_id, campaign_id) VALUES (?, ?)')
      .run([clientId, campaignId]);

    res.json({ success: true, message: 'Campaign assigned successfully' });
  } catch (error) {
    console.error('Assign campaign error:', error);
    res.json({ success: false, message: 'Failed to assign campaign' });
  }
});

router.post('/remove-campaign/:id', async (req, res) => {
  try {
    const { campaignId } = req.body;
    const clientId = req.params.id;

    await db.prepare('DELETE FROM client_campaigns WHERE client_id = ? AND campaign_id = ?')
      .run([clientId, campaignId]);

    res.json({ success: true, message: 'Campaign removed successfully' });
  } catch (error) {
    console.error('Remove campaign error:', error);
    res.json({ success: false, message: 'Failed to remove campaign' });
  }
});

router.get('/campaigns/:id', async (req, res) => {
  try {
    const clientId = req.params.id;

    const campaigns = await db.prepare(`
      SELECT c.id, c.name, c.status
      FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
      ORDER BY c.name
    `).all([clientId]);

    res.json({ success: true, campaigns });
  } catch (error) {
    console.error('Get client campaigns error:', error);
    res.json({ success: false, message: 'Failed to fetch campaigns' });
  }
});

router.post('/delete/:id', async (req, res) => {
  try {
    const clientId = req.params.id;

    await db.prepare('DELETE FROM clients WHERE id = ?').run([clientId]);

    res.json({ success: true, message: 'Client deleted successfully' });
  } catch (error) {
    console.error('Delete client error:', error);
    res.json({ success: false, message: 'Failed to delete client' });
  }
});

module.exports = router;
