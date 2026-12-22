local Players = game:GetService("Players")
local Http = game:GetService("HttpService")
local store = game:GetService("DataStoreService"):GetDataStore("MainUI_v1")
local remote = Instance.new("RemoteFunction")
remote.Name = "MainUIProfiles"
local allowed = { Personal = true, Studio = true, Travel = true }
local nextUse = {}
Players.PlayerRemoving:Connect(function(player)
    nextUse[player] = nil
end)
remote.OnServerInvoke = function(player, action, slot, data)
    if type(slot) ~= "string" or not allowed[slot] then
        return false
    end
    if os.clock() < (nextUse[player] or 0) then
        return false
    end
    nextUse[player] = os.clock() + 3
    local key = tostring(player.UserId) .. ":" .. slot
    if action == "load" then
        local ok, result = pcall(store.GetAsync, store, key)
        return ok and result or false
    end
    if action ~= "save" or type(data) ~= "string" or #data > 8192 or not utf8.len(data) then
        return false
    end
    local ok, d = pcall(Http.JSONDecode, Http, data)
    if not ok or type(d) ~= "table" or d.version ~= 1 or type(d.values) ~= "table" then
        return false
    end
    for id, v in pairs(d.values) do
        if type(id) ~= "string" or not table.find({ "boolean", "string", "number" }, type(v)) then
            return false
        end
    end
    local written = pcall(store.SetAsync, store, key, data)
    return written
end
remote.Parent = game:GetService("ReplicatedStorage")
