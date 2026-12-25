-- Celestial Hub: shut-down notice.
-- Served in place of the hub: stops a copy already running in this session, then warns.
local env = getgenv and getgenv() or _G

-- set by autofarm.luau; switches everything off and closes the menu
if env.StrongmanFarmStop then
	local ok, err = pcall(env.StrongmanFarmStop)
	if not ok then warn("[Celestial Hub] could not stop the running copy: " .. tostring(err)) end
end
if env.CelestialKeyGui then
	pcall(function() env.CelestialKeyGui:Destroy() end)
	env.CelestialKeyGui = nil
end

local TITLE = "Celestial Hub shut down"
local MESSAGE = "The owner has shut this script down. Please stop using it."
warn("[Celestial Hub] " .. MESSAGE)

-- SetCore can fail if the game has not registered it yet, so try a few times
for _ = 1, 10 do
	local shown = pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = TITLE, Text = MESSAGE, Duration = 30 })
	end)
	if shown then break end
	task.wait(1)
end
