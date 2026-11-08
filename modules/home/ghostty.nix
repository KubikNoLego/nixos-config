{pkgs, ...}:

{
    programs.ghostty = {
        enable = true;
        
        settings = {
            theme = "noctalia";
            font-size = 12;
            font-family = "JetBrainsMono Nerd Font";

            window-padding-x = 14;
            window-padding-y = 12;

            shell-integration = "fish";
            mouse-hide-while-typing = true;

            background-opacity = 0.7;
            background-opacity-cells = true;
        };
    };
}
