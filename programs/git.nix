{ config, pkgs, ...};

{
  programs.git = {
    enable = true;
    userName  = "kate";
    userEmail = "kate@juke.fr";
	extraConfig = { 
	  core = { 
	    editor = "nvim"; 
	  };
	  pull = {
	    rebase = false; 
	  }; 
	};
  };
}
