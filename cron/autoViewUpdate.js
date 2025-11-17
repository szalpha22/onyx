const cron = require('node-cron');
const { db } = require('../src/database/init');
const { getYouTubeViews } = require('../src/services/youtube');
const { getTikTokViews } = require('../src/services/tiktok');
const { getInstagramViews } = require('../src/services/instagram');
const { getTwitterViews } = require('../src/services/twitter');
const { updateCampaignBudget } = require('../src/services/budgetTracker');

function getRandomDelay(platform) {
  // Instagram/TikTok: spread over 30 minutes (1800000ms) to avoid rate limits
  // YouTube/Twitter: can be faster, spread over 15 minutes
  const maxDelay = (platform === 'Instagram' || platform === 'TikTok') 
    ? 30 * 60 * 1000  // 30 minutes
    : 15 * 60 * 1000; // 15 minutes
    
  return Math.floor(Math.random() * maxDelay);
}

async function updateSingleSubmission(submission) {
  try {
    let newViews = 0;
    
    switch (submission.platform.toLowerCase()) {
      case 'youtube':
        newViews = await getYouTubeViews(submission.video_link);
        break;
      case 'tiktok':
        console.log(`⏭️ Skipping TikTok submission #${submission.id} (auto-update disabled)`);
        return;
      case 'instagram':
        console.log(`⏭️ Skipping Instagram submission #${submission.id} (auto-update disabled)`);
        return;
      case 'twitter':
      case 'x':
        newViews = await getTwitterViews(submission.video_link);
        break;
      default:
        console.log(`Unknown platform: ${submission.platform}`);
        return;
    }

    if (newViews > 0 && newViews !== submission.views) {
      const oldViews = submission.views;
      const viewIncrease = newViews - oldViews;
      
      await db.prepare('UPDATE submissions SET views = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?')
        .run([newViews, submission.id]);
      
      await db.prepare('INSERT INTO view_logs (submission_id, views, platform, checked_at) VALUES (?, ?, ?, CURRENT_TIMESTAMP)')
        .run([submission.id, newViews, submission.platform]);

      // Get campaign and update budget/earnings for the view increase
      const campaign = await db.prepare('SELECT * FROM campaigns WHERE id = ?').get([submission.campaign_id]);
      const minimumViews = campaign?.minimum_views || 0;
      
      // Update campaign budget with view increase
      updateCampaignBudget(submission.campaign_id, viewIncrease);
      
      // Update user earnings if views increased and are above minimum
      if (viewIncrease > 0 && newViews >= minimumViews) {
        // Only add earnings for the new views if total views are above minimum
        const earningsIncrease = (viewIncrease / 1000) * (campaign?.rate_per_1k || 0);
        await db.prepare('UPDATE users SET balance = balance + ? WHERE user_id = ?')
          .run([earningsIncrease, submission.user_id]);
        console.log(`✅ Updated submission #${submission.id}: ${oldViews} → ${newViews} views (+$${earningsIncrease.toFixed(2)})`);
      } else {
        console.log(`✅ Updated submission #${submission.id}: ${oldViews} → ${newViews} views (no earnings - below minimum)`);
      }
    } else if (newViews === 0) {
      console.log(`⚠️ Submission #${submission.id} (${submission.platform}) returned 0 views - may need manual check`);
    }
  } catch (error) {
    console.error(`Error updating submission #${submission.id}:`, error.message);
  }
}

async function scheduleRandomUpdates() {
  try {
    // Get all submissions from active campaigns
    const submissions = await db.prepare(`
      SELECT s.* 
      FROM submissions s
      JOIN campaigns c ON s.campaign_id = c.id
      WHERE c.status = 'active' AND s.status IN ('approved', 'pending')
      ORDER BY s.updated_at ASC
    `).all();

    console.log(`📊 Scheduling random updates for ${submissions.length} submissions from active campaigns`);

    // Group submissions by platform
    const byPlatform = {
      Instagram: [],
      TikTok: [],
      YouTube: [],
      Twitter: []
    };

    submissions.forEach(sub => {
      const platform = sub.platform.charAt(0).toUpperCase() + sub.platform.slice(1).toLowerCase();
      if (byPlatform[platform]) {
        byPlatform[platform].push(sub);
      }
    });

    // Instagram and TikTok auto-update disabled (manual approval required)
    if (byPlatform.Instagram.length > 0) {
      console.log(`⏭️ Skipping ${byPlatform.Instagram.length} Instagram submission(s) (auto-update disabled)`);
    }
    if (byPlatform.TikTok.length > 0) {
      console.log(`⏭️ Skipping ${byPlatform.TikTok.length} TikTok submission(s) (auto-update disabled)`);
    }

    // YouTube and Twitter can be scheduled more aggressively
    byPlatform.YouTube.forEach(submission => {
      const delay = Math.floor(Math.random() * 15 * 60 * 1000);
      setTimeout(() => updateSingleSubmission(submission), delay);
      console.log(`⏰ YouTube #${submission.id} scheduled in ${Math.floor(delay / 60000)} minutes`);
    });

    byPlatform.Twitter.forEach(submission => {
      const delay = Math.floor(Math.random() * 15 * 60 * 1000);
      setTimeout(() => updateSingleSubmission(submission), delay);
      console.log(`⏰ Twitter #${submission.id} scheduled in ${Math.floor(delay / 60000)} minutes`);
    });

  } catch (error) {
    console.error('Error scheduling random updates:', error);
  }
}

function startAutoViewUpdate() {
  // Run every 60 minutes
  cron.schedule('0 * * * *', () => {
    console.log('🔄 Starting hourly random view updates...');
    scheduleRandomUpdates();
  });

  // Run immediately on startup
  console.log('✅ Auto view update started (runs every 60 minutes with random delays)');
  console.log('ℹ️  Instagram and TikTok auto-updates are disabled - manual approval required');
  setTimeout(() => scheduleRandomUpdates(), 5000); // Start after 5 seconds
}

module.exports = { startAutoViewUpdate };
