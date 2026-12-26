# Tromi

[![CI](https://github.com/njaeggi/tromi/actions/workflows/ci.yml/badge.svg)](https://github.com/njaeggi/tromi/actions/workflows/ci.yml)
[![Latest release](https://img.shields.io/github/v/release/njaeggi/tromi)](https://github.com/njaeggi/tromi/releases)
[![License: MIT](https://img.shields.io/github/license/njaeggi/tromi)](LICENSE)

**T**extile & **R**esource **O**rganizer for **M**aterial **I**nventory

![Tromi dashboard](docs/screenshots/dashboard.png)

Tromi keeps track of the fabrics, ribbons, buttons and trims in your studio and the products you make from them. It shows what you have in stock, what it is worth and what you have used up. Stick a QR code on a fabric roll, scan it with your phone and deduct what you just cut.

## Features

- Materials: Manage fabrics, ribbons, buttons and trims with specifications and sourcing details.
- QR code deductions: Print QR code sheets for your materials. Scanning a code opens a mobile keypad to take the used quantity out of stock.
- Transaction log: Every deduction is logged with who made it.
- Dashboard: Material consumption per month and a breakdown per material for each month, for simpler accounting.
- Collections & products: Group products into collections, attach their bill of materials and get a calculated cost breakdown.
- Care labels: Export print ready care label PDFs with all the relevant information.

## Tech stack

- Ruby 4.0, Rails 8.1
- PostgreSQL 16
- Phlex 2.4
- Tailwind CSS 4.3
- Hotwire (Turbo 2.0, Stimulus 1.3)
- Prawn 2.5
- RSpec, FactoryBot, Capybara

## Hosting with Docker

Tromi ships as a Docker image on the GitHub Container Registry. The included `docker-compose.yml` runs the app, PostgreSQL and an nginx reverse proxy.

1. Download the compose file and the environment template:

   ```sh
   mkdir tromi && cd tromi
   curl -LO https://raw.githubusercontent.com/njaeggi/tromi/main/docker-compose.yml
   curl -L https://raw.githubusercontent.com/njaeggi/tromi/main/.env.example -o .env
   ```

2. Fill in `.env`:

   | Variable            | Description                                                   |
   | ------------------- | ------------------------------------------------------------- |
   | `TROMI_DOMAIN`      | Domain Tromi is reachable at                                  |
   | `LETSENCRYPT_EMAIL` | Email for certificate expiry notices                          |
   | `SECRET_KEY_BASE`   | Generate with `openssl rand -hex 64`                          |
   | `POSTGRES_PASSWORD` | Generate with `openssl rand -hex 32`                          |
   | `TROMI_VERSION`     | Optional image tag to run, e.g. `0.4.0`. Defaults to `latest` |
   | `SMTP_ADDRESS`      | Mail server for password reset emails  |
   | `SMTP_PORT`         | Optional, defaults to `587`                                   |
   | `SMTP_USERNAME`     | Username for the mail server                                  |
   | `SMTP_PASSWORD`     | Password for the mail server                                  |
   | `TROMI_MAILER_FROM` | Optional sender, defaults to `Tromi <noreply@TROMI_DOMAIN>`   |

3. Start everything:

   ```sh
   docker compose up -d
   ```

   The database is created and migrated on startup.

4. Create your first user:

   ```sh
   docker compose exec app bin/rails users:create
   ```

   You will be prompted for an email and a password. There is no sign up page for new users so adding more has to be done with the rake task.

### Emails

To be able to use the email features of Tromi, you have to connect it to a mail server. Set the `SMTP_*` variables in `.env` and restart with `docker compose up -d`. Without them Tromi still works, but no emails are sent.

### Updating

Set `TROMI_VERSION` in `.env` to the new version, then pull and restart. Pending migrations run automatically.

```sh
docker compose pull && docker compose up -d
```

Check the [changelog](CHANGELOG.md) before updating.

## Development

**Requirements**

- Ruby 4.0 (see [`.ruby-version`](.ruby-version))
- PostgreSQL 16+
- [libvips](https://www.libvips.org/) for image processing

**Setup**

```sh
bin/setup --skip-server
bin/rails db:seed
bin/dev
```

The seeded development test user is `test@tromi.local` with the password `password123456789`.

## License

Tromi is released under the [MIT License](LICENSE).
