{
  flake.modules.nixos.kanata = {
    services.kanata = {
      enable = true;
      keyboards.gampo = {
        devices = ["/dev/input/by-path/platform-i8042-serio-0-event-kbd"];

        config = ''
          (defsrc
                 mute                                    prnt slck brk  ins       home pgup
            esc  f1   f2   f3   f4   f5   f6   f7   f8   f9   f10  f11  f12  del  end  pgdn
            grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc
            tab  q    w    e    r    t    y    u    i    o    p    [    ]
            caps a    s    d    f    g    h    j    k    l    ;    '    \    ret
            lsft lsgt z    x    c    v    b    n    m    ,    .    /    rsft
            lctl wkup lmet lalt           spc            ralt menu rctl
          )
          (defvar
            tt 100 ;; tap-repress timeout
            ht 200 ;; hold timeout
          )
          (defalias
            hma (tap-hold $tt $ht a lmet)
            hms (tap-hold $tt $ht s lalt)
            hmd (tap-hold $tt $ht d lctl)
            hmf (tap-hold $tt $ht f lsft)
            hmw (tap-hold $tt $ht w ralt)
            hmj (tap-hold $tt $ht j lsft)
            hmk (tap-hold $tt $ht k lctl)
            hml (tap-hold $tt $ht l lalt)
            hmm (tap-hold $tt $ht ; lmet)
            hmo (tap-hold $tt $ht o ralt)
            
          )
          (deflayer base-with-hm
                 mute                                    prnt slck brk  ins       home pgup
            esc  f1   f2   f3   f4   f5   f6   f7   f8   f9   f10  f11  f12  del  end  pgdn
            grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc
            tab  q    @hmw e    r    t    y    u    i    @hmo p    [    ]
            caps @hma @hms @hmd @hmf g    h    @hmj @hmk @hml @hmm '    \    ret
            lsft lsgt z    x    c    v    b    n    m    ,    .    /    rsft
            lctl wkup lmet lalt           spc            ralt menu rctl
          )
        '';
      };
    };
  };
}
