local player = game.Players.LocalPlayer

-- ================= LEADERSTATS =================
local leaderstats = player:FindFirstChild("leaderstats") or Instance.new("Folder", player)
leaderstats.Name = "leaderstats"

local coins = leaderstats:FindFirstChild("Coins") or Instance.new("IntValue", leaderstats)
coins.Name = "Coins"
coins.Value = coins.Value or 0

-- ================= GUI =================
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.ResetOnSpawn = false

-- BOTÓN ABRIR
local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0,120,0,40)
open.Position = UDim2.new(0,20,0.5,-20)
open.Text = "🛒 TIENDA"
open.Font = Enum.Font.GothamBold
open.TextScaled = true
open.BackgroundColor3 = Color3.fromRGB(60,60,60)
open.TextColor3 = Color3.new(1,1,1)
open.Active = true
open.Draggable = true
Instance.new("UICorner", open)

-- FRAME TIENDA
local shop = Instance.new("Frame", gui)
shop.Size = UDim2.new(0,320,0,360)
shop.Position = UDim2.new(0.5,-160,0.5,-180)
shop.BackgroundColor3 = Color3.fromRGB(30,30,30)
shop.Visible = false
shop.Active = true
shop.Draggable = true
Instance.new("UICorner", shop)

-- TÍTULO
local title = Instance.new("TextLabel", shop)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "🛒 TIENDA"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1,1,1)

-- MENSAJE
local msg = Instance.new("TextLabel", shop)
msg.Size = UDim2.new(1,0,0,30)
msg.Position = UDim2.new(0,0,1,-30)
msg.BackgroundTransparency = 1
msg.TextScaled = true
msg.Font = Enum.Font.GothamBold

-- ================= FUNCIONES =================
local function clear()
	for _,v in pairs(shop:GetChildren()) do
		if v:IsA("TextButton") and v.Name ~= "Cat" then
			v:Destroy()
		end
	end
end

local function buy(text, price, y, func)
	local b = Instance.new("TextButton", shop)
	b.Size = UDim2.new(0.9,0,0,40)
	b.Position = UDim2.new(0.05,0,0,y)
	b.Text = text.." - "..price.."💰"
	b.TextScaled = true
	b.Font = Enum.Font.GothamBold
	b.BackgroundColor3 = Color3.fromRGB(70,70,70)
	b.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", b)

	b.MouseButton1Click:Connect(function()
		if coins.Value >= price then
			coins.Value -= price
			msg.TextColor3 = Color3.fromRGB(0,255,0)
			msg.Text = "¡Comprado!"
			func()
		else
			msg.TextColor3 = Color3.fromRGB(255,0,0)
			msg.Text = "No tienes monedas"
		end
		task.delay(2,function() msg.Text = "" end)
	end)
end

-- ================= CATEGORÍAS =================
local function velocidad()
	clear()
	buy("⚡ Velocidad x2",20,60,function()
		player.Character.Humanoid.WalkSpeed = 32
	end)
end

local function salto()
	clear()
	buy("🦘 Salto Alto",25,60,function()
		player.Character.Humanoid.JumpPower = 90
	end)
end

local function espadas()
	clear()
	buy("⚔️ Espada",40,60,function()
		local sword = Instance.new("Tool")
		sword.Name = "Espada"
		sword.RequiresHandle = true
		local h = Instance.new("Part", sword)
		h.Name = "Handle"
		h.Size = Vector3.new(1,4,1)
		h.Parent = sword
		sword.Parent = player.Backpack
	end)
end

local function poderes()
	clear()
	buy("🔥 Poder Fuego",50,60,function()
		local fire = Instance.new("Fire", player.Character.HumanoidRootPart)
	end)
end

local function skins()
	clear()
	buy("🎨 Skin Roja",30,60,function()
		for _,p in pairs(player.Character:GetChildren()) do
			if p:IsA("BasePart") then
				p.Color = Color3.fromRGB(255,0,0)
			end
		end
	end)
end

-- ================= BOTONES CATEGORÍA =================
local cats = {
	{"⚡ Velocidad", velocidad},
	{"🦘 Salto", salto},
	{"⚔️ Espadas", espadas},
	{"🔥 Poderes", poderes},
	{"🎨 Skins", skins}
}

for i,v in ipairs(cats) do
	local c = Instance.new("TextButton", shop)
	c.Name = "Cat"
	c.Size = UDim2.new(0.9,0,0,35)
	c.Position = UDim2.new(0.05,0,0,40 + (i-1)*40)
	c.Text = v[1]
	c.TextScaled = true
	c.Font = Enum.Font.GothamBold
	c.BackgroundColor3 = Color3.fromRGB(50,50,50)
	c.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", c)
	c.MouseButton1Click:Connect(v[2])
end

-- ================= ABRIR =================
open.MouseButton1Click:Connect(function()
	shop.Visible = not shop.Visible
end)
