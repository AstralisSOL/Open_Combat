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
	["Animation"] = nil,
	["KeyframeSequenc"] = nil,
}

function Class:new(Solver, caller)
	local self = setmetatable({}, self)
	
	
	
	return self
end


return Class
