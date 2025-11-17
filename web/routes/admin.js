const express = require('express');
const router = express.Router();
const multer = require('multer');
const path = require('path');
const { db } = require('../../src/database/init');
const { resetDatabase } = require('../../src/utils/databaseReset');
const { logAdminAction } = require('../utils/adminLogger');
const { updateCampaignBudget, getCampaignBudgetStats } = require('../../src/services/budgetTracker');
const clientAdminRoutes = require('./admin/clients');

const upload = multer({ dest: path.join(__dirname, '../public/uploads/temp') });

router.use('/clients', clientAdminRoutes);

// ============================================================
// API ENDPOINTS FOR QUICK CLIENT MANAGEMENT
// ============================================================
router.get('/api/clients/all', async (req, res) => {
  try {
    const clients = await db.prepare('SELECT id, username, email, company_name FROM clients WHERE active = 1 ORDER BY username').all();
    res.json({ success: true, clients });
  } catch (error) {
    console.error('Get clients API error:', error);
    res.json({ success: false, message: 'Failed to fetch clients' });
  }
});

router.get('/api/campaigns/all', async (req, res) => {
  try {
    const campaigns = await db.prepare('SELECT id, name, status FROM campaigns ORDER BY name').all();
    res.json({ success: true, campaigns });
  } catch (error) {
    console.error('Get campaigns API error:', error);
    res.json({ success: false, message: 'Failed to fetch campaigns' });
  }
});

// ============================================================
// ADMIN DASHBOARD
// ============================================================
router.get('/', async (req, res) => {
  try {
    const stats = {
      campaigns: await db.prepare('SELECT COUNT(*) as count FROM campaigns').get(),
      submissions: await db.prepare('SELECT COUNT(*) as count FROM submissions').get(),
      payouts: await db.prepare(`SELECT COUNT(*) as count FROM payouts WHERE status = 'pending'`).get(),
      pendingVerifications: await db.prepare(`SELECT COUNT(*) as count FROM social_accounts WHERE verification_status = 'pending_review'`).get(),
      totalUsers: await db.prepare('SELECT COUNT(*) as count FROM users').get(),
      bannedUsers: await db.prepare('SELECT COUNT(*) as count FROM users WHERE banned = 1').get()
    };
    
    const pendingVerifications = await db.prepare(`
      SELECT sa.*, u.username 
      FROM social_accounts sa 
      JOIN users u ON sa.user_id = u.user_id 
      WHERE sa.verification_status = 'pending_review' 
      ORDER BY sa.updated_at DESC
      LIMIT 10
    `).all([]);
    
    const recentActivity = await db.prepare(`
      SELECT 'submission' as type, id, user_id, submitted_at as timestamp FROM submissions
      UNION ALL
      SELECT 'payout' as type, id, user_id, requested_at as timestamp FROM payouts
      ORDER BY timestamp DESC
      LIMIT 20
    `).all([]);
    
    res.render('pages/admin', { user: req.user, stats, pendingVerifications, recentActivity });
  } catch (error) {
    console.error('Admin panel error:', error);
    res.render('pages/admin', { 
      user: req.user, 
      stats: { campaigns: {count: 0}, submissions: {count: 0}, payouts: {count: 0}, pendingVerifications: {count: 0}, totalUsers: {count: 0}, bannedUsers: {count: 0} },
      pendingVerifications: [],
      recentActivity: []
    });
  }
});

// ============================================================
// CAMPAIGN MANAGEMENT
// ============================================================
router.get('/campaigns', async (req, res) => {
  const campaigns = await db.prepare('SELECT * FROM campaigns ORDER BY created_at DESC').all([]);
  res.render('pages/admin/campaigns', { user: req.user, campaigns });
});

