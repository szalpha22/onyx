# ClipHub - Discord Bot & Web Dashboard

## Overview

ClipHub is a comprehensive Discord bot and web platform designed to streamline video clip campaign management for content creators and agencies. It offers automated tracking, a multi-tier verification system, payout management, and full campaign lifecycle tools across major social media platforms including YouTube, TikTok, Instagram, and Twitter. The platform aims to provide a robust solution for managing creator campaigns efficiently.

## User Preferences

*No specific user preferences recorded yet*

## System Architecture

### UI/UX Decisions
The web dashboard utilizes EJS templating and TailwindCSS for a responsive design. A distinct red/black theme is applied consistently across the client dashboard and main admin interface. Chart.js is integrated for visualizing analytics data.

### Technical Implementations
The project is built on Node.js v20 with Express.js. Discord.js v14 handles all bot functionalities, while Passport.js with Discord OAuth2 manages authentication for the main dashboard. PostgreSQL is used as the primary database for persistent data storage.

### Feature Specifications
- **Discord Bot:** Offers 68 commands for campaign creation, clip submission and tracking, payout requests, moderation (ban, warn, mute), a three-tier verification system, a ticket system, and analytics.
- **Web Dashboard:** Provides a user portal for clip submission, earnings tracking, and account management. An admin panel allows for campaign management, submission approval, and payout processing. It includes real-time stats and public campaign listings.
- **Client Dashboard System:** A fully operational, separate client portal with JWT authentication for brand clients. Features include campaign overview, submissions tracking with export to Excel, an analytics dashboard, and PDF report generation.
- **Automation:**
    - Hourly view tracking of clips via external APIs.
    - Automated social account verification every 30 minutes.
    - Budget tracking with alerts at key milestones (25%, 50%, 75%, 100%).
    - Persistent messages auto-recreate important Discord embeds.

### System Design Choices
- **Port Configuration:** The web dashboard runs publicly on port 5000. An internal API for bot-web communication runs on localhost port 5001, secured with an `INTERNAL_API_KEY`.
- **Database:** PostgreSQL is used for permanent data persistence, configured with a compatibility layer to mimic SQLite API syntax for ease of migration. Numeric calculations require `parseFloat()` due to PostgreSQL returning string values for numbers.
- **API Communication:** Bot and web server share the PostgreSQL database and communicate via an internal REST API.
- **OAuth Callback:** Configured to automatically detect the Replit domain for both development and production environments.
- **Authentication:** Discord OAuth for the main platform and JWT-based authentication with bcrypt hashing for the Client Dashboard.

## External Dependencies

- **YouTube Data API v3:** Used for automated YouTube clip view tracking and verification.
- **RapidAPI:** Utilized for scraping data from TikTok, Twitter, and Instagram (note: Instagram and TikTok verification are manual due to API limitations).
- **Discord OAuth2:** For user authentication and authorization within the Discord bot and web dashboard.
- **PostgreSQL:** Replit's managed PostgreSQL database for all persistent data storage.