{ pkgs }: {
  deps = [
    pkgs.nodejs_22
    pkgs.nodePackages.npm
    pkgs.curl
    pkgs.wget
    pkgs.git
    pkgs.jq
    pkgs.python3
    pkgs.ffmpeg
    pkgs.zip
    pkgs.unzip
    pkgs.cron
    pkgs.bash
  ];
}
