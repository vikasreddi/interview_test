# Interview

Rails 8 application using MySQL and Sidekiq.

## Development

Install dependencies and prepare the database:

```sh
bin/setup --skip-server
```

Run Redis locally, then start the Rails server:

```sh
redis-server
bin/dev
```

Start the Sidekiq worker in a separate terminal:

```sh
bin/jobs
```

Sidekiq uses `REDIS_URL` when present and otherwise defaults to
`redis://localhost:6379/0`.

The Sidekiq dashboard is mounted in development at `/sidekiq`.

To verify the worker locally, enqueue the smoke job from a Rails console:

```sh
bin/rails console
SidekiqSmokeJob.perform_later("local check")
```

Watch the `bin/jobs` terminal for the log entry and confirm the job appears in
the dashboard.

## Production Jobs

Kamal is configured with a `job` role that runs `bin/jobs`. Set `REDIS_URL` to
the production Redis endpoint and optionally set `SIDEKIQ_CONCURRENCY` to tune
worker concurrency.

## Test

```sh
bin/rails test
```

## API

The app exposes JSON APIs under `/api/v1`.

```sh
GET    /api/v1/companies
POST   /api/v1/companies
GET    /api/v1/companies/:company_id/employees
POST   /api/v1/companies/:company_id/employees
PATCH  /api/v1/companies/:company_id/employees/:id
DELETE /api/v1/companies/:company_id/employees/:id
```

Employees are tenant-scoped through their company route. Optional employee
filters: `status` and `department`.
