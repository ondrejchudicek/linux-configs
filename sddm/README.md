SDDM configs

hyprlock belongs to /usr/share/sddm/themes/hyprlock/

Preview it before enabling it:

bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/hyprlock

Enable it by creating /etc/sddm.conf.d/zz-theme.conf:

ini
[Theme]
Current=hyprlock

Then run sudo systemctl enable sddm.
