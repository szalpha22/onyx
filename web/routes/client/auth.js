const express = require('express');
const router = express.Router();
const { db } = require('../../../src/database/init');
const { comparePassword, generateToken, revokeToken } = require('../../utils/clientAuth');
const { getRealClientIP } = require('../../../src/utils/ipUtils');
const { logClientLogin, parseUserAgent } = require('../../../src/utils/loginLogger');

router.get('/login', (req, res) => {
  if (req.cookies.clientToken) {
    return res.redirect('/client/dashboard');
  }
  res.render('pages/client/login', { user: null, error: null });
});

router.post('/login', async (req, res) => {
  try {
    const { username, password } = req.body;

    if (!username || !password) {
      return res.render('pages/client/login', { user: null, error: 'Username and password are required' });
    }

    const client = await db.prepare('SELECT * FROM clients WHERE username = ?').get([username]);

    if (!client) {
      return res.render('pages/client/login', { user: null, error: 'Invalid username or password' });
    }

    if (client.active !== 1) {
      return res.render('pages/client/login', { user: null, error: 'Account is deactivated. Contact support.' });
    }

    const isValidPassword = await comparePassword(password, client.password_hash);

    if (!isValidPassword) {
      return res.render('pages/client/login', { user: null, error: 'Invalid username or password' });
    }

    await db.prepare('UPDATE clients SET last_login = CURRENT_TIMESTAMP WHERE id = ?').run([client.id]);

    const token = await generateToken(client.id, client.username, req);

    res.cookie('clientToken', token, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      maxAge: 7 * 24 * 60 * 60 * 1000
    });

    // Log client login
    try {
      const userAgent = req.headers['user-agent'] || '';
      const ip = getRealClientIP(req);
      const { device, browser, os } = parseUserAgent(userAgent);

      // Get Discord bot client from the app
      const discordClient = req.app.get('discordClient');
      
      if (discordClient) {
        await logClientLogin(discordClient, {
          username: client.username,
          clientId: client.id,
          companyName: client.company_name,
          email: client.email,
          ip: ip,
          userAgent: userAgent,
          device: device,
          browser: browser,
          os: os,
          timestamp: Date.now()
        });
      }
    } catch (error) {
      console.error('Error logging client login:', error);
    }

    res.redirect('/client/dashboard');
  } catch (error) {
    console.error('Client login error:', error);
    res.render('pages/client/login', { user: null, error: 'Login failed. Please try again.' });
  }
});

router.get('/logout', async (req, res) => {
  const token = req.cookies.clientToken;
  if (token) {
    await revokeToken(token);
  }
  res.clearCookie('clientToken');
  res.redirect('/client/login');
});

module.exports = router;
