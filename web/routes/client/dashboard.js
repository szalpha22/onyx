const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { requireClientAuth } = require('../../middleware/clientAuth');

router.use(requireClientAuth);

router.get('/', async (req, res) => {
  try {
    const clientCampaigns = await db.prepare(`
      SELECT c.* FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
      ORDER BY c.created_at DESC
    `).all([req.client.id]);

    const campaignIds = clientCampaigns.map(c => c.id);
    
    let totalViews = 0;
    let verifiedViews = 0;
    let totalBudget = 0;
    let totalSpent = 0;
    let activeCampaigns = 0;
    let totalSubmissions = 0;
    let approvedSubmissions = 0;

    // Get platform statistics
    let platformStats = [];
    if (campaignIds.length > 0) {
      const platformStatsQuery = `
        SELECT 
          s.platform,
          COUNT(*) as total_clips,
          COUNT(CASE WHEN s.status = 'approved' THEN 1 END) as approved_clips,
          COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
        FROM submissions s
        WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
        GROUP BY s.platform
        ORDER BY total_views DESC
      `;
      platformStats = await db.prepare(platformStatsQuery).all(campaignIds);
    }

    // Get recent submissions
    let recentSubmissions = [];
    if (campaignIds.length > 0) {
      const recentQuery = `
        SELECT s.*, c.name as campaign_name, u.username
        FROM submissions s
        JOIN campaigns c ON s.campaign_id = c.id
        JOIN users u ON s.user_id = u.user_id
        WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
        ORDER BY s.submitted_at DESC
        LIMIT 100
      `;
      recentSubmissions = await db.prepare(recentQuery).all(campaignIds);
    }

    for (const campaign of clientCampaigns) {
      const isActive = campaign.status === 'active';
      if (isActive) activeCampaigns++;

      const budget = parseFloat(campaign.total_budget || 0);
      const spent = parseFloat(campaign.budget_spent || 0);
      
      totalBudget += budget;
      totalSpent += spent;

      const submissionsRow = await db.prepare(`
        SELECT 
          COUNT(*) as total,
          COUNT(CASE WHEN status = 'approved' THEN 1 END) as approved
        FROM submissions 
        WHERE campaign_id = ?
      `).get([campaign.id]);
      
      totalSubmissions += parseInt(submissionsRow?.total || 0);
      approvedSubmissions += parseInt(submissionsRow?.approved || 0);

      const viewsRow = await db.prepare(`
        SELECT COALESCE(SUM(views), 0) as total 
        FROM submissions 
        WHERE campaign_id = ? AND status = 'approved'
      `).get([campaign.id]);
      
      const campaignViews = parseInt(viewsRow?.total || 0);
      campaign.total_views = campaignViews;
      campaign.budget_spent_calc = spent;
      campaign.total_submissions = parseInt(submissionsRow?.total || 0);
      campaign.approved_submissions = parseInt(submissionsRow?.approved || 0);
      
      totalViews += campaignViews;
      
      if (campaignViews >= parseInt(campaign.minimum_views || 0)) {
        verifiedViews += campaignViews;
      }
    }

    res.render('pages/client/overview', {
      user: null,
      client: req.client,
      total_views: totalViews,
      verified_views: verifiedViews,
      activeCampaigns: activeCampaigns,
      budget_spent: totalSpent,
      totalBudget: totalBudget,
      totalSubmissions: totalSubmissions,
      approvedSubmissions: approvedSubmissions,
      platformStats: platformStats,
      recentSubmissions: recentSubmissions,
      campaigns: clientCampaigns
    });
  } catch (error) {
    console.error('Client overview error:', error);
    res.status(500).send('Error loading dashboard');
  }
});

module.exports = router;
