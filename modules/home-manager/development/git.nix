{ ... }: {

  programs.git = {
    enable = true;
    settings = {
      user.name = "KubikNoLego";
      user.email = "originallikitun@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = false;
      core.editor = "nvim";

      color.ui = "auto";

      alias = {
        s = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --oneline --graph --decorate";
      };
    };
  };
}