{ pkgs, ...}:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        position = "auto";
      };

      display = {
        separator = ": ";
      };

      modules = [
	      "title"
	      "separator"
	      "os"
	      "uptime"
	      "wm"
	      "memory"
	      "swap"
      ];
    };
  };
}
