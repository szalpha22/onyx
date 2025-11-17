--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9 (415ebe8)
-- Dumped by pg_dump version 16.9

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: campaign_members; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.campaign_members (
    id integer NOT NULL,
    campaign_id integer NOT NULL,
    user_id text NOT NULL,
    joined_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.campaign_members OWNER TO neondb_owner;

--
-- Name: campaign_members_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.campaign_members_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.campaign_members_id_seq OWNER TO neondb_owner;

--
-- Name: campaign_members_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.campaign_members_id_seq OWNED BY public.campaign_members.id;


--
-- Name: campaigns; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.campaigns (
    id integer NOT NULL,
    name text NOT NULL,
    description text NOT NULL,
    type text NOT NULL,
    platforms text NOT NULL,
    content_source text,
    rate_per_1k numeric(10,2) NOT NULL,
    role_id text,
    message_id text,
    status text DEFAULT 'active'::text,
    total_budget numeric(10,2) DEFAULT 0,
    budget_spent numeric(10,2) DEFAULT 0,
    category_id text,
    general_channel_id text,
    announcements_channel_id text,
    submissions_channel_id text,
    leaderboard_channel_id text,
    milestone_25 integer DEFAULT 0,
    milestone_50 integer DEFAULT 0,
    milestone_75 integer DEFAULT 0,
    milestone_100 integer DEFAULT 0,
    minimum_views integer DEFAULT 0,
    budget_report_message_id text,
    budget_report_channel_id text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ended_at timestamp without time zone
);


ALTER TABLE public.campaigns OWNER TO neondb_owner;

--
-- Name: campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.campaigns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.campaigns_id_seq OWNER TO neondb_owner;

--
-- Name: campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.campaigns_id_seq OWNED BY public.campaigns.id;


--
-- Name: client_campaigns; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.client_campaigns (
    id integer NOT NULL,
    client_id integer NOT NULL,
    campaign_id integer NOT NULL,
    assigned_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.client_campaigns OWNER TO neondb_owner;

--
-- Name: client_campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.client_campaigns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.client_campaigns_id_seq OWNER TO neondb_owner;

--
-- Name: client_campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.client_campaigns_id_seq OWNED BY public.client_campaigns.id;


--
-- Name: client_sessions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.client_sessions (
    id integer NOT NULL,
    client_id integer NOT NULL,
    token text NOT NULL,
    ip_address text,
    user_agent text,
    expires_at timestamp without time zone NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    revoked_at timestamp without time zone
);


ALTER TABLE public.client_sessions OWNER TO neondb_owner;

--
-- Name: client_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.client_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.client_sessions_id_seq OWNER TO neondb_owner;

--
-- Name: client_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.client_sessions_id_seq OWNED BY public.client_sessions.id;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    username text NOT NULL,
    password_hash text NOT NULL,
    email text NOT NULL,
    company_name text,
    active integer DEFAULT 1,
    last_login timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.clients OWNER TO neondb_owner;

--
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_id_seq OWNER TO neondb_owner;

--
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- Name: invites; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.invites (
    id integer NOT NULL,
    user_id text NOT NULL,
    inviter_id text,
    joined_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    left_at timestamp without time zone,
    account_created_at timestamp without time zone,
    has_default_avatar integer DEFAULT 0,
    is_fake integer DEFAULT 0
);


ALTER TABLE public.invites OWNER TO neondb_owner;

--
-- Name: invites_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.invites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.invites_id_seq OWNER TO neondb_owner;

--
-- Name: invites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.invites_id_seq OWNED BY public.invites.id;


--
-- Name: moderation_logs; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.moderation_logs (
    id integer NOT NULL,
    action_type text NOT NULL,
    user_id text NOT NULL,
    moderator_id text NOT NULL,
    reason text,
    duration integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.moderation_logs OWNER TO neondb_owner;

--
-- Name: moderation_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.moderation_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moderation_logs_id_seq OWNER TO neondb_owner;

--
-- Name: moderation_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.moderation_logs_id_seq OWNED BY public.moderation_logs.id;


--
-- Name: payouts; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.payouts (
    id integer NOT NULL,
    user_id text NOT NULL,
    campaign_id integer,
    amount numeric(10,2) NOT NULL,
    payout_method text,
    proof_file text,
    analytics_proof text,
    status text DEFAULT 'pending'::text,
    ticket_id integer,
    requested_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    processed_at timestamp without time zone,
    rejection_reason text
);


ALTER TABLE public.payouts OWNER TO neondb_owner;

--
-- Name: payouts_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.payouts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payouts_id_seq OWNER TO neondb_owner;

--
-- Name: payouts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.payouts_id_seq OWNED BY public.payouts.id;


--
-- Name: persistent_messages; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.persistent_messages (
    id text NOT NULL,
    type text NOT NULL,
    channel_id text NOT NULL,
    message_id text,
    data text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.persistent_messages OWNER TO neondb_owner;

--
-- Name: rate_limits; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.rate_limits (
    user_id text NOT NULL,
    action text NOT NULL,
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.rate_limits OWNER TO neondb_owner;

--
-- Name: social_accounts; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.social_accounts (
    id integer NOT NULL,
    user_id text NOT NULL,
    platform text NOT NULL,
    account_handle text NOT NULL,
    account_url text NOT NULL,
    verification_code text,
    verification_status text DEFAULT 'pending'::text,
    verified_at timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.social_accounts OWNER TO neondb_owner;

--
-- Name: social_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.social_accounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.social_accounts_id_seq OWNER TO neondb_owner;

--
-- Name: social_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.social_accounts_id_seq OWNED BY public.social_accounts.id;


--
-- Name: submissions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.submissions (
    id integer NOT NULL,
    campaign_id integer NOT NULL,
    user_id text NOT NULL,
    video_link text NOT NULL,
    platform text NOT NULL,
    views integer DEFAULT 0,
    analytics_proof text,
    status text DEFAULT 'pending'::text,
    flagged integer DEFAULT 0,
    flag_reason text,
    submitted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    reviewed_at timestamp without time zone,
    clip_id text
);


ALTER TABLE public.submissions OWNER TO neondb_owner;

--
-- Name: submissions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.submissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.submissions_id_seq OWNER TO neondb_owner;

--
-- Name: submissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.submissions_id_seq OWNED BY public.submissions.id;


--
-- Name: tickets; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tickets (
    id integer NOT NULL,
    user_id text NOT NULL,
    channel_id text,
    type text NOT NULL,
    related_id integer,
    status text DEFAULT 'open'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamp without time zone,
    transcript text
);


ALTER TABLE public.tickets OWNER TO neondb_owner;

--
-- Name: tickets_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.tickets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tickets_id_seq OWNER TO neondb_owner;

--
-- Name: tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.tickets_id_seq OWNED BY public.tickets.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.users (
    user_id text NOT NULL,
    username text NOT NULL,
    avatar text,
    verified integer DEFAULT 0,
    banned integer DEFAULT 0,
    balance numeric(10,2) DEFAULT 0,
    payout_method text,
    payout_address text,
    bonus_amount numeric(10,2) DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO neondb_owner;

--
-- Name: view_logs; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.view_logs (
    id integer NOT NULL,
    submission_id integer NOT NULL,
    views integer DEFAULT 0,
    platform text,
    checked_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.view_logs OWNER TO neondb_owner;

--
-- Name: view_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.view_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.view_logs_id_seq OWNER TO neondb_owner;

--
-- Name: view_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.view_logs_id_seq OWNED BY public.view_logs.id;


--
-- Name: warnings; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.warnings (
    id integer NOT NULL,
    user_id text NOT NULL,
    moderator_id text NOT NULL,
    reason text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.warnings OWNER TO neondb_owner;

--
-- Name: warnings_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.warnings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.warnings_id_seq OWNER TO neondb_owner;

--
-- Name: warnings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.warnings_id_seq OWNED BY public.warnings.id;


--
-- Name: campaign_members id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaign_members ALTER COLUMN id SET DEFAULT nextval('public.campaign_members_id_seq'::regclass);


--
-- Name: campaigns id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaigns ALTER COLUMN id SET DEFAULT nextval('public.campaigns_id_seq'::regclass);


--
-- Name: client_campaigns id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_campaigns ALTER COLUMN id SET DEFAULT nextval('public.client_campaigns_id_seq'::regclass);


--
-- Name: client_sessions id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_sessions ALTER COLUMN id SET DEFAULT nextval('public.client_sessions_id_seq'::regclass);


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Name: invites id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.invites ALTER COLUMN id SET DEFAULT nextval('public.invites_id_seq'::regclass);


--
-- Name: moderation_logs id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.moderation_logs ALTER COLUMN id SET DEFAULT nextval('public.moderation_logs_id_seq'::regclass);


--
-- Name: payouts id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payouts ALTER COLUMN id SET DEFAULT nextval('public.payouts_id_seq'::regclass);


--
-- Name: social_accounts id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.social_accounts ALTER COLUMN id SET DEFAULT nextval('public.social_accounts_id_seq'::regclass);


--
-- Name: submissions id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.submissions ALTER COLUMN id SET DEFAULT nextval('public.submissions_id_seq'::regclass);


--
-- Name: tickets id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tickets ALTER COLUMN id SET DEFAULT nextval('public.tickets_id_seq'::regclass);


--
-- Name: view_logs id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.view_logs ALTER COLUMN id SET DEFAULT nextval('public.view_logs_id_seq'::regclass);


--
-- Name: warnings id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.warnings ALTER COLUMN id SET DEFAULT nextval('public.warnings_id_seq'::regclass);


--
-- Data for Name: campaign_members; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.campaign_members (id, campaign_id, user_id, joined_at) FROM stdin;
20	11	1009486876329123880	2025-10-20 16:16:26
21	11	1193096520640254046	2025-10-20 16:17:45
22	11	1141981886529405060	2025-10-20 16:20:51
23	11	1093872254246457364	2025-10-20 16:21:30
25	11	1414654113425129723	2025-10-20 16:42:27
27	11	1376580684654710886	2025-10-20 17:52:32
29	11	595564099807608832	2025-10-20 20:26:57
31	11	1367313099081912390	2025-10-21 12:39:31
32	11	688213214009360422	2025-10-21 12:39:44
33	11	582919930840743937	2025-10-21 12:40:53
34	11	694069484431999066	2025-10-21 12:42:01
35	11	1367050267639676939	2025-10-21 12:42:14
36	11	1342404368322003026	2025-10-21 12:42:28
37	11	1411390601202499790	2025-10-21 12:43:37
38	11	1086595215189606490	2025-10-21 12:44:14
39	11	1369934133253636158	2025-10-21 12:49:24
40	11	1413453963008675911	2025-10-21 12:56:58
41	11	936704062873825300	2025-10-21 13:22:54
42	11	1417629356691296336	2025-10-21 13:27:37
43	11	1317838003321700375	2025-10-21 13:34:14
44	11	1103261669716664332	2025-10-21 13:47:56
46	11	906545798404247603	2025-10-21 14:07:21
47	11	985153373068197888	2025-10-21 14:07:42
48	11	1287489659521466429	2025-10-21 14:21:45
50	11	1392007105049006243	2025-10-21 14:23:47
51	11	513108606632198174	2025-10-21 14:26:55
52	11	1394816705284538518	2025-10-21 14:57:20
53	11	1379846583352426519	2025-10-21 15:22:24
54	11	1375067354672795741	2025-10-21 16:06:04
55	11	1383680639739498640	2025-10-21 17:01:14
56	11	1423324352023367730	2025-10-21 18:04:44
60	11	1348188392634191874	2025-10-22 10:20:23
61	11	1319534548194951282	2025-10-22 10:28:11
62	11	1379423385645355099	2025-10-22 10:36:46
63	11	1384720898350911509	2025-10-22 10:46:43
64	11	1383213989345103893	2025-10-22 10:48:47
66	11	583205299494584321	2025-10-22 13:48:01
68	11	954466877726400592	2025-10-22 15:45:55
69	11	338316557199343616	2025-10-23 07:36:52
70	11	1394406369943093428	2025-10-23 15:21:24
71	11	1417895334444793917	2025-10-23 20:32:37
72	11	1051597179615187044	2025-10-23 20:34:47
74	11	1218976423386026054	2025-10-23 20:38:22
77	11	1279315634429362272	2025-10-24 08:00:51
78	11	1030877596784795700	2025-10-24 12:24:07
79	11	1404839733758263356	2025-10-25 10:03:30
80	11	1322314630684479549	2025-10-25 10:09:34
81	11	1428003196365963460	2025-10-25 10:19:48
83	11	1423227754710827039	2025-10-26 05:58:51
84	11	583671800580407297	2025-10-26 11:30:49
85	11	1394624031344296026	2025-10-26 17:43:02
86	11	1274436581704597586	2025-10-26 18:34:14
87	11	1403666655598608446	2025-10-27 08:18:49
88	11	979298878966857759	2025-10-29 10:50:07
89	11	1406236154529058958	2025-10-29 13:22:29
90	11	1221500495902806132	2025-10-29 13:32:42
91	12	1406236154529058958	2025-10-29 16:52:37
93	12	1086595215189606490	2025-10-29 16:53:29
94	12	1411390601202499790	2025-10-29 16:53:54
95	12	583205299494584321	2025-10-29 17:09:12
96	12	1110027969273024622	2025-10-29 17:09:12
97	12	1367050267639676939	2025-10-29 17:23:09
98	12	1403666655598608446	2025-10-29 18:04:28
99	12	1383213989345103893	2025-10-29 18:40:35
101	12	1392007105049006243	2025-10-30 10:55:14
102	12	1363137952263307324	2025-10-30 12:26:12
103	12	1279315634429362272	2025-10-30 16:29:22
105	12	1388096662773174353	2025-11-01 04:24:58.311847
106	12	1376580684654710886	2025-11-01 08:09:28.265776
107	12	1276502245738807306	2025-11-01 09:41:03.284736
108	12	1385837458771415071	2025-11-01 12:04:50.552487
109	12	1352576432156446731	2025-11-01 12:57:54.122244
110	12	1051597179615187044	2025-11-01 14:46:05.738458
111	12	1419563797903052914	2025-11-01 15:55:34.00348
114	12	694069484431999066	2025-11-02 03:14:54.551308
115	12	1379423385645355099	2025-11-02 15:58:06.257609
116	12	582919930840743937	2025-11-02 19:02:18.634699
117	12	1009486876329123880	2025-11-02 21:53:11.156466
118	12	1311759160060281042	2025-11-02 22:04:19.042614
119	12	859329996673384489	2025-11-03 20:32:29.132122
120	12	1370808711534088223	2025-11-12 14:34:12.452052
121	12	1428003196365963460	2025-11-12 15:14:57.085607
122	12	1352150559687311451	2025-11-12 16:07:53.460509
\.


--
-- Data for Name: campaigns; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.campaigns (id, name, description, type, platforms, content_source, rate_per_1k, role_id, message_id, status, total_budget, budget_spent, category_id, general_channel_id, announcements_channel_id, submissions_channel_id, leaderboard_channel_id, milestone_25, milestone_50, milestone_75, milestone_100, minimum_views, budget_report_message_id, budget_report_channel_id, created_at, ended_at) FROM stdin;
11	Noah Moreno × ClipHub	## 🎬 **Noah Moreno Campaign — Lifestyle Influencer Project**\n\n### 📋 **Campaign Requirements**\n> Please read carefully before joining this campaign.\n\n**Requirements:**\n- Minimum **500 views per post** required for eligibility  \n- At least **20% U.S. audience**  \n- Must **tag [@noahnyles](https://www.instagram.com/noahnyles)** on Instagram & TikTok  \n- Must **tag [@nftlyfe](https://x.com/nftlyfe)** on X (Twitter)  \n- Add Noah’s social links in your account bio:  \n  🔗 [Instagram](https://www.instagram.com/noahnyles)  \n  🔗 [X (Twitter)](https://x.com/nftlyfe)  \n- Include **Noah’s logo overlay** in all your content (available in the campaign folder)  \n- Use the **sample edits** provided for inspiration and maintain a consistent style  \n\n🎞️ **Example Edits:**\n> [Example 1](https://youtube.com/shorts/yho9PpS7sEE?si=4fEAnxDfcRZ1FHev)  \n> [Example 2](https://youtube.com/shorts/jmw6_VJL_jI?si=zgKN8Zln3DGfMLy0)  \n> [Example 3](https://youtube.com/shorts/r9jsOBmviGU?si=H9ikmAxe2RfZtnsX)\n\n---\n\n### 🚀 **How to Start Clipping**\n1. Click **“Join Campaign”** below ⬇️  \n2. Run `/addaccount` with your username and account link  \n3. You’ll receive a **6-digit verification code** — add it in your bio  \n4. Your account will be **verified within 45 minutes**  \n5. Once verified, use `/submit` to send your clips  \n\n---	Clipping	["TikTok","Instagram","YouTube"]	https://drive.google.com/drive/folders/1zymZnNX-470XWFa9cM0wzgf4wf7z6h69?usp=drive_link	1.00	1429865105834643506	1429865118912479345	ended	450.00	48.67	1429865107525079194	1429865109869560021	1429865111924899930	1429865114114195528	1429865116572192778	0	0	0	0	0	\N	\N	2025-10-20 16:13:29	2025-10-29 16:32:01
12	Noah Moreno x ClipHub	## 🎬 **Noah Moreno Campaign — Lifestyle Influencer Project**\n\n### 📋 **Campaign Requirements**\n> Please read carefully before joining this campaign.\n\n**Requirements:**\n- Minimum **300 views per post** required for eligibility  \n- At least **30% T1 audience**  \n- Must **tag [@noahnyles](https://www.instagram.com/noahnyles)** on Instagram & TikTok  \n- Must **tag [@nftlyfe](https://x.com/nftlyfe)** on X (Twitter)  \n- Add Noah’s social links in your account bio:  \n  🔗 [Instagram](https://www.instagram.com/noahnyles)  \n  🔗 [X (Twitter)](https://x.com/nftlyfe)  \n- Include **Noah’s logo overlay** in all your content  (available in the campaign folder)  \n- 10,000 Minimum Views to qualify for a payout\n\n---\n\n### 🚀 **How to Start Clipping**\n1. Click **“Join Campaign”** below ⬇️  \n2. Run `/linkaccount` with your username and account link  \n3. You’ll receive a **6-digit verification code** — add it in your bio  \n4. Your account will be **verified within 45 minutes**  \n5. Once verified, use `/submit` to send your clips  \n\n---	Reposting	["TikTok","Instagram","YouTube"]	https://drive.google.com/drive/folders/1lOZziuMgYv_TDSEZ24nD2uNSUjoeVc5V?usp=sharing	0.80	1433134679510356179	1433134703140929677	ended	400.00	239.58	1433134681871618111	1433134685931700426	1433134695536918671	1433134698175004882	1433134700418961499	1	1	0	0	300	1433585678817562849	1433134700418961499	2025-10-29 16:45:39	2025-11-14 21:16:18.956966
\.


--
-- Data for Name: client_campaigns; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.client_campaigns (id, client_id, campaign_id, assigned_at) FROM stdin;
2	4	12	2025-11-12 14:06:04.47649
\.


--
-- Data for Name: client_sessions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.client_sessions (id, client_id, token, ip_address, user_agent, expires_at, created_at, revoked_at) FROM stdin;
3	4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjbGllbnRJZCI6NCwidXNlcm5hbWUiOiJOb2FoIE1vcmVubyIsInR5cGUiOiJjbGllbnQiLCJpYXQiOjE3NjI5NTYzOTAsImV4cCI6MTc2MzU2MTE5MH0.8VQwtgMstKiCHb2xRVIcoCM-Yomhyzjx3WMQeOht7-k	86.97.4.43, 34.111.179.208, 35.191.123.237	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0	2025-11-19 14:06:30.893	2025-11-12 14:06:30.935364	\N
4	4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjbGllbnRJZCI6NCwidXNlcm5hbWUiOiJOb2FoIE1vcmVubyIsInR5cGUiOiJjbGllbnQiLCJpYXQiOjE3NjI5NTY1MjksImV4cCI6MTc2MzU2MTMyOX0.WflycRLIwuaswhLNimOK3gfjRK9na4CuZk8N3y5b8Tg	86.97.4.43, 34.111.179.208, 35.191.77.104	Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0.1 Mobile/15E148 Safari/604.1	2025-11-19 14:08:49.41	2025-11-12 14:08:49.437238	\N
5	4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjbGllbnRJZCI6NCwidXNlcm5hbWUiOiJOb2FoIE1vcmVubyIsInR5cGUiOiJjbGllbnQiLCJpYXQiOjE3NjI5NTc2MjYsImV4cCI6MTc2MzU2MjQyNn0.s-4TiZQFOmd_t3F_Y53FksCf_HjEhra8IAcK1COIzpk	91.75.85.43, 34.111.179.208, 35.191.78.65	Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36	2025-11-19 14:27:06.163	2025-11-12 14:27:06.204129	\N
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.clients (id, username, password_hash, email, company_name, active, last_login, created_at, updated_at) FROM stdin;
4	Noah Moreno	$2b$10$bhFFmQNWWyMXL6VelapL4uwOn9RQW4QlHcghhkHZcq9oBysMUycnm	noah@cliphub.sbs	\N	1	2025-11-12 14:27:06.164251	2025-11-12 13:55:32.028664	2025-11-12 13:55:32.028664
\.


--
-- Data for Name: invites; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.invites (id, user_id, inviter_id, joined_at, left_at, account_created_at, has_default_avatar, is_fake) FROM stdin;
30	1030877596784795700	\N	2025-10-19 09:33:04	\N	2022-10-15 16:19:31.853	0	0
31	1427232829774762004	\N	2025-10-19 11:16:57	\N	2025-10-13 09:53:43.322	0	0
32	1274436581704597586	\N	2025-10-19 13:28:11	\N	2024-08-17 18:35:58.965	0	0
33	1199707729653145765	\N	2025-10-20 10:57:28	\N	2024-01-24 13:30:12.241	0	0
34	1218976423386026054	\N	2025-10-20 13:22:34	\N	2024-03-17 17:37:06.822	0	0
35	1269377297568370771	\N	2025-10-20 13:24:28	\N	2024-08-03 19:32:11.63	0	0
36	1414654113425129723	\N	2025-10-20 13:25:17	\N	2025-09-08 16:50:23.643	0	0
37	1376174943074521128	\N	2025-10-20 13:26:12	2025-10-20 13:38:47	2025-05-25 12:27:54.523	0	0
38	839958098755059773	\N	2025-10-20 14:06:11	\N	2021-05-06 20:13:36.41	0	0
39	1093872254246457364	\N	2025-10-20 14:06:25	\N	2023-04-07 12:17:48.576	0	0
40	1317838003321700375	\N	2025-10-20 14:07:33	\N	2024-12-15 12:57:44.238	0	0
41	1246793465011110011	\N	2025-10-20 14:46:05	\N	2024-06-02 11:52:06.361	0	0
42	435804326271647755	\N	2025-10-20 17:53:37	2025-10-20 19:46:49	2018-04-17 14:10:48.236	0	0
43	1326561844537589780	\N	2025-10-20 21:43:59	\N	2025-01-08 14:43:10.065	0	0
44	1314168729214390292	\N	2025-10-21 11:10:25	\N	2024-12-05 09:57:21.119	0	0
45	1314168729214390292	\N	2025-10-21 11:10:25	\N	2024-12-05 09:57:21.119	0	0
46	1051597179615187044	\N	2025-10-21 12:37:27	\N	2022-12-11 20:31:45.351	0	0
47	1051597179615187044	\N	2025-10-21 12:37:27	\N	2022-12-11 20:31:45.351	0	0
48	769440572175286273	\N	2025-10-21 12:37:28	\N	2020-10-24 06:02:07.921	1	0
49	769440572175286273	\N	2025-10-21 12:37:28	\N	2020-10-24 06:02:07.921	1	0
50	1409687980159012926	\N	2025-10-21 12:37:39	\N	2025-08-25 23:56:45.206	0	0
51	1409687980159012926	\N	2025-10-21 12:37:39	\N	2025-08-25 23:56:45.206	0	0
52	1379423385645355099	\N	2025-10-21 12:37:45	\N	2025-06-03 11:36:03.585	0	0
53	1379423385645355099	\N	2025-10-21 12:37:45	\N	2025-06-03 11:36:03.585	0	0
54	1399497283485306940	\N	2025-10-21 12:37:50	\N	2025-07-28 21:02:33.785	0	0
55	1399497283485306940	\N	2025-10-21 12:37:50	\N	2025-07-28 21:02:33.785	0	0
56	582919930840743937	\N	2025-10-21 12:37:52	\N	2019-05-28 13:15:41.641	0	0
57	582919930840743937	\N	2025-10-21 12:37:52	\N	2019-05-28 13:15:41.641	0	0
58	754311665159503887	\N	2025-10-21 12:37:52	\N	2020-09-12 12:05:15.407	0	0
59	754311665159503887	\N	2025-10-21 12:37:52	\N	2020-09-12 12:05:15.407	0	0
60	1128307303343476766	\N	2025-10-21 12:37:53	\N	2023-07-11 12:50:24.053	0	0
61	1128307303343476766	\N	2025-10-21 12:37:53	\N	2023-07-11 12:50:24.053	0	0
62	1221500495902806132	\N	2025-10-21 12:37:54	\N	2024-03-24 16:46:52.605	0	0
63	1221500495902806132	\N	2025-10-21 12:37:54	\N	2024-03-24 16:46:52.605	0	0
64	396303879085752320	\N	2025-10-21 12:37:55	\N	2017-12-29 14:10:07.744	0	0
65	396303879085752320	\N	2025-10-21 12:37:55	\N	2017-12-29 14:10:07.744	0	0
66	1367313099081912390	\N	2025-10-21 12:37:56	\N	2025-05-01 01:34:06.27	0	0
67	1367313099081912390	\N	2025-10-21 12:37:56	\N	2025-05-01 01:34:06.27	0	0
68	1409735366600163388	\N	2025-10-21 12:37:56	\N	2025-08-26 03:05:03.014	0	0
69	1409735366600163388	\N	2025-10-21 12:38:06	\N	2025-08-26 03:05:03.014	0	0
70	1348326569487237121	\N	2025-10-21 12:38:06	\N	2025-03-09 16:08:24.862	0	0
71	1348326569487237121	\N	2025-10-21 12:38:06	\N	2025-03-09 16:08:24.862	0	0
72	1372233504674283562	\N	2025-10-21 12:38:06	2025-10-21 12:43:52	2025-05-14 15:26:02.38	0	0
73	1006294006306705559	\N	2025-10-21 12:38:06	\N	2022-08-08 20:13:07.142	0	0
74	1372233504674283562	\N	2025-10-21 12:38:07	2025-10-21 12:43:52	2025-05-14 15:26:02.38	0	0
75	1234099080846905385	\N	2025-10-21 12:38:07	\N	2024-04-28 11:09:09.326	0	0
76	1006294006306705559	\N	2025-10-21 12:38:07	\N	2022-08-08 20:13:07.142	0	0
77	1234063986249433108	\N	2025-10-21 12:38:07	\N	2024-04-28 08:49:42.122	0	0
78	1234099080846905385	\N	2025-10-21 12:38:07	\N	2024-04-28 11:09:09.326	0	0
79	916807429969313882	\N	2025-10-21 12:38:08	\N	2021-12-04 21:45:24.763	0	0
80	1234063986249433108	\N	2025-10-21 12:38:08	\N	2024-04-28 08:49:42.122	0	0
81	1311759160060281042	\N	2025-10-21 12:38:18	\N	2024-11-28 18:22:35.065	0	0
82	916807429969313882	\N	2025-10-21 12:38:18	\N	2021-12-04 21:45:24.763	0	0
84	1311759160060281042	\N	2025-10-21 12:38:19	\N	2024-11-28 18:22:35.065	0	0
86	687969264677814287	\N	2025-10-21 12:38:19	2025-10-21 12:39:49	2020-03-13 10:24:14.55	0	0
87	687969264677814287	\N	2025-10-21 12:38:19	2025-10-21 12:39:49	2020-03-13 10:24:14.55	0	0
88	1428494396697083994	\N	2025-10-21 12:38:21	\N	2025-10-16 21:26:44.315	1	1
89	1428494396697083994	\N	2025-10-21 12:38:21	\N	2025-10-16 21:26:44.315	1	1
90	1385336189896360008	\N	2025-10-21 12:38:27	\N	2025-06-19 19:11:25.973	0	0
91	1385336189896360008	\N	2025-10-21 12:38:27	\N	2025-06-19 19:11:25.973	0	0
92	688213214009360422	\N	2025-10-21 12:38:29	\N	2020-03-14 02:33:36.603	1	0
93	688213214009360422	\N	2025-10-21 12:38:29	\N	2020-03-14 02:33:36.603	1	0
94	1251933256908017666	\N	2025-10-21 12:38:29	\N	2024-06-16 16:15:48.242	0	0
95	1251933256908017666	\N	2025-10-21 12:38:29	\N	2024-06-16 16:15:48.242	0	0
96	948803467298869289	\N	2025-10-21 12:38:36	\N	2022-03-03 04:46:14.52	0	0
97	948803467298869289	\N	2025-10-21 12:38:36	\N	2022-03-03 04:46:14.52	0	0
98	1170674383677825096	\N	2025-10-21 12:38:52	\N	2023-11-05 10:42:03.147	0	0
99	1170674383677825096	\N	2025-10-21 12:38:52	\N	2023-11-05 10:42:03.147	0	0
100	1393486755650605097	\N	2025-10-21 12:39:01	\N	2025-07-12 06:58:52.279	0	0
101	1393486755650605097	\N	2025-10-21 12:39:01	\N	2025-07-12 06:58:52.279	0	0
1	1333646058642997248	\N	2025-10-31 23:21:18.371537	\N	2025-01-28 03:53:18.326	0	0
2	1333646058642997248	\N	2025-10-31 23:21:20.172609	\N	2025-01-28 03:53:18.326	0	0
3	1276502245738807306	\N	2025-11-01 09:40:07.734491	\N	2024-08-23 11:24:11.649	0	0
4	1385837458771415071	\N	2025-11-01 12:03:39.445557	\N	2025-06-21 04:23:17.786	0	0
5	1419563797903052914	\N	2025-11-01 15:53:37.047961	\N	2025-09-22 05:59:43.64	0	0
6	527021901516636180	\N	2025-11-01 16:11:14.604968	\N	2018-12-25 07:16:52.915	0	0
7	1338713520409415814	\N	2025-11-02 12:44:21.698446	\N	2025-02-11 03:29:35.36	0	0
83	1394624031344296026	\N	2025-10-21 12:38:19	2025-11-02 13:32:43.053529	2025-07-15 10:17:59.934	0	0
85	1394624031344296026	\N	2025-10-21 12:38:19	2025-11-02 13:32:43.053529	2025-07-15 10:17:59.934	0	0
8	1347466139843956757	\N	2025-11-02 14:55:00.945424	\N	2025-03-07 07:09:22.449	0	0
9	1244662099385385113	\N	2025-11-03 10:36:56.952792	\N	2024-05-27 14:42:49.197	0	0
10	1331562772923940956	\N	2025-11-04 13:51:37.468741	\N	2025-01-22 09:55:04.305	0	0
11	1370808711534088223	\N	2025-11-12 14:33:35.707063	\N	2025-05-10 17:04:25.224	0	0
12	1370808711534088223	\N	2025-11-12 14:33:36.98297	\N	2025-05-10 17:04:25.224	0	0
13	1377479995919699978	\N	2025-11-13 10:32:31.038512	\N	2025-05-29 02:53:43.368	0	0
14	929187189093453854	\N	2025-11-14 02:09:13.83493	\N	2022-01-08 01:38:09.343	0	0
15	1251330697952493654	\N	2025-11-14 15:01:56.56042	\N	2024-06-15 00:21:26.992	0	0
\.


--
-- Data for Name: moderation_logs; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.moderation_logs (id, action_type, user_id, moderator_id, reason, duration, created_at) FROM stdin;
\.


--
-- Data for Name: payouts; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.payouts (id, user_id, campaign_id, amount, payout_method, proof_file, analytics_proof, status, ticket_id, requested_at, created_at, processed_at, rejection_reason) FROM stdin;
4	1383213989345103893	11	12.38	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1433063869118419016/az_recorder_20251029_173010.mp4?ex=6903543b&is=690202bb&hm=a7a557475dbe200cc90f096a57e8f6317c0012fb003bf3cd3cc6048e8a5da9c2&	approved	47	2025-10-29 12:04:15	2025-10-31 18:34:18.196247	2025-10-30 11:58:49	\N
5	1367050267639676939	12	30.00	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1433145132814962719/03be8670-89b0-4330-9a26-934e06ead866.mov?ex=69039fea&is=69024e6a&hm=4db7ab310c94b173ae2c53328ea07561bb4b047e2f03942a82142edd0692c2aa&	approved	50	2025-10-29 17:27:08	2025-10-31 18:34:18.463916	2025-10-30 09:48:53	\N
6	694069484431999066	12	5.92	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1438102009336172584/Screen_Recording_20251112_150451_Instagram.mp4?ex=6915a85d&is=691456dd&hm=c351771ed1ff410f641c5b3d040e82b1801a6299c3a578a78e3d1f6382f68cf6&	approved	72	2025-11-12 09:43:58.933988	2025-11-12 09:43:58.933988	2025-11-12 09:44:55.093435	\N
7	583205299494584321	12	37.90	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1438106473493299301/screen-20251112-152823.mp4?ex=6915ac86&is=69145b06&hm=2f6c286cc3434a6d2966b8acfbf0f1da71811e0656e02ddb5564e79340c6c719&	approved	73	2025-11-12 10:01:43.45995	2025-11-12 10:01:43.45995	2025-11-12 10:04:07.200201	\N
8	1367050267639676939	12	165.83	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1438107800608837692/45d703af-41bc-4346-9a05-b555171766e5.mov?ex=6915adc2&is=69145c42&hm=b6eb28d6fe746d7351835998e3dc48a136974cde72da5be22ee28c03c752c721&	approved	74	2025-11-12 10:06:59.558563	2025-11-12 10:06:59.558563	2025-11-12 10:13:45.451645	\N
9	1383213989345103893	12	23.30	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1438119192997007400/az_recorder_20251112_160747.mp4?ex=6915b85e&is=691466de&hm=8e7eb6c133dd6e99d427480308413051e6a87afc32c927951edc87ab403fec09&	approved	75	2025-11-12 10:52:15.601626	2025-11-12 10:52:15.601626	2025-11-12 13:41:25.119062	\N
10	1392007105049006243	12	1.62	\N	\N	https://cdn.discordapp.com/ephemeral-attachments/1427295799020224541/1438145408013697055/copy_CAC3444A-BDEF-4A68-81D6-9A0C824A28C0.mov?ex=6915d0c8&is=69147f48&hm=51bd5601bd5162c5ab8293fc2e075bd0663c53c6d22527e252987423c8aef008&	approved	76	2025-11-12 12:36:26.112838	2025-11-12 12:36:26.112838	2025-11-13 20:53:30.37782	\N
\.


--
-- Data for Name: persistent_messages; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.persistent_messages (id, type, channel_id, message_id, data, created_at) FROM stdin;
\.


--
-- Data for Name: rate_limits; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.rate_limits (user_id, action, "timestamp") FROM stdin;
\.


--
-- Data for Name: social_accounts; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.social_accounts (id, user_id, platform, account_handle, account_url, verification_code, verification_status, verified_at, created_at, updated_at) FROM stdin;
5	1009486876329123880	YouTube	SZ_ALPHA	https://youtube.com/@sz_alpha?si=D7-sXgbYVN13uMtA	HLQE71	verified	2025-10-22 22:01:04	2025-10-19 12:00:26	2025-10-19 12:00:26
6	1383680639739498640	YouTube	gambleheadss	url:https://youtube.com/<@1383680639739498640>s100k?si=i9OxSj7a9GPmKNLN	8GJJP2	verified	2025-10-21 18:32:04	2025-10-21 17:06:19	2025-10-21 17:06:19
9	583205299494584321	Instagram	clipviralz	https://www.instagram.com/clipviralz?igsh=cWh6NDl5bTJsaDU0	PG8YSH	verified	2025-10-29 17:13:03	2025-10-22 11:39:47	2025-10-22 14:06:47
10	583205299494584321	TikTok	bestrankedclips	https://www.tiktok.com/@bestrankedclips?_t=ZS-90lPDknbAKW&_r=1	IE8AQO	verified	2025-10-22 13:59:33	2025-10-22 13:58:31	2025-10-22 13:58:31
14	1218976423386026054	Instagram	poetsmania_	https://www.instagram.com/poetsmania_?igsh=d2hwYXo1dDd4MHI=	ZXRIXA	verified	2025-10-23 21:13:01	2025-10-23 21:10:31	2025-10-23 21:10:31
17	1348188392634191874	Instagram	betabroos	https://www.instagram.com/betabroos/	303E0M	verified	2025-10-25 10:14:33	2025-10-25 10:08:36	2025-10-25 10:08:36
19	338316557199343616	Instagram	hshshs	instagram.com/alpha	RZUE24	pending_manual	\N	2025-10-25 16:56:32	2025-10-25 16:56:32
21	1383213989345103893	TikTok	@goodswipes_	https://www.tiktok.com/@goodswipes_?_t=ZP-90s2VKLjl55&_r=1	R48UG5	verified	2025-10-26 11:45:47	2025-10-26 11:39:55	2025-10-26 11:39:55
23	1394624031344296026	Instagram	@urahara.time	https://www.instagram.com/urahara.time?igsh=NmE3N3hiaHRtcTZi	Y3FZUF	pending_manual	2025-10-26 17:51:02	2025-10-26 17:46:32	2025-10-26 17:48:48
24	1394624031344296026	Instagram	clipping.finalboss	https://www.instagram.com/clipping.finalboss?igsh=MWFudG05c3lxMWNpYQ==	0WZ7VS	verified	2025-10-26 17:54:32	2025-10-26 17:53:34	2025-10-26 17:53:34
25	583205299494584321	Instagram	bestrankedmemes	https://www.instagram.com/bestrankedmemes?igsh=MWZmejM0MGQyMDMxbg==	AIQYR2	verified	2025-10-29 14:19:10	2025-10-29 14:17:18	2025-10-29 14:17:18
26	1363137952263307324	Instagram	me	https://www.instagram.com/jesttide?igsh=NmI4bmxpNmZka2gw	LPUT2O	verified	2025-10-30 12:29:57	2025-10-30 12:27:39	2025-10-30 12:27:39
27	1279315634429362272	Instagram	im_you_follow_me_bro	https://www.instagram.com/im_you_follow_me_bro?igsh=dDQ2ZTYxZXBhcDZz	YRV9SB	verified	2025-10-30 23:04:15	2025-10-30 16:32:45	2025-10-30 16:32:45
28	1279315634429362272	Instagram	memespage4249	https://www.instagram.com/memespage4249?igsh=Y3ZpaWcycjY1ZjYz	Y7ITON	pending	\N	2025-10-30 16:45:43	2025-10-30 16:45:43
38	1385837458771415071	Instagram	@ ishowpowers	https://www.instagram.com/ishowpowers/	8A1JLN	pending_manual	\N	2025-11-02 05:10:10.99023	2025-11-02 05:10:10.99023
34	1051597179615187044	Instagram	sydney.clips	https://www.instagram.com/sydney.clips	AZW3E4	verified	2025-11-01 15:22:10.292479	2025-11-01 15:01:52.168596	2025-11-01 15:01:52.168596
39	1367050267639676939	Instagram	memesmedia_fitz	https://www.instagram.com/memesmovie_fitz?igsh=MTJqcDc1MDF4ZWN2Mg%3D%3D&utm_source=qr	D04CF9	verified	2025-11-02 09:18:49.167168	2025-11-02 05:35:34.631087	2025-11-02 05:35:34.631087
37	694069484431999066	Instagram	@blwouup	https://www.instagram.com/blwouup?igsh=ZGNncWdoNW40anhp	22LWUT	verified	2025-11-02 09:19:28.456099	2025-11-02 04:20:55.705672	2025-11-02 04:20:55.705672
7	1383213989345103893	YouTube	streamclips-x0	https://youtube.com/@streamclips-x0?si=8WQBqtqjnw-3zMwX	FABVMG	verified	2025-11-02 19:05:01.891892	2025-10-22 10:56:05	2025-10-22 11:00:28
20	1383213989345103893	TikTok	@superx0clips	https://www.tiktok.com/@superx0clips?_t=ZS-90s2KJcjlyh&_r=1	X6Z091	verified	2025-11-01 09:31:00.148944	2025-10-26 11:36:31	2025-10-26 11:36:31
35	1290908221468577863	Instagram	ford.onsol	https://www.instagram.com/ford.onsol?igsh=MTFhdWRlanM1OXloMw==	R9IJ7K	verified	2025-11-01 20:04:11.078172	2025-11-01 19:58:37.245159	2025-11-01 19:58:37.245159
29	1392007105049006243	Instagram	@politelymoral	https://www.instagram.com/politelymoral?igsh=MXQzb3ZudzJybmlteg%3D%3D&utm_source=qr	Y2XNLR	pending_manual	2025-11-01 12:40:10.598735	2025-11-01 05:41:39.77214	2025-11-01 11:42:29.147862
30	1392007105049006243	Instagram	@digital_craewings	https://www.instagram.com/digital_craewings?igsh=bHAxZGwzbmhzMjdm&utm_source=qr	GGU466	pending_manual	2025-11-01 12:40:28.874962	2025-11-01 06:29:28.474042	2025-11-01 06:30:37.483361
18	1367050267639676939	Instagram	tough.dantee	https://www.instagram.com/tough.dantee?igsh=MWFmeG1odmphNGNxaw==	ZMGWFD	pending_manual	2025-10-25 13:21:06	2025-10-25 13:19:14	2025-10-25 13:19:14
36	1392007105049006243	Instagram	@monkdigits	https://www.instagram.com/monkdigits?igsh=MTd0eTYwb3c5b2p4Mg%3D%3D&utm_source=qr	G8HIXZ	verified	2025-11-02 03:10:05.616108	2025-11-02 02:59:39.894477	2025-11-02 02:59:39.894477
11	1383213989345103893	YouTube	@rotgaming-0	https://youtube.com/@rotgaming-0?si=LvL3pRPbyo75cIBV	S5BC3T	verified	2025-11-02 19:05:14.74549	2025-10-23 08:30:34	2025-10-23 08:30:34
32	1051597179615187044	Instagram	sinsenzo.meme	https://www.instagram.com/sinsenzo.meme	XI2HDU	pending_manual	2025-11-01 14:46:56.582248	2025-11-01 14:41:32.922051	2025-11-01 14:41:32.922051
33	1051597179615187044	Instagram	thealphaoverload	https://www.instagram.com/thealphaoverload	5ODKMO	pending_manual	2025-11-01 14:47:16.180577	2025-11-01 14:43:11.345542	2025-11-01 14:43:11.345542
13	1051597179615187044	Instagram	motivation.novel	https://www.instagram.com/motivation.novel	GBE2LD	pending_manual	2025-11-01 14:47:23.632324	2025-10-23 20:58:50	2025-10-23 20:58:50
22	1367050267639676939	Instagram	Dailymovies.flix_	https://www.instagram.com/dailymovies.flix_?igsh=OG9yaHZxeXB6cDMz	4PM5CB	pending_manual	2025-10-26 12:04:38	2025-10-26 11:55:44	2025-10-26 11:55:44
31	1367050267639676939	Instagram	undefeated.vergil	https://www.instagram.com/undefeated.vergil?igsh=ZGNrOXptbnA0NWZl	U2AIZZ	pending_manual	2025-11-01 09:29:56.716439	2025-11-01 07:58:08.227104	2025-11-01 07:58:08.227104
12	1383213989345103893	YouTube	@snorrlaxclips	https://youtube.com/@clipps-30?si=3Hq57k-dPDzmsWrH	K6CNY1	verified	2025-11-02 19:05:29.685866	2025-10-23 08:32:38	2025-10-23 08:32:38
15	1383213989345103893	YouTube	@gotgaming-0	https://youtube.com/@gotgaming-0?si=hY_ekVHpyitGbsU_	22AWII	verified	2025-11-02 19:05:40.367543	2025-10-23 21:18:50	2025-10-23 21:18:50
16	1383213989345103893	YouTube	@flipclicks	https://youtube.com/@flipclicks?si=-5rbysPHs4Y62Iyr	KIUTA5	verified	2025-11-02 19:05:45.103963	2025-10-23 21:21:05	2025-10-23 21:21:05
41	1379423385645355099	Instagram	vibeclipx012	https://www.instagram.com/vibeclipx012?utm_source=ig_web_button_share_sheet&igsh=ZDNlZDc0MzIxNw==	97XCXC	pending	\N	2025-11-02 16:00:57.828133	2025-11-02 16:00:57.828133
42	1383213989345103893	YouTube	Rayclipsx	https://youtube.com/@rayclipsx?si=CBcUWYqsp7tzlZTz	T6T631	verified	2025-11-02 19:04:39.370264	2025-11-02 19:03:03.45496	2025-11-02 19:03:03.45496
40	1383213989345103893	YouTube	Epic_0clips	https://youtube.com/@epic_0clips?si=FnOA77j-FOPewZza	4VY6UH	verified	2025-11-02 19:05:56.337285	2025-11-02 08:25:05.325319	2025-11-02 08:25:05.325319
43	859329996673384489	Instagram	victoryaspects	https://www.instagram.com/victoryaspects/?	GKIYVE	verified	2025-11-04 02:38:55.007984	2025-11-03 20:34:35.737649	2025-11-03 20:34:35.737649
44	1428003196365963460	Instagram	cheaterbusterrr	https://www.instagram.com/chaterbusterrr?igsh=aWFhbjF5ZGdwaDMx	UVP12S	pending_manual	\N	2025-11-12 15:21:18.760036	2025-11-12 15:26:50.064316
45	1428003196365963460	Instagram	alexaaclip	https://www.instagram.com/alexaaclip?igsh=MWQ5M2NhZGQzYTBl	C193GW	pending_manual	\N	2025-11-12 16:15:00.943168	2025-11-12 16:15:00.943168
46	1429166661457547329	Instagram	ladyella2007	https://www.instagram.com/ladyella2007?igsh=emU5ZGlkcGdzeXMw	4UDDGM	pending_manual	\N	2025-11-14 11:20:47.189161	2025-11-14 11:20:47.189161
\.


--
-- Data for Name: submissions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.submissions (id, campaign_id, user_id, video_link, platform, views, analytics_proof, status, flagged, flag_reason, submitted_at, updated_at, reviewed_at, clip_id) FROM stdin;
3	11	1009486876329123880	https://youtube.com/shorts/w53iajpqjwI?si=XoDQApwsPtcXp-Sk	YouTube	1627	\N	rejected	0	\N	2025-10-22 22:01:37	2025-10-23 08:22:22	2025-10-23 11:18:07	\N
99	12	1392007105049006243	https://www.instagram.com/reel/DQfxATylG61/?igsh=YnhveHZ5ajRrNXU1	Instagram	132	\N	approved	0	\N	2025-11-01 13:21:32.430375	2025-11-01 21:35:57.745122	\N	\N
9	11	1367050267639676939	https://www.instagram.com/reel/DQO2DHPDz5Y/?igsh=MmRoOTl5NDlpOWFn	Instagram	1421	\N	approved	0	\N	2025-10-25 13:26:42	2025-10-26 09:29:03	2025-10-25 13:32:14	\N
10	11	1367050267639676939	https://www.instagram.com/reel/DQO-v7YjMqV/?igsh=OGFzanZqY3Btc3hi	Instagram	1286	\N	approved	0	\N	2025-10-25 15:16:24	2025-10-26 09:29:19	2025-10-25 15:20:23	\N
11	11	1367050267639676939	https://www.instagram.com/reel/DQO-wdigamu/?igsh=MWNlMTB1dzhuNG0wdQ==	Instagram	1105	\N	approved	0	\N	2025-10-25 15:18:51	2025-10-26 09:29:39	2025-10-25 15:21:03	\N
97	12	1392007105049006243	https://www.instagram.com/reel/DQfwP1gAvse/?igsh=Y2YxYmo1MWlhaHRq	Instagram	24	\N	approved	0	\N	2025-11-01 13:04:52.081467	2025-11-03 21:37:56.413585	\N	\N
17	11	1367050267639676939	https://www.instagram.com/reel/DQREJgjCOvF/?igsh=ajVudmliY2lqNDJx	Instagram	164	\N	approved	0	\N	2025-10-26 09:24:10	2025-10-26 09:32:16	2025-10-26 09:31:46	\N
18	11	1367050267639676939	https://www.instagram.com/reel/DQREKbxCrO9/?igsh=aXR5dmZ2OXp0dWl3	Instagram	361	\N	approved	0	\N	2025-10-26 09:26:28	2025-10-26 09:32:55	2025-10-26 09:32:36	\N
19	11	1367050267639676939	https://www.instagram.com/reel/DQRELCJiv60/?igsh=MXA0NTU1bXNrbzk5dw==	Instagram	246	\N	approved	0	\N	2025-10-26 09:27:31	2025-10-26 09:33:21	2025-10-26 09:33:04	\N
20	11	1367050267639676939	https://www.instagram.com/reel/DQRELnpFRNO/?igsh=OWx6dHdldm95M24=	Instagram	446	\N	approved	0	\N	2025-10-26 09:29:56	2025-10-26 09:34:13	2025-10-26 09:34:05	\N
21	11	1367050267639676939	https://www.instagram.com/reel/DQREMQ9jZMl/?igsh=M2t0Nnd0ZWt1ZnZ1	Instagram	21	\N	approved	0	\N	2025-10-26 09:31:28	\N	2025-10-26 09:34:28	\N
22	11	1367050267639676939	https://www.instagram.com/reel/DQRENIElPPN/?igsh=cTNrOHczM3NxZGk4	Instagram	269	\N	approved	0	\N	2025-10-26 09:32:36	2025-10-26 09:35:14	2025-10-26 09:35:04	\N
23	11	1367050267639676939	https://www.instagram.com/reel/DQRENlslHdG/?igsh=Y3NhMjVhZ2gxb2lq	Instagram	134	\N	approved	0	\N	2025-10-26 09:34:02	2025-10-26 09:35:53	2025-10-26 09:35:24	\N
24	11	1367050267639676939	https://www.instagram.com/reel/DQREObGlKzu/?igsh=MWR4cndsaWl2aTh4bQ==	Instagram	106	\N	approved	0	\N	2025-10-26 09:35:04	2025-10-26 09:36:22	2025-10-26 09:36:03	\N
25	11	1367050267639676939	https://www.instagram.com/reel/DQREPIOEouk/?igsh=eTZ2Z2xjdHhhMHpy	Instagram	180	\N	approved	0	\N	2025-10-26 09:37:00	2025-10-26 09:37:42	2025-10-26 09:37:28	\N
26	11	1367050267639676939	https://www.instagram.com/reel/DQREP08j-mB/?igsh=MW1xbW40Zzltemw5eQ==	Instagram	374	\N	approved	0	\N	2025-10-26 09:38:04	2025-10-26 09:38:40	2025-10-26 09:38:26	\N
27	11	1367050267639676939	https://www.instagram.com/reel/DQREQPGgXIY/?igsh=YWpzM2pxYTA5cTV6	Instagram	373	\N	approved	0	\N	2025-10-26 09:39:30	2025-10-26 09:41:51	2025-10-26 09:41:37	\N
28	11	1367050267639676939	https://www.instagram.com/reel/DQREPltCI1_/?igsh=MWxlbDBhM3RxczdvaA==	Instagram	63	\N	approved	0	\N	2025-10-26 09:40:35	2025-10-26 09:42:13	2025-10-26 09:42:03	\N
29	11	1367050267639676939	https://www.instagram.com/reel/DQREQqTjls2/?igsh=MXhjdnBvM21oemw2dw==	Instagram	118	\N	approved	0	\N	2025-10-26 09:41:45	2025-10-26 09:42:35	2025-10-26 09:42:18	\N
30	11	1367050267639676939	https://www.instagram.com/reel/DQRERGyjx4h/?igsh=N2ZrdW9oeWVsazQx	Instagram	525	\N	approved	0	\N	2025-10-26 09:42:56	2025-10-26 19:56:32	2025-10-26 19:56:23	\N
31	11	1367050267639676939	https://www.instagram.com/reel/DQRERcEDCBY/?igsh=MXJmNTh6ZXV6aml4cw==	Instagram	377	\N	approved	0	\N	2025-10-26 09:43:57	2025-10-26 20:56:35	2025-10-26 20:56:25	\N
32	11	1367050267639676939	https://www.instagram.com/reel/DQRES5sDA-0/?igsh=MWcyNXQ3b2prZ242cg==	Instagram	451	\N	approved	0	\N	2025-10-26 09:45:06	2025-10-26 20:57:09	2025-10-26 20:57:00	\N
33	11	1367050267639676939	https://www.instagram.com/reel/DQRESl7E8J3/?igsh=MXhqeGlqZm1sYm94OA==	Instagram	399	\N	approved	0	\N	2025-10-26 09:46:08	2025-10-26 20:57:43	2025-10-26 20:57:24	\N
34	11	1367050267639676939	https://www.instagram.com/reel/DQRETPND6J_/?igsh=N3Q1NHB0Njgwamdn	Instagram	399	\N	approved	0	\N	2025-10-26 09:47:29	2025-10-26 20:58:16	2025-10-26 20:57:58	\N
35	11	1367050267639676939	https://www.instagram.com/reel/DQREUL0Dgvu/?igsh=MTJ5Z25wcTBhbWJ1aQ==	Instagram	458	\N	approved	0	\N	2025-10-26 09:49:02	2025-10-26 20:59:03	2025-10-26 20:58:54	\N
36	11	1367050267639676939	https://www.instagram.com/reel/DQREUlrDGU4/?igsh=dzR6NDVmbG5kcmZ5	Instagram	834	\N	approved	0	\N	2025-10-26 09:50:21	2025-10-26 20:59:31	2025-10-26 20:59:13	\N
37	11	1367050267639676939	https://www.instagram.com/reel/DQRET8jCm95/?igsh=Nm9jYnpyM2E2dXJz	Instagram	538	\N	approved	0	\N	2025-10-26 09:51:21	2025-10-26 21:00:01	2025-10-26 20:59:52	\N
38	11	1367050267639676939	https://www.instagram.com/reel/DQREVU7lZhf/?igsh=ams0ZnZ4dzFrcjQy	Instagram	420	\N	approved	0	\N	2025-10-26 09:52:24	2025-10-26 21:00:44	2025-10-26 21:00:15	\N
39	11	1367050267639676939	https://www.instagram.com/reel/DQREVoTDVVv/?igsh=dWh5MWxxMjEwY2h2	Instagram	374	\N	approved	0	\N	2025-10-26 09:53:55	2025-10-26 21:01:12	2025-10-26 21:00:55	\N
40	11	1367050267639676939	https://www.instagram.com/reel/DQREWJtAaD5/?igsh=MWM4a3Y0cmV0aWhpaA==	Instagram	522	\N	approved	0	\N	2025-10-26 09:55:09	2025-10-26 21:01:46	2025-10-26 21:01:28	\N
41	11	1367050267639676939	https://www.instagram.com/reel/DQREW-zFIO7/?igsh=emg2ajJ0M21nNDI5	Instagram	457	\N	approved	0	\N	2025-10-26 09:58:10	2025-10-26 21:02:18	2025-10-26 21:02:03	\N
42	11	1367050267639676939	https://www.instagram.com/reel/DQREWlejYuj/?igsh=cnBqNjQ4azVrMmp1	Instagram	394	\N	approved	0	\N	2025-10-26 09:59:50	2025-10-26 21:02:53	2025-10-26 21:02:34	\N
43	11	1367050267639676939	https://www.instagram.com/reel/DQREXp9gLio/?igsh=cHU4ZnJyc3JlbXN1	Instagram	264	\N	approved	0	\N	2025-10-26 10:00:08	2025-10-26 21:03:27	2025-10-26 21:03:01	\N
108	12	1367050267639676939	https://www.instagram.com/reel/DQhPTuij9iX/?igsh=MW10cjhkZThvanRpcQ==	Instagram	892	\N	approved	0	\N	2025-11-01 16:03:10.116668	2025-11-03 21:44:21.433066	\N	\N
46	11	1367050267639676939	https://www.instagram.com/reel/DQRVyJ_knB_/?igsh=amNmd29zdzc2bzdr	Instagram	1552	\N	approved	0	\N	2025-10-26 12:07:38	2025-10-26 21:05:55	2025-10-26 21:05:43	\N
100	12	1392007105049006243	https://www.instagram.com/reel/DQfxGmNDS9B/?igsh=amR3NDc5MnU0bWR5	Instagram	146	\N	approved	0	\N	2025-11-01 13:24:04.565843	2025-11-01 21:36:23.573192	\N	\N
101	12	1392007105049006243	https://www.instagram.com/reel/DQfxePWE_EA/?igsh=MW9yOWRhM2cwaDRxdQ==	Instagram	176	\N	approved	0	\N	2025-11-01 13:32:32.467793	2025-11-01 21:36:45.968272	\N	\N
5	11	1383213989345103893	https://youtube.com/shorts/z-escTjOLcU?feature=share	YouTube	944	\N	approved	0	\N	2025-10-23 20:35:03	2025-11-12 09:27:26.687666	2025-10-23 20:52:11	5
105	12	1392007105049006243	https://www.instagram.com/reel/DQgK0IijnzS/?igsh=YmszbjViOHBkd2M2	Instagram	125	\N	approved	0	\N	2025-11-01 13:37:00.355438	2025-11-01 14:21:28.407147	\N	\N
91	12	1367050267639676939	https://www.instagram.com/reel/DQgE-NZlcCT/?igsh=OHpkZnN2bnYxOGc2	Instagram	882	\N	approved	0	\N	2025-11-01 11:52:15.387134	2025-11-03 21:35:48.362185	\N	\N
95	12	1392007105049006243	https://www.instagram.com/reel/DQfw7_5Ejex/?igsh=MXY4YWxsbnp0Z2dxNQ==	Instagram	432	\N	approved	0	\N	2025-11-01 12:43:29.637364	2025-11-03 21:37:13.838215	\N	\N
89	12	1383213989345103893	https://youtube.com/shorts/ypFwnmcp4UE?si=tuz8WdZgnB7Wm3HK	YouTube	1130	\N	approved	0	\N	2025-11-01 06:21:46.268518	2025-11-03 14:00:41.273369	\N	\N
47	11	1367050267639676939	https://instagram.com/p/DQRY4EuCiq4/	Instagram	924	\N	approved	0	\N	2025-10-27 00:58:42	2025-10-27 09:41:37	2025-10-27 09:41:28	\N
48	11	1367050267639676939	https://www.instagram.com/reel/DQRZJzBjChf/?igsh=MWNpNnVpcW9xOHMzYQ==	Instagram	636	\N	approved	0	\N	2025-10-27 02:07:51	2025-10-27 09:42:23	2025-10-27 09:42:16	\N
49	11	1367050267639676939	https://www.instagram.com/reel/DQRZLOsgDkz/?igsh=eXdkNnZxZGc3bmYy	Instagram	547	\N	approved	0	\N	2025-10-27 02:08:10	2025-10-27 09:42:53	2025-10-27 09:42:43	\N
50	11	1367050267639676939	https://www.instagram.com/reel/DQRZL90iSIo/?igsh=b2F3ZGhpeDM3dHEx	Instagram	1049	\N	approved	0	\N	2025-10-27 02:08:26	2025-10-27 09:43:23	2025-10-27 09:43:18	\N
51	11	1367050267639676939	https://www.instagram.com/reel/DQRZMVokSTr/?igsh=Y3dlc3Q1cWpxd2Iz	Instagram	515	\N	approved	0	\N	2025-10-27 02:08:37	2025-10-27 10:07:13	2025-10-27 10:07:06	\N
52	11	1367050267639676939	https://www.instagram.com/reel/DQRZNGribQK/?igsh=anRiYnlqeWUwbDZq	Instagram	657	\N	approved	0	\N	2025-10-27 02:08:52	2025-10-27 10:07:39	2025-10-27 10:07:28	\N
53	11	1367050267639676939	https://www.instagram.com/reel/DQRZOVtjCI4/?igsh=MTBxd21zZzJhbms=	Instagram	711	\N	approved	0	\N	2025-10-27 02:09:02	2025-10-27 10:08:06	2025-10-27 10:07:56	\N
54	11	1367050267639676939	https://www.instagram.com/reel/DQRZN1aDwA1/?igsh=MWhobDRxMTMzdGU3bg==	Instagram	1773	\N	approved	0	\N	2025-10-27 02:09:13	2025-10-27 10:09:02	2025-10-27 10:08:46	\N
55	11	1367050267639676939	https://www.instagram.com/reel/DQRZPFmEzWF/?igsh=bnIzdmljcHB1N2Rm	Instagram	739	\N	approved	0	\N	2025-10-27 02:09:24	2025-10-27 10:09:37	2025-10-27 10:09:24	\N
56	11	1367050267639676939	https://www.instagram.com/reel/DQRZPjXgTaR/?igsh=ZXJuZmRmYmMzY2M3	Instagram	1245	\N	approved	0	\N	2025-10-27 02:09:34	2025-10-27 10:10:13	2025-10-27 10:09:58	\N
57	11	1367050267639676939	https://www.instagram.com/reel/DQRZQJ8CYrV/?igsh=a3E0cWVoempuOXA2	Instagram	580	\N	approved	0	\N	2025-10-27 02:09:45	2025-10-27 10:11:45	2025-10-27 10:11:37	\N
58	11	1367050267639676939	https://www.instagram.com/reel/DQRZReWjJfw/?igsh=MW9qdDltNHd3am14cQ==	Instagram	997	\N	approved	0	\N	2025-10-27 02:09:55	2025-10-27 10:12:35	2025-10-27 10:12:09	\N
59	11	1367050267639676939	https://www.instagram.com/reel/DQRZRYEE9uj/?igsh=MWR6d2hsbHRkbThjZA==	Instagram	1420	\N	approved	0	\N	2025-10-27 02:10:07	2025-10-27 10:13:25	2025-10-27 10:13:06	\N
60	11	1367050267639676939	https://www.instagram.com/reel/DQRZSDylc72/?igsh=eTlmdGtxYnNoYmsw	Instagram	524	\N	approved	0	\N	2025-10-27 02:10:22	2025-10-27 10:13:56	2025-10-27 10:13:45	\N
61	11	1367050267639676939	https://www.instagram.com/reel/DQRZSnBjAu7/?igsh=MWtic2tlczd4YXQwbA==	Instagram	885	\N	approved	0	\N	2025-10-27 02:10:32	2025-10-27 10:17:50	2025-10-27 10:17:39	\N
62	11	1367050267639676939	https://www.instagram.com/reel/DQRZTUfE-4-/?igsh=ZDljMWlueTJzb2R4	Instagram	988	\N	approved	0	\N	2025-10-27 02:10:42	2025-10-27 10:18:23	2025-10-27 10:18:15	\N
63	11	1367050267639676939	https://www.instagram.com/reel/DQRZTx8iQ5A/?igsh=aHEwMDd1ZjI1dDhx	Instagram	908	\N	approved	0	\N	2025-10-27 02:10:53	2025-10-27 10:18:52	2025-10-27 10:18:39	\N
64	11	1367050267639676939	https://www.instagram.com/reel/DQRZUYcj5R7/?igsh=MWRza29zN3l4cjYybA==	Instagram	498	\N	approved	0	\N	2025-10-27 02:11:02	2025-10-27 10:19:20	2025-10-27 10:19:07	\N
65	11	1367050267639676939	https://www.instagram.com/reel/DQRZU5ugCGH/?igsh=dDZ6NGw5aDV2aGM=	Instagram	1298	\N	approved	0	\N	2025-10-27 02:11:15	2025-10-27 10:19:49	2025-10-27 10:19:42	\N
66	11	1367050267639676939	https://www.instagram.com/reel/DQRZVt3gKYU/?igsh=MTQwZ2R0cDF1YmFrcA==	Instagram	609	\N	approved	0	\N	2025-10-27 02:11:24	2025-10-27 10:20:28	2025-10-27 10:20:14	\N
67	11	1367050267639676939	https://www.instagram.com/reel/DQRZWArDi55/?igsh=eGdpY2l4dDB5a2l1	Instagram	733	\N	approved	0	\N	2025-10-27 02:11:34	2025-10-27 10:21:08	2025-10-27 10:20:59	\N
68	11	1367050267639676939	https://www.instagram.com/reel/DQRZXFnE51f/?igsh=YWplcjQ4cWxnb3d0	Instagram	1158	\N	approved	0	\N	2025-10-27 02:11:56	2025-10-27 10:21:36	2025-10-27 10:21:25	\N
69	11	1367050267639676939	https://www.instagram.com/reel/DQRZX5JldtE/?igsh=MW03djRpbGZ3NXp4MQ==	Instagram	1352	\N	approved	0	\N	2025-10-27 02:12:11	2025-10-27 10:22:36	2025-10-27 10:22:25	\N
70	11	1367050267639676939	https://www.instagram.com/reel/DQRZYW4k3YD/?igsh=YXo5b3U4cDdqYmhn	Instagram	563	\N	approved	0	\N	2025-10-27 02:12:22	2025-10-27 10:23:05	2025-10-27 10:22:56	\N
71	11	1367050267639676939	https://www.instagram.com/reel/DQRZZODASum/?igsh=MTBta2dseHk5NWR5Zw==	Instagram	768	\N	approved	0	\N	2025-10-27 02:12:32	2025-10-27 10:23:29	2025-10-27 10:23:19	\N
72	11	1367050267639676939	https://www.instagram.com/reel/DQRZZkhAGa1/?igsh=bG9pbmJiem04bDJw	Instagram	1066	\N	approved	0	\N	2025-10-27 02:12:43	2025-10-27 10:23:49	2025-10-27 10:23:37	\N
73	11	1367050267639676939	https://www.instagram.com/reel/DQRZaYKlbK3/?igsh=N3c2bndpaXU3MnNx	Instagram	907	\N	approved	0	\N	2025-10-27 02:12:53	2025-10-27 10:24:08	2025-10-27 10:23:56	\N
102	12	1392007105049006243	https://www.instagram.com/reel/DQfxiUglWl7/?igsh=cDFrb2s4OHYwNQ==	Instagram	138	\N	approved	0	\N	2025-11-01 13:32:52.531608	2025-11-03 21:42:09.732523	\N	\N
106	12	1392007105049006243	https://www.instagram.com/reel/DQgLB0SAcWT/?igsh=bjNkanUwcHloOWlr	Instagram	121	\N	approved	0	\N	2025-11-01 13:37:22.067085	2025-11-03 21:43:12.566538	\N	\N
98	12	1392007105049006243	https://www.instagram.com/reel/DQgKkWVCY2b/?igsh=MTl2cGNocmU3ZGRzZg==	Instagram	8	\N	approved	0	\N	2025-11-01 13:05:17.576126	2025-11-03 21:38:13.764891	\N	\N
113	12	1367050267639676939	https://www.instagram.com/reel/DQhPbjbjM2D/?igsh=MTVucmpjc2J3Z252eg==	Instagram	321	\N	approved	0	\N	2025-11-01 16:07:13.66669	2025-11-03 21:45:33.784387	\N	\N
109	12	1367050267639676939	https://www.instagram.com/reel/DQhPVsxD13k/?igsh=MWZhdmQ4ZjBqYzYzag==	Instagram	771	\N	approved	0	\N	2025-11-01 16:03:27.37489	2025-11-03 21:44:58.570958	\N	\N
129	12	1367050267639676939	https://www.instagram.com/reel/DQhPnkVkgWv/?igsh=OWFzYWI2MjllZ3o2	Instagram	729	\N	approved	0	\N	2025-11-01 16:16:41.425811	2025-11-03 21:48:26.795038	\N	\N
115	12	1367050267639676939	https://www.instagram.com/reel/DQhPeqiFAEj/?igsh=Y3J2a2k0cDhoY3Zv	Instagram	678	\N	approved	0	\N	2025-11-01 16:07:42.146011	2025-11-03 21:45:55.087074	\N	\N
119	12	1367050267639676939	https://www.instagram.com/reel/DQhPi09jTXh/?igsh=MW9ianN4Mjg5bWx1OQ==	Instagram	1874	\N	approved	0	\N	2025-11-01 16:11:25.751619	2025-11-03 21:46:32.553767	\N	\N
118	12	1367050267639676939	https://www.instagram.com/reel/DQhPhVEDWF-/?igsh=dXdic3J3bWk3ZGZz	Instagram	489	\N	approved	0	\N	2025-11-01 16:11:11.162089	2025-11-03 21:46:24.063494	\N	\N
126	12	1367050267639676939	https://www.instagram.com/reel/DQhPl97j2qU/?igsh=cnRicTZxdjZnN2Q3	Instagram	1160	\N	approved	0	\N	2025-11-01 16:15:50.706866	2025-11-03 21:47:43.017961	\N	\N
114	12	1367050267639676939	https://www.instagram.com/reel/DQhPdPbAEF6/?igsh=MTR6d2hyZjFhdms2Ng==	Instagram	414	\N	approved	0	\N	2025-11-01 16:07:30.350114	2025-11-03 21:45:43.649049	\N	\N
123	12	1367050267639676939	https://www.instagram.com/reel/DQhPkgiEuyf/?igsh=MWVweDVibXh3andr	Instagram	491	\N	approved	0	\N	2025-11-01 16:13:07.51014	2025-11-03 21:47:15.74896	\N	\N
92	12	1367050267639676939	https://www.instagram.com/reel/DQgQWmGkzEq/?igsh=cGJpZzZpdjZtZ2F4	Instagram	626	\N	approved	0	\N	2025-11-01 11:52:30.150742	2025-11-03 21:36:23.421175	\N	\N
96	12	1392007105049006243	https://www.instagram.com/reel/DQgKofqFKqU/?igsh=b3RldmRsNng3dTVt	Instagram	849	\N	approved	0	\N	2025-11-01 12:47:02.047285	2025-11-03 21:37:36.117159	\N	\N
134	12	1367050267639676939	https://www.instagram.com/reel/DQhPpoODfNT/?igsh=aXU3ODQwc3MxenR1	Instagram	349	\N	approved	0	\N	2025-11-01 16:18:04.568706	2025-11-03 21:49:35.49255	\N	\N
93	12	1367050267639676939	https://www.instagram.com/reel/DQgQWFKgRu0/?igsh=ZHYwZDM2MGtya2dk	Instagram	850	\N	approved	0	\N	2025-11-01 11:52:48.148218	2025-11-03 21:36:33.297175	\N	\N
132	12	1367050267639676939	https://www.instagram.com/reel/DQhPopZjRkQ/?igsh=MTcxbXFydG5qNmVrZQ==	Instagram	1566	\N	approved	0	\N	2025-11-01 16:17:18.89819	2025-11-03 21:49:00.535258	\N	\N
137	12	1367050267639676939	https://www.instagram.com/reel/DQhPrH8FL7v/?igsh=MzdsbWp1aXc3ZDFo	Instagram	450	\N	approved	0	\N	2025-11-01 16:25:57.635481	2025-11-03 21:50:04.893613	\N	\N
136	12	1367050267639676939	https://www.instagram.com/reel/DQhPqjggSYK/?igsh=ZWpnZWg1YXp2MXE=	Instagram	692	\N	approved	0	\N	2025-11-01 16:25:39.611832	2025-11-03 21:49:51.748911	\N	\N
120	12	1367050267639676939	https://www.instagram.com/reel/DQhPia5iJ4I/?igsh=N3lxbml2eHRldmJs	Instagram	894	\N	approved	0	\N	2025-11-01 16:12:04.98498	2025-11-03 21:46:47.265985	\N	\N
124	12	1367050267639676939	https://www.instagram.com/reel/DQhPkSoCNy2/?igsh=em9scndhZGc3cmti	Instagram	459	\N	approved	0	\N	2025-11-01 16:14:13.199483	2025-11-03 21:47:28.054583	\N	\N
110	12	1367050267639676939	https://www.instagram.com/reel/DQhPXY6Cjyf/?igsh=MTQyc2l6NmMxdmV4ag==	Instagram	561	\N	approved	0	\N	2025-11-01 16:03:48.23163	2025-11-03 21:45:07.47089	\N	\N
149	12	583205299494584321	https://www.instagram.com/reel/DQepEktj16b/?igsh=bnljb2h2eXMwbGFm	Instagram	2116	\N	approved	0	\N	2025-11-01 18:39:27.859476	2025-11-03 21:57:45.451177	\N	\N
127	12	1367050267639676939	https://www.instagram.com/reel/DQhPlqtiPET/?igsh=MTlnOWw3enR2dGFjaw==	Instagram	926	\N	approved	0	\N	2025-11-01 16:16:05.858816	2025-11-03 21:47:51.895912	\N	\N
130	12	1367050267639676939	https://www.instagram.com/reel/DQhPm3PAlC2/?igsh=MTY2YnBqbGd1ZXBt	Instagram	395	\N	approved	0	\N	2025-11-01 16:16:54.905242	2025-11-03 21:48:41.282137	\N	\N
107	12	1051597179615187044	https://www.instagram.com/reel/DQhLFTTk5QJ/?igsh=MXEycWprZ2JibTZjbA==	Instagram	2262	\N	approved	0	\N	2025-11-01 15:13:26.114348	2025-11-03 21:43:35.596516	\N	\N
6	11	1383213989345103893	https://youtube.com/shorts/E-3tuK8ObbI?feature=share	YouTube	1635	\N	approved	0	\N	2025-10-24 02:10:42	2025-11-02 21:01:39.899542	2025-10-24 08:11:32	6
7	11	1383213989345103893	https://youtube.com/shorts/sqy3gKqfg8c?feature=share	YouTube	1043	\N	approved	0	\N	2025-10-24 02:13:32	2025-10-31 17:57:34	2025-10-24 08:12:22	7
12	11	1383213989345103893	https://youtube.com/shorts/eDdL9uV4OZI?si=GPyq0Ee3rkPUOIuL	YouTube	1003	\N	approved	0	\N	2025-10-26 06:08:25	2025-10-29 10:10:56	2025-10-26 08:51:24	12
14	11	1383213989345103893	https://youtube.com/shorts/zxcZUH7mSYY?si=ReS8MHlzfbp9Od-X	YouTube	863	\N	approved	0	\N	2025-10-26 06:28:28	2025-10-31 10:06:52	2025-10-26 08:53:00	14
15	11	1383213989345103893	https://youtube.com/shorts/g_mVzkaxs4I?si=f1UsQOZ1UQDg8M83	YouTube	1209	\N	approved	0	\N	2025-10-26 06:32:26	2025-10-31 10:06:53	2025-10-26 08:53:28	15
44	11	1383213989345103893	https://vm.tiktok.com/ZP8DeAoKV/	TikTok	984	\N	approved	0	\N	2025-10-26 11:46:52	2025-10-26 21:04:23	2025-10-26 21:04:13	44
45	11	1383213989345103893	https://vm.tiktok.com/ZP8DehXpF/	TikTok	825	\N	approved	0	\N	2025-10-26 11:49:35	2025-10-26 21:05:07	2025-10-26 21:04:44	45
172	12	1383213989345103893	https://youtube.com/shorts/-05llYUYH9A?si=18TogVuvpCKTMhAm	YouTube	1172	\N	approved	0	\N	2025-11-02 08:22:18.662828	2025-11-12 09:28:38.561294	\N	\N
153	12	583205299494584321	https://www.instagram.com/reel/DQZud3IjANr/?igsh=dXkwbnN4cmZzZWoy	Instagram	1330	\N	approved	0	\N	2025-11-01 18:40:37.657158	2025-11-03 21:59:48.49175	\N	\N
131	12	1367050267639676939	https://www.instagram.com/reel/DQhPpBugXvS/?igsh=MTR5dzF4NW1lb2Jmdw==	Instagram	533	\N	approved	0	\N	2025-11-01 16:17:06.796075	2025-11-03 21:48:50.664014	\N	\N
139	12	1367050267639676939	https://www.instagram.com/reel/DQhPrubAo6h/?igsh=MTVtdHhjN3diODhzcg==	Instagram	1044	\N	approved	0	\N	2025-11-01 16:26:21.814452	2025-11-03 21:50:28.72592	\N	\N
142	12	1367050267639676939	https://www.instagram.com/reel/DQhPt4sAF7p/?igsh=Y3VlMDNrd2NmaGM5	Instagram	1067	\N	approved	0	\N	2025-11-01 16:27:05.605138	2025-11-03 21:50:53.627535	\N	\N
144	12	583205299494584321	https://www.instagram.com/reel/DQhiNivEnL2/?igsh=MWgyMndjNHNkcjJleA==	Instagram	2008	\N	approved	0	\N	2025-11-01 18:37:50.193993	2025-11-03 21:53:05.124905	\N	\N
146	12	583205299494584321	https://www.instagram.com/reel/DQg6VljDC1V/?igsh=cTlhdDh2bHljNm1j	Instagram	2076	\N	approved	0	\N	2025-11-01 18:38:35.075201	2025-11-03 21:56:36.624117	\N	\N
103	12	1392007105049006243	https://www.instagram.com/reel/DQgKtAdFRou/?igsh=NzUzNTBza3Q2Zjh3	Instagram	10	\N	approved	0	\N	2025-11-01 13:36:06.060342	2025-11-03 21:42:32.56377	\N	\N
155	12	583205299494584321	https://www.instagram.com/reel/DQhR3pQDyOZ/?igsh=cmU1ejlzOXA0Zzlo	Instagram	1516	\N	approved	0	\N	2025-11-01 18:41:45.046465	2025-11-03 22:01:29.358799	\N	\N
156	12	583205299494584321	https://www.instagram.com/reel/DQg8tioCTTy/?igsh=dmVxaGV1eXg0anpl	Instagram	1667	\N	approved	0	\N	2025-11-01 18:42:01.691922	2025-11-03 22:01:46.470535	\N	\N
8	11	1383213989345103893	https://youtube.com/shorts/p-pP1bNXgJI?feature=share	YouTube	875	\N	approved	0	\N	2025-10-24 02:16:02	2025-11-12 09:28:47.660987	2025-10-24 08:13:07	8
159	12	583205299494584321	https://www.instagram.com/reel/DQe9XuKDaxS/?igsh=M2Q4NWJ0Zm5obHY5	Instagram	910	\N	approved	0	\N	2025-11-01 18:42:51.390769	2025-11-03 22:02:48.092841	\N	\N
162	12	583205299494584321	https://www.instagram.com/reel/DQcZLUojY2s/?igsh=MXJ2cG5wNXpqdWF1ag==	Instagram	1249	\N	approved	0	\N	2025-11-01 18:43:40.498289	2025-11-03 22:04:24.532309	\N	\N
164	12	583205299494584321	https://www.instagram.com/reel/DQb4hRsjL3O/?igsh=MXR3enZkaXo3emp5aw==	Instagram	1059	\N	approved	0	\N	2025-11-01 18:44:10.576611	2025-11-03 22:04:58.030099	\N	\N
166	12	583205299494584321	https://www.instagram.com/reel/DQZ3tUfjSqt/?igsh=YnQ5ZW00ZHloaHc3	Instagram	1909	\N	approved	0	\N	2025-11-01 18:44:43.664838	2025-11-03 22:05:50.454883	\N	\N
168	12	583205299494584321	https://www.instagram.com/reel/DQhkaeQlWRX/?igsh=eDB3MGRycHBxdzBz	Instagram	1448	\N	approved	0	\N	2025-11-01 18:52:29.789177	2025-11-03 22:06:43.860557	\N	\N
169	12	583205299494584321	https://www.instagram.com/reel/DQhwEIZkdZe/?igsh=amhieXVwY2R1NjY1	Instagram	1392	\N	approved	0	\N	2025-11-02 06:57:42.862031	2025-11-03 22:07:11.786116	\N	\N
116	12	1367050267639676939	https://www.instagram.com/reel/DQhPgTxjUoF/?igsh=YjF3cDlhcXNzOWQ0	Instagram	367	\N	approved	0	\N	2025-11-01 16:08:05.173999	2025-11-03 21:46:03.318966	\N	\N
138	12	1367050267639676939	https://www.instagram.com/reel/DQhPsIljpFx/?igsh=Nm5pcGN1ZTduaHg=	Instagram	1560	\N	approved	0	\N	2025-11-01 16:26:09.143124	2025-11-03 21:50:20.683534	\N	\N
13	11	1383213989345103893	https://youtube.com/shorts/prf5hJWALyA?si=uKA2CZQYtEiQeQxk	YouTube	2737	\N	approved	0	\N	2025-10-26 06:15:09	2025-11-12 09:28:49.810995	2025-10-26 08:52:05	13
158	12	583205299494584321	https://www.instagram.com/reel/DQfT4-hDUQD/?igsh=NDhmdTVncmlnZDZ2	Instagram	1370	\N	approved	0	\N	2025-11-01 18:42:34.68346	2025-11-03 22:02:24.339172	\N	\N
170	12	1383213989345103893	https://youtube.com/shorts/iqPDloLt9pE?si=YbDMlJPdEKac3xrz	YouTube	940	\N	approved	0	\N	2025-11-02 08:20:18.858919	2025-11-12 09:28:50.951362	\N	\N
90	12	1383213989345103893	https://youtube.com/shorts/UhRl478VwpE?si=Dipb7RdoSPP8hOxi	YouTube	1166	\N	approved	0	\N	2025-11-01 06:22:05.565588	2025-11-03 21:01:27.259176	\N	\N
16	11	1383213989345103893	https://youtube.com/shorts/szHx9QDSS-c?si=kP4hr1U0WxAVIiCy	YouTube	926	\N	approved	0	\N	2025-10-26 06:35:09	2025-11-03 00:01:27.844813	2025-10-26 08:54:23	16
4	11	1383213989345103893	https://youtube.com/shorts/LurKS8ZMz9Y?feature=share	YouTube	1222	\N	approved	0	\N	2025-10-23 09:23:18	2025-11-12 09:28:28.276717	2025-10-23 09:24:19	4
174	12	1383213989345103893	https://youtube.com/shorts/vqRkIYuEAVU?feature=share	YouTube	918	\N	approved	0	\N	2025-11-02 09:16:45.04543	2025-11-12 09:29:00.426545	\N	\N
87	12	1383213989345103893	https://youtube.com/shorts/O6s3lh3Wjew?si=hCUmusHf_0WJT68k	YouTube	1124	\N	approved	0	\N	2025-11-01 02:09:54.151109	2025-11-03 12:02:14.9463	\N	\N
150	12	583205299494584321	https://www.instagram.com/reel/DQcrv1ijL2w/?igsh=MXNtMG5jbmlzazYyMA==	Instagram	797	\N	approved	0	\N	2025-11-01 18:39:43.171734	2025-11-03 21:58:13.796768	\N	\N
125	12	1367050267639676939	https://www.instagram.com/reel/DQhPlDCAfhC/?igsh=ZjJjN2djYTV0czcw	Instagram	307	\N	approved	0	\N	2025-11-01 16:15:31.010272	2025-11-03 21:47:35.987532	\N	\N
161	12	583205299494584321	https://www.instagram.com/reel/DQcsiKBjZBF/?igsh=MXRoNnQ1b3l1N2Y3Zw==	Instagram	1618	\N	approved	0	\N	2025-11-01 18:43:21.468168	2025-11-03 22:04:04.032507	\N	\N
104	12	1392007105049006243	https://www.instagram.com/reel/DQgKwQGj6vM/?igsh=MXh4NGJrajVtcGp2NA==	Instagram	72	\N	approved	0	\N	2025-11-01 13:36:36.823597	2025-11-03 21:42:50.473262	\N	\N
81	12	1383213989345103893	https://youtube.com/shorts/CWKhz9DbthY?si=VU-Fv7hj_7EjCJDK	YouTube	1850	\N	approved	0	\N	2025-11-01 00:30:27.41726	2025-11-12 09:29:02.576352	\N	\N
128	12	1367050267639676939	https://www.instagram.com/reel/DQhPnDvAUiR/?igsh=MTZiZzk1a2lkb2g5aA==	Instagram	1541	\N	approved	0	\N	2025-11-01 16:16:26.463355	2025-11-03 21:48:15.099198	\N	\N
84	12	1383213989345103893	https://youtube.com/shorts/PExJPhQP57I?si=Xs8ZcxtvyEAkDtwz	YouTube	1074	\N	approved	0	\N	2025-11-01 02:08:57.158193	2025-11-12 09:29:08.721853	\N	\N
133	12	1367050267639676939	https://www.instagram.com/reel/DQhPoPRApgg/?igsh=OXo3MWY2bjhrZDV2	Instagram	394	\N	approved	0	\N	2025-11-01 16:17:33.054088	2025-11-03 21:49:27.449953	\N	\N
145	12	583205299494584321	https://www.instagram.com/reel/DQhOkRFj7LB/?igsh=aDB1enR4cnlhcnhj	Instagram	736	\N	approved	0	\N	2025-11-01 18:38:13.049632	2025-11-03 21:53:35.102925	\N	\N
112	12	1367050267639676939	https://www.instagram.com/reel/DQhPZ4BFNKl/?igsh=N21qZzNldHRpM2F5	Instagram	1733	\N	approved	0	\N	2025-11-01 16:06:40.966004	2025-11-03 21:45:25.305105	\N	\N
147	12	583205299494584321	https://www.instagram.com/reel/DQfS-1XjMiC/?igsh=N284djkxN210cG83	Instagram	1231	\N	approved	0	\N	2025-11-01 18:38:55.171467	2025-11-03 21:56:57.924968	\N	\N
135	12	1367050267639676939	https://www.instagram.com/reel/DQhPqEZjJYv/?igsh=MWFlZ3hmZDd5OHhnNQ==	Instagram	919	\N	approved	0	\N	2025-11-01 16:25:14.063633	2025-11-03 21:49:42.328588	\N	\N
75	12	1383213989345103893	https://youtube.com/shorts/wwAikH7hMoc?si=v2KR1sCfT9l3XQxd	YouTube	1097	\N	approved	0	\N	2025-11-01 00:28:10.176609	2025-11-12 09:29:14.886395	\N	\N
117	12	1367050267639676939	https://www.instagram.com/reel/DQhPg0FExNP/?igsh=MXUxMHpqYWFscHAxcQ==	Instagram	777	\N	approved	0	\N	2025-11-01 16:10:56.122099	2025-11-03 21:46:15.187688	\N	\N
76	12	1383213989345103893	https://youtube.com/shorts/9npHHbiLAPE?si=H2IVqfpCnA95vRuv	YouTube	957	\N	approved	0	\N	2025-11-01 00:28:24.693262	2025-11-02 00:02:06.456472	\N	\N
121	12	1367050267639676939	https://www.instagram.com/reel/DQhPh9vAgyl/?igsh=aXliYTk0ZDYxeWEx	Instagram	363	\N	approved	0	\N	2025-11-01 16:12:43.539167	2025-11-03 21:46:58.202189	\N	\N
111	12	1367050267639676939	https://www.instagram.com/reel/DQhPYNsiv82/?igsh=NmZxdnJyamd0aHpi	Instagram	1303	\N	approved	0	\N	2025-11-01 16:06:28.766451	2025-11-03 21:45:16.106251	\N	\N
122	12	1367050267639676939	https://www.instagram.com/reel/DQhPjUpEgGd/?igsh=Y2g4ZXBram1lYnZx	Instagram	406	\N	approved	0	\N	2025-11-01 16:12:53.885456	2025-11-03 21:47:07.160164	\N	\N
85	12	1383213989345103893	https://youtube.com/shorts/_gdaVvG17a0?si=2vY4ElhYa-ozD-rE	YouTube	3385	\N	approved	0	\N	2025-11-01 02:09:14.397338	2025-11-12 09:29:17.031094	\N	\N
140	12	1367050267639676939	https://www.instagram.com/reel/DQhPs39FO7_/?igsh=Zmxha3FzaDY5azl2	Instagram	494	\N	approved	0	\N	2025-11-01 16:26:36.176539	2025-11-03 21:50:39.943752	\N	\N
88	12	1383213989345103893	https://youtube.com/shorts/Y__dO2CwHKE?si=vlcsYZc2ZR-uM9pO	YouTube	1006	\N	approved	0	\N	2025-11-01 02:10:10.596647	2025-11-12 09:29:20.300333	\N	\N
86	12	1383213989345103893	https://youtube.com/shorts/Nt7jKJYBoSA?si=s-bESmNH8DhkMx60	YouTube	1293	\N	approved	0	\N	2025-11-01 02:09:35.135003	2025-11-02 09:02:40.262966	\N	\N
74	12	1383213989345103893	https://youtube.com/shorts/RlDJXmYmbbA?si=NP1iY4v3F2qVKlpg	YouTube	1628	\N	approved	0	\N	2025-11-01 00:27:16.735078	2025-11-14 13:02:50.201598	\N	\N
171	12	1383213989345103893	https://youtube.com/shorts/yP5JrhQdLKQ?si=PGVyZp4RceZiWTXS	YouTube	914	\N	approved	0	\N	2025-11-02 08:20:59.271392	2025-11-12 09:29:27.446793	\N	\N
82	12	1383213989345103893	https://vm.tiktok.com/ZP8DrfpvF/	TikTok	378	\N	approved	0	\N	2025-11-01 00:32:28.713468	2025-11-01 21:18:28.452544	\N	\N
151	12	583205299494584321	https://www.instagram.com/reel/DQcE-u7DEcD/?igsh=dWozdm03YnRoZTE2	Instagram	1715	\N	approved	0	\N	2025-11-01 18:40:00.846779	2025-11-03 21:58:36.036355	\N	\N
141	12	1367050267639676939	https://www.instagram.com/reel/DQhPtZTDu8r/?igsh=d3FsdGFycTc2bjY5	Instagram	459	\N	approved	0	\N	2025-11-01 16:26:48.368212	2025-11-03 21:50:45.545687	\N	\N
143	12	1367050267639676939	https://www.instagram.com/reel/DQhPuq1irF9/?igsh=MXRyeG1uZTBodG83Nw==	Instagram	380	\N	approved	0	\N	2025-11-01 16:27:18.832493	2025-11-03 21:51:05.315203	\N	\N
148	12	583205299494584321	https://www.instagram.com/reel/DQe8uSODH3u/?igsh=MTBzanRsOXdzaHN6Nw==	Instagram	2124	\N	approved	0	\N	2025-11-01 18:39:11.366221	2025-11-03 21:57:23.535454	\N	\N
152	12	583205299494584321	https://www.instagram.com/reel/DQZ7Z9pDJaa/?igsh=MWxvZGE1c3M3MzN2dQ==	Instagram	1072	\N	approved	0	\N	2025-11-01 18:40:19.00141	2025-11-03 21:59:25.378562	\N	\N
173	12	1383213989345103893	https://youtube.com/shorts/t4RPvrKfvBA?si=H7ZSUz45qmC6XGkE	YouTube	2313	\N	approved	0	\N	2025-11-02 08:22:41.788869	2025-11-12 09:29:34.602104	\N	\N
154	12	583205299494584321	https://www.instagram.com/reel/DQhSG95lI8N/?igsh=MTVydzEzbDJwd2d1dw==	Instagram	1109	\N	approved	0	\N	2025-11-01 18:41:27.307488	2025-11-03 22:00:53.774593	\N	\N
157	12	583205299494584321	https://www.instagram.com/reel/DQgqz-gDZUj/?igsh=eGV3YmVtYXI0eHA5	Instagram	1426	\N	approved	0	\N	2025-11-01 18:42:20.120046	2025-11-03 22:02:08.254504	\N	\N
78	12	1383213989345103893	https://youtube.com/shorts/g7sEs8vyOP4?si=SlsI4CDzwrOoGERg	YouTube	1214	\N	approved	0	\N	2025-11-01 00:29:01.72823	2025-11-12 09:28:54.226246	\N	\N
160	12	583205299494584321	https://www.instagram.com/reel/DQeo6ExEpFC/?igsh=MTdtZndtOXZ6aWtnbg==	Instagram	1380	\N	approved	0	\N	2025-11-01 18:43:07.332639	2025-11-03 22:03:56.451878	\N	\N
163	12	583205299494584321	https://www.instagram.com/reel/DQcJNDhDNrI/?igsh=N3FtNjUxb2toZ3Y=	Instagram	1081	\N	approved	0	\N	2025-11-01 18:43:55.419764	2025-11-03 22:04:39.03184	\N	\N
165	12	583205299494584321	https://www.instagram.com/reel/DQaJAWeCtxj/?igsh=bnFqeTZ2dWxuM3ls	Instagram	2361	\N	approved	0	\N	2025-11-01 18:44:25.754598	2025-11-03 22:05:15.103427	\N	\N
167	12	583205299494584321	https://www.instagram.com/reel/DQZreFhDaN7/?igsh=MWJ5d2tvM3Q1bjMxdw==	Instagram	4741	\N	approved	0	\N	2025-11-01 18:44:58.865604	2025-11-03 22:06:15.196112	\N	\N
79	12	1383213989345103893	https://youtube.com/shorts/eiGSEP3uZCI?si=XJ42jNCXOzdwDaxk	YouTube	1151	\N	approved	0	\N	2025-11-01 00:29:18.019894	2025-11-16 00:02:52.895256	\N	\N
80	12	1383213989345103893	https://youtube.com/shorts/7N7cQ7tsLsA?si=2e8B_-20QPQaG2DD	YouTube	1165	\N	approved	0	\N	2025-11-01 00:29:35.683956	2025-11-12 09:29:36.839041	\N	\N
94	12	1367050267639676939	https://www.instagram.com/reel/DQgQXV7AoW5/?igsh=YWRhdjcwb2o1NnBq	Instagram	875	\N	approved	0	\N	2025-11-01 11:53:07.650633	2025-11-03 21:36:41.270206	\N	\N
77	12	1383213989345103893	https://youtube.com/shorts/3vbwL8t163Q?si=K9ZSknzmn-dJRxVc	YouTube	1200	\N	approved	0	\N	2025-11-01 00:28:41.141703	2025-11-13 22:02:37.350762	\N	\N
176	12	694069484431999066	https://www.instagram.com/reel/DQitEPwkobx/?igsh=d254MmN2ZHd0dTBx	Instagram	380	\N	approved	0	\N	2025-11-02 10:43:23.588953	2025-11-03 22:09:30.992636	\N	\N
177	12	694069484431999066	https://www.instagram.com/reel/DQjOyTLEnDz/?igsh=MWw4b2poMXZlMmM0Mw==	Instagram	406	\N	approved	0	\N	2025-11-02 10:44:45.569832	2025-11-03 22:10:54.732327	\N	\N
179	12	694069484431999066	https://www.instagram.com/reel/DQjXoPTkqdF/?igsh=dGRzZWZneTFiNGp1	Instagram	952	\N	approved	0	\N	2025-11-02 12:10:55.474055	2025-11-03 22:12:03.749495	\N	\N
175	12	1367050267639676939	https://www.instagram.com/reel/DQhMOc_Eh5B/?igsh=ZnV4Z2FlYjgyM3Y=	Instagram	1306	\N	approved	0	\N	2025-11-02 09:32:19.017749	2025-11-03 22:09:07.608719	\N	\N
188	12	1392007105049006243	https://www.instagram.com/reel/DQhUP-3EaM8/?igsh=dXFlbDY0ZXVqOWI3	Instagram	94	\N	approved	0	\N	2025-11-02 12:28:49.751926	2025-11-03 22:13:58.325442	\N	\N
180	12	694069484431999066	https://www.instagram.com/reel/DQjcMXIEuQt/?igsh=eDU1b2w4bWowMmYw	Instagram	328	\N	approved	0	\N	2025-11-02 12:25:18.117041	2025-11-03 22:12:26.378221	\N	\N
182	12	1392007105049006243	https://www.instagram.com/reel/DQgKDbYlRS9/?igsh=MW1kb21ka3J1dTR2Ng==	Instagram	4	\N	approved	0	\N	2025-11-02 12:25:42.791094	2025-11-02 18:41:50.354123	\N	\N
183	12	1392007105049006243	https://www.instagram.com/reel/DQgKHHdjZxq/?igsh=MWZkMnM4bG5tdDd1ag==	Instagram	21	\N	approved	0	\N	2025-11-02 12:26:14.5693	2025-11-02 18:42:01.935485	\N	\N
184	12	1392007105049006243	https://www.instagram.com/reel/DQgKNtyiYAg/?igsh=dG4xZmlpeG9nMmdj	Instagram	5	\N	approved	0	\N	2025-11-02 12:27:10.456809	2025-11-02 18:42:17.246371	\N	\N
194	12	1392007105049006243	https://www.instagram.com/reel/DQhWewzD02H/?igsh=MXJzcDNya2M1czhzMw==	Instagram	317	\N	approved	0	\N	2025-11-02 12:30:36.24577	2025-11-03 22:15:14.543014	\N	\N
189	12	1392007105049006243	https://www.instagram.com/reel/DQhWSuLiPSo/?igsh=YTM4MTJmenFwbDhm	Instagram	94	\N	approved	0	\N	2025-11-02 12:29:08.163104	2025-11-03 22:14:32.867033	\N	\N
186	12	1392007105049006243	https://www.instagram.com/reel/DQgKUjbjynE/?igsh=d2pqdDBreG1qcG5k	Instagram	129	\N	approved	0	\N	2025-11-02 12:27:50.033537	2025-11-02 18:42:41.188449	\N	\N
185	12	1392007105049006243	https://www.instagram.com/reel/DQgKRyuCLCH/?igsh=MWgzcjhhbG9ram1ocQ==	Instagram	154	\N	approved	0	\N	2025-11-02 12:27:29.686707	2025-11-02 18:42:25.559494	\N	\N
190	12	1392007105049006243	https://www.instagram.com/reel/DQhWV4xiHgW/?igsh=MWJkY2R5emtzdXE5bA==	Instagram	25	\N	approved	0	\N	2025-11-02 12:29:24.71309	2025-11-02 18:44:24.907061	\N	\N
191	12	1392007105049006243	https://www.instagram.com/reel/DQhWWw9EroB/?igsh=MXQ4djJqenhsemdo	Instagram	36	\N	approved	0	\N	2025-11-02 12:29:41.537927	2025-11-02 18:44:32.524487	\N	\N
192	12	1392007105049006243	https://www.instagram.com/reel/DQhWa5tgBGh/?igsh=N3Azczhqd3Zqam42	Instagram	57	\N	approved	0	\N	2025-11-02 12:29:57.459628	2025-11-02 18:44:41.100296	\N	\N
193	12	1392007105049006243	https://www.instagram.com/reel/DQhWcV8gbXM/?igsh=NjcxNWszZTUxZWlj	Instagram	22	\N	approved	0	\N	2025-11-02 12:30:14.010569	2025-11-02 18:44:54.137428	\N	\N
200	12	694069484431999066	https://www.instagram.com/reel/DQjdsTnEjxH/?igsh=MWszdGt3bXJmN2djNQ==	Instagram	247	\N	approved	0	\N	2025-11-02 13:52:57.362637	2025-11-03 22:16:11.021527	\N	\N
195	12	1392007105049006243	https://www.instagram.com/reel/DQhWd7aD_RX/?igsh=c2ZnMXg5aTV3NHM5	Instagram	265	\N	approved	0	\N	2025-11-02 12:30:51.976279	2025-11-02 18:45:10.893911	\N	\N
196	12	1392007105049006243	https://www.instagram.com/reel/DQhWfyEib1u/?igsh=MTM2OXpsaXhkOG1pYQ==	Instagram	105	\N	approved	0	\N	2025-11-02 12:31:07.940499	2025-11-02 18:46:15.021214	\N	\N
197	12	1392007105049006243	https://www.instagram.com/reel/DQhWiDkgj_h/?igsh=ZmZjMGw2MnB5ODQ2	Instagram	133	\N	approved	0	\N	2025-11-02 12:31:21.631499	2025-11-02 18:46:22.258878	\N	\N
198	12	1392007105049006243	https://www.instagram.com/reel/DQhWmBQDCl1/?igsh=MTRteDUzMmFnNHpoaQ==	Instagram	47	\N	approved	0	\N	2025-11-02 12:31:35.211668	2025-11-02 18:46:30.276126	\N	\N
199	12	1392007105049006243	https://www.instagram.com/reel/DQhWoBDgug-/?igsh=MWwxcDRleWt2Zmh4Mg==	Instagram	13	\N	approved	0	\N	2025-11-02 12:31:51.809112	2025-11-02 18:46:36.718337	\N	\N
202	12	1367050267639676939	https://www.instagram.com/reel/DQjd4p0CW9z/?igsh=MXY5Y2UwMmhnc285dw==	Instagram	3212	\N	approved	0	\N	2025-11-02 14:32:17.010866	2025-11-03 22:21:30.746875	\N	\N
201	12	694069484431999066	https://www.instagram.com/reel/DQjgVHQEhPm/?igsh=MTZ3enhxdDJkazRudw==	Instagram	390	\N	approved	0	\N	2025-11-02 13:53:39.268708	2025-11-03 22:18:18.901268	\N	\N
203	12	1367050267639676939	https://www.instagram.com/reel/DQjd5bNANeG/?igsh=MWx3cW0xMXRzc3RtMw==	Instagram	867	\N	approved	0	\N	2025-11-02 14:32:30.807034	2025-11-03 22:23:23.744211	\N	\N
204	12	1367050267639676939	https://www.instagram.com/reel/DQjeBKnlOew/?igsh=MTlrcTk4eWZnbXRjZw==	Instagram	3884	\N	approved	0	\N	2025-11-02 14:32:42.367415	2025-11-03 22:23:27.609218	\N	\N
205	12	1367050267639676939	https://www.instagram.com/reel/DQjeBwBjoYp/?igsh=MXNvZDZzdHo0a3Nzag==	Instagram	1444	\N	approved	0	\N	2025-11-02 14:32:51.36233	2025-11-03 22:24:48.520159	\N	\N
206	12	1367050267639676939	https://www.instagram.com/reel/DQjeQ-8AFlS/?igsh=ZzI0OGNzMXdyZXhq	Instagram	3533	\N	approved	0	\N	2025-11-02 14:33:05.796972	2025-11-03 22:25:04.25292	\N	\N
207	12	1367050267639676939	https://www.instagram.com/reel/DQjeRZZDkEu/?igsh=azMwcXF2eXdnbTc=	Instagram	1172	\N	approved	0	\N	2025-11-02 14:33:15.675857	2025-11-03 22:25:11.789423	\N	\N
209	12	1367050267639676939	https://www.instagram.com/reel/DQjeZd2j-uS/?igsh=MWI2M2dna3huNGljag==	Instagram	1427	\N	approved	0	\N	2025-11-02 14:33:36.421704	2025-11-03 22:25:38.128099	\N	\N
210	12	1367050267639676939	https://www.instagram.com/reel/DQjfMZLiUFx/?igsh=Z241OTh0MnY4YXU=	Instagram	5079	\N	approved	0	\N	2025-11-02 14:33:44.732326	2025-11-03 22:25:48.990561	\N	\N
212	12	1367050267639676939	https://www.instagram.com/reel/DQjfSzaghmz/?igsh=M3Bmcnc2Nnd3NmFr	Instagram	1151	\N	approved	0	\N	2025-11-02 14:34:05.036285	2025-11-03 22:27:33.421488	\N	\N
211	12	1367050267639676939	https://www.instagram.com/reel/DQjfRaxkRMZ/?igsh=MWNya3ZkaHR4M3FvZg==	Instagram	5402	\N	approved	0	\N	2025-11-02 14:33:55.407888	2025-11-03 22:27:08.940884	\N	\N
213	12	1367050267639676939	https://www.instagram.com/reel/DQjfT9bDtZd/?igsh=amMyZWprZXJkZDE4	Instagram	1424	\N	approved	0	\N	2025-11-02 14:34:14.970991	2025-11-03 22:27:45.049808	\N	\N
214	12	1367050267639676939	https://www.instagram.com/reel/DQjfVWPjb6m/?igsh=MWc2bG42MzZveHpvaQ==	Instagram	2643	\N	approved	0	\N	2025-11-02 14:34:28.030302	2025-11-03 22:27:54.216493	\N	\N
215	12	1367050267639676939	https://www.instagram.com/reel/DQjfWWZja75/?igsh=OGZvODl2dTNyZXh5	Instagram	2411	\N	approved	0	\N	2025-11-02 14:34:37.908242	2025-11-03 22:28:03.614694	\N	\N
216	12	1367050267639676939	https://www.instagram.com/reel/DQjfXRMkzCE/?igsh=MW5nZnQwaHJ3bDVvZg==	Instagram	1757	\N	approved	0	\N	2025-11-02 14:34:48.105102	2025-11-03 22:28:51.96647	\N	\N
217	12	1367050267639676939	https://www.instagram.com/reel/DQjfZTkDtKM/?igsh=cjEza3NtOG1hdmlm	Instagram	2792	\N	approved	0	\N	2025-11-02 14:35:01.346478	2025-11-03 22:29:00.935985	\N	\N
218	12	1367050267639676939	https://www.instagram.com/reel/DQjfZC_k4tv/?igsh=ZXI4ZDkzdjI4cWZw	Instagram	2596	\N	approved	0	\N	2025-11-02 14:35:11.068288	2025-11-03 22:29:17.263488	\N	\N
219	12	1367050267639676939	https://www.instagram.com/reel/DQjfZuHjrOJ/?igsh=MTJyNGprcXN1ZG82bg==	Instagram	1833	\N	approved	0	\N	2025-11-02 14:35:25.84083	2025-11-03 22:29:26.531991	\N	\N
83	12	1383213989345103893	https://youtube.com/shorts/pXYGhf_SKi8?si=yIaw1aNGIJpmN-fH	YouTube	1073	\N	approved	0	\N	2025-11-01 02:07:33.693802	2025-11-12 09:30:21.389011	\N	\N
181	12	1392007105049006243	https://www.instagram.com/reel/DQfv0jLja7O/?igsh=cGtzbTlrczYwdTM=	Instagram	134	\N	approved	0	\N	2025-11-02 12:25:22.096082	2025-11-03 22:12:41.719495	\N	\N
178	12	1392007105049006243	https://www.instagram.com/reel/DQhWcxgDMKM/?igsh=MmU4dGVrbjVmMXhs	Instagram	429	\N	approved	0	\N	2025-11-02 11:41:32.748195	2025-11-03 22:11:53.995056	\N	\N
223	12	1367050267639676939	https://www.instagram.com/reel/DQjfaZcArKy/?igsh=MXFsc2dkbHp1aWlmdQ==	Instagram	1829	\N	approved	0	\N	2025-11-02 14:36:12.155912	2025-11-03 22:30:30.455361	\N	\N
224	12	1367050267639676939	https://www.instagram.com/reel/DQjfbzGEWHB/?igsh=a2l6NzFxaHRqN2Y2	Instagram	3526	\N	approved	0	\N	2025-11-02 14:36:34.705845	2025-11-03 22:30:53.43732	\N	\N
230	12	1367050267639676939	https://www.instagram.com/reel/DQjfekEkZ0y/?igsh=N3JicWFjbzRqcTJ2	Instagram	1973	\N	approved	0	\N	2025-11-02 14:37:44.345423	2025-11-03 22:32:22.512353	\N	\N
231	12	1367050267639676939	https://www.instagram.com/reel/DQjfdgKAo-1/?igsh=a24zODh2aHBnMmg=	Instagram	1923	\N	approved	0	\N	2025-11-02 14:37:53.325211	2025-11-03 22:32:49.955777	\N	\N
232	12	1367050267639676939	https://www.instagram.com/reel/DQjffwNj2fh/?igsh=MTU5anVjeGgzbGV0Zw==	Instagram	1162	\N	approved	0	\N	2025-11-02 14:38:08.838591	2025-11-03 22:33:04.381385	\N	\N
233	12	1367050267639676939	https://www.instagram.com/reel/DQjfgG2DCY5/?igsh=bmE4MTh2aTNmd3Bm	Instagram	2196	\N	approved	0	\N	2025-11-02 14:38:18.513229	2025-11-03 22:33:17.962681	\N	\N
234	12	1367050267639676939	https://www.instagram.com/reel/DQjffgRiPMj/?igsh=MW5hZ3hleXY1cnVvZQ==	Instagram	2843	\N	approved	0	\N	2025-11-02 14:38:28.076397	2025-11-03 22:33:23.834482	\N	\N
235	12	1367050267639676939	https://www.instagram.com/reel/DQjfgnVAJJ3/?igsh=MWdyZmJvYzI4Z3Ztdw==	Instagram	2221	\N	approved	0	\N	2025-11-02 14:38:37.606433	2025-11-03 22:33:37.098193	\N	\N
236	12	1367050267639676939	https://www.instagram.com/reel/DQjfhDMjwSp/?igsh=MW1vbW9obXp5cW10Zw==	Instagram	2456	\N	approved	0	\N	2025-11-02 14:38:46.680134	2025-11-03 22:33:42.458039	\N	\N
237	12	1367050267639676939	https://www.instagram.com/reel/DQjfhuciu77/?igsh=ZzNxYjRla3dzMngw	Instagram	790	\N	approved	0	\N	2025-11-02 14:38:55.860033	2025-11-03 22:33:49.276881	\N	\N
238	12	694069484431999066	https://www.instagram.com/reel/DQjnc8ykv3-/?igsh=MXhoN3h2aWFsbzR4MA==	Instagram	352	\N	approved	0	\N	2025-11-02 15:34:15.75805	2025-11-03 22:37:13.356722	\N	\N
240	12	694069484431999066	https://www.instagram.com/reel/DQj1tp4D3xl/?igsh=eXRuZGowNHB6MWRw	Instagram	294	\N	approved	0	\N	2025-11-02 16:45:11.873243	2025-11-03 22:37:55.222124	2025-11-02 21:26:08.961617	\N
208	12	1367050267639676939	https://www.instagram.com/reel/DQjeZBkDWTt/?igsh=MWQ0dXF5ZzlubjA3aA==	Instagram	3946	\N	approved	0	\N	2025-11-02 14:33:24.873124	2025-11-03 22:25:23.432042	\N	\N
220	12	1367050267639676939	https://www.instagram.com/reel/DQjfa-fiS0X/?igsh=MW9iY2dpejhmdmc0Mw==	Instagram	3501	\N	approved	0	\N	2025-11-02 14:35:35.373663	2025-11-03 22:29:42.53116	\N	\N
221	12	1367050267639676939	https://www.instagram.com/reel/DQjfatKkpmW/?igsh=MXVmM2Q2MmtqeXV6MA==	Instagram	2402	\N	approved	0	\N	2025-11-02 14:35:47.400082	2025-11-03 22:30:15.277009	\N	\N
222	12	1367050267639676939	https://www.instagram.com/reel/DQjfbbsjf3z/?igsh=MWFwNmFhcTl4Nm5pZA==	Instagram	1405	\N	approved	0	\N	2025-11-02 14:35:56.51218	2025-11-03 22:30:25.196799	\N	\N
225	12	1367050267639676939	https://www.instagram.com/reel/DQjfcUDEXor/?igsh=ZDA5YWxwaDNnaDAy	Instagram	5201	\N	approved	0	\N	2025-11-02 14:36:43.725922	2025-11-03 22:31:08.619259	\N	\N
226	12	1367050267639676939	https://www.instagram.com/reel/DQjfdoqFC1_/?igsh=MTIzMnpjbWlqbW5qcg==	Instagram	2394	\N	approved	0	\N	2025-11-02 14:36:54.361649	2025-11-03 22:31:16.778249	\N	\N
227	12	1367050267639676939	https://www.instagram.com/reel/DQjfeZ6iiRI/?igsh=YjBoMDhyYXNlbDJo	Instagram	3104	\N	approved	0	\N	2025-11-02 14:37:04.705896	2025-11-03 22:31:39.528804	\N	\N
228	12	1367050267639676939	https://www.instagram.com/reel/DQjfdHhCGYG/?igsh=MW1vYWo2YTIyaXE5dA==	Instagram	1757	\N	approved	0	\N	2025-11-02 14:37:20.098852	2025-11-03 22:31:59.975565	\N	\N
229	12	1367050267639676939	https://www.instagram.com/reel/DQjfe3GjMn2/?igsh=dG95NDRpaDkzenQ0	Instagram	2679	\N	approved	0	\N	2025-11-02 14:37:30.913505	2025-11-03 22:32:12.860454	\N	\N
241	12	694069484431999066	https://www.instagram.com/reel/DQj153fjV6S/?igsh=MXdzem9ja2l1ZTdkdg==	Instagram	936	\N	approved	0	\N	2025-11-02 16:45:35.812516	2025-11-03 22:38:47.856527	2025-11-02 21:26:46.068717	\N
239	12	694069484431999066	https://www.instagram.com/reel/DQj1ktqgTMs/?igsh=NTdrNDcxZHprZnBm	Instagram	16	\N	approved	0	\N	2025-11-02 16:44:49.567782	2025-11-03 22:37:32.575425	2025-11-02 21:25:14.656948	\N
242	12	694069484431999066	https://www.instagram.com/reel/DQj30VsERkB/?igsh=MTBqNmg1dTc4aTNseA==	Instagram	383	\N	approved	0	\N	2025-11-02 16:45:57.973242	2025-11-03 22:39:16.945518	2025-11-02 21:27:06.483152	\N
243	12	694069484431999066	https://www.instagram.com/reel/DQj7BR9gZys/?igsh=cDAzYjRxb3hhdHJw	Instagram	352	\N	approved	0	\N	2025-11-02 18:43:07.984804	2025-11-03 22:39:41.1844	2025-11-02 21:30:44.812075	\N
244	12	694069484431999066	https://www.instagram.com/reel/DQj8ubFgf2V/?igsh=eGM3c2l0NjB2aXVu	Instagram	292	\N	approved	0	\N	2025-11-02 18:43:31.355171	2025-11-03 22:40:26.689817	2025-11-02 21:30:53.439638	\N
245	12	694069484431999066	https://www.instagram.com/reel/DQj-Y_NEdD-/?igsh=MW4xeXduY2hrN25kaA==	Instagram	449	\N	approved	0	\N	2025-11-02 18:43:56.400445	2025-11-03 22:40:40.809168	2025-11-02 21:31:08.333664	\N
246	12	694069484431999066	https://www.instagram.com/reel/DQkAJYCj16M/?igsh=MWo5ZGtncndpaTVqeg==	Instagram	44	\N	approved	0	\N	2025-11-02 18:44:59.699239	2025-11-03 22:42:24.44455	2025-11-02 21:31:20.851894	\N
247	12	694069484431999066	https://www.instagram.com/reel/DQkB2TtDA1-/?igsh=MXQ2bWtkc2R1Y2syaQ==	Instagram	463	\N	approved	0	\N	2025-11-02 18:45:19.857401	2025-11-03 22:43:14.572451	2025-11-02 21:31:30.426931	\N
248	12	694069484431999066	https://www.instagram.com/reel/DQkDiz0iEwn/?igsh=MTloY293YzJmcG50bA==	Instagram	448	\N	approved	0	\N	2025-11-02 18:45:44.746023	2025-11-03 22:43:42.043039	2025-11-02 21:32:05.778053	\N
249	12	694069484431999066	https://www.instagram.com/reel/DQkFT0ZDwLz/?igsh=MW5lbHdsaXo0MjdtNw==	Instagram	215	\N	approved	0	\N	2025-11-02 18:46:05.146616	2025-11-03 22:44:00.052998	2025-11-02 21:32:15.271668	\N
250	12	694069484431999066	https://www.instagram.com/reel/DQkG9lYjhV4/?igsh=eDNkYzRhdXAwZGJw	Instagram	333	\N	approved	0	\N	2025-11-02 18:46:26.462813	2025-11-03 22:44:17.469096	2025-11-02 21:32:23.323133	\N
251	12	583205299494584321	https://www.instagram.com/reel/DQkJLFrEsgt/?igsh=MXhsM21icHgyZGM5	Instagram	911	\N	approved	0	\N	2025-11-02 18:52:39.579904	2025-11-03 22:44:37.20872	2025-11-02 21:37:23.805495	\N
252	12	583205299494584321	https://www.instagram.com/reel/DQjzfbkDzOF/?igsh=MXQ2MmlnazA5Nzc4ag==	Instagram	788	\N	approved	0	\N	2025-11-02 18:52:53.69841	2025-11-03 22:46:19.340096	2025-11-02 21:37:40.399811	\N
253	12	583205299494584321	https://www.instagram.com/reel/DQje6Irj2wi/?igsh=MWRtOG0wOWZhdHV1bg==	Instagram	2516	\N	approved	0	\N	2025-11-02 18:53:07.516129	2025-11-03 22:46:35.883845	2025-11-02 21:37:52.23731	\N
254	12	583205299494584321	https://www.instagram.com/reel/DQjKA-qj_c6/?igsh=MWU3eTZiaTM3bDcwYg==	Instagram	1739	\N	approved	0	\N	2025-11-02 18:53:21.510538	2025-11-03 22:46:59.944956	2025-11-02 21:38:01.440409	\N
256	12	1367050267639676939	https://www.instagram.com/reel/DQkKM0VAuPG/?igsh=MWRjaHc5MGtiZDI3aw==	Instagram	1487	\N	approved	0	\N	2025-11-03 02:17:19.505418	2025-11-03 22:48:33.3809	2025-11-03 09:55:29.032806	\N
257	12	1367050267639676939	https://www.instagram.com/reel/DQkKeyLCXZ8/?igsh=c2UwNng1bG9pcXo3	Instagram	1652	\N	approved	0	\N	2025-11-03 02:18:01.500613	2025-11-03 22:48:49.645686	2025-11-03 09:57:24.250316	\N
258	12	694069484431999066	https://www.instagram.com/reel/DQlITzsEow4/?igsh=dXR6aTBtNGV2MWlj	Instagram	368	\N	approved	0	\N	2025-11-03 04:30:26.305554	2025-11-03 22:49:03.844568	2025-11-03 09:57:28.215945	\N
259	12	694069484431999066	https://www.instagram.com/reel/DQlV9vGEiC9/?igsh=MXg3aXlrMnpoeXN1ZA==	Instagram	368	\N	approved	0	\N	2025-11-03 06:37:21.197383	2025-11-03 22:49:24.755534	2025-11-03 09:57:48.122276	\N
187	12	1392007105049006243	https://www.instagram.com/reel/DQgKY2-EuFj/?igsh=cW80cmZqYWU3czNk	Instagram	129	\N	approved	0	\N	2025-11-02 12:28:15.630812	2025-11-03 22:13:39.845947	\N	\N
278	12	1367050267639676939	https://www.instagram.com/reel/DQkKxf6FAp4/?igsh=and5cjVxbzZqZXFi	Instagram	2701	\N	approved	0	\N	2025-11-03 08:48:03.635696	2025-11-03 22:56:21.975991	2025-11-03 10:04:34.995449	\N
261	12	694069484431999066	https://www.instagram.com/reel/DQlYRYyCva7/?igsh=ZGg2N2Z5aXExaWdp	Instagram	254	\N	approved	0	\N	2025-11-03 06:38:14.193236	2025-11-03 22:50:04.341579	2025-11-03 09:58:38.48085	\N
262	12	694069484431999066	https://www.instagram.com/reel/DQlZZOjERN6/?igsh=MXdrYm01YmlyZ3p1dg==	Instagram	155	\N	approved	0	\N	2025-11-03 06:38:40.034924	2025-11-03 22:50:40.248182	2025-11-03 09:58:53.928142	\N
263	12	1367050267639676939	https://www.instagram.com/reel/DQkKhoTDNy4/?igsh=OHFucTFnbXoyZHVn	Instagram	1802	\N	approved	0	\N	2025-11-03 08:34:43.350954	2025-11-03 22:51:27.750996	2025-11-03 10:01:02.316571	\N
264	12	1367050267639676939	https://www.instagram.com/reel/DQkKjwujCLx/?igsh=aTdwMTJ6N3VvNDF1	Instagram	1322	\N	approved	0	\N	2025-11-03 08:34:52.788662	2025-11-03 22:51:36.387776	2025-11-03 10:01:09.735636	\N
265	12	1367050267639676939	https://www.instagram.com/reel/DQkKl51Dbm2/?igsh=aTExMG0ybWluNzg1	Instagram	1576	\N	approved	0	\N	2025-11-03 08:35:46.440916	2025-11-03 22:51:43.882348	2025-11-03 10:01:23.669829	\N
266	12	1367050267639676939	https://www.instagram.com/reel/DQkKoI-iFmG/?igsh=YWNrZzZrN2pnd21o	Instagram	1657	\N	approved	0	\N	2025-11-03 08:35:56.817843	2025-11-03 22:51:54.378523	2025-11-03 10:01:53.796736	\N
267	12	1367050267639676939	https://www.instagram.com/reel/DQkKp9tAm0Y/?igsh=MWlranN2YmswNHVybg==	Instagram	130	\N	approved	0	\N	2025-11-03 08:44:54.417585	2025-11-03 22:52:03.731499	2025-11-03 10:02:03.901328	\N
268	12	1367050267639676939	https://www.instagram.com/reel/DQkKq1ciHeN/?igsh=MWVyczl5bTA5MDczMw==	Instagram	5919	\N	approved	0	\N	2025-11-03 08:45:04.599602	2025-11-03 22:52:12.096984	2025-11-03 10:02:15.864971	\N
270	12	1367050267639676939	https://www.instagram.com/reel/DQkKtqBgT7_/?igsh=cWRzdmxvOGp2bjEy	Instagram	2052	\N	approved	0	\N	2025-11-03 08:45:25.735213	2025-11-03 22:53:16.224216	2025-11-03 10:02:46.126465	\N
269	12	1367050267639676939	https://www.instagram.com/reel/DQkKsL3j9qT/?igsh=Y3ludnB3b2xqNjc5	Instagram	1676	\N	approved	0	\N	2025-11-03 08:45:15.758457	2025-11-03 22:53:00.467009	2025-11-03 10:02:31.473765	\N
273	12	1367050267639676939	https://www.instagram.com/reel/DQkKvJUiEnf/?igsh=cnkxN3MzdGhpdzhu	Instagram	2205	\N	approved	0	\N	2025-11-03 08:47:15.817957	2025-11-03 22:55:26.673485	2025-11-03 10:03:25.094521	\N
271	12	1367050267639676939	https://www.instagram.com/reel/DQkKumKlSXt/?igsh=Njd2OXNnM2pmbWEw	Instagram	3018	\N	approved	0	\N	2025-11-03 08:46:58.01044	2025-11-03 22:55:00.611678	2025-11-03 10:03:02.820987	\N
272	12	1367050267639676939	https://www.instagram.com/reel/DQkKvdMkmsL/?igsh=cmdpb3UyOWl2cmNj	Instagram	1838	\N	approved	0	\N	2025-11-03 08:47:07.029508	2025-11-03 22:54:35.182447	2025-11-03 10:03:16.037574	\N
274	12	1367050267639676939	https://www.instagram.com/reel/DQkKv6MlPIR/?igsh=N3EyZXM0ZWg5ZHEw	Instagram	1701	\N	approved	0	\N	2025-11-03 08:47:28.12379	2025-11-03 22:55:35.025641	2025-11-03 10:03:34.938416	\N
275	12	1367050267639676939	https://www.instagram.com/reel/DQkKwTJDatj/?igsh=bWxkdHhsOTY3Zjk=	Instagram	1134	\N	approved	0	\N	2025-11-03 08:47:36.695719	2025-11-03 22:55:44.543423	2025-11-03 10:03:49.18097	\N
276	12	1367050267639676939	https://www.instagram.com/reel/DQkKwxZjuLT/?igsh=MTFoN3ZpOTg4aGFzNA==	Instagram	3225	\N	approved	0	\N	2025-11-03 08:47:46.08311	2025-11-03 22:55:58.184841	2025-11-03 10:04:13.132791	\N
277	12	1367050267639676939	https://www.instagram.com/reel/DQkKw-rDgZJ/?igsh=MTZ4eXdrZXg2bjhnaw==	Instagram	207	\N	approved	0	\N	2025-11-03 08:47:54.300559	2025-11-03 22:56:06.881566	2025-11-03 10:04:25.256786	\N
255	12	1383213989345103893	https://youtube.com/shorts/1VxPdbq8pv0?si=uSx4vEvwMxn0WnGj	YouTube	1017	\N	approved	0	\N	2025-11-02 19:04:06.370212	2025-11-12 09:31:44.881823	\N	\N
279	12	1367050267639676939	https://www.instagram.com/reel/DQkKx3uAGIj/?igsh=eHlrNWoxanBuZXJn	Instagram	2214	\N	approved	0	\N	2025-11-03 08:48:12.608022	2025-11-03 22:56:38.003581	2025-11-03 10:04:48.129861	\N
280	12	1367050267639676939	https://www.instagram.com/reel/DQkKybqjwih/?igsh=dDVqYTVqaHA1OW42	Instagram	2049	\N	approved	0	\N	2025-11-03 08:48:20.953944	2025-11-03 22:56:44.896915	2025-11-03 10:05:03.011997	\N
281	12	1367050267639676939	https://www.instagram.com/reel/DQkKy4aCYev/?igsh=MXdpM3lncjlyYzU1Zw==	Instagram	2770	\N	approved	0	\N	2025-11-03 08:48:29.506937	2025-11-03 22:57:30.295093	2025-11-03 10:05:15.879939	\N
282	12	1367050267639676939	https://www.instagram.com/reel/DQkK0vwkx7s/?igsh=MWkzcm44bHY0Nngwaw==	Instagram	4236	\N	approved	0	\N	2025-11-03 08:48:41.934838	2025-11-03 22:57:46.018143	2025-11-03 10:05:26.177509	\N
283	12	1367050267639676939	https://www.instagram.com/reel/DQkK1KnCT4k/?igsh=MXFvdGkyczY2bHQ1aQ==	Instagram	2074	\N	approved	0	\N	2025-11-03 08:48:49.907112	2025-11-03 22:57:54.493929	2025-11-03 10:05:53.858312	\N
284	12	1367050267639676939	https://www.instagram.com/reel/DQkK1tTD45x/?igsh=emdlam11aHZqbmY5	Instagram	1087	\N	approved	0	\N	2025-11-03 08:48:58.29754	2025-11-03 22:58:06.048974	2025-11-03 10:06:01.588086	\N
285	12	1367050267639676939	https://www.instagram.com/reel/DQkK2DSkz57/?igsh=aDA1cDgzZDZtbzh3	Instagram	1876	\N	approved	0	\N	2025-11-03 08:49:07.828595	2025-11-03 22:58:21.37766	2025-11-03 10:06:35.489206	\N
286	12	1367050267639676939	https://www.instagram.com/reel/DQkK2qlgMJc/?igsh=Y2ZiM2l3OHZkcjNr	Instagram	2107	\N	approved	0	\N	2025-11-03 08:49:19.828659	2025-11-03 22:58:52.23724	2025-11-03 10:06:44.166021	\N
288	12	1367050267639676939	https://www.instagram.com/reel/DQkK3XPkVfC/?igsh=dnZ4OGwycDVkd3Ex	Instagram	3119	\N	approved	0	\N	2025-11-03 08:49:38.815363	2025-11-03 22:59:14.954166	2025-11-03 10:07:07.804923	\N
289	12	1367050267639676939	https://www.instagram.com/reel/DQkK34DkRCj/?igsh=MXVuNDVkanNqNHB6Yg==	Instagram	1981	\N	approved	0	\N	2025-11-03 08:49:48.161115	2025-11-03 22:59:26.854563	2025-11-03 10:07:22.682729	\N
290	12	1367050267639676939	https://www.instagram.com/reel/DQkK4Z8D9ZZ/?igsh=MWEzZDVlbnZqbDFhMQ==	Instagram	1704	\N	approved	0	\N	2025-11-03 08:49:57.311216	2025-11-03 22:59:49.04838	2025-11-03 10:08:33.797223	\N
291	12	1367050267639676939	https://www.instagram.com/reel/DQkK5OkCL3k/?igsh=aGM1YzR3eWhxamk4	Instagram	4770	\N	approved	0	\N	2025-11-03 08:50:07.044206	2025-11-03 23:00:08.065902	2025-11-03 10:08:46.372013	\N
292	12	1367050267639676939	https://www.instagram.com/reel/DQkK9U_k_lE/?igsh=MWg5eXVmc2R3aXpieg==	Instagram	1773	\N	approved	0	\N	2025-11-03 08:50:20.0733	2025-11-03 23:00:14.963785	2025-11-03 10:08:53.693348	\N
293	12	1367050267639676939	https://www.instagram.com/reel/DQkK-JnFeZ-/?igsh=emZvbjk2b3YzdXU1	Instagram	1720	\N	approved	0	\N	2025-11-03 08:50:30.220931	2025-11-03 23:00:27.673318	2025-11-03 10:09:04.9125	\N
294	12	1367050267639676939	https://www.instagram.com/reel/DQkK9vFj-za/?igsh=MTV4ajZqbHV3dHIzNg==	Instagram	1994	\N	approved	0	\N	2025-11-03 08:50:39.68032	2025-11-03 23:00:36.624236	2025-11-03 10:09:19.338629	\N
295	12	1367050267639676939	https://www.instagram.com/reel/DQkK-lbFB4l/?igsh=dzk2anoxcmo5czc5	Instagram	1403	\N	approved	0	\N	2025-11-03 08:50:50.643017	2025-11-03 23:00:50.49465	2025-11-03 10:09:28.407561	\N
296	12	1367050267639676939	https://www.instagram.com/reel/DQkK_Epj_Au/?igsh=YmRiOXF5M2E4aDhh	Instagram	1694	\N	approved	0	\N	2025-11-03 08:51:00.453294	2025-11-03 23:01:01.668011	2025-11-03 10:09:39.381512	\N
297	12	1367050267639676939	https://www.instagram.com/reel/DQkK_dACZ37/?igsh=aXVwM3AzeWVnczFo	Instagram	363	\N	approved	0	\N	2025-11-03 08:51:09.484081	2025-11-03 23:01:09.917956	2025-11-03 10:09:51.371185	\N
299	12	1367050267639676939	https://www.instagram.com/reel/DQkLAQTFJbA/?igsh=aGkxZmZ5ZHN4ajJs	Instagram	1329	\N	approved	0	\N	2025-11-03 08:51:27.308861	2025-11-03 23:01:29.388653	2025-11-03 10:10:17.638018	\N
300	12	1367050267639676939	https://www.instagram.com/reel/DQkLBJjjY-q/?igsh=ZzN4aWNmN3A5c3Ax	Instagram	3073	\N	approved	0	\N	2025-11-03 08:51:36.067364	2025-11-03 23:01:51.483373	2025-11-03 10:10:33.561787	\N
301	12	1367050267639676939	https://www.instagram.com/reel/DQkLAraDmLX/?igsh=MXAxY2c2a2k2bDZpcw==	Instagram	1805	\N	approved	0	\N	2025-11-03 08:51:47.402985	2025-11-03 23:01:59.598981	2025-11-03 10:10:48.011494	\N
260	12	694069484431999066	https://www.instagram.com/reel/DQlXoKOjFrP/?igsh=MWJtOTJsYml0M2Zjcg==	Instagram	497	\N	approved	0	\N	2025-11-03 06:37:44.051847	2025-11-03 22:49:48.651538	2025-11-03 09:58:04.176392	\N
287	12	1367050267639676939	https://www.instagram.com/reel/DQkK3A4DNKh/?igsh=Nm44eG5iNHVmb2hu	Instagram	352	\N	approved	0	\N	2025-11-03 08:49:29.953148	2025-11-03 22:59:07.495048	2025-11-03 10:06:58.69738	\N
298	12	1367050267639676939	https://www.instagram.com/reel/DQkK_6Kj2Hi/?igsh=MXdoNmVhbDk0YXh6Ng==	Instagram	4261	\N	approved	0	\N	2025-11-03 08:51:18.234573	2025-11-03 23:01:17.776762	2025-11-03 10:10:03.080536	\N
\.


--
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tickets (id, user_id, channel_id, type, related_id, status, created_at, closed_at, transcript) FROM stdin;
11	1009486876329123880	\N	verification	5	open	2025-10-19 12:01:00	\N	\N
12	435804326271647755	\N	business	\N	open	2025-10-20 19:46:42	\N	\N
15	1394816705284538518	1430199808622198784	business	\N	closed	2025-10-21 14:23:25	2025-10-21 14:23:44	[10/21/2025, 2:23:26 PM] ClipHub Bot#6259: <@1394816705284538518>
18	1392007105049006243	1430233983760732233	campaign	\N	closed	2025-10-21 16:39:13	2025-10-29 13:26:13	[10/21/2025, 4:39:14 PM] ClipHub Bot#6259: <@1392007105049006243>\n[10/21/2025, 4:42:11 PM] vitaro474: https://drive.google.com/file/d/1QJJtgRWlbhtom23sigKhELP4LChvGkE_/view?usp=sharing\n[10/21/2025, 4:43:04 PM] vitaro474: https://drive.google.com/file/d/1ph7l6kn8MdF2OmCNcrWyefLGueTwb6fH/view?usp=sharing\n[10/21/2025, 4:43:50 PM] vitaro474: tell me if these clips are ok\n[10/21/2025, 4:44:51 PM] vitaro474: can i add hooks type videos in the starting or split screen (subway surfer) type edits\n[10/21/2025, 5:00:20 PM] szalpha: Imma check in few mins\n[10/21/2025, 5:27:28 PM] szalpha: Bro add sm sort of caption onto the video and add subtitles\n[10/21/2025, 5:27:37 PM] szalpha: If you dk how to add subtitles automatically for free\n[10/21/2025, 5:27:44 PM] szalpha: Lmk I'll guide you through it\n[10/21/2025, 5:36:14 PM] vitaro474: I can add subtitles with capcut\n[10/21/2025, 5:36:26 PM] vitaro474: What caption do you want me add\n[10/21/2025, 5:36:55 PM] vitaro474: I thought of editing more later…like for reposts\n[10/21/2025, 5:37:43 PM] vitaro474: Will add subtitles to this and post tomorrow morning is that ok ?\n[10/21/2025, 5:45:20 PM] szalpha: Smth like examples given\n[10/21/2025, 5:45:34 PM] szalpha: What i mean by caption is the title in video\n[10/21/2025, 5:49:59 PM] vitaro474: I got it but cant figure out what caption to put\n[10/21/2025, 5:50:22 PM] vitaro474: I will do tomorrow everything else is fine right?\n[10/21/2025, 5:51:01 PM] vitaro474: If you get any ideas abt captions then tell me ill add and post in the morning\n[10/21/2025, 5:59:51 PM] szalpha: Ye sure \nBut don't post without caption and subtitles\n[10/21/2025, 5:59:57 PM] szalpha: Cuz they wont get approve\n[10/24/2025, 9:29:33 PM] szalpha: <@1392007105049006243>\n[10/24/2025, 9:29:39 PM] szalpha: Are you clipping for this campaign?\n[10/25/2025, 2:10:49 AM] vitaro474: Nah bro sumthing came up im out
19	1383680639739498640	\N	verification	6	open	2025-10-21 17:07:56	\N	\N
20	1383213989345103893	1430508644268642377	campaign	\N	open	2025-10-22 10:50:38	\N	\N
21	1383213989345103893	1430510238879973386	verification	7	closed	2025-10-22 10:56:58	2025-10-22 11:06:58	[10/22/2025, 10:56:59 AM] ClipHub Bot#6259: <@1383213989345103893>\n[10/22/2025, 10:58:25 AM] finnrock_: <@1009486876329123880>
22	1383213989345103893	1430511410764316744	verification	7	closed	2025-10-22 11:01:37	2025-10-22 11:07:07	[10/22/2025, 11:01:38 AM] ClipHub Bot#6259: <@1383213989345103893>
23	583205299494584321	1430521362451140799	verification	9	closed	2025-10-22 11:41:10	2025-10-22 11:45:18	[10/22/2025, 11:41:11 AM] ClipHub Bot#6259: <@583205299494584321>\n[10/22/2025, 11:44:49 AM] redsuperflash: Your account has been verified
24	583205299494584321	1430556041011269692	verification	10	closed	2025-10-22 13:58:58	2025-10-22 13:59:38	[10/22/2025, 1:58:59 PM] ClipHub Bot#6259: <@583205299494584321>
25	583205299494584321	1430558227342430290	verification	9	closed	2025-10-22 14:07:39	2025-10-22 14:09:10	[10/22/2025, 2:07:40 PM] ClipHub Bot#6259: <@583205299494584321>
26	583205299494584321	1430582117779378238	campaign	\N	open	2025-10-22 15:42:35	\N	\N
27	1414654113425129723	1430586603436245082	business	\N	closed	2025-10-22 16:00:24	2025-10-24 03:50:26	[10/22/2025, 4:00:26 PM] ClipHub Bot#6259: <@1414654113425129723>\n[10/22/2025, 4:00:34 PM] callmegriffithh: Hey\n[10/22/2025, 4:02:52 PM] callmegriffithh: <@1009486876329123880>\n[10/22/2025, 4:11:56 PM] szalpha: Hey\n[10/22/2025, 4:30:20 PM] callmegriffithh: I hope you’re doing well! I wanted to reach out with an idea for a collaboration between our servers. I’ve noticed the campaign is currently running on your server, and it’s doing really well. I thought it could be mutually beneficial if we join forces and share it across both our communities.\n\nBy collaborating, we can make sure more people get a chance to participate and engage with the campaign. Your server can continue running it as usual, and we can also feature it in our server to increase visibility. This way, the campaign reaches a wider audience, and everyone involved gets more opportunities to contribute and enjoy the content.\n\nI truly believe this could be a great way to strengthen both communities and maximize engagement without any extra effort on either side. I’d love to hear your thoughts and see if you’d be open to giving this collaboration a try.\n\nLooking forward to your response!\n[10/22/2025, 4:30:26 PM] callmegriffithh: <@1009486876329123880>\n[10/22/2025, 4:37:12 PM] szalpha: <@1141981886529405060>\n[10/22/2025, 4:37:25 PM] szalpha: I'll have to discuss with <@1141981886529405060>\n[10/22/2025, 4:37:28 PM] szalpha: And I'll lyk\n[10/22/2025, 4:37:39 PM] szalpha: Which of your clipping server do you wanna collaborate with?\n[10/22/2025, 4:47:07 PM] szalpha: <@1414654113425129723>\n[10/22/2025, 5:04:35 PM] callmegriffithh: Great to know that you are looking forward to this we'd like to collaborate with both Apex and Zx Clipping\n[10/22/2025, 5:05:00 PM] callmegriffithh: <@1009486876329123880>\n[10/22/2025, 5:05:58 PM] callmegriffithh: Alright let me know when you are ready\n[10/22/2025, 5:53:04 PM] callmegriffithh: Can you accept my friend request,So I can add you in a group chat with my partner\n[10/22/2025, 5:53:10 PM] callmegriffithh: <@1009486876329123880>\n[10/22/2025, 6:10:10 PM] szalpha: Accepted\n[10/22/2025, 6:18:57 PM] callmegriffithh: Alright\n[10/22/2025, 6:19:21 PM] callmegriffithh: And are you done discussing about my proposal\n[10/22/2025, 6:19:34 PM] callmegriffithh: With <@1141981886529405060>\n[10/22/2025, 9:31:03 PM] szalpha: Will confirm tomorrow\n[10/22/2025, 9:31:08 PM] szalpha: About the collaboration\n[10/23/2025, 8:18:09 AM] callmegriffithh: Alright\n[10/23/2025, 8:18:11 AM] callmegriffithh: <@1009486876329123880>\n[10/23/2025, 12:47:13 PM] callmegriffithh: Should I drop this?\n[10/23/2025, 12:47:16 PM] callmegriffithh: <@1009486876329123880>\n[10/23/2025, 4:10:05 PM] redsuperflash: Sorry brother\nBut we aren't looking for collabs rn\n[10/23/2025, 4:48:39 PM] callmegriffithh: No worries
28	1419228478422782026	1430790249638002825	business	\N	closed	2025-10-23 05:29:38	2025-10-29 13:26:24	[10/23/2025, 5:29:39 AM] ClipHub Bot#6259: <@1419228478422782026>\n[10/23/2025, 5:29:44 AM] peacefullboy.: Hey iam interested in doing outreach for your server to get you campaign but i want to know some Method you use and how you get campaign for your server so I can learn do it for other servers if you tell it will help me lot thanks !\n[10/23/2025, 5:29:48 AM] peacefullboy.: <@1009486876329123880>\n[10/23/2025, 8:31:33 AM] szalpha: Not looking for people rn\nWill @ you when we are hiring outreachers
29	1051597179615187044	1431024361942552686	verification	13	closed	2025-10-23 20:59:54	2025-10-23 21:27:25	[10/23/2025, 8:59:55 PM] ClipHub Bot#6259: <@1051597179615187044>
30	1218976423386026054	1431027463768641717	verification	14	closed	2025-10-23 21:12:14	2025-10-23 21:26:51	[10/23/2025, 9:12:15 PM] ClipHub Bot#6259: <@1218976423386026054>
31	1383213989345103893	1431029287347032156	verification	7	closed	2025-10-23 21:19:29	2025-10-23 21:26:26	[10/23/2025, 9:19:29 PM] ClipHub Bot#6259: <@1383213989345103893>
32	1383213989345103893	1431030140737032264	verification	7	closed	2025-10-23 21:22:52	2025-10-23 21:26:21	[10/23/2025, 9:22:53 PM] ClipHub Bot#6259: <@1383213989345103893>
33	1199707729653145765	1431283747231371339	business	\N	closed	2025-10-24 14:10:36	2025-10-27 09:39:45	[10/24/2025, 2:10:38 PM] ClipHub Bot#6259: <@1199707729653145765>\n[10/24/2025, 2:10:43 PM] hellcatop.: <@1009486876329123880>\n[10/24/2025, 2:10:49 PM] szalpha: Yes\n[10/24/2025, 2:49:47 PM] szalpha: <@1199707729653145765>
34	1348188392634191874	1431585398488043530	verification	17	closed	2025-10-25 10:09:16	2025-10-25 10:34:44	[10/25/2025, 10:09:17 AM] ClipHub Bot#6259: <@1348188392634191874>\n[10/25/2025, 10:12:01 AM] shadowclippers: hello\\\n[10/25/2025, 10:12:27 AM] shadowclippers: <@1009486876329123880>\n[10/25/2025, 10:14:44 AM] szalpha: <@1348188392634191874> \nAccount has been verified\n[10/25/2025, 10:14:57 AM] shadowclippers: thanks
16	1394816705284538518	1430199947952787496	tech	\N	closed	2025-10-21 14:23:59	2025-11-01 09:57:29.442164	[10/21/2025, 2:23:59 PM] ClipHub Bot#6259: <@1394816705284538518>\n[10/21/2025, 2:24:10 PM] raf4hmed: Affiliate\n[10/21/2025, 2:24:12 PM] raf4hmed: 🙏🏽\n[10/21/2025, 2:43:04 PM] szalpha: We have paused inviters until next campaign
35	1367050267639676939	1431633564369420522	verification	18	closed	2025-10-25 13:20:39	2025-10-25 13:21:24	[10/25/2025, 1:20:40 PM] ClipHub Bot#6259: <@1367050267639676939>\n[10/25/2025, 1:20:55 PM] speedobruh: <@1009486876329123880> bro\n[10/25/2025, 1:21:11 PM] szalpha: Verified\n[10/25/2025, 1:21:22 PM] speedobruh: Okh
36	338316557199343616	1431688021962653858	verification	19	closed	2025-10-25 16:57:03	2025-10-25 16:57:22	[10/25/2025, 4:57:04 PM] ClipHub Bot#6259: <@338316557199343616>
37	1423227754710827039	1431768245475610746	business	\N	closed	2025-10-25 22:15:50	2025-10-27 09:39:54	[10/25/2025, 10:15:51 PM] ClipHub Bot#6259: <@1423227754710827039>\n[10/25/2025, 10:15:56 PM] karamob0312: Hi\n[10/25/2025, 10:16:19 PM] karamob0312: Please I want to know if we can post on Youtube in this campaign\n[10/26/2025, 5:06:28 AM] redsuperflash: Yes u can\n[10/26/2025, 5:06:32 AM] redsuperflash: <@1423227754710827039>\n[10/26/2025, 5:56:00 AM] karamob0312: Minimum payout 500 views?\n[10/26/2025, 8:50:14 AM] szalpha: Minimum payout 10k views\n[10/26/2025, 8:50:30 AM] szalpha: Each video should get 500 views to get counted towards the 10k views
38	1383213989345103893	1431969935583608842	verification	20	closed	2025-10-26 11:37:17	2025-10-26 11:50:27	[10/26/2025, 11:37:17 AM] ClipHub Bot#6259: <@1383213989345103893>\n[10/26/2025, 11:44:38 AM] szalpha: Verified
39	1383213989345103893	1431970845940781117	verification	20	closed	2025-10-26 11:40:54	2025-10-26 11:50:31	[10/26/2025, 11:40:54 AM] ClipHub Bot#6259: <@1383213989345103893>\n[10/26/2025, 11:45:55 AM] szalpha: Verified
40	1367050267639676939	1431975283707088937	verification	18	closed	2025-10-26 11:58:32	2025-10-26 13:46:20	[10/26/2025, 11:58:33 AM] ClipHub Bot#6259: <@1367050267639676939>\n[10/26/2025, 11:58:53 AM] speedobruh: Hey <@1009486876329123880> verifyy\n[10/26/2025, 12:05:25 PM] szalpha: Done\n[10/26/2025, 12:07:15 PM] speedobruh: Ok
42	1394624031344296026	1432063610305249467	verification	23	closed	2025-10-26 17:49:30	2025-10-26 17:51:56	[10/26/2025, 5:49:31 PM] ClipHub Bot#6259: <@1394624031344296026>\n[10/26/2025, 5:50:06 PM] alcaraz_45: <@1009486876329123880> Bro I added this code but still\n[10/26/2025, 5:50:11 PM] szalpha: Yes\n[10/26/2025, 5:50:18 PM] szalpha: Insta api has been removed\n[10/26/2025, 5:50:30 PM] szalpha: It had been rate limited\n[10/26/2025, 5:50:41 PM] szalpha: So trying to find sm other way to automatic verification\n[10/26/2025, 5:50:57 PM] alcaraz_45: Alr\n[10/26/2025, 5:51:03 PM] szalpha: Verified
43	1394624031344296026	1432064783846347007	verification	23	closed	2025-10-26 17:54:09	2025-10-26 21:59:16	[10/26/2025, 5:54:12 PM] ClipHub Bot#6259: <@1394624031344296026>\n[10/26/2025, 5:54:26 PM] alcaraz_45: 😭\n[10/26/2025, 5:54:34 PM] szalpha: Verified
46	1367050267639676939	1433063246407139349	campaign	\N	open	2025-10-29 12:01:42	\N	\N
47	1383213989345103893	1433063887582003230	payout_verification	4	closed	2025-10-29 12:04:15	2025-10-30 12:07:31	[10/29/2025, 12:04:17 PM] ClipHub Bot#6259: <@1383213989345103893> <@&1427341799604617340>\n[10/29/2025, 12:04:53 PM] szalpha: 👍\n[10/29/2025, 12:04:58 PM] szalpha: Will pay by tomorrow\n[10/29/2025, 12:05:09 PM] finnrock_: Ok\n[10/29/2025, 2:47:43 PM] szalpha: $13.38 to be paid\n[10/30/2025, 10:05:15 AM] finnrock_: Any updates <@1009486876329123880>\n[10/30/2025, 10:06:46 AM] szalpha: Exchanging money rn\n[10/30/2025, 10:06:54 AM] szalpha: Paid speedo few minutes ago\n[10/30/2025, 10:07:01 AM] szalpha: Cuz he requested sol\n[10/30/2025, 10:15:26 AM] finnrock_: Plz inform me before making payout\n[10/30/2025, 10:15:33 AM] szalpha: Okay\n[10/30/2025, 11:28:49 AM] szalpha: <@1383213989345103893>\n[10/30/2025, 11:28:58 AM] finnrock_: Yes\n[10/30/2025, 11:29:02 AM] szalpha: I will send in about 20 mins\n[10/30/2025, 11:29:11 AM] finnrock_: Name will be chinthala latha\n[10/30/2025, 11:29:16 AM] szalpha: Ok\n[10/30/2025, 11:53:14 AM] szalpha: Paid\n[10/30/2025, 11:55:35 AM] szalpha: <@1383213989345103893>\n[10/30/2025, 11:56:06 AM] finnrock_: Ok thanks\n[10/30/2025, 11:56:18 AM] finnrock_: Btw how much budget remained\n[10/30/2025, 11:57:24 AM] szalpha: \n[10/30/2025, 11:57:33 AM] szalpha: <#1427291881607266344> \nThank you
48	1406236154529058958	1433083241329459231	campaign	\N	open	2025-10-29 13:21:09	\N	\N
49	583205299494584321	1433097530203443371	verification	9	closed	2025-10-29 14:17:56	2025-10-29 14:19:19	[10/29/2025, 2:17:57 PM] ClipHub Bot#6259: <@583205299494584321> <@&1427341799604617340>\n[10/29/2025, 2:19:17 PM] szalpha: Verified
50	1367050267639676939	1433145143250124913	payout_verification	5	closed	2025-10-29 17:27:08	2025-10-30 12:07:18	[10/29/2025, 5:27:09 PM] ClipHub Bot#6259: <@1367050267639676939> <@&1427341799604617340>\n[10/29/2025, 5:27:27 PM] speedobruh: <@1009486876329123880>\n[10/29/2025, 5:33:08 PM] szalpha: Okay\n[10/29/2025, 5:33:13 PM] szalpha: Will pay tomorrow\n[10/30/2025, 4:11:53 AM] speedobruh: Ok\n[10/30/2025, 9:00:15 AM] speedobruh: <@1009486876329123880> pay?\n[10/30/2025, 9:00:36 AM] szalpha: Not yet \nWill @ you once done\n[10/30/2025, 9:42:39 AM] szalpha: <@1367050267639676939>\n[10/30/2025, 9:42:42 AM] szalpha: Paying now\n[10/30/2025, 9:43:10 AM] szalpha: **Address:** GoZL9WixSbKW3nhECuHCDphCC3KwVovS2W9YTA92qZWc\n[10/30/2025, 9:43:20 AM] szalpha: This is your address right?\n[10/30/2025, 9:44:14 AM] speedobruh: Yes sure\n[10/30/2025, 9:44:18 AM] szalpha: Ok\n[10/30/2025, 9:44:24 AM] speedobruh: Yes\n[10/30/2025, 9:45:35 AM] szalpha: https://solscan.io/tx/2yj4Lj1664ino1emUH6m8dabFEPUpZuHeb6XvYzq7q8UQnRS8Tx9egp3dgQ5eavqGKZLXvdiTKgpYK5GeZXnBgXY\n[10/30/2025, 9:45:43 AM] szalpha: <#1427291881607266344> \nThank you\n[10/30/2025, 9:47:56 AM] speedobruh: Come in ticket\n[10/30/2025, 9:49:26 AM] szalpha: <@1367050267639676939> \nCan you check you balance once\n[10/30/2025, 9:50:04 AM] ClipHub Bot#6259: \n[10/30/2025, 9:51:27 AM] speedobruh: 0 i think
51	583205299494584321	1433152128972492841	flagged_submission	74	closed	2025-10-29 17:54:53	2025-10-29 18:02:26	[10/29/2025, 5:54:55 PM] ClipHub Bot#6259: <@583205299494584321> <@&1427341799604617340>\n[10/29/2025, 5:55:06 PM] szalpha: Ughh\n[10/29/2025, 5:55:30 PM] awich96: Bruh 💀\n[10/29/2025, 5:56:08 PM] szalpha: Your video 9 minutes ago jumped from 1746 to 2356\nIn 90 seconds\n[10/29/2025, 5:56:32 PM] awich96: Can provide you all the details bro\n[10/29/2025, 5:56:37 PM] szalpha: Ye nw\n[10/29/2025, 5:56:46 PM] szalpha: Just send me full analytics\n[10/29/2025, 5:56:47 PM] szalpha: Video\n[10/29/2025, 5:56:55 PM] awich96: Okay\n[10/29/2025, 5:57:15 PM] szalpha: If full analytics still not available\n[10/29/2025, 5:57:18 PM] awich96: And its not a big deal for a big accounts, as you know the first hour is pushing the reel and then it stops\n[10/29/2025, 5:58:25 PM] szalpha: You can send after its available\n[10/29/2025, 5:58:45 PM] awich96: \n[10/29/2025, 6:00:19 PM] szalpha: Approved\n[10/29/2025, 6:00:51 PM] awich96: 🙌
52	1363137952263307324	1433432482237386753	verification	26	closed	2025-10-30 12:28:55	2025-10-30 23:03:11	[10/30/2025, 12:28:56 PM] ClipHub Bot#6259: <@1363137952263307324> <@&1427341799604617340>\n[10/30/2025, 12:30:04 PM] szalpha: Verified
53	1279315634429362272	1433494375375179826	verification	27	closed	2025-10-30 16:34:51	2025-10-30 23:07:47	[10/30/2025, 4:34:53 PM] ClipHub Bot#6259: <@1279315634429362272> <@&1427341799604617340>
54	1392007105049006243	1434055268542578758	verification	29	closed	2025-11-01 05:43:39.289422	2025-11-01 09:27:58.897501	[11/1/2025, 5:43:39 AM] ClipHub Bot#6259: <@1392007105049006243> <@&1427341799604617340>
55	1392007105049006243	1434068024989712537	verification	29	closed	2025-11-01 06:34:20.637212	2025-11-01 09:30:07.485441	[11/1/2025, 6:34:21 AM] ClipHub Bot#6259: <@1392007105049006243> <@&1427341799604617340>\n[11/1/2025, 9:30:06 AM] szalpha: Verified
56	1367050267639676939	1434095810475462750	verification	18	closed	2025-11-01 08:24:45.171266	2025-11-01 09:30:23.345628	[11/1/2025, 8:24:46 AM] ClipHub Bot#6259: <@1367050267639676939> <@&1427341799604617340>\n[11/1/2025, 8:24:58 AM] speedobruh: <@1009486876329123880> accept sir\n[11/1/2025, 9:30:21 AM] szalpha: Verified
41	1394624031344296026	1432060601915539596	tech	\N	closed	2025-10-26 17:37:33	2025-11-01 09:50:01.164172	[10/26/2025, 5:37:34 PM] ClipHub Bot#6259: <@1394624031344296026>\n[10/26/2025, 5:37:45 PM] alcaraz_45: <@1009486876329123880> Hey\n[10/26/2025, 5:37:48 PM] szalpha: Yo\n[10/26/2025, 5:37:55 PM] alcaraz_45: Is the campaign still active?\n[10/26/2025, 5:37:59 PM] szalpha: Yessir\n[10/26/2025, 5:38:03 PM] alcaraz_45: Like how much budget left\n[10/26/2025, 5:38:04 PM] alcaraz_45: Rn\n[10/26/2025, 5:38:08 PM] szalpha: Last budget update we had 470$ left\n[10/26/2025, 5:38:19 PM] szalpha: If speedo got 30k views after that\n[10/26/2025, 5:38:27 PM] szalpha: Then about 440$ left\n[10/26/2025, 5:38:39 PM] alcaraz_45: And what's the min. views needed for payout?\n[10/26/2025, 5:38:43 PM] szalpha: 10k\n[10/26/2025, 5:39:01 PM] alcaraz_45: Alr\n[10/26/2025, 5:39:41 PM] alcaraz_45: Btw why only 193 members in this sv\n[10/26/2025, 5:40:25 PM] szalpha: Don't have money to pay for inviters\nMembers increase after thus campaign\n[10/26/2025, 5:40:31 PM] szalpha: I paid 12$ yday\n[10/26/2025, 5:40:33 PM] szalpha: To a inviter\n[10/26/2025, 5:40:35 PM] alcaraz_45: And can I repost too ?\n[10/26/2025, 5:40:41 PM] szalpha: Don't bave funds for inviters\n[10/26/2025, 5:40:49 PM] szalpha: 1 clip \n3 reposts\n[10/26/2025, 5:40:57 PM] alcaraz_45: Alr\n[10/26/2025, 5:41:10 PM] alcaraz_45: And last question what's the payment duration\n[10/26/2025, 5:41:32 PM] alcaraz_45: <@1009486876329123880>\n[10/26/2025, 5:42:04 PM] szalpha: Within 2 days from campaign end\n[10/26/2025, 5:42:13 PM] alcaraz_45: Alr\n[10/26/2025, 5:42:19 PM] alcaraz_45: Imma cook now\n[10/26/2025, 5:42:26 PM] alcaraz_45: 🫡\n[10/26/2025, 5:44:48 PM] alcaraz_45: <@1009486876329123880>\n[10/26/2025, 5:44:50 PM] szalpha: W\n[10/26/2025, 5:44:50 PM] alcaraz_45: \n[10/26/2025, 5:45:06 PM] szalpha: Do /linkaccount\n[10/26/2025, 5:45:06 PM] alcaraz_45: /addaccount not working\n[10/26/2025, 5:45:10 PM] alcaraz_45: Kk\n[10/26/2025, 5:45:12 PM] szalpha: Changed name\n[10/26/2025, 6:29:38 PM] alcaraz_45: <@1009486876329123880> Bro\n[10/26/2025, 6:29:39 PM] alcaraz_45: https://www.instagram.com/reel/DQSEdmhjLoW/?igsh=MWEyY2cwaWJ1Y3JnNg==\n[10/26/2025, 6:29:45 PM] alcaraz_45: Check is this good?\n[10/26/2025, 7:53:24 PM] szalpha: <@1394624031344296026>\n[10/26/2025, 7:53:28 PM] szalpha: You need to clip noah\n[10/26/2025, 7:53:37 PM] szalpha: Where did you get that clip from?\n[10/26/2025, 7:54:29 PM] szalpha: Ughh\n[10/26/2025, 7:54:37 PM] szalpha: Wait did you think this was a logo campaign?\n[10/26/2025, 7:55:29 PM] alcaraz_45: From example 1,2,3\n[10/26/2025, 7:55:30 PM] alcaraz_45: <@1009486876329123880>\n[10/26/2025, 7:55:44 PM] szalpha: Those are just examples 😭\n[10/26/2025, 7:55:50 PM] szalpha: The actual videos are in the Google drive\n[10/26/2025, 7:55:56 PM] alcaraz_45: 😭😭\n[10/26/2025, 7:56:01 PM] alcaraz_45: Alr\n[10/26/2025, 7:56:02 PM] szalpha: Ye 😭
44	1110027969273024622	1433046367718215792	campaign	\N	closed	2025-10-29 10:54:38	2025-11-01 09:50:06.98298	[10/29/2025, 10:54:39 AM] ClipHub Bot#6259: <@1110027969273024622> <@&1427341799604617340>\n[10/29/2025, 10:55:13 AM] futurist6143: Yo <@&1427341798594056232> the reposting campaign\n[10/29/2025, 10:55:23 AM] futurist6143: How much budget left\n[10/29/2025, 10:55:46 AM] szalpha: 
45	1379423385645355099	1433050581953675327	campaign	\N	closed	2025-10-29 11:11:21	2025-11-01 09:50:52.261916	[10/29/2025, 11:11:24 AM] ClipHub Bot#6259: <@1379423385645355099> <@&1427341799604617340>\n[10/29/2025, 11:11:31 AM] thespy012: hi\n[10/29/2025, 11:11:37 AM] thespy012: <@&1427341791652483223>\n[10/29/2025, 11:11:49 AM] szalpha: Yes\n[10/29/2025, 11:12:24 AM] thespy012: what is the minimum payout\n[10/29/2025, 11:12:52 AM] thespy012: <@1009486876329123880>\n[10/29/2025, 11:14:00 AM] szalpha: 10$\n[10/29/2025, 11:14:39 AM] szalpha: 12.5k views\n[10/29/2025, 11:15:47 AM] thespy012: if i complete the 10$ then I will get instant payout?\n[10/29/2025, 11:16:07 AM] szalpha: Within 24 hours\n[10/29/2025, 11:24:27 AM] thespy012: all reels combined views. right?\n[10/29/2025, 11:28:07 AM] szalpha: Yes\n[10/29/2025, 11:33:55 AM] thespy012: no minimum per post right?\n[10/29/2025, 11:37:19 AM] thespy012: <@1009486876329123880>\n[10/29/2025, 11:37:47 AM] szalpha: 300 views\n[10/29/2025, 11:39:15 AM] thespy012: so each reels to get 300+ views\notherwise it is will not count\n[10/29/2025, 11:39:20 AM] thespy012: <@1009486876329123880>\n[10/29/2025, 11:40:08 AM] szalpha: Yes
13	1413453963008675911	1430175490982940704	business	\N	closed	2025-10-21 12:46:48	2025-11-01 09:56:14.591902	[10/21/2025, 12:46:49 PM] ClipHub Bot#6259: <@1413453963008675911>\n[10/21/2025, 12:47:33 PM] sanito0045: Hi\nDo you need organic members for your server?\nAll are real members and no bots are allowed.\nWe use a scrapping method to extract members from other servers or whop groups.\nWe cost 0.1$ per member for normal members or 100$ per 1k\n0.15$ per members or 150$ per 1k for members on a specific niche(eg.crypto,making money etc..)\n\nThey are extracted from other servers of tht niche\n\nwe can also extract members from servers that you want which costs 0.2$ per member or 200$ per 1k.\n\nLET US KNOW IF YOU ARE INTERESTED😊\n[10/21/2025, 12:49:12 PM] sanito0045: <@1009486876329123880>\n[10/21/2025, 12:49:26 PM] szalpha: Don't have enough budget as of now\n[10/21/2025, 12:49:31 PM] szalpha: After this campaign ends\n[10/21/2025, 12:49:34 PM] szalpha: Sure we can do it\n[10/21/2025, 12:49:42 PM] sanito0045: Alr\n[10/21/2025, 12:50:00 PM] sanito0045: You can ping me when you are ready\n[10/21/2025, 12:50:06 PM] sanito0045: <@1009486876329123880>\n[10/21/2025, 12:50:56 PM] szalpha: Aight
14	1360251029370966159	1430181747219239022	business	\N	closed	2025-10-21 13:11:39	2025-11-01 09:56:53.669659	[10/21/2025, 1:11:40 PM] ClipHub Bot#6259: <@1360251029370966159>\n[10/21/2025, 1:19:30 PM] szalpha: Hey\n[10/21/2025, 1:22:15 PM] knight_xd01._66972: Hey\n[10/21/2025, 1:22:45 PM] knight_xd01._66972: Is Noah mareno is reposting campaign?\n[10/21/2025, 1:22:54 PM] knight_xd01._66972: Can we repost video ?\n[10/21/2025, 1:26:32 PM] szalpha: You can repost one video 2 to 3 times\n[10/21/2025, 1:26:39 PM] szalpha: Not more than that\n[10/21/2025, 1:26:46 PM] szalpha: Not allowed to spam\n[10/21/2025, 1:40:05 PM] knight_xd01._66972: <@1009486876329123880>\n[10/21/2025, 1:40:25 PM] szalpha: Wsp\n[10/21/2025, 1:41:00 PM] knight_xd01._66972: Not like means I made 20 video and I will repost it in batches on all my ig account\n[10/21/2025, 1:41:06 PM] knight_xd01._66972: Am good\n[10/21/2025, 1:41:15 PM] knight_xd01._66972: Can I do it ?\n[10/21/2025, 1:52:51 PM] szalpha: Its 20 different videos or same?\n[10/21/2025, 1:53:01 PM] knight_xd01._66972: Different\n[10/21/2025, 1:53:10 PM] szalpha: Ye you can post then\n[10/21/2025, 1:53:14 PM] szalpha: Not an issue\n[10/21/2025, 1:53:28 PM] knight_xd01._66972: Multiple times?\n[10/21/2025, 1:54:02 PM] szalpha: One same video can be reposted 3 times\n[10/21/2025, 1:54:04 PM] knight_xd01._66972: Can u do minimum views per video is 200\n[10/21/2025, 1:54:11 PM] knight_xd01._66972: Hm\n[10/21/2025, 1:54:44 PM] szalpha: Not possible bro\nNot set by me\n[10/21/2025, 1:54:44 PM] knight_xd01._66972: I can generate good views\n[10/21/2025, 1:54:48 PM] szalpha: Set by the clients\n[10/21/2025, 1:54:59 PM] knight_xd01._66972: Ohk\n[10/21/2025, 1:55:34 PM] knight_xd01._66972: <@1009486876329123880>  campaign is for yt and tt only\n[10/21/2025, 1:56:59 PM] szalpha: Post insta aswell\n[10/21/2025, 1:57:11 PM] szalpha: Submit insta through tickets\n[10/21/2025, 1:57:16 PM] szalpha: Bot will be fixed by tomorrow\n[10/21/2025, 2:00:51 PM] knight_xd01._66972: Link of every video?\n[10/21/2025, 2:01:01 PM] knight_xd01._66972: Or just account link\n[10/21/2025, 2:01:38 PM] szalpha: Every video\nWhenever you post \nJust send the link in this ticket\n[10/21/2025, 3:14:37 PM] knight_xd01._66972: Ok
57	1385336189896360008	1434125648783478874	campaign	\N	open	2025-11-01 10:23:19.268276	\N	\N
59	1051597179615187044	1434190835158745309	verification	13	closed	2025-11-01 14:42:20.870134	2025-11-01 14:46:16.631285	[11/1/2025, 2:42:21 PM] ClipHub Bot#6259: <@1051597179615187044> <@&1427341799604617340>
58	1392007105049006243	1434145818885226516	verification	30	closed	2025-11-01 11:43:28.144486	2025-11-01 12:41:37.76805	[11/1/2025, 11:43:28 AM] ClipHub Bot#6259: <@1392007105049006243> <@&1427341799604617340>\n[11/1/2025, 12:40:31 PM] szalpha: <@1392007105049006243>\n[11/1/2025, 12:40:38 PM] szalpha: Ive verified now\n[11/1/2025, 12:40:40 PM] szalpha: Check once\n[11/1/2025, 12:40:43 PM] vitaro474: Ty
61	1051597179615187044	1434195893296304229	verification	32	closed	2025-11-01 15:02:26.797987	2025-11-01 16:31:26.050666	[11/1/2025, 3:02:27 PM] ClipHub Bot#6259: <@1051597179615187044> <@&1427341799604617340>
60	1051597179615187044	1434191201833189510	verification	13	closed	2025-11-01 14:43:48.33656	2025-11-01 14:47:37.942902	[11/1/2025, 2:43:49 PM] ClipHub Bot#6259: <@1051597179615187044> <@&1427341799604617340>\n[11/1/2025, 2:47:34 PM] szalpha: Verified
62	1290908221468577863	1434270841889226965	verification	35	closed	2025-11-01 20:00:15.963926	2025-11-01 20:04:19.975897	[11/1/2025, 8:00:16 PM] ClipHub Bot#6259: <@1290908221468577863> <@&1427341799604617340>
64	694069484431999066	1434397638891143249	verification	37	closed	2025-11-02 04:24:06.669121	2025-11-02 09:21:13.2044	[11/2/2025, 4:24:07 AM] ClipHub Bot#6259: <@694069484431999066> <@&1427341799604617340>\n[11/2/2025, 9:21:11 AM] szalpha: Verified
65	1385837458771415071	1434409632079679612	verification	38	closed	2025-11-02 05:11:46.157292	2025-11-02 05:13:05.399871	[11/2/2025, 5:11:46 AM] ClipHub Bot#6259: <@1385837458771415071> <@&1427341799604617340>
67	1383213989345103893	1434458519440064637	verification	7	closed	2025-11-02 08:26:01.753635	2025-11-02 09:18:27.213616	[11/2/2025, 8:26:02 AM] ClipHub Bot#6259: <@1383213989345103893> <@&1427341799604617340>\n[11/2/2025, 9:16:01 AM] finnrock_: <@1009486876329123880>\n[11/2/2025, 9:16:35 AM] szalpha: Done
66	1367050267639676939	1434415902878859414	verification	39	closed	2025-11-02 05:36:41.248453	2025-11-02 09:18:55.107945	[11/2/2025, 5:36:41 AM] ClipHub Bot#6259: <@1367050267639676939> <@&1427341799604617340>\n[11/2/2025, 5:36:49 AM] speedobruh: Accept this one too\n[11/2/2025, 9:18:52 AM] szalpha: Done
63	1392007105049006243	1434376598060273736	verification	29	closed	2025-11-02 03:00:30.263626	2025-11-02 10:29:42.683284	[11/2/2025, 3:00:31 AM] ClipHub Bot#6259: <@1392007105049006243> <@&1427341799604617340>\n[11/2/2025, 9:20:19 AM] szalpha: Its already verified <@1392007105049006243>\n[11/2/2025, 9:20:34 AM] szalpha: 
17	1287489659521466429	1430204814972813525	campaign	\N	closed	2025-10-21 14:43:19	2025-11-02 11:38:03.3861	[10/21/2025, 2:43:20 PM] ClipHub Bot#6259: <@1287489659521466429>\n[10/21/2025, 2:43:32 PM] yusu_h: Opened for when I submit posts\n[10/21/2025, 3:07:42 PM] yusu_h: <@1009486876329123880>\n[10/21/2025, 3:07:44 PM] yusu_h: https://www.instagram.com/grow_with_yusu?igsh=NGF5aXpoMWRiaDln&utm_source=qr\n[10/21/2025, 3:07:46 PM] yusu_h: My account\n[10/21/2025, 3:07:54 PM] szalpha: Aight\n[10/21/2025, 3:13:33 PM] yusu_h: Can I start reposting now?\n[10/21/2025, 3:13:57 PM] szalpha: Yes\nBut make sure the clips you post are smth like the examples\n[10/21/2025, 3:14:25 PM] szalpha: Can you send one you've made\n[10/21/2025, 3:14:37 PM] szalpha: So i can confirm those types are good enough\n[10/21/2025, 3:14:40 PM] yusu_h: Wait im\nConfused thought it was straight up reposting,\nLike we gotta make changes to the vids un the file to be like in the examples?\n[10/21/2025, 3:14:52 PM] szalpha: Yes\n[10/21/2025, 3:15:02 PM] yusu_h: Alr Alr gotcha\n[10/21/2025, 3:15:12 PM] szalpha: You can use capcut to automatically add captions\n[10/21/2025, 3:15:23 PM] szalpha: If you want i can send you capcut cracked for android\n[10/21/2025, 3:15:39 PM] szalpha: Which i use for auto generating subtitles\n[10/21/2025, 3:15:42 PM] yusu_h: Nah it’s alright I got CapCut pro for like cheaper\n[10/21/2025, 3:15:46 PM] szalpha: Ohk
68	1379423385645355099	1434580705416974336	campaign	\N	open	2025-11-02 16:31:33.119995	\N	\N
69	1383213989345103893	1434619011035041883	verification	7	closed	2025-11-02 19:03:45.970985	2025-11-02 20:02:29.346934	[11/2/2025, 7:03:46 PM] ClipHub Bot#6259: <@1383213989345103893> <@&1427341799604617340>\n[11/2/2025, 7:06:39 PM] szalpha: <@1383213989345103893> \nthe visual bug is fixed and all your accounts are verified
70	1244662099385385113	1434853914049642526	business	\N	open	2025-11-03 10:37:11.265788	\N	\N
81	1428003196365963460	1438201779744538766	verification	44	open	2025-11-12 16:20:24.622812	\N	\N
71	859329996673384489	1435004463663288432	verification	43	closed	2025-11-03 20:35:25.030512	2025-11-04 02:39:48.406192	[11/3/2025, 8:35:26 PM] ClipHub Bot#6259: <@859329996673384489> <@&1427341799604617340>\n[11/4/2025, 2:39:30 AM] redsuperflash: Your account is verified <@859329996673384489>
72	694069484431999066	1438102015547936768	payout_verification	6	open	2025-11-12 09:43:58.981265	\N	\N
79	1428003196365963460	1438188510288019578	verification	44	closed	2025-11-12 15:27:40.93197	2025-11-12 16:22:28.567956	[11/12/2025, 3:27:41 PM] ClipHub Bot#6259: <@1428003196365963460> <@&1427341799604617340>\n[11/12/2025, 3:28:06 PM] pxrnnni: Hello\n[11/12/2025, 3:28:13 PM] pxrnnni: Please check it
73	583205299494584321	1438106480233549826	payout_verification	7	closed	2025-11-12 10:01:43.524632	2025-11-12 10:14:35.516425	[11/12/2025, 10:01:44 AM] ClipHub Bot#6259: <@583205299494584321> <@&1427341799604617340>\n[11/12/2025, 10:01:56 AM] szalpha: 👍\n[11/12/2025, 10:03:12 AM] ClipHub Bot#6259: \n[11/12/2025, 10:04:18 AM] awich96: \n[11/12/2025, 10:06:17 AM] szalpha: https://solscan.io/tx/2iErwQFpnQsU8FJrj3q57hecQNcR9dLRyA8bryyUwMLdgRRCf7MzWZEPy8PtRsjioiTawiD7VtyS1YcLTNQ5eDjs\n[11/12/2025, 10:06:18 AM] szalpha: Paid\n[11/12/2025, 10:06:29 AM] szalpha: \n[11/12/2025, 10:06:48 AM] szalpha: <@583205299494584321>\n[11/12/2025, 10:07:03 AM] szalpha: <#1427291881607266344> \nThank you\nAnd sorry for the delay\n[11/12/2025, 10:07:17 AM] awich96: No worries\n[11/12/2025, 10:07:23 AM] awich96: Will do waiting for it
74	1367050267639676939	1438107806384390225	payout_verification	8	closed	2025-11-12 10:06:59.595563	2025-11-12 10:34:01.803169	[11/12/2025, 10:07:00 AM] ClipHub Bot#6259: <@1367050267639676939> <@&1427341799604617340>\n[11/12/2025, 10:07:27 AM] szalpha: Will send in few mins\n[11/12/2025, 10:07:54 AM] speedobruh: Hey\n[11/12/2025, 10:07:57 AM] speedobruh: Ok\n[11/12/2025, 10:13:40 AM] szalpha: https://solscan.io/tx/4m9gPp9NuRKtXnzvuFo88jCu8g2Q3dUNjC1riCsve4JmZuwuVPVTa2kH9JRK3wLyekr9DNfrH48GMHaWroJ7wFRi\n[11/12/2025, 10:13:43 AM] szalpha: Paid <@1367050267639676939>\n[11/12/2025, 10:15:39 AM] szalpha: <#1427291881607266344> \nThank you and sorry for the delay
76	1392007105049006243	1438145414502285385	payout_verification	10	open	2025-11-12 12:36:26.156494	\N	\N
77	1428003196365963460	1438187178453893160	verification	44	open	2025-11-12 15:22:23.408587	\N	\N
78	1428003196365963460	1438187824284434434	verification	44	open	2025-11-12 15:24:57.378493	\N	\N
84	1429166661457547329	1438851631956623400	verification	46	open	2025-11-14 11:22:41.43826	\N	\N
80	1428003196365963460	1438201650555654255	verification	44	open	2025-11-12 16:19:53.818747	\N	\N
82	1428003196365963460	1438363638267117609	verification	44	open	2025-11-13 03:03:34.575394	\N	\N
75	1383213989345103893	1438119198231498752	payout_verification	9	closed	2025-11-12 10:52:15.644025	2025-11-13 08:05:04.704958	[11/12/2025, 10:52:16 AM] ClipHub Bot#6259: <@1383213989345103893> <@&1427341799604617340>\n[11/12/2025, 10:52:42 AM] finnrock_: <@1009486876329123880> which adddress?\n[11/12/2025, 10:53:54 AM] szalpha: Sol\n[11/12/2025, 10:54:27 AM] finnrock_: Network sol?\n[11/12/2025, 10:54:31 AM] szalpha: Ye\n[11/12/2025, 10:54:50 AM] finnrock_: 6FzMEwWBZU9og6t9RJEkLhUkLyLdmkZWEHNupUTGzeri\n[11/12/2025, 10:55:51 AM] szalpha: https://solscan.io/tx/3YTNXxPZeVVW7e8CZzX23o2UZnmaZwbbQviba79LzcXPCongn7oFJrk26wwWRWe8bXo1SHzQYU2AVUsWfyAiCnbV\n[11/12/2025, 10:55:52 AM] szalpha: Paid\n[11/12/2025, 10:56:02 AM] szalpha: <#1427291881607266344> \nThank you and sorry for the delay\n[11/12/2025, 10:56:21 AM] finnrock_: When will campaign resume?\n[11/12/2025, 1:36:33 PM] szalpha: Soon\n5 to 6 days at max
83	1377479995919699978	1438476896483409980	campaign	\N	open	2025-11-13 10:33:37.543778	\N	\N
85	1429166661457547329	1438852193481392309	verification	46	closed	2025-11-14 11:24:55.354584	2025-11-14 11:25:33.796957	[11/14/2025, 11:24:55 AM] ClipHub Bot#6259: <@1429166661457547329> <@&1427341799604617340>
86	1429166661457547329	1439105605007704188	verification	46	open	2025-11-15 04:11:53.307907	\N	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.users (user_id, username, avatar, verified, banned, balance, payout_method, payout_address, bonus_amount, created_at) FROM stdin;
1030877596784795700	sungjinwoo57	\N	0	0	0.00	\N	\N	0.00	2025-10-19 09:33:04
1141981886529405060	redsuperflash	ad44924323fd5c737f35f2cda3055a32	0	0	0.00	\N	\N	0.00	2025-10-19 09:35:29
1427232829774762004	clip.hub	\N	0	0	0.00	\N	\N	0.00	2025-10-19 11:16:57
1274436581704597586	mxrketing	\N	0	0	0.00	\N	\N	0.00	2025-10-19 13:28:10
1199707729653145765	hellcatop.	\N	0	0	0.00	\N	\N	0.00	2025-10-20 10:57:28
1218976423386026054	geralt0360	\N	0	0	0.00	6W9nvN5QX2Wuodwji7m1RNbVWeEbehqv55Q4YRfs5xxG	solana	0.00	2025-10-20 13:22:34
1269377297568370771	raxrme	\N	0	0	0.00	\N	\N	0.00	2025-10-20 13:24:28
1414654113425129723	callmegriffithh	\N	0	0	0.00	\N	\N	0.00	2025-10-20 13:25:17
1376174943074521128	im_fsnbg	\N	0	0	0.00	\N	\N	0.00	2025-10-20 13:26:12
839958098755059773	mugundhan.369	\N	0	0	0.00	\N	\N	0.00	2025-10-20 14:06:11
1093872254246457364	amer_ou	\N	0	0	0.00	\N	\N	0.00	2025-10-20 14:06:24
1317838003321700375	roman.maslov	\N	0	0	0.00	\N	\N	0.00	2025-10-20 14:07:33
1246793465011110011	wifitoolz	\N	0	0	0.00	\N	\N	0.00	2025-10-20 14:46:05
1287489659521466429	yusu_h	\N	0	0	0.00	\N	\N	0.00	2025-10-20 15:15:37
1193096520640254046	prashant96767	\N	0	0	0.00	\N	\N	0.00	2025-10-20 15:27:25
1373687280568504442	cyber_ig	\N	0	0	0.00	\N	\N	0.00	2025-10-20 15:43:34
595564099807608832	tuturu1336	\N	0	0	0.00	\N	\N	0.00	2025-10-20 15:51:10
1348188392634191874	shadowclippers	\N	0	0	0.00	\N	\N	0.00	2025-10-20 16:02:47
1179042160495054848	luckyisback.	\N	0	0	0.00	\N	\N	0.00	2025-10-20 17:23:36
1376580684654710886	kannord	\N	0	0	0.00	\N	\N	0.00	2025-10-20 17:52:32
435804326271647755	aridiovas	\N	0	0	0.00	\N	\N	0.00	2025-10-20 17:53:37
1326561844537589780	simon054919	\N	0	0	0.00	\N	\N	0.00	2025-10-20 21:43:59
1314168729214390292	angie038658	\N	0	0	0.00	\N	\N	0.00	2025-10-21 11:10:25
769440572175286273	legend5236	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:28
1409687980159012926	anujredoxx	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:39
1379423385645355099	thespy012	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:45
1399497283485306940	constantine_dc	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:50
582919930840743937	brzoxza	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:52
754311665159503887	xdr7vincenzo	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:52
1128307303343476766	mythr_0	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:53
1221500495902806132	abdullahzahid54_90314	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:54
396303879085752320	wanderlusta	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:55
1367313099081912390	certified.sfc	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:56
1409735366600163388	pagalworld0780	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:37:56
1348326569487237121	steve.xs.	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:06
1372233504674283562	igchuuya_	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:06
1006294006306705559	ga7eedx	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:06
1234099080846905385	fakhar_63674	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:07
1234063986249433108	senku.lyf	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:07
916807429969313882	captainrv8681	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:08
1311759160060281042	msa2910_14625	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:18
1394624031344296026	alcaraz_45	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:18
687969264677814287	2sveiv	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:19
1428494396697083994	saheed0373	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:21
1385336189896360008	heyystar22	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:27
688213214009360422	coolestbadboyyt8625	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:29
1251933256908017666	devvbariya	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:29
948803467298869289	zensfc_	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:36
1170674383677825096	dragom_age	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:38:52
1393486755650605097	adityapal0001	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:39:01
583671800580407297	rayception	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:39:18
1357713735954993262	pranjaldey14	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:39:27
1363137952263307324	srimanj	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:39:31
1294980620577017957	aetheryxx	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:40:03
979298878966857759	ashu5221	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:40:21
575128390223527957	caspiankeyes	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:40:36
1411390601202499790	bheel7	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:41:02
1415888591871021089	razeling69	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:41:31
1352576432156446731	tanjiro_kmdo	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:41:41
1342404368322003026	nomi988_33319	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:42:02
1376165234800332912	zoro.drop	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:42:54
1086595215189606490	p_tine	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:43:08
1382675855180042331	jaskaran061	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:43:35
1259551543800365127	popadicxmladen	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:44:24
1413453963008675911	sanito0045	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:44:59
1369673603838115924	alice_qt	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:45:51
1385147766371778634	syedquratulain	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:47:08
1406990140454469753	unknown82259	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:48:47
1369934133253636158	gaurav008482	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:49:24
1282688109716176958	christianoo_ronaldo	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:49:29
1342129129092419655	mahii__sonu	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:49:58
1022496889259692092	ironmanbeat	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:51:58
1390606515106222113	yusaffonly_65237	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:55:08
1375508116455690361	3am.browser	\N	0	0	0.00	\N	\N	0.00	2025-10-21 12:55:27
1403523242664132608	lirikblok	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:06:15
1166777440308318268	kingsarang1111_77500	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:06:30
1360251029370966159	knight_xd01._66972	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:07:26
1384720898350911509	krish060983	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:12:43
936704062873825300	kinggggg6237	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:22:20
1403666655598608446	ganesh00719	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:23:08
1051597179615187044	mrigank6396	f7f2e9361e8a54ce6e72580ac7b967af	0	0	1.82	\N	\N	0.00	2025-10-21 12:37:27
694069484431999066	senpaiiiog	\N	0	0	0.46	UPI	arun010krishna7070@okaxis	0.00	2025-10-21 12:41:36
1417629356691296336	ehan0756	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:26:51
1406359584246988840	ventry0	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:33:40
849403625700327444	ftalico.	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:38:00
1103261669716664332	alex_ais	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:47:21
1394816705284538518	raf4hmed	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:53:37
1423215355450622002	raymond984	\N	0	0	0.00	\N	\N	0.00	2025-10-21 13:54:11
906545798404247603	shkaeitoffbuba7450	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:04:24
985153373068197888	chowdhuryrazin54	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:07:42
1052553140509089792	henoxx.	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:12:59
513108606632198174	lindi2007	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:26:32
1206024968161468446	omega_0001.	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:34:40
1361111089231696045	thejoemorgan	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:38:41
1372389987072479333	qaisarkhan0267	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:49:18
1314111708385771550	abdulwahab0712	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:56:18
327818450552750080	_villager0	\N	0	0	0.00	\N	\N	0.00	2025-10-21 14:59:59
1372539926062825555	ankitg320	\N	0	0	0.00	\N	\N	0.00	2025-10-21 15:02:47
1379846583352426519	etherichhero	\N	0	0	0.00	\N	\N	0.00	2025-10-21 15:12:37
738293123687383090	ronin_cypher	\N	0	0	0.00	\N	\N	0.00	2025-10-21 15:55:08
953238917627379772	panda6.9.	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:05:12
1375067354672795741	pratik1b	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:06:04
904544136475078736	ik8686	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:12:17
1279315634429362272	abdullahkhan_01	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:29:04
1363402290127442051	clipps_0	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:32:48
1378285029666455564	_zestar_07	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:42:30
1281921520377266251	tanjiro0010771	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:43:14
1383680639739498640	gambleheads	\N	0	0	0.00	(paypal)	rathorgourav29@gmail.com	0.00	2025-10-21 16:57:04
215032734773411841	who00799	\N	0	0	0.00	\N	\N	0.00	2025-10-21 16:59:19
1237513169509945406	jarmannnnn	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:15:35
1377709994979360809	rosie0_0	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:19:12
928591687436095488	moeez_waqas	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:23:15
933655145303121930	gamersoul051903	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:30:15
1261009339305689111	prateek____03	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:32:26
916027572222034001	esoteric_xozo	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:34:04
1417507411941658728	jayyshankar	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:47:38
1413377457880301691	king_843240	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:48:54
1394406369943093428	gaganch007	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:54:15
903449340884971550	ashrafabdulsamad_69438	\N	0	0	0.00	\N	\N	0.00	2025-10-21 17:57:09
1423324352023367730	nayyerrk	\N	0	0	0.00	\N	\N	0.00	2025-10-21 18:02:49
1146815471933456464	lx_jamal_xl	\N	0	0	0.00	\N	\N	0.00	2025-10-21 18:05:00
1290908221468577863	korosensei2807	\N	0	0	0.00	\N	\N	0.00	2025-10-21 20:03:36
859329996673384489	sourabhprtp	\N	0	0	0.00	\N	\N	0.00	2025-10-21 20:13:03
1088571405710409838	nelsontobi	\N	0	0	0.00	\N	\N	0.00	2025-10-21 20:46:46
1110027969273024622	futurist6143	\N	0	0	0.00	\N	\N	0.00	2025-10-21 20:47:22
1423227754710827039	karamob0312	\N	0	0	0.00	\N	\N	0.00	2025-10-21 22:05:20
1319534548194951282	florence_scythe	\N	0	0	0.00	\N	\N	0.00	2025-10-22 10:28:11
954466877726400592	og.aizen	\N	0	0	0.00	\N	\N	0.00	2025-10-22 15:45:55
1129677729126682674	dark_.raven.	\N	0	0	0.00	\N	\N	0.00	2025-10-22 15:57:49
1419228478422782026	peacefullboy.	\N	0	0	0.00	\N	\N	0.00	2025-10-23 05:29:38
338316557199343616	deva89	\N	0	0	0.00	\N	\N	0.00	2025-10-23 07:36:52
693410623765348372	.riataro	\N	0	0	0.00	\N	\N	0.00	2025-10-23 10:24:39
402254570815750154	wacyyy27	\N	0	0	0.00	\N	\N	0.00	2025-10-23 12:01:46
1228461920852377705	pete380872	\N	0	0	0.00	\N	\N	0.00	2025-10-23 20:23:04
1417895334444793917	yash085898	\N	0	0	0.00	\N	\N	0.00	2025-10-23 20:32:37
1429166661457547329	kaish.ali.0001	\N	0	0	0.00	\N	\N	0.00	2025-10-24 06:21:10
1406567092299501658	jamiebond.007	\N	0	0	0.00	\N	\N	0.00	2025-10-24 11:25:10
329764856326651915	rayden247_	\N	0	0	0.00	\N	\N	0.00	2025-10-24 15:47:07
1406923809985925173	shxdow.v10	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:10:17
1418577200508174366	titanium_tempest_8808	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:11
1426974769315581962	hyper_destroyer_6199	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:12
1415374729384034477	titanium_blaze_6199	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:14
1415600716667420712	dark_tempest_8796	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:15
1420064440988078182	dark_mage_8324	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:15
1413881143920427048	silver_dominator_9114	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:17
1414985801074217092	titanium_ninja_8333	\N	0	0	0.00	\N	\N	0.00	2025-10-24 16:16:44
970052157451694161	dave57__	\N	0	0	0.00	\N	\N	0.00	2025-10-25 06:32:16
1411247782953488384	reddit1990	\N	0	0	0.00	\N	\N	0.00	2025-10-25 09:36:43
1404839733758263356	cfcprecious	\N	0	0	0.00	\N	\N	0.00	2025-10-25 10:03:30
1322314630684479549	whiteee7.exe	\N	0	0	0.00	\N	\N	0.00	2025-10-25 10:09:34
1221954178121859206	veronicaaaa11	\N	0	0	0.00	\N	\N	0.00	2025-10-25 14:51:12
1411657817575788635	mrlunious	\N	0	0	0.00	\N	\N	0.00	2025-10-25 17:44:36
740511423582437406	anshvashistha	\N	0	0	0.00	\N	\N	0.00	2025-10-25 22:04:35
1432359795062738974	zealous_cheetah_89134	\N	0	0	0.00	\N	\N	0.00	2025-10-27 13:32:48
1416780778699882606	fxgntrr5_14020	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:18
1416903753742946355	yij7ykieuyk_06747	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:18
1417040734904647680	sexdrcftvgbhuynjio_13046	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:19
1416759824485449820	ric_brya_66970	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:19
1414981437861662750	minic_phil_16737	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:20
1417287900889874604	asdfcvgjhgtfr_44804	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:20
1421740175645609984	virginia.palmer8953	\N	0	0	0.00	\N	\N	0.00	2025-10-27 15:09:21
1420857013318979654	adorable_4	\N	0	0	0.00	\N	\N	0.00	2025-10-29 11:57:01
1406236154529058958	vgaurav9310	\N	0	0	0.00	\N	\N	0.00	2025-10-29 13:21:09
1428003196365963460	pxrnnni	\N	0	0	0.00	UPI	9708929945-2@ybl	0.00	2025-10-25 10:19:48
1123476150350528544	mariakornauhova	\N	0	0	0.00	\N	\N	0.00	2025-10-30 08:54:43
1333646058642997248	aidi234	\N	0	0	0.00	\N	\N	0.00	2025-10-31 23:21:18.313631
1331562772923940956	persadone	\N	0	0	0.00	\N	\N	0.00	2025-11-04 13:51:37.397325
1388096662773174353	fluxm0de	18324ee90132a555e3778a85ffc3cb39	0	0	0.00	\N	\N	0.00	2025-11-01 04:22:57.136781
1276502245738807306	iaryanrawat	\N	0	0	0.00	\N	\N	0.00	2025-11-01 09:40:07.690925
1385837458771415071	astron0127	\N	0	0	0.00	\N	\N	0.00	2025-11-01 12:03:39.373165
583205299494584321	awich96	\N	0	0	-0.01	Solana	Doj7mhtcrRvQeUmioevUfmYy9pSzU7NgzVTXMyFQ2iEX	0.00	2025-10-22 11:32:25
1367050267639676939	speedobruh	\N	0	0	7.07	solana	GoZL9WixSbKW3nhECuHCDphCC3KwVovS2W9YTA92qZWc	0.00	2025-10-20 16:42:04
1383213989345103893	finnrock_	6616d45308712843f10b7564f9e50eb3	0	0	-22.88	UPI	9059275270-2@ibl	0.00	2025-10-20 15:13:51
1419563797903052914	ultimatebigchill5555	\N	0	0	0.00	\N	\N	0.00	2025-11-01 15:53:36.969362
527021901516636180	albed00000	\N	0	0	0.00	\N	\N	0.00	2025-11-01 16:11:14.566902
1370808711534088223	snv6_	\N	0	0	0.00	\N	\N	0.00	2025-11-12 14:33:35.639506
1352150559687311451	capitalcurse2809	\N	0	0	0.00	\N	\N	0.00	2025-11-12 16:07:53.415514
1377479995919699978	satyam64467	\N	0	0	0.00	\N	\N	0.00	2025-11-13 10:32:30.947814
1244662099385385113	devil.exe_	\N	0	0	0.00	\N	\N	0.00	2025-11-03 10:36:56.877321
1009486876329123880	szalpha	\N	0	0	0.00	\N	\N	0.00	2025-10-31 00:13:12
1392007105049006243	vitaro474	\N	0	0	1.89	UPI	akshatbajpai474@okaxis	0.00	2025-10-21 14:22:27
929187189093453854	buriano25185024	\N	0	0	0.00	\N	\N	0.00	2025-11-14 02:09:13.740784
1251330697952493654	vishugfx1	\N	0	0	0.00	\N	\N	0.00	2025-11-14 15:01:56.479442
1338713520409415814	alexenderonlyone	\N	0	0	0.00	\N	\N	0.00	2025-11-02 12:44:21.623717
1347466139843956757	kaze.47	\N	0	0	0.00	\N	\N	0.00	2025-11-02 14:55:00.873481
\.


--
-- Data for Name: view_logs; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.view_logs (id, submission_id, views, platform, checked_at) FROM stdin;
3	74	1619	YouTube	2025-11-01 01:01:12.284731
4	75	1103	YouTube	2025-11-01 01:01:13.417095
5	76	953	YouTube	2025-11-01 01:01:14.527456
6	79	1157	YouTube	2025-11-01 01:01:17.772832
7	81	1013	YouTube	2025-11-01 01:01:19.980116
8	75	1104	YouTube	2025-11-01 02:01:17.405971
9	81	1077	YouTube	2025-11-01 02:01:20.664241
10	16	925	YouTube	2025-11-01 03:01:07.011466
11	77	1196	YouTube	2025-11-01 03:01:12.199425
12	76	954	YouTube	2025-11-01 03:01:17.477984
13	81	1140	YouTube	2025-11-01 03:01:20.677682
14	16	924	YouTube	2025-11-01 04:01:00.311803
15	79	1155	YouTube	2025-11-01 04:01:16.222372
16	81	1209	YouTube	2025-11-01 04:01:20.492211
17	78	1218	YouTube	2025-11-01 05:01:11.600727
18	74	1621	YouTube	2025-11-01 05:01:14.772775
19	76	955	YouTube	2025-11-01 05:01:17.948204
20	79	1161	YouTube	2025-11-01 05:01:19.082744
21	81	1283	YouTube	2025-11-01 05:01:20.234199
22	16	925	YouTube	2025-11-01 06:01:00.536075
23	81	1362	YouTube	2025-11-01 06:01:16.499242
24	80	1160	YouTube	2025-11-01 06:01:17.59449
25	75	1106	YouTube	2025-11-01 06:01:19.68865
26	13	2729	YouTube	2025-11-01 07:01:10.999517
27	79	1163	YouTube	2025-11-01 07:01:15.346759
28	81	1443	YouTube	2025-11-01 07:01:16.483527
29	77	1197	YouTube	2025-11-01 07:01:20.636377
30	81	1561	YouTube	2025-11-01 08:01:18.650951
31	89	1132	YouTube	2025-11-01 12:42:50.745503
32	90	892	YouTube	2025-11-01 12:43:53.846865
33	13	2731	YouTube	2025-11-01 12:43:56.525041
34	78	1219	YouTube	2025-11-01 12:44:09.157023
35	81	1877	YouTube	2025-11-01 12:44:17.245691
36	83	1083	YouTube	2025-11-01 12:44:18.778301
37	84	1089	YouTube	2025-11-01 12:44:20.312038
38	85	1638	YouTube	2025-11-01 12:44:22.855533
39	87	1130	YouTube	2025-11-01 12:44:25.48704
40	88	1026	YouTube	2025-11-01 12:44:27.026169
41	85	1648	YouTube	2025-11-01 12:47:06.791059
42	89	1135	YouTube	2025-11-01 12:49:36.692807
43	90	722	YouTube	2025-11-01 12:50:34.209748
44	13	2729	YouTube	2025-11-01 12:50:36.407788
45	81	1874	YouTube	2025-11-01 12:50:56.566233
46	85	1649	YouTube	2025-11-01 12:51:01.842445
47	89	1132	YouTube	2025-11-01 12:51:25.841889
48	91	818	Instagram	2025-11-01 12:52:03.578667
49	90	892	YouTube	2025-11-01 12:52:24.921105
50	13	2731	YouTube	2025-11-01 12:52:27.542801
51	85	1661	YouTube	2025-11-01 12:52:39.925531
52	81	1877	YouTube	2025-11-01 12:52:56.788173
53	89	1135	YouTube	2025-11-01 12:53:27.229532
54	90	793	YouTube	2025-11-01 12:54:25.76586
55	85	1663	YouTube	2025-11-01 12:54:40.60166
56	81	1874	YouTube	2025-11-01 12:54:41.714233
57	92	584	Instagram	2025-11-01 12:56:56.409182
58	13	2729	YouTube	2025-11-01 12:57:01.873045
59	81	1877	YouTube	2025-11-01 12:57:18.88157
60	93	819	Instagram	2025-11-01 12:57:20.696232
61	94	836	Instagram	2025-11-01 12:57:46.700105
62	95	425	Instagram	2025-11-01 12:58:27.505423
63	96	840	Instagram	2025-11-01 12:58:49.383404
64	90	924	YouTube	2025-11-01 13:01:02.951593
65	13	2731	YouTube	2025-11-01 13:01:07.139344
66	85	1673	YouTube	2025-11-01 13:01:20.951975
67	81	1874	YouTube	2025-11-01 13:01:26.194586
68	97	13	Instagram	2025-11-01 13:23:52.282418
69	99	126	Instagram	2025-11-01 13:24:25.511817
70	100	143	Instagram	2025-11-01 13:24:43.367987
71	89	1138	YouTube	2025-11-01 14:00:06.494874
72	90	1137	YouTube	2025-11-01 14:01:10.058221
73	13	2729	YouTube	2025-11-01 14:01:13.191605
74	85	1753	YouTube	2025-11-01 14:01:31.155136
75	101	171	Instagram	2025-11-01 14:19:42.625661
76	102	131	Instagram	2025-11-01 14:20:01.989182
77	103	5	Instagram	2025-11-01 14:20:29.613011
78	104	69	Instagram	2025-11-01 14:21:05.96194
79	105	125	Instagram	2025-11-01 14:21:28.505851
80	106	118	Instagram	2025-11-01 14:21:51.234846
81	89	1135	YouTube	2025-11-01 15:00:37.406417
82	13	2731	YouTube	2025-11-01 15:01:17.033732
83	85	1808	YouTube	2025-11-01 15:01:38.104381
84	107	757	Instagram	2025-11-01 15:29:13.643986
85	107	850	Instagram	2025-11-01 15:37:46.59426
86	89	1138	YouTube	2025-11-01 16:00:08.025234
87	90	924	YouTube	2025-11-01 16:01:12.551971
88	81	1877	YouTube	2025-11-01 16:01:38.588944
89	85	1884	YouTube	2025-11-01 16:01:42.744472
90	107	1046	Instagram	2025-11-01 16:07:53.622289
91	90	1137	YouTube	2025-11-01 17:01:13.881705
92	85	2040	YouTube	2025-11-01 17:01:42.497614
93	108	698	Instagram	2025-11-01 17:33:56.269083
94	109	560	Instagram	2025-11-01 17:34:21.364823
95	110	369	Instagram	2025-11-01 17:34:39.88651
96	111	818	Instagram	2025-11-01 17:34:57.744382
97	112	1544	Instagram	2025-11-01 17:35:32.121065
98	113	263	Instagram	2025-11-01 17:36:08.688421
99	114	347	Instagram	2025-11-01 17:36:37.035655
100	115	594	Instagram	2025-11-01 17:36:53.948369
101	116	308	Instagram	2025-11-01 17:37:10.691467
102	116	494	Instagram	2025-11-01 17:37:50.846982
103	117	417	Instagram	2025-11-01 17:38:07.601052
104	108	716	Instagram	2025-11-01 17:39:47.123749
105	109	570	Instagram	2025-11-01 17:39:53.146578
106	110	374	Instagram	2025-11-01 17:40:20.527144
107	111	839	Instagram	2025-11-01 17:40:30.052912
108	112	1555	Instagram	2025-11-01 17:40:46.48154
109	113	263	Instagram	2025-11-01 17:41:06.608237
110	114	347	Instagram	2025-11-01 17:41:21.44406
111	114	349	Instagram	2025-11-01 17:42:31.426019
112	115	598	Instagram	2025-11-01 17:42:45.693538
113	116	311	Instagram	2025-11-01 17:42:58.227348
114	117	511	Instagram	2025-11-01 17:43:21.001734
115	118	422	Instagram	2025-11-01 17:43:48.285129
116	119	1785	Instagram	2025-11-01 17:44:54.023492
117	120	638	Instagram	2025-11-01 17:45:08.501366
118	121	304	Instagram	2025-11-01 17:45:20.476428
119	122	294	Instagram	2025-11-01 17:45:33.724073
120	123	385	Instagram	2025-11-01 17:45:51.543162
121	124	372	Instagram	2025-11-01 17:46:03.029667
122	125	257	Instagram	2025-11-01 17:46:13.88152
123	126	1000	Instagram	2025-11-01 17:48:20.90135
124	127	719	Instagram	2025-11-01 17:48:35.029803
125	128	1313	Instagram	2025-11-01 17:48:46.124952
126	129	556	Instagram	2025-11-01 17:49:03.322356
127	130	340	Instagram	2025-11-01 17:49:12.013021
128	131	392	Instagram	2025-11-01 17:49:23.49209
129	132	856	Instagram	2025-11-01 17:49:30.773105
130	133	310	Instagram	2025-11-01 17:49:52.820649
131	134	295	Instagram	2025-11-01 17:50:01.27115
132	135	656	Instagram	2025-11-01 17:52:11.17183
133	136	452	Instagram	2025-11-01 17:52:25.544024
134	137	354	Instagram	2025-11-01 17:52:32.65806
135	138	1060	Instagram	2025-11-01 17:52:57.250686
136	139	744	Instagram	2025-11-01 17:53:09.561171
137	140	346	Instagram	2025-11-01 17:53:24.475249
138	141	328	Instagram	2025-11-01 17:53:31.989355
139	142	840	Instagram	2025-11-01 17:53:52.774631
140	143	275	Instagram	2025-11-01 17:53:59.996156
141	90	1180	YouTube	2025-11-01 18:03:24.766566
142	85	2164	YouTube	2025-11-01 18:03:34.071671
143	85	2178	YouTube	2025-11-01 18:10:14.724398
144	144	36	Instagram	2025-11-01 18:39:03.983277
145	145	421	Instagram	2025-11-01 18:40:07.051849
146	146	868	Instagram	2025-11-01 18:40:29.153375
147	147	892	Instagram	2025-11-01 18:40:58.057636
148	148	1716	Instagram	2025-11-01 18:41:28.416618
149	149	1581	Instagram	2025-11-01 18:42:01.479504
150	150	777	Instagram	2025-11-01 18:42:43.863921
151	151	1653	Instagram	2025-11-01 18:50:27.030158
152	152	1040	Instagram	2025-11-01 18:51:02.508806
153	153	1280	Instagram	2025-11-01 18:51:54.000525
154	154	535	Instagram	2025-11-01 18:52:48.186868
155	155	734	Instagram	2025-11-01 18:53:09.573866
156	156	1393	Instagram	2025-11-01 18:54:40.788013
157	157	985	Instagram	2025-11-01 18:55:25.788935
158	158	1221	Instagram	2025-11-01 18:57:47.664684
159	159	803	Instagram	2025-11-01 18:58:28.624494
160	160	1260	Instagram	2025-11-01 18:59:15.880567
161	161	1526	Instagram	2025-11-01 19:01:13.077498
162	162	1187	Instagram	2025-11-01 19:01:42.054559
163	163	1000	Instagram	2025-11-01 19:02:19.790345
164	85	2326	YouTube	2025-11-01 19:02:28.655581
165	164	1025	Instagram	2025-11-01 19:02:57.856384
166	165	2187	Instagram	2025-11-01 19:03:38.335188
167	166	1759	Instagram	2025-11-01 19:04:05.98583
168	167	4635	Instagram	2025-11-01 19:04:37.743497
169	168	217	Instagram	2025-11-01 19:05:11.438311
170	90	1184	YouTube	2025-11-01 19:19:55.691854
171	85	2361	YouTube	2025-11-01 19:20:41.599822
172	85	2433	YouTube	2025-11-01 20:02:35.042644
173	90	1180	YouTube	2025-11-01 20:53:32.172925
174	85	2420	YouTube	2025-11-01 20:54:16.332503
175	89	1139	YouTube	2025-11-01 21:00:40.483259
176	90	1184	YouTube	2025-11-01 21:01:54.48446
177	85	2442	YouTube	2025-11-01 21:02:33.418378
178	82	378	TikTok	2025-11-01 21:18:28.57996
179	74	1600	YouTube	2025-11-01 21:29:35.161584
180	74	1681	YouTube	2025-11-01 21:29:50.747271
181	75	1200	YouTube	2025-11-01 21:30:23.648067
182	76	1150	YouTube	2025-11-01 21:30:51.134386
183	76	955	YouTube	2025-11-01 21:31:30.020916
184	91	846	Instagram	2025-11-01 21:32:41.726419
185	92	602	Instagram	2025-11-01 21:33:15.079725
186	93	835	Instagram	2025-11-01 21:33:28.220095
187	94	863	Instagram	2025-11-01 21:33:45.646729
188	95	429	Instagram	2025-11-01 21:34:21.770973
189	96	846	Instagram	2025-11-01 21:35:08.06966
190	99	132	Instagram	2025-11-01 21:35:57.851841
191	100	146	Instagram	2025-11-01 21:36:23.690318
192	101	176	Instagram	2025-11-01 21:36:46.072655
193	107	1655	Instagram	2025-11-01 21:37:48.090459
194	108	859	Instagram	2025-11-01 21:38:18.080657
195	109	714	Instagram	2025-11-01 21:38:29.257234
196	110	536	Instagram	2025-11-01 21:38:44.819259
197	111	1268	Instagram	2025-11-01 21:38:52.767976
198	112	1701	Instagram	2025-11-01 21:39:07.281098
199	113	312	Instagram	2025-11-01 21:39:22.94381
200	114	402	Instagram	2025-11-01 21:39:36.003497
201	115	657	Instagram	2025-11-01 21:39:54.721401
202	116	355	Instagram	2025-11-01 21:40:06.629636
203	117	744	Instagram	2025-11-01 21:40:24.710444
204	118	461	Instagram	2025-11-01 21:40:38.676689
205	119	1840	Instagram	2025-11-01 21:40:50.105627
206	119	865	Instagram	2025-11-01 21:41:02.499712
207	119	1940	Instagram	2025-11-01 21:41:21.107551
208	119	1840	Instagram	2025-11-01 21:41:37.627308
209	120	865	Instagram	2025-11-01 21:41:47.356261
210	121	350	Instagram	2025-11-01 21:42:01.133126
211	122	394	Instagram	2025-11-01 21:42:15.496965
212	123	466	Instagram	2025-11-01 21:42:25.542749
213	124	440	Instagram	2025-11-01 21:43:05.351169
214	125	289	Instagram	2025-11-01 21:43:13.780497
215	126	1100	Instagram	2025-11-01 21:43:27.144141
216	127	907	Instagram	2025-11-01 21:43:36.590474
217	128	1510	Instagram	2025-11-01 21:43:44.919449
218	129	699	Instagram	2025-11-01 21:44:01.748901
219	130	382	Instagram	2025-11-01 21:44:23.842479
220	131	503	Instagram	2025-11-01 21:44:38.604732
221	132	503	Instagram	2025-11-01 21:44:48.255978
222	132	1535	Instagram	2025-11-01 21:46:14.758222
223	133	377	Instagram	2025-11-01 21:46:30.207301
224	134	321	Instagram	2025-11-01 21:46:40.381647
225	135	857	Instagram	2025-11-01 21:47:31.724743
226	136	608	Instagram	2025-11-01 21:47:50.90475
227	137	426	Instagram	2025-11-01 21:48:09.460702
228	138	1513	Instagram	2025-11-01 21:48:21.732636
229	139	971	Instagram	2025-11-01 21:49:17.762477
230	140	462	Instagram	2025-11-01 21:49:30.632701
231	141	442	Instagram	2025-11-01 21:49:44.800279
232	142	956	Instagram	2025-11-01 21:50:01.077379
233	143	327	Instagram	2025-11-01 21:50:11.204454
234	144	877	Instagram	2025-11-01 21:50:41.777541
235	145	472	Instagram	2025-11-01 21:51:31.558675
236	146	1048	Instagram	2025-11-01 21:52:15.845448
237	147	935	Instagram	2025-11-01 21:52:28.157803
238	148	1751	Instagram	2025-11-01 21:52:37.839379
239	149	1693	Instagram	2025-11-01 21:52:48.503497
240	150	778	Instagram	2025-11-01 21:53:06.473919
241	151	1660	Instagram	2025-11-01 21:53:15.835224
242	152	1041	Instagram	2025-11-01 21:53:29.94281
243	153	1281	Instagram	2025-11-01 21:53:38.984879
244	154	641	Instagram	2025-11-01 21:54:06.013535
245	155	923	Instagram	2025-11-01 21:54:31.305992
246	156	1424	Instagram	2025-11-01 21:54:54.118996
247	157	1062	Instagram	2025-11-01 21:55:22.210573
248	158	1278	Instagram	2025-11-01 21:55:40.810185
249	159	813	Instagram	2025-11-01 21:56:01.228123
250	160	1278	Instagram	2025-11-01 21:56:18.268053
251	161	1535	Instagram	2025-11-01 21:56:39.371278
252	162	1200	Instagram	2025-11-01 21:56:59.25995
253	163	1009	Instagram	2025-11-01 21:57:15.890974
254	164	1026	Instagram	2025-11-01 21:57:42.520041
255	165	2194	Instagram	2025-11-01 21:58:04.879388
256	166	1767	Instagram	2025-11-01 21:58:14.961863
257	167	4642	Instagram	2025-11-01 21:58:35.969114
258	168	612	Instagram	2025-11-01 21:59:44.797426
259	74	1621	YouTube	2025-11-01 22:02:06.524419
260	75	1106	YouTube	2025-11-01 22:02:21.022327
261	85	2458	YouTube	2025-11-01 22:02:40.853242
262	77	1195	YouTube	2025-11-01 23:02:16.30445
263	85	2442	YouTube	2025-11-01 23:02:22.429371
264	86	1291	YouTube	2025-11-01 23:02:24.568008
265	90	1161	YouTube	2025-11-02 00:01:55.111288
266	76	957	YouTube	2025-11-02 00:02:06.494649
267	85	2474	YouTube	2025-11-02 00:02:13.676961
268	74	1623	YouTube	2025-11-02 00:02:47.503829
269	90	1162	YouTube	2025-11-02 01:02:02.327319
270	85	2526	YouTube	2025-11-02 01:02:06.506811
271	79	1150	YouTube	2025-11-02 01:02:11.671862
272	86	1310	YouTube	2025-11-02 01:02:19.805777
273	84	1073	YouTube	2025-11-02 01:02:30.238774
274	87	1122	YouTube	2025-11-02 01:02:31.33925
275	77	1199	YouTube	2025-11-02 01:02:39.500028
276	86	1292	YouTube	2025-11-02 02:02:13.614322
277	81	1845	YouTube	2025-11-02 02:02:28.138112
278	83	1067	YouTube	2025-11-02 02:02:31.357035
279	85	2534	YouTube	2025-11-02 02:02:51.868678
280	89	1126	YouTube	2025-11-02 03:00:40.259083
281	88	1003	YouTube	2025-11-02 03:02:31.796458
282	90	1163	YouTube	2025-11-02 04:01:56.983465
283	75	1098	YouTube	2025-11-02 04:02:09.388234
284	85	2582	YouTube	2025-11-02 04:02:35.123134
285	85	2575	YouTube	2025-11-02 05:02:07.468765
286	79	1151	YouTube	2025-11-02 05:02:08.597485
287	87	1123	YouTube	2025-11-02 05:02:31.255122
288	90	1162	YouTube	2025-11-02 06:02:04.330641
289	85	2605	YouTube	2025-11-02 06:02:31.146608
290	90	1163	YouTube	2025-11-02 07:01:59.160402
291	85	2619	YouTube	2025-11-02 07:02:34.890266
292	85	2639	YouTube	2025-11-02 08:02:28.836897
293	85	2632	YouTube	2025-11-02 09:02:31.104077
294	86	1293	YouTube	2025-11-02 09:02:40.295761
295	88	1004	YouTube	2025-11-02 09:02:49.462456
296	169	1115	Instagram	2025-11-02 09:15:28.496561
297	175	1301	Instagram	2025-11-02 09:41:25.128916
298	172	455	YouTube	2025-11-02 10:02:07.605182
299	83	1068	YouTube	2025-11-02 10:02:33.430542
300	173	1077	YouTube	2025-11-02 10:02:55.008829
301	85	2639	YouTube	2025-11-02 10:02:56.09499
302	171	859	YouTube	2025-11-02 10:02:57.23617
303	170	924	YouTube	2025-11-02 11:02:07.591947
304	172	441	YouTube	2025-11-02 11:02:09.702734
305	80	1161	YouTube	2025-11-02 11:02:14.85849
306	173	1080	YouTube	2025-11-02 11:02:33.451998
307	171	903	YouTube	2025-11-02 11:02:56.162615
308	176	304	Instagram	2025-11-02 11:24:14.060973
309	176	57	Instagram	2025-11-02 11:24:26.753209
310	176	304	Instagram	2025-11-02 11:24:41.454431
311	177	57	Instagram	2025-11-02 11:24:48.802553
312	170	925	YouTube	2025-11-02 12:02:07.502842
313	172	456	YouTube	2025-11-02 12:02:08.640794
314	173	1077	YouTube	2025-11-02 12:02:14.834378
315	83	1071	YouTube	2025-11-02 12:02:56.896017
316	172	689	YouTube	2025-11-02 13:02:08.211415
317	170	924	YouTube	2025-11-02 13:02:10.313273
318	85	2686	YouTube	2025-11-02 13:02:54.178532
319	173	1080	YouTube	2025-11-02 13:02:55.277457
320	172	737	YouTube	2025-11-02 14:02:08.822395
321	85	2693	YouTube	2025-11-02 14:02:15.049482
322	171	905	YouTube	2025-11-02 14:02:31.622093
323	173	1213	YouTube	2025-11-02 14:02:53.220726
324	90	1164	YouTube	2025-11-02 15:02:07.211066
325	170	926	YouTube	2025-11-02 15:02:08.317503
326	172	814	YouTube	2025-11-02 15:02:10.459891
327	171	910	YouTube	2025-11-02 15:02:15.634647
328	173	1226	YouTube	2025-11-02 15:02:32.208731
329	178	429	Instagram	2025-11-02 15:15:19.897315
330	172	932	YouTube	2025-11-02 16:02:07.360563
331	90	1163	YouTube	2025-11-02 16:02:08.454168
332	173	1335	YouTube	2025-11-02 16:02:14.646515
333	171	905	YouTube	2025-11-02 16:02:51.46091
334	85	2740	YouTube	2025-11-02 16:02:52.554791
335	172	1036	YouTube	2025-11-02 17:02:09.580133
336	171	910	YouTube	2025-11-02 17:02:14.792074
337	173	1506	YouTube	2025-11-02 17:02:33.304423
338	179	828	Instagram	2025-11-02 17:49:17.100322
339	172	1162	YouTube	2025-11-02 18:02:08.701375
340	173	1545	YouTube	2025-11-02 18:02:14.89502
341	174	923	YouTube	2025-11-02 18:02:56.888855
342	180	294	Instagram	2025-11-02 18:41:08.24454
343	181	133	Instagram	2025-11-02 18:41:37.309178
344	182	4	Instagram	2025-11-02 18:41:50.459118
345	183	21	Instagram	2025-11-02 18:42:02.043129
346	184	5	Instagram	2025-11-02 18:42:17.35572
347	185	154	Instagram	2025-11-02 18:42:25.66746
348	186	129	Instagram	2025-11-02 18:42:41.302008
349	187	129	Instagram	2025-11-02 18:42:54.464774
350	188	91	Instagram	2025-11-02 18:44:16.252568
351	189	42	Instagram	2025-11-02 18:44:20.616026
352	190	25	Instagram	2025-11-02 18:44:25.012209
353	191	36	Instagram	2025-11-02 18:44:32.630382
354	192	57	Instagram	2025-11-02 18:44:41.209119
355	193	22	Instagram	2025-11-02 18:44:54.24626
356	194	433	Instagram	2025-11-02 18:45:02.196244
357	195	265	Instagram	2025-11-02 18:45:11.00212
358	196	105	Instagram	2025-11-02 18:46:15.130003
359	197	133	Instagram	2025-11-02 18:46:22.366395
360	198	47	Instagram	2025-11-02 18:46:30.383902
361	199	13	Instagram	2025-11-02 18:46:36.826069
362	200	359	Instagram	2025-11-02 18:46:44.479095
363	200	215	Instagram	2025-11-02 18:47:06.495639
364	201	359	Instagram	2025-11-02 18:47:12.525264
365	202	2593	Instagram	2025-11-02 18:47:28.119527
366	203	401	Instagram	2025-11-02 18:47:34.215409
367	204	859	Instagram	2025-11-02 18:47:45.109189
368	205	559	Instagram	2025-11-02 18:48:10.066597
369	206	3270	Instagram	2025-11-02 18:48:19.217454
370	207	420	Instagram	2025-11-02 18:48:26.710844
371	208	3233	Instagram	2025-11-02 18:48:43.913384
372	209	505	Instagram	2025-11-02 18:48:52.987484
373	210	638	Instagram	2025-11-02 18:49:11.734222
374	211	850	Instagram	2025-11-02 18:49:17.829268
375	212	648	Instagram	2025-11-02 18:49:32.008697
376	213	848	Instagram	2025-11-02 18:49:37.68659
377	214	2296	Instagram	2025-11-02 18:49:47.279714
378	215	1195	Instagram	2025-11-02 18:49:56.53828
379	216	762	Instagram	2025-11-02 18:50:06.997034
380	217	2020	Instagram	2025-11-02 18:50:15.190332
381	218	907	Instagram	2025-11-02 18:50:21.494022
382	219	1209	Instagram	2025-11-02 18:50:27.505187
383	220	3356	Instagram	2025-11-02 18:50:33.216392
384	221	1024	Instagram	2025-11-02 18:50:41.218793
385	222	497	Instagram	2025-11-02 18:50:53.070322
386	223	1436	Instagram	2025-11-02 18:51:00.138535
387	224	660	Instagram	2025-11-02 18:51:07.052804
388	225	762	Instagram	2025-11-02 18:51:13.382041
389	226	572	Instagram	2025-11-02 18:51:21.744928
390	227	2969	Instagram	2025-11-02 18:51:29.963689
391	228	1418	Instagram	2025-11-02 18:51:38.952943
392	229	2271	Instagram	2025-11-02 18:51:53.687286
393	230	1073	Instagram	2025-11-02 18:52:01.088128
394	231	1532	Instagram	2025-11-02 18:52:12.280313
395	232	853	Instagram	2025-11-02 18:52:21.098764
396	233	1738	Instagram	2025-11-02 18:52:28.54762
397	234	691	Instagram	2025-11-02 18:52:33.737114
398	235	2252	Instagram	2025-11-02 18:52:49.703164
399	236	465	Instagram	2025-11-02 18:53:00.765446
400	237	462	Instagram	2025-11-02 18:53:10.33259
401	170	928	YouTube	2025-11-02 19:02:06.171075
402	90	1164	YouTube	2025-11-02 19:02:07.274312
403	174	919	YouTube	2025-11-02 19:02:14.439752
404	173	1631	YouTube	2025-11-02 19:02:31.09466
405	171	911	YouTube	2025-11-02 19:02:53.759308
406	172	1159	YouTube	2025-11-02 20:02:07.981327
407	173	1650	YouTube	2025-11-02 20:02:13.125371
408	85	2794	YouTube	2025-11-02 20:02:52.918528
409	174	924	YouTube	2025-11-02 20:02:55.08003
410	255	928	YouTube	2025-11-02 20:03:51.519279
411	13	2732	YouTube	2025-11-02 21:01:38.80224
412	6	1635	YouTube	2025-11-02 21:01:39.937081
413	170	930	YouTube	2025-11-02 21:02:11.726989
414	85	2849	YouTube	2025-11-02 21:02:17.933125
415	173	1718	YouTube	2025-11-02 21:02:56.822872
416	255	930	YouTube	2025-11-02 21:03:54.388435
417	238	328	Instagram	2025-11-02 21:16:19.132687
418	238	328	Instagram	2025-11-02 21:19:51.604045
419	16	926	YouTube	2025-11-02 22:01:27.088897
420	172	1172	YouTube	2025-11-02 22:02:08.929691
421	173	1752	YouTube	2025-11-02 22:02:17.22951
422	81	1846	YouTube	2025-11-02 22:02:19.318511
423	172	1177	YouTube	2025-11-02 23:01:27.017568
424	16	925	YouTube	2025-11-02 23:02:08.879056
425	170	932	YouTube	2025-11-02 23:02:12.063151
426	81	1847	YouTube	2025-11-02 23:02:17.332299
427	171	912	YouTube	2025-11-02 23:02:32.792868
428	173	1754	YouTube	2025-11-02 23:02:55.435961
429	85	2935	YouTube	2025-11-02 23:02:57.621524
430	255	872	YouTube	2025-11-02 23:03:54.073853
431	16	926	YouTube	2025-11-03 00:01:27.92654
432	170	930	YouTube	2025-11-03 00:02:10.864174
433	81	1846	YouTube	2025-11-03 00:02:20.23013
434	173	1757	YouTube	2025-11-03 00:02:34.671945
435	85	2982	YouTube	2025-11-03 00:02:57.399216
436	255	930	YouTube	2025-11-03 00:04:23.300339
437	171	910	YouTube	2025-11-03 01:02:14.621401
438	81	1847	YouTube	2025-11-03 01:02:56.648803
439	83	1069	YouTube	2025-11-03 01:03:00.805766
440	255	948	YouTube	2025-11-03 01:03:53.208564
441	170	929	YouTube	2025-11-03 02:01:25.219524
442	173	1787	YouTube	2025-11-03 02:02:17.24038
443	85	3032	YouTube	2025-11-03 02:02:31.674332
444	174	922	YouTube	2025-11-03 02:02:53.31499
445	83	1070	YouTube	2025-11-03 02:03:39.763324
446	90	1165	YouTube	2025-11-03 03:02:04.522337
447	81	1848	YouTube	2025-11-03 03:02:17.178723
448	85	3002	YouTube	2025-11-03 03:02:19.309947
449	173	1788	YouTube	2025-11-03 03:02:57.07912
450	85	3050	YouTube	2025-11-03 04:02:15.27268
451	173	1789	YouTube	2025-11-03 04:02:17.418823
452	85	3049	YouTube	2025-11-03 05:02:54.51283
453	255	949	YouTube	2025-11-03 05:04:17.357469
454	173	1812	YouTube	2025-11-03 06:02:15.436889
455	85	3050	YouTube	2025-11-03 06:02:17.547186
456	8	871	YouTube	2025-11-03 07:01:38.103811
457	173	1823	YouTube	2025-11-03 07:02:52.75758
458	255	950	YouTube	2025-11-03 07:04:15.660676
459	85	3074	YouTube	2025-11-03 08:02:15.075697
460	173	1812	YouTube	2025-11-03 08:02:17.186398
461	174	923	YouTube	2025-11-03 08:02:31.659846
462	13	2733	YouTube	2025-11-03 09:02:08.952409
463	173	1820	YouTube	2025-11-03 09:02:15.243795
464	81	1849	YouTube	2025-11-03 09:02:54.015062
465	255	952	YouTube	2025-11-03 09:04:22.056763
466	87	1124	YouTube	2025-11-03 10:02:09.286822
467	81	1848	YouTube	2025-11-03 10:02:12.397448
468	173	1858	YouTube	2025-11-03 10:02:28.946583
469	255	950	YouTube	2025-11-03 10:04:18.853643
470	13	2732	YouTube	2025-11-03 11:02:09.257771
471	81	1849	YouTube	2025-11-03 11:02:11.449813
472	173	1888	YouTube	2025-11-03 11:02:14.551511
473	87	1123	YouTube	2025-11-03 11:02:53.302065
474	83	1072	YouTube	2025-11-03 11:03:00.583024
475	255	959	YouTube	2025-11-03 11:04:43.378845
476	170	933	YouTube	2025-11-03 12:02:06.514793
477	13	2733	YouTube	2025-11-03 12:02:08.665531
478	173	1868	YouTube	2025-11-03 12:02:11.833399
479	87	1124	YouTube	2025-11-03 12:02:14.980961
480	78	1213	YouTube	2025-11-03 12:02:33.550277
481	75	1097	YouTube	2025-11-03 12:02:36.724492
482	85	3106	YouTube	2025-11-03 12:02:57.266324
483	79	1152	YouTube	2025-11-03 13:02:10.500968
484	74	1622	YouTube	2025-11-03 13:02:18.786947
485	85	3099	YouTube	2025-11-03 13:02:38.410722
486	173	1897	YouTube	2025-11-03 13:02:54.87573
487	89	1130	YouTube	2025-11-03 14:00:41.315149
488	170	937	YouTube	2025-11-03 14:02:09.402339
489	74	1623	YouTube	2025-11-03 14:02:10.539487
490	78	1220	YouTube	2025-11-03 14:02:14.739926
491	85	3119	YouTube	2025-11-03 14:02:18.941223
492	173	1888	YouTube	2025-11-03 14:02:36.539525
493	255	963	YouTube	2025-11-03 14:05:03.215097
494	85	3101	YouTube	2025-11-03 15:02:14.428393
495	173	1907	YouTube	2025-11-03 15:02:18.564251
496	74	1622	YouTube	2025-11-03 15:02:51.257158
497	74	1624	YouTube	2025-11-03 16:02:20.698895
498	85	3119	YouTube	2025-11-03 16:02:40.295108
499	88	1009	YouTube	2025-11-03 16:02:47.419513
500	171	913	YouTube	2025-11-03 16:02:56.566972
501	173	1915	YouTube	2025-11-03 17:02:14.39205
502	85	3126	YouTube	2025-11-03 17:02:18.519434
503	81	1852	YouTube	2025-11-03 17:02:32.917423
504	170	938	YouTube	2025-11-03 18:02:08.713855
505	173	1922	YouTube	2025-11-03 18:02:52.736754
506	85	3149	YouTube	2025-11-03 19:02:14.208
507	173	1941	YouTube	2025-11-03 20:02:31.050834
508	85	3146	YouTube	2025-11-03 20:02:55.695381
509	80	1163	YouTube	2025-11-03 20:02:56.836415
510	255	964	YouTube	2025-11-03 20:04:44.7288
511	90	1166	YouTube	2025-11-03 21:01:27.349472
512	91	882	Instagram	2025-11-03 21:35:48.471192
513	92	626	Instagram	2025-11-03 21:36:23.530691
514	93	850	Instagram	2025-11-03 21:36:33.40534
515	94	875	Instagram	2025-11-03 21:36:41.378354
516	95	432	Instagram	2025-11-03 21:37:13.946453
517	96	849	Instagram	2025-11-03 21:37:36.225885
518	97	24	Instagram	2025-11-03 21:37:56.520999
519	98	8	Instagram	2025-11-03 21:38:13.864362
520	102	138	Instagram	2025-11-03 21:42:09.853038
521	103	10	Instagram	2025-11-03 21:42:32.661704
522	104	72	Instagram	2025-11-03 21:42:50.577701
523	106	121	Instagram	2025-11-03 21:43:12.675326
524	107	2262	Instagram	2025-11-03 21:43:35.709197
525	108	892	Instagram	2025-11-03 21:44:21.547244
526	109	771	Instagram	2025-11-03 21:44:58.677594
527	110	561	Instagram	2025-11-03 21:45:07.577259
528	111	1303	Instagram	2025-11-03 21:45:16.214229
529	112	1733	Instagram	2025-11-03 21:45:25.410689
530	113	321	Instagram	2025-11-03 21:45:33.89072
531	114	414	Instagram	2025-11-03 21:45:43.755009
532	115	678	Instagram	2025-11-03 21:45:55.190771
533	116	367	Instagram	2025-11-03 21:46:03.422086
534	117	777	Instagram	2025-11-03 21:46:15.289855
535	118	489	Instagram	2025-11-03 21:46:24.165162
536	119	1874	Instagram	2025-11-03 21:46:32.654839
537	120	894	Instagram	2025-11-03 21:46:47.376243
538	121	363	Instagram	2025-11-03 21:46:58.314701
539	122	406	Instagram	2025-11-03 21:47:07.273787
540	123	491	Instagram	2025-11-03 21:47:15.861211
541	124	459	Instagram	2025-11-03 21:47:28.163725
542	125	307	Instagram	2025-11-03 21:47:36.097116
543	126	1160	Instagram	2025-11-03 21:47:43.126369
544	127	926	Instagram	2025-11-03 21:47:52.004668
545	128	1541	Instagram	2025-11-03 21:48:15.213332
546	129	729	Instagram	2025-11-03 21:48:26.90528
547	130	395	Instagram	2025-11-03 21:48:41.397832
548	131	533	Instagram	2025-11-03 21:48:50.778027
549	132	1566	Instagram	2025-11-03 21:49:00.649027
550	133	394	Instagram	2025-11-03 21:49:12.332861
551	133	349	Instagram	2025-11-03 21:49:18.81293
552	133	394	Instagram	2025-11-03 21:49:27.555863
553	134	349	Instagram	2025-11-03 21:49:35.602503
554	135	919	Instagram	2025-11-03 21:49:42.434685
555	136	692	Instagram	2025-11-03 21:49:51.85418
556	137	450	Instagram	2025-11-03 21:50:05.000043
557	138	1560	Instagram	2025-11-03 21:50:20.795376
558	139	1044	Instagram	2025-11-03 21:50:28.837137
559	140	494	Instagram	2025-11-03 21:50:40.049181
560	141	459	Instagram	2025-11-03 21:50:45.651465
561	142	1067	Instagram	2025-11-03 21:50:53.732214
562	143	380	Instagram	2025-11-03 21:51:05.421831
563	144	2008	Instagram	2025-11-03 21:53:05.253287
564	145	736	Instagram	2025-11-03 21:53:35.206822
565	146	2076	Instagram	2025-11-03 21:56:36.743455
566	147	1231	Instagram	2025-11-03 21:56:58.031211
567	148	2124	Instagram	2025-11-03 21:57:23.644709
568	149	2116	Instagram	2025-11-03 21:57:45.556673
569	150	797	Instagram	2025-11-03 21:58:13.904113
570	151	1715	Instagram	2025-11-03 21:58:36.143722
571	152	1072	Instagram	2025-11-03 21:59:25.486504
572	153	1330	Instagram	2025-11-03 21:59:48.597463
573	154	1109	Instagram	2025-11-03 22:00:53.879908
574	155	1516	Instagram	2025-11-03 22:01:29.456519
575	156	1667	Instagram	2025-11-03 22:01:46.579028
576	172	1175	YouTube	2025-11-03 22:02:01.805959
577	157	1426	Instagram	2025-11-03 22:02:08.363156
578	173	1944	YouTube	2025-11-03 22:02:12.237569
579	158	1370	Instagram	2025-11-03 22:02:24.445191
580	159	910	Instagram	2025-11-03 22:02:48.192458
581	160	1618	Instagram	2025-11-03 22:03:08.891008
582	160	1380	Instagram	2025-11-03 22:03:56.55603
583	161	1618	Instagram	2025-11-03 22:04:04.136476
584	162	1249	Instagram	2025-11-03 22:04:24.64319
585	163	1081	Instagram	2025-11-03 22:04:39.144997
586	164	1059	Instagram	2025-11-03 22:04:58.138693
587	255	957	YouTube	2025-11-03 22:04:58.52398
588	165	2361	Instagram	2025-11-03 22:05:15.214634
589	166	1909	Instagram	2025-11-03 22:05:50.553774
590	167	4741	Instagram	2025-11-03 22:06:15.30693
591	168	1448	Instagram	2025-11-03 22:06:43.96824
592	169	1392	Instagram	2025-11-03 22:07:11.891993
593	175	1306	Instagram	2025-11-03 22:09:07.73207
594	176	380	Instagram	2025-11-03 22:09:31.099105
595	177	406	Instagram	2025-11-03 22:10:54.832972
596	178	952	Instagram	2025-11-03 22:11:16.692523
597	178	429	Instagram	2025-11-03 22:11:54.103032
598	179	952	Instagram	2025-11-03 22:12:03.856348
599	180	328	Instagram	2025-11-03 22:12:26.487676
600	181	134	Instagram	2025-11-03 22:12:41.823804
601	187	129	Instagram	2025-11-03 22:13:39.958452
602	188	94	Instagram	2025-11-03 22:13:58.433825
603	189	94	Instagram	2025-11-03 22:14:32.978445
604	194	317	Instagram	2025-11-03 22:15:14.649748
605	200	247	Instagram	2025-11-03 22:16:11.134327
606	201	390	Instagram	2025-11-03 22:18:19.02926
607	202	3212	Instagram	2025-11-03 22:21:30.874992
608	203	867	Instagram	2025-11-03 22:23:23.869306
609	204	3884	Instagram	2025-11-03 22:23:27.714754
610	205	1444	Instagram	2025-11-03 22:24:48.649355
611	206	3533	Instagram	2025-11-03 22:25:04.350902
612	207	1172	Instagram	2025-11-03 22:25:11.89432
613	208	3946	Instagram	2025-11-03 22:25:23.535455
614	209	1427	Instagram	2025-11-03 22:25:38.226582
615	210	5079	Instagram	2025-11-03 22:25:49.090843
616	211	402	Instagram	2025-11-03 22:26:47.714788
617	211	5402	Instagram	2025-11-03 22:27:09.049499
618	212	1151	Instagram	2025-11-03 22:27:33.529997
619	213	1424	Instagram	2025-11-03 22:27:45.154335
620	214	2643	Instagram	2025-11-03 22:27:54.319474
621	215	2411	Instagram	2025-11-03 22:28:03.718237
622	216	1757	Instagram	2025-11-03 22:28:52.067847
623	217	2792	Instagram	2025-11-03 22:29:01.037584
624	218	2596	Instagram	2025-11-03 22:29:17.374295
625	219	1833	Instagram	2025-11-03 22:29:26.64242
626	220	3501	Instagram	2025-11-03 22:29:42.64311
627	221	2402	Instagram	2025-11-03 22:30:15.375723
628	222	1405	Instagram	2025-11-03 22:30:25.29481
629	223	1829	Instagram	2025-11-03 22:30:30.552702
630	224	3526	Instagram	2025-11-03 22:30:53.548234
631	225	5201	Instagram	2025-11-03 22:31:08.723225
632	226	2394	Instagram	2025-11-03 22:31:16.880811
633	227	3104	Instagram	2025-11-03 22:31:39.636935
634	228	1757	Instagram	2025-11-03 22:32:00.078449
635	229	2679	Instagram	2025-11-03 22:32:12.967993
636	230	1973	Instagram	2025-11-03 22:32:22.619535
637	231	1923	Instagram	2025-11-03 22:32:50.055672
638	232	1162	Instagram	2025-11-03 22:33:04.488499
639	233	2196	Instagram	2025-11-03 22:33:18.07513
640	234	2843	Instagram	2025-11-03 22:33:23.945194
641	235	2221	Instagram	2025-11-03 22:33:37.198448
642	236	2456	Instagram	2025-11-03 22:33:42.556844
643	237	790	Instagram	2025-11-03 22:33:49.375778
644	238	352	Instagram	2025-11-03 22:37:13.487514
645	239	16	Instagram	2025-11-03 22:37:32.6802
646	240	294	Instagram	2025-11-03 22:37:55.336824
647	241	936	Instagram	2025-11-03 22:38:47.971486
648	242	383	Instagram	2025-11-03 22:39:17.056996
649	243	352	Instagram	2025-11-03 22:39:41.296677
650	244	292	Instagram	2025-11-03 22:40:26.800411
651	245	449	Instagram	2025-11-03 22:40:40.917836
652	246	44	Instagram	2025-11-03 22:42:24.56385
653	247	463	Instagram	2025-11-03 22:43:14.670379
654	248	448	Instagram	2025-11-03 22:43:42.149243
655	249	215	Instagram	2025-11-03 22:44:00.165939
656	250	333	Instagram	2025-11-03 22:44:17.568424
657	251	911	Instagram	2025-11-03 22:44:37.308475
658	252	788	Instagram	2025-11-03 22:46:19.448199
659	253	2516	Instagram	2025-11-03 22:46:35.992104
660	254	1739	Instagram	2025-11-03 22:47:00.047611
661	255	1487	YouTube	2025-11-03 22:47:41.81175
662	255	957	YouTube	2025-11-03 22:48:23.018186
663	256	1487	Instagram	2025-11-03 22:48:33.490649
664	257	1652	Instagram	2025-11-03 22:48:49.751338
665	258	368	Instagram	2025-11-03 22:49:03.95175
666	259	368	Instagram	2025-11-03 22:49:24.857949
667	260	497	Instagram	2025-11-03 22:49:48.751429
668	261	254	Instagram	2025-11-03 22:50:04.440143
669	263	155	Instagram	2025-11-03 22:50:25.217938
670	263	1521	Instagram	2025-11-03 22:50:36.223961
671	262	155	Instagram	2025-11-03 22:50:40.347668
672	263	1802	Instagram	2025-11-03 22:51:27.857213
673	264	1322	Instagram	2025-11-03 22:51:36.493353
674	265	1576	Instagram	2025-11-03 22:51:43.988035
675	266	1657	Instagram	2025-11-03 22:51:54.490019
676	267	130	Instagram	2025-11-03 22:52:03.841794
677	268	5919	Instagram	2025-11-03 22:52:12.208804
678	269	1657	Instagram	2025-11-03 22:52:22.20068
679	269	1676	Instagram	2025-11-03 22:53:00.57651
680	270	2052	Instagram	2025-11-03 22:53:16.338046
681	271	1699	Instagram	2025-11-03 22:53:23.127412
682	272	1133	Instagram	2025-11-03 22:53:30.078979
683	272	1838	Instagram	2025-11-03 22:54:35.286872
684	271	3018	Instagram	2025-11-03 22:55:00.715322
685	273	2205	Instagram	2025-11-03 22:55:26.784507
686	274	1701	Instagram	2025-11-03 22:55:35.135565
687	275	1134	Instagram	2025-11-03 22:55:44.654244
688	276	3225	Instagram	2025-11-03 22:55:58.295511
689	277	207	Instagram	2025-11-03 22:56:06.991151
690	278	2701	Instagram	2025-11-03 22:56:22.082049
691	279	2214	Instagram	2025-11-03 22:56:38.110884
692	280	2049	Instagram	2025-11-03 22:56:45.004108
693	281	2770	Instagram	2025-11-03 22:57:30.406141
694	282	4236	Instagram	2025-11-03 22:57:46.12471
695	283	2074	Instagram	2025-11-03 22:57:54.593599
696	284	1087	Instagram	2025-11-03 22:58:06.153545
697	285	1876	Instagram	2025-11-03 22:58:21.489058
698	286	2107	Instagram	2025-11-03 22:58:52.346045
699	287	352	Instagram	2025-11-03 22:59:07.604045
700	288	3119	Instagram	2025-11-03 22:59:15.061932
701	289	1981	Instagram	2025-11-03 22:59:26.964804
702	290	1704	Instagram	2025-11-03 22:59:49.162662
703	291	4770	Instagram	2025-11-03 23:00:08.167334
704	292	1773	Instagram	2025-11-03 23:00:15.065215
705	293	1720	Instagram	2025-11-03 23:00:27.772175
706	294	1994	Instagram	2025-11-03 23:00:36.724604
707	295	1403	Instagram	2025-11-03 23:00:50.600915
708	296	1694	Instagram	2025-11-03 23:01:01.780404
709	297	363	Instagram	2025-11-03 23:01:10.028883
710	298	4261	Instagram	2025-11-03 23:01:17.888018
711	299	1329	Instagram	2025-11-03 23:01:29.496479
712	300	3073	Instagram	2025-11-03 23:01:51.595013
713	301	1805	Instagram	2025-11-03 23:01:59.711521
714	85	3173	YouTube	2025-11-03 23:02:29.174069
715	173	1955	YouTube	2025-11-03 23:02:44.796851
716	173	1947	YouTube	2025-11-04 00:02:30.851864
717	85	3180	YouTube	2025-11-04 00:02:50.573765
718	85	3170	YouTube	2025-11-04 01:02:29.225856
719	173	1956	YouTube	2025-11-04 01:02:46.776706
720	170	939	YouTube	2025-11-04 02:02:09.912723
721	85	3188	YouTube	2025-11-04 02:02:51.065913
722	173	1958	YouTube	2025-11-04 03:02:30.902634
723	85	3192	YouTube	2025-11-04 03:02:48.456161
724	255	959	YouTube	2025-11-04 03:04:41.527715
725	85	3196	YouTube	2025-11-04 04:02:30.782978
726	173	1963	YouTube	2025-11-04 04:02:52.482756
727	173	1974	YouTube	2025-11-04 05:02:31.616887
728	85	3194	YouTube	2025-11-04 05:02:49.265325
729	85	3198	YouTube	2025-11-04 06:02:33.40374
730	85	3194	YouTube	2025-11-04 07:02:44.037115
731	173	1988	YouTube	2025-11-04 07:02:49.154105
732	85	3198	YouTube	2025-11-04 08:02:32.118752
733	255	960	YouTube	2025-11-04 09:04:57.437505
734	173	1992	YouTube	2025-11-04 10:02:44.7376
735	85	3208	YouTube	2025-11-04 10:02:49.905487
736	173	2026	YouTube	2025-11-04 11:02:31.211865
737	85	3221	YouTube	2025-11-04 12:02:45.500875
738	85	3256	YouTube	2025-11-04 13:02:29.418041
739	75	1098	YouTube	2025-11-04 13:02:31.535986
740	173	2069	YouTube	2025-11-04 13:02:51.082661
741	173	2058	YouTube	2025-11-04 14:02:33.059496
742	255	962	YouTube	2025-11-04 14:04:41.304199
743	85	3283	YouTube	2025-11-04 15:02:45.759315
744	173	2069	YouTube	2025-11-04 15:02:50.891426
745	255	960	YouTube	2025-11-04 15:05:02.468373
746	173	2128	YouTube	2025-11-04 16:02:46.322528
747	255	965	YouTube	2025-11-04 16:04:39.457949
748	255	962	YouTube	2025-11-04 17:04:58.691222
749	85	3296	YouTube	2025-11-04 18:02:33.461543
750	173	2132	YouTube	2025-11-04 18:02:53.115827
751	255	965	YouTube	2025-11-04 18:04:41.857727
752	173	2128	YouTube	2025-11-04 19:02:34.826697
753	85	3314	YouTube	2025-11-04 19:02:50.456868
754	5	944	YouTube	2025-11-12 09:27:26.733832
755	4	1222	YouTube	2025-11-12 09:28:28.315336
756	172	1172	YouTube	2025-11-12 09:28:38.59669
757	8	875	YouTube	2025-11-12 09:28:47.695126
758	13	2737	YouTube	2025-11-12 09:28:49.845536
759	170	940	YouTube	2025-11-12 09:28:50.98636
760	78	1214	YouTube	2025-11-12 09:28:54.26092
761	174	918	YouTube	2025-11-12 09:29:00.461017
762	81	1850	YouTube	2025-11-12 09:29:02.610798
763	84	1074	YouTube	2025-11-12 09:29:08.756084
764	75	1097	YouTube	2025-11-12 09:29:14.920979
765	85	3385	YouTube	2025-11-12 09:29:17.065718
766	88	1006	YouTube	2025-11-12 09:29:20.334463
767	171	914	YouTube	2025-11-12 09:29:27.48169
768	173	2313	YouTube	2025-11-12 09:29:34.636588
769	74	1627	YouTube	2025-11-12 09:29:35.736971
770	80	1165	YouTube	2025-11-12 09:29:36.873279
771	79	1150	YouTube	2025-11-12 09:29:39.005118
772	83	1073	YouTube	2025-11-12 09:30:21.426205
773	255	1017	YouTube	2025-11-12 09:31:44.919239
774	77	1200	YouTube	2025-11-13 22:02:37.443783
775	74	1628	YouTube	2025-11-14 13:02:50.292652
776	79	1151	YouTube	2025-11-16 00:02:52.987778
\.


--
-- Data for Name: warnings; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.warnings (id, user_id, moderator_id, reason, created_at) FROM stdin;
\.


--
-- Name: campaign_members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.campaign_members_id_seq', 123, true);


--
-- Name: campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.campaigns_id_seq', 13, false);


--
-- Name: client_campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.client_campaigns_id_seq', 2, true);


--
-- Name: client_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.client_sessions_id_seq', 5, true);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.clients_id_seq', 4, true);


--
-- Name: invites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.invites_id_seq', 15, true);


--
-- Name: moderation_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.moderation_logs_id_seq', 1, false);


--
-- Name: payouts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.payouts_id_seq', 10, true);


--
-- Name: social_accounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.social_accounts_id_seq', 46, true);


--
-- Name: submissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.submissions_id_seq', 301, true);


--
-- Name: tickets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tickets_id_seq', 86, true);


--
-- Name: view_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.view_logs_id_seq', 776, true);


--
-- Name: warnings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.warnings_id_seq', 1, false);


--
-- Name: campaign_members campaign_members_campaign_id_user_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaign_members
    ADD CONSTRAINT campaign_members_campaign_id_user_id_key UNIQUE (campaign_id, user_id);


--
-- Name: campaign_members campaign_members_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaign_members
    ADD CONSTRAINT campaign_members_pkey PRIMARY KEY (id);


--
-- Name: campaigns campaigns_name_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaigns
    ADD CONSTRAINT campaigns_name_key UNIQUE (name);


--
-- Name: campaigns campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaigns
    ADD CONSTRAINT campaigns_pkey PRIMARY KEY (id);


--
-- Name: client_campaigns client_campaigns_client_id_campaign_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_campaigns
    ADD CONSTRAINT client_campaigns_client_id_campaign_id_key UNIQUE (client_id, campaign_id);


--
-- Name: client_campaigns client_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_campaigns
    ADD CONSTRAINT client_campaigns_pkey PRIMARY KEY (id);


--
-- Name: client_sessions client_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_sessions
    ADD CONSTRAINT client_sessions_pkey PRIMARY KEY (id);


--
-- Name: client_sessions client_sessions_token_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_sessions
    ADD CONSTRAINT client_sessions_token_key UNIQUE (token);


--
-- Name: clients clients_email_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_email_key UNIQUE (email);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- Name: clients clients_username_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_username_key UNIQUE (username);


--
-- Name: invites invites_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.invites
    ADD CONSTRAINT invites_pkey PRIMARY KEY (id);


--
-- Name: moderation_logs moderation_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.moderation_logs
    ADD CONSTRAINT moderation_logs_pkey PRIMARY KEY (id);


--
-- Name: payouts payouts_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payouts
    ADD CONSTRAINT payouts_pkey PRIMARY KEY (id);


--
-- Name: persistent_messages persistent_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.persistent_messages
    ADD CONSTRAINT persistent_messages_pkey PRIMARY KEY (id);


--
-- Name: rate_limits rate_limits_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.rate_limits
    ADD CONSTRAINT rate_limits_pkey PRIMARY KEY (user_id, action);


--
-- Name: social_accounts social_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.social_accounts
    ADD CONSTRAINT social_accounts_pkey PRIMARY KEY (id);


--
-- Name: submissions submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_pkey PRIMARY KEY (id);


--
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: view_logs view_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.view_logs
    ADD CONSTRAINT view_logs_pkey PRIMARY KEY (id);


--
-- Name: warnings warnings_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.warnings
    ADD CONSTRAINT warnings_pkey PRIMARY KEY (id);


--
-- Name: idx_campaign_members_user; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_campaign_members_user ON public.campaign_members USING btree (user_id, campaign_id);


--
-- Name: idx_campaigns_status; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_campaigns_status ON public.campaigns USING btree (status);


--
-- Name: idx_client_campaigns_campaign; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_client_campaigns_campaign ON public.client_campaigns USING btree (campaign_id);


--
-- Name: idx_client_campaigns_client; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_client_campaigns_client ON public.client_campaigns USING btree (client_id);


--
-- Name: idx_client_sessions_client; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_client_sessions_client ON public.client_sessions USING btree (client_id);


--
-- Name: idx_client_sessions_token; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_client_sessions_token ON public.client_sessions USING btree (token);


--
-- Name: idx_clients_email; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_clients_email ON public.clients USING btree (email);


--
-- Name: idx_clients_username; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_clients_username ON public.clients USING btree (username);


--
-- Name: idx_invites_inviter; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_invites_inviter ON public.invites USING btree (inviter_id);


--
-- Name: idx_payouts_user; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_payouts_user ON public.payouts USING btree (user_id);


--
-- Name: idx_submissions_campaign; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_submissions_campaign ON public.submissions USING btree (campaign_id);


--
-- Name: idx_submissions_link; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_submissions_link ON public.submissions USING btree (video_link);


--
-- Name: idx_submissions_user; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_submissions_user ON public.submissions USING btree (user_id);


--
-- Name: idx_tickets_user; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tickets_user ON public.tickets USING btree (user_id);


--
-- Name: campaign_members campaign_members_campaign_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaign_members
    ADD CONSTRAINT campaign_members_campaign_id_fkey FOREIGN KEY (campaign_id) REFERENCES public.campaigns(id) ON DELETE CASCADE;


--
-- Name: campaign_members campaign_members_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.campaign_members
    ADD CONSTRAINT campaign_members_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: client_campaigns client_campaigns_campaign_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_campaigns
    ADD CONSTRAINT client_campaigns_campaign_id_fkey FOREIGN KEY (campaign_id) REFERENCES public.campaigns(id) ON DELETE CASCADE;


--
-- Name: client_campaigns client_campaigns_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_campaigns
    ADD CONSTRAINT client_campaigns_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: client_sessions client_sessions_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.client_sessions
    ADD CONSTRAINT client_sessions_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: invites invites_inviter_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.invites
    ADD CONSTRAINT invites_inviter_id_fkey FOREIGN KEY (inviter_id) REFERENCES public.users(user_id) ON DELETE SET NULL;


--
-- Name: invites invites_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.invites
    ADD CONSTRAINT invites_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: payouts payouts_campaign_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payouts
    ADD CONSTRAINT payouts_campaign_id_fkey FOREIGN KEY (campaign_id) REFERENCES public.campaigns(id) ON DELETE SET NULL;


--
-- Name: payouts payouts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payouts
    ADD CONSTRAINT payouts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: social_accounts social_accounts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.social_accounts
    ADD CONSTRAINT social_accounts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: submissions submissions_campaign_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_campaign_id_fkey FOREIGN KEY (campaign_id) REFERENCES public.campaigns(id) ON DELETE CASCADE;


--
-- Name: submissions submissions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: tickets tickets_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: view_logs view_logs_submission_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.view_logs
    ADD CONSTRAINT view_logs_submission_id_fkey FOREIGN KEY (submission_id) REFERENCES public.submissions(id) ON DELETE CASCADE;


--
-- Name: warnings warnings_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.warnings
    ADD CONSTRAINT warnings_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


--
-- PostgreSQL database dump complete
--

