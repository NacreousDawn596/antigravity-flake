{
  description = "Antigravity IDE (unofficial Nix flake package)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = f:
      nixpkgs.lib.genAttrs systems
        (system: f (import nixpkgs { inherit system; }));

    version = "1.20.5";
    url = "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.20.5-5474622945755136/linux-x64/Antigravity.tar.gz";
    sha256 = "5b87664f454da487b8dee87aaf5e3361d9ba79b947770b798bd0fa874a9827e5";

  in {

    packages = forAllSystems (pkgs:
      let
        antigravityPkg = pkgs.stdenv.mkDerivation {
          pname = "antigravity";
          inherit version;

          src = pkgs.fetchurl { inherit url sha256; };

          nativeBuildInputs = [
            pkgs.autoPatchelfHook
            pkgs.makeWrapper
          ];

          buildInputs = with pkgs; [
            glib gtk3 nss nspr
            libdrm mesa

            libx11 libxcursor libxrandr
            libxcomposite libxdamage libxext
            libxfixes libxcb libxkbfile

            alsa-lib at-spi2-atk at-spi2-core
            cups dbus libxkbcommon

            webkitgtk_4_1
            libsoup_3
            libsecret
          ];

          unpackPhase = ''
            tar -xzf $src
          '';

          installPhase = ''
            mkdir -p $out/opt
            cp -r Antigravity $out/opt/antigravity

            chmod +x $out/opt/antigravity/antigravity || true
            chmod +x $out/opt/antigravity/chrome-sandbox || true

            mkdir -p $out/bin
            makeWrapper $out/opt/antigravity/antigravity \
              $out/bin/antigravity \
              --chdir $out/opt/antigravity \
              --add-flags "--password-store=basic"

            mkdir -p $out/share/applications
            cat > $out/share/applications/antigravity.desktop <<EOF
            [Desktop Entry]
            Name=Antigravity
            Exec=antigravity
            Type=Application
            Categories=Development;IDE;
            StartupNotify=true
            EOF
          '';

          meta = with pkgs.lib; {
            description = "Antigravity IDE packaged from upstream tarball";
            homepage = "https://antigravity.google";
            license = licenses.unfree;
            platforms = platforms.linux;
            mainProgram = "antigravity";
          };
        };
      in {
        antigravity = antigravityPkg;
        default = antigravityPkg;
      });

    apps = forAllSystems (pkgs: {
      default = {
        type = "app";
        program = "${self.packages.${pkgs.system}.antigravity}/bin/antigravity";
      };
    });

  };
}
