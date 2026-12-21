{
  flake.modules.homeManager.kitty = {pkgs, ...}: {
    programs.kitty = {
      enable = true;
      themeFile = "Nord";
      font = {
        package = pkgs.cascadia-code;
        name = "Cascadia Code";
        size = 10;
      };
      settings = {
        enable_audio_bell = true;
        visual_bell_duration = 0.1;
        disable_ligatures = "never";
        font_features = "Cascadia-Mono +onum +zero";
        enabled_layouts = "splits";
        cursor_shape = "block";
        background_opacity = 0.7;
        tab_bar_style = "powerline";
        mouse_hide_wait = 1.0;
        detect_urls = true;
        scrollback_lines = "100000";
        kitty_mod = "ctrl+shift";
      };
      keybindings = let
        prefix = "kitty_mod+space";
      in {
        "${prefix}>space" = "command_palette";
        "${prefix}>:" = "kitty_shell overlay";
        "${prefix}>u" = "kitten unicode_input";
        "alt+c" = "copy_to_clipboard";
        "alt+v" = "paste_from_clipboard";
        "${prefix}>s>c" = "show_scrollback";
        "${prefix}>s>t" = "scroll_line_down";
        "${prefix}>s>s" = "scroll_line_up";
        "${prefix}>s>end" = "scroll_end";
        "${prefix}>s>home" = "scroll_home";
        "${prefix}>s>page_down" = "scroll_page_down";
        "${prefix}>s>page_up" = "scroll_page_up";
        "${prefix}>enter" = "new_window";
        "${prefix}>w>d" = "close_window";
        "${prefix}>w>o" = "next_window";
        "${prefix}>w>shift+o" = "previous_window";
        "${prefix}>w>-" = "launch --location=hsplit";
        "${prefix}>w>/" = "launch --location=vsplit";
        "${prefix}>w>c" = "neighboring_window left";
        "${prefix}>w>t" = "neighboring_window down";
        "${prefix}>w>s" = "neighboring_window up";
        "${prefix}>w>r" = "neighboring_window right";
        "${prefix}>w>shift+c" = "move_window left";
        "${prefix}>w>shift+t" = "move_window down";
        "${prefix}>w>shift+s" = "move_window up";
        "${prefix}>w>shift+r" = "move_window right";
        "${prefix}>w>." = "start_resizing_window";
        "${prefix}>w>1" = "first_window";
        "${prefix}>w>2" = "second_window";
        "${prefix}>w>3" = "third_window";
        "${prefix}>w>4" = "fourth_window";
        "${prefix}>w>5" = "fifth_window";
        "${prefix}>w>6" = "sixth_window";
        "${prefix}>w>7" = "seventh_window";
        "${prefix}>w>8" = "eighth_window";
        "${prefix}>w>9" = "ninth_window";
        "${prefix}>w>0" = "tenth_window";
        "${prefix}>tab>n" = "next_tab";
        "${prefix}>tab>p" = "previous_tab";
        "${prefix}>tab>c" = "new_tab";
        "${prefix}>tab>q" = "close_tab";
        "${prefix}>tab>shift+n" = "move_tab_backward";
        "${prefix}>tab>shift+p" = "move_tab_forward";
        "${prefix}>tab>tab" = "set_tab_title";
        "${prefix}>f>equal" = "change_font_size all 0";
        "${prefix}>f>c" = "change_font_size all +1.0";
        "${prefix}>f>t" = "change_font_size all +5.0";
        "${prefix}>f>s" = "change_font_size all -5.0";
        "${prefix}>f>r" = "change_font_size all -1.0";
        "${prefix}>h>u" = "open_url_with_hints";
        "${prefix}>h>h" = "kitten hints";
        "${prefix}>h>p" = "kitten hints --type path --program -";
        "${prefix}>h>shift+p" = "kitten hints --type path";
        "${prefix}>h>l" = "kitten hints --type line --program -";
        "${prefix}>h>w" = "kitten hints --type word --program -";
        "${prefix}>h>shift+h" = "kitten hints --type hash --program -";
        "${prefix}>h>n" = "kitten hints --type linenum";
        "${prefix}>h>y" = "kitten hints --type hyperlink";
      };
    };
  };
}
