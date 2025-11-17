const cron = require('node-cron');
const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');

const BACKUP_DIR = path.join(__dirname, '../backups');
const BACKUP_FILE = path.join(BACKUP_DIR, 'database_backup.sql');
const TEMP_BACKUP_FILE = path.join(BACKUP_DIR, 'database_backup.sql.tmp');

async function backupDatabase() {
  try {
    if (!fs.existsSync(BACKUP_DIR)) {
      fs.mkdirSync(BACKUP_DIR, { recursive: true });
    }

    console.log('💾 Creating database backup...');
    
    const dbUrl = process.env.DATABASE_URL;
    if (!dbUrl) {
      console.error('❌ DATABASE_URL not found');
      return;
    }

    // Create backup to temp file first
    const writeStream = fs.createWriteStream(TEMP_BACKUP_FILE);
    const pgDump = spawn('pg_dump', [dbUrl]);

    pgDump.stdout.pipe(writeStream);

    let stderr = '';
    pgDump.stderr.on('data', (data) => {
      stderr += data.toString();
    });

    await new Promise((resolve, reject) => {
      pgDump.on('close', (code) => {
        writeStream.end();
        if (code === 0) {
          resolve();
        } else {
          reject(new Error(`pg_dump exited with code ${code}: ${stderr}`));
        }
      });
      pgDump.on('error', reject);
    });

    // Atomically replace old backup with new one
    if (fs.existsSync(BACKUP_FILE)) {
      fs.unlinkSync(BACKUP_FILE);
    }
    fs.renameSync(TEMP_BACKUP_FILE, BACKUP_FILE);

    const stats = fs.statSync(BACKUP_FILE);
    const fileSizeMB = (stats.size / (1024 * 1024)).toFixed(2);
    console.log(`✅ Database backup created successfully (${fileSizeMB} MB)`);
  } catch (error) {
    console.error('❌ Database backup failed:', error.message);
    
    // Clean up temp file on error
    if (fs.existsSync(TEMP_BACKUP_FILE)) {
      fs.unlinkSync(TEMP_BACKUP_FILE);
    }
  }
}

function startDatabaseBackup() {
  console.log('✅ Database backup scheduler started (runs every 10 minutes)');
  
  cron.schedule('*/10 * * * *', async () => {
    await backupDatabase();
  });
}

module.exports = { startDatabaseBackup, backupDatabase };
