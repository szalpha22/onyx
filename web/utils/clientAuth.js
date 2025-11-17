const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const { db } = require('../../src/database/init');

if (!process.env.JWT_SECRET) {
  console.error('❌ FATAL ERROR: JWT_SECRET environment variable is not set!');
  console.error('❌ Client authentication requires a secure JWT_SECRET to prevent token forgery.');
  console.error('❌ Please set JWT_SECRET in your environment variables before starting the server.');
  process.exit(1);
}

const JWT_SECRET = process.env.JWT_SECRET;
const JWT_EXPIRES_IN = '7d';

async function hashPassword(password) {
  const saltRounds = 10;
  return await bcrypt.hash(password, saltRounds);
}

async function comparePassword(password, hash) {
  return await bcrypt.compare(password, hash);
}

async function generateToken(clientId, username, req = null) {
  const token = jwt.sign(
    { clientId, username, type: 'client' },
    JWT_SECRET,
    { expiresIn: JWT_EXPIRES_IN }
  );

  const expiresAt = new Date(Date.now() + 7 * 24 * 60 * 60 * 1000);
  const ipAddress = req ? (req.headers['x-forwarded-for'] || req.socket.remoteAddress) : null;
  const userAgent = req ? req.headers['user-agent'] : null;

  await db.prepare(`
    INSERT INTO client_sessions (client_id, token, ip_address, user_agent, expires_at)
    VALUES (?, ?, ?, ?, ?)
  `).run([clientId, token, ipAddress, userAgent, expiresAt]);

  return token;
}

async function verifyToken(token) {
  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    
    const session = await db.prepare(`
      SELECT * FROM client_sessions 
      WHERE token = ? AND revoked_at IS NULL AND expires_at > CURRENT_TIMESTAMP
    `).get([token]);
    
    if (!session) {
      return null;
    }
    
    return decoded;
  } catch (error) {
    return null;
  }
}

async function revokeToken(token) {
  try {
    await db.prepare(`
      UPDATE client_sessions 
      SET revoked_at = CURRENT_TIMESTAMP 
      WHERE token = ?
    `).run([token]);
    return true;
  } catch (error) {
    console.error('Token revocation error:', error);
    return false;
  }
}

module.exports = {
  hashPassword,
  comparePassword,
  generateToken,
  verifyToken,
  revokeToken
};
