-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- >>> io.github.yashasewi.trackpad-input-controls managed include >>>
require("default.hypr.require_optional").module("hypr.trackpad_input_controls")
-- <<< io.github.yashasewi.trackpad-input-controls managed include <<<


-- hyprmoncfg's generated file rebinds Super + / and Super + Alt + / to monitor
-- scaling, and its include has to stay last (`hyprmoncfg doctor`), so nothing
-- placed here can rebind the keys afterwards. Instead, ignore its scaling
-- rebinds so Super + / keeps opening the key bindings menu from hypr/bindings.lua.
if type(o) == "table" and type(o.rebind) == "function" and not o.nevo_skip_monitor_scaling_rebinds then
  local rebind = o.rebind
  o.nevo_skip_monitor_scaling_rebinds = true
  o.rebind = function(keys, description, ...)
    if type(description) == "string" and description:find("^Monitor scaling") then
      return
    end
    return rebind(keys, description, ...)
  end
end

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do local path = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/hyprmoncfg-monitors.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end
