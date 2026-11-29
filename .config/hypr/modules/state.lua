-- What the shell's Settings app kept on this machine, in the shell's state
-- ($XDG_STATE_HOME/quickshell): each file there returns a Lua table, written
-- by the service that owns it (.config/quickshell/services/). Plain Lua that
-- never touches `hl`, as modules/startup.lua, which plain `lua` reads too,
-- uses it. modules/monitors.lua keeps its own copy of the folder's path: the
-- login screen is given that file alone.
local M = {}

local home = os.getenv("XDG_STATE_HOME")
if home == nil or home == "" then
	home = (os.getenv("HOME") or "") .. "/.local/state"
end
M.dir = home .. "/quickshell"

-- The table a file returns, or nil while there is none or it does not load.
function M.kept(name)
	local ok, kept = pcall(dofile, M.dir .. "/" .. name)
	if ok and type(kept) == "table" then
		return kept
	end
	return nil
end

-- The defaults with whatever `settings` sets laid over them, as a new table.
function M.over(defaults, settings)
	local merged = {}
	for key, value in pairs(defaults) do
		merged[key] = value
	end
	if type(settings) == "table" then
		for key, value in pairs(settings) do
			merged[key] = value
		end
	end
	return merged
end

return M
