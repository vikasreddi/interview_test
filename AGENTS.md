# Repository Guidelines

## Project Structure & Module Organization

This is a Rails 8 application using MySQL and Sidekiq. Application code lives in `app/`: models in `app/models`, controllers in `app/controllers`, jobs in `app/jobs`, mailers in `app/mailers`, views in `app/views`, Stimulus/importmap JavaScript in `app/javascript`, and stylesheets in `app/assets/stylesheets`.

Tests live in `test/`, with shared setup in `test/test_helper.rb` and system setup in `test/application_system_test_case.rb`. Configuration lives under `config/`; schema and seed files are in `db/`. Static public files are in `public/`; runtime files in `tmp/`, `log/`, and `storage/` are not source.

## Build, Test, and Development Commands

- `bin/setup --skip-server`: install gems and prepare the local database.
- `redis-server`: start Redis for Sidekiq unless `REDIS_URL` points elsewhere.
- `bin/dev`: start the Rails development server.
- `bin/jobs`: start the Sidekiq worker process.
- `bin/rails test`: run the Minitest suite.
- `bin/rubocop`: run Ruby style checks using Rails Omakase defaults.
- `bin/brakeman`: run static security analysis.

Use `bin/rails db:prepare` after database changes and `bin/rails db:seed` when seed data is required.

## Coding Style & Naming Conventions

Follow Rails conventions and RuboCop Rails Omakase. Use two-space indentation for Ruby, ERB, YAML, CSS, and JavaScript. Name Ruby files in `snake_case.rb`; constants, models, jobs, and mailers use `CamelCase`. Keep controllers thin, put persistence behavior in models, and move asynchronous work into jobs.

Prefer Rails helpers and framework APIs over custom plumbing. Keep configuration in `config/` and avoid committing secrets; use credentials or environment variables.

## Testing Guidelines

Use Rails Minitest. Name test files with the `_test.rb` suffix, for example `test/models/user_test.rb` or `test/controllers/sessions_controller_test.rb`. Add or update tests for model validations, controller behavior, jobs, and user-facing flows. Run `bin/rails test` before opening a pull request; add system tests when behavior depends on browser interaction.

## Commit & Pull Request Guidelines

This repository has no existing commit history yet, so use concise imperative commit messages such as `Add sidekiq health check` or `Fix account validation`. Keep commits focused.

Pull requests should include a short summary, test results, linked issues when applicable, and screenshots for visible UI changes. Mention database migrations, new environment variables, queue changes, or operational steps explicitly.

## Agent-Specific Instructions

Before editing, inspect nearby Rails patterns and preserve generated structure. Do not remove `.keep` files unless replacing them with tracked content. Avoid touching encrypted credentials unless the task explicitly requires it.
