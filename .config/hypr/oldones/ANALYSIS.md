# Analysis of Old Hyprland Configs
**Generated:** 2025-10-30

## Executive Summary
Your old configs contain valuable customizations, but many depend on tools/scripts that aren't present in your current illogical-impulse setup. Below is a categorization of what can be migrated.

---

## 1️⃣ CAN BE DIRECTLY ADDED (No conflicts, safe to enable)

### **monitor.conf** ✅ READY TO USE
- **File:** `oldones/monitor.conf`
- **Target:** `~/.config/hypr/custom/env.conf` (append monitor line)
- **Status:** Your current `monitors.conf` is empty and your `custom/env.conf` already has this monitor config!
- **Already present:** Line 3 in custom/env.conf has the exact same monitor config
  ```
  monitor=DP-3,5120x2880@60,0x0,2,bitdepth,10
  ```
- **Action:** ✅ Already migrated! Nothing to do.

### **windowrules.conf - Partial** (Ghostty-specific rules)
These Ghostty window rules are NEW and won't conflict:
```conf
# Lines 15-19, 65-69, 84, 93-94, 101 from oldones/windowrules.conf
windowrulev2 = float, class:^(ghostty)$,title:(update)
windowrulev2 = float, class:^(ghostty)$,title:(yazi)
windowrulev2 = float, class:^(ghostty)$,title:(monitor)
windowrulev2 = float, class:^(ghostty)$,title:(browser)
windowrulev2 = float, class:^(ghostty)$,title:(floating)
windowrulev2 = size 60% 70%, class:^(ghostty)$,title:(update)
windowrulev2 = size 60% 60%, class:^(ghostty)$,title:(yazi)
windowrulev2 = size 50% 55%, class:^(ghostty)$,title:(monitor)
windowrulev2 = size 50% 60%, class:^(ghostty)$,title:(browser)
windowrulev2 = size 70% 80%, class:^(ghostty)$,title:(floating)
windowrulev2 = center, class:^(ghostty)$,title:(yazi|update|browser)
windowrulev2 = opacity 0.85 0.60 override, class:^(com.mitchellh.ghostty)$
windowrulev2 = opacity 0.80 0.55 override, class:^(com.mitchellh.ghostty)$, title:^(main)$
windowrulev2 = workspace 1, class:^(ghostty)$,title:(main)
```
**Action:** Can add these to `~/.config/hypr/custom/rules.conf`

### **env.conf - Partial** (NVIDIA & Cursor settings)
These environment variables are safe additions (non-conflicting):
```conf
# Lines 6-7, 19, 53-64 from oldones/env.conf
env = HYPRCURSOR_THEME,Bibata-Modern-Ice
env = HYPRCURSOR_SIZE,24
env = XCURSOR_SIZE,48

# NVIDIA specific (you have RTX 5070 Ti)
env = LIBVA_DRIVER_NAME,nvidia
env = __GLX_VENDOR_LIBRARY_NAME,nvidia
env = GBM_BACKEND,nvidia-drm
env = __GL_THREADED_OPTIMIZATION,1
env = __GL_SYNC_TO_VBLANK,0
env = NVD_BACKEND,direct

# Grimblast fix
env = GRIMBLAST_HIDE_CURSOR,0
```
**Action:** Can add these to `~/.config/hypr/custom/env.conf`

### **windowrules.conf - Layer rules**
These blur layer rules are safe to add:
```conf
# Lines 109-117 from oldones/windowrules.conf
layerrule = blur,notifications
layerrule = blur,rofi
layerrule = ignorezero,rofi
layerrule = ignorezero,notifications
layerrule = blur,logout_dialog
layerrule = blur, swaync-control-center
layerrule = blur, swaync-notification-window
layerrule = ignorezero, swaync-control-center
layerrule = ignorezero, swaync-notification-window
blurls = code
```
**Note:** rofi isn't installed, but these won't cause errors
**Action:** Can add to `~/.config/hypr/custom/rules.conf`

---