router.post('/campaigns/add', async (req, res) => {
  try {
    const { name, description, type, platforms, rate_per_1k, budget, content_source, minimum_views } = req.body;
    const client = req.app.get('discordClient');
    const { notifyCampaignCreated } = require('../api/botClient');
    
    const existingCampaign = await db.prepare('SELECT id FROM campaigns WHERE name = ?').get([name]);
    if (existingCampaign) {
      return res.json({ success: false, message: 'Campaign with this name already exists' });
    }
    
    const stmt = await db.prepare(`
      INSERT INTO campaigns (name, description, type, platforms, rate_per_1k, total_budget, budget_spent, content_source, minimum_views, status)
      VALUES (?, ?, ?, ?, ?, ?, 0, ?, ?, 'active')
      RETURNING *
    `);
    const campaign = await stmt.get([name, description, type, JSON.stringify(platforms.split(',')), rate_per_1k, budget || 0, content_source || null, minimum_views || 0]);
    const campaignId = campaign.id;
    
    const botResult = await notifyCampaignCreated(campaignId);
    
    if (!botResult.success) {
      await db.prepare('DELETE FROM campaigns WHERE id = ?').run([campaignId]);
      return res.json({ success: false, message: `Failed to create Discord roles/channels: ${botResult.error}` });
    }
    
    await logAdminAction(client, {
      user: req.user,
      action: 'CREATE_CAMPAIGN',
      details: `Created campaign: ${name} with budget $${budget}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Campaign created with Discord role and channel!' });
  } catch (error) {
    console.error('Add campaign error:', error);
    res.json({ success: false, message: error.message });
  }
});

router.post('/campaigns/edit/:id', async (req, res) => {
  try {
    const { name, description, rate_per_1k, budget, platforms, type, minimum_views } = req.body;
    const client = req.app.get('discordClient');
    const { notifyCampaignUpdated } = require('../api/botClient');
    
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([req.params.id]);
    if (!campaign) {
      return res.json({ success: false, message: 'Campaign not found' });
    }
    
    const existingName = await db.prepare('SELECT id FROM campaigns WHERE name = ? AND id != ?').get([name, req.params.id]);
    if (existingName) {
      return res.json({ success: false, message: 'Campaign with this name already exists' });
    }
    
    // Parse platforms
    let platformsArray = [];
    if (platforms) {
      platformsArray = platforms.split(',').map(p => p.trim());
      const validPlatforms = ['YouTube', 'TikTok', 'Instagram', 'Twitter'];
      const invalidPlatforms = platformsArray.filter(p => !validPlatforms.includes(p));
      if (invalidPlatforms.length > 0) {
        return res.json({ success: false, message: `Invalid platforms: ${invalidPlatforms.join(', ')}` });
      }
    }
    
    const stmt = await db.prepare(`
      UPDATE campaigns 
      SET name = ?, description = ?, rate_per_1k = ?, total_budget = ?, platforms = ?, type = ?, minimum_views = ?
      WHERE id = ?
    `);
    await stmt.run([name, description, rate_per_1k, budget || 0, JSON.stringify(platformsArray), type || campaign.type, minimum_views || 0, req.params.id]);
    
    const botResult = await notifyCampaignUpdated(req.params.id);
    if (!botResult.success) {
      console.error('Failed to update Discord resources:', botResult.error);
    }
    
    await logAdminAction(client, {
      user: req.user,
      action: 'EDIT_CAMPAIGN',
      details: `Updated campaign: ${name}${botResult.success ? '' : ' (Discord update failed)'}`,
      ip: req.ip,
      req
    });
    
    res.json({ 
      success: true, 
      message: botResult.success 
        ? 'Campaign updated successfully!' 
        : 'Campaign updated in database, but Discord role/channel update failed. Please update manually.'
    });
  } catch (error) {
    console.error('Edit campaign error:', error);
    res.json({ success: false, message: error.message });
  }
});

router.post('/campaigns/end/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { notifyCampaignEnded } = require('../api/botClient');
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([req.params.id]);
    
    const stmt = await db.prepare("UPDATE campaigns SET status = 'ended', ended_at = CURRENT_TIMESTAMP WHERE id = ?");
    await stmt.run([req.params.id]);
    
    const botResult = await notifyCampaignEnded(req.params.id);
    if (!botResult.success) {
      console.error('Failed to delete Discord resources:', botResult.error);
    }
    
    await logAdminAction(client, {
      user: req.user,
      action: 'END_CAMPAIGN',
      details: `Ended campaign: ${campaign.name}${botResult.success ? '' : ' (Discord cleanup failed)'}`,
      ip: req.ip,
      req
    });
    
    res.json({ 
      success: true, 
      message: botResult.success 
        ? 'Campaign ended successfully' 
        : 'Campaign ended in database, but Discord role/channel cleanup failed. Please delete manually.'
    });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/campaigns/pause/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([req.params.id]);
    const { action } = req.body; // 'paused' or 'active'
    
    const stmt = await db.prepare('UPDATE campaigns SET status = ? WHERE id = ?');
    await stmt.run([action, req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: action === 'paused' ? 'PAUSE_CAMPAIGN' : 'RESUME_CAMPAIGN',
      details: `${action === 'paused' ? 'Paused' : 'Resumed'} campaign: ${campaign.name}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `Campaign ${action === 'paused' ? 'paused' : 'resumed'} successfully` });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/campaigns/delete/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([req.params.id]);
    
    if (!campaign) {
      return res.json({ success: false, message: 'Campaign not found' });
    }
    
    if (campaign.status !== 'ended') {
      return res.json({ success: false, message: 'Can only delete ended campaigns' });
    }
    
    // Delete related data first (foreign key constraints)
    await db.prepare('DELETE FROM campaign_members WHERE campaign_id = ?').run([req.params.id]);
    await db.prepare('DELETE FROM submissions WHERE campaign_id = ?').run([req.params.id]);
    await db.prepare('UPDATE payouts SET campaign_id = NULL WHERE campaign_id = ?').run([req.params.id]);
    
    // Delete the campaign
    await db.prepare('DELETE FROM campaigns WHERE id = ?').run([req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'DELETE_CAMPAIGN',
      details: `Deleted campaign: ${campaign.name} (ID: ${campaign.id})`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Campaign deleted successfully' });
  } catch (error) {
    console.error('Delete campaign error:', error);
    res.json({ success: false, message: error.message });
  }
});

// ============================================================
// SUBMISSION MANAGEMENT
// ============================================================
router.get('/submissions', async (req, res) => {
  const filter = req.query.status || 'all';
  let query = 'SELECT s.*, c.name as campaign_name, u.username FROM submissions s JOIN campaigns c ON s.campaign_id = c.id JOIN users u ON s.user_id = u.user_id';
  
  if (filter !== 'all') {
    query += ` WHERE s.status = '${filter}'`;
  }
  
  query += ' ORDER BY s.submitted_at DESC';
  
  const submissions = await db.prepare(query).all([]);
  res.render('pages/admin/submissions', { user: req.user, submissions, filter });
});

router.post('/submissions/approve/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const submission = await db.prepare('SELECT * FROM submissions WHERE id = ?').get([req.params.id]);
    const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([submission.campaign_id]);
    
    const { views } = req.body;
    const actualViews = views || submission.views || 0;
    
    // Update submission status
    const stmt = await db.prepare("UPDATE submissions SET status = 'approved', views = ?, reviewed_at = CURRENT_TIMESTAMP WHERE id = ?");
    await stmt.run([actualViews, req.params.id]);
    
    // Calculate earnings and update user balance
    const earnings = (actualViews / 1000) * campaign.rate_per_1k;
    await db.prepare('UPDATE users SET balance = balance + ? WHERE user_id = ?').run([earnings, submission.user_id]);
    
    // Update campaign budget
    updateCampaignBudget(submission.campaign_id, actualViews);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'APPROVE_SUBMISSION',
      details: `Approved submission #${req.params.id} - ${actualViews} views - $${parseFloat(earnings || 0).toFixed(2)} earnings`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `Submission approved! $${parseFloat(earnings || 0).toFixed(2)} added to user balance.` });
  } catch (error) {
    console.error('Approve submission error:', error);
    res.json({ success: false, message: error.message });
  }
});

