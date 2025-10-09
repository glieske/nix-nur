{ lib, stdenv, fetchurl }:

let
  version = "1.6.12";
  pname = "gossm";
  srcs = {
    x86_64-linux = fetchurl {
      url = "https://github.com/glieske/gossm/releases/download/v${version}/gossm_${version}_linux_amd64.tar.gz";
      sha256 = "1npj0m3m44qxhdxaqhw6qwfrvw7143za9wv962zbgfcn3cd4082b";
    };
    aarch64-linux = fetchurl {
      url = "https://github.com/glieske/gossm/releases/download/v${version}/gossm_${version}_linux_arm64.tar.gz";
      sha256 = "1zyg8b13anl4vx5sywpm00613p6a0m1lvd605f4fic264xrrw0qk";
    };
    x86_64-darwin = fetchurl {
      url = "https://github.com/glieske/gossm/releases/download/v${version}/gossm_${version}_darwin_amd64.tar.gz";
      sha256 = "01gc8q9rsdx5w675s4j3hhpwy1gq2rknh5sjcxcpwk4lkdm2p7ap";
    };
    aarch64-darwin = fetchurl {
      url = "https://github.com/glieske/gossm/releases/download/v${version}/gossm_${version}_darwin_arm64.tar.gz";
      sha256 = "1gi2bsfgvwlmx71q4wy57cnfykndnx6ip0wiyk0d5v6l82qkjw7i";
    };
  };
in
stdenv.mkDerivation rec {
  inherit pname version;
  src = srcs.${stdenv.hostPlatform.system};

  unpackPhase = ''
    tar xvf $src
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp gossm $out/bin/
  '';

  meta = with lib; {
    description = "Interactive CLI for AWS SSM Session Manager (prebuilt by GoReleaser)";
    homepage = "https://github.com/glieske/gossm";
    license = licenses.mit;
    maintainers = with maintainers; [ glieske ];
    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
  };
}
