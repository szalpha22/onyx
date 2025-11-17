const cron = require('node-cron');
const { db } = require('../src/database/init');
const { EmbedBuilder } = require('discord.js');

async function updateBudgetReport(client, campaign) {
  try {
    if (!campaign.budget_report_message_id || !campaign.budget_report_channel_id) {
      return;
    }

    const channel = await client.channels.fetch(campaign.budget_report_channel_id).catch(() => null);
    if (!channel) {
      console.log(`Budget report channel not found for campaign: ${campaign.name}`);
      return;
    }

    const message = await channel.messages.fetch(campaign.budget_report_message_id).catch(() => null);
    if (!message) {
      console.log(`Budget report message not found for campaign: ${campaign.name}`);
      // Clear the stored message ID since it doesn't exist
      await db.prepare('UPDATE campaigns SET budget_report_message_id = NULL, budget_report_channel_id = NULL WHERE id = ?')
        .run([campaign.id]);
      return;
    }

    // Get fresh submission stats
    const statsRaw = await db.prepare(`
      SELECT 
        COUNT(*) as total,
        COUNT(CASE WHEN status = 'approved' THEN 1 END) as approved,
        COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending,
        COALESCE(SUM(CASE WHEN status = 'approved' THEN views ELSE 0 END), 0) as total_views
      FROM submissions 
      WHERE campaign_id = ?
    `).get([campaign.id]);

    const stats = {
      total: parseInt(statsRaw.total) || 0,
      approved: parseInt(statsRaw.approved) || 0,
      pending: parseInt(statsRaw.pending) || 0,
      total_views: parseInt(statsRaw.total_views) || 0
    };

    const totalBudget = parseFloat(campaign.total_budget) || 0;
    const ratePerK = parseFloat(campaign.rate_per_1k) || 0;
    
    // Calculate budget spent from ACTUAL approved submissions
    const budgetSpent = (stats.total_views / 1000) * ratePerK;
    
    // Update the campaign's budget_spent in database
    await db.prepare('UPDATE campaigns SET budget_spent = ? WHERE id = ?')
      .run([budgetSpent, campaign.id]);
    
    const budgetRemaining = totalBudget - budgetSpent;
    const budgetPercent = totalBudget > 0 ? (budgetSpent / totalBudget) * 100 : 0;

    // Create progress bar (20 chars)
    const filledBars = Math.floor((budgetPercent / 100) * 20);
    const emptyBars = 20 - filledBars;
    const progressBar = '█'.repeat(filledBars) + '░'.repeat(emptyBars);

    // Determine status
    let statusEmoji = '🟢';
    let statusText = 'Budget Healthy';
    if (budgetPercent >= 100) {
      statusEmoji = '🔴';
      statusText = 'Budget Depleted';
    } else if (budgetPercent >= 75) {
      statusEmoji = '🟡';
      statusText = 'Budget Critical';
    } else if (budgetPercent >= 50) {
      statusEmoji = '🟠';
      statusText = 'Budget Warning';
    }

    const avgViewsPerClip = stats.approved > 0 ? Math.floor(stats.total_views / stats.approved) : 0;

    const embed = new EmbedBuilder()
      .setTitle(`🟢 Live Budget Report: ${campaign.name}`)
      .setDescription('Auto-updating every 5 minutes • Campaign budget status and performance')
      .setColor(0xE31E24)
      .addFields(
        {
          name: 'Budget Progress',
          value: `\`\`\`${progressBar} ${budgetPercent.toFixed(1)}%\`\`\``,
          inline: false
        },
        {
          name: '💰 Budget Overview',
          value: `**Total Budget:** $${totalBudget.toFixed(2)}\n**Spent:** $${budgetSpent.toFixed(2)}\n**Remaining:** $${budgetRemaining.toFixed(2)}`,
          inline: true
        },
        {
          name: '📊 Submissions',
          value: `**Total:** ${stats.total}\n**Approved:** ${stats.approved}\n**Pending:** ${stats.pending}`,
          inline: true
        },
        {
          name: '📈 Performance',
          value: `**Total Views:** ${stats.total_views.toLocaleString()}\n**Rate:** $${ratePerK.toFixed(2)}/1K views\n**Avg/Clip:** ${avgViewsPerClip.toLocaleString()}`,
          inline: true
        },
        {
          name: '⚡ Status',
          value: `${statusEmoji} ${statusText}\n**Campaign:** ${campaign.status}\n**Last updated:** <t:${Math.floor(Date.now() / 1000)}:R>`,
          inline: false
        }
      )
      .setTimestamp()
      .setFooter({ text: 'ClipHub Budget Tracker' });

    await message.edit({ embeds: [embed] });
    console.log(`✅ Updated budget report for campaign: ${campaign.name}`);
    console.log(`   📊 Stats: ${stats.total} total, ${stats.approved} approved, ${stats.total_views} views`);
    console.log(`   💰 Budget: $${budgetSpent.toFixed(2)} spent / $${totalBudget.toFixed(2)} total (${budgetPercent.toFixed(1)}%)`);
  } catch (error) {
    console.error(`❌ Error updating budget report for campaign ${campaign.name}:`, error.message);
    console.error(`   Full error:`, error);
  }
}

async function updateAllBudgetReports(client) {
  try {
    const campaigns = await db.prepare(`
      SELECT * FROM campaigns 
      WHERE budget_report_message_id IS NOT NULL 
      AND status = 'active'
    `).all();

    console.log(`🔄 Updating ${campaigns.length} budget report(s)...`);

    for (const campaign of campaigns) {
      await updateBudgetReport(client, campaign);
    }
  } catch (error) {
    console.error('Error in budget report updater:', error);
  }
}

function startBudgetReportUpdater(client) {
  // Run every 5 minutes
  cron.schedule('*/5 * * * *', () => {
    updateAllBudgetReports(client);
  });

  console.log('✅ Budget report updater started (runs every 5 minutes)');
  
  // Run immediately after 10 seconds to update any existing reports
  setTimeout(() => updateAllBudgetReports(client), 10000);
}

module.exports = { startBudgetReportUpdater };
