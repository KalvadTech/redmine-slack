# Changelog

## Unreleased

- Redmine 7.0 compatibility (Rails 8.1, Minitest 6). Tests now stub via Mocha
  instead of Minitest's removed `minitest/mock`. Plugin code and migrations
  unchanged; requires_redmine floor stays at 6.1.0.

## 0.2.0

Breaking. Configuration model rewritten. Minimum Redmine bumped to 6.1.

- Minimum Redmine version raised from 6.0.0 to 6.1.0. Test harness
  (`Dockerfile`, `docker-compose.yml`) targets `redmine:6.1`.
- Removed the global `Administration -> Plugins -> Configure` page entirely.
  All configuration now lives on each project's `Settings -> Slack` tab.
- Per-project schema simplified: tri-state inherit / on / off booleans
  replaced with plain booleans. Defaults: issue created/updated/closed and
  news on; wiki off; private issues/notes off.
- Dropped parent-project cascade. Each project is independent.
- Dropped `@login` to `<@SLACKID>` auto-mention conversion. Users can still
  type Slack-native syntax in notes (`<@U0123ABC>`).
- Dropped configurable `verify_ssl`, `connect_timeout`, `read_timeout`.
  Hardcoded: SSL verified, 3 second open / read timeout.
- Per-project `username` and `icon` now stored on the project setting row.
- Migration `002_recreate_kalvad_slack_settings` drops the old table and
  creates a new one. Existing per-project settings, if any, will be lost.
  Re-enter them on each project's `Settings -> Slack` tab.

## 0.1.0

- Initial release.
- Slack incoming-webhook notifications for Redmine 6.x.
- Events: issue created, updated, closed, wiki page created or updated, news.
- Global settings, per-project tab with tri-state inheritance, parent project
  cascade.
- Optional `@login` to Slack member ID conversion via a user custom field.
- Keyword-based auto-mention tokens (e.g. `@channel`, `@here`).
- Fire-and-forget Net::HTTP delivery with configurable timeouts.
- English and French locales.