## 2️⃣ WOULD REPLACE EXISTING CONFIGURATION (Review before applying)

### **animations.conf** ⚠️ CONFLICTS
- **Conflicts with:** `hyprland/general.conf` lines 86-114
- **Your old config:** Uses simpler, faster animations with "overshot" bezier
- **Current config:** Uses Material Design 3 animations (emphasizedDecel, etc.)
- **Decision needed:** Do you prefer your old snappier animations or current smooth M3 animations?
- **Action if you want old:** Replace the animations{} block in `hyprland/general.conf` (or better: add to `custom/general.conf` to override)

### **env.conf - Conflicting parts** ⚠️
These conflict with current illogical-impulse env settings:
```conf
# Lines 26-35, 48, 90-92 from oldones/env.conf
env = QT_QPA_PLATFORM,wayland;xcb  # Current has same
env = QT_QPA_PLATFORMTHEME,qt6ct   # Current has kde
env = XDG_SESSION_TYPE,wayland     # Redundant (auto-set)
env = MOZ_ENABLE_WAYLAND,1         # Good to add
```
**Current setting:** `QT_QPA_PLATFORMTHEME=kde` (line 14 in hyprland/env.conf)
**Your old setting:** `QT_QPA_PLATFORMTHEME=qt6ct`
**Decision needed:** Do you want qt6ct or kde theme engine?
**Action:** Choose one and set in `custom/env.conf` to override

---

## 3️⃣ CANNOT USE WITHOUT DEPENDENCIES (Missing scripts/tools)

### **keybinds.conf** ❌ MOSTLY UNUSABLE
**Dependencies missing:**
- ❌ `~/.config/hypr/scripts/` directory doesn't exist
  - Wallpaper.sh, WallpaperSelect.sh, powermenu.sh
  - rofi-emoji.sh, keybinds.sh, volumecontrol.sh
  - menu.sh, theme_select.sh, cliphist.sh
  - browser.sh, waybar-reload.sh, hyprlock.sh
  - And many more...
