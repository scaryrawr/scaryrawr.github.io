# Fedora development environment

Open the repository with **Dev Containers: Reopen in Container**. The Fedora 45
image uses the `vscode` user, with Fedora-compatible SSH and Rex features.
The Dockerfile compiles the exact Ruby release in `.ruby-version` using a pinned
`ruby-build` release, installs the Bundler version in `Gemfile.lock`, and includes
native gem build tools. Git and GitHub CLI come from the base image.
Ruby is installed in `/opt/ruby` and added to `PATH`; no rbenv shims or Nix
environment is needed.

Container creation installs the gems from `Gemfile.lock` into `vendor/bundle`
with frozen dependency resolution. Start the blog with:

```bash
bundle exec jekyll serve --host 0.0.0.0 --livereload
```

Port 4000 is forwarded to the host. Run the existing checks with:

```bash
ruby .scripts/lint-markdown
bundle exec jekyll build
```

## Updating the environment

Change `.ruby-version` to update Ruby for both the container and CI.
Update `RUBY_BUILD_VERSION` in the Dockerfile when a newer ruby-build is needed.
Rebuild the container after changing either version or the Bundler version in
`Gemfile.lock`.

The base image supports ARM64 and x86-64 Linux. Ruby is built during image
creation, not every time the container starts. Gem versions remain managed by
Bundler using the existing lock file.
