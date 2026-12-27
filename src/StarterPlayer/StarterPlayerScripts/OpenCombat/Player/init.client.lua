--[[

    OpenCombat

]]

local Player = game.Players.LocalPlayer

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local CharacterModule = require(script:WaitForChild("Character"))

local function onCharacterAdded(character: Model)
	local humanoid : Humanoid = character:WaitForChild("Humanoid")

	local module = CharacterModule:new(character, humanoid)

	module.Execute()
    
    humanoid.HealthChanged:Connect(function(health)
        if health <= 0 then
            module.Stop()
        end
    end)
end

if player.Character then
	task.spawn(onCharacterAdded, player.Character)
end

player.CharacterAdded:Connect(onCharacterAdded)
