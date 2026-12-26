;; This "manifest" file can be passed to 'guix package -m' to reproduce
;; the content of your profile.  This is "symbolic": it only specifies
;; package names.  To reproduce the exact same profile, you also need to
;; capture the channels being used, as returned by "guix describe".
;; See the "Replicating Guix" section in the manual.

(specifications->manifest
 (list
       ;; Emacs
       "aspell" ;; GNU spell checker needed by Emacs's flyspell
       "aspell-dict-en"
       "aspell-dict-es"
       "direnv" ;; envrc package, to easily manage Python environments
       "emacs"
       "glibc-locales" ;; needed for Emacs, don't remember why
       "isync" ;; email
       "libtool" ;; vterm
       "libvterm" ;; vterm
       "mu" ;; email
       "python-lsp-server"
       "python-rope" ;; Python autoimport
       "ruff"
       "tree-sitter"
       "tree-sitter-kotlin"

       ;; Basic utilities
       "autoconf"
       "bash"
       "cmake"
       "coreutils"
       "curl"
       "diffutils"
       "file"
       "findutils"
       "gawk"
       "git"
       "gnupg"
       "gperf"
       "grep"
       "gzip"
       "jq"
       "less"
       "make"
       "meson"
       "nss-certs" ;; CA certificates for TLS, needed by curl, git...
       "openjdk"
       "pinentry" ;; passphrase prompt for gnupg
       "sed"
       "tar"
       "texinfo"
       "tree"
       "unzip"
       "which"
       "xclip"
       "xz"

       ;; Others
       "ansible"
       "bluez" ;; Linux Bluetooth protocol stack (for sofa-away project)
       "dbus" ;; Needed by bluez
       "fzf"
       "hwinfo" ;; to probe hardware when debugging
       "iw" ;; wireless config from the command line (WiFi debugging)
       "jupyter"
       "libfaketime" ;; faketime: for tests that need a faked clock
       "libreoffice"
       "maven"
       "mpv" ;; Audio and video player
       "password-store"
       "pdftk" ;; PDF surgery: split, merge and rotate
       "pkg-config" ;; needed by bluez, or at least bluer, it's Rust interface
       "pup" ;; HTML command line parser
       "qutebrowser"
       "rbw" ;; Bitwarden client
       "rclone"
       "ripgrep"
       "rust"
       "sqlite"
       "stow"
       "syncthing"
       "tidy-html" ;; I use it for pretty-printing HTML in the command line
       "typst"
       "vim"
       ))
