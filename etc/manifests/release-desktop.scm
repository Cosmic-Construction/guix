;;; GNU Guix --- Functional package management for GNU
;;;
;;; This file is part of GNU Guix.
;;;
;;; GNU Guix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; GNU Guix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with GNU Guix.  If not, see <http://www.gnu.org/licenses/>.

;;; This file returns a manifest containing packages which are needed by the
;;; installer.

(use-modules (guix packages)
             (gnu packages)
             ((gnu services xorg) #:select (%default-xorg-modules))
             (guix profiles)
             (guix utils)
             (srfi srfi-1))


(define %desktop-packages
  (append
   %default-xorg-modules
   (map specification->package
        (list
         "icewm"
         "openbox"
         "awesome"
         "i3-wm"
         "i3status"
         "dmenu"
         "st"
         "ratpoison"
         "xterm"
         "emacs"
         "emacs-exwm"
         "emacs-desktop-environment"
         "guile-static-initrd"
         "sway"
         "wmenu"
         "foot"
         "fuse"
         "util-linux"
         "net-base"
         "tzdata"
         "accountsservice"
         "evolution-data-server"
         "packagekit"
         "upower"
         "adwaita-icon-theme"
         "gdm"
         "glib-networking"
         "gnome"
         "xfce"
         "mate"
         "plasma"
         "font-alias"
         "font-misc-misc"
         "font-adobe75dpi"
         "xorg-server"
         "slock"
         "xlockmore"
         "libmtp"
         "sane"
         "sane-backends"
         "nfs-utils"
         "ntfs-3g"
         "guix-backgrounds"
         "guix-icons"
         "vte"
         "network-manager-applet"
         "modem-manager"
         "usb-modeswitch"
         "usb-modeswitch-data"
         "avahi"
         "udisks"
         "cups-pk-helper"
         "colord"
         "geoclue"
         "polkit"
         "elogind"
         "alsa-plugins"
         "mingetty"
         "bash-completion"
         "guix"
         "lvm2"
         "alsa-utils"
         "crda"))))

(define %desktop-manifest
  (manifest
   ;; Some of %SYSTEM-PACKAGES are currently unsupported on some
   ;; systems--e.g., GNOME on 32-bit, due to Rust.  Filter them out.
   (filter-map (lambda (package)
                 (and (supported-package? package (%current-system))
                      (package->manifest-entry package)))
               (append %desktop-packages))))

%desktop-manifest
