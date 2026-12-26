--[[

    OpenCombat

]]

local Class = {}
Class.__index = Class

local RS = game:GetService("ReplicatedStorage")
local OC = RS:WaitForChild("OpenCombat")
local Module = OC.Module
local Classes = Module.Classes
local Libs = Module.Libs
local Cache = OC.ClientCache

local Solvers = {
	["Animation"] = require(script:WaitForChild("AnimationSolver")),
	["KeyframeSequenc"] = nil,-- tbd
}

function Class:new(Solver, caller)
	local self = setmetatable({}, self)
	
	self.Solver = Solvers[Solver] or Solvers.Animation
	self.Caller = caller

	self.TargetVM = caller.Viewmodel.VM

	if self.TargetVM then
		self.solve = self.Solver:new(caller, self.TargetVM)
		-- print(self.solve.AnimList)
	end

	self.Clear = function()
		self.solve.Clean()
	end

		
	return self
end


return Class
