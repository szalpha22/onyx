const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { requireClientAuth } = require('../../middleware/clientAuth');

router.use(requireClientAuth);

router.get('/', async (req, res) => {
  try {
    const { startDate, endDate, platform } = req.query;

    const clientCampaigns = await db.prepare(`
      SELECT c.* FROM campaigns c
      JOIN client_campaigns cc ON c.id = cc.campaign_id
      WHERE cc.client_id = ?
    `).all([req.client.id]);

    const campaignIds = clientCampaigns.map(c => c.id);

    if (campaignIds.length === 0) {
      return res.render('pages/client/analytics', {
        user: null,
        client: req.client,
        dailyViews: [],
        platformStats: [],
        topCreators: [],
        filters: { startDate, endDate, platform }
      });
    }

    let dateFilter = '';
    const params = [...campaignIds];

    if (startDate) {
      dateFilter += ` AND DATE(s.submitted_at) >= ?`;
      params.push(startDate);
    }
    if (endDate) {
      dateFilter += ` AND DATE(s.submitted_at) <= ?`;
      params.push(endDate);
    }

    const dailyViewsQuery = `
      SELECT DATE(s.submitted_at) as date, SUM(s.views) as total_views
      FROM submissions s
      WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
        AND s.status = 'approved'
        ${dateFilter}
      GROUP BY DATE(s.submitted_at)
      ORDER BY date DESC
      LIMIT 30
    `;
    const dailyViews = await db.prepare(dailyViewsQuery).all(params);

    let platformParams = [...campaignIds];
    let platformFilter = '';
    if (platform) {
      platformFilter = ` AND s.platform = ?`;
      platformParams.push(platform);
    }

    const platformStatsQuery = `
      SELECT s.platform, 
             COUNT(*) as submission_count,
             SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END) as total_views
      FROM submissions s
      WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
        ${platformFilter}
        ${dateFilter}
      GROUP BY s.platform
      ORDER BY total_views DESC
    `;
    const platformStats = await db.prepare(platformStatsQuery).all([...platformParams, ...(startDate ? [startDate] : []), ...(endDate ? [endDate] : [])]);

    const topCreatorsQuery = `
      SELECT u.username, u.user_id,
             COUNT(CASE WHEN s.status = 'approved' THEN 1 END) as approved_submissions,
             COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
      FROM submissions s
      JOIN users u ON s.user_id = u.user_id
      WHERE s.campaign_id IN (${campaignIds.map(() => '?').join(',')})
        ${dateFilter}
      GROUP BY u.username, u.user_id
      HAVING COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) > 0
      ORDER BY total_views DESC
      LIMIT 10
    `;
    const topCreators = await db.prepare(topCreatorsQuery).all(params);

    res.render('pages/client/analytics', {
      user: null,
      client: req.client,
      dailyViews: dailyViews.reverse(),
      platformStats,
      topCreators,
      filters: { startDate, endDate, platform }
    });
  } catch (error) {
    console.error('Client analytics error:', error);
    res.status(500).send('Error loading analytics');
  }
});

module.exports = router;
