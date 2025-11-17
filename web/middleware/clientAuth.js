const { verifyToken } = require('../utils/clientAuth');
const { db } = require('../../src/database/init');

async function requireClientAuth(req, res, next) {
  try {
    const token = req.cookies.clientToken || req.headers.authorization?.replace('Bearer ', '');
    
    if (!token) {
      return res.redirect('/client/login');
    }

    const decoded = await verifyToken(token);
    if (!decoded || decoded.type !== 'client') {
      res.clearCookie('clientToken');
      return res.redirect('/client/login');
    }

    const client = await db.prepare('SELECT * FROM clients WHERE id = ? AND active = 1').get([decoded.clientId]);
    
    if (!client) {
      res.clearCookie('clientToken');
      return res.redirect('/client/login');
    }

    req.client = {
      id: client.id,
      username: client.username,
      email: client.email,
      company_name: client.company_name
    };

    next();
  } catch (error) {
    console.error('Client auth error:', error);
    res.clearCookie('clientToken');
    return res.redirect('/client/login');
  }
}

async function optionalClientAuth(req, res, next) {
  try {
    const token = req.cookies.clientToken || req.headers.authorization?.replace('Bearer ', '');
    
    if (token) {
      const decoded = await verifyToken(token);
      if (decoded && decoded.type === 'client') {
        const client = await db.prepare('SELECT * FROM clients WHERE id = ? AND active = 1').get([decoded.clientId]);
        if (client) {
          req.client = {
            id: client.id,
            username: client.username,
            email: client.email,
            company_name: client.company_name
          };
        }
      }
    }
    next();
  } catch (error) {
    next();
  }
}

module.exports = {
  requireClientAuth,
  optionalClientAuth
};
