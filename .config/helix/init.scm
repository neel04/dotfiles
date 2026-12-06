(require (prefix-in helix. "helix/commands.scm"))
(require (prefix-in helix.static. "helix/static.scm"))

;; smooth-scroll.hx - https://github.com/thomasschafer/smooth-scroll.hx
(require "smooth-scroll/smooth-scroll.scm")

;; forest.hx - https://github.com/Ra77a3l3-jar/forest.hx
(require "helix/keymaps.scm") ;; provides the `keymap`/`global` macro used below
(require "forest/forest.scm")
(forest-configure! 'left #:ignore (list ".git" "target" "__pycache__"))
(forest-set-style! 'snacks)
(keymap (global)
        (normal (space (e ":forest-open"))))

;; pdb-marks - editor-driven breakpoints written to <workspace>/.pdbrc.
;; Bound in config.toml on space+G+b alongside helix's own dap_toggle_breakpoint,
;; so the native gutter marker and .pdbrc stay in step.
(require "pdb-marks/pdb-marks.scm")

;; juju - git/jj interface. :juju-diff is the navigable hunk list; the
;; section keys step between hunks and Enter opens the file at that line.
;; Menu is the author's keybindings-example.scm, renested under space space G.
(require "juju/juju.scm")
(keymap (global)
  (normal
    (space (space (g
            (g ":juju")
            (l ":juju-log")
            (d ":juju-diff")
            (b ":juju-blame")
            (s ":juju-stage")
            (u ":juju-unstage")
            (x ":juju-discard")
            (c ":juju-commit")
            (a ":juju-amend")
            (e ":juju-extend")
            (f ":juju-fetch")
            (F ":juju-pull")
            (P ":juju-push")
            (r
              (R ":juju-reset")
              (i ":juju-rebase-interactive")
              (c ":juju-rebase-continue")
              (A ":juju-rebase-abort")
              (k ":juju-rebase-skip")
              (s ":juju-squash")
              (p ":juju-split")
              (a ":juju-abandon")
              (d ":juju-describe")
              (z ":juju-undo")
              (Z ":juju-redo"))
            (B
              (s ":juju-switch")
              (c ":juju-branch-create"))
            (S
              (s ":juju-stash")
              (p ":juju-stash-pop")
              (a ":juju-stash-apply")
              (d ":juju-stash-drop"))
            (M
              (M ":juju-dispatch")
              (b ":juju-branch-menu")
              (r ":juju-rebase-menu")
              (R ":juju-remote-menu")
              (c ":juju-commit-menu")
              (l ":juju-log-menu"))
            (w ":juju-worktree")
            (W ":juju-submodule")
            (i ":juju-refs")
            (m ":juju-remote")
            (o ":juju-oplog")
            (L ":juju-reflog")))))
  (select
    (space (space (g
            (g ":juju")
            (l ":juju-log")
            (d ":juju-diff")
            (b ":juju-blame")
            (s ":juju-stage")
            (u ":juju-unstage")
            (x ":juju-discard")
            (c ":juju-commit")
            (a ":juju-amend")
            (e ":juju-extend")
            (f ":juju-fetch")
            (F ":juju-pull")
            (P ":juju-push")
            (r
              (R ":juju-reset")
              (i ":juju-rebase-interactive")
              (c ":juju-rebase-continue")
              (A ":juju-rebase-abort")
              (k ":juju-rebase-skip")
              (s ":juju-squash")
              (p ":juju-split")
              (a ":juju-abandon")
              (d ":juju-describe")
              (z ":juju-undo")
              (Z ":juju-redo"))
            (B
              (s ":juju-switch")
              (c ":juju-branch-create"))
            (S
              (s ":juju-stash")
              (p ":juju-stash-pop")
              (a ":juju-stash-apply")
              (d ":juju-stash-drop"))
            (M
              (M ":juju-dispatch")
              (b ":juju-branch-menu")
              (r ":juju-rebase-menu")
              (R ":juju-remote-menu")
              (c ":juju-commit-menu")
              (l ":juju-log-menu"))
            (w ":juju-worktree")
            (W ":juju-submodule")
            (i ":juju-refs")
            (m ":juju-remote")
            (o ":juju-oplog")
            (L ":juju-reflog")))))) 



;; moka.hx - https://github.com/Ra77a3l3-jar/moka.hx
;; Statusline + bufferline in gruvbox_dark_hard. Replaces helix's native ones;
;; the [editor.statusline] block in config.toml stays as the fallback that
;; (moka-disable!) restores. Loaded before scopeline so its reserved bufferline
;; row exists when scopeline computes its own layout.
(require "moka/moka.scm")

(moka-configure!
 #:sections
 (list
  (moka-section (list (moka-segment 'mode #:bg "#fabd2f" #:fg "#1d2021" #:bubble? #f #:gap 0)
                      (moka-segment 'file #:bg "#3c3836" #:fg "#ebdbb2" #:bubble? #f #:gap 0)
                      (moka-segment 'file-modification-indicator
                                    #:bg "#3c3836" #:fg "#fe8019" #:bubble? #f))
                #:align 'left)
  (moka-section (list (moka-segment 'git-branch #:bg "#504945" #:fg "#8ec07c" #:bubble? #f))
                #:align 'center)
  (moka-section (list (moka-segment 'register #:bg "#3c3836" #:fg "#d3869b" #:bubble? #f #:gap 0)
                      (moka-segment 'diagnostics #:bg "#3c3836" #:fg "#ebdbb2" #:bubble? #f #:gap 0)
                      (moka-segment 'position #:bg "#504945" #:fg "#ebdbb2" #:bubble? #f #:gap 0)
                      (moka-segment 'file-type #:bg "#83a598" #:fg "#1d2021" #:bubble? #f))
                #:align 'right)))
(moka-enable!)

(moka-bufferline-configure!
 #:mode 'multiple
 #:active (moka-buffer-style #:bg "#fabd2f" #:fg "#1d2021" #:bubble? #f)
 #:inactive (moka-buffer-style #:bg "#3c3836" #:fg "#a89984" #:bubble? #f)
 #:gap 0)
(moka-bufferline-enable!)

;; scopeline.hx - https://github.com/Ra77a3l3-jar/scopeline.hx
;; Breadcrumb bar: file › Class › method. Sits directly under moka's bufferline.
(require "scopeline/scopeline.scm")
(scopeline-configure! #:position 'bottom-right)
