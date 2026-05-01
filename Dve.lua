local RS = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")

-- maak RemoteEvent als die nog niet bestaat
local attackEvent = RS:FindFirstChild("Attack") or Instance.new("RemoteEvent", RS)
attackEvent.Name = "Attack"

-- settings
local DAMAGE = 15
local RANGE = Vector3.new(6, 6, 6) -- 👈 pas grootte aan
local OFFSET = CFrame.new(0, 0, -3) -- voor je character
local COOLDOWN = 0.5

local lastAttack = {}

attackEvent.OnServerEvent:Connect(function(player)
	-- cooldown
	if lastAttack[player] and tick() - lastAttack[player] < COOLDOWN then return end
	lastAttack[player] = tick()

	local char = player.Character
	if not char then return end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	-- maak hitbox
	local hitbox = Instance.new("Part")
	hitbox.Size = RANGE
	hitbox.CFrame = root.CFrame * OFFSET
	hitbox.Transparency = 1
	hitbox.CanCollide = false
	hitbox.Anchored = true
	hitbox.Parent = workspace

	local alreadyHit = {}

	for _, part in pairs(workspace:GetPartsInPart(hitbox)) do
		local model = part:FindFirstAncestorOfClass("Model")

		if model and model ~= char and not alreadyHit[model] then
			local hum = model:FindFirstChild("Humanoid")

			if hum then
				hum:TakeDamage(DAMAGE)
				alreadyHit[model] = true
			end
		end
	end

	Debris:AddItem(hitbox, 0.1)
end)
