{
  description = "Duplo - Duplicate source code block finder (with Erlang support)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    duplo-src = {
      url = "github:mrrubinos/Duplo";
      flake = false;
    };
    nlohmann-json-src = {
      url = "github:nlohmann/json/v3.11.3";
      flake = false;
    };
    thread-pool-src = {
      url = "github:bshoshany/thread-pool/v5.0.0";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, duplo-src, nlohmann-json-src, thread-pool-src }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        duplo = pkgs.stdenv.mkDerivation {
          pname = "duplo";
          version = duplo-src.shortRev or duplo-src.lastModifiedDate or "unstable";

          src = duplo-src;

          nativeBuildInputs = with pkgs; [
            cmake
            ninja
          ];

          cmakeFlags = [
            "-DCMAKE_BUILD_TYPE=Release"
            "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
            "-DFETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON=${nlohmann-json-src}"
            "-DFETCHCONTENT_SOURCE_DIR_THREAD_POOL=${thread-pool-src}"
          ];

          installPhase = ''
            runHook preInstall
            install -Dm755 duplo $out/bin/duplo
            runHook postInstall
          '';

          meta = with pkgs.lib; {
            description = "Fast duplicate source code block finder with Erlang support";
            homepage = "https://github.com/mrrubinos/Duplo";
            license = licenses.gpl2Plus;
            mainProgram = "duplo";
            platforms = platforms.unix;
          };
        };

      in
      {
        packages.default = duplo;

        devShells.default = pkgs.mkShell {
          inputsFrom = [ duplo ];

          packages = with pkgs; [
            clang-tools
          ] ++ lib.optionals stdenv.isLinux [
            gdb
            valgrind
          ];
        };
      });
}
