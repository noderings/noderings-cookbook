# Agent instructions

The noderings Chef cookbook: custom resources for NodeRings virtual machines, SSH keys,
DNS and firewall rulesets, on a JSON API client written with the Ruby standard library only.

## Commands

Cinc or Chef Workstation (major 26: Cookstyle 9.0.0, RuboCop 1.90.0) supplies Ruby, rake,
cookstyle and rspec. `make` only wraps the Rakefile through `cinc exec` / `chef exec`.

| Task | Command |
| --- | --- |
| Full check (Cookstyle, yamllint, markdownlint, ChefSpec; what CI runs) | `make check` |
| Lint only | `make lint` |
| Lint one file | `cookstyle resources/vm.rb` |
| Auto-correct style | `make fmt` |
| One spec file | `cinc exec rspec spec/unit/resources/vm_spec.rb` |
| Enable the pre-push hook | `make hooks` |

Run `make check` before you finish; it must pass. The unit tests use the in-memory API
in `spec/support/fake_noderings.rb` and need no token. See `TESTING.md` for the live suites.

## Shared API client

`libraries/` is the source of the NodeRings API client that is copied into
knife-noderings, kitchen-noderings, puppet-noderings and vagrant-noderings. Keep it free
of gems and of Chef-only calls, and expect a change here to be copied to those repositories.
Nothing in this repository is generated.

## Rules

* Never silence a check (nolint, eslint-disable, noqa, type: ignore, `as any`,
  rubocop:disable) to get green. Fix the cause. A suppression needs the specific rule
  name and a reason, for example
  `# rubocop:disable Chef/Modernize/FoodcriticComments -- kept for the Supermarket page`.
  Unused and unclosed disables fail the lint. The same rule applies to
  `yamllint disable` and `markdownlint-disable` comments.
* Do not edit `.rubocop.yml`, `.yamllint` or `.markdownlint-cli2.yaml` to hide a finding.
* Conventional Commits; see `CONTRIBUTING.md`.
