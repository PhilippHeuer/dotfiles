---
-- nvidia config, only applied when the proprietary nvidia driver is loaded
--
-- see https://wiki.hypr.land/Nvidia/

local driver = io.open("/proc/driver/nvidia/version", "r")
if driver == nil then
    return
end
driver:close()

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

hl.config({
    cursor = {
        no_hardware_cursors = 1,
    },
})
