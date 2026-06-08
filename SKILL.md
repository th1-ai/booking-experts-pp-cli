---
name: pp-booking-experts
description: "Printing Press CLI for Booking Experts. This API is an interface for querying information from and enacting change inside a Booking Experts administration."
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - booking-experts-pp-cli
---

# Booking Experts — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `booking-experts-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer. It defaults binaries to `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows:
   ```bash
   npx -y @mvanhorn/printing-press-library install booking-experts --cli-only
   ```
2. Verify: `booking-experts-pp-cli --version`
3. Ensure the reported install directory is on `$PATH` for the agent/runtime that will invoke this skill.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the runtime cannot see the binary directory on `$PATH`. Do not proceed with skill commands until verification succeeds.

This API is an interface for querying information from and enacting change inside a Booking Experts administration.

## Command Reference

**administrations** — Manage administrations

- `booking-experts-pp-cli administrations index` — Returns all administrations accessible for the current subscription
- `booking-experts-pp-cli administrations show` — Returns an administration of the current organization

**age-groups** — Manage age groups

- `booking-experts-pp-cli age-groups index` — Returns age_groups of the organization
- `booking-experts-pp-cli age-groups show` — Returns the age group for the given ID

**amenities** — Manage amenities

- `booking-experts-pp-cli amenities index` — Returns amenities of the organization
- `booking-experts-pp-cli amenities show` — Returns the amenity for the given ID

**amenity-groups** — Manage amenity groups

- `booking-experts-pp-cli amenity-groups index` — Returns amenity_groups of the organization
- `booking-experts-pp-cli amenity-groups show` — Returns the amenity group for the given ID

**app** — Manage app

- `booking-experts-pp-cli app availabilities-index` — Returns availability & prices for up to 24 months in the future.
- `booking-experts-pp-cli app supported-payment-methods-index` — Returns all supported payment methods

**availabilities** — Manage availabilities

- `booking-experts-pp-cli availabilities` — Returns availability & prices for up to 24 months in the future.

**bookings** — Manage bookings

- `booking-experts-pp-cli bookings index` — Returns bookings that are part of the current organization.
- `booking-experts-pp-cli bookings show` — Returns a booking that is part of the current organization.

**brands** — Manage brands

- `booking-experts-pp-cli brands index` — Returns Brands of the organization
- `booking-experts-pp-cli brands show` — Returns the Brand for the given ID

**channels** — Manage channels of an administration

- `booking-experts-pp-cli channels index` — Returns all channels accessible for the current subscription
- `booking-experts-pp-cli channels show` — Returns a channel of the current subscription

**checkout-portal** — Manage checkout portal

- `booking-experts-pp-cli checkout-portal channel-bookings-index` — Returns a checkout portal bookings of the current channel
- `booking-experts-pp-cli checkout-portal channel-bookings-show` — Returns a checkout portal booking of the current channel
- `booking-experts-pp-cli checkout-portal channel-reservations-create` — Create a reservation for the checkout portal
- `booking-experts-pp-cli checkout-portal channel-reservations-destroy` — Delete a checkout portal reservation

**contacts** — Manage contacts

- `booking-experts-pp-cli contacts index` — Returns all contacts of the organization that opted in to receiving a newsletter
- `booking-experts-pp-cli contacts search-first` — Yields the first contact that matches the given email or phone number

**customer-login-requests** — Manage customer login requests

- `booking-experts-pp-cli customer-login-requests` — Generate and send a login request for a Customer with the given email address for accessing the customer portal

**customers** — Manage customers

- `booking-experts-pp-cli customers index` — Returns customers that are part of the current organization
- `booking-experts-pp-cli customers show` — Returns a customer that is part of the current organization
- `booking-experts-pp-cli customers update` — Update a customer that is part of the current organization

**domains** — Manage domains

- `booking-experts-pp-cli domains index` — Returns Domains of the organization
- `booking-experts-pp-cli domains show` — Returns the Domains for the given ID

**labels** — Manage labels

- `booking-experts-pp-cli labels create` — Create a new label
- `booking-experts-pp-cli labels index` — Returns labels of the organization
- `booking-experts-pp-cli labels show` — Returns the label for the given ID
- `booking-experts-pp-cli labels update` — Update a label

**organization** — Manage organization

- `booking-experts-pp-cli organization` — Returns the current organization

**rentable-segments** — Manage rentable segments

- `booking-experts-pp-cli rentable-segments index` — Returns RentableSegments of the organization
- `booking-experts-pp-cli rentable-segments show` — Returns the RentableSegment for the given ID

