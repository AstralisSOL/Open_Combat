--[[

    OpenCombat

]]

local Class = {}
Class.__index = Class

local RunService = game.RunService
local Players = game.Players

local Signal = require(game.ReplicatedStorage.OpenCombat.Module.Libs.Signal)
local RS = game:GetService("ReplicatedStorage")
local OC = RS:WaitForChild("OpenCombat")
local Module = OC.Module
local Classes = Module.Classes
local Libs = Module.Libs
local Cache = OC.ClientCache

local VM_model = OC.Assets.Viewmodel.VM_R6

local function combineSortedCFrames(passes)
    -- Copy to avoid mutating the original table
    local sorted = {}
    for i, pass in ipairs(passes) do
        sorted[i] = pass
    end

    -- Sort by Priority ascending (lower = applied first)
    table.sort(sorted, function(a, b)
        return a.Priority < b.Priority
    end)

    -- Multiply all CFrames together into one
    local result = CFrame.new()
    for _, pass in ipairs(sorted) do
        if pass.Value then
            result = result * pass.Value
        end
    end

    return result
end

function Class:new()
	local self = setmetatable({}, self)
	
	self.Type = script.Name
	
	self.Character = nil
	self.Humanoid = nil

	self.VM_CF_Passes = {
		["Test"] = 		{
			Value = CFrame.new(0,0,0),
			Priority = 1,
		},
	}

	local ChoosenVM = Cache:FindFirstChild(VM_model.Name) or VM_model:Clone() -- you can add Team logic here
	ChoosenVM.Parent = workspace.Camera

	local Run = RunService.PreRender:Connect(function(deltaTimeRender)
		ChoosenVM.PrimaryPart.CFrame = workspace.Camera.CFrame * combineSortedCFrames(self.VM_CF_Passes)
	end)
	
	self.Execute = function()
		-- code
		print("hello world!")
	end
	
	self.Stop = function()
		ChoosenVM.Parent = Cache  -- Cache VM to prevent instancing lag
		Run:Disconnect()
		Run = nil
	end

	self.VM = ChoosenVM
	
	return self
end


return Class
