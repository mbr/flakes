# Flake template from: https://github.com/mbr/flakes

{
  description = "A collection of flake templates";

  outputs =
    { self }:
    {
      templates.rust = {
        path = ./rust;
        description = "A Rust project";
        welcomeText = ''
          # Rust project

          Uses Fenix to provide Rust, self-contained flake.

          ## Next steps (recommended)

          * Restore script permissions with `chmod +x ./*.sh`.
          * Edit `Cargo.toml`
          * Add native build dependencies to `flake.nix` (if any)
          * (potentially) Change the pinned NixOS version, also in `flake.nix`.

          ## Development

          `nix develop` to enter a dev shell

          ## Building the derivation

          * `nix build` to build the derivation, `result/bin/..` will contain your binary
        '';
      };
      templates.problem-bench = {
        path = ./problem-bench;
        description = "A Rust benchmarking problem workspace";
        welcomeText = ''
          # Rust problem benchmarking workspace

          Provides reference and candidate binaries plus correctness, benchmarking, and profiling tools.

          ## Next steps

          * Edit `Cargo.toml` and replace the sample binaries.
          * Adapt `src/bin/generate-test-data.rs` and `expected-results.txt`.
          * Run `cargo run --release --bin generate-test-data` to create workloads.
          * Run `./test.sh target/release/wip` and `./bench.sh wip`.

          See `README.md` for the complete workflow.
        '';
      };
      templates.python = {
        path = ./python;
        description = "A Python application";
        welcomeText = ''
          # Python application

          Uses nix-managed Python dependencies for a Python application.

          ## Next steps (recommended)

          * Rename `src/myproject`
          * Edit `name` and scripts section in `pyproject.toml`
          * Add additional dependencies to `flake.nix` (if any)
          * (potentially) Change the pinned NixOS version, also in `flake.nix`.

          ## Development

          `nix develop` to enter a dev shell

          ## Building the derivation

          * `nix build` to build the derivation, `result/bin/..` will contain your binary
          * Alternatively `nix build '#docker'` will build a docker image (load it with `podman/docker load -i result`)
        '';
      };
      templates.python-library = {
        path = ./python-library;
        description = "A Python library with tests, documentation, and publishing tools";
        welcomeText = ''
          # Python library

          Uses Nix for packaging, tests, documentation, and formatting.

          ## Next steps (recommended)

          * Rename `myproject/` and update the import check, tests, and docs.
          * Edit package metadata in `pyproject.toml`.
          * Restore script permissions with `chmod +x publish.sh`.

          ## Development

          `nix develop` to enter a dev shell

          * `pytest` to run tests
          * `nix fmt` to format; `nix flake check -L` to validate

          ## Building the derivation

          * `nix build` to build the library and documentation

          ## Publishing

          Add README, author, and license metadata and configure Twine credentials.
          Run `./publish.sh` in the dev shell to check and upload to PyPI.
        '';
      };
      templates.elm = {
        path = ./elm;
        description = "An Elm project";
        welcomeText = ''
          # Elm project

          Uses stock Elm along with `tailwindcss`.

          ## Next steps (recommended)

          * Restore script permissions with `chmod +x ./*.sh`.
          * Edit `flake.nix`, at minimum set the package name.
          * Add native build dependencies (if any)
          * (potentially) Change the pinned NixOS version, also in `flake.nix`.

          ## Development

          See `DEVELOPMENT.md` for details.
        '';
      };
      templates.preem = {
        path = ./preem;
        description = "A PREEM full-stack web application";
        welcomeText = ''
          # PREEM web application

          PREEM combines PostgreSQL, Rust, Elm, and environment management powered by Nix, with Axum and Tailwind CSS.

          ## Initial setup

          * Set `package.name` in `backend/Cargo.toml`; packages, services, paths, and tests derive their names from it.
          * Update the package descriptions and frontend document title.
          * Run `direnv allow` to load the Nix development environment.
          * Run `just build` to build the application and refresh `backend/Cargo.lock`.

          See `DEVELOPMENT.md` for development, validation, and deployment operations.
        '';
      };

      templates.default = self.templates.rust;
    };
}
