# dogfood-ruby

Intentionally vulnerable Ruby / bundler (Rack) app for exercising Deptex's
Aegis task agent on a Ruby project. Do not deploy.

- Pinned-vulnerable gems in `Gemfile` / `Gemfile.lock` (rack 2.0.6, json 2.2.0 — both have published CVEs).
- Shell command injection in `/ping`.
