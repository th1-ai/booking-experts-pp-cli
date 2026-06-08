# Booking Experts CLI

This API is an interface for querying information from and enacting change inside a Booking Experts administration.

Learn more at [Booking Experts](https://integrations.bookingexperts.nl/).

Created by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `booking-experts-pp-cli` binary and the `pp-booking-experts` agent skill (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, and other agents supported by the upstream [`skills`](https://github.com/vercel-labs/skills) CLI) in one shot:

```bash
npx -y @mvanhorn/printing-press-library install booking-experts
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press-library install booking-experts --cli-only
```

For skill only — installs the skill into the same agents as the default command above, but skips the CLI binary (use this to update or reinstall just the skill):

```bash
npx -y @mvanhorn/printing-press-library install booking-experts --skill-only
```

To constrain the skill install to one or more specific agents (repeatable — agent names match the [`skills`](https://github.com/vercel-labs/skills) CLI):

```bash
npx -y @mvanhorn/printing-press-library install booking-experts --agent claude-code
npx -y @mvanhorn/printing-press-library install booking-experts --agent claude-code --agent codex
```

### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/booking-experts-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

Install the CLI binary first. The installer writes binaries to a per-user managed bin directory by default: `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows.

```bash
npx -y @mvanhorn/printing-press-library install booking-experts --cli-only
```

Then install the focused Hermes skill.

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-booking-experts --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-booking-experts --force
```

Restart the Hermes session or gateway if the newly installed skill is not visible immediately.

## Install for OpenClaw
Install both the CLI binary and the focused OpenClaw skill. The installer defaults binaries to a per-user bin directory (`$HOME/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows):

```bash
npx -y @mvanhorn/printing-press-library install booking-experts --agent openclaw
```

Restart the OpenClaw session or gateway if the newly installed skill is not visible immediately.

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/booking-experts-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `BOOKING_EXPERTS_API_KEY` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "booking-experts": {
      "command": "booking-experts-pp-mcp",
      "env": {
        "BOOKING_EXPERTS_API_KEY": "<your-key>"
      }
    }
  }
}
```

</details>

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your API key from your API provider's developer portal. The key typically looks like a long alphanumeric string.

```bash
export BOOKING_EXPERTS_API_KEY="<paste-your-key>"
```

You can also persist this in your config file at `~/.config/booking-experts-pp-cli/config.toml`.

### 3. Verify Setup

```bash
booking-experts-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
booking-experts-pp-cli administrations index
```

## Usage

Run `booking-experts-pp-cli --help` for the full command reference and flag list.

## Commands

### administrations

Manage administrations

- **`booking-experts-pp-cli administrations index`** - Returns all administrations accessible for the current subscription
- **`booking-experts-pp-cli administrations show`** - Returns an administration of the current organization

### age-groups

Manage age groups

- **`booking-experts-pp-cli age-groups index`** - Returns age_groups of the organization
- **`booking-experts-pp-cli age-groups show`** - Returns the age group for the given ID

### amenities

Manage amenities

- **`booking-experts-pp-cli amenities index`** - Returns amenities of the organization
- **`booking-experts-pp-cli amenities show`** - Returns the amenity for the given ID

### amenity-groups

Manage amenity groups

- **`booking-experts-pp-cli amenity-groups index`** - Returns amenity_groups of the organization
- **`booking-experts-pp-cli amenity-groups show`** - Returns the amenity group for the given ID

### app

Manage app

- **`booking-experts-pp-cli app availabilities-index`** - Returns availability & prices for up to 24 months in the future. The maximum search window per request is 120 days, but a custom start date range can be defined to fetch availability that is further in the future. When searching for single rentable type or package availability, the default search window is extended to 24 months. The maximum length of stay (LOS) that can be searched for is 30 days. The results can be filtered and sorted in various ways, see the documented parameters. Note that at least one channel must be associated with your app and you must have the availability|read scope to be able to use this endpoint.
- **`booking-experts-pp-cli app supported-payment-methods-index`** - Returns all supported payment methods

### availabilities

Manage availabilities

- **`booking-experts-pp-cli availabilities`** - Returns availability & prices for up to 24 months in the future. The maximum search window per request is 120 days, but a custom start date range can be defined to fetch availability that is further in the future. When searching for single rentable type or package availability, the default search window is extended to 24 months. The maximum length of stay (LOS) that can be searched for is 30 days. The results can be filtered and sorted in various ways, see the documented parameters. Note that at least one channel must be associated with your app and you must have the availability|read scope to be able to use this endpoint.

### bookings

Manage bookings

- **`booking-experts-pp-cli bookings index`** - Returns bookings that are part of the current organization. When using the channel::booking|read scope, only bookings of linked channels are returned.
- **`booking-experts-pp-cli bookings show`** - Returns a booking that is part of the current organization. When using the channel::booking|read scope, only bookings of linked channels are returned.

### brands

Manage brands

- **`booking-experts-pp-cli brands index`** - Returns Brands of the organization
- **`booking-experts-pp-cli brands show`** - Returns the Brand for the given ID

### channels

Manage channels of an administration

- **`booking-experts-pp-cli channels index`** - Returns all channels accessible for the current subscription
- **`booking-experts-pp-cli channels show`** - Returns a channel of the current subscription

### checkout-portal

Manage checkout portal

- **`booking-experts-pp-cli checkout-portal channel-bookings-index`** - Returns a checkout portal bookings of the current channel
- **`booking-experts-pp-cli checkout-portal channel-bookings-show`** - Returns a checkout portal booking of the current channel
- **`booking-experts-pp-cli checkout-portal channel-reservations-create`** - Create a reservation for the checkout portal
- **`booking-experts-pp-cli checkout-portal channel-reservations-destroy`** - Delete a checkout portal reservation

### contacts

Manage contacts

- **`booking-experts-pp-cli contacts index`** - Returns all contacts of the organization that opted in to receiving a newsletter
- **`booking-experts-pp-cli contacts search-first`** - Yields the first contact that matches the given email or phone number

### customer-login-requests

Manage customer login requests

- **`booking-experts-pp-cli customer-login-requests`** - Generate and send a login request for a Customer with the given email address for accessing the customer portal

### customers

Manage customers

- **`booking-experts-pp-cli customers index`** - Returns customers that are part of the current organization
- **`booking-experts-pp-cli customers show`** - Returns a customer that is part of the current organization
- **`booking-experts-pp-cli customers update`** - Update a customer that is part of the current organization

### domains

Manage domains

- **`booking-experts-pp-cli domains index`** - Returns Domains of the organization
- **`booking-experts-pp-cli domains show`** - Returns the Domains for the given ID

### labels

Manage labels

- **`booking-experts-pp-cli labels create`** - Create a new label
- **`booking-experts-pp-cli labels index`** - Returns labels of the organization
- **`booking-experts-pp-cli labels show`** - Returns the label for the given ID
- **`booking-experts-pp-cli labels update`** - Update a label

### organization

Manage organization

- **`booking-experts-pp-cli organization`** - Returns the current organization

### rentable-segments

Manage rentable segments

- **`booking-experts-pp-cli rentable-segments index`** - Returns RentableSegments of the organization
- **`booking-experts-pp-cli rentable-segments show`** - Returns the RentableSegment for the given ID

### reservations

Manage reservations

- **`booking-experts-pp-cli reservations index`** - Returns reservations that are part of the current organization. When using the channel::reservation|read scope, only reservations of linked channels are returned.
- **`booking-experts-pp-cli reservations show`** - Returns a reservation that is part of the current organization. When using the channel::reservation|read scope, only reservations of linked channels are returned.

### special-periods

Manage special periods

- **`booking-experts-pp-cli special-periods index`** - Returns Special Periods of the organization
- **`booking-experts-pp-cli special-periods show`** - Returns the Special Period for the given ID

### subdomains

Manage subdomains

- **`booking-experts-pp-cli subdomains index`** - Returns Subdomains of the organization
- **`booking-experts-pp-cli subdomains show`** - Returns the Subdomains for the given ID

### subscription

Manage subscription

- **`booking-experts-pp-cli subscription destroy`** - Destroy the subscription
- **`booking-experts-pp-cli subscription show`** - Returns the subscription of the current organization

### suppliers

Manage suppliers of an administration

- **`booking-experts-pp-cli suppliers destroy`** - Destroy a supplier.
- **`booking-experts-pp-cli suppliers index`** - Returns all suppliers accessible for the current subscription
- **`booking-experts-pp-cli suppliers show`** - Returns a supplier of the current subscription
- **`booking-experts-pp-cli suppliers update`** - Update a supplier.

### users

Manage users

- **`booking-experts-pp-cli users index`** - Returns users that are part of the current organization
- **`booking-experts-pp-cli users show`** - Returns a user that is part of the current organization


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
booking-experts-pp-cli administrations index

# JSON for scripting and agents
booking-experts-pp-cli administrations index --json

# Filter to specific fields
booking-experts-pp-cli administrations index --json --select id,name,status

# Dry run — show the request without sending
booking-experts-pp-cli administrations index --dry-run

# Agent mode — JSON + compact + no prompts in one flag
booking-experts-pp-cli administrations index --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries and `--ignore-missing` to delete retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Health Check

```bash
booking-experts-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/booking-experts-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `BOOKING_EXPERTS_API_KEY` | per_call | Yes | Set to your API credential. |

### agentcookie (optional)

If you use agentcookie to sync secrets across machines, this CLI auto-adopts agentcookie-managed credentials with no extra setup. When the daemon writes to this CLI's config, `booking-experts-pp-cli doctor` reports `agentcookie: detected` and `auth-status` labels the source as `agentcookie`. Skip this section if you don't use agentcookie - the CLI works the same as any other.

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `booking-experts-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $BOOKING_EXPERTS_API_KEY`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