router.post('/submissions/reject/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { reason } = req.body;
    
    const stmt = await db.prepare("UPDATE submissions SET status = 'rejected', reviewed_at = CURRENT_TIMESTAMP WHERE id = ?");
    await stmt.run([req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'REJECT_SUBMISSION',
      details: `Rejected submission #${req.params.id}. Reason: ${reason || 'No reason provided'}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Submission rejected' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/submissions/flag/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { reason } = req.body;
    
    const stmt = await db.prepare('UPDATE submissions SET flagged = 1, flag_reason = ? WHERE id = ?');
    await stmt.run([reason, req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'FLAG_SUBMISSION',
      details: `Flagged submission #${req.params.id}. Reason: ${reason}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Submission flagged for review' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

// ============================================================
// PAYOUT MANAGEMENT
// ============================================================
router.get('/payouts', async (req, res) => {
  const filter = req.query.status || 'pending';
  const payouts = await db.prepare(`
    SELECT p.*, u.username 
    FROM payouts p 
    JOIN users u ON p.user_id = u.user_id 
    WHERE p.status = ?
    ORDER BY p.requested_at DESC
  `).all([filter]);
  
  res.render('pages/admin/payouts', { user: req.user, payouts, filter });
});

router.post('/payouts/approve/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const payout = await db.prepare('SELECT * FROM payouts WHERE id = ?').get([req.params.id]);
    
    if (!payout) {
      return res.json({ success: false, message: 'Payout not found' });
    }
    
    // Check if not pending
    if (payout.status !== 'pending') {
      const statusMsg = payout.status === 'approved' ? 'already approved' : 
                       payout.status === 'rejected' ? 'rejected and cannot be approved' : 
                       `has status: ${payout.status}`;
      return res.json({ success: false, message: `Payout ${statusMsg}` });
    }
    
    // Update payout status (atomic with WHERE clause)
    const updateStmt = await db.prepare("UPDATE payouts SET status = 'approved', processed_at = CURRENT_TIMESTAMP WHERE id = ? AND status = 'pending'");
    const result = await updateStmt.run([req.params.id]);
    
    // Check if update was successful
    if (result.changes === 0) {
      return res.json({ success: false, message: 'Payout was already processed by another admin' });
    }
    
    // Deduct balance from user
    try {
      await db.prepare('UPDATE users SET balance = balance - ? WHERE user_id = ?').run([payout.amount, payout.user_id]);
    } catch (error) {
      console.error('Error deducting balance during payout approval:', error);
      return res.json({ success: false, message: 'Payout approved but failed to deduct balance. Please manually adjust.' });
    }
    
    await logAdminAction(client, {
      user: req.user,
      action: 'APPROVE_PAYOUT',
      details: `Approved payout #${req.params.id} - $${payout.amount} to user ${payout.user_id}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Payout approved successfully' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/payouts/reject/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { reason } = req.body;
    const payout = await db.prepare('SELECT * FROM payouts WHERE id = ?').get([req.params.id]);
    
    if (!payout) {
      return res.json({ success: false, message: 'Payout not found' });
    }
    
    // Check if already processed
    if (payout.status !== 'pending') {
      const statusMsg = payout.status === 'approved' ? 'already approved and cannot be rejected' : 
                       payout.status === 'rejected' ? 'already rejected' : 
                       `has status: ${payout.status}`;
      return res.json({ success: false, message: `Payout ${statusMsg}` });
    }
    
    const stmt = await db.prepare("UPDATE payouts SET status = 'rejected', rejection_reason = ?, processed_at = CURRENT_TIMESTAMP WHERE id = ? AND status = 'pending'");
    const result = await stmt.run([reason, req.params.id]);
    
    if (result.changes === 0) {
      return res.json({ success: false, message: 'Payout was already processed by another admin' });
    }
    
    // No need to restore balance since it wasn't deducted yet
    
    await logAdminAction(client, {
      user: req.user,
      action: 'REJECT_PAYOUT',
      details: `Rejected payout #${req.params.id}. Reason: ${reason}. Balance restored: $${payout.amount}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Payout rejected and balance restored' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

// ============================================================
// USER MANAGEMENT
// ============================================================
router.get('/users', async (req, res) => {
  const search = req.query.search || '';
  let query = 'SELECT * FROM users';
  let params = [];
  
  if (search) {
    query += ' WHERE user_id LIKE ? OR username LIKE ?';
    params = [`%${search}%`, `%${search}%`];
  }
  
  query += ' ORDER BY created_at DESC LIMIT 100';
  
  const users = await db.prepare(query).all(params);
  res.render('pages/admin/users', { user: req.user, users, search });
});

router.post('/users/ban/:userId', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { reason } = req.body;
    
    const stmt = await db.prepare('UPDATE users SET banned = 1 WHERE user_id = ?');
    await stmt.run([req.params.userId]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'BAN_USER',
      details: `Banned user ${req.params.userId}. Reason: ${reason || 'No reason'}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'User banned successfully' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/users/unban/:userId', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    
    const stmt = await db.prepare('UPDATE users SET banned = 0 WHERE user_id = ?');
    await stmt.run([req.params.userId]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'UNBAN_USER',
      details: `Unbanned user ${req.params.userId}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'User unbanned successfully' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/users/bonus/:userId', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { amount, reason } = req.body;
    
    const stmt = await db.prepare('UPDATE users SET balance = balance + ?, bonus_amount = bonus_amount + ? WHERE user_id = ?');
    await stmt.run([parseFloat(amount), parseFloat(amount), req.params.userId]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'ADD_BONUS',
      details: `Added $${amount} bonus to user ${req.params.userId}. Reason: ${reason}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `Bonus of $${amount} added successfully` });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/users/balance/:userId', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { balance, reason } = req.body;
    const oldBalance = await db.prepare('SELECT balance FROM users WHERE user_id = ?').get([req.params.userId]);
    
    const stmt = await db.prepare('UPDATE users SET balance = ? WHERE user_id = ?');
    await stmt.run([parseFloat(balance), req.params.userId]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'EDIT_USER_BALANCE',
      details: `Changed user ${req.params.userId} balance from $${oldBalance?.balance || 0} to $${balance}. Reason: ${reason || 'Manual adjustment'}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `Balance updated to $${balance}` });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/recalculate-balances', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const users = await db.prepare('SELECT user_id, balance FROM users').all([]);
    let updatedCount = 0;
    let totalDifference = 0;

    for (const user of users) {
      const userInfo = await db.prepare('SELECT bonus_amount FROM users WHERE user_id = ?').get([user.user_id]);
      const bonusAmount = userInfo?.bonus_amount || 0;

      const submissions = await db.prepare(`
        SELECT s.*, c.rate_per_1k, c.minimum_views 
        FROM submissions s
        JOIN campaigns c ON s.campaign_id = c.id
        WHERE s.user_id = ? AND s.status = 'approved'
      `).all([user.user_id]);

      let calculatedBalance = bonusAmount;

      for (const submission of submissions) {
        const minimumViews = submission.minimum_views || 0;
        if (submission.views >= minimumViews) {
          calculatedBalance += (submission.views / 1000) * submission.rate_per_1k;
        }
      }

      const approvedPayouts = await db.prepare(`
        SELECT COALESCE(SUM(amount), 0) as total 
        FROM payouts 
        WHERE user_id = ? AND status = 'approved'
      `).get([user.user_id]);

      calculatedBalance -= approvedPayouts.total;

      const difference = Math.abs(calculatedBalance - (user.balance || 0));
      
      if (difference > 0.01) {
        await db.prepare('UPDATE users SET balance = ? WHERE user_id = ?')
          .run([calculatedBalance, user.user_id]);
        updatedCount++;
        totalDifference += difference;
      }
    }

    await logAdminAction(client, {
      user: req.user,
      action: 'RECALCULATE_BALANCES',
      details: `Recalculated all user balances. Updated ${updatedCount}/${users.length} users with total discrepancy of $${parseFloat(totalDifference || 0).toFixed(2)}`,
      ip: req.ip,
      req
    });

    res.json({ 
      success: true, 
      message: `✅ Recalculated ${users.length} user balances. Updated ${updatedCount} users with total discrepancy of $${parseFloat(totalDifference || 0).toFixed(2)}` 
    });
  } catch (error) {
    console.error('Recalculate balances error:', error);
    res.json({ success: false, message: error.message });
  }
});

// ============================================================
// ACCOUNT VERIFICATION
// ============================================================
router.post('/accounts/verify/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    
    const stmt = await db.prepare(`
      UPDATE social_accounts 
      SET verification_status = 'verified', verified_at = CURRENT_TIMESTAMP 
      WHERE id = ?
    `);
    await stmt.run([req.params.id]);
    
    const account = await db.prepare('SELECT * FROM social_accounts WHERE id = ?').get([req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'VERIFY_ACCOUNT',
      details: `Verified ${account.platform} account for user ${account.user_id}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Account verified successfully' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/accounts/reject/:id', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    
    const stmt = await db.prepare(`
      UPDATE social_accounts 
      SET verification_status = 'rejected' 
      WHERE id = ?
    `);
    await stmt.run([req.params.id]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'REJECT_ACCOUNT_VERIFICATION',
      details: `Rejected account verification #${req.params.id}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: 'Verification rejected' });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/accounts/manual/verify', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { user_id, platform } = req.body;
    
    const account = await db.prepare(`
      SELECT * FROM social_accounts 
      WHERE user_id = ? AND platform = ?
    `).get([user_id, platform]);
    
    if (!account) {
      return res.json({ success: false, message: 'Account not found for this user and platform' });
    }
    
    const stmt = await db.prepare(`
      UPDATE social_accounts 
      SET verification_status = 'verified', verified_at = CURRENT_TIMESTAMP 
      WHERE user_id = ? AND platform = ?
    `);
    await stmt.run([user_id, platform]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'MANUAL_VERIFY_ACCOUNT',
      details: `Manually verified ${platform} for user ${user_id}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `✅ Successfully verified ${platform} account for user ${user_id}` });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

router.post('/accounts/manual/unverify', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { user_id, platform } = req.body;
    
    const account = await db.prepare(`
      SELECT * FROM social_accounts 
      WHERE user_id = ? AND platform = ?
    `).get([user_id, platform]);
    
    if (!account) {
      return res.json({ success: false, message: 'Account not found for this user and platform' });
    }
    
    const stmt = await db.prepare(`
      UPDATE social_accounts 
      SET verification_status = 'pending', verified_at = NULL 
      WHERE user_id = ? AND platform = ?
    `);
    await stmt.run([user_id, platform]);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'UNVERIFY_ACCOUNT',
      details: `Removed verification from ${platform} for user ${user_id}`,
      ip: req.ip,
      req
    });
    
    res.json({ success: true, message: `❌ Removed verification from ${platform} account for user ${user_id}` });
  } catch (error) {
    res.json({ success: false, message: error.message });
  }
});

// ============================================================
// STATISTICS & ANALYTICS
// ============================================================
router.get('/stats', async (req, res) => {
  try {
    const { campaign, platform, status } = req.query;
    
    const overallStats = {
      totalUsers: await db.prepare('SELECT COUNT(*) as count FROM users').get(),
      totalSubmissions: await db.prepare('SELECT COUNT(*) as count FROM submissions').get(),
      totalCampaigns: await db.prepare('SELECT COUNT(*) as count FROM campaigns').get(),
      totalEarnings: await db.prepare("SELECT SUM(amount) as total FROM payouts WHERE status = 'approved'").get(),
      totalViews: await db.prepare("SELECT SUM(views) as total FROM submissions WHERE status = 'approved'").get(),
      totalBudget: await db.prepare("SELECT SUM(total_budget) as total FROM campaigns WHERE status = 'active'").get(),
      totalBudgetSpent: await db.prepare("SELECT SUM(budget_spent) as total FROM campaigns WHERE status = 'active'").get()
    };
    
    const campaignStats = await db.prepare(`
      SELECT 
        c.id,
        c.name,
        c.total_budget,
        c.budget_spent,
        c.rate_per_1k,
        c.status,
        c.platforms,
        COUNT(DISTINCT cm.user_id) as members,
        COUNT(DISTINCT CASE WHEN s.status = 'approved' THEN s.id END) as approved_submissions,
        COUNT(DISTINCT s.id) as total_submissions,
        COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
      FROM campaigns c
      LEFT JOIN campaign_members cm ON c.id = cm.campaign_id
      LEFT JOIN submissions s ON c.id = s.campaign_id
      GROUP BY c.id
      ORDER BY c.created_at DESC
    `).all();
    
    // Calculate RPM and projected views for each campaign
    const enhancedCampaignStats = campaignStats.map(c => {
      const totalBudget = parseFloat(c.total_budget || 0);
      const budgetSpent = parseFloat(c.budget_spent || 0);
      const totalViews = parseInt(c.total_views || 0);
      const ratePerK = parseFloat(c.rate_per_1k || 0);
      
      const budgetLeft = totalBudget - budgetSpent;
      const rpm = totalViews > 0 ? ((budgetSpent / totalViews) * 1000) : ratePerK;
      const projectedTotalViews = totalBudget > 0 ? ((totalBudget / (ratePerK || 1)) * 1000) : 0;
      const projectedRemainingViews = budgetLeft > 0 ? ((budgetLeft / (ratePerK || 1)) * 1000) : 0;
      const percentUsed = totalBudget > 0 ? ((budgetSpent / totalBudget) * 100) : 0;
      
      return {
        ...c,
        budget_left: budgetLeft,
        rpm: rpm,
        projected_total_views: Math.floor(projectedTotalViews),
        projected_remaining_views: Math.floor(projectedRemainingViews),
        percent_used: percentUsed
      };
    });
    
    const topUsers = await db.prepare(`
      SELECT 
        u.user_id,
        u.username,
        u.balance,
        COUNT(CASE WHEN s.status = 'approved' THEN s.id END) as approved_submissions,
        COUNT(s.id) as total_submissions,
        COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
      FROM users u
      LEFT JOIN submissions s ON u.user_id = s.user_id
      GROUP BY u.user_id, u.username, u.balance
      HAVING total_views > 0
      ORDER BY total_views DESC
      LIMIT 10
    `).all();
    
    // Get all campaigns for filter dropdown
    const allCampaigns = await db.prepare('SELECT id, name FROM campaigns ORDER BY name').all([]);
    
    res.render('pages/admin/stats', { 
      user: req.user, 
      overallStats, 
      campaignStats: enhancedCampaignStats, 
      topUsers,
      allCampaigns,
      filters: { campaign, platform, status }
    });
  } catch (error) {
    console.error('Stats error:', error);
    res.status(500).send('Error loading statistics');
  }
});

// ============================================================
// EXPORT DATA
// ============================================================
router.get('/export', async (req, res) => {
  const allCampaigns = await db.prepare('SELECT id, name FROM campaigns ORDER BY name').all([]);
  res.render('pages/admin/export', { user: req.user, allCampaigns });
});

router.get('/export/campaigns', async (req, res) => {
  try {
    const campaigns = await db.prepare(`
      SELECT 
        c.*,
        COUNT(DISTINCT cm.user_id) as members,
        COUNT(DISTINCT CASE WHEN s.status = 'approved' THEN s.id END) as approved_submissions,
        COUNT(DISTINCT s.id) as total_submissions,
        COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
      FROM campaigns c
      LEFT JOIN campaign_members cm ON c.id = cm.campaign_id
      LEFT JOIN submissions s ON c.id = s.campaign_id
      GROUP BY c.id
    `).all();
    
    let csv = 'ID,Name,Type,Platforms,Rate per 1K,Total Budget,Budget Spent,Budget Left,RPM,Projected Total Views,Total Views,Status,Members,Submissions,Created\n';
    campaigns.forEach(c => {
      const budgetLeft = (c.total_budget || 0) - (c.budget_spent || 0);
      const rpm = c.total_views > 0 ? ((c.budget_spent / c.total_views) * 1000) : (c.rate_per_1k || 0);
      const projectedViews = (c.total_budget || 0) > 0 ? ((c.total_budget / (c.rate_per_1k || 1)) * 1000) : 0;
      
      csv += `${c.id},"${c.name}","${c.type}","${c.platforms}",${c.rate_per_1k},${c.total_budget || 0},${(c.budget_spent || 0).toFixed(2)},${parseFloat(budgetLeft || 0).toFixed(2)},${parseFloat(rpm || 0).toFixed(3)},${Math.floor(projectedViews)},${c.total_views},"${c.status}",${c.members},${c.approved_submissions},"${c.created_at}"\n`;
    });
    
    res.setHeader('Content-Type', 'text/csv');
    res.setHeader('Content-Disposition', 'attachment; filename=campaigns_detailed.csv');
    res.send(csv);
  } catch (error) {
    res.status(500).send('Export failed');
  }
});

router.get('/export/submissions', async (req, res) => {
  try {
    const { campaign, platform, status, user_id, min_views, date_from, date_to } = req.query;
    
    let query = `SELECT s.*, c.name as campaign_name, c.rate_per_1k, u.username FROM submissions s JOIN campaigns c ON s.campaign_id = c.id JOIN users u ON s.user_id = u.user_id WHERE 1=1`;
    const params = [];
    
    if (campaign) {
      query += ` AND s.campaign_id = ?`;
      params.push(campaign);
    }
    if (platform) {
      query += ` AND s.platform = ?`;
      params.push(platform);
    }
    if (status) {
      query += ` AND s.status = ?`;
      params.push(status);
    }
    if (user_id) {
      query += ` AND s.user_id = ?`;
      params.push(user_id);
    }
    if (min_views) {
      query += ` AND s.views >= ?`;
      params.push(parseInt(min_views));
    }
    if (date_from) {
      query += ` AND DATE(s.submitted_at) >= ?`;
      params.push(date_from);
    }
    if (date_to) {
      query += ` AND DATE(s.submitted_at) <= ?`;
      params.push(date_to);
    }
    
    query += ` ORDER BY s.submitted_at DESC`;
    
    const submissions = await db.prepare(query).all(params);
    
    let csv = 'ID,Campaign,Username,User ID,Platform,Link,Views,Earnings,Status,Submitted,Reviewed\n';
    submissions.forEach(s => {
      const earnings = s.status === 'approved' ? ((s.views / 1000) * s.rate_per_1k).toFixed(2) : '0.00';
      csv += `${s.id},"${s.campaign_name}","${s.username}","${s.user_id}","${s.platform}","${s.video_link}",${s.views},${earnings},"${s.status}","${s.submitted_at}","${s.reviewed_at || ''}"\n`;
    });
    
    res.setHeader('Content-Type', 'text/csv');
    res.setHeader('Content-Disposition', `attachment; filename=submissions_export_${Date.now()}.csv`);
    res.send(csv);
  } catch (error) {
    console.error('Export error:', error);
    res.status(500).send('Export failed');
  }
});

router.get('/export/payouts', async (req, res) => {
  try {
    const { status, min_amount, date_from, date_to } = req.query;
    
    let query = `SELECT p.*, u.username, u.payout_method, u.payout_address FROM payouts p JOIN users u ON p.user_id = u.user_id WHERE 1=1`;
    const params = [];
    
    if (status) {
      query += ` AND p.status = ?`;
      params.push(status);
    }
    if (min_amount) {
      query += ` AND p.amount >= ?`;
      params.push(parseFloat(min_amount));
    }
    if (date_from) {
      query += ` AND DATE(p.requested_at) >= ?`;
      params.push(date_from);
    }
    if (date_to) {
      query += ` AND DATE(p.requested_at) <= ?`;
      params.push(date_to);
    }
    
    query += ` ORDER BY p.requested_at DESC`;
    
    const payouts = await db.prepare(query).all(params);
    
    let csv = 'ID,Username,User ID,Amount,Payout Method,Payout Address,Status,Requested,Processed\n';
    payouts.forEach(p => {
      csv += `${p.id},"${p.username}","${p.user_id}",${p.amount},"${p.payout_method || ''}","${p.payout_address || ''}","${p.status}","${p.requested_at}","${p.processed_at || ''}"\n`;
    });
    
    res.setHeader('Content-Type', 'text/csv');
    res.setHeader('Content-Disposition', `attachment; filename=payouts_export_${Date.now()}.csv`);
    res.send(csv);
  } catch (error) {
    res.status(500).send('Export failed');
  }
});

router.get('/export/users', async (req, res) => {
  try {
    const { banned, min_balance, min_submissions } = req.query;
    
    let query = `
      SELECT u.user_id, u.username, u.balance, u.bonus_amount, u.payout_method, u.payout_address, u.banned, u.created_at,
             COUNT(DISTINCT s.id) as total_submissions,
             COUNT(DISTINCT CASE WHEN s.status = 'approved' THEN s.id END) as approved_submissions,
             COALESCE(SUM(CASE WHEN s.status = 'approved' THEN s.views ELSE 0 END), 0) as total_views
      FROM users u
      LEFT JOIN submissions s ON u.user_id = s.user_id
      WHERE 1=1
    `;
    const params = [];
    
    if (banned !== undefined && banned !== '') {
      query += ` AND u.banned = ?`;
      params.push(parseInt(banned));
    }
    if (min_balance) {
      query += ` AND u.balance >= ?`;
      params.push(parseFloat(min_balance));
    }
    
    query += ` GROUP BY u.user_id, u.username, u.balance, u.bonus_amount, u.payout_method, u.payout_address, u.banned, u.created_at`;
    
    if (min_submissions) {
      query += ` HAVING total_submissions >= ?`;
      params.push(parseInt(min_submissions));
    }
    
    query += ` ORDER BY u.created_at DESC`;
    
    const users = await db.prepare(query).all(params);
    
    let csv = 'User ID,Username,Balance,Bonus Amount,Payout Method,Payout Address,Total Submissions,Approved Submissions,Total Views,Banned,Created\n';
    users.forEach(u => {
      csv += `"${u.user_id}","${u.username}",${u.balance || 0},${u.bonus_amount || 0},"${u.payout_method || ''}","${u.payout_address || ''}",${u.total_submissions},${u.approved_submissions},${u.total_views},${u.banned},"${u.created_at}"\n`;
    });
    
    res.setHeader('Content-Type', 'text/csv');
    res.setHeader('Content-Disposition', `attachment; filename=users_export_${Date.now()}.csv`);
    res.send(csv);
  } catch (error) {
    console.error('Export error:', error);
    res.status(500).send('Export failed');
  }
});

// ============================================================
// VIEW USER EARNINGS
// ============================================================
router.get('/earnings/:userId', async (req, res) => {
  try {
    const user = await db.prepare('SELECT * FROM users WHERE user_id = ?').get([req.params.userId]);
    if (!user) {
      return res.status(404).send('User not found');
    }

    const submissions = await db.prepare(`
      SELECT s.*, c.name as campaign_name, c.rate_per_1k, c.minimum_views
      FROM submissions s
      JOIN campaigns c ON s.campaign_id = c.id
      WHERE s.user_id = ?
      ORDER BY s.submitted_at DESC
    `).all([req.params.userId]);

    const payouts = await db.prepare(`
      SELECT * FROM payouts
      WHERE user_id = ?
      ORDER BY requested_at DESC
    `).all([req.params.userId]);

    // Calculate total earned (need async for campaign lookup)
    const approvedSubmissions = submissions.filter(s => s.status === 'approved');
    let totalEarned = 0;
    for (const s of approvedSubmissions) {
      const campaign = await db.prepare('SELECT rate_per_1k, minimum_views FROM campaigns WHERE id = ?').get([s.campaign_id]);
      const minimumViews = parseInt(campaign?.minimum_views || 0);
      
      // Only count earnings if views >= minimum_views
      if (s.views >= minimumViews) {
        totalEarned += (s.views / 1000) * parseFloat(campaign.rate_per_1k || 0);
      }
    }
    
    const stats = {
      totalSubmissions: submissions.length,
      approvedSubmissions: approvedSubmissions.length,
      totalViews: approvedSubmissions.reduce((sum, s) => sum + (parseInt(s.views) || 0), 0),
      totalEarned,
      totalPaidOut: payouts.filter(p => p.status === 'approved').reduce((sum, p) => sum + parseFloat(p.amount || 0), 0),
      pendingPayouts: payouts.filter(p => p.status === 'pending').reduce((sum, p) => sum + parseFloat(p.amount || 0), 0),
      currentBalance: parseFloat(user.balance || 0)
    };

    res.render('pages/admin/earnings', { user: req.user, targetUser: user, submissions, payouts, stats });
  } catch (error) {
    console.error('Earnings page error:', error);
    res.status(500).send('Error loading earnings');
  }
});

// ============================================================
// BUDGET REPORTS
// ============================================================
router.get('/budget-reports', async (req, res) => {
  try {
    const campaigns = await db.prepare(`
      SELECT * FROM campaigns 
      WHERE status = 'active'
      ORDER BY created_at DESC
    `).all();

    const campaignStats = await Promise.all(campaigns.map(async campaign => {
      const stats = await db.prepare(`
        SELECT 
          COUNT(*) as total,
          COUNT(CASE WHEN status = 'approved' THEN 1 END) as approved,
          COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending,
          COALESCE(SUM(CASE WHEN status = 'approved' THEN views ELSE 0 END), 0) as total_views
        FROM submissions 
        WHERE campaign_id = ?
      `).get([campaign.id]);

      const budgetSpent = parseFloat(campaign.budget_spent || 0);
      const budgetRemaining = parseFloat(campaign.total_budget || 0) - budgetSpent;
      const budgetPercent = campaign.total_budget > 0 ? (budgetSpent / parseFloat(campaign.total_budget)) * 100 : 0;

      return {
        ...campaign,
        total: parseInt(stats.total || 0),
        approved: parseInt(stats.approved || 0),
        pending: parseInt(stats.pending || 0),
        total_views: parseInt(stats.total_views || 0),
        budgetSpent,
        budgetRemaining,
        budgetPercent,
        avgViewsPerClip: parseInt(stats.approved) > 0 ? Math.floor(parseInt(stats.total_views) / parseInt(stats.approved)) : 0
      };
    }));

    res.render('pages/admin/budget-reports', { user: req.user, campaigns: campaignStats });
  } catch (error) {
    console.error('Budget reports page error:', error);
    res.status(500).send('Error loading budget reports');
  }
});

// ============================================================
// DATABASE MANAGEMENT (DEVELOPER ONLY)
// ============================================================
router.post('/database/reset', async (req, res) => {
  try {
    const client = req.app.get('discordClient');
    const { confirmation } = req.body;
    
    if (req.user.id !== process.env.DEVELOPER_ID) {
      return res.json({ success: false, message: 'Unauthorized: Only the developer can reset the database' });
    }
    
    if (confirmation !== 'RESET DATABASE') {
      return res.json({ success: false, message: 'Invalid confirmation phrase' });
    }
    
    const result = resetDatabase(req.user.id);
    
    await logAdminAction(client, {
      user: req.user,
      action: 'RESET_DATABASE',
      details: 'Database completely reset with backup created',
      ip: req.ip,
      req
    });
    
    res.json({ 
      success: true, 
      message: '✅ Database reset successfully! All data has been cleared and a backup has been created.',
      backupPath: result.backupPath
    });
  } catch (error) {
    console.error('Database reset error:', error);
    res.json({ success: false, message: 'Failed to reset database: ' + error.message });
  }
});

module.exports = router;
