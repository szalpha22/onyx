const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { requireClientAuth } = require('../../middleware/clientAuth');
const { jsPDF } = require('jspdf');
require('jspdf-autotable');

router.use(requireClientAuth);

router.get('/', async (req, res) => {
  try {
    const clientCampaigns = await db.prepare(`
      SELECT c.id, c.name FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
      ORDER BY c.name
    `).all([req.client.id]);

    const recentReports = [];
    res.render('pages/client/reports', { 
      user: null, 
      client: req.client,
      campaigns: clientCampaigns,
      recentReports
    });
  } catch (error) {
    console.error('Reports page error:', error);
    res.status(500).send('Error loading reports');
  }
});

router.get('/generate-pdf', async (req, res) => {
  try {
    const { campaign, platform, status, startDate, endDate } = req.query;

    let campaignQuery = `
      SELECT c.* FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
    `;
    const campaignParams = [req.client.id];

    if (campaign) {
      campaignQuery += ` AND c.id = ?`;
      campaignParams.push(parseInt(campaign));
    }
    if (platform) {
      campaignQuery += ` AND c.platform = ?`;
      campaignParams.push(platform);
    }

    campaignQuery += ` ORDER BY c.created_at DESC`;

    const clientCampaigns = await db.prepare(campaignQuery).all(campaignParams);

    const doc = new jsPDF();
    
    doc.setFontSize(20);
    doc.text('ClipHub Campaign Report', 14, 22);
    
    doc.setFontSize(12);
    doc.text(`Client: ${req.client.company_name || req.client.username}`, 14, 32);
    doc.text(`Generated: ${new Date().toLocaleDateString()}`, 14, 38);

    let yPos = 50;

    for (const campaign of clientCampaigns) {
      let submissionQuery = `
        SELECT COUNT(*) as total,
               COUNT(CASE WHEN status = 'approved' THEN 1 END) as approved,
               COALESCE(SUM(CASE WHEN status = 'approved' THEN views ELSE 0 END), 0) as total_views
        FROM submissions
        WHERE campaign_id = ?
      `;
      const submissionParams = [campaign.id];

      if (status) {
        submissionQuery += ` AND status = ?`;
        submissionParams.push(status);
      }
      if (startDate) {
        submissionQuery += ` AND DATE(submitted_at) >= ?`;
        submissionParams.push(startDate);
      }
      if (endDate) {
        submissionQuery += ` AND DATE(submitted_at) <= ?`;
        submissionParams.push(endDate);
      }

      const submissionsRow = await db.prepare(submissionQuery).get(submissionParams);

      const totalSubmissions = parseInt(submissionsRow?.total || 0);
      const approvedSubmissions = parseInt(submissionsRow?.approved || 0);
      const totalViews = parseInt(submissionsRow?.total_views || 0);
      const budgetSpent = (totalViews / 1000) * parseFloat(campaign.rate_per_1k || 0);

      if (yPos > 250) {
        doc.addPage();
        yPos = 20;
      }

      doc.setFontSize(14);
      doc.text(campaign.name, 14, yPos);
      yPos += 8;

      doc.setFontSize(10);
      doc.text(`Status: ${campaign.status}`, 14, yPos);
      yPos += 6;
      doc.text(`Total Submissions: ${totalSubmissions} (${approvedSubmissions} approved)`, 14, yPos);
      yPos += 6;
      doc.text(`Total Views: ${totalViews.toLocaleString()}`, 14, yPos);
      yPos += 6;
      doc.text(`Budget: $${budgetSpent.toFixed(2)} / $${parseFloat(campaign.total_budget || 0).toFixed(2)}`, 14, yPos);
      yPos += 6;
      doc.text(`CPM Rate: $${parseFloat(campaign.rate_per_1k || 0).toFixed(2)} per 1K views`, 14, yPos);
      yPos += 12;
    }

    res.setHeader('Content-Type', 'application/pdf');
    res.setHeader('Content-Disposition', `attachment; filename=cliphub_report_${Date.now()}.pdf`);
    res.send(Buffer.from(doc.output('arraybuffer')));
  } catch (error) {
    console.error('PDF generation error:', error);
    res.status(500).send('Failed to generate report');
  }
});

module.exports = router;
