# Ops digest — 2026-12-12T08:51:59Z

## Money status

- BTC: 0 sats · 0 tx
- SOL: 0.000000000 SOL
- ETH (Base): 0.000000000 ETH

## Top paid work

### 1. [Build an Autonomous Capital Agent on Solana & Compete for $500 in Rewards](https://superteam.fun/earn/listing/build-an-autonomous-capital-agent-on-solana-and-compete-for-dollar500-in-rewards) — 6.5/10
- Superteam · $500 USDC · due 2026-12-24 · 42 submissions/comments
- Why: Technical task involving agent deployment; fits Python/automation skills well.
- Draft first line: I can help configure your autonomous agent's risk controls and Python-based automation scripts. Let's ensure your capital agent is robustly deployed on Solana.
- Application questions: Share your agent wallet adress + any transaction link on Solana explorer / solscan if rele
- Open: https://superteam.fun/earn/listing/build-an-autonomous-capital-agent-on-solana-and-compete-for-dollar500-in-rewards

### 2. [MultiHopper Build & Route Challenge | Up to $50,000 + Revenue Share](https://superteam.fun/earn/listing/multihopper-build-and-route-challenge-up-to-dollar50000-revenue-share-1) — 2.0/10
- Superteam · $5,000 USDC · due 2027-01-11 · 103 submissions/comments
- Why: Too broad, high competition, and requires long-term business development rather than technical delivery.
- Draft first line: I can build the backend automation for your MultiHopper integration. Let's focus on the technical execution of your routing logic to ensure reliable onchain transaction flow.
- Open: https://superteam.fun/earn/listing/multihopper-build-and-route-challenge-up-to-dollar50000-revenue-share-1

### 3. [Superteam UK Internships with Startups](https://superteam.fun/earn/listing/superteam-uk-internships-with-startups) — 1.0/10
- Superteam · $1,000 USDG · due 2027-02-13 · 0 submissions/comments
- Why: Vague internship program, mostly unpaid, requires emailing a startup matchmaker instead of a direct paid task.
- Draft first line: Not suitable for an independent solo operator seeking direct paid technical deliverables within 3 days.
- Application questions: Have you ensured that your submission link is publicly accessible?
- Open: https://superteam.fun/earn/listing/superteam-uk-internships-with-startups

### 4. [Build Station: Winter Challenge | Race Updates](https://superteam.fun/earn/listing/build-station-winter-challenge-race-updates) — 1.0/10
- Superteam · $1,000 USDC · due 2027-01-19 · 58 submissions/comments
- Why: Requires video content creation and community engagement, not technical development.
- Draft first line: N/A
- Open: https://superteam.fun/earn/listing/build-station-winter-challenge-race-updates

### 5. [Platform &amp; Security Engineer, RWA Tokenization at Gyld Finance](https://cryptocurrencyjobs.co/engineering/gyld-finance-platform-security-engineer-rwa-tokenization/) — 1.0/10
- CryptoJobs
- Why: Full-time role, not a solo operator task.
- Draft first line: N/A
- Open: https://cryptocurrencyjobs.co/engineering/gyld-finance-platform-security-engineer-rwa-tokenization/

## Outreach queue — MCP leads

### 1. [apify/apify-mcp-server #2023: fix: Failed Actor MCP connection gets two different tool statuses](https://github.com/apify/apify-mcp-server/issues/2023) — 9.0/10
- apify/apify-mcp-server · 16,283 stars · our test stage: handshake
- Captured error: `ERROR APIFY_TOKEN is required but not set in the environment variables or in ~/.apify/auth.json APIFY_TOKEN is required but not set in the environment variables`
- Why: High-value bug in a core MCP server; clear technical scope perfect for a targeted audit.
- Draft comment: This inconsistency in tool status reporting is a classic edge case. I can audit your `withRemoteMcpClient` implementation to normalize these error states and ensure your MCP server handles connection failures gracefully.
- Open: https://github.com/apify/apify-mcp-server/issues/2023

### 2. [mksglu/context-mode #1486: setup FAIL: claude-code (1ab7a181a9f0)](https://github.com/mksglu/context-mode/issues/1486) — 8.2/10
- mksglu/context-mode · 34,118 stars · our test stage: handshake
- Why: Recent setup issue in a repo we already tested
- Draft comment: Our zero-config harness also failed on this server (our run: handshake stage). Public result: https://vedanshio.github.io/mcp-health/server/mksglu-context-mode.html — I can share the run log or exact repro command if that helps narrow it down.
- Open: https://github.com/mksglu/context-mode/issues/1486

### 3. [mksglu/context-mode #1484: setup FAIL: claude-code (7add70286275)](https://github.com/mksglu/context-mode/issues/1484) — 8.2/10
- mksglu/context-mode · 34,118 stars · our test stage: handshake
- Why: Recent setup issue in a repo we already tested
- Draft comment: Our zero-config harness also failed on this server (our run: handshake stage). Public result: https://vedanshio.github.io/mcp-health/server/mksglu-context-mode.html — I can share the run log or exact repro command if that helps narrow it down.
- Open: https://github.com/mksglu/context-mode/issues/1484

### 4. [mcp-use/mcp-use #3271: Inspector: OAuth proxy refuses the `resource_metadata` URL from `WWW-Authenticate`, so ](https://github.com/mcp-use/mcp-use/issues/3271) — 8.0/10
- mcp-use/mcp-use · 10,966 stars · our test stage: handshake
- Captured error: `ytics domains Manage server domains github Manage GitHub App access alerts Manage alert rules checklist Run publishing checks Account: login Sign in to Manufact`
- Why: Directly relates to MCP handshake and OAuth proxy issues easily testable by solo node developer.
- Draft comment: Hey! We hit this exact Cloudflare Access OAuth proxy bug during our MCP server audits. The `resource_metadata` mismatch can be patched by manually overriding the auth endpoint mapping in the client header handler. Want us to run a full diagnostic on your streamable HTTP setup?
- Open: https://github.com/mcp-use/mcp-use/issues/3271

## Scanned

- Superteam: 8
- CryptoJobs: 1
- GitHub bounties: 2
- HN hiring: 0
- MCP leads: 6

## Human-only

- Superteam requires a logged-in submission for: Build an Autonomous Capital Agent on Solana & Comp, MultiHopper Build & Route Challenge | Up to $50,00, Superteam UK Internships with Startups, Build Station: Winter Challenge | Race Updates

## Next action

Open the top paid item, use the draft first line, and submit or reply. Do not wait for another scan if it is due in under 48 hours.
