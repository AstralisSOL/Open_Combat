--[[

    OpenCombat

]]

local Class = {}
Class.__index = Class

local Signal = require(game.ReplicatedStorage.OpenCombat.Module.Libs.Signal)
local RS = game:GetService("ReplicatedStorage")
local OC = RS:WaitForChild("OpenCombat")
local Module = OC.Module
local Classes = Module.Classes
local Libs = Module.Libs

function Class:new(Character, Humanoid : Humanoid)
	local self = setmetatable({}, self)
	
	self.Type = "CharacterModule"
	
	self.Character = Character
	self.Humanoid = Humanoid

	self.CFramePasses = {} -- pass ur cframes to modify vm cframe
	
	self.Execute = function()
		print("hello world!")
	end
	
	

	self.Signals = {}
	self.Signals.ToolEquip = Signal()
	self.Signals.ToolUnequip = Signal()

	self.CurrentTool = nil

	Character.ChildAdded:Connect(function(Child)
		if Child:IsA("Tool") then
			self.Signals.ToolEquip:Fire(Child)
			self.CurrentTool = Child
		end
	end)

	Character.ChildRemoved:Connect(function(Child)
		if Child:IsA("Tool") then
			self.Signals.ToolUnequip:Fire(Child)
		end
	end)

	local curObject = nil
	self.Signals.ToolEquip:Connect(function(Tool)
		if Tool:FindFirstChild("OC_Cfg") then -- valid tool for oc?
			local Cfg = require(Tool.OC_Cfg)

			local Class = Cfg.Class
			local parseClass = Classes:FindFirstChild(Class)

			if parseClass then
				local Object = require(parseClass)
				local ToolModule = Object:new(Tool, self)
				
				curObject = ToolModule
			end
		end
	end)
	
	self.Signals.ToolUnequip:Connect(function(Tool)
		if self.CurrentTool then
			curObject.Stop()
			curObject = nil
		end
	end)

	self.Stop = function()
		for i,v in self.Signals do
			v:Destroy()
		end
		print("goodbye, world")
	end
	
	return self
end


return Class
