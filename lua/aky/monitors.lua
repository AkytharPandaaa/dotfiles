-- ------------------------------------------------------------
-- MONITORS
-- ------------------------------------------------------------

local res = "HD" -- options "FHD", "HD"

-- --- cm = color management preset
-- auto    - srgb for 8bpc, wide for 10bpc if supported (recommended)
-- srgb    - sRGB primaries (default)
-- dcip3   - DCI P3 primaries
-- dp3     - Apple P3 primaries
-- adobe   - Adobe RGB primaries
-- wide    - wide color gamut, BT2020 primaries
-- edid    - primaries from edid (known to be inaccurate)
-- hdr     - wide color gamut and HDR PQ transfer function (experimental)
-- hdredid - same as hdr with edid primaries (experimental)

-- --- separate config for the res on the main screen
if res == "HD" then
	hl.monitor({
		output = "eDP-1",
		mode = "1280x720@60",
		position = "0x0",
		scale = 1,
	})
else
	hl.monitor({
		output = "eDP-1",
		mode = "1920x1200@60",
		position = "0x0",
		scale = 1,
	})
end

-- default config
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
