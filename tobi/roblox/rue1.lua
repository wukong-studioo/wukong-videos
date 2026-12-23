local old = workspace:FindFirstChild("TobiScene") if old then old:Destroy() end
local F = Instance.new("Folder") F.Name = "TobiScene" F.Parent = workspace
local function P(size, cf, color, mat, parent, shape)
	local p = Instance.new("Part")
	if shape then p.Shape = shape end
	p.Size = size p.CFrame = cf p.Color = color
	p.Material = mat or Enum.Material.SmoothPlastic
	p.Anchored = true p.TopSurface = Enum.SurfaceType.Smooth p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent or F
	return p
end
local function C(r, g, b) return Color3.fromRGB(r, g, b) end
local function corner(o, r) local u = Instance.new("UICorner") u.CornerRadius = UDim.new(r, 0) u.Parent = o end
local function frame(gui, x, y, w, h, color, round)
	local f = Instance.new("Frame") f.BorderSizePixel = 0 f.BackgroundColor3 = color
	f.Position = UDim2.new(x, 0, y, 0) f.Size = UDim2.new(w, 0, h, 0) f.Parent = gui
	if round then corner(f, round) end
	return f
end

local bp = workspace:FindFirstChild("Baseplate")
if bp then
	bp.Color = C(120, 190, 90) bp.Material = Enum.Material.Grass
	for _, t in ipairs(bp:GetChildren()) do if t:IsA("Texture") then t:Destroy() end end
end

local ROAD, WALK, LEN = 8, 7, 260
P(Vector3.new(ROAD * 2, 0.4, LEN), CFrame.new(0, 0.2, -60), C(70, 72, 80), Enum.Material.Asphalt)
for z = -185, 65, 10 do P(Vector3.new(0.5, 0.05, 4), CFrame.new(0, 0.42, z), C(245, 235, 200)) end
for _, s in ipairs({-1, 1}) do
	P(Vector3.new(WALK, 0.8, LEN), CFrame.new(s * (ROAD + WALK / 2), 0.4, -60), C(215, 205, 190), Enum.Material.Concrete)
	P(Vector3.new(0.6, 0.9, LEN), CFrame.new(s * (ROAD + 0.3), 0.45, -60), C(190, 180, 170), Enum.Material.Concrete)
end