**reservations** — Manage reservations

- `booking-experts-pp-cli reservations index` — Returns reservations that are part of the current organization.
- `booking-experts-pp-cli reservations show` — Returns a reservation that is part of the current organization.

**special-periods** — Manage special periods

- `booking-experts-pp-cli special-periods index` — Returns Special Periods of the organization
- `booking-experts-pp-cli special-periods show` — Returns the Special Period for the given ID

**subdomains** — Manage subdomains

- `booking-experts-pp-cli subdomains index` — Returns Subdomains of the organization
- `booking-experts-pp-cli subdomains show` — Returns the Subdomains for the given ID

**subscription** — Manage subscription

- `booking-experts-pp-cli subscription destroy` — Destroy the subscription
- `booking-experts-pp-cli subscription show` — Returns the subscription of the current organization

**suppliers** — Manage suppliers of an administration

- `booking-experts-pp-cli suppliers destroy` — Destroy a supplier.
- `booking-experts-pp-cli suppliers index` — Returns all suppliers accessible for the current subscription
- `booking-experts-pp-cli suppliers show` — Returns a supplier of the current subscription
- `booking-experts-pp-cli suppliers update` — Update a supplier.

**users** — Manage users

- `booking-experts-pp-cli users index` — Returns users that are part of the current organization
- `booking-experts-pp-cli users show` — Returns a user that is part of the current organization


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
booking-experts-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup
Run `booking-experts-pp-cli auth setup` to print the URL and steps for getting a key (add `--launch` to open the URL). Then set:

```bash
export BOOKING_EXPERTS_API_KEY="<your-key>"
```

Or persist it in `~/.config/booking-experts-pp-cli/config.toml`.

Run `booking-experts-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  booking-experts-pp-cli administrations index --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Offline-friendly** — sync/search commands can use the local SQLite store when available
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success, and `--ignore-missing` only when a missing delete target should count as success

### Response envelope

Commands that read from the local store or the API wrap output in a provenance envelope:

```json
{
  "meta": {"source": "live" | "local", "synced_at": "...", "reason": "..."},
  "results": <data>
}
```

Parse `.results` for data and `.meta.source` to know whether it's live or local. A human-readable `N results (live)` summary is printed to stderr only when stdout is a terminal AND no machine-format flag (`--json`, `--csv`, `--compact`, `--quiet`, `--plain`, `--select`) is set — piped/agent consumers and explicit-format runs get pure JSON on stdout.

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
booking-experts-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
booking-experts-pp-cli feedback --stdin < notes.txt
booking-experts-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.local/share/booking-experts-pp-cli/feedback.jsonl`. They are never POSTed unless `BOOKING_EXPERTS_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `BOOKING_EXPERTS_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

Write what *surprised* you, not a bug report. Short, specific, one line: that is the part that compounds.

## Output Delivery

Every command accepts `--deliver <sink>`. The output goes to the named sink in addition to (or instead of) stdout, so agents can route command results without hand-piping. Three sinks are supported:

| Sink | Effect |
|------|--------|
| `stdout` | Default; write to stdout only |
| `file:<path>` | Atomically write output to `<path>` (tmp + rename) |
| `webhook:<url>` | POST the output body to the URL (`application/json` or `application/x-ndjson` when `--compact`) |

Unknown schemes are refused with a structured error naming the supported set. Webhook failures return non-zero and log the URL + HTTP status on stderr.

## Named Profiles

A profile is a saved set of flag values, reused across invocations. Use it when a scheduled agent calls the same command every run with the same configuration - HeyGen's "Beacon" pattern.

```
booking-experts-pp-cli profile save briefing --json
booking-experts-pp-cli --profile briefing administrations index
booking-experts-pp-cli profile list --json
booking-experts-pp-cli profile show briefing
booking-experts-pp-cli profile delete briefing --yes
```

Explicit flags always win over profile values; profile values win over defaults. `agent-context` lists all available profiles under `available_profiles` so introspecting agents discover them at runtime.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 2 | Usage error (wrong arguments) |
| 3 | Resource not found |
| 4 | Authentication required |
| 5 | API error (upstream issue) |
| 7 | Rate limited (wait and retry) |
| 10 | Config error |

## Argument Parsing

Parse `$ARGUMENTS`:

1. **Empty, `help`, or `--help`** → show `booking-experts-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add booking-experts-pp-mcp -- booking-experts-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which booking-experts-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   booking-experts-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `booking-experts-pp-cli <command> --help`.
