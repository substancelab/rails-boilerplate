# AGENTS.md

Generic guidelines for Substance Lab Rails projects. Project-specific files may add to or override these.

## Workflow

- After every change, run the project's linter and test suite and make sure both pass.
- After changing ERB templates, run `rake herb:format` and `rake herb:lint` where Herb is set up.
- Never delete data from the development database while working. Deletions in generated code are fine.
- Don't add npm packages without discussing it first.

## Ruby style

The project's linter config is the source of truth. Beyond that, follow these house rules:

- Use hash rockets everywhere, including in documentation: `{:key => value}`, `has_many :users, :dependent => :destroy`.
- Don't put spaces inside hash braces: `{:key => value}`, not `{ :key => value }`.
- Use double-quoted strings.
- Add `# frozen_string_literal: true` to the top of every Ruby file.
- Use trailing commas in multiline arrays, hashes and argument lists.
- Prefer keyword arguments for application-defined methods that take more than one argument.
- Prefer readable, searchable method names over shorthands: `translate`, not `t`.
- Write comments on models and methods as prose describing behaviour, e.g. "Returns true if +self+ is active…".

### Sorting

- Sort methods alphabetically.
- When order doesn't matter, sort hash keys, array items, keyword arguments and HTML attributes alphabetically.
- Order controller actions alphabetically: create, destroy, edit, index, new, show, update.
- Keep locale files sorted alphabetically by key.

## Rails

- Keep business logic out of controllers and views. Put it in models or service objects.
- Prefer dynamic finders: `find_by_slug(slug)` over `find_by(:slug => slug)`.
- Generate migrations with `rails generate migration`; don't write them by hand. Prefer `change` over `up`/`down`. For irreversible migrations, use `up`/`down` and raise `ActiveRecord::IrreversibleMigration` in `down`.

## Views and frontend

- Use ERB templates.
- Use [flowbite-components](https://flowbite-components.substancelab.com/) for UI. If no suitable component exists, use styling from [Flowbite](https://flowbite.com/docs/components/).
- Put local ViewComponents under a `UI` namespace, without a `Component` suffix: `UI::Logo`, not `LogoComponent`.
- Use Hotwire (Turbo + Stimulus) rather than SPAs, and keep JavaScript thin.
- Put all user-facing text in locale files under `config/locales`; never hardcode copy.

## Testing

- Use RSpec + FactoryBot.
- Prefer `build_stubbed` over `build`/`create` where possible.

## Commit messages

- Separate subject from body with a blank line.
- Limit the subject line to 50 characters.
- Capitalize the subject line.
- Do not end the subject line with a period.
- Use the imperative mood in the subject line.
- Wrap the body at 72 characters.
- Use the body to explain what and why vs. how.
