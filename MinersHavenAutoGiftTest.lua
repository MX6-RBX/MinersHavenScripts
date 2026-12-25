local Starlight = loadstring(game:HttpGet("https://raw.nebulasoftworks.xyz/starlight"))()  
local NebulaIcons = loadstring(game:HttpGet("https://raw.nebulasoftworks.xyz/nebula-icon-library-loader"))()


local Set = {
	SelectedToy = "Fidget Spinner-ifier",
	AutoFarmPresents = false,
	PresentFilterValue = 0,
	PresentCenter = nil,
	SiliconExcavator = nil,
	SantaPos = CFrame.new(-66.3480148, 166.769989, 545.25592, -0.971120954, 0.0384490043, -0.235469803, -1.1863187e-05, 0.986921787, 0.161199778, 0.238588259, 0.156547248, -0.958419919),
	Testing= false,
	LastSale = os.time(),
	ItemsOrder = {
		[1] = "Snowflake Wheel",
		[2] = "Aromatic Holidays",
		[3] = "Present Schrodinger",
		[4] = "Candy Cane Cannon",
		[5] = "Candy Cane Cannon",
		[6] = "Santa's Train",
		[7] = "Fruitcake Blaster",
		[8] = "Ice Crusher",
		[9] = "Toy",
		[10] = "Frosted Refiner",
		[11] = "Digital Peppermint Refiner",
		[12] = "Snowflake Suppressor",
		[13] = "Igloo Refiner",
		[14] = "North Star",
		[15] = "Frostbite Chamber",
		[16] = "The Cryolyst",
		[17] = "Santa's Workclock",
		[18] = "Blizzard Predictor",
		[19] = "Ore Wrapper",
	},
}
local Player = game.Players.LocalPlayer
local PlayerTycoon = Player.PlayerTycoon.Value
local Ores = game.Workspace.DroppedParts:FindFirstChild(PlayerTycoon.Name)

local Window = Starlight:CreateWindow({
	Name = "My Script",
	Subtitle = "v1.0",
	Icon = 123456789,

	LoadingSettings = {
		Title = "My Script Hub",
		Subtitle = "Welcome to My Script Hub",
	},

	FileSettings = {
		ConfigFolder = "MyScript"
	},
	DefaultSize = UDim2.new(0,900,0,600)
})
local Looptoggleval = false

Window:CreateHomeTab({
	-- Logic is done this way to not immediately rule out unknown executors.
	-- For example, if Delta is confirmed to break with your script, it can go in Unsupported.
	-- If users use Trigon but you don't have it/unsure whether it works, it can be left out and marked as a maybe

	SupportedExecutors = {}, 
	UnsupportedExecutors = {"Xeno"},

	DiscordInvite = "", -- The Discord Invite Link. Do Not Include discord.gg/ | Only Include the code.
	Backdrop = 0, -- A Custom Image to use for the backdrop. Set to 0 to use the Game's Thumbnail. Defaults To A Roblox Void. Set to a blank image to not use.  

	IconStyle = 2, -- 1 for solid, 2 for outline

	Changelog = {
		-- Pass Tables For Each Update

		{
			Title = "Test Script",
			Date = "25th Dec 2026",
			Description = "Testing out a simplified present script along with new ui",
		}, 
	}
})


local TabSection = Window:CreateTabSection("Chrismas Event")

local Tab = TabSection:CreateTab({
	Name = "Presents",
	Icon = 11419707979,
	Columns = 1,
}, "Tab")
local AutomationBox = Tab:CreateGroupbox({
	Name = "<b>Automation</b>",
	Column = 1,
}, "Auto")

local AutoPresentToggle = AutomationBox:CreateToggle({
	Name = "<b>Auto Farm Presents</b>",
	CurrentValue = false,
	Style = 2,
	Callback = function(Value)
		Set.AutoFarmPresents = Value
	end,
}, "AutoPresent")



local ToyLable = AutomationBox:CreateLabel({
	Name = "<b>Toy Item Using</b>"
}, "TLB")

local ToyDropDown = ToyLable:AddDropdown({
	Options = {"Fidget Spinner-ifier", "Teddy Bear Stuffer","MONSTER TRUCKER!","Video Game Digitalizer"},
	CurrentOptions = {"Fidget Spinner-ifier"},
	Placeholder = "Fidget Spinner-ifier",
	Callback = function(Options)
		Set.SelectedToy  = Options[1]
	end,
}, "TDRP")

AutomationBox:CreateParagraph({
	Name = "<b>Filtering</b>",
	Content = "<i>Filter out will make sure the script doesnt process ores that give a value less than the value set</i>",

}, "Index")


AutomationBox:CreateSlider({
	Name = "<b>Filter Out</b>",
	Range = {0,65},
	Increment = 1,
	Callback = function(Value)
		Set.PresentFilterValue = Value
	end,
}, "FilterOut")

local TestingToggle = AutomationBox:CreateToggle({
	Name = "<b>Testing</b>",
	CurrentValue = false,
	Style = 2,
	Callback = function(Value)
		Set.Testing = Value
	end,
}, "AutoPresent")

