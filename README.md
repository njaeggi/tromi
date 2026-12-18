# Tromi

Tromi (**T**extile & **R**esource **O**rganizer for **M**aterial **I**nventory) is a small app for keeping track of sewing materials and the products you make from them. It tells you what you have in stock, what it's worth, and what you've used up. Stick a QR code on a fabric roll, scan it with your phone, and deduct what you just cut.

## What it can do

- Materials: Manage fabrics, ribbons, buttons and trims
- Collections: Group products into collections
- Products: Create products, link materials and get calculated product cost breakdowns
- Deductions: Take used material out of stock, every deduction gets logged, monthly breakdowns of material value used for simpler accounting
- QR codes: Print QR codes for materials, stick them to the fabric rolls for quick deduction
- Care labels: Export a care label for any product

## Tech stack

- Ruby 3.4 / Rails 8.1
- PostgreSQL
- [Phlex](https://www.phlex.fun/) for views, Tailwind CSS for styling
- RSpec + FactoryBot for tests

## Running it locally

You need:

- Ruby 3.4
- PostgreSQL running locally

Then:

```sh
bin/setup
```

This installs the gems, creates and migrates the database, and starts the dev server. If you only want to start the server later, run `bin/dev`.

To get some sample data, seed the database:

```sh
bin/rails db:seed
```

The seeds also create a test user you can log in with:

- Email: `test@tromi.local`
- Password: `password123456789`

## Creating users

Users are created from the command line for now. Use this to create the first user after deploying:

```sh
bin/rails users:create
```

You will be prompted for the email and the password. For non-interactive environments (e.g. Docker, CI), pass the values via `EMAIL` and `PASSWORD`:

```sh
bin/rails users:create EMAIL=test@example.com PASSWORD=somesecurepassword
```

## License

Tromi is released under the [MIT License](LICENSE).
