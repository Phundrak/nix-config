import type { DefaultTheme } from "vitepress";
const modules = {
  text: 'Modules Collections',
  items: [
    { text: 'Boot', link: '/boot/' },
    { text: 'Desktop', link: '/desktop/' },
    { text: 'Development Tools', link: '/dev/' },
    { text: 'Hardware', link: '/hardware/' },
    { text: 'Languages', link: '/i18n/' },
    { text: 'Network', link: '/network/' },
    { text: 'Packages', link: '/packages/' },
    { text: 'Security', link: '/security/' },
    { text: 'Services', link: '/services/' },
    { text: 'Shells', link: '/shell/' },
    { text: 'Users', link: '/users/' },
    { text: 'Common Lib', link: '/lib/' },
  ]
};

export const sidebar: DefaultTheme.Sidebar = {
  '/': [
    { text: 'Index', link: '/' },
    { text: 'Flake Files Setup', link: '/inputs' },
    { text: 'Nix Configuration', link: '/nix-config' },
    { text: 'Misc NixOS Configurations', link: '/misc' },
    { text: 'Hosts Configurations', link: '/hosts/' },
    { text: 'Users', link: '/users/' },
    { text: 'Home Configurations', link: '/home' },
    modules,
  ],
  '/boot/': [
    { text: 'Boot', link: '/boot/' },
    { text: 'Kernel Configuration', link: '/boot/kernel' },
    { text: 'Kernel Hardening', link: '/boot/hardened' },
    { text: 'Bootloaders and Filesystems', link: '/boot/loader' },
    { text: 'ZFS Support', link: '/boot/zfs' },
    { text: 'Plymouth', link: '/boot/plymouth' },
    { text: 'Noctalia Greeter', link: '/boot/noctalia-greeter' },
    modules
  ],
  '/desktop/': [
    { text: 'Desktop Modules', link: '/desktop/' },
    { text: 'Droidloom', link: '/desktop/droidloom' },
    { text: 'Firefox', link: '/desktop/firefox' },
    { text: 'System Fonts', link: '/desktop/fonts' },
    { text: 'GNOME', link: '/desktop/gnome' },
    { text: 'KDE Connect', link: '/desktop/kdeconnect' },
    { text: 'Kitty', link: '/desktop/kitty' },
    { text: 'Luciole File Manager', link: '/desktop/luciole' },
    { text: 'Noctalia Shell', link: '/desktop/noctalia' },
    { text: 'OBS Studio', link: '/desktop/obs' },
    { text: 'Rofi', link: '/desktop/rofi' },
    { text: 'Spotify', link: '/desktop/spotify' },
    { text: 'Sway', link: '/desktop/sway' },
    { text: 'Theme', link: '/desktop/theme' },
    { text: 'Waydroid', link: '/desktop/waydroid' },
    { text: 'wl-kbptr', link: '/desktop/wl-kbptr' },
    { text: 'wlr-which-key', link: '/desktop/wlr-which-key' },
    { text: 'WlSunset', link: '/desktop/wlsunset' },
    { text: 'X Server', link: '/desktop/xserver' },
    modules
  ],
  '/dev/ai/': [
    { text: 'AI Tools', link: '/dev/ai/' },
    { text: 'Claude', link: '/dev/ai/claude' },
    { text: 'Ollama', link: '/dev/ai/ollama' },
    { text: 'OpenCode', link: '/dev/ai/opencode' },
    modules,
  ],
  '/dev/emacs/': [
    { text: 'Emacs', link: '/dev/emacs/' },
    { text: 'Basic Config', link: '/dev/emacs/basic-config' },
    { text: 'Custom Elisp', link: '/dev/emacs/custom-elisp' },
    { text: 'Package Managers', link: '/dev/emacs/package-manager' },
    { text: 'Keybind Managers', link: '/dev/emacs/keybinding-managers' },
    { text: 'Autocompletion', link: '/dev/emacs/packages/autocompletion' },
    { text: 'Applications', link: '/dev/emacs/packages/applications' },
    { text: 'Editing', link: '/dev/emacs/packages/editing' },
    { text: 'Built-in', link: '/dev/emacs/packages/emacs-builtin' },
    { text: 'Making My Life Easier', link: '/dev/emacs/packages/helpful' },
    { text: 'LaTeX', link: '/dev/emacs/packages/latex' },
    { text: 'Org Mode', link: '/dev/emacs/packages/org' },
    { text: 'Programming', link: '/dev/emacs/packages/programming' },
    { text: 'Visual Config', link: '/dev/emacs/packages/visual-config' },
    { text: 'Misc', link: '/dev/emacs/packages/misc' },
    { text: 'Keybindings', link: '/dev/emacs/keybindings' },
    modules
  ],
  '/dev/vcs/': [
    { text: 'Version Control', link: '/dev/vcs/' },
    { text: 'Git', link: '/dev/vcs/git' },
    { text: 'Jujutsu', link: '/dev/vcs/jujutsu' },
    modules,
  ],
  '/dev/': [
    { text: 'Development Tools', link: '/dev/' },
    { text: 'Emacs', link: '/dev/emacs/' },
    { text: 'AI', link: '/dev/ai/' },
    { text: 'QEMU', link: '/dev/qemu' },
    { text: 'Version Control', link: '/dev/vcs/' },
    modules
  ],
  '/deprecated/': [
    { text: 'AwesomeWM', link: '/deprecated/awesome' },
    { text: 'Bootstrap Script', link: '/deprecated/bootstrap' },
    { text: 'EXWM', link: '/deprecated/exwm' },
    { text: 'i3', link: '/deprecated/i3' },
    { text: 'Hyprland', link: '/deprecated/hyprland' },
    { text: 'Neofetch', link: '/deprecated/neofetch' },
    { text: 'Picom', link: '/deprecated/picom' },
    { text: 'Polybar', link: '/deprecated/polybar' },
    { text: 'Scripts', link: '/deprecated/scripts' },
    {
      text: 'StumpWM', items: [
        { text: 'Index', link: '/deprecated/stumpwm/' },
        { text: 'Basic Configuration', link: '/deprecated/stumpwm/init' },
        { text: 'Colours', link: '/deprecated/stumpwm/colours' },
        { text: 'Modeline', link: '/deprecated/stumpwm/mode-line' },
        { text: 'Groups and Placement', link: '/deprecated/stumpwm/groups' },
        { text: 'Theme', link: '/deprecated/stumpwm/theme' },
        { text: 'Commands', link: '/deprecated/stumpwm/commands' },
        { text: 'Keybinds', link: '/deprecated/stumpwm/keybindings' },
        { text: 'Utilities', link: '/deprecated/stumpwm/utilities' },
      ]
    },
    modules
  ],
  '/hardware/input/': [
    { text: 'Input Devices', link: '/hardware/input/' },
    { text: 'Corne Keyboard', link: '/hardware/input/corne' },
    { text: 'Kanata', link: '/hardware/input/kanata' },
    { text: 'OpenTabletDriver', link: '/hardware/input/opentablet' },
    { text: 'Trackball', link: '/hardware/input/trackball' },
    modules
  ],
  '/hardware/': [
    { text: 'Hardware', link: '/hardware/' },
    { text: 'Input Devices', link: '/hardware/input/' },
    { text: 'AMD GPU support', link: '/hardware/amdgpu' },
    { text: 'Bluetooth', link: '/hardware/bluetooth' },
    { text: 'Fingerprint Reader', link: '/hardware/fingerprint' },
    { text: 'Firmware', link: '/hardware/firmware' },
    { text: 'PineTab2', link: '/hardware/pinetab2' },
    { text: 'Sound', link: '/hardware/sound' },
    modules
  ],
  '/home/games/': [
    { text: 'Games', link: '/home/games/' },
    { text: 'MangoHUD', link: '/home/games/mangohud' },
    { text: 'Games and Game Launchers', link: '/home/games/packages' },
    modules
  ],
  '/hosts/': [
    { text: 'Host Configurations', link: '/hosts/' },
    { text: 'Marpa - Workstation', link: '/hosts/marpa/' },
    { text: 'Gampo - Laptop', link: '/hosts/gampo/' },
    { text: 'Pinetab2 - Tablet', link: '/hosts/pinetab2/' },
    { text: 'NaroMk3 - Server', link: '/hosts/naromk3/' },
    { text: 'Tilo - Server', link: '/hosts/tilo/' },
    { text: 'Elcafe - Server', link: '/hosts/elcafe/' },
    modules
  ],
  '/i18n/': [
    { text: 'Languages', link: '/i18n/' },
    { text: 'Input Methods', link: '/i18n/input' },
    { text: 'Locale', link: '/i18n/locale' },
    modules
  ],
  '/lib/': [
    { text: 'Common Lib', link: '/lib/' },
    { text: 'Common Commands', link: '/lib/commands' },
    { text: 'Nord Palette', link: '/lib/nord' },
    { text: 'System Default', link: '/lib/system-default' },
    modules
  ],
  '/packages/': [
    { text: 'Packages', link: '/packages/' },
    { text: 'AppImage', link: '/packages/appimage' },
    { text: 'Base Packages', link: '/packages/base' },
    { text: 'Bun (Baseline)', link: '/packages/bun-baseline' },
    { text: 'Flatpak', link: '/packages/flatpak' },
    { text: 'Nano', link: '/packages/nano' },
    { text: 'Nix Settings', link: '/packages/nix-settings' },
    { text: 'Steam', link: '/packages/steam' },
    modules
  ],
  '/network/': [
    { text: 'Network', link: '/network/' },
    { text: 'Networking', link: '/network/networking' },
    { text: 'Tailscale', link: '/network/tailscale' },
    modules
  ],
  '/shell/': [
    { text: 'Shells', link: '/shell/' },
    { text: 'Bash', link: '/shell/bash' },
    { text: 'Fish', link: '/shell/fish' },
    { text: 'Zsh', link: '/shell/zsh' },
    { text: 'Starship', link: '/shell/starship' },
    { text: 'Tmux', link: '/shell/tmux' },
    { text: 'Zellij', link: '/shell/zellij' },
    { text: 'Zoxide', link: '/shell/zoxide' },
    modules
  ],
  '/users/': [
    { text: 'Users', link: '/users/' },
    { text: 'Creug', link: '/users/creug' },
    { text: 'Phundrak', link: '/users/phundrak' },
    { text: 'Root', link: '/users/root' },
    modules
  ]
}