local UITheme = Window:CreateTabSection("Theme Section")
local ThemeTab = UITheme:CreateTab({
	Name = "UI Themeing",
	Icon = NebulaIcons:GetIcon('view_in_ar', 'Material'),
	Columns = 1,
}, "UiTheme")

ThemeTab:BuildThemeGroupbox(1)


local function FindGiftItems()
	Set.PresentCenter = PlayerTycoon:FindFirstChild("Present Center")
	Set.SiliconExcavator = PlayerTycoon:FindFirstChild("Silicon Excavator")
end

local function KillOre(Ore)
	Ore.CFrame = PlayerTycoon.Base.CFrame +Vector3.new(0,.5,0)
end
local function HasFireFunction()
	if typeof(fireproximityprompt) == "function" then
		return fireproximityprompt
	end
	if getgenv and typeof(getgenv().fireproximityprompt) == "function" then
		return getgenv().fireproximityprompt
	end
	if getrenv then
		local ok, r = pcall(function() return getrenv().fireproximityprompt end)
		if ok and typeof(r) == "function" then return r end
	end
end
local function FirePrompt(Prompt)
	local fireFn = HasFireFunction()
	fireFn(Prompt,10)
end
local function HoldingGift(Child)
	if not Child or not Child.Parent then return false end
	for i,v in Player.Character.LeftHand:getChildren() do
		if v.Name ~= "WeldJoint" then continue end 
		if v.part0 == Child or v.part1 == Child then
			return true
		end
	end
	return false
end

local function SellPresent(Child)
	if Set.Testing then
	end
	local Char = Player.Character
	task.wait(1)
	Char.HumanoidRootPart.CFrame = Child.CFrame + Vector3.new(0,2,0)
	task.wait(0.5)
	repeat
		FirePrompt(Child:FindFirstChildWhichIsA("ProximityPrompt"),15)
		task.wait(0.1)
	until HoldingGift(Child) == true
	task.wait(0.5)
	Char.HumanoidRootPart.CFrame = Set.SantaPos 
	task.wait(0.5)
	local Santa = workspace.Map:FindFirstChild("SantaModel").Santa
	Char.HumanoidRootPart.CFrame = Santa.Internal.CFrame + Vector3.new(0,3,0)
	local Cooldown = Set.LastSale+15 - os.time()
	if Cooldown >1 then print("Sale Cooldown") end 
	task.wait(Cooldown+0.5)
	repeat 
		FirePrompt(Santa.Internal:FindFirstChildWhichIsA("ProximityPrompt"),15)
		task.wait(0.1)
	until HoldingGift(Child) == false
	Set.LastSale = os.time()
	task.wait(0.5)	
	if not Set.SiliconExcavator or not Set.SiliconExcavator:FindFirstChild("Model") then FindGiftItems() end
	Char.HumanoidRootPart.CFrame = Set.SiliconExcavator.Model.Internal.CFrame + Vector3.new(0,2,0)
	repeat task.wait() until Player.ActiveTycoon.Value and Player.ActiveTycoon.Value.Name == PlayerTycoon.Name
	FirePrompt(Set.SiliconExcavator.Model.Internal:FindFirstChildWhichIsA("ProximityPrompt"),15)
end

local function UpdradeOre(Ore)
	for i,v in Set.ItemsOrder do
		if v == "Toy" then v = Set.SelectedToy end
		local Item = PlayerTycoon:FindFirstChild(v)
		if not Item then continue end
		local Upgrade = Item.Model:FindFirstChild("Upgrade") or Item.Model:FindFirstChild("Upgrader") or Item.Model:FindFirstChild("Scan")
		if not Upgrade then continue end
		if not Ore then continue end 
		Ore.CFrame = Upgrade.CFrame
		wait(0.1)
	end
	Ore.Anchored = true
	task.wait(0.5)
	print(Ore.PresentValue.Value)
	if Ore.PresentValue.Value < Set.PresentFilterValue then print("goodbye") KillOre(Ore) return end
	if not Set.PresentCenter or not Set.PresentCenter:FindFirstChild("Model") then FindGiftItems() end
	Ore.Anchored = false 
	Ore.CFrame = Set.PresentCenter.Model.Lava.CFrame
end

Ores.ChildAdded:Connect(function(Child)
	if not Set.AutoFarmPresents then return end 
	task.wait(0.2)
	if Child:FindFirstChild("PresentValue") then 
		UpdradeOre(Child)
	end
end)

local function CheckForPresent()
	for i,v in game.Workspace:GetChildren() do
		if v.Name == "CreatedPresent" and v:GetAttribute("Owner") == Player.UserId then SellPresent(v) end 

	end
end

game.Workspace.ChildAdded:Connect(function(Child)
	if not Set.AutoFarmPresents then return end 
	if Child.Name == "CreatedPresent" and Child:GetAttribute("Owner") == Player.UserId then
		SellPresent(Child)
	end
end)


	
