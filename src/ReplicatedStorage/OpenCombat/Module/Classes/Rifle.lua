--[[

    OpenCombat

]]

local Class = {}
Class.__index = Class

local CViewmodel = require(script.Parent.Viewmodel)
local RS = game:GetService("ReplicatedStorage")
local OC = RS:WaitForChild("OpenCombat")
local Module = OC.Module
local Classes = Module.Classes
local Libs = Module.Libs
local Cache = OC.ClientCache

local CAnim = require(script.Parent.Animator)

function Class:new(Tool, caller)
	local self = setmetatable({}, self)
	
	self.Type = script.Name

	local CFG = require(Tool:FindFirstChild("OC_Cfg"))

	self.Viewmodel = CViewmodel:new()
	
	self.WepModelParse = OC.Assets.Tools:FindFirstChild(Tool.Name)
	if self.WepModelParse then
		self.WepModelParse = self.WepModelParse:Clone()
		self.WepModelParse.Parent = self.Viewmodel.VM
		
		local Motor = Instance.new("Motor6D")
		Motor.Parent = self.Viewmodel.VM.PrimaryPart
		Motor.Name = "Weapon"
		Motor.Part0 = self.Viewmodel.VM.PrimaryPart
		Motor.Part1 = self.WepModelParse.PrimaryPart
		--Motor.C0 = CFrame.new(0,0,0) * CFrame.Angles(0, math.rad(90), math.rad(90))
		Motor.C1 = CFrame.new(0,0,0)
		
		self.Motor = Motor
	end
	
	self.Character = nil
	self.Humanoid = nil	
	self.Execute = function()
		-- code
		print("hello world!")
	end

	self.Tool = Tool
	self.Animator = CAnim:new("Animation", self)
	local directSolver = self.Animator.solve
	
	directSolver.AddAnimation(Tool.Animations:GetChildren())
	directSolver:Play("Idle", {})

	self.Viewmodel.passFrameFunctionsPostCF["Custom1"] = function(DT)
		-- print("hello from rifle class")
	end

	self.Viewmodel.VM_CF_Passes["OffsetVMcfg"] = {
		Value = CFG.Client.VMOffset,
		Priority = 1,
	}
	print(self.Viewmodel.VM_CF_Passes.Value)

	--[[
		Make sure to remove VM custom functions in self.Stop !!!
		Not responsible for memory leaks u make urself!!!!!

		-- self.Viewmodel.passFrameFunctionsPostCF["Custom1"] = nil  IS ENOUGH
	]]
	
	
	self.Stop = function()
		print("job "..script.Name.. " stop")
		self.Viewmodel.Stop()
		self.Motor:Destroy()
		self.WepModelParse:Destroy()
		self.Animator.Clear()

		-- MAKE SURE TO DO THIS TO EVERY passFrame Functions !!!
		self.Viewmodel.passFrameFunctionsPostCF["Custom1"] = nil
	end

	print(Tool, caller)
	
	return self
end


return Class
