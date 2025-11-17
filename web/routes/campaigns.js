const express = require('express');
const router = express.Router();
const { db } = require('../../src/database/init');

router.get('/', async (req, res) => {
  const campaigns = await db.prepare("SELECT * FROM campaigns WHERE status != 'ended' ORDER BY created_at DESC").all([]);
  
  const campaignsWithStats = await Promise.all(campaigns.map(async campaign => {
    const submissionCount = await db.prepare('SELECT COUNT(*) as count FROM submissions WHERE campaign_id = ?').get([campaign.id]);
    const totalViews = await db.prepare("SELECT COALESCE(SUM(views), 0) as total FROM submissions WHERE campaign_id = ? AND status = 'approved'").get([campaign.id]);
    const spentBudget = (parseInt(totalViews?.total || 0) / 1000) * parseFloat(campaign.rate_per_1k || 0);
    
    return {
      ...campaign,
      rate_per_1k: parseFloat(campaign.rate_per_1k || 0),
      total_budget: campaign.total_budget ? parseFloat(campaign.total_budget) : null,
      minimum_views: parseInt(campaign.minimum_views || 0),
      submissionCount: parseInt(submissionCount?.count || 0),
      totalViews: parseInt(totalViews?.total || 0),
      spentBudget
    };
  }));
  
  res.render('pages/campaigns', { user: req.user, campaigns: campaignsWithStats });
});

router.get('/:id', async (req, res) => {
  try {
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([req.params.id]);
    
    if (!campaign) {
      return res.status(404).send('Campaign not found');
    }
    
    const submissionCountRow = await db.prepare('SELECT COUNT(*) as count FROM submissions WHERE campaign_id = ?').get([req.params.id]);
    const submissionCount = parseInt(submissionCountRow?.count || 0);
    
    const totalViewsRow = await db.prepare("SELECT COALESCE(SUM(views), 0) as total FROM submissions WHERE campaign_id = ? AND status = 'approved'").get([req.params.id]);
    const totalViews = parseInt(totalViewsRow?.total || 0);
    
    const spentBudget = (totalViews / 1000) * parseFloat(campaign.rate_per_1k || 0);
    
    const isMember = req.user ? await db.prepare('SELECT id FROM campaign_members WHERE campaign_id = ? AND user_id = ?').get([req.params.id, req.user.id]) : null;
    
    res.render('pages/campaign-detail', { 
      user: req.user, 
      campaign: {
        ...campaign,
        rate_per_1k: parseFloat(campaign.rate_per_1k || 0),
        total_budget: campaign.total_budget ? parseFloat(campaign.total_budget) : null,
        minimum_views: parseInt(campaign.minimum_views || 0)
      }, 
      submissionCount,
      totalViews,
      spentBudget,
      isMember: !!isMember
    });
  } catch (error) {
    console.error('Campaign detail error:', error);
    res.status(500).send('Error loading campaign');
  }
});

router.post('/join/:id', async (req, res) => {
  try {
    const campaignId = req.params.id;
    const userId = req.user.id;
    
    const existing = await db.prepare('SELECT id FROM campaign_members WHERE campaign_id = ? AND user_id = ?')
      .get([campaignId, userId]);
    
    if (existing) {
      return res.json({ success: false, message: 'Already joined this campaign' });
    }
    
    const stmt = await db.prepare('INSERT INTO campaign_members (campaign_id, user_id) VALUES (?, ?)');
    await stmt.run([campaignId, userId]);
    
    res.json({ success: true, message: 'Successfully joined campaign!' });
  } catch (error) {
    res.json({ success: false, message: 'Failed to join campaign' });
  }
});

router.post('/leave/:id', async (req, res) => {
  try {
    const stmt = await db.prepare('DELETE FROM campaign_members WHERE campaign_id = ? AND user_id = ?');
    await stmt.run([req.params.id, req.user.id]);
    
    res.json({ success: true, message: 'Successfully left campaign' });
  } catch (error) {
    res.json({ success: false, message: 'Failed to leave campaign' });
  }
});

module.exports = router;