local walls = {C(255, 182, 193), C(255, 214, 120), C(150, 210, 240), C(180, 230, 170), C(255, 160, 120), C(210, 180, 240), C(255, 240, 200), C(120, 200, 190)}
local roofs = {C(200, 80, 60), C(60, 90, 140), C(170, 60, 50), C(90, 70, 60)}
local shut = {C(40, 110, 170), C(60, 150, 90), C(200, 60, 70), C(240, 200, 60)}
local HD = 14
local i = 0
for _, s in ipairs({-1, 1}) do
	local z = 50
	while z > -160 do
		i = i + 1
		local w = 13 + (i * 7) % 6
		local floors = 2 + (i % 2)
		local h = floors * 7 + 1
		local hx = s * (ROAD + WALK + HD / 2)
		local zc = z - w / 2
		local wall = walls[(i % #walls) + 1]
		P(Vector3.new(HD, h, w), CFrame.new(hx, h / 2, zc), wall)
		local n = -s
		local fx = hx + n * HD / 2
		P(Vector3.new(HD + 0.6, 0.6, w + 0.6), CFrame.new(hx, h + 0.3, zc), C(250, 245, 235))
		P(Vector3.new(HD + 0.4, 1, w + 0.4), CFrame.new(hx, 0.5, zc), C(160, 150, 140), Enum.Material.Concrete)
		local L = HD / 2 + 1.2
		local th = math.rad(32)
		local rc = roofs[(i % #roofs) + 1]
		for _, side in ipairs({-1, 1}) do
			local cf = CFrame.new(hx + side * L / 2, h + 0.6 + (L / 2) * math.tan(th), zc) * CFrame.Angles(0, 0, -side * th)
			P(Vector3.new(L / math.cos(th), 0.8, w + 1.6), cf, rc, Enum.Material.Slate)
		end
		P(Vector3.new(1.4, 4, 1.4), CFrame.new(hx - n * 2, h + 4, zc + w / 4), C(150, 90, 70), Enum.Material.Brick)
		local sc = shut[(i % #shut) + 1]
		local nw = math.max(2, math.floor(w / 5))
		for f = 1, floors do
			for k = 1, nw do
				local wz = zc - w / 2 + (k - 0.5) * (w / nw)
				local wy = (f - 1) * 7 + 4
				local isDoor = (f == 1 and k == math.ceil(nw / 2))
				if isDoor then
					P(Vector3.new(0.4, 5.4, 3.4), CFrame.new(fx + n * 0.15, 3.2, wz), C(250, 245, 235))
					P(Vector3.new(0.4, 4.8, 2.8), CFrame.new(fx + n * 0.3, 2.9, wz), sc, Enum.Material.Wood)
					P(Vector3.new(0.3, 0.3, 0.3), CFrame.new(fx + n * 0.55, 3, wz + 0.9), C(230, 190, 60), Enum.Material.Metal)
				else
					P(Vector3.new(0.3, 3.6, 2.8), CFrame.new(fx + n * 0.12, wy, wz), C(250, 245, 235))
					P(Vector3.new(0.3, 3, 2.2), CFrame.new(fx + n * 0.25, wy, wz), C(110, 160, 210), Enum.Material.Glass).Transparency = 0.1
					P(Vector3.new(0.3, 3.2, 0.9), CFrame.new(fx + n * 0.3, wy, wz - 1.65), sc)
					P(Vector3.new(0.3, 3.2, 0.9), CFrame.new(fx + n * 0.3, wy, wz + 1.65), sc)
					if f > 1 then
						P(Vector3.new(0.9, 0.6, 2.6), CFrame.new(fx + n * 0.6, wy - 2, wz), C(140, 90, 60), Enum.Material.Wood)
						for b = -1, 1 do
							P(Vector3.new(0.6, 0.6, 0.6), CFrame.new(fx + n * 0.7, wy - 1.5, wz + b * 0.8), (b == 0) and C(255, 90, 120) or C(255, 220, 80), Enum.Material.SmoothPlastic, F, Enum.PartType.Ball)
						end
					end
				end
			end
		end
		if i % 3 == 0 then
			P(Vector3.new(2.2, 0.3, w - 2), CFrame.new(fx + n * 1.2, 6.2, zc) * CFrame.Angles(0, 0, n * math.rad(-15)), (i % 2 == 0) and C(230, 60, 70) or C(40, 140, 200), Enum.Material.Fabric)
		end
		local tx = s * (ROAD + WALK - 1.3)
		local tz = z - w - 0.5
		P(Vector3.new(0.9, 5, 0.9), CFrame.new(tx, 3.3, tz), C(110, 75, 50), Enum.Material.Wood)
		P(Vector3.new(5.5, 5.5, 5.5), CFrame.new(tx, 7.5, tz), C(90, 170, 70), Enum.Material.Grass, F, Enum.PartType.Ball)
		if i % 2 == 0 then
			local lx = s * (ROAD + 1.2)
			P(Vector3.new(0.35, 10, 0.35), CFrame.new(lx, 5.8, zc), C(40, 45, 50), Enum.Material.Metal)
			local head = P(Vector3.new(1, 1.2, 1), CFrame.new(lx, 11.2, zc), C(255, 220, 150), Enum.Material.Neon)
			local pl = Instance.new("PointLight") pl.Color = C(255, 200, 130) pl.Range = 16 pl.Brightness = 1.2 pl.Parent = head
		end
		z = z - w - 1
	end
end

local mz = -195
P(Vector3.new(60, 30, 20), CFrame.new(0, 15, mz), C(245, 235, 215))
P(Vector3.new(62, 1.2, 22), CFrame.new(0, 30.6, mz), C(250, 250, 245))
P(Vector3.new(14, 12, 14), CFrame.new(0, 37, mz), C(245, 235, 215))
P(Vector3.new(15, 1, 15), CFrame.new(0, 43.5, mz), C(60, 90, 140), Enum.Material.Slate)
local clock = P(Vector3.new(7, 7, 0.5), CFrame.new(0, 37, mz + 7.3), C(255, 255, 250), Enum.Material.SmoothPlastic, F, Enum.PartType.Cylinder)
clock.CFrame = CFrame.new(0, 37, mz + 7.3) * CFrame.Angles(0, math.rad(90), 0)
clock.Size = Vector3.new(0.5, 7, 7)
for k = -2, 2 do
	P(Vector3.new(2.4, 22, 2.4), CFrame.new(k * 10, 11, mz + 11), C(250, 248, 240), Enum.Material.Marble)
end
P(Vector3.new(56, 1.5, 6), CFrame.new(0, 0.75, mz + 13), C(225, 220, 210), Enum.Material.Marble)
local sign = P(Vector3.new(30, 4, 0.5), CFrame.new(0, 25, mz + 10.3), C(30, 60, 120))
local sg = Instance.new("SurfaceGui") sg.Face = Enum.NormalId.Back sg.PixelsPerStud = 40 sg.Parent = sign
local tl = Instance.new("TextLabel") tl.Size = UDim2.new(1, 0, 1, 0) tl.BackgroundTransparency = 1 tl.Text = "MAIRIE"
tl.Font = Enum.Font.FredokaOne tl.TextScaled = true tl.TextColor3 = C(255, 215, 80) tl.Parent = sg
for k = -1, 1, 2 do
	P(Vector3.new(0.3, 8, 0.3), CFrame.new(k * 22, 34, mz + 10), C(60, 60, 60), Enum.Material.Metal)
	P(Vector3.new(0.2, 3, 4), CFrame.new(k * 22, 36.5, mz + 12), (k < 0) and C(40, 80, 200) or C(230, 50, 60), Enum.Material.Fabric)
end

for k = 0, 8 do
	local x = -260 + k * 65
	local r = 90 + (k * 37) % 60
	P(Vector3.new(r * 2, r * 1.2, r * 2), CFrame.new(x, -r * 0.25, -380 - (k % 3) * 40), (k % 2 == 0) and C(110, 160, 120) or C(140, 175, 150), Enum.Material.Grass, F, Enum.PartType.Ball)
end

local function char(name, pos, look, o)
	local M = Instance.new("Model") M.Name = name M.Parent = F
	local s = o.scale
	local base = CFrame.lookAt(pos, Vector3.new(look.X, pos.Y, look.Z))
	local function bp2(size, off, color, mat, shape)
		return P(size * s, base * CFrame.new(off * s), color, mat, M, shape)
	end
	bp2(Vector3.new(0.95, 2, 1), Vector3.new(-0.5, 1, 0), o.pants)
	bp2(Vector3.new(0.95, 2, 1), Vector3.new(0.5, 1, 0), o.pants)
	bp2(Vector3.new(1, 0.4, 1.15), Vector3.new(-0.5, 0.2, -0.05), o.shoes)
	bp2(Vector3.new(1, 0.4, 1.15), Vector3.new(0.5, 0.2, -0.05), o.shoes)
	bp2(Vector3.new(2, 2, 1), Vector3.new(0, 3, 0), o.shirt)
	local armL = bp2(Vector3.new(1, 2, 1), Vector3.new(-1.5, 3, 0), o.sleeve)
	local armR = bp2(Vector3.new(1, 2, 1), Vector3.new(1.5, 3, 0), o.sleeve)
	bp2(Vector3.new(0.9, 0.5, 0.9), Vector3.new(-1.5, 1.75, 0), o.skin)
	bp2(Vector3.new(0.9, 0.5, 0.9), Vector3.new(1.5, 1.75, 0), o.skin)
	local head = bp2(Vector3.new(1.7, 1.7, 1.7), Vector3.new(0, 4.86, 0), o.skin)
	if o.extra then o.extra(bp2, armL, armR, head) end
	local g = Instance.new("SurfaceGui") g.Face = Enum.NormalId.Front g.PixelsPerStud = 60 g.Parent = head
	if o.glow then g.LightInfluence = 0 end
	for _, ex in ipairs({0.27, 0.59}) do
		frame(g, ex, 0.34, 0.14, 0.27, o.eye, 0.5)
		if not o.glow then frame(g, ex + 0.03, 0.38, 0.05, 0.08, C(255, 255, 255), 0.5) end
	end
	if o.brow then
		local b1 = frame(g, 0.22, 0.24, 0.24, 0.05, C(20, 20, 20)) b1.Rotation = 12
		local b2 = frame(g, 0.54, 0.24, 0.24, 0.05, C(20, 20, 20)) b2.Rotation = -12
	else
		frame(g, 0.4, 0.72, 0.2, 0.06, C(90, 40, 40), 0.5)
	end
	return M
end

char("Tobi", Vector3.new(2, 0.4, 6), Vector3.new(0, 0.4, -24), {
	scale = 1, skin = C(240, 200, 160), shirt = C(70, 190, 170), sleeve = C(70, 190, 170), pants = C(50, 70, 120), shoes = C(240, 240, 240), eye = C(20, 20, 25),
	extra = function(bp2)
		bp2(Vector3.new(1.85, 0.55, 1.85), Vector3.new(0, 5.9, 0.03), C(90, 55, 35))
		bp2(Vector3.new(1.85, 1.2, 0.35), Vector3.new(0, 5.2, 0.8), C(90, 55, 35))
		bp2(Vector3.new(0.6, 0.35, 0.6), Vector3.new(-0.4, 6.25, -0.2), C(90, 55, 35))
		bp2(Vector3.new(0.6, 0.35, 0.6), Vector3.new(0.35, 6.2, 0.3), C(90, 55, 35))
		bp2(Vector3.new(1.4, 0.7, 0.15), Vector3.new(0, 2.6, -0.55), C(55, 160, 145))
		bp2(Vector3.new(0.8, 0.8, 0.15), Vector3.new(0, 3.3, -0.55), C(250, 250, 250))
	end,
})

local symCols = {C(255, 120, 40), C(80, 220, 255), C(255, 230, 60), C(190, 90, 255), C(90, 255, 140)}
char("Collecteur", Vector3.new(0, 0.4, -24), Vector3.new(2, 0.4, 6), {
	scale = 1.45, skin = C(55, 50, 60), shirt = C(30, 28, 36), sleeve = C(30, 28, 36), pants = C(25, 22, 30), shoes = C(15, 15, 15), eye = C(255, 40, 40), glow = true, brow = true,
	extra = function(bp2, armL, armR)
		bp2(Vector3.new(2.3, 2.6, 1.25), Vector3.new(0, 1.3, 0), C(30, 28, 36), Enum.Material.Fabric)
		bp2(Vector3.new(2.6, 0.2, 2.6), Vector3.new(0, 5.8, 0), C(15, 15, 18))
		bp2(Vector3.new(1.7, 1.9, 1.7), Vector3.new(0, 6.85, 0), C(15, 15, 18))
		bp2(Vector3.new(1.75, 0.3, 1.75), Vector3.new(0, 6.05, 0), C(150, 20, 30))
		local k = 0
		for yy = 2.3, 3.8, 0.5 do
			for _, sx in ipairs({-0.52, 0.52}) do
				k = k + 1
				local sym = bp2(Vector3.new(0.1, 0.32, 0.32), Vector3.new(1.5 + sx, yy, ((k % 3) - 1) * 0.28), symCols[(k % #symCols) + 1], Enum.Material.Neon)
				sym.CFrame = sym.CFrame * CFrame.Angles(math.rad(45), 0, 0)
			end
		end
		local glowPart = bp2(Vector3.new(0.2, 0.2, 0.2), Vector3.new(1.5, 3, 0), C(255, 255, 255), Enum.Material.Neon)
		local pl = Instance.new("PointLight") pl.Color = C(200, 120, 255) pl.Range = 10 pl.Brightness = 2 pl.Parent = glowPart
	end,
})

local L = game:GetService("Lighting")
for _, e in ipairs(L:GetChildren()) do if e:IsA("PostEffect") or e:IsA("Atmosphere") or e:IsA("Sky") then e:Destroy() end end
pcall(function() L.Technology = Enum.Technology.Future end)
L.ClockTime = 17.4 L.GeographicLatitude = 30 L.Brightness = 3.2
L.Ambient = C(90, 80, 100) L.OutdoorAmbient = C(150, 130, 140)
L.EnvironmentDiffuseScale = 0.6 L.EnvironmentSpecularScale = 0.4 L.GlobalShadows = true L.ShadowSoftness = 0.3
local at = Instance.new("Atmosphere") at.Density = 0.32 at.Offset = 0.1 at.Color = C(255, 205, 170) at.Decay = C(150, 110, 140) at.Glare = 0.4 at.Haze = 1.6 at.Parent = L
local bl = Instance.new("BloomEffect") bl.Intensity = 0.5 bl.Size = 30 bl.Threshold = 1.6 bl.Parent = L
local cc = Instance.new("ColorCorrectionEffect") cc.Saturation = 0.22 cc.Contrast = 0.12 cc.Brightness = 0.02 cc.TintColor = C(255, 242, 228) cc.Parent = L
local sr = Instance.new("SunRaysEffect") sr.Intensity = 0.08 sr.Spread = 0.6 sr.Parent = L
local dof = Instance.new("DepthOfFieldEffect") dof.FarIntensity = 0.25 dof.FocusDistance = 40 dof.InFocusRadius = 30 dof.NearIntensity = 0 dof.Parent = L

local cam = workspace.CurrentCamera
cam.FieldOfView = 40
cam.CFrame = CFrame.lookAt(Vector3.new(-3.5, 9.5, -33), Vector3.new(2, 6, 6))
print("Rue de Tobi construite !")
