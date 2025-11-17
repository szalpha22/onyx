const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { requireClientAuth } = require('../../middleware/clientAuth');
const ExcelJS = require('exceljs');

router.use(requireClientAuth);

router.get('/', async (req, res) => {
  try {
    const { campaign, platform, status, startDate, endDate } = req.query;

    const clientCampaigns = await db.prepare(`
      SELECT c.id, c.name FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
      ORDER BY c.name
    `).all([req.client.id]);

    const campaignIds = clientCampaigns.map(c => c.id);

    if (campaignIds.length === 0) {
      return res.render('pages/client/submissions', {
        user: null,
        client: req.client,
        submissions: [],
        campaigns: [],
        filters: { campaign, platform, status, startDate, endDate },
        filter: status || 'all'
      });
    }

    let query = `
      SELECT s.*, c.name as campaign_name, u.username, u.user_id
      FROM submissions s
      JOIN campaigns c ON s.campaign_id = c.id
      JOIN users u ON s.user_id = u.user_id
      WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
    `;
    const params = [...campaignIds];

    if (campaign) {
      query += ` AND s.campaign_id = ?`;
      params.push(parseInt(campaign));
    }
    if (platform) {
      query += ` AND s.platform = ?`;
      params.push(platform);
    }
    if (status) {
      query += ` AND s.status = ?`;
      params.push(status);
    }
    if (startDate) {
      query += ` AND DATE(s.submitted_at) >= ?`;
      params.push(startDate);
    }
    if (endDate) {
      query += ` AND DATE(s.submitted_at) <= ?`;
      params.push(endDate);
    }

    query += ` ORDER BY s.submitted_at DESC LIMIT 500`;

    const submissions = await db.prepare(query).all(params);

    res.render('pages/client/submissions', {
      user: null,
      client: req.client,
      submissions,
      campaigns: clientCampaigns,
      filters: { campaign, platform, status, startDate, endDate },
      filter: status || 'all'
    });
  } catch (error) {
    console.error('Client submissions error:', error);
    res.status(500).send('Error loading submissions');
  }
});

router.get('/export', async (req, res) => {
  try {
    const { campaign, platform, status, startDate, endDate } = req.query;

    const clientCampaigns = await db.prepare(`
      SELECT c.id FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
    `).all([req.client.id]);

    const campaignIds = clientCampaigns.map(c => c.id);

    if (campaignIds.length === 0) {
      return res.status(404).send('No campaigns assigned');
    }

    let query = `
      SELECT s.*, c.name as campaign_name, u.username
      FROM submissions s
      JOIN campaigns c ON s.campaign_id = c.id
      JOIN users u ON s.user_id = u.user_id
      WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
    `;
    const params = [...campaignIds];

    if (campaign) {
      query += ` AND s.campaign_id = ?`;
      params.push(parseInt(campaign));
    }
    if (platform) {
      query += ` AND s.platform = ?`;
      params.push(platform);
    }
    if (status) {
      query += ` AND s.status = ?`;
      params.push(status);
    }
    if (startDate) {
      query += ` AND DATE(s.submitted_at) >= ?`;
      params.push(startDate);
    }
    if (endDate) {
      query += ` AND DATE(s.submitted_at) <= ?`;
      params.push(endDate);
    }

    query += ` ORDER BY s.submitted_at DESC`;

    const submissions = await db.prepare(query).all(params);

    const workbook = new ExcelJS.Workbook();
    const worksheet = workbook.addWorksheet('Submissions');

    worksheet.columns = [
      { header: 'ID', key: 'id', width: 10 },
      { header: 'Campaign', key: 'campaign_name', width: 30 },
      { header: 'Creator', key: 'username', width: 20 },
      { header: 'Platform', key: 'platform', width: 15 },
      { header: 'Video Link', key: 'video_link', width: 50 },
      { header: 'Views', key: 'views', width: 15 },
      { header: 'Status', key: 'status', width: 15 },
      { header: 'Submitted At', key: 'submitted_at', width: 20 }
    ];

    submissions.forEach(s => {
      worksheet.addRow({
        id: s.id,
        campaign_name: s.campaign_name,
        username: s.username,
        platform: s.platform,
        video_link: s.video_link,
        views: s.views,
        status: s.status,
        submitted_at: new Date(s.submitted_at).toLocaleString()
      });
    });

    res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    res.setHeader('Content-Disposition', `attachment; filename=submissions_export_${Date.now()}.xlsx`);

    await workbook.xlsx.write(res);
    res.end();
  } catch (error) {
    console.error('Export error:', error);
    res.status(500).send('Export failed');
  }
});

module.exports = router;
