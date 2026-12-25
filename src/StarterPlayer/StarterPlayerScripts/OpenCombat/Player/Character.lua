--[[

    OpenCombat

	MIT License

Copyright (c) 2026 goztb@astralis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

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