- ❌ `pypr` not installed (pyprland - scratchpad manager)
- ❌ `rofi` not installed (app launcher - illogical-impulse uses quickshell's overview)
- ❌ `wlogout` is installed but your old wlogout configs don't exist

**Keybinds that CAN work (if you want them):**
```conf
# Lines 39-41, 44-46, 52-53, 63, 70 from oldones/keybinds.conf
bind = $mainMod, Return, exec, ghostty --title=main  # Conflicts with current Super+Return
bind = $mainMod SHIFT, Return, exec, ghostty --title=floating
bind = $mainMod, Q, killactive,
bind = $mainMod, W, exec, firefox
bind = $mainMod, Y, exec, firefox https://youtube.com
bind = $mainMod, slash, exec, firefox https://chat.openai.com
bind = $mainMod SHIFT, M, exit,
bind = $mainMod, E, exec, dolphin
bind = $mainMod, c, exec, code
bind = $mainMod SHIFT, l, exec, hyprlock
```
**Action:** Cherry-pick individual binds you want and add to `custom/keybinds.conf`

### **keybinds.conf - Flameshot screenshot** ⚠️ DEPENDS ON FLAMESHOT
```conf
# Lines 26-32 from oldones/keybinds.conf
bind = $mainMod SHIFT, 4, exec, env QT_QPA_PLATFORM=wayland ... flameshot gui
windowrulev2 = float, class:^(flameshot)$
windowrulev2 = move 0 0, class:^(flameshot)$
windowrulev2 = stayfocused, class:^(flameshot)$
windowrulev2 = noanim, class:^(flameshot)$
windowrulev2 = suppressevent fullscreen, class:^(flameshot)$
```
**Check:** Is flameshot installed? If not, illogical-impulse has its own screenshot system
**Action:** Only add if you have flameshot and prefer it over the current system

### **windowrules.conf - Missing dependencies**
```conf
# Lines 5-6 from oldones/windowrules.conf
source = ~/.config/hypr/confs/configs.conf  # ❌ Doesn't exist
source = ~/.config/hypr/confs/tags.conf     # ❌ Doesn't exist
```
**Action:** Cannot use these source lines. You'd need to find/recreate these files.

### **windowrules.conf - Tag-based rules** ⚠️
```conf
# Lines 87-90, 102-104 from oldones/windowrules.conf
windowrulev2 = opacity $opacity_act $opacity_deact, tag:ide*
windowrulev2 = opacity $opacity_act $opacity_deact, tag:terminal*
windowrulev2 = opacity $opacity_act $opacity_deact, tag:file-manager*
windowrulev2 = opacity 1.0 $opacity_deact, tag:browser*
windowrulev2 = workspace 2, tag:browser*
windowrulev2 = workspace 3, tag:ide*
```
**Dependencies:** Requires `configs.conf` and `tags.conf` which define:
- What `$opacity_act` and `$opacity_deact` are
- What windows get `tag:ide`, `tag:terminal`, etc.
**Action:** Cannot use without recreating the tag system

---

## 📋 RECOMMENDED MIGRATION PLAN

### Phase 1: Safe Additions (Do now)
1. ✅ Monitor config already present - skip
2. Add NVIDIA env vars to `custom/env.conf`
3. Add Ghostty window rules to `custom/rules.conf`
4. Add layer blur rules to `custom/rules.conf`

### Phase 2: Decisions Needed (Review first)
1. **Animations:** Test current animations. If you don't like them, add old animations to `custom/general.conf`
2. **QT Theme:** Decide between qt6ct vs kde theme engine
3. **Keybinds:** Cherry-pick the simple keybinds you want (W for Firefox, etc.)

### Phase 3: Advanced (If desired)
1. Recreate tag system if you want opacity-by-app-type
2. Port old scripts if you really need them (though illogical-impulse has equivalents)
3. Install pypr if you want scratchpad functionality

---

## 🎯 QUICK START: Add These Now

Create a file `~/.config/hypr/custom/OLD_ADDITIONS.conf` with safe additions:

```conf
# Safe additions from old config

# NVIDIA optimizations
env = LIBVA_DRIVER_NAME,nvidia
env = __GLX_VENDOR_LIBRARY_NAME,nvidia
env = GBM_BACKEND,nvidia-drm
env = __GL_THREADED_OPTIMIZATION,1
env = __GL_SYNC_TO_VBLANK,0
env = NVD_BACKEND,direct

# Cursor settings
env = HYPRCURSOR_THEME,Bibata-Modern-Ice
env = HYPRCURSOR_SIZE,24
env = XCURSOR_SIZE,48

# Ghostty window rules
windowrulev2 = float, class:^(ghostty)$,title:(update|yazi|monitor|browser|floating)
windowrulev2 = size 60% 70%, class:^(ghostty)$,title:(update)
windowrulev2 = size 60% 60%, class:^(ghostty)$,title:(yazi)
windowrulev2 = size 50% 55%, class:^(ghostty)$,title:(monitor)
windowrulev2 = size 50% 60%, class:^(ghostty)$,title:(browser)
windowrulev2 = size 70% 80%, class:^(ghostty)$,title:(floating)
windowrulev2 = center, class:^(ghostty)$,title:(yazi|update|browser)
windowrulev2 = opacity 0.85 0.60 override, class:^(com.mitchellh.ghostty)$
windowrulev2 = workspace 1, class:^(ghostty)$,title:(main)

# Layer blur rules
layerrule = blur,notifications
layerrule = ignorezero,notifications
blurls = code
```

Then source it in `~/.config/hypr/hyprland.conf` by adding:
```conf
source = ~/.config/hypr/custom/OLD_ADDITIONS.conf
```

---

## Summary Statistics
- **Ready to use:** 25% (monitor, some env vars, some window rules)
- **Needs review:** 15% (animations, theme engine choice)
- **Unusable:** 60% (missing scripts, pypr, rofi, tag system)
