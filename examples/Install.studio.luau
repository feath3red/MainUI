local http = game:GetService("HttpService")
local storage = game:GetService("ReplicatedStorage")
local scripts = game:GetService("StarterPlayer").StarterPlayerScripts
assert(not game:GetService("RunService"):IsRunning(), "Stop Play before installing")
assert(not storage:FindFirstChild("MainUI") and not scripts:FindFirstChild("MainUIDemo"), "MainUI already installed")
local base = "https://raw.githubusercontent.com/feath3red/MainUI/7bd72bb6f9776a8c8aa9b7148e9e84ebf1f3e6d6/"
local module = Instance.new("ModuleScript")
module.Name = "MainUI"
module.Source = http:GetAsync(base .. "MainUI.luau")
local demo = Instance.new("LocalScript")
demo.Name = "MainUIDemo"
demo.Source = http:GetAsync(base .. "examples/Demo.client.luau")
module.Parent = storage
demo.Parent = scripts
