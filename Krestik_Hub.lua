local _cloneref = (type(cloneref) == "function") and cloneref or function(obj) return obj end
local function getSafeService(name)
local ok, svc = pcall(function()
return _cloneref(game:GetService(name))
end)
if ok and svc then return svc end
local okRaw, rawSvc = pcall(function()
return game:GetService(name)
end)
return okRaw and rawSvc or nil
end
local Svc = {
Players = getSafeService("Players"),
RunService = getSafeService("RunService"),
UserInputService = getSafeService("UserInputService"),
TweenService = getSafeService("TweenService"),
SoundService = getSafeService("SoundService"),
Workspace = getSafeService("Workspace"),
HttpService = getSafeService("HttpService"),
TeleportService = getSafeService("TeleportService"),
ReplicatedStorage = getSafeService("ReplicatedStorage"),
Lighting = getSafeService("Lighting"),
ProximityPromptService = getSafeService("ProximityPromptService"),
CollectionService = getSafeService("CollectionService"),
LogService = getSafeService("LogService"),
ScriptContext = getSafeService("ScriptContext"),
Stats = getSafeService("Stats")
}
setmetatable(Svc, {
__index = function(tbl, key)
local svc = getSafeService(key)
if svc then
rawset(tbl, key, svc)
end
return svc
end
})
local LocalPlayer = Svc.Players.LocalPlayer
local running = true
local connections = {}
local threads = {}
local currentBind = Enum.KeyCode.RightShift
local menuOpen = true
local FeatureBinds = {}
local ConfigKeyToBindName = {}
local Config = {
Language = "RU",
LangLabel = "\u{420}\u{443}\u{441}\u{441}\u{43A}\u{438}\u{439}",
AntiAFK = true,
AntiCheatBypass = true,
ACStealthLegitMode = true,
ActiveGameMode = "None",
ActiveGameModeLabel = "None",
ThemeColor = Color3.fromRGB(6, 182, 212),
ThemeAccent = Color3.fromRGB(56, 189, 248),
BGColor = Color3.fromRGB(14, 15, 20),
PanelColor = Color3.fromRGB(21, 22, 28),
BorderColor = Color3.fromRGB(22, 78, 99),
CornerRadius = 10,
BgOpacity = 0.96,
StrokeWidth = 1.0,
ItemPaddingY = 8,
SpeedOn = false,
SpeedPower = 48,
SpeedMethod = "Natural Velocity",
AdaptiveSpeed = true,
FlyOn = false,
FlySpeed = 70,
NoClipOn = false,
SmartNoClip = true,
InfJumpOn = false,
JumpOn = false,
JumpPower = 90,
AntiRagdoll = false,
AntiSlip = false,
AutoClickerOn = false,
AutoClickerCPS = 15,
AutoClickerButton = "LMB",
VehicleSpeedOn = false,
VehicleSpeedMethod = "Suspension Safe",
VehicleSpeed = 65,
VehicleJumpOn = false,
VehicleJumpPower = 65,
VehicleFlyOn = false,
VehicleFlySpeed = 100,
VehicleNoFlip = false,
VehicleInstantBrake = false,
AimbotOn = false,
AimbotPart = "Head",
AimbotSmoothness = 0,
AimbotFOV = 150,
AimbotTeamCheck = true,
AimbotWallCheck = true,
AimbotPrediction = false,
AimbotPredictionPower = 1.2,
AimbotBind = "MouseButton2",
AimbotMethod = "Camera CFrame",
AimbotJitter = false,
Triggerbot = false,
NPCAimbotOn = false,
NPCAimbotPart = "Head",
NPCAimbotMethod = "Camera CFrame",
NPCAimbotBind = "Always",
NPCAimbotFOV = 280,
NPCAimbotSmoothness = 0,
NPCAimbotWallCheck = true,
NPCAimbotMaxDist = 1000,
ESPOn = false,
ESPTagsOn = true,
ESPShowTeamRole = true,
ESPColorMode = "Smart Role & Team",
ESPShowHP = true,
ESPBoxesOn = false,
ESPTracers = false,
ESPTeamCheck = false,
ESPDistanceLimit = 25000,
NPCESPOn = false,
NPCESPDistanceLimit = 2500,
ShowFOV = false,
Fullbright = false,
TweenTP = false,
TweenTPSpeed = 120,
ClickTP = false,
DERaceSelect = "Drag Race (Vine Hill)",
DERecordSeconds = 6,
DELapsCount = 0,
DEHoverHeight = 6,
DERecordActive = false,
DEAutoLoop = false,
DEShowCheckpointsESP = false,
StealItemsESP = false,
StealMinRarity = "All (Common+)",
StealMonsterESP = false,
StealExitESP = false,
StealLootHUD = false,
StealAutoCollect = false,
ESPPlayersHUD = false,
EHACShield = true,
EHCameraESP = true,
EHCameraLimit = true,
EHCameraAlertHUD = true,
EHCameraDist = 1800,
AirWalkOn = false,
AirWalkOffset = 0,
BHopOn = false,
BHopSpeed = 52,
DesyncOn = false,
DesyncRate = 120,
HitboxOn = false,
HitboxPart = "Head",
HitboxSize = 6,
HitboxTransparency = 0.7,
AutoParryOn = false,
AutoParryDist = 18,
AutoParryKey = "F",
ESPChams = false,
FreeCamOn = false,
FreeCamSpeed = 65,
WorldVisualsOn = false,
WorldTime = 14,
NoFogBlur = true,
WorldAmbient = "Default",
EHItemESP = true,
EHItemRadius = 350,
StaffDetectorOn = true,
StaffAutoLeave = false,
DashOn = false,
DashPower = 95,
DashCooldown = 0.8,
WallClimbOn = false,
WallClimbSpeed = 38,
AntiVoidOn = false,
AntiVoidHeight = -60,
SwimInAirOn = false,
NoSlowdownOn = false,
SilentAimOn = false,
SilentAimFOV = 160,
SilentAimPart = "Head",
SilentAimHitChance = 85,
TargetHUDOn = false,
RapidFireOn = false,
RapidFireDelay = 0.05,
NoRecoilOn = false,
ReachOn = false,
ReachDistance = 14,
VehicleInfiniteNitro = false,
VehicleGodMode = false,
VehicleDriftTune = false,
VehicleDriftGrip = 0.35,
VehicleWaterDrive = false,
ESPStreamBypass = false,
ESPWeaponOn = true,
ESPSkeletonOn = false,
CrosshairOn = false,
CrosshairSize = 8,
CrosshairGap = 4,
CrosshairDynamic = true,
CameraFOVOn = false,
CameraFOVValue = 90,
ThirdPersonUnlock = false,
OrbitPlayerOn = false,
OrbitRadius = 8,
OrbitSpeed = 4,
AutoCollectOrbs = false,
CollectRadius = 35,
ClickDeleteTool = false,
AntiFlingOn = false,
ActiveArrayListOn = false,
DoorsACShield = true,
DoorsEntityAlert = true,
DoorsDoorESP = true,
DoorsAutoScreech = true,
DoorsAvoidEyes = true,
DoorsAutoCloset = false,
DoorsNoDarkness = true,
BloxStrikeACShield = true,
BSEnemyESP = true,
BSSilentAim = false,
BSFOV = 140,
BSHeadChance = 65,
BSNoRecoilSpread = true,
BSNoFlashSmoke = true,
BSBombESP = true,
BSBunnyHop = false,
MM2ACShield = true,
MM2RoleESP = true,
MM2GunESP = true,
MM2CoinFarm = false,
MM2CoinDelay = 0.35,
ZSSTaskESP = true,
ZSSStatusHUD = true,
ZSSAutoWork = false,
ZSSWorkRadius = 22,
ZSSAutoRefuel = true,
ZSSAutoJanitor = true,
ZSSAutoCashierStock = true,
ZSSAutoRepair = true,
ZSSAutoWalkFarm = false,
TBCustomerESP = true,
TBESPMinStars = 1.0,
TBESPMaxStars = 10.0,
TBESPShowDestination = true,
TBStatusHUD = true,
TBAutoOrders = false,
TBAutoMinStars = 1.0,
TBAutoMaxStars = 10.0,
TBAutoPriority = "Max Stars (\u{41B}\u{443}\u{447}\u{448}\u{438}\u{435} \u{2605})",
TBAutoPickupWait = 0.65,
TBAutoDropoffWait = 0.65,
TBAutoLoop = true,
CRCartFlyOn = false,
CRFlySpeed = 55,
CRSnapOnDisable = true,
CRAlignToRail = true,
CRShowRailGhost = true,
CRRailDropOffset = 0.0,
RCAutoPlay = false,
RCShowBestMove = true,
RCShowHUD = true,
RCSide = "Auto",
RCThinkDepth = 3,
RCMoveDelay = 0.65,
RCHumanize = false,
RCAutoPromotion = true,
RCAutoRematch = false,
RCInputMode = "Auto (Click+Drag)",
SpinBot = false,
SpinSpeed = 20,
LowGravity = false,
GravityValue = 35,
InstantInteract = false,
ChatSpam = false,
SpamText = "KRESTIK HUB V0.9",
JesusWalk = false,
SitSpam = false,
RagdollSelf = false
}
local DefaultConfig = {}
do (function()
for k, v in pairs(Config) do
if type(v) == "number" or type(v) == "boolean" or type(v) == "string" then
DefaultConfig[k] = v
end
end
end)() end
local StealRarityOrder = {
["Common"]    = {rank = 1, label = "COMMON",    color = Color3.fromRGB(185, 192, 204), hex = "#B9C0CC"},
["Uncommon"]  = {rank = 2, label = "UNCOMMON",  color = Color3.fromRGB(34, 197, 94),   hex = "#22C55E"},
["Rare"]      = {rank = 3, label = "RARE",      color = Color3.fromRGB(59, 130, 246),  hex = "#3B82F6"},
["Epic"]      = {rank = 4, label = "EPIC",      color = Color3.fromRGB(168, 85, 247),  hex = "#A855F7"},
["Mythic"]    = {rank = 5, label = "MYTHIC",    color = Color3.fromRGB(239, 68, 68),   hex = "#EF4444"},
["Legendary"] = {rank = 6, label = "LEGENDARY", color = Color3.fromRGB(245, 158, 11),  hex = "#F59E0B"},
["Secret"]    = {rank = 7, label = "SECRET",    color = Color3.fromRGB(255, 0, 230),   hex = "#FF00E6"}
}
local StealMinRankMap = {
["All (Common+)"] = 1,
["Uncommon+"]     = 2,
["Rare+"]         = 3,
["Epic+"]         = 4,
["Mythic+"]       = 5,
["Legendary+"]    = 6,
["Secret Only"]   = 7
}
local Translations = {
EN = {
Title = "KRESTIK HUB V0.9",
TabMovement = "Movement",
TabCombat = "Combat",
TabVehicle = "Vehicle",
TabVisuals = "Visuals",
TabTeleport = "Teleport",
TabDynamic = "Game Mode",
TabUtilities = "Utilities",
TabSystem = "System",
LangLabel = "Language",
ActiveGameModeLabel = "Active Game Mode",
AntiAfk = "Anti-AFK",
AntiAFK = "Anti-AFK",
AntiCheatBypass = "Roblox Anti-Cheat Bypass (v750 Shield)",
ACStealthLegitMode = "Legit Stealth Mode (Zero Metamethod Hooks when idle)",
ACShieldStatusLabel = "Roblox AC Shield: ACTIVE | Intercepted: ",
ACShieldOffLabel = "Roblox AC Shield: DISABLED",
ACReapplyBtn = "Refresh AC Bypass & Clean Hooks",
MenuBind = "Menu Key",
FpsBoost = "Ultra FPS Boost (Potato PC)",
Discord = "Copy Discord Link",
Unload = "Unload Hub",
SpeedOn = "Speed Hack (Anti T-Pose)",
SpeedMethod = "Speed Bypass Method",
SpeedPower = "Speed Power",
AdaptiveSpeed = "Wall & Step Slide Radar",
FlyOn = "Stealth Fly (No Instances)",
FlySpeed = "Fly Speed",
NoClipOn = "Persistent NoClip",
SmartNoClip = "Floor Guard (Prevent Falling)",
InfJumpOn = "Infinite Jump",
JumpOn = "Jump Power",
JumpPower = "Jump Height",
AntiRagdoll = "Anti-Ragdoll",
AntiSlip = "Anti-Slip",
AutoClickerOn = "Auto Clicker",
AutoClickerCPS = "Click Speed (CPS)",
AutoClickerButton = "Click Button",
VehicleSpeedOn = "Vehicle Boost (No Suspension Bug)",
VehicleSpeedMethod = "Vehicle Boost Mode",
VehicleSpeed = "Acceleration Power",
VehicleJumpOn = "Vehicle Jump",
VehicleJumpPower = "Vehicle Jump Height",
VehicleFlyOn = "Vehicle Fly",
VehicleFlySpeed = "Vehicle Fly Speed",
VehicleNoFlip = "Safe Auto-Flip (Suspension Safe)",
VehicleInstantBrake = "Instant Brake (Key B)",
AimbotOn = "Aimbot",
AimbotPart = "Target Part",
AimbotMethod = "Aimbot Method",
AimbotBind = "Activation Key",
AimbotFOV = "Aimbot FOV",
AimbotSmoothness = "Smoothness",
AimbotJitter = "Jitter Aim",
AimbotTeamCheck = "Team Check",
AimbotWallCheck = "Wall Check",
AimbotPrediction = "Prediction",
AimbotPredictionPower = "Prediction Power",
Triggerbot = "Triggerbot",
NPCAimbotOn = "NPC Auto-Aim",
NPCAimbotPart = "NPC Target Part",
NPCAimbotMethod = "NPC Aim Method",
NPCAimbotBind = "NPC Aim Key",
NPCAimbotFOV = "NPC Aim FOV",
NPCAimbotSmoothness = "NPC Smoothness",
NPCAimbotWallCheck = "NPC Wall Check",
NPCAimbotMaxDist = "NPC Max Distance",
ESPOn = "ESP Highlight Enabled",
NPCESPOn = "NPC WH (Name & HP)",
NPCESPDistanceLimit = "NPC WH Max Distance",
ESPTagsOn = "Name & Distance Tags",
ESPShowTeamRole = "Show Team / Role Name",
ESPColorMode = "ESP Color Mode",
ESPShowHP = "Show Health (HP) in Tags",
ESPBoxesOn = "3D ESP Boxes",
ESPTracers = "Tracers",
ShowFOV = "Show FOV Circle",
ESPTeamCheck = "Hide Teammates",
ESPDistanceLimit = "ESP Max Distance",
ESPPlayersHUD = "Players Radar Table (Up to 50)",
Fullbright = "Fullbright (Night Vision)",
TweenTP = "Tween Teleport",
TweenTPSpeed = "Tween Speed",
ClickTP = "Click Teleport (Ctrl + LMB)",
CoordsInput = "Target Coords",
CoordsPlaceholder = "120, 45, -340",
WarpCoordsBtn = "Teleport to Coords",
SaveCoordsBtn = "Save Position",
WarpSavedBtn = "Teleport Saved Position",
WarpRandomBtn = "Teleport to Random",
WarpClosestBtn = "Teleport to Closest",
RejoinBtn = "Rejoin Server",
HopEmptyServerBtn = "Join Lowest Player Server",
CreateNewPublicServerBtn = "Create / Join Empty Public Server",
SavedLocLabel = "Saved Location: ",
None = "None",
DERaceSelect = "Select Race Track",
DERecordSeconds = "Desired Record (Seconds)",
DELapsCount = "Laps Count (0 = Auto by Track)",
DEHoverHeight = "Flight Height Above Road",
DERecordActive = "Fly Route & Set Record (Auto)",
DEAutoLoop = "Auto-Repeat Race (Money Farm)",
DEShowCheckpointsESP = "Race Checkpoints ESP",
DEShowTracksBtn = "Tracks, WR & Min Time Table",
DENotInCarAlert = "Sit in a vehicle before starting a race!",
DEMinClampAlert = "Time raised to safe track minimum: ",
StealScanBtn = "Refresh Loot & Monster Scan",
StealItemsESP = "ESP Items",
StealMinRarity = "Min Rarity Filter",
StealMonsterESP = "ESP Monster / AI Entity",
StealExitESP = "ESP Exit & Vents",
StealLootHUD = "Loot Radar (HUD)",
StealAutoCollect = "Auto-Steal Nearby Items",
StealTpBestBtn = "Teleport to Rarest Item",
StealTpClosestBtn = "Teleport to Closest Item",
StealTpExitBtn = "Teleport to Escape Exit",
StealNoItemAlert = "No matching items found on map!",
StealNoExitAlert = "Escape Exit not found yet!",
EHScanBtn = "Refresh Speed Cameras Scan",
EHCameraESP = "Speed Cameras ESP (Radar Traps)",
EHCameraLimit = "Show Speed Limit (km/h) & Flash Alert",
EHCameraAlertHUD = "Nearest Speed Camera HUD",
EHCameraDist = "Camera ESP Max Distance",
SpinBot = "SpinBot",
SpinSpeed = "Spin Speed",
LowGravity = "Custom Gravity",
GravityValue = "Gravity Value",
InstantInteract = "Instant Interact (0s Hold E)",
ChatSpam = "Chat Spam",
JesusWalk = "Jesus Walk",
SitSpam = "Sit Spam",
RagdollSelf = "Ragdoll Self",
GetTpTool = "Get TP Tool",
ModalTitle = "Key Configurator",
ModalDesc = "Press key for",
ModalClear = "Clear Key",
ModalCancel = "Cancel",
ModalStatusBound = "Bound to: ",
ModalStatusNone = "No key bound",
SettingsBindLabel = "Activation Keybind",
SettingsBindListen = "Press any key...",
CoordsManagerTitle = "Game Waypoints Manager",
WaypointNamePh = "Waypoint name (e.g. Bank)",
WaypointSaveBtn = "+ Save Waypoint",
WaypointEmpty = "No waypoints saved for this game yet.",
AirWalkOn = "Air Walk (Invisible Platform)",
AirWalkOffset = "Platform Height Offset",
AirWalkInfo = "Spawns an invisible solid platform beneath your feet so you can walk across air/gaps safely. Hold Ctrl to lower, Shift to drop.",
BHopOn = "Bunny Hop (Auto Jump)",
BHopSpeed = "BHop Momentum Speed",
BHopInfo = "Hold Space to automatically jump the exact frame you touch the ground, preserving and boosting horizontal speed.",
DesyncOn = "Network Desync (Lag Peek)",
DesyncRate = "Desync Pulse (ms)",
DesyncInfo = "Briefly freezes your replicated network position on the server so you can peek corners and shoot before enemies see you move.",
HitboxOn = "Hitbox Expander",
HitboxPart = "Expanded Part",
HitboxSize = "Hitbox Size (Studs)",
HitboxTransparency = "Hitbox Transparency (0-1)",
AutoParryOn = "Auto Parry / Block",
AutoParryDist = "Parry Trigger Distance",
AutoParryKey = "Parry Key / Button",
ESPChams = "Neon Chams Fill",
FreeCamOn = "FreeCam (Detached Camera)",
FreeCamSpeed = "FreeCam Speed",
WorldVisualsOn = "World Visuals (Time & Fog)",
WorldTime = "Time of Day (0-24)",
NoFogBlur = "Remove Fog & Blur",
WorldAmbient = "Ambient Color Theme",
EHACShield = "Emergency Hamburg AC Shield (Updated)",
EHItemESP = "Loot, Containers & Cash Register ESP",
EHItemRadius = "Loot Scan Radius (Studs)",
StaffDetectorOn = "Staff / Admin Detector",
StaffAutoLeave = "Auto-Leave on Staff Join",
SaveConfigBtn = "Save Config to File",
LoadConfigBtn = "Load Config from File",
ResetConfigBtn = "Reset Default Config",
SearchPlaceholder = "Search features across all tabs...",
ActiveArrayListOn = "Active Features List (HUD)",
DashOn = "Forward Dash (Keybind)",
DashPower = "Dash Impulse Power",
DashCooldown = "Dash Cooldown (sec)",
DashInfo = "Launches your character forward in the direction your camera is facing when pressing the bound key.",
WallClimbOn = "Spider Wall Climb",
WallClimbSpeed = "Climb Speed",
WallClimbInfo = "Allows you to climb up any vertical wall simply by walking into it.",
AntiVoidOn = "Anti-Void (Fall Protection)",
AntiVoidHeight = "Void Trigger Y-Height",
AntiVoidInfo = "Automatically teleports you back to your last safe ground position if you fall below the void height.",
SwimInAirOn = "Swim In Air (Bypass Fly)",
NoSlowdownOn = "No Slowdown (Weapons / Water)",
SilentAimOn = "Silent Aim (No Camera Snap)",
SilentAimFOV = "Silent Aim FOV",
SilentAimPart = "Target Hit Part",
SilentAimHitChance = "Hit Chance (%)",
TargetHUDOn = "Locked Target Card (HUD)",
RapidFireOn = "Rapid Fire / Fast Swing",
RapidFireDelay = "Attack Interval (sec)",
NoRecoilOn = "No Recoil / Camera Shake",
ReachOn = "Melee Weapon Reach",
ReachDistance = "Reach Radius (Studs)",
VehicleInfiniteNitro = "Infinite Nitro / Boost",
VehicleGodMode = "Vehicle GodMode (Anti-Damage)",
VehicleDriftTune = "Drift Tuning",
VehicleDriftGrip = "Lateral Grip Factor",
VehicleWaterDrive = "Drive On Water",
ESPStreamBypass = "Far-Range Streaming Bypass (>2000m)",
ESPWeaponOn = "Show Equipped Weapon / Tool",
ESPSkeletonOn = "Skeleton Lines ESP",
CrosshairOn = "Custom Screen Crosshair",
CrosshairSize = "Crosshair Line Size",
CrosshairGap = "Center Gap",
CrosshairDynamic = "Dynamic Movement Spread",
CameraFOVOn = "Custom Camera FOV",
CameraFOVValue = "Field of View (70-120)",
ThirdPersonUnlock = "Unlock 3rd Person & Max Zoom",
OrbitPlayerOn = "Orbit Closest Player",
OrbitRadius = "Orbit Radius (Studs)",
OrbitSpeed = "Orbit Speed",
AutoCollectOrbs = "Auto-Collect Coins & Drops",
CollectRadius = "Collection Radius",
ClickDeleteTool = "Click Delete (Alt + LMB)",
RestoreDeletedBtn = "Restore Deleted Parts",
AntiFlingOn = "Anti-Fling Protection",
ServerHopNewBtn = "Hop to Random Server",
DoorsACShield = "Doors Anti-Cheat Shield (Spoof)",
DoorsEntityAlert = "Entity Early Warning (Rush/Ambush/Eyes)",
DoorsDoorESP = "Doors, Keys, Levers & Books ESP",
DoorsAutoScreech = "Auto-Counter Screech",
DoorsAvoidEyes = "Auto-Avoid Eyes Damage",
DoorsAutoCloset = "Auto-Hide in Closet (Rush/Ambush)",
DoorsNoDarkness = "Remove Room Darkness",
BloxStrikeACShield = "BloxStrike Anti-Cheat Shield",
BSEnemyESP = "Tactical Enemy ESP (Through Smoke)",
BSSilentAim = "Legit Silent Aim (Raycast Hook)",
BSFOV = "Silent Aim FOV",
BSHeadChance = "Headshot Chance (%)",
BSNoRecoilSpread = "No Recoil & No Spread",
BSNoFlashSmoke = "Anti-Flashbang & Clear Smoke",
BSBombESP = "Bomb (C4) ESP & Timer",
BSBunnyHop = "CS Auto-Strafe BunnyHop",
MM2ACShield = "MM2 Anti-Cheat Shield (Safe Farm)",
MM2RoleESP = "Role ESP (Murderer / Sheriff / Innocent)",
MM2GunESP = "Dropped Gun ESP",
MM2GrabGunBtn = "Grab Dropped Gun Now",
MM2CoinFarm = "Safe Auto Coin Farm",
MM2CoinDelay = "Coin Step Delay (sec)",
MM2ShootMurdererBtn = "Shoot Murderer (Sheriff)",
ZSSScanBtn = "Refresh Station Tasks Scan",
ZSSTaskESP = "Station Tasks ESP (Fuel / Clean / Repair)",
ZSSStatusHUD = "Station Tasks Radar (HUD)",
ZSSAutoWork = "Auto-Complete Nearby Station Tasks",
ZSSWorkRadius = "Auto-Work Radius (Studs)",
ZSSAutoRefuel = "Auto-Refuel & Clean Windshields",
ZSSAutoJanitor = "Auto-Janitor (Stains, Trash & Windows)",
ZSSAutoCashierStock = "Auto-Cashier & Shelf Restock",
ZSSAutoRepair = "Auto-Repair Pumps & Transformer",
ZSSAutoWalkFarm = "Auto-Walk to Tasks (AFK Farm)",
ZSSTpPumpBtn = "Teleport to Gas Pumps",
ZSSTpRegisterBtn = "Teleport to Cash Register",
ZSSTpGarageBtn = "Teleport to Car Repair / Wash",
TBScanBtn = "Refresh Customers Scan",
TBCustomerESP = "Customer ESP (Stars 1.0-10.0 & Payout)",
TBESPMinStars = "Min Star Rating (1.0 - 10.0)",
TBESPMaxStars = "Max Star Rating (1.0 - 10.0)",
TBESPShowDestination = "Highlight Active Dropoff (Finish)",
TBStatusHUD = "Taxi Radar & Stars HUD",
TBAutoOrders = "Auto-Orders (TP Pickup -> TP Finish)",
TBAutoMinStars = "Min Order Rating (1.0 - 10.0)",
TBAutoMaxStars = "Max Order Rating (1.0 - 10.0)",
TBAutoPriority = "Customer Priority",
TBAutoPickupWait = "Pickup Hold Delay (sec)",
TBAutoDropoffWait = "Dropoff Hold Delay (sec)",
TBAutoLoop = "Auto-Repeat Orders (AFK Farm)",
TBTpBestCustomerBtn = "Teleport to Best Matching Customer",
TBTpDestinationBtn = "Teleport to Route Finish (Dropoff)",
CRCartFlyOn = "Level Cart Flight (R = Land on Rails)",
CRCartFlyInfo = "Keeps your cart perfectly level in mid-air without flipping (WASD = fly horizontally, Space/Shift = up/down). Press R or toggle off to calmly center, align, and place the cart onto the nearest rails.",
CRFlySpeed = "Cart Flight Speed",
CRSnapOnDisable = "Auto-Land on Rails When Off",
CRAlignToRail = "Auto-Center & Align to Rails",
CRShowRailGhost = "Highlight Landing Rail Below",
CRRailDropOffset = "Rail Height Offset (Studs)",
RCAutoPlay = "Auto Play (CHESS Bot)",
RCAutoPlayInfo = "Universal built-in Luau chess engine for ALL chess games (2D GUI, 3D tables, FEN, RoChess, Chess Club, Classic Chess, etc.). Uses Negamax + Alpha-Beta + Zobrist TT + Quiescence + Opening Book. Automatically picks the nearest active board, calibrates sprite/mesh IDs, detects your side, and plays legal moves.",
RCShowBestMove = "Show Best Move Arrow Overlay",
RCShowHUD = "CHESS Radar & Eval HUD",
RCSide = "Your Side (Auto / White / Black)",
RCThinkDepth = "Engine Search Depth (1-5)",
RCMoveDelay = "Move Delay (sec)",
RCHumanize = "Humanize Moves (Legit Jitter)",
RCAutoPromotion = "Auto-Promote Pawn to Queen",
RCAutoRematch = "Auto-Rematch / New Game",
RCInputMode = "Move Input Method",
RCScanBtn = "Rescan Board & Recalibrate Pieces",
RCMakeMoveBtn = "Play Best Move Now (Once)",
RCFlipBtn = "Swap Detected Side (W <-> B)",
RCDebugBtn = "Board Diagnostic (F9 + Clipboard)",
SpamTextLabel = "Spam Message",
SpamTextPh = "Text to send..."
},
RU = {
Title = "KRESTIK HUB V0.9",
TabMovement = "\u{414}\u{432}\u{438}\u{436}\u{435}\u{43D}\u{438}\u{435}",
TabCombat = "\u{411}\u{43E}\u{439}",
TabVehicle = "\u{422}\u{440}\u{430}\u{43D}\u{441}\u{43F}\u{43E}\u{440}\u{442}",
TabVisuals = "\u{412}\u{438}\u{437}\u{443}\u{430}\u{43B}\u{44B}",
TabTeleport = "\u{41D}\u{430}\u{432}\u{438}\u{433}\u{430}\u{446}\u{438}\u{44F}",
TabDynamic = "\u{420}\u{435}\u{436}\u{438}\u{43C} \u{438}\u{433}\u{440}\u{44B}",
TabUtilities = "\u{423}\u{442}\u{438}\u{43B}\u{438}\u{442}\u{44B}",
TabSystem = "\u{421}\u{438}\u{441}\u{442}\u{435}\u{43C}\u{430}",
LangLabel = "\u{42F}\u{437}\u{44B}\u{43A} \u{438}\u{43D}\u{442}\u{435}\u{440}\u{444}\u{435}\u{439}\u{441}\u{430}",
ActiveGameModeLabel = "\u{410}\u{43A}\u{442}\u{438}\u{432}\u{43D}\u{44B}\u{439} \u{440}\u{435}\u{436}\u{438}\u{43C} \u{438}\u{433}\u{440}\u{44B}",
AntiAfk = "\u{417}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} \u{43E}\u{442}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{438}\u{44F} (Anti-AFK)",
AntiAFK = "\u{417}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} \u{43E}\u{442}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{438}\u{44F} (Anti-AFK)",
AntiCheatBypass = "\u{41E}\u{431}\u{445}\u{43E}\u{434} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} Roblox (\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{43B}\u{451}\u{43D} \u{43F}\u{43E}\u{434} v750)",
ACStealthLegitMode = "\u{41B}\u{435}\u{433}\u{438}\u{442}-\u{441}\u{442}\u{435}\u{43B}\u{441} \u{440}\u{435}\u{436}\u{438}\u{43C} (\u{41D}\u{435} \u{442}\u{440}\u{43E}\u{433}\u{430}\u{442}\u{44C} \u{43C}\u{435}\u{442}\u{430}\u{43C}\u{435}\u{442}\u{43E}\u{434}\u{44B} \u{432} \u{43F}\u{440}\u{43E}\u{441}\u{442}\u{43E}\u{435})",
ACShieldStatusLabel = "\u{429}\u{438}\u{442} Roblox AC: \u{410}\u{41A}\u{422}\u{418}\u{412}\u{415}\u{41D} | \u{41F}\u{435}\u{440}\u{435}\u{445}\u{432}\u{430}\u{447}\u{435}\u{43D}\u{43E}: ",
ACShieldOffLabel = "\u{429}\u{438}\u{442} Roblox AC: \u{41E}\u{422}\u{41A}\u{41B}\u{42E}\u{427}\u{415}\u{41D}",
ACReapplyBtn = "\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{43E}\u{431}\u{445}\u{43E}\u{434} \u{438} \u{43E}\u{447}\u{438}\u{441}\u{442}\u{438}\u{442}\u{44C} \u{43B}\u{43E}\u{432}\u{443}\u{448}\u{43A}\u{438} AC",
MenuBind = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{43A}\u{43E}\u{43D}\u{441}\u{43E}\u{43B}\u{438} \u{443}\u{43F}\u{440}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{438}\u{44F}",
FpsBoost = "\u{41C}\u{430}\u{43A}\u{441}. FPS Boost (\u{414}\u{43B}\u{44F} \u{441}\u{43B}\u{430}\u{431}\u{44B}\u{445} \u{41F}\u{41A})",
Discord = "\u{421}\u{43A}\u{43E}\u{43F}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C} \u{441}\u{441}\u{44B}\u{43B}\u{43A}\u{443} Discord",
Unload = "\u{41F}\u{43E}\u{43B}\u{43D}\u{43E}\u{441}\u{442}\u{44C}\u{44E} \u{432}\u{44B}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44C} \u{445}\u{430}\u{431}",
SpeedOn = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{43D}\u{43E}\u{439} \u{440}\u{435}\u{436}\u{438}\u{43C} (\u{411}\u{435}\u{437} T-Pose)",
SpeedMethod = "\u{41C}\u{435}\u{442}\u{43E}\u{434} \u{43E}\u{431}\u{445}\u{43E}\u{434}\u{430} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438}",
SpeedPower = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{434}\u{432}\u{438}\u{436}\u{435}\u{43D}\u{438}\u{44F}",
AdaptiveSpeed = "\u{423}\u{43C}\u{43D}\u{43E}\u{435} \u{441}\u{43A}\u{43E}\u{43B}\u{44C}\u{436}\u{435}\u{43D}\u{438}\u{435} \u{432}\u{434}\u{43E}\u{43B}\u{44C} \u{441}\u{442}\u{435}\u{43D}",
FlyOn = "\u{421}\u{43A}\u{440}\u{44B}\u{442}\u{44B}\u{439} \u{43F}\u{43E}\u{43B}\u{435}\u{442} (\u{411}\u{435}\u{437} \u{43E}\u{431}\u{44A}\u{435}\u{43A}\u{442}\u{43E}\u{432})",
FlySpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{43F}\u{435}\u{440}\u{435}\u{43C}\u{435}\u{449}\u{435}\u{43D}\u{438}\u{44F} \u{432} \u{43F}\u{43E}\u{43B}\u{435}\u{442}\u{435}",
NoClipOn = "\u{423}\u{441}\u{438}\u{43B}\u{435}\u{43D}\u{43D}\u{44B}\u{439} NoClip (\u{410}\u{43D}\u{442}\u{438}-\u{441}\u{431}\u{440}\u{43E}\u{441})",
SmartNoClip = "\u{417}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} \u{43F}\u{440}\u{43E}\u{432}\u{430}\u{43B}\u{430} \u{43F}\u{43E}\u{434} \u{43F}\u{43E}\u{43B}",
InfJumpOn = "\u{411}\u{435}\u{441}\u{43A}\u{43E}\u{43D}\u{435}\u{447}\u{43D}\u{44B}\u{439} \u{43F}\u{440}\u{44B}\u{436}\u{43E}\u{43A}",
JumpOn = "\u{41C}\u{43E}\u{434}\u{438}\u{444}\u{438}\u{43A}\u{430}\u{442}\u{43E}\u{440} \u{438}\u{43C}\u{43F}\u{443}\u{43B}\u{44C}\u{441}\u{430} \u{43F}\u{440}\u{44B}\u{436}\u{43A}\u{430}",
JumpPower = "\u{412}\u{44B}\u{441}\u{43E}\u{442}\u{430} \u{438}\u{43C}\u{43F}\u{443}\u{43B}\u{44C}\u{441}\u{430} \u{43F}\u{440}\u{44B}\u{436}\u{43A}\u{430}",
AntiRagdoll = "\u{418}\u{441}\u{43A}\u{43B}\u{44E}\u{447}\u{438}\u{442}\u{44C} \u{43F}\u{430}\u{434}\u{435}\u{43D}\u{438}\u{435} (Anti-Ragdoll)",
AntiSlip = "\u{41F}\u{43E}\u{434}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{438}\u{435} \u{441}\u{43A}\u{43E}\u{43B}\u{44C}\u{436}\u{435}\u{43D}\u{438}\u{44F} (Anti-Slip)",
AutoClickerOn = "\u{410}\u{432}\u{442}\u{43E}-\u{43A}\u{43B}\u{438}\u{43A}\u{435}\u{440} (Auto Clicker)",
AutoClickerCPS = "\u{41A}\u{43B}\u{438}\u{43A}\u{43E}\u{432} \u{432} \u{441}\u{435}\u{43A}\u{443}\u{43D}\u{434}\u{443} (CPS)",
AutoClickerButton = "\u{41A}\u{43D}\u{43E}\u{43F}\u{43A}\u{430} \u{43A}\u{43B}\u{438}\u{43A}\u{430}",
VehicleSpeedOn = "\u{423}\u{441}\u{43A}\u{43E}\u{440}\u{435}\u{43D}\u{438}\u{435} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{44B} (\u{411}\u{435}\u{437} \u{43F}\u{440}\u{43E}\u{441}\u{435}\u{434}\u{430}\u{43D}\u{438}\u{44F})",
VehicleSpeedMethod = "\u{420}\u{435}\u{436}\u{438}\u{43C} \u{443}\u{441}\u{43A}\u{43E}\u{440}\u{435}\u{43D}\u{438}\u{44F} \u{442}\u{430}\u{447}\u{43A}\u{438}",
VehicleSpeed = "\u{421}\u{438}\u{43B}\u{430} \u{440}\u{430}\u{437}\u{433}\u{43E}\u{43D}\u{430} \u{442}\u{430}\u{447}\u{43A}\u{438}",
VehicleJumpOn = "\u{41F}\u{440}\u{44B}\u{436}\u{43E}\u{43A} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{44B}",
VehicleJumpPower = "\u{412}\u{44B}\u{441}\u{43E}\u{442}\u{430} \u{43F}\u{440}\u{44B}\u{436}\u{43A}\u{430} \u{442}\u{430}\u{447}\u{43A}\u{438}",
VehicleFlyOn = "\u{41F}\u{43E}\u{43B}\u{435}\u{442} \u{43D}\u{430} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{435}",
VehicleFlySpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{43F}\u{43E}\u{43B}\u{435}\u{442}\u{430} \u{442}\u{430}\u{447}\u{43A}\u{438}",
VehicleNoFlip = "\u{41C}\u{44F}\u{433}\u{43A}\u{438}\u{439} \u{430}\u{432}\u{442}\u{43E}-\u{43F}\u{435}\u{440}\u{435}\u{432}\u{43E}\u{440}\u{43E}\u{442} (\u{411}\u{435}\u{437} \u{431}\u{430}\u{433}\u{430} \u{43F}\u{43E}\u{434}\u{432}\u{435}\u{441}\u{43A}\u{438})",
VehicleInstantBrake = "\u{41C}\u{433}\u{43D}\u{43E}\u{432}\u{435}\u{43D}\u{43D}\u{44B}\u{439} \u{442}\u{43E}\u{440}\u{43C}\u{43E}\u{437} (\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} B)",
AimbotOn = "\u{410}\u{432}\u{442}\u{43E}\u{43C}\u{430}\u{442}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{430}\u{44F} \u{43D}\u{430}\u{432}\u{43E}\u{434}\u{43A}\u{430} (Aimbot)",
AimbotPart = "\u{41F}\u{440}\u{438}\u{43E}\u{440}\u{438}\u{442}\u{435}\u{442}\u{43D}\u{430}\u{44F} \u{447}\u{430}\u{441}\u{442}\u{44C} \u{442}\u{435}\u{43B}\u{430}",
AimbotMethod = "\u{41C}\u{435}\u{442}\u{43E}\u{434} \u{43D}\u{430}\u{432}\u{435}\u{434}\u{435}\u{43D}\u{438}\u{44F} \u{43F}\u{440}\u{438}\u{446}\u{435}\u{43B}\u{430}",
AimbotBind = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{430}\u{43A}\u{442}\u{438}\u{432}\u{430}\u{446}\u{438}\u{438} \u{430}\u{438}\u{43C}\u{430}",
AimbotFOV = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{437}\u{430}\u{445}\u{432}\u{430}\u{442}\u{430} \u{446}\u{435}\u{43B}\u{438} (FOV)",
AimbotSmoothness = "\u{421}\u{433}\u{43B}\u{430}\u{436}\u{438}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{43D}\u{430}\u{432}\u{43E}\u{434}\u{43A}\u{438}",
AimbotJitter = "\u{41C}\u{438}\u{43A}\u{440}\u{43E}-\u{434}\u{440}\u{43E}\u{436}\u{430}\u{43D}\u{438}\u{435} \u{43F}\u{440}\u{438}\u{446}\u{435}\u{43B}\u{430} (Jitter)",
AimbotTeamCheck = "\u{418}\u{441}\u{43A}\u{43B}\u{44E}\u{447}\u{430}\u{442}\u{44C} \u{441}\u{43E}\u{44E}\u{437}\u{43D}\u{438}\u{43A}\u{43E}\u{432} \u{438}\u{437} \u{446}\u{435}\u{43B}\u{435}\u{439}",
AimbotWallCheck = "\u{41F}\u{440}\u{43E}\u{432}\u{435}\u{440}\u{43A}\u{430} \u{43F}\u{440}\u{435}\u{433}\u{440}\u{430}\u{434} (Raycast)",
AimbotPrediction = "\u{41F}\u{440}\u{435}\u{434}\u{443}\u{433}\u{430}\u{434}\u{44B}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{434}\u{432}\u{438}\u{436}\u{435}\u{43D}\u{438}\u{44F} \u{446}\u{435}\u{43B}\u{438}",
AimbotPredictionPower = "\u{41C}\u{43D}\u{43E}\u{436}\u{438}\u{442}\u{435}\u{43B}\u{44C} \u{43F}\u{440}\u{435}\u{434}\u{443}\u{433}\u{430}\u{434}\u{44B}\u{432}\u{430}\u{43D}\u{438}\u{44F}",
Triggerbot = "\u{410}\u{432}\u{442}\u{43E}\u{43C}\u{430}\u{442}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{438}\u{439} \u{432}\u{44B}\u{441}\u{442}\u{440}\u{435}\u{43B} (Trigger)",
NPCAimbotOn = "\u{410}\u{432}\u{442}\u{43E}\u{43F}\u{440}\u{438}\u{446}\u{435}\u{43B}\u{438}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{43D}\u{430} NPC",
NPCAimbotPart = "\u{427}\u{430}\u{441}\u{442}\u{44C} \u{442}\u{435}\u{43B}\u{430} NPC",
NPCAimbotMethod = "\u{41C}\u{435}\u{442}\u{43E}\u{434} \u{43D}\u{430}\u{432}\u{435}\u{434}\u{435}\u{43D}\u{438}\u{44F} \u{43D}\u{430} NPC",
NPCAimbotBind = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{430}\u{438}\u{43C}\u{430} \u{43D}\u{430} NPC",
NPCAimbotFOV = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{437}\u{430}\u{445}\u{432}\u{430}\u{442}\u{430} NPC (FOV)",
NPCAimbotSmoothness = "\u{421}\u{433}\u{43B}\u{430}\u{436}\u{438}\u{432}\u{430}\u{43D}\u{438}\u{435} (NPC)",
NPCAimbotWallCheck = "\u{41F}\u{440}\u{43E}\u{432}\u{435}\u{440}\u{43A}\u{430} \u{441}\u{442}\u{435}\u{43D} (NPC)",
NPCAimbotMaxDist = "\u{41C}\u{430}\u{43A}\u{441}. \u{434}\u{438}\u{441}\u{442}\u{430}\u{43D}\u{446}\u{438}\u{44F} NPC",
ESPOn = "\u{41F}\u{43E}\u{434}\u{441}\u{432}\u{435}\u{442}\u{43A}\u{430} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{43E}\u{432} (Highlight)",
NPCESPOn = "\u{412}\u{425} \u{43D}\u{430} NPC (\u{41D}\u{430}\u{437}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{438} HP)",
NPCESPDistanceLimit = "\u{41C}\u{430}\u{43A}\u{441}. \u{434}\u{430}\u{43B}\u{44C}\u{43D}\u{43E}\u{441}\u{442}\u{44C} \u{412}\u{425} NPC",
ESPTagsOn = "\u{418}\u{43C}\u{435}\u{43D}\u{430}, \u{434}\u{438}\u{441}\u{442}\u{430}\u{43D}\u{446}\u{438}\u{44F} \u{438} \u{441}\u{442}\u{430}\u{442}\u{443}\u{441}",
ESPShowTeamRole = "\u{41F}\u{43E}\u{43A}\u{430}\u{437}\u{44B}\u{432}\u{430}\u{442}\u{44C} \u{43D}\u{430}\u{437}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{43A}\u{43E}\u{43C}\u{430}\u{43D}\u{434}\u{44B} / \u{440}\u{43E}\u{43B}\u{438}",
ESPColorMode = "\u{420}\u{435}\u{436}\u{438}\u{43C} \u{440}\u{430}\u{441}\u{446}\u{432}\u{435}\u{442}\u{43A}\u{438} ESP",
ESPShowHP = "\u{41E}\u{442}\u{43E}\u{431}\u{440}\u{430}\u{436}\u{430}\u{442}\u{44C} \u{437}\u{434}\u{43E}\u{440}\u{43E}\u{432}\u{44C}\u{435} (HP)",
ESPBoxesOn = "3D \u{413}\u{440}\u{430}\u{43D}\u{438}\u{446}\u{44B} \u{43E}\u{431}\u{44A}\u{435}\u{43A}\u{442}\u{43E}\u{432} (\u{411}\u{43E}\u{43A}\u{441}\u{44B})",
ESPTracers = "\u{41B}\u{438}\u{43D}\u{438}\u{438} \u{434}\u{43E} \u{446}\u{435}\u{43B}\u{435}\u{439} (\u{422}\u{440}\u{430}\u{441}\u{441}\u{435}\u{440}\u{44B})",
ShowFOV = "\u{41E}\u{442}\u{43E}\u{431}\u{440}\u{430}\u{436}\u{430}\u{442}\u{44C} \u{440}\u{430}\u{434}\u{438}\u{443}\u{441} \u{437}\u{430}\u{445}\u{432}\u{430}\u{442}\u{430} \u{430}\u{438}\u{43C}\u{430}",
ESPTeamCheck = "\u{421}\u{43A}\u{440}\u{44B}\u{432}\u{430}\u{442}\u{44C} \u{441}\u{43E}\u{44E}\u{437}\u{43D}\u{438}\u{43A}\u{43E}\u{432}",
ESPDistanceLimit = "\u{41C}\u{430}\u{43A}\u{441}. \u{434}\u{430}\u{43B}\u{44C}\u{43D}\u{43E}\u{441}\u{442}\u{44C} \u{43F}\u{440}\u{43E}\u{440}\u{438}\u{441}\u{43E}\u{432}\u{43A}\u{438} ESP",
ESPPlayersHUD = "\u{422}\u{430}\u{431}\u{43B}\u{438}\u{446}\u{430} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{43E}\u{432} ESP (\u{434}\u{43E} 50 \u{447}\u{435}\u{43B}.)",
Fullbright = "\u{41D}\u{43E}\u{447}\u{43D}\u{43E}\u{435} \u{437}\u{440}\u{435}\u{43D}\u{438}\u{435} (Fullbright)",
TweenTP = "\u{411}\u{435}\u{437}\u{43E}\u{43F}\u{430}\u{441}\u{43D}\u{44B}\u{439} \u{442}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} (Tween)",
TweenTPSpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{431}\u{435}\u{437}\u{43E}\u{43F}\u{430}\u{441}\u{43D}\u{43E}\u{433}\u{43E} \u{442}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442}\u{430}",
ClickTP = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43F}\u{43E} \u{43A}\u{43B}\u{438}\u{43A}\u{443} (Ctrl+\u{41B}\u{41A}\u{41C})",
CoordsInput = "\u{41A}\u{43E}\u{43E}\u{440}\u{434}\u{438}\u{43D}\u{430}\u{442}\u{44B} \u{432}\u{435}\u{43A}\u{442}\u{43E}\u{440}\u{430} (X, Y, Z)",
CoordsPlaceholder = "\u{41F}\u{440}\u{438}\u{43C}\u{435}\u{440}: 120, 45, -340",
WarpCoordsBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C}\u{441}\u{44F} \u{43F}\u{43E} \u{432}\u{435}\u{43A}\u{442}\u{43E}\u{440}\u{443}",
SaveCoordsBtn = "\u{417}\u{430}\u{43F}\u{43E}\u{43C}\u{43D}\u{438}\u{442}\u{44C} \u{442}\u{435}\u{43A}\u{443}\u{449}\u{438}\u{435} \u{43A}\u{43E}\u{43E}\u{440}\u{434}\u{438}\u{43D}\u{430}\u{442}\u{44B}",
WarpSavedBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43D}\u{430} \u{441}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{435}\u{43D}\u{43D}\u{443}\u{44E} \u{442}\u{43E}\u{447}\u{43A}\u{443}",
WarpRandomBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{441}\u{43B}\u{443}\u{447}\u{430}\u{439}\u{43D}\u{43E}\u{43C}\u{443} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{443}",
WarpClosestBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{431}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{435}\u{43C}\u{443} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{443}",
RejoinBtn = "\u{41F}\u{435}\u{440}\u{435}\u{437}\u{430}\u{439}\u{442}\u{438} \u{43D}\u{430} \u{442}\u{435}\u{43A}\u{443}\u{449}\u{438}\u{439} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}",
HopEmptyServerBtn = "\u{41D}\u{430}\u{439}\u{442}\u{438} \u{43F}\u{443}\u{441}\u{442}\u{43E}\u{439} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440} (1 \u{447}\u{435}\u{43B}\u{43E}\u{432}\u{435}\u{43A})",
CreateNewPublicServerBtn = "\u{421}\u{43E}\u{437}\u{434}\u{430}\u{442}\u{44C} / \u{43D}\u{430}\u{439}\u{442}\u{438} \u{43F}\u{443}\u{441}\u{442}\u{43E}\u{439} \u{43F}\u{443}\u{431}\u{43B}\u{438}\u{447}\u{43D}\u{44B}\u{439} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}",
SavedLocLabel = "\u{421}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{435}\u{43D}\u{43D}\u{430}\u{44F} \u{442}\u{43E}\u{447}\u{43A}\u{430}: ",
None = "\u{41E}\u{442}\u{441}\u{443}\u{442}\u{441}\u{442}\u{432}\u{443}\u{435}\u{442}",
DERaceSelect = "\u{412}\u{44B}\u{431}\u{43E}\u{440} \u{433}\u{43E}\u{43D}\u{43A}\u{438}",
DERecordSeconds = "\u{416}\u{435}\u{43B}\u{430}\u{435}\u{43C}\u{44B}\u{439} \u{440}\u{435}\u{43A}\u{43E}\u{440}\u{434} (\u{432} \u{441}\u{435}\u{43A}\u{443}\u{43D}\u{434}\u{430}\u{445})",
DELapsCount = "\u{41A}\u{43E}\u{43B}-\u{432}\u{43E} \u{43A}\u{440}\u{443}\u{433}\u{43E}\u{432} (0 = \u{410}\u{432}\u{442}\u{43E})",
DEHoverHeight = "\u{412}\u{44B}\u{441}\u{43E}\u{442}\u{430} \u{43F}\u{43E}\u{43B}\u{435}\u{442}\u{430} \u{43D}\u{430}\u{434} \u{434}\u{43E}\u{440}\u{43E}\u{433}\u{43E}\u{439}",
DERecordActive = "\u{41F}\u{43E}\u{43B}\u{435}\u{442} \u{43F}\u{43E} \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{430}\u{43C} (\u{420}\u{435}\u{43A}\u{43E}\u{440}\u{434})",
DEAutoLoop = "\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{43E}\u{432}\u{442}\u{43E}\u{440} \u{433}\u{43E}\u{43D}\u{43A}\u{438} (\u{424}\u{430}\u{440}\u{43C} \u{434}\u{435}\u{43D}\u{435}\u{433})",
DEShowCheckpointsESP = "\u{41F}\u{43E}\u{434}\u{441}\u{432}\u{435}\u{442}\u{43A}\u{430} \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{43E}\u{432} \u{433}\u{43E}\u{43D}\u{43A}\u{438} (ESP)",
DEShowTracksBtn = "\u{422}\u{430}\u{431}\u{43B}\u{438}\u{446}\u{430} \u{433}\u{43E}\u{43D}\u{43E}\u{43A}, WR \u{438} \u{43C}\u{438}\u{43D}\u{438}\u{43C}\u{443}\u{43C}\u{43E}\u{432}",
DENotInCarAlert = "\u{421}\u{44F}\u{434}\u{44C}\u{442}\u{435} \u{432} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{443} \u{43F}\u{435}\u{440}\u{435}\u{434} \u{437}\u{430}\u{43F}\u{443}\u{441}\u{43A}\u{43E}\u{43C} \u{440}\u{435}\u{43A}\u{43E}\u{440}\u{434}\u{430}!",
DEMinClampAlert = "\u{412}\u{440}\u{435}\u{43C}\u{44F} \u{43F}\u{43E}\u{434}\u{43D}\u{44F}\u{442}\u{43E} \u{434}\u{43E} \u{431}\u{435}\u{437}\u{43E}\u{43F}\u{430}\u{441}\u{43D}\u{43E}\u{433}\u{43E} \u{43C}\u{438}\u{43D}\u{438}\u{43C}\u{443}\u{43C}\u{430} \u{442}\u{440}\u{430}\u{441}\u{441}\u{44B}: ",
StealScanBtn = "\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{441}\u{43A}\u{430}\u{43D} \u{43B}\u{443}\u{442}\u{430} \u{438} \u{43C}\u{43E}\u{43D}\u{441}\u{442}\u{440}\u{430}",
StealItemsESP = "ESP \u{41F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{43E}\u{432}",
StealMinRarity = "\u{41C}\u{438}\u{43D}. \u{440}\u{435}\u{434}\u{43A}\u{43E}\u{441}\u{442}\u{44C} \u{434}\u{43B}\u{44F} ESP",
StealMonsterESP = "ESP \u{41C}\u{43E}\u{43D}\u{441}\u{442}\u{440}\u{430} (\u{418}\u{418})",
StealExitESP = "ESP \u{412}\u{44B}\u{445}\u{43E}\u{434}\u{430} \u{438} \u{412}\u{435}\u{43D}\u{442}\u{438}\u{43B}\u{44F}\u{446}\u{438}\u{439}",
StealLootHUD = "\u{420}\u{430}\u{434}\u{430}\u{440} \u{43B}\u{443}\u{442}\u{430} (HUD)",
StealAutoCollect = "\u{410}\u{432}\u{442}\u{43E}-\u{43A}\u{440}\u{430}\u{436}\u{430} \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{43E}\u{432} \u{440}\u{44F}\u{434}\u{43E}\u{43C}",
StealTpBestBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{441}\u{430}\u{43C}\u{43E}\u{43C}\u{443} \u{440}\u{435}\u{434}\u{43A}\u{43E}\u{43C}\u{443} \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{443}",
StealTpClosestBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{431}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{435}\u{43C}\u{443} \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{443}",
StealTpExitBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{412}\u{44B}\u{445}\u{43E}\u{434}\u{443} (\u{41F}\u{43E}\u{431}\u{435}\u{433})",
StealNoItemAlert = "\u{41F}\u{43E}\u{434}\u{445}\u{43E}\u{434}\u{44F}\u{449}\u{438}\u{435} \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{44B} \u{43D}\u{430} \u{43A}\u{430}\u{440}\u{442}\u{435} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{44B}!",
StealNoExitAlert = "\u{412}\u{44B}\u{445}\u{43E}\u{434} \u{441} \u{43A}\u{430}\u{440}\u{442}\u{44B} \u{43F}\u{43E}\u{43A}\u{430} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}!",
EHScanBtn = "\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{441}\u{43A}\u{430}\u{43D} \u{43A}\u{430}\u{43C}\u{435}\u{440} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438}",
EHCameraESP = "ESP \u{41A}\u{430}\u{43C}\u{435}\u{440} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438} (\u{420}\u{430}\u{434}\u{430}\u{440}\u{44B})",
EHCameraLimit = "\u{41B}\u{438}\u{43C}\u{438}\u{442} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438} (\u{43A}\u{43C}/\u{447}) \u{438} \u{437}\u{43E}\u{43D}\u{430} \u{432}\u{441}\u{43F}\u{44B}\u{448}\u{43A}\u{438}",
EHCameraAlertHUD = "HUD \u{411}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{435}\u{439} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{44B} \u{438} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438}",
EHCameraDist = "\u{41C}\u{430}\u{43A}\u{441}. \u{434}\u{430}\u{43B}\u{44C}\u{43D}\u{43E}\u{441}\u{442}\u{44C} ESP \u{43A}\u{430}\u{43C}\u{435}\u{440}",
SpinBot = "\u{412}\u{440}\u{430}\u{449}\u{435}\u{43D}\u{438}\u{435} \u{43A}\u{43E}\u{440}\u{43F}\u{443}\u{441}\u{430} (SpinBot)",
SpinSpeed = "\u{423}\u{433}\u{43B}\u{43E}\u{432}\u{430}\u{44F} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{432}\u{440}\u{430}\u{449}\u{435}\u{43D}\u{438}\u{44F}",
LowGravity = "\u{41F}\u{435}\u{440}\u{435}\u{43E}\u{43F}\u{440}\u{435}\u{434}\u{435}\u{43B}\u{435}\u{43D}\u{438}\u{435} \u{433}\u{440}\u{430}\u{432}\u{438}\u{442}\u{430}\u{446}\u{438}\u{438}",
GravityValue = "\u{421}\u{438}\u{43B}\u{430} \u{433}\u{440}\u{430}\u{432}\u{438}\u{442}\u{430}\u{446}\u{438}\u{438} \u{43F}\u{43B}\u{435}\u{439}\u{441}\u{430}",
InstantInteract = "\u{41C}\u{433}\u{43D}\u{43E}\u{432}\u{435}\u{43D}\u{43D}\u{43E}\u{435} \u{434}\u{435}\u{439}\u{441}\u{442}\u{432}\u{438}\u{435} (\u{411}\u{435}\u{437} \u{437}\u{430}\u{436}\u{430}\u{442}\u{438}\u{44F} E)",
ChatSpam = "\u{410}\u{432}\u{442}\u{43E}\u{43C}\u{430}\u{442}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{438}\u{439} \u{441}\u{43F}\u{430}\u{43C} \u{432} \u{447}\u{430}\u{442}",
JesusWalk = "\u{425}\u{43E}\u{436}\u{434}\u{435}\u{43D}\u{438}\u{435} \u{43F}\u{43E} \u{43F}\u{43E}\u{432}\u{435}\u{440}\u{445}\u{43D}\u{43E}\u{441}\u{442}\u{438} \u{432}\u{43E}\u{434}\u{44B}",
SitSpam = "\u{411}\u{44B}\u{441}\u{442}\u{440}\u{43E}\u{435} \u{43F}\u{440}\u{438}\u{441}\u{435}\u{434}\u{430}\u{43D}\u{438}\u{435} (T-Bag)",
RagdollSelf = "\u{421}\u{438}\u{43C}\u{443}\u{43B}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C} \u{43F}\u{435}\u{440}\u{435}\u{43B}\u{43E}\u{43C} \u{43A}\u{43E}\u{441}\u{442}\u{435}\u{439}",
GetTpTool = "\u{412}\u{44B}\u{434}\u{430}\u{442}\u{44C} \u{438}\u{43D}\u{441}\u{442}\u{440}\u{443}\u{43C}\u{435}\u{43D}\u{442} \u{442}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442}\u{430}\u{446}\u{438}\u{438}",
ModalTitle = "\u{41D}\u{430}\u{441}\u{442}\u{440}\u{43E}\u{439}\u{43A}\u{430} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{438}",
ModalDesc = "\u{41D}\u{430}\u{436}\u{43C}\u{438}\u{442}\u{435} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{443} \u{434}\u{43B}\u{44F} \u{43F}\u{440}\u{438}\u{432}\u{44F}\u{437}\u{43A}\u{438} \u{444}\u{443}\u{43D}\u{43A}\u{446}\u{438}\u{438}",
ModalClear = "\u{41E}\u{447}\u{438}\u{441}\u{442}\u{438}\u{442}\u{44C} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{443}",
ModalCancel = "\u{41E}\u{442}\u{43C}\u{435}\u{43D}\u{430}",
ModalStatusBound = "\u{41F}\u{440}\u{438}\u{432}\u{44F}\u{437}\u{430}\u{43D}\u{43E} \u{43A}: ",
ModalStatusNone = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{43D}\u{435} \u{437}\u{430}\u{434}\u{430}\u{43D}\u{430}",
SettingsBindLabel = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{430}\u{43A}\u{442}\u{438}\u{432}\u{430}\u{446}\u{438}\u{438} (Bind)",
SettingsBindListen = "\u{41D}\u{430}\u{436}\u{43C}\u{438}\u{442}\u{435} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{443}...",
CoordsManagerTitle = "\u{41C}\u{435}\u{43D}\u{435}\u{434}\u{436}\u{435}\u{440} \u{442}\u{43E}\u{447}\u{435}\u{43A} \u{434}\u{43B}\u{44F} \u{44D}\u{442}\u{43E}\u{439} \u{438}\u{433}\u{440}\u{44B}",
WaypointNamePh = "\u{41D}\u{430}\u{437}\u{432}\u{430}\u{43D}\u{438}\u{435} (\u{43D}\u{430}\u{43F}\u{440}. \u{411}\u{430}\u{43D}\u{43A} / \u{411}\u{430}\u{437}\u{430})",
WaypointSaveBtn = "+ \u{421}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{438}\u{442}\u{44C} \u{442}\u{43E}\u{447}\u{43A}\u{443}",
WaypointEmpty = "\u{414}\u{43B}\u{44F} \u{44D}\u{442}\u{43E}\u{439} \u{438}\u{433}\u{440}\u{44B} \u{43F}\u{43E}\u{43A}\u{430} \u{43D}\u{435}\u{442} \u{441}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{451}\u{43D}\u{43D}\u{44B}\u{445} \u{442}\u{43E}\u{447}\u{435}\u{43A}.",
AirWalkOn = "\u{425}\u{43E}\u{434}\u{44C}\u{431}\u{430} \u{43F}\u{43E} \u{432}\u{43E}\u{437}\u{434}\u{443}\u{445}\u{443} (Air Walk)",
AirWalkOffset = "\u{421}\u{43C}\u{435}\u{449}\u{435}\u{43D}\u{438}\u{435} \u{432}\u{44B}\u{441}\u{43E}\u{442}\u{44B} \u{43F}\u{43B}\u{430}\u{442}\u{444}\u{43E}\u{440}\u{43C}\u{44B}",
AirWalkInfo = "\u{421}\u{43E}\u{437}\u{434}\u{430}\u{451}\u{442} \u{43D}\u{435}\u{432}\u{438}\u{434}\u{438}\u{43C}\u{443}\u{44E} \u{442}\u{432}\u{451}\u{440}\u{434}\u{443}\u{44E} \u{43F}\u{43B}\u{430}\u{442}\u{444}\u{43E}\u{440}\u{43C}\u{443} \u{43F}\u{440}\u{44F}\u{43C}\u{43E} \u{43F}\u{43E}\u{434} \u{43D}\u{43E}\u{433}\u{430}\u{43C}\u{438}, \u{43F}\u{43E}\u{437}\u{432}\u{43E}\u{43B}\u{44F}\u{44F} \u{438}\u{434}\u{442}\u{438} \u{43F}\u{43E} \u{432}\u{43E}\u{437}\u{434}\u{443}\u{445}\u{443} \u{431}\u{435}\u{437} \u{43F}\u{430}\u{43B}\u{435}\u{432}\u{43D}\u{43E}\u{433}\u{43E} \u{43F}\u{43E}\u{43B}\u{451}\u{442}\u{430}. Ctrl \u{2014} \u{43D}\u{438}\u{436}\u{435}, Shift \u{2014} \u{441}\u{43F}\u{440}\u{44B}\u{433}\u{43D}\u{443}\u{442}\u{44C}.",
BHopOn = "\u{410}\u{432}\u{442}\u{43E}-\u{440}\u{430}\u{441}\u{43F}\u{440}\u{44B}\u{436}\u{43A}\u{430} (Bunny Hop)",
BHopSpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{438}\u{43D}\u{435}\u{440}\u{446}\u{438}\u{438} BHop",
BHopInfo = "\u{41F}\u{440}\u{438} \u{437}\u{430}\u{436}\u{430}\u{442}\u{43E}\u{43C} \u{41F}\u{440}\u{43E}\u{431}\u{435}\u{43B}\u{435} \u{430}\u{432}\u{442}\u{43E}\u{43C}\u{430}\u{442}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{438} \u{43F}\u{440}\u{44B}\u{433}\u{430}\u{435}\u{442} \u{432} \u{43C}\u{43E}\u{43C}\u{435}\u{43D}\u{442} \u{43A}\u{430}\u{441}\u{430}\u{43D}\u{438}\u{44F} \u{437}\u{435}\u{43C}\u{43B}\u{438}, \u{441}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{44F}\u{44F} \u{438} \u{440}\u{430}\u{437}\u{433}\u{43E}\u{43D}\u{44F}\u{44F} \u{433}\u{43E}\u{440}\u{438}\u{437}\u{43E}\u{43D}\u{442}\u{430}\u{43B}\u{44C}\u{43D}\u{443}\u{44E} \u{438}\u{43D}\u{435}\u{440}\u{446}\u{438}\u{44E}.",
DesyncOn = "\u{420}\u{430}\u{441}\u{441}\u{438}\u{43D}\u{445}\u{440}\u{43E}\u{43D} \u{43F}\u{43E}\u{437}\u{438}\u{446}\u{438}\u{438} (Desync)",
DesyncRate = "\u{418}\u{43C}\u{43F}\u{443}\u{43B}\u{44C}\u{441} \u{440}\u{430}\u{441}\u{441}\u{438}\u{43D}\u{445}\u{440}\u{43E}\u{43D}\u{430} (\u{43C}\u{441})",
DesyncInfo = "\u{41A}\u{440}\u{430}\u{442}\u{43A}\u{43E}\u{432}\u{440}\u{435}\u{43C}\u{435}\u{43D}\u{43D}\u{43E} \u{437}\u{430}\u{43C}\u{43E}\u{440}\u{430}\u{436}\u{438}\u{432}\u{430}\u{435}\u{442} \u{442}\u{432}\u{43E}\u{44E} \u{441}\u{435}\u{442}\u{435}\u{432}\u{443}\u{44E} \u{43F}\u{43E}\u{437}\u{438}\u{446}\u{438}\u{44E} \u{434}\u{43B}\u{44F} \u{434}\u{440}\u{443}\u{433}\u{438}\u{445} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{43E}\u{432}, \u{43F}\u{43E}\u{437}\u{432}\u{43E}\u{43B}\u{44F}\u{44F} \u{432}\u{44B}\u{445}\u{43E}\u{434}\u{438}\u{442}\u{44C} \u{438}\u{437}-\u{437}\u{430} \u{443}\u{433}\u{43B}\u{430} \u{438} \u{441}\u{442}\u{440}\u{435}\u{43B}\u{44F}\u{442}\u{44C} \u{43F}\u{435}\u{440}\u{432}\u{44B}\u{43C}.",
HitboxOn = "\u{420}\u{430}\u{441}\u{448}\u{438}\u{440}\u{438}\u{442}\u{435}\u{43B}\u{44C} \u{445}\u{438}\u{442}\u{431}\u{43E}\u{43A}\u{441}\u{43E}\u{432} (Hitbox)",
HitboxPart = "\u{427}\u{430}\u{441}\u{442}\u{44C} \u{442}\u{435}\u{43B}\u{430} \u{434}\u{43B}\u{44F} \u{445}\u{438}\u{442}\u{431}\u{43E}\u{43A}\u{441}\u{430}",
HitboxSize = "\u{420}\u{430}\u{437}\u{43C}\u{435}\u{440} \u{445}\u{438}\u{442}\u{431}\u{43E}\u{43A}\u{441}\u{430} (Studs)",
HitboxTransparency = "\u{41F}\u{440}\u{43E}\u{437}\u{440}\u{430}\u{447}\u{43D}\u{43E}\u{441}\u{442}\u{44C} (0 - \u{432}\u{438}\u{434}\u{435}\u{43D}, 1 - \u{441}\u{43A}\u{440}\u{44B}\u{442})",
AutoParryOn = "\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{430}\u{440}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{43D}\u{438}\u{435} (Auto Parry)",
AutoParryDist = "\u{414}\u{438}\u{441}\u{442}\u{430}\u{43D}\u{446}\u{438}\u{44F} \u{441}\u{440}\u{430}\u{431}\u{430}\u{442}\u{44B}\u{432}\u{430}\u{43D}\u{438}\u{44F}",
AutoParryKey = "\u{41A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{431}\u{43B}\u{43E}\u{43A}\u{430} / \u{443}\u{434}\u{430}\u{440}\u{430}",
ESPChams = "\u{41D}\u{435}\u{43E}\u{43D}\u{43E}\u{432}\u{44B}\u{435} \u{427}\u{430}\u{43C}\u{441}\u{44B} (Chams)",
FreeCamOn = "\u{421}\u{432}\u{43E}\u{431}\u{43E}\u{434}\u{43D}\u{430}\u{44F} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{430} (FreeCam)",
FreeCamSpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{441}\u{432}\u{43E}\u{431}\u{43E}\u{434}\u{43D}\u{43E}\u{439} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{44B}",
WorldVisualsOn = "\u{410}\u{442}\u{43C}\u{43E}\u{441}\u{444}\u{435}\u{440}\u{430} \u{43C}\u{438}\u{440}\u{430} (World Visuals)",
WorldTime = "\u{412}\u{440}\u{435}\u{43C}\u{44F} \u{441}\u{443}\u{442}\u{43E}\u{43A} (0-24)",
NoFogBlur = "\u{423}\u{431}\u{440}\u{430}\u{442}\u{44C} \u{442}\u{443}\u{43C}\u{430}\u{43D} \u{438} \u{440}\u{430}\u{437}\u{43C}\u{44B}\u{442}\u{438}\u{435}",
WorldAmbient = "\u{426}\u{432}\u{435}\u{442}\u{43E}\u{432}\u{43E}\u{439} \u{444}\u{438}\u{43B}\u{44C}\u{442}\u{440} \u{43C}\u{438}\u{440}\u{430}",
EHACShield = "\u{416}\u{451}\u{441}\u{442}\u{43A}\u{438}\u{439} \u{43E}\u{431}\u{445}\u{43E}\u{434} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} EH (\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{43B}\u{451}\u{43D})",
EHItemESP = "ESP \u{41B}\u{443}\u{442}\u{430} \u{43A}\u{43E}\u{43D}\u{442}\u{435}\u{439}\u{43D}\u{435}\u{440}\u{43E}\u{432} \u{438} \u{41A}\u{430}\u{441}\u{441} ($)",
EHItemRadius = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{43F}\u{43E}\u{438}\u{441}\u{43A}\u{430} \u{43B}\u{443}\u{442}\u{430} (Studs)",
StaffDetectorOn = "\u{414}\u{435}\u{442}\u{435}\u{43A}\u{442}\u{43E}\u{440} \u{430}\u{434}\u{43C}\u{438}\u{43D}\u{43E}\u{432} \u{438} \u{43C}\u{43E}\u{434}\u{435}\u{440}\u{430}\u{442}\u{43E}\u{440}\u{43E}\u{432}",
StaffAutoLeave = "\u{410}\u{432}\u{442}\u{43E}-\u{432}\u{44B}\u{445}\u{43E}\u{434} \u{43F}\u{440}\u{438} \u{432}\u{445}\u{43E}\u{434}\u{435} \u{430}\u{434}\u{43C}\u{438}\u{43D}\u{430}",
SaveConfigBtn = "\u{421}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{438}\u{442}\u{44C} \u{43A}\u{43E}\u{43D}\u{444}\u{438}\u{433} \u{432} \u{444}\u{430}\u{439}\u{43B}",
LoadConfigBtn = "\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44C} \u{43A}\u{43E}\u{43D}\u{444}\u{438}\u{433} \u{438}\u{437} \u{444}\u{430}\u{439}\u{43B}\u{430}",
ResetConfigBtn = "\u{421}\u{431}\u{440}\u{43E}\u{441}\u{438}\u{442}\u{44C} \u{43A}\u{43E}\u{43D}\u{444}\u{438}\u{433} \u{43F}\u{43E} \u{443}\u{43C}\u{43E}\u{43B}\u{447}\u{430}\u{43D}\u{438}\u{44E}",
SearchPlaceholder = "\u{41F}\u{43E}\u{438}\u{441}\u{43A} \u{43F}\u{43E} \u{432}\u{441}\u{435}\u{43C} \u{444}\u{443}\u{43D}\u{43A}\u{446}\u{438}\u{44F}\u{43C} \u{43C}\u{435}\u{43D}\u{44E}...",
ActiveArrayListOn = "\u{421}\u{43F}\u{438}\u{441}\u{43E}\u{43A} \u{430}\u{43A}\u{442}\u{438}\u{432}\u{43D}\u{44B}\u{445} \u{444}\u{443}\u{43D}\u{43A}\u{446}\u{438}\u{439} (HUD)",
DashOn = "\u{420}\u{44B}\u{432}\u{43E}\u{43A} \u{432}\u{43F}\u{435}\u{440}\u{451}\u{434} \u{43F}\u{43E} \u{431}\u{438}\u{43D}\u{434}\u{443} (Dash)",
DashPower = "\u{421}\u{438}\u{43B}\u{430} \u{438}\u{43C}\u{43F}\u{443}\u{43B}\u{44C}\u{441}\u{430} \u{440}\u{44B}\u{432}\u{43A}\u{430}",
DashCooldown = "\u{41F}\u{435}\u{440}\u{435}\u{437}\u{430}\u{440}\u{44F}\u{434}\u{43A}\u{430} \u{440}\u{44B}\u{432}\u{43A}\u{430} (\u{441}\u{435}\u{43A})",
DashInfo = "\u{414}\u{435}\u{43B}\u{430}\u{435}\u{442} \u{440}\u{435}\u{437}\u{43A}\u{438}\u{439} \u{440}\u{44B}\u{432}\u{43E}\u{43A} \u{432}\u{43F}\u{435}\u{440}\u{451}\u{434} \u{43F}\u{43E} \u{43D}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{438}\u{44E} \u{432}\u{437}\u{433}\u{43B}\u{44F}\u{434}\u{430} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{44B} \u{43F}\u{440}\u{438} \u{43D}\u{430}\u{436}\u{430}\u{442}\u{438}\u{438} \u{437}\u{430}\u{434}\u{430}\u{43D}\u{43D}\u{43E}\u{439} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{438}.",
WallClimbOn = "\u{41F}\u{430}\u{440}\u{43A}\u{443}\u{440} \u{43F}\u{43E} \u{441}\u{442}\u{435}\u{43D}\u{430}\u{43C} (Wall Climb)",
WallClimbSpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{43F}\u{43E}\u{434}\u{44A}\u{451}\u{43C}\u{430} \u{43F}\u{43E} \u{441}\u{442}\u{435}\u{43D}\u{435}",
WallClimbInfo = "\u{41F}\u{43E}\u{437}\u{432}\u{43E}\u{43B}\u{44F}\u{435}\u{442} \u{432}\u{437}\u{431}\u{438}\u{440}\u{430}\u{442}\u{44C}\u{441}\u{44F} \u{432}\u{432}\u{435}\u{440}\u{445} \u{43F}\u{43E} \u{43B}\u{44E}\u{431}\u{44B}\u{43C} \u{432}\u{435}\u{440}\u{442}\u{438}\u{43A}\u{430}\u{43B}\u{44C}\u{43D}\u{44B}\u{43C} \u{441}\u{442}\u{435}\u{43D}\u{430}\u{43C}, \u{43F}\u{440}\u{43E}\u{441}\u{442}\u{43E} \u{443}\u{43F}\u{438}\u{440}\u{430}\u{44F}\u{441}\u{44C} \u{432} \u{43D}\u{438}\u{445} \u{43F}\u{440}\u{438} \u{445}\u{43E}\u{434}\u{44C}\u{431}\u{435}.",
AntiVoidOn = "\u{417}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} \u{43F}\u{440}\u{43E}\u{43F}\u{430}\u{441}\u{442}\u{438} (Anti-Void)",
AntiVoidHeight = "\u{412}\u{44B}\u{441}\u{43E}\u{442}\u{430} \u{441}\u{440}\u{430}\u{431}\u{430}\u{442}\u{44B}\u{432}\u{430}\u{43D}\u{438}\u{44F} (Y)",
AntiVoidInfo = "\u{41C}\u{433}\u{43D}\u{43E}\u{432}\u{435}\u{43D}\u{43D}\u{43E} \u{432}\u{43E}\u{437}\u{432}\u{440}\u{430}\u{449}\u{430}\u{435}\u{442} \u{43F}\u{435}\u{440}\u{441}\u{43E}\u{43D}\u{430}\u{436}\u{430} \u{43D}\u{430} \u{43F}\u{43E}\u{441}\u{43B}\u{435}\u{434}\u{43D}\u{44E}\u{44E} \u{442}\u{432}\u{451}\u{440}\u{434}\u{443}\u{44E} \u{43F}\u{43E}\u{432}\u{435}\u{440}\u{445}\u{43D}\u{43E}\u{441}\u{442}\u{44C}, \u{435}\u{441}\u{43B}\u{438} \u{442}\u{44B} \u{443}\u{43F}\u{430}\u{43B} \u{43D}\u{438}\u{436}\u{435} \u{437}\u{430}\u{434}\u{430}\u{43D}\u{43D}\u{43E}\u{439} \u{432}\u{44B}\u{441}\u{43E}\u{442}\u{44B}.",
SwimInAirOn = "\u{41F}\u{43B}\u{430}\u{432}\u{430}\u{43D}\u{438}\u{435} \u{432} \u{432}\u{43E}\u{437}\u{434}\u{443}\u{445}\u{435} (Swim Fly)",
NoSlowdownOn = "\u{411}\u{435}\u{437} \u{437}\u{430}\u{43C}\u{435}\u{434}\u{43B}\u{435}\u{43D}\u{438}\u{44F} (No Slowdown)",
SilentAimOn = "\u{422}\u{438}\u{445}\u{438}\u{439} \u{430}\u{438}\u{43C} (Silent Aim)",
SilentAimFOV = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} Silent Aim (FOV)",
SilentAimPart = "\u{427}\u{430}\u{441}\u{442}\u{44C} \u{442}\u{435}\u{43B}\u{430} \u{434}\u{43B}\u{44F} \u{43F}\u{43E}\u{43F}\u{430}\u{434}\u{430}\u{43D}\u{438}\u{44F}",
SilentAimHitChance = "\u{428}\u{430}\u{43D}\u{441} \u{43F}\u{43E}\u{43F}\u{430}\u{434}\u{430}\u{43D}\u{438}\u{44F} (%)",
TargetHUDOn = "\u{41A}\u{430}\u{440}\u{442}\u{43E}\u{447}\u{43A}\u{430} \u{446}\u{435}\u{43B}\u{438} (Target HUD)",
RapidFireOn = "\u{411}\u{44B}\u{441}\u{442}\u{440}\u{430}\u{44F} \u{441}\u{442}\u{440}\u{435}\u{43B}\u{44C}\u{431}\u{430} / \u{443}\u{434}\u{430}\u{440}\u{44B} (Rapid Fire)",
RapidFireDelay = "\u{417}\u{430}\u{434}\u{435}\u{440}\u{436}\u{43A}\u{430} \u{43C}\u{435}\u{436}\u{434}\u{443} \u{443}\u{434}\u{430}\u{440}\u{430}\u{43C}\u{438} (\u{441}\u{435}\u{43A})",
NoRecoilOn = "\u{423}\u{431}\u{440}\u{430}\u{442}\u{44C} \u{43E}\u{442}\u{434}\u{430}\u{447}\u{443} \u{438} \u{442}\u{440}\u{44F}\u{441}\u{43A}\u{443} (No Recoil)",
ReachOn = "\u{414}\u{430}\u{43B}\u{44C}\u{43D}\u{43E}\u{441}\u{442}\u{44C} \u{431}\u{43B}\u{438}\u{436}\u{43D}\u{435}\u{433}\u{43E} \u{431}\u{43E}\u{44F} (Reach)",
ReachDistance = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{443}\u{434}\u{430}\u{440}\u{430} (Studs)",
VehicleInfiniteNitro = "\u{411}\u{435}\u{441}\u{43A}\u{43E}\u{43D}\u{435}\u{447}\u{43D}\u{43E}\u{435} \u{43D}\u{438}\u{442}\u{440}\u{43E} / \u{443}\u{441}\u{43A}\u{43E}\u{440}\u{435}\u{43D}\u{438}\u{435}",
VehicleGodMode = "\u{411}\u{435}\u{441}\u{441}\u{43C}\u{435}\u{440}\u{442}\u{438}\u{435} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{44B} (Anti-Damage)",
VehicleDriftTune = "\u{41D}\u{430}\u{441}\u{442}\u{440}\u{43E}\u{439}\u{43A}\u{430} \u{434}\u{440}\u{438}\u{444}\u{442}\u{430} (Drift Tune)",
VehicleDriftGrip = "\u{421}\u{446}\u{435}\u{43F}\u{43B}\u{435}\u{43D}\u{438}\u{435} \u{43A}\u{43E}\u{43B}\u{451}\u{441} (0.1 - 1.0)",
VehicleWaterDrive = "\u{415}\u{437}\u{434}\u{430} \u{43F}\u{43E} \u{432}\u{43E}\u{434}\u{435} \u{43D}\u{430} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{435}",
ESPStreamBypass = "\u{41E}\u{431}\u{445}\u{43E}\u{434} \u{43B}\u{438}\u{43C}\u{438}\u{442}\u{430} \u{434}\u{430}\u{43B}\u{44C}\u{43D}\u{43E}\u{441}\u{442}\u{438} (>2000m)",
ESPWeaponOn = "\u{41E}\u{442}\u{43E}\u{431}\u{440}\u{430}\u{436}\u{430}\u{442}\u{44C} \u{43E}\u{440}\u{443}\u{436}\u{438}\u{435} / \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442} \u{432} \u{440}\u{443}\u{43A}\u{430}\u{445}",
ESPSkeletonOn = "\u{421}\u{43A}\u{435}\u{43B}\u{435}\u{442} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{43E}\u{432} (Skeleton ESP)",
CrosshairOn = "\u{41A}\u{430}\u{441}\u{442}\u{43E}\u{43C}\u{43D}\u{44B}\u{439} \u{43F}\u{440}\u{438}\u{446}\u{435}\u{43B} (Crosshair)",
CrosshairSize = "\u{414}\u{43B}\u{438}\u{43D}\u{430} \u{43B}\u{438}\u{43D}\u{438}\u{439} \u{43F}\u{440}\u{438}\u{446}\u{435}\u{43B}\u{430}",
CrosshairGap = "\u{417}\u{430}\u{437}\u{43E}\u{440} \u{43F}\u{43E} \u{446}\u{435}\u{43D}\u{442}\u{440}\u{443}",
CrosshairDynamic = "\u{414}\u{438}\u{43D}\u{430}\u{43C}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{43E}\u{435} \u{440}\u{430}\u{441}\u{448}\u{438}\u{440}\u{435}\u{43D}\u{438}\u{435} \u{43F}\u{440}\u{438} \u{431}\u{435}\u{433}\u{435}",
CameraFOVOn = "\u{423}\u{433}\u{43E}\u{43B} \u{43E}\u{431}\u{437}\u{43E}\u{440}\u{430} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{44B} (Camera FOV)",
CameraFOVValue = "\u{417}\u{43D}\u{430}\u{447}\u{435}\u{43D}\u{438}\u{435} FOV (70-120)",
ThirdPersonUnlock = "\u{420}\u{430}\u{437}\u{431}\u{43B}\u{43E}\u{43A}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C} 3-\u{435} \u{43B}\u{438}\u{446}\u{43E} \u{438} \u{437}\u{443}\u{43C}",
OrbitPlayerOn = "\u{412}\u{440}\u{430}\u{449}\u{435}\u{43D}\u{438}\u{435} \u{432}\u{43E}\u{43A}\u{440}\u{443}\u{433} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{430} (Orbit)",
OrbitRadius = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{43E}\u{440}\u{431}\u{438}\u{442}\u{44B} (Studs)",
OrbitSpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{432}\u{440}\u{430}\u{449}\u{435}\u{43D}\u{438}\u{44F}",
AutoCollectOrbs = "\u{410}\u{432}\u{442}\u{43E}-\u{441}\u{431}\u{43E}\u{440} \u{43C}\u{43E}\u{43D}\u{435}\u{442} \u{438} \u{434}\u{440}\u{43E}\u{43F}\u{43E}\u{432} \u{440}\u{44F}\u{434}\u{43E}\u{43C}",
CollectRadius = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{441}\u{431}\u{43E}\u{440}\u{430} (Studs)",
ClickDeleteTool = "\u{423}\u{434}\u{430}\u{43B}\u{435}\u{43D}\u{438}\u{435} \u{441}\u{442}\u{435}\u{43D} \u{43F}\u{43E} \u{43A}\u{43B}\u{438}\u{43A}\u{443} (Alt + \u{41B}\u{41A}\u{41C})",
RestoreDeletedBtn = "\u{412}\u{435}\u{440}\u{43D}\u{443}\u{442}\u{44C} \u{443}\u{434}\u{430}\u{43B}\u{451}\u{43D}\u{43D}\u{44B}\u{435} \u{441}\u{442}\u{435}\u{43D}\u{44B}",
AntiFlingOn = "\u{417}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} \u{43E}\u{442}\u{431}\u{440}\u{430}\u{441}\u{44B}\u{432}\u{430}\u{43D}\u{438}\u{44F} (Anti-Fling)",
ServerHopNewBtn = "\u{41F}\u{435}\u{440}\u{435}\u{439}\u{442}\u{438} \u{43D}\u{430} \u{434}\u{440}\u{443}\u{433}\u{43E}\u{439} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}",
DoorsACShield = "\u{416}\u{451}\u{441}\u{442}\u{43A}\u{438}\u{439} \u{43E}\u{431}\u{445}\u{43E}\u{434} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} DOORS",
DoorsEntityAlert = "\u{420}\u{430}\u{434}\u{430}\u{440} \u{43C}\u{43E}\u{43D}\u{441}\u{442}\u{440}\u{43E}\u{432} (Rush/Ambush/Eyes/Figure)",
DoorsDoorESP = "ESP \u{414}\u{432}\u{435}\u{440}\u{435}\u{439}, \u{41A}\u{43B}\u{44E}\u{447}\u{435}\u{439}, \u{420}\u{44B}\u{447}\u{430}\u{433}\u{43E}\u{432} \u{438} \u{41A}\u{43D}\u{438}\u{433}",
DoorsAutoScreech = "\u{410}\u{432}\u{442}\u{43E}-\u{43E}\u{442}\u{43F}\u{443}\u{433}\u{438}\u{432}\u{430}\u{43D}\u{438}\u{435} Screech",
DoorsAvoidEyes = "\u{410}\u{432}\u{442}\u{43E}-\u{437}\u{430}\u{449}\u{438}\u{442}\u{430} \u{43E}\u{442} Eyes",
DoorsAutoCloset = "\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{440}\u{44F}\u{442}\u{43A}\u{438} \u{432} \u{448}\u{43A}\u{430}\u{444} (Rush/Ambush)",
DoorsNoDarkness = "\u{423}\u{431}\u{440}\u{430}\u{442}\u{44C} \u{442}\u{435}\u{43C}\u{43D}\u{43E}\u{442}\u{443} \u{432} \u{43A}\u{43E}\u{43C}\u{43D}\u{430}\u{442}\u{430}\u{445}",
BloxStrikeACShield = "\u{416}\u{451}\u{441}\u{442}\u{43A}\u{438}\u{439} \u{43E}\u{431}\u{445}\u{43E}\u{434} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} BloxStrike",
BSEnemyESP = "\u{422}\u{430}\u{43A}\u{442}\u{438}\u{447}\u{435}\u{441}\u{43A}\u{438}\u{439} ESP \u{432}\u{440}\u{430}\u{433}\u{43E}\u{432} (\u{441}\u{43A}\u{432}\u{43E}\u{437}\u{44C} \u{434}\u{44B}\u{43C})",
BSSilentAim = "\u{41B}\u{435}\u{433}\u{438}\u{442} Silent Aim (Raycast Hook)",
BSFOV = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{437}\u{430}\u{445}\u{432}\u{430}\u{442}\u{430} (FOV)",
BSHeadChance = "\u{428}\u{430}\u{43D}\u{441} \u{445}\u{44D}\u{434}\u{448}\u{43E}\u{442}\u{430} (%)",
BSNoRecoilSpread = "\u{411}\u{435}\u{437} \u{43E}\u{442}\u{434}\u{430}\u{447}\u{438} \u{438} \u{440}\u{430}\u{437}\u{431}\u{440}\u{43E}\u{441}\u{430} (No Recoil)",
BSNoFlashSmoke = "\u{410}\u{43D}\u{442}\u{438}-\u{444}\u{43B}\u{435}\u{448}\u{43A}\u{430} \u{438} \u{43F}\u{440}\u{43E}\u{437}\u{440}\u{430}\u{447}\u{43D}\u{44B}\u{439} \u{434}\u{44B}\u{43C}",
BSBombESP = "ESP \u{411}\u{43E}\u{43C}\u{431}\u{44B} (C4) \u{438} \u{442}\u{430}\u{439}\u{43C}\u{435}\u{440}",
BSBunnyHop = "\u{410}\u{432}\u{442}\u{43E}-\u{440}\u{430}\u{441}\u{43F}\u{440}\u{44B}\u{436}\u{43A}\u{430} (CS BunnyHop)",
MM2ACShield = "\u{416}\u{451}\u{441}\u{442}\u{43A}\u{438}\u{439} \u{43E}\u{431}\u{445}\u{43E}\u{434} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} MM2",
MM2RoleESP = "ESP \u{420}\u{43E}\u{43B}\u{435}\u{439} (\u{423}\u{431}\u{438}\u{439}\u{446}\u{430} / \u{428}\u{435}\u{440}\u{438}\u{444} / \u{41C}\u{438}\u{440}\u{43D}\u{44B}\u{439})",
MM2GunESP = "ESP \u{423}\u{43F}\u{430}\u{432}\u{448}\u{435}\u{433}\u{43E} \u{43F}\u{438}\u{441}\u{442}\u{43E}\u{43B}\u{435}\u{442}\u{430}",
MM2GrabGunBtn = "\u{41F}\u{43E}\u{434}\u{43E}\u{431}\u{440}\u{430}\u{442}\u{44C} \u{43F}\u{438}\u{441}\u{442}\u{43E}\u{43B}\u{435}\u{442} \u{441}\u{435}\u{439}\u{447}\u{430}\u{441}",
MM2CoinFarm = "\u{411}\u{435}\u{437}\u{43E}\u{43F}\u{430}\u{441}\u{43D}\u{44B}\u{439} \u{430}\u{432}\u{442}\u{43E}-\u{444}\u{430}\u{440}\u{43C} \u{43C}\u{43E}\u{43D}\u{435}\u{442}",
MM2CoinDelay = "\u{418}\u{43D}\u{442}\u{435}\u{440}\u{432}\u{430}\u{43B} \u{441}\u{431}\u{43E}\u{440}\u{430} \u{43C}\u{43E}\u{43D}\u{435}\u{442} (\u{441}\u{435}\u{43A})",
MM2ShootMurdererBtn = "\u{412}\u{44B}\u{441}\u{442}\u{440}\u{435}\u{43B}\u{438}\u{442}\u{44C} \u{432} \u{423}\u{431}\u{438}\u{439}\u{446}\u{443} (\u{428}\u{435}\u{440}\u{438}\u{444})",
ZSSScanBtn = "\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{441}\u{43A}\u{430}\u{43D} \u{437}\u{430}\u{434}\u{430}\u{447} \u{437}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{438}",
ZSSTaskESP = "ESP \u{417}\u{430}\u{434}\u{430}\u{447} \u{437}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{438} (\u{411}\u{435}\u{43D}\u{437}\u{438}\u{43D} / \u{413}\u{440}\u{44F}\u{437}\u{44C} / \u{420}\u{435}\u{43C}\u{43E}\u{43D}\u{442})",
ZSSStatusHUD = "\u{420}\u{430}\u{434}\u{430}\u{440} \u{437}\u{430}\u{434}\u{430}\u{447} \u{437}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{438} (HUD)",
ZSSAutoWork = "\u{410}\u{432}\u{442}\u{43E}-\u{432}\u{44B}\u{43F}\u{43E}\u{43B}\u{43D}\u{435}\u{43D}\u{438}\u{435} \u{437}\u{430}\u{434}\u{430}\u{447} \u{440}\u{44F}\u{434}\u{43E}\u{43C}",
ZSSWorkRadius = "\u{420}\u{430}\u{434}\u{438}\u{443}\u{441} \u{430}\u{432}\u{442}\u{43E}-\u{440}\u{430}\u{431}\u{43E}\u{442}\u{44B} (Studs)",
ZSSAutoRefuel = "\u{410}\u{432}\u{442}\u{43E}-\u{437}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{430} \u{43C}\u{430}\u{448}\u{438}\u{43D} \u{438} \u{43C}\u{43E}\u{439}\u{43A}\u{430} \u{441}\u{442}\u{451}\u{43A}\u{43E}\u{43B}",
ZSSAutoJanitor = "\u{410}\u{432}\u{442}\u{43E}-\u{443}\u{431}\u{43E}\u{440}\u{449}\u{438}\u{43A} (\u{41F}\u{44F}\u{442}\u{43D}\u{430}, \u{43C}\u{443}\u{441}\u{43E}\u{440} \u{438} \u{43E}\u{43A}\u{43D}\u{430})",
ZSSAutoCashierStock = "\u{410}\u{432}\u{442}\u{43E}-\u{43A}\u{430}\u{441}\u{441}\u{438}\u{440} \u{438} \u{43F}\u{43E}\u{43F}\u{43E}\u{43B}\u{43D}\u{435}\u{43D}\u{438}\u{435} \u{43F}\u{43E}\u{43B}\u{43E}\u{43A}",
ZSSAutoRepair = "\u{410}\u{432}\u{442}\u{43E}-\u{440}\u{435}\u{43C}\u{43E}\u{43D}\u{442} \u{43A}\u{43E}\u{43B}\u{43E}\u{43D}\u{43E}\u{43A} \u{438} \u{442}\u{440}\u{430}\u{43D}\u{441}\u{444}\u{43E}\u{440}\u{43C}\u{430}\u{442}\u{43E}\u{440}\u{430}",
ZSSAutoWalkFarm = "\u{410}\u{432}\u{442}\u{43E}-\u{445}\u{43E}\u{434}\u{44C}\u{431}\u{430} \u{43F}\u{43E} \u{437}\u{430}\u{434}\u{430}\u{447}\u{430}\u{43C} (AFK \u{424}\u{430}\u{440}\u{43C})",
ZSSTpPumpBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{431}\u{435}\u{43D}\u{437}\u{43E}\u{43A}\u{43E}\u{43B}\u{43E}\u{43D}\u{43A}\u{430}\u{43C}",
ZSSTpRegisterBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{43A}\u{430}\u{441}\u{441}\u{435} \u{43C}\u{430}\u{433}\u{430}\u{437}\u{438}\u{43D}\u{430}",
ZSSTpGarageBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{430}\u{432}\u{442}\u{43E}\u{43C}\u{43E}\u{439}\u{43A}\u{435} / \u{440}\u{435}\u{43C}\u{43E}\u{43D}\u{442}\u{443}",
TBScanBtn = "\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{441}\u{43A}\u{430}\u{43D} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{43E}\u{432} \u{43D}\u{430} \u{43A}\u{430}\u{440}\u{442}\u{435}",
TBCustomerESP = "ESP \u{41A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{43E}\u{432} (\u{417}\u{432}\u{451}\u{437}\u{434}\u{44B} 1.0-10.0 \u{438} \u{43E}\u{43F}\u{43B}\u{430}\u{442}\u{430})",
TBESPMinStars = "\u{41C}\u{438}\u{43D}. \u{440}\u{435}\u{439}\u{442}\u{438}\u{43D}\u{433} \u{437}\u{432}\u{451}\u{437}\u{434} (1.0 - 10.0)",
TBESPMaxStars = "\u{41C}\u{430}\u{43A}\u{441}. \u{440}\u{435}\u{439}\u{442}\u{438}\u{43D}\u{433} \u{437}\u{432}\u{451}\u{437}\u{434} (1.0 - 10.0)",
TBESPShowDestination = "\u{41F}\u{43E}\u{434}\u{441}\u{432}\u{435}\u{442}\u{43A}\u{430} \u{43A}\u{43E}\u{43D}\u{446}\u{430} \u{43C}\u{430}\u{440}\u{448}\u{440}\u{443}\u{442}\u{430} (\u{424}\u{438}\u{43D}\u{438}\u{448})",
TBStatusHUD = "\u{420}\u{430}\u{434}\u{430}\u{440} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{43E}\u{432} \u{438} \u{437}\u{432}\u{451}\u{437}\u{434} (HUD)",
TBAutoOrders = "\u{410}\u{432}\u{442}\u{43E}-\u{437}\u{430}\u{43A}\u{430}\u{437}\u{44B} (\u{422}\u{41F} \u{43A} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{443} -> \u{424}\u{438}\u{43D}\u{438}\u{448})",
TBAutoMinStars = "\u{41C}\u{438}\u{43D}. \u{440}\u{435}\u{439}\u{442}\u{438}\u{43D}\u{433} \u{434}\u{43B}\u{44F} \u{437}\u{430}\u{43A}\u{430}\u{437}\u{43E}\u{432} (1.0 - 10.0)",
TBAutoMaxStars = "\u{41C}\u{430}\u{43A}\u{441}. \u{440}\u{435}\u{439}\u{442}\u{438}\u{43D}\u{433} \u{434}\u{43B}\u{44F} \u{437}\u{430}\u{43A}\u{430}\u{437}\u{43E}\u{432} (1.0 - 10.0)",
TBAutoPriority = "\u{41F}\u{440}\u{438}\u{43E}\u{440}\u{438}\u{442}\u{435}\u{442} \u{432}\u{44B}\u{431}\u{43E}\u{440}\u{430} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{430}",
TBAutoPickupWait = "\u{417}\u{430}\u{434}\u{435}\u{440}\u{436}\u{43A}\u{430} \u{43F}\u{43E}\u{441}\u{430}\u{434}\u{43A}\u{438} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{430} (\u{441}\u{435}\u{43A})",
TBAutoDropoffWait = "\u{417}\u{430}\u{434}\u{435}\u{440}\u{436}\u{43A}\u{430} \u{432}\u{44B}\u{441}\u{430}\u{434}\u{43A}\u{438} \u{43D}\u{430} \u{444}\u{438}\u{43D}\u{438}\u{448}\u{435} (\u{441}\u{435}\u{43A})",
TBAutoLoop = "\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{43E}\u{432}\u{442}\u{43E}\u{440} \u{437}\u{430}\u{43A}\u{430}\u{437}\u{43E}\u{432} (AFK \u{424}\u{430}\u{440}\u{43C})",
TBTpBestCustomerBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43A} \u{43B}\u{443}\u{447}\u{448}\u{435}\u{43C}\u{443} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{443} (\u{43F}\u{43E} \u{2605})",
TBTpDestinationBtn = "\u{422}\u{435}\u{43B}\u{435}\u{43F}\u{43E}\u{440}\u{442} \u{43D}\u{430} \u{43A}\u{43E}\u{43D}\u{435}\u{446} \u{43C}\u{430}\u{440}\u{448}\u{440}\u{443}\u{442}\u{430} (\u{424}\u{438}\u{43D}\u{438}\u{448})",
CRCartFlyOn = "\u{420}\u{43E}\u{432}\u{43D}\u{44B}\u{439} \u{43F}\u{43E}\u{43B}\u{451}\u{442} \u{43D}\u{430} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{435} (R = \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B})",
CRCartFlyInfo = "\u{414}\u{435}\u{440}\u{436}\u{438}\u{442} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{443} \u{438}\u{434}\u{435}\u{430}\u{43B}\u{44C}\u{43D}\u{43E} \u{440}\u{43E}\u{432}\u{43D}\u{43E} \u{432} \u{432}\u{43E}\u{437}\u{434}\u{443}\u{445}\u{435} \u{431}\u{435}\u{437} \u{43A}\u{440}\u{435}\u{43D}\u{430} \u{438} \u{43F}\u{435}\u{440}\u{435}\u{432}\u{43E}\u{440}\u{430}\u{447}\u{438}\u{432}\u{430}\u{43D}\u{438}\u{44F} (WASD \u{2014} \u{43F}\u{43E}\u{43B}\u{451}\u{442} \u{43F}\u{43E} \u{433}\u{43E}\u{440}\u{438}\u{437}\u{43E}\u{43D}\u{442}\u{443}, Space/Shift \u{2014} \u{432}\u{432}\u{435}\u{440}\u{445}/\u{432}\u{43D}\u{438}\u{437}). \u{41D}\u{430}\u{436}\u{43C}\u{438} R \u{438}\u{43B}\u{438} \u{432}\u{44B}\u{43A}\u{43B}\u{44E}\u{447}\u{438} \u{444}\u{443}\u{43D}\u{43A}\u{446}\u{438}\u{44E}, \u{447}\u{442}\u{43E}\u{431}\u{44B} \u{441}\u{43F}\u{43E}\u{43A}\u{43E}\u{439}\u{43D}\u{43E} \u{43E}\u{442}\u{446}\u{435}\u{43D}\u{442}\u{440}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C}, \u{432}\u{44B}\u{440}\u{43E}\u{432}\u{43D}\u{44F}\u{442}\u{44C} \u{438} \u{43F}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{438}\u{442}\u{44C} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{443} \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B}.",
CRFlySpeed = "\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C} \u{43F}\u{43E}\u{43B}\u{451}\u{442}\u{430} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{438}",
CRSnapOnDisable = "\u{421}\u{442}\u{430}\u{432}\u{438}\u{442}\u{44C} \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B} \u{43F}\u{440}\u{438} \u{432}\u{44B}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{438}\u{438}",
CRAlignToRail = "\u{426}\u{435}\u{43D}\u{442}\u{440}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C} \u{438} \u{432}\u{44B}\u{440}\u{430}\u{432}\u{43D}\u{438}\u{432}\u{430}\u{442}\u{44C} \u{43F}\u{43E} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{430}\u{43C}",
CRShowRailGhost = "\u{41F}\u{43E}\u{434}\u{441}\u{432}\u{435}\u{442}\u{43A}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B} \u{441}\u{43D}\u{438}\u{437}\u{443} \u{434}\u{43B}\u{44F} \u{43F}\u{43E}\u{441}\u{430}\u{434}\u{43A}\u{438}",
CRRailDropOffset = "\u{41F}\u{43E}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{430} \u{432}\u{44B}\u{441}\u{43E}\u{442}\u{44B} \u{43D}\u{430}\u{434} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{430}\u{43C}\u{438} (Studs)",
RCAutoPlay = "\u{410}\u{432}\u{442}\u{43E}-\u{438}\u{433}\u{440}\u{430} (\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B} \u{2014} \u{431}\u{43E}\u{442})",
RCAutoPlayInfo = "\u{423}\u{43D}\u{438}\u{432}\u{435}\u{440}\u{441}\u{430}\u{43B}\u{44C}\u{43D}\u{44B}\u{439} \u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{43D}\u{44B}\u{439} \u{434}\u{432}\u{438}\u{436}\u{43E}\u{43A} \u{434}\u{43B}\u{44F} \u{412}\u{421}\u{415}\u{425} \u{440}\u{435}\u{436}\u{438}\u{43C}\u{43E}\u{432} \u{441} \u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{430}\u{43C}\u{438} (2D GUI, 3D-\u{441}\u{442}\u{43E}\u{43B}\u{44B}, FEN, RoChess, Chess Club, Classic Chess \u{438} \u{434}\u{440}.). \u{412}\u{441}\u{442}\u{440}\u{43E}\u{435}\u{43D}\u{43D}\u{44B}\u{439} Luau-\u{434}\u{432}\u{438}\u{436}\u{43E}\u{43A} (Negamax + Alpha-Beta + Zobrist TT + Quiescence + \u{434}\u{435}\u{431}\u{44E}\u{442}\u{43D}\u{430}\u{44F} \u{43A}\u{43D}\u{438}\u{433}\u{430}). \u{421}\u{430}\u{43C} \u{43D}\u{430}\u{445}\u{43E}\u{434}\u{438}\u{442} \u{431}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{443}\u{44E} \u{430}\u{43A}\u{442}\u{438}\u{432}\u{43D}\u{443}\u{44E} \u{434}\u{43E}\u{441}\u{43A}\u{443}, \u{43A}\u{430}\u{43B}\u{438}\u{431}\u{440}\u{443}\u{435}\u{442} ID \u{43A}\u{430}\u{440}\u{442}\u{438}\u{43D}\u{43E}\u{43A} \u{438} 3D-\u{43C}\u{435}\u{448}\u{438} \u{444}\u{438}\u{433}\u{443}\u{440}, \u{43E}\u{43F}\u{440}\u{435}\u{434}\u{435}\u{43B}\u{44F}\u{435}\u{442} \u{446}\u{432}\u{435}\u{442} \u{438}\u{433}\u{440}\u{43E}\u{43A}\u{430} \u{438} \u{434}\u{435}\u{43B}\u{430}\u{435}\u{442} \u{43B}\u{435}\u{433}\u{430}\u{43B}\u{44C}\u{43D}\u{44B}\u{435} \u{445}\u{43E}\u{434}\u{44B}.",
RCShowBestMove = "\u{421}\u{442}\u{440}\u{435}\u{43B}\u{43A}\u{430} \u{43B}\u{443}\u{447}\u{448}\u{435}\u{433}\u{43E} \u{445}\u{43E}\u{434}\u{430} \u{43D}\u{430} \u{434}\u{43E}\u{441}\u{43A}\u{435}",
RCShowHUD = "\u{420}\u{430}\u{434}\u{430}\u{440} \u{43E}\u{446}\u{435}\u{43D}\u{43A}\u{438} \u{438} \u{445}\u{43E}\u{434}\u{430} (\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B})",
RCSide = "\u{422}\u{432}\u{43E}\u{44F} \u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430} (Auto / White / Black)",
RCThinkDepth = "\u{413}\u{43B}\u{443}\u{431}\u{438}\u{43D}\u{430} \u{440}\u{430}\u{441}\u{447}\u{451}\u{442}\u{430} \u{434}\u{432}\u{438}\u{436}\u{43A}\u{430} (1-5)",
RCMoveDelay = "\u{417}\u{430}\u{434}\u{435}\u{440}\u{436}\u{43A}\u{430} \u{43F}\u{435}\u{440}\u{435}\u{434} \u{445}\u{43E}\u{434}\u{43E}\u{43C} (\u{441}\u{435}\u{43A})",
RCHumanize = "\u{41B}\u{435}\u{433}\u{438}\u{442}-\u{440}\u{435}\u{436}\u{438}\u{43C} (\u{43B}\u{451}\u{433}\u{43A}\u{430}\u{44F} \u{432}\u{430}\u{440}\u{438}\u{430}\u{442}\u{438}\u{432}\u{43D}\u{43E}\u{441}\u{442}\u{44C})",
RCAutoPromotion = "\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{440}\u{435}\u{432}\u{440}\u{430}\u{449}\u{435}\u{43D}\u{438}\u{435} \u{43F}\u{435}\u{448}\u{43A}\u{438} \u{432} \u{444}\u{435}\u{440}\u{437}\u{44F}",
RCAutoRematch = "\u{410}\u{432}\u{442}\u{43E}-\u{440}\u{435}\u{432}\u{430}\u{43D}\u{448} / \u{43D}\u{43E}\u{432}\u{430}\u{44F} \u{438}\u{433}\u{440}\u{430}",
RCInputMode = "\u{421}\u{43F}\u{43E}\u{441}\u{43E}\u{431} \u{432}\u{432}\u{43E}\u{434}\u{430} \u{445}\u{43E}\u{434}\u{430}",
RCScanBtn = "\u{41F}\u{435}\u{440}\u{435}\u{441}\u{43A}\u{430}\u{43D}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{442}\u{44C} \u{434}\u{43E}\u{441}\u{43A}\u{443} \u{438} \u{444}\u{438}\u{433}\u{443}\u{440}\u{44B}",
RCMakeMoveBtn = "\u{421}\u{434}\u{435}\u{43B}\u{430}\u{442}\u{44C} \u{43B}\u{443}\u{447}\u{448}\u{438}\u{439} \u{445}\u{43E}\u{434} \u{441}\u{435}\u{439}\u{447}\u{430}\u{441} (1 \u{440}\u{430}\u{437})",
RCFlipBtn = "\u{41F}\u{43E}\u{43C}\u{435}\u{43D}\u{44F}\u{442}\u{44C} \u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{443} (\u{411}\u{435}\u{43B}\u{44B}\u{435} <-> \u{427}\u{451}\u{440}\u{43D}\u{44B}\u{435})",
RCDebugBtn = "\u{414}\u{438}\u{430}\u{433}\u{43D}\u{43E}\u{441}\u{442}\u{438}\u{43A}\u{430} \u{434}\u{43E}\u{441}\u{43A}\u{438} (F9 + \u{431}\u{443}\u{444}\u{435}\u{440})",
SpamTextLabel = "\u{422}\u{435}\u{43A}\u{441}\u{442} \u{441}\u{43F}\u{430}\u{43C}\u{430}",
SpamTextPh = "\u{421}\u{43E}\u{43E}\u{431}\u{449}\u{435}\u{43D}\u{438}\u{435}..."
}
}
local function langStr(key)
local dict = Translations[Config.Language] or Translations.RU
return dict[key] or key
end
local CYR_LOWER_MAP = { ["\u{410}"] = "\u{430}", ["\u{411}"] = "\u{431}", ["\u{412}"] = "\u{432}", ["\u{413}"] = "\u{433}", ["\u{414}"] = "\u{434}", ["\u{415}"] = "\u{435}", ["\u{401}"] = "\u{451}", ["\u{416}"] = "\u{436}", ["\u{417}"] = "\u{437}", ["\u{418}"] = "\u{438}", ["\u{419}"] = "\u{439}", ["\u{41A}"] = "\u{43A}", ["\u{41B}"] = "\u{43B}", ["\u{41C}"] = "\u{43C}", ["\u{41D}"] = "\u{43D}", ["\u{41E}"] = "\u{43E}", ["\u{41F}"] = "\u{43F}", ["\u{420}"] = "\u{440}", ["\u{421}"] = "\u{441}", ["\u{422}"] = "\u{442}", ["\u{423}"] = "\u{443}", ["\u{424}"] = "\u{444}", ["\u{425}"] = "\u{445}", ["\u{426}"] = "\u{446}", ["\u{427}"] = "\u{447}", ["\u{428}"] = "\u{448}", ["\u{429}"] = "\u{449}", ["\u{42A}"] = "\u{44A}", ["\u{42B}"] = "\u{44B}", ["\u{42C}"] = "\u{44C}", ["\u{42D}"] = "\u{44D}", ["\u{42E}"] = "\u{44E}", ["\u{42F}"] = "\u{44F}" }
local function utf8Lower(s)
if type(s) ~= "string" or s == "" then return "" end
return (s:lower():gsub("([\208-\209][\128-\191])", CYR_LOWER_MAP))
end
local function playClickSound()
pcall(function()
local sound = Instance.new("Sound", Svc.SoundService)
sound.SoundId = "rbxassetid://8233519154"
sound.Volume = 0.08
sound:Play()
sound.Ended:Connect(function() sound:Destroy() end)
end)
end
local function safeNotify(title, text, duration)
pcall(function()
local sg = Svc.StarterGui or game:GetService("StarterGui")
sg:SetCore("SendNotification", {
Title = tostring(title or "KRESTIK HUB"),
Text = tostring(text or ""),
Duration = duration or 3
})
end)
end
local function triggerPrompt(prompt)
if not prompt or not prompt.Parent or not prompt.Enabled then return false end
if fireproximityprompt then
local ok = pcall(function()
fireproximityprompt(prompt)
end)
if ok then return true end
end
pcall(function()
local oldHold = prompt.HoldDuration
prompt.HoldDuration = 0
prompt:InputHoldBegin()
task.wait(0.02)
prompt:InputHoldEnd()
prompt.HoldDuration = oldHold
end)
return true
end
local function performMouseClick(isRight)
if isRight then
if mouse2click then
pcall(mouse2click)
return
end
else
if mouse1click then
pcall(mouse1click)
return
end
end
task.spawn(function()
pcall(function()
local vim = game:GetService("VirtualInputManager")
local pos = Svc.UserInputService:GetMouseLocation()
local btn = isRight and 1 or 0
vim:SendMouseButtonEvent(pos.X, pos.Y, btn, true, game, 1)
task.wait(0.01)
vim:SendMouseButtonEvent(pos.X, pos.Y, btn, false, game, 1)
end)
end)
end
local function safeHttpGet(url)
local req = (typeof(request) == "function" and request)
or (typeof(http_request) == "function" and http_request)
or (syn and typeof(syn.request) == "function" and syn.request)
or (http and typeof(http.request) == "function" and http.request)
if req then
local okReq, res = pcall(function()
return req({ Url = url, Method = "GET" })
end)
if okReq and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
return true, res.Body
end
end
return pcall(function()
return game:HttpGet(url)
end)
end
local function RejoinCurrentServer()
Svc.TeleportService:Teleport(game.PlaceId, LocalPlayer)
end
local function HopToRandomServer()
local placeId = game.PlaceId
local url = string.format("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100", tostring(placeId))
safeNotify("KRESTIK HUB", langStr("ServerHopNewBtn") .. "...", 3)
task.spawn(function()
local ok, raw = safeHttpGet(url)
if ok and raw then
local okDec, data = pcall(function() return Svc.HttpService:JSONDecode(raw) end)
if okDec and type(data) == "table" and type(data.data) == "table" then
local candidates = {}
for _, srv in ipairs(data.data) do
if srv.id and srv.id ~= game.JobId and (tonumber(srv.playing) or 0) < (tonumber(srv.maxPlayers) or 0) then
table.insert(candidates, srv.id)
end
end
if #candidates > 0 then
local chosen = candidates[math.random(1, #candidates)]
Svc.TeleportService:TeleportToPlaceInstance(placeId, chosen, LocalPlayer)
return
end
end
end
RejoinCurrentServer()
end)
end
local function JoinLowestPlayerServer()
local placeId = game.PlaceId
local url = string.format("https://games.roblox.com/v1/games/%s/servers/0?sortOrder=Asc&limit=100", tostring(placeId))
safeNotify("KRESTIK HUB", langStr("HopEmptyServerBtn") .. "...", 3)
task.spawn(function()
local success, result = safeHttpGet(url)
if success and result then
local data = Svc.HttpService:JSONDecode(result)
if data and data.data then
for _, server in ipairs(data.data) do
if server.playing < server.maxPlayers and server.id ~= game.JobId then
Svc.TeleportService:TeleportToPlaceInstance(placeId, server.id, LocalPlayer)
return
end
end
end
end
RejoinCurrentServer()
end)
end
local function CreateOrJoinEmptyPublicServer()
local placeId = game.PlaceId
safeNotify("KRESTIK HUB", "\u{41F}\u{43E}\u{438}\u{441}\u{43A} \u{43D}\u{43E}\u{432}\u{43E}\u{433}\u{43E} / \u{43F}\u{443}\u{441}\u{442}\u{43E}\u{433}\u{43E} \u{43F}\u{443}\u{431}\u{43B}\u{438}\u{447}\u{43D}\u{43E}\u{433}\u{43E} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}\u{430}...", 4)
task.spawn(function()
local bestServerId = nil
local lowestPlayers = math.huge
local cursor = ""
for _ = 1, 4 do
local url = string.format(
"https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100%s",
tostring(placeId),
cursor ~= "" and ("&cursor=" .. Svc.HttpService:UrlEncode(cursor)) or ""
)
local ok, raw = safeHttpGet(url)
if not ok or not raw then break end
local okDec, data = pcall(function()
return Svc.HttpService:JSONDecode(raw)
end)
if not okDec or type(data) ~= "table" or type(data.data) ~= "table" then break end
for _, srv in ipairs(data.data) do
local playing = tonumber(srv.playing) or 999
local maxP = tonumber(srv.maxPlayers) or 0
if srv.id and srv.id ~= game.JobId and playing < maxP then
if playing < lowestPlayers then
lowestPlayers = playing
bestServerId = srv.id
end
if playing <= 1 then
break
end
end
end
if bestServerId and lowestPlayers <= 1 then
break
end
if data.nextPageCursor and data.nextPageCursor ~= "" then
cursor = data.nextPageCursor
else
break
end
end
if bestServerId then
safeNotify("KRESTIK HUB", string.format("\u{41D}\u{430}\u{439}\u{434}\u{435}\u{43D} \u{43F}\u{443}\u{441}\u{442}\u{43E}\u{439} \u{43F}\u{443}\u{431}\u{43B}\u{438}\u{447}\u{43D}\u{44B}\u{439} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440} (%d \u{447}\u{435}\u{43B}.)! \u{41F}\u{435}\u{440}\u{435}\u{445}\u{43E}\u{434}...", lowestPlayers), 3)
task.wait(0.3)
Svc.TeleportService:TeleportToPlaceInstance(placeId, bestServerId, LocalPlayer)
else
safeNotify("KRESTIK HUB", "\u{417}\u{430}\u{43F}\u{443}\u{441}\u{43A} \u{43D}\u{43E}\u{432}\u{43E}\u{433}\u{43E} \u{43F}\u{443}\u{431}\u{43B}\u{438}\u{447}\u{43D}\u{43E}\u{433}\u{43E} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}\u{430} \u{447}\u{435}\u{440}\u{435}\u{437} \u{43C}\u{430}\u{442}\u{447}\u{43C}\u{435}\u{439}\u{43A}\u{435}\u{440}...", 3)
local okOpt, tpOpts = pcall(function()
local opt = Instance.new("TeleportOptions")
opt.ShouldReserveServer = false
return opt
end)
if okOpt and tpOpts then
local okTp = pcall(function()
Svc.TeleportService:TeleportAsync(placeId, {LocalPlayer}, tpOpts)
end)
if not okTp then
Svc.TeleportService:Teleport(placeId, LocalPlayer)
end
else
Svc.TeleportService:Teleport(placeId, LocalPlayer)
end
end
end)
end
local targetCoords = {x = 0, y = 0, z = 0}
local savedCoords = nil
local HiddenInstances = setmetatable({}, {__mode = "k"})
local ACBlockedCount = 0
local function markStealthInstance(inst)
if inst then
HiddenInstances[inst] = true
end
return inst
end
local function isStealthInstance(inst)
if not inst then return false end
if HiddenInstances[inst] then return true end
local p = inst.Parent
while p do
if HiddenInstances[p] then
HiddenInstances[inst] = true
return true
end
p = p.Parent
end
return false
end
local function protectStealthGui(guiObj)
markStealthInstance(guiObj)
pcall(function()
if syn and type(syn.protect_gui) == "function" then
syn.protect_gui(guiObj)
elseif type(protect_gui) == "function" then
protect_gui(guiObj)
elseif type(gethui) == "function" then
guiObj.Parent = gethui()
elseif type(gethiddenui) == "function" then
guiObj.Parent = gethiddenui()
end
end)
end
local function generateNativeStealthName(prefix)
local pfx = prefix or "RobloxGui_"
local okGuid, guid = pcall(function()
local hs = Svc.HttpService or game:GetService("HttpService")
return hs:GenerateGUID(false):gsub("-", ""):sub(1, 10)
end)
if okGuid and type(guid) == "string" and #guid > 0 then
return pfx .. guid
end
return pfx .. string.format("%05X%05X", math.random(0, 1048575), math.random(0, 1048575))
end
pcall(function()
local env = (getgenv and getgenv()) or _G
if env and type(env._KrestikHubCleanup) == "function" then
pcall(env._KrestikHubCleanup)
end
end)
local targetParent = nil
pcall(function()
if typeof(gethui) == "function" then
targetParent = gethui()
end
end)
if not targetParent then
targetParent = getSafeService("CoreGui")
end
if not targetParent then
targetParent = LocalPlayer:WaitForChild("PlayerGui")
end
do (function() for _, child in ipairs(targetParent:GetChildren()) do
if child.Name == "KrestikHubV3_Final" or child.Name == "KrestikHub_UI" or child:GetAttribute("IsKrestikHub") then
pcall(function() child:Destroy() end)
end
end end)() end
local EspContainer = markStealthInstance(Instance.new("Folder"))
EspContainer.Name = generateNativeStealthName("CoreRender_")
local _EspFallbackSG = nil
do (function()
local placed = false
local rawCoreGui = getSafeService("CoreGui")
if rawCoreGui then
local okCg = pcall(function()
EspContainer.Parent = rawCoreGui
end)
if okCg and EspContainer.Parent ~= nil then
placed = true
end
end
if not placed then
local pg = LocalPlayer and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5))
if pg then
local fallbackSG = markStealthInstance(Instance.new("ScreenGui"))
fallbackSG.Name = generateNativeStealthName("WorldOverlay_")
fallbackSG.ResetOnSpawn = false
fallbackSG.IgnoreGuiInset = true
fallbackSG.DisplayOrder = 999999
local okPg = pcall(function()
fallbackSG.Parent = pg
EspContainer.Parent = fallbackSG
end)
if okPg and EspContainer.Parent ~= nil then
_EspFallbackSG = fallbackSG
placed = true
else
pcall(function() fallbackSG:Destroy() end)
end
end
end
if not placed then
pcall(function() EspContainer.Parent = targetParent end)
end
end)() end
local SafeRef = {
isPlayerInGame = function(plr)
if not plr then return false end
local ok, valid = pcall(function()
local par = plr.Parent
return par ~= nil and par.ClassName == "Players"
end)
return ok and valid
end,
isLocalPlayer = function(plr)
if not plr or not LocalPlayer then return false end
if plr == LocalPlayer then return true end
if type(compareinstances) == "function" then
local okCmp, eq = pcall(compareinstances, plr, LocalPlayer)
if okCmp and eq then return true end
end
local ok, same = pcall(function()
return plr.UserId ~= 0 and plr.UserId == LocalPlayer.UserId
end)
return ok and same
end,
isWorkspace = function(inst)
if not inst then return false end
local ok, res = pcall(function()
return inst.ClassName == "Workspace"
end)
return ok and res
end,
isTerrain = function(inst)
if not inst then return false end
local ok, res = pcall(function()
return inst.ClassName == "Terrain"
end)
return ok and res
end,
isInWorkspace = function(inst)
if not inst then return false end
local ok, res = pcall(function()
if inst.Parent == nil then return false end
return inst:FindFirstAncestorOfClass("Workspace") ~= nil
end)
return ok and res
end,
isDead = function(hum)
if not hum then return false end
local ok, dead = pcall(function()
if hum.Health <= 0 then return true end
return hum:GetState() == Enum.HumanoidStateType.Dead
end)
return ok and dead
end,
isSameTeam = function(plr)
if not plr or not LocalPlayer then return false end
local ok, same = pcall(function()
if LocalPlayer.Team ~= nil and plr.Team ~= nil then
return LocalPlayer.Team == plr.Team or LocalPlayer.Team.Name == plr.Team.Name
end
return false
end)
return ok and same
end,
compare = function(a, b)
if a == b then return true end
if a == nil or b == nil then return false end
if type(compareinstances) == "function" then
local ok, eq = pcall(compareinstances, a, b)
if ok then return eq end
end
return false
end,
executorName = "Executor",
fastChar = nil,
fastCharRoot = nil,
fastCharHum = nil,
fastCharAnimate = nil,
fastCharAnimator = nil,
fastCharBaseParts = {},
fastCharLegParts = setmetatable({}, {__mode = "k"}),
fastCharParts = setmetatable({}, {__mode = "k"}),
silentTargetPart = nil,
silentTargetPlayer = nil,
silentTargetChance = 100
}
do (function()
local okEx, exName = pcall(function()
if type(identifyexecutor) == "function" then
return identifyexecutor()
elseif type(getexecutorname) == "function" then
return getexecutorname()
end
return nil
end)
if okEx and type(exName) == "string" and exName ~= "" then
SafeRef.executorName = exName
end
local charDescAddConn, charDescRemConn = nil, nil
local function disconnectCharDescConns()
if charDescAddConn then pcall(function() charDescAddConn:Disconnect() end); charDescAddConn = nil end
if charDescRemConn then pcall(function() charDescRemConn:Disconnect() end); charDescRemConn = nil end
end
local LEG_NAMES = { ["LeftFoot"] = true, ["RightFoot"] = true, ["Left Leg"] = true, ["Right Leg"] = true }
local function trackDescAdd(d)
SafeRef.fastCharParts[d] = true
if d:IsA("BasePart") then
local arr = SafeRef.fastCharBaseParts
arr[#arr + 1] = d
if d.Name == "HumanoidRootPart" then
SafeRef.fastCharRoot = d
elseif LEG_NAMES[d.Name] then
SafeRef.fastCharLegParts[d] = true
end
elseif d:IsA("Humanoid") then
SafeRef.fastCharHum = d
local anim = d:FindFirstChildOfClass("Animator")
if anim then SafeRef.fastCharAnimator = anim end
elseif d:IsA("Animator") then
SafeRef.fastCharAnimator = d
elseif d:IsA("LocalScript") and d.Name == "Animate" then
SafeRef.fastCharAnimate = d
end
end
local function bindFastCharCache(char)
disconnectCharDescConns()
table.clear(SafeRef.fastCharParts)
table.clear(SafeRef.fastCharBaseParts)
table.clear(SafeRef.fastCharLegParts)
SafeRef.fastChar = char
SafeRef.fastCharRoot = nil
SafeRef.fastCharHum = nil
SafeRef.fastCharAnimate = nil
SafeRef.fastCharAnimator = nil
if not char then return end
SafeRef.fastCharParts[char] = true
pcall(function()
for _, d in ipairs(char:GetDescendants()) do
trackDescAdd(d)
end
end)
pcall(function()
charDescAddConn = char.DescendantAdded:Connect(trackDescAdd)
charDescRemConn = char.DescendantRemoving:Connect(function(d)
SafeRef.fastCharParts[d] = nil
SafeRef.fastCharLegParts[d] = nil
if SafeRef.fastCharHum == d then
SafeRef.fastCharHum = nil
SafeRef.fastCharAnimator = nil
elseif SafeRef.fastCharRoot == d then
SafeRef.fastCharRoot = nil
elseif SafeRef.fastCharAnimator == d then
SafeRef.fastCharAnimator = nil
elseif SafeRef.fastCharAnimate == d then
SafeRef.fastCharAnimate = nil
end
if d:IsA("BasePart") then
local arr = SafeRef.fastCharBaseParts
for i = #arr, 1, -1 do
if arr[i] == d then
table.remove(arr, i)
break
end
end
end
end)
end)
end
SafeRef.clearFastCharCache = function()
disconnectCharDescConns()
table.clear(SafeRef.fastCharParts)
table.clear(SafeRef.fastCharBaseParts)
table.clear(SafeRef.fastCharLegParts)
SafeRef.fastChar = nil
SafeRef.fastCharRoot = nil
SafeRef.fastCharHum = nil
SafeRef.fastCharAnimate = nil
SafeRef.fastCharAnimator = nil
end
SafeRef.getLocalRig = function()
local c = SafeRef.fastChar
if not c or not c.Parent then
c = LocalPlayer and LocalPlayer.Character or nil
if c and c.Parent then
bindFastCharCache(c)
else
return nil, nil, nil
end
end
local r = SafeRef.fastCharRoot
if not r or not r.Parent then
r = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart
SafeRef.fastCharRoot = r
end
local h = SafeRef.fastCharHum
if not h or not h.Parent then
h = c:FindFirstChildOfClass("Humanoid")
SafeRef.fastCharHum = h
end
return c, r, h
end
if LocalPlayer then
if LocalPlayer.Character then
bindFastCharCache(LocalPlayer.Character)
end
table.insert(connections, LocalPlayer.CharacterAdded:Connect(function(c)
bindFastCharCache(c)
end))
table.insert(connections, LocalPlayer.CharacterRemoving:Connect(function()
bindFastCharCache(nil)
end))
end
end)() end
local CharacterCacheMap = setmetatable({}, {__mode = "k"})
local CharacterScanTickMap = setmetatable({}, {__mode = "k"})
local function isValidRigModel(m)
if not m or not m:IsA("Model") or SafeRef.isWorkspace(m) or not SafeRef.isInWorkspace(m) then return false end
if isStealthInstance(m) then return false end
return (m:FindFirstChild("HumanoidRootPart") ~= nil)
or (m:FindFirstChild("Head") ~= nil)
or (m:FindFirstChild("UpperTorso") ~= nil)
or (m:FindFirstChild("Torso") ~= nil)
or (m:FindFirstChildOfClass("Humanoid") ~= nil)
end
local function isRigAliveAndValid(m)
if not isValidRigModel(m) then return false end
if m:FindFirstChildOfClass("VehicleSeat") then return false end
local hum = m:FindFirstChildOfClass("Humanoid")
if hum and SafeRef.isDead(hum) then
return false
end
return true
end
local function getCharacter(player)
if not player then return nil end
if not SafeRef.isLocalPlayer(player) and not SafeRef.isPlayerInGame(player) then
CharacterCacheMap[player] = nil
return nil
end
local direct = player.Character
if direct then
if isValidRigModel(direct) then
local dHum = direct:FindFirstChildOfClass("Humanoid")
if dHum and SafeRef.isDead(dHum) then
CharacterCacheMap[player] = nil
return nil
end
CharacterCacheMap[player] = direct
return direct
end
if CharacterCacheMap[player] == direct or not SafeRef.isInWorkspace(direct) then
CharacterCacheMap[player] = nil
end
end
local cached = CharacterCacheMap[player]
if cached then
if (direct and direct ~= cached) or not isRigAliveAndValid(cached) then
CharacterCacheMap[player] = nil
else
return cached
end
end
local now = tick()
if (now - (CharacterScanTickMap[player] or 0)) >= 0.65 then
CharacterScanTickMap[player] = now
local pName = player.Name
local pDisp = player.DisplayName
local pUid = player.UserId
local folderNames = {"Players", "Characters", "Entities", "Agents", "Rigs", "Living", "Combatants", "Fighters"}
for _, fName in ipairs(folderNames) do
local folder = Svc.Workspace:FindFirstChild(fName)
if folder then
local found = folder:FindFirstChild(pName) or folder:FindFirstChild(pDisp)
if found and isRigAliveAndValid(found) then
local owner = Svc.Players:GetPlayerFromCharacter(found)
if owner == nil or owner == player then
CharacterCacheMap[player] = found
return found
end
end
for _, sub in ipairs(folder:GetChildren()) do
if sub:IsA("Folder") or sub:IsA("Model") then
local nested = sub:FindFirstChild(pName) or sub:FindFirstChild(pDisp)
if nested and isRigAliveAndValid(nested) then
local owner = Svc.Players:GetPlayerFromCharacter(nested)
if owner == nil or owner == player then
CharacterCacheMap[player] = nested
return nested
end
end
end
end
end
end
for _, child in ipairs(Svc.Workspace:GetChildren()) do
if child:IsA("Model") and (child.Name == pName or child.Name == pDisp or child:GetAttribute("UserId") == pUid or child:GetAttribute("Player") == pName) then
if child:FindFirstChildOfClass("Humanoid") and isRigAliveAndValid(child) then
local owner = Svc.Players:GetPlayerFromCharacter(child)
if owner == nil or owner == player then
CharacterCacheMap[player] = child
return child
end
end
end
end
end
return nil
end
local CachedLocalVehicleModel = nil
local CachedVehiclePartSet = {}
local CachedVehiclePartsList = {}
local function rebuildVehiclePartCache(vehModel)
if CachedLocalVehicleModel == vehModel and #CachedVehiclePartsList > 0 then
return
end
CachedLocalVehicleModel = vehModel
table.clear(CachedVehiclePartSet)
table.clear(CachedVehiclePartsList)
if vehModel and vehModel.Parent then
for _, d in ipairs(vehModel:GetDescendants()) do
if d:IsA("BasePart") then
CachedVehiclePartSet[d] = true
table.insert(CachedVehiclePartsList, d)
end
end
end
end
local function isLocalCharPart(inst)
if not inst or not LocalPlayer then return false end
local char = getCharacter(LocalPlayer) or LocalPlayer.Character
return char ~= nil and (inst == char or inst:IsDescendantOf(char))
end
local function isLocalVehiclePart(inst)
if CachedVehiclePartSet[inst] then return true end
local veh = CachedLocalVehicleModel
return veh and veh.Parent and (inst == veh or inst:IsDescendantOf(veh))
end
local function getEntityTeamTag(player, char)
if player and player.Team and player.Team.Name ~= "" and player.Team.Name:lower() ~= "neutral" then
return player.Team.Name:lower()
end
for _, key in ipairs({"Team", "team", "Faction", "faction", "Side", "side", "TeamName"}) do
local pv = player and player:GetAttribute(key)
if type(pv) == "string" and pv ~= "" and pv:lower() ~= "none" and pv:lower() ~= "neutral" then
return pv:lower()
end
if char then
local cv = char:GetAttribute(key)
if type(cv) == "string" and cv ~= "" and cv:lower() ~= "none" and cv:lower() ~= "neutral" then
return cv:lower()
end
end
end
for _, cont in ipairs({player, player and player:FindFirstChild("leaderstats"), char}) do
if cont then
for _, key in ipairs({"Team", "Faction", "Side"}) do
local obj = cont:FindFirstChild(key)
if obj and obj:IsA("StringValue") and obj.Value ~= "" and obj.Value:lower() ~= "none" and obj.Value:lower() ~= "neutral" then
return obj.Value:lower()
end
end
end
end
if char and char.Parent and not SafeRef.isWorkspace(char.Parent) then
local pn = char.Parent.Name:lower()
if pn == "terrorists" or pn == "counter-terrorists" or pn == "counterterrorists" or pn == "t" or pn == "ct" or pn == "red" or pn == "blue" then
return pn
end
end
return nil
end
local function isPlayerTeammate(player, char)
if not player or SafeRef.isLocalPlayer(player) then return false end
if LocalPlayer.Team ~= nil and player.Team ~= nil then
return SafeRef.isSameTeam(player)
end
local myChar = getCharacter(LocalPlayer)
local myTag = getEntityTeamTag(LocalPlayer, myChar)
local theirTag = getEntityTeamTag(player, char)
if myTag and theirTag then
return myTag == theirTag
end
return false
end
local function isCharacterAlive(char)
if not char or not SafeRef.isInWorkspace(char) then return false end
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then
return not SafeRef.isDead(hum)
end
local attrHp = char:GetAttribute("Health") or char:GetAttribute("HP")
if type(attrHp) == "number" then
return attrHp > 0
end
local valHp = char:FindFirstChild("Health") or char:FindFirstChild("HP")
if valHp and (valHp:IsA("NumberValue") or valHp:IsA("IntValue")) then
return valHp.Value > 0
end
return true
end
local function resolveTargetBodyPart(char, prefName)
if not char or not char.Parent then return nil end
if prefName == "Torso" then
return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("Chest") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
elseif prefName == "Head" then
return char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
else
return char:FindFirstChild(prefName) or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart")
end
end
local function isSuspiciousACName(rawName)
local name = tostring(rawName):lower()
return name:find("anticheat") or name:find("anti_cheat") or name:find("anti%-cheat")
or name:find("ac_check") or name:find("ac_detect") or name:find("ac_log") or name:find("ac_report")
or name:find("cheatdetect") or name:find("exploitdetect") or name:find("securitycheck")
or name:find("tamper") or name:find("integrity") or name:find("flagplayer")
or name:find("speedhack") or name:find("noclip") or name:find("flydetect")
or name:find("verifypos") or name:find("positioncheck") or name:find("rubberband")
or name:find("telemetry") or name:find("banremote") or name:find("kickremote")
or name:find("logerror") or name:find("clienterror") or name:find("scripterror")
or name:find("stacktrace") or name:find("violat") or name:find("punish")
or name:find("hyperion") or name:find("byfron") or name:find("adonis")
or name:find("clientflag") or name:find("hitverify") or name:find("recoilcheck")
or name:find("spreadcheck") or name:find("coinfarm") or name:find("nocliptrap")
or name:find("emoteglitch") or name:find("votekicklog") or name:find("speedexploit")
or name:find("eh_ac") or name:find("securityreport") or name:find("anticheatreport")
or name:find("exploitlog") or name:find("clientcheck") or name:find("integritycheck")
end
local function sanitizeAntiCheatConnections()
if not getconnections then return end
local signalsToClean = {
LocalPlayer and LocalPlayer.Idled,
Svc.LogService and Svc.LogService.MessageOut,
Svc.ScriptContext and Svc.ScriptContext.Error
}
local char = getCharacter(LocalPlayer)
if char then
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if hum then
table.insert(signalsToClean, hum.StateChanged)
pcall(function() table.insert(signalsToClean, hum:GetPropertyChangedSignal("WalkSpeed")) end)
pcall(function() table.insert(signalsToClean, hum:GetPropertyChangedSignal("JumpPower")) end)
pcall(function() table.insert(signalsToClean, hum:GetPropertyChangedSignal("JumpHeight")) end)
pcall(function() table.insert(signalsToClean, hum:GetPropertyChangedSignal("PlatformStand")) end)
end
if root then
pcall(function() table.insert(signalsToClean, root:GetPropertyChangedSignal("CanCollide")) end)
pcall(function() table.insert(signalsToClean, root:GetPropertyChangedSignal("AssemblyLinearVelocity")) end)
end
end
local checkOurFn = (type(isourclosure) == "function" and isourclosure)
or (type(isexecutorclosure) == "function" and isexecutorclosure)
or (type(checkclosure) == "function" and checkclosure)
or nil
for _, sig in ipairs(signalsToClean) do
if sig then
local okList, conns = pcall(getconnections, sig)
if okList and type(conns) == "table" then
for _, conn in ipairs(conns) do
pcall(function()
local fn = conn.Function
if type(fn) ~= "function" then return end
if checkOurFn then
local okOurs, ours = pcall(checkOurFn, fn)
if okOurs and ours then return end
end
if debug and type(debug.getinfo) == "function" then
local okInfo, info = pcall(debug.getinfo, fn)
local fnSrc = (okInfo and type(info) == "table" and info.source) and tostring(info.source):lower() or ""
if fnSrc:find("anticheat", 1, true) or fnSrc:find("anti_cheat", 1, true)
or (checkOurFn and fnSrc:find("exploit", 1, true)) or fnSrc:find("antiexploit", 1, true)
or fnSrc:find("adonis", 1, true) or fnSrc:find("byfron", 1, true) or fnSrc:find("hyperion", 1, true) then
if type(conn.Disable) == "function" then
conn:Disable()
ACBlockedCount = ACBlockedCount + 1
end
end
end
end)
end
end
end
end
end
local function hasAggressivePhysicsFeatureEnabled()
return Config.SpeedOn or Config.FlyOn or Config.NoClipOn or Config.JumpOn or Config.InfJumpOn
or Config.VehicleSpeedOn or Config.VehicleFlyOn or Config.DERecordActive or Config.TBAutoOrders or Config.CRCartFlyOn
or Config.SilentAimOn or Config.HitboxOn or Config.LowGravity or Config.SpinBot or Config.JesusWalk
or Config.AntiRagdoll or Config.CameraFOVOn
or (Config.ActiveGameMode == "BloxStrike" and Config.BSSilentAim)
end
local function grantClientPhysicsAuthority()
if Config.ACStealthLegitMode and not hasAggressivePhysicsFeatureEnabled() then
return
end
pcall(function()
if setsimulationradius then
setsimulationradius(1000, 1000)
elseif sethiddenproperty then
sethiddenproperty(LocalPlayer, "MaximumSimulationRadius", 1000)
sethiddenproperty(LocalPlayer, "SimulationRadius", 1000)
end
end)
end
do (function()
local env = (type(getgenv) == "function" and getgenv()) or _G
local hookStore = env._KrestikVelocityHooks
if type(hookStore) ~= "table" then
hookStore = { installed = false, kickHooked = false, ctx = nil }
env._KrestikVelocityHooks = hookStore
end
local function getFastSilentTarget()
local isBS = (Config.ActiveGameMode == "BloxStrike" and Config.BSSilentAim)
if not Config.SilentAimOn and not isBS then return nil end
local part = SafeRef.silentTargetPart
if not part or not part.Parent then return nil end
local chance = SafeRef.silentTargetChance or 100
if chance < 100 and math.random(1, 100) > chance then
return nil
end
return part
end
local myCtx = {
active = true,
config = Config,
localPlayer = LocalPlayer,
targetParent = targetParent,
espContainer = EspContainer,
hiddenInstances = HiddenInstances,
safeRef = SafeRef,
vehiclePartSet = CachedVehiclePartSet,
compare = SafeRef.compare,
isSuspicious = isSuspiciousACName,
shouldHook = function()
local modeShield = (Config.ActiveGameMode == "EmergencyHamburg" and Config.EHACShield)
or (Config.ActiveGameMode == "Doors" and Config.DoorsACShield)
or (Config.ActiveGameMode == "MurderMystery2" and Config.MM2ACShield)
or (Config.ActiveGameMode == "BloxStrike" and Config.BloxStrikeACShield)
return running
and (Config.AntiCheatBypass or modeShield)
and (not Config.ACStealthLegitMode or hasAggressivePhysicsFeatureEnabled())
end,
shouldBlockKick = function()
return running and Config.AntiCheatBypass
end,
onBlocked = function()
ACBlockedCount = ACBlockedCount + 1
end,
getSilentTarget = getFastSilentTarget
}
hookStore.ctx = myCtx
SafeRef.hookCtx = myCtx
SafeRef.hooksInstalled = hookStore.installed
pcall(function()
if not hookStore.installed and type(hookmetamethod) == "function" and type(newcclosure) == "function" and type(getnamecallmethod) == "function" and type(checkcaller) == "function" then
local dummyKickFn = newcclosure(function()
local ctx = hookStore.ctx
if ctx and ctx.active then
ctx.onBlocked()
end
return nil
end)
if not hookStore.kickHooked and type(hookfunction) == "function" then
pcall(function()
local kickFn = LocalPlayer and LocalPlayer.Kick
if type(kickFn) == "function" then
local oldKick = nil
oldKick = hookfunction(kickFn, newcclosure(function(self, ...)
local ctx = hookStore.ctx
if ctx and ctx.active and ctx.shouldBlockKick() and not checkcaller() and ctx.compare(self, ctx.localPlayer) then
ctx.onBlocked()
return nil
end
if oldKick then
return oldKick(self, ...)
end
return nil
end))
hookStore.kickHooked = true
end
end)
end
local old_index
old_index = hookmetamethod(game, "__index", newcclosure(function(self, key)
local ctx = hookStore.ctx
if not ctx or not ctx.active or checkcaller() or not ctx.shouldHook() then
return old_index(self, key)
end
local cfg = ctx.config
local sRef = ctx.safeRef
if (key == "Kick" or key == "kick") and typeof(self) == "Instance" and ctx.compare(self, ctx.localPlayer) then
ctx.onBlocked()
return dummyKickFn
elseif key == "WalkSpeed" or key == "JumpPower" or key == "JumpHeight" or key == "HipHeight" or key == "PlatformStand" or key == "Sit" or key == "AutoRotate" then
if typeof(self) == "Instance" and self == sRef.fastCharHum then
if key == "WalkSpeed" then
if cfg.ActiveGameMode == "BloxStrike" then return 15.5 end
return 16
end
if key == "JumpPower" then return 50 end
if key == "JumpHeight" then return 7.2 end
if key == "HipHeight" then return 2.0 end
if key == "PlatformStand" and (cfg.FlyOn or cfg.DERecordActive or cfg.AntiRagdoll) then return false end
if key == "Sit" and cfg.SitSpam then return false end
if key == "AutoRotate" and cfg.SpinBot then return true end
end
elseif key == "CanCollide" or key == "AssemblyLinearVelocity" or key == "Velocity" or key == "AssemblyAngularVelocity" or key == "RotVelocity" then
if typeof(self) == "Instance" then
if (cfg.DERecordActive or cfg.VehicleFlyOn or cfg.VehicleSpeedOn or cfg.VehicleNoFlip or cfg.CRCartFlyOn) and ctx.vehiclePartSet[self] then
if key == "CanCollide" then
return true
elseif key == "AssemblyAngularVelocity" or key == "RotVelocity" then
return Vector3.zero
else
local realVel = old_index(self, key)
if typeof(realVel) == "Vector3" and realVel.Magnitude > 165 then
return realVel.Unit * 155
end
end
elseif sRef.fastCharParts[self] then
if key == "CanCollide" and cfg.NoClipOn then
return true
elseif (key == "AssemblyAngularVelocity" or key == "RotVelocity") and cfg.SpinBot then
return Vector3.zero
elseif (key == "AssemblyLinearVelocity" or key == "Velocity") and (cfg.SpeedOn or cfg.FlyOn or cfg.JumpOn or cfg.InfJumpOn or cfg.JesusWalk or cfg.TweenTP) then
if type(getcallingscript) == "function" then
local okCs, callerScript = pcall(getcallingscript)
if okCs and typeof(callerScript) == "Instance" and old_index(callerScript, "Name") == "Animate" then
return old_index(self, key)
end
end
local realVel = old_index(self, key)
if typeof(realVel) == "Vector3" then
local horiz = Vector3.new(realVel.X, 0, realVel.Z)
local clampedY = math.clamp(realVel.Y, -55, 52)
if horiz.Magnitude > 18 then
local clamped = horiz.Unit * 16
return Vector3.new(clamped.X, clampedY, clamped.Z)
elseif realVel.Y ~= clampedY then
return Vector3.new(realVel.X, clampedY, realVel.Z)
end
end
end
end
end
elseif key == "Size" and cfg.HitboxOn and typeof(self) == "Instance" and not sRef.fastCharParts[self] then
local hbOrig = sRef.expandedHitboxSet and sRef.expandedHitboxSet[self]
if hbOrig and hbOrig.Size then
return hbOrig.Size
end
elseif key == "FieldOfView" and typeof(self) == "Instance" and old_index(self, "ClassName") == "Camera" then
if (cfg.ActiveGameMode == "BloxStrike" and cfg.BloxStrikeACShield) or cfg.CameraFOVOn then
return 70
end
elseif (key == "Hit" or key == "Target") and typeof(self) == "Instance" and old_index(self, "ClassName") == "Mouse" then
if cfg.SilentAimOn or (cfg.ActiveGameMode == "BloxStrike" and cfg.BSSilentAim) then
local stPart = ctx.getSilentTarget()
if stPart then
if key == "Hit" then return old_index(stPart, "CFrame") end
if key == "Target" then return stPart end
end
end
elseif key == "Gravity" and typeof(self) == "Instance" and old_index(self, "ClassName") == "Workspace" then
return 196.2
end
return old_index(self, key)
end))
local old_newindex
old_newindex = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
local ctx = hookStore.ctx
if not ctx or not ctx.active or checkcaller() or not ctx.shouldHook() then
return old_newindex(self, key, value)
end
local cfg = ctx.config
local sRef = ctx.safeRef
if key == "CanCollide" and value == true and typeof(self) == "Instance" then
if (cfg.DERecordActive or cfg.VehicleFlyOn or cfg.CRCartFlyOn) and ctx.vehiclePartSet[self] then
return
elseif cfg.NoClipOn and sRef.fastCharParts[self] then
return
end
elseif (key == "WalkSpeed" or key == "JumpPower" or key == "JumpHeight" or key == "PlatformStand") and typeof(self) == "Instance" then
if self == sRef.fastCharHum then
if key == "WalkSpeed" and cfg.SpeedOn then return end
if key == "JumpPower" and cfg.JumpOn then return end
if key == "JumpHeight" and cfg.JumpOn then return end
if key == "PlatformStand" and value == true and (cfg.FlyOn or cfg.AntiRagdoll) then return end
end
elseif key == "Gravity" and cfg.LowGravity and typeof(self) == "Instance" and old_index and old_index(self, "ClassName") == "Workspace" then
return
end
return old_newindex(self, key, value)
end))
local old_namecall
old_namecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
local ctx = hookStore.ctx
if not ctx or not ctx.active or checkcaller() or not ctx.shouldHook() then
return old_namecall(self, ...)
end
if typeof(self) ~= "Instance" then
return old_namecall(self, ...)
end
local method = getnamecallmethod()
local cfg = ctx.config
local sRef = ctx.safeRef
if (method == "Kick" or method == "kick") and ctx.compare(self, ctx.localPlayer) then
ctx.onBlocked()
return nil
end
if method == "GetChildren" and (ctx.compare(self, ctx.targetParent) or ctx.compare(self, ctx.espContainer)) then
local res = old_namecall(self, ...)
if type(res) == "table" then
local hidden = ctx.hiddenInstances
local filtered = {}
for i = 1, #res do
local item = res[i]
if not hidden[item] then
filtered[#filtered + 1] = item
end
end
return filtered
end
return res
elseif (method == "FindFirstChild" or method == "FindFirstChildWhichIsA" or method == "FindFirstChildOfClass") and (ctx.compare(self, ctx.targetParent) or ctx.compare(self, ctx.espContainer)) then
local found = old_namecall(self, ...)
if found and ctx.hiddenInstances[found] then
return nil
end
return found
end
if method == "GetState" and self == sRef.fastCharHum then
local st = old_namecall(self, ...)
if (cfg.FlyOn or cfg.NoClipOn or cfg.DERecordActive) and (st == Enum.HumanoidStateType.PlatformStanding or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.StrafingNoPhysics) then
return Enum.HumanoidStateType.Running
end
if cfg.AntiRagdoll and (st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown) then
return Enum.HumanoidStateType.Running
end
return st
end
if cfg.SilentAimOn or (cfg.ActiveGameMode == "BloxStrike" and cfg.BSSilentAim) then
local selfCls = old_index and old_index(self, "ClassName") or nil
if (selfCls == "Workspace" and (method == "Raycast" or method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist"))
or (selfCls == "Camera" and (method == "ScreenPointToRay" or method == "ViewportPointToRay")) then
local stPart = ctx.getSilentTarget()
if stPart and old_index(stPart, "Parent") ~= nil then
local stPos = old_index(stPart, "Position")
if method == "ScreenPointToRay" or method == "ViewportPointToRay" then
local baseRay = old_namecall(self, ...)
if typeof(baseRay) == "Ray" then
local dir = stPos - baseRay.Origin
if dir.Magnitude > 0.01 then
return Ray.new(baseRay.Origin, dir.Unit)
end
end
elseif method == "Raycast" then
local origin, dir, rParams = ...
if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" then
local aimVec = stPos - origin
if aimVec.Magnitude > 0.01 and dir.Magnitude > 0.01 then
return old_namecall(self, origin, aimVec.Unit * dir.Magnitude, rParams)
end
end
else
local ray, arg2, arg3, arg4 = ...
if typeof(ray) == "Ray" then
local aimVec = stPos - ray.Origin
if aimVec.Magnitude > 0.01 and ray.Direction.Magnitude > 0.01 then
local newRay = Ray.new(ray.Origin, aimVec.Unit * ray.Direction.Magnitude)
return old_namecall(self, newRay, arg2, arg3, arg4)
end
end
end
end
end
end
if method == "FireServer" or method == "Fire" then
local selfName = old_index and old_index(self, "Name") or self.Name
if ctx.isSuspicious(selfName) then
ctx.onBlocked()
return nil
end
local nameLow = tostring(selfName):lower()
if not (nameLow:find("chat", 1, true) or nameLow:find("saymessage", 1, true) or nameLow:find("whisper", 1, true)) then
local firstArg = select(1, ...)
if type(firstArg) == "string" then
local lowArg = firstArg:lower()
if lowArg:find("exploit", 1, true) or lowArg:find("anticheat", 1, true) or lowArg:find("speedhack", 1, true) or lowArg:find("flyhack", 1, true) or lowArg:find("noclip", 1, true) then
ctx.onBlocked()
return nil
end
end
end
end
return old_namecall(self, ...)
end))
hookStore.installed = true
SafeRef.hooksInstalled = true
end
end)
end)() end
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
table.insert(connections, LocalPlayer.CharacterAdded:Connect(function()
task.wait(0.4)
if running and Config.AntiCheatBypass then
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
end
end))
table.insert(threads, task.spawn(function()
while running do
task.wait(4.0)
if Config.AntiCheatBypass then
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
end
end
end))
local function getVehicleData()
local char = getCharacter(LocalPlayer)
if not char then return nil, nil, nil end
local hum = char:FindFirstChildOfClass("Humanoid")
if not hum or not hum.SeatPart then return nil, nil, nil end
local seat = nil
if hum.SeatPart:IsA("VehicleSeat") then
seat = hum.SeatPart
elseif hum.SeatPart.Parent then
seat = hum.SeatPart.Parent:FindFirstChildOfClass("VehicleSeat") or hum.SeatPart
end
if not seat then
CachedLocalVehicleModel = nil
table.clear(CachedVehiclePartSet)
table.clear(CachedVehiclePartsList)
return nil, nil, nil
end
local rootPart = seat.AssemblyRootPart or seat
local vehicleModel = seat:FindFirstAncestorOfClass("Model")
if vehicleModel ~= CachedLocalVehicleModel then
rebuildVehiclePartCache(vehicleModel)
end
return seat, rootPart, vehicleModel
end
local UI = {}
local gui = markStealthInstance(Instance.new("ScreenGui"))
gui.Name = generateNativeStealthName("RobloxGui_")
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
protectStealthGui(gui)
if not gui.Parent then
local okGuiP = pcall(function()
gui.Parent = targetParent
end)
if not okGuiP or not gui.Parent then
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
end
local function applyCyanDarkGradient(parentObj, rotationDeg, isHeader)
local grad = Instance.new("UIGradient")
grad.Rotation = rotationDeg or 135
if isHeader then
grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(14, 116, 144)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(17, 36, 48)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(13, 15, 20))
})
else
grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(16, 36, 48)),
ColorSequenceKeypoint.new(0.35, Color3.fromRGB(14, 16, 22)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(11, 12, 16))
})
end
grad.Parent = parentObj
return grad
end
local function applyCyanStrokeGradient(strokeObj, rotationDeg)
local grad = Instance.new("UIGradient")
grad.Rotation = rotationDeg or 45
grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(6, 182, 212)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 116, 144)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(24, 34, 46))
})
grad.Parent = strokeObj
return grad
end
local mainFrame = Instance.new("Frame", gui)
mainFrame.Size = UDim2.new(0, 680, 0, 445)
mainFrame.Position = UDim2.new(0.5, -340, 0.5, -222)
mainFrame.BackgroundColor3 = Color3.fromRGB(14, 15, 20)
mainFrame.BackgroundTransparency = 0.04
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
do (function()
local mainCorner = Instance.new("UICorner", mainFrame)
mainCorner.CornerRadius = UDim.new(0, 10)
local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Thickness = 1.2
applyCyanStrokeGradient(mainStroke, 135)
function UI.makeDraggable(dragHandle, targetFrame)
local dragging = false
local dragInput, dragStart, startPos
dragHandle.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = targetFrame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
dragHandle.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
table.insert(connections, Svc.UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
targetFrame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end))
end
local leftSidebar = Instance.new("Frame", mainFrame)
leftSidebar.Name = "NeverloseSidebar"
leftSidebar.Size = UDim2.new(0, 158, 1, 0)
leftSidebar.Position = UDim2.new(0, 0, 0, 0)
leftSidebar.BackgroundColor3 = Color3.fromRGB(11, 12, 16)
leftSidebar.BorderSizePixel = 0
local sidebarDivider = Instance.new("Frame", leftSidebar)
sidebarDivider.Size = UDim2.new(0, 1, 1, 0)
sidebarDivider.Position = UDim2.new(1, -1, 0, 0)
sidebarDivider.BackgroundColor3 = Color3.fromRGB(34, 42, 54)
sidebarDivider.BorderSizePixel = 0
local brandHeader = Instance.new("Frame", leftSidebar)
brandHeader.Size = UDim2.new(1, 0, 0, 48)
brandHeader.BackgroundTransparency = 1
UI.makeDraggable(brandHeader, mainFrame)
local logoBox = Instance.new("Frame", brandHeader)
logoBox.Size = UDim2.new(0, 26, 0, 26)
logoBox.Position = UDim2.new(0, 12, 0.5, -13)
logoBox.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
logoBox.BorderSizePixel = 0
Instance.new("UICorner", logoBox).CornerRadius = UDim.new(0, 6)
local logoTxt = Instance.new("TextLabel", logoBox)
logoTxt.Size = UDim2.new(1, 0, 1, 0)
logoTxt.BackgroundTransparency = 1
logoTxt.Text = "K"
logoTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
logoTxt.Font = Enum.Font.GothamBlack
logoTxt.TextSize = 13
UI.titleLabel = Instance.new("TextLabel", brandHeader)
UI.titleLabel.Size = UDim2.new(1, -46, 0, 16)
UI.titleLabel.Position = UDim2.new(0, 44, 0, 10)
UI.titleLabel.Text = langStr("Title")
UI.titleLabel.TextColor3 = Color3.fromRGB(245, 248, 252)
UI.titleLabel.Font = Enum.Font.GothamBold
UI.titleLabel.TextSize = 11
UI.titleLabel.TextXAlignment = Enum.TextXAlignment.Left
UI.titleLabel.BackgroundTransparency = 1
local subBrandLabel = Instance.new("TextLabel", brandHeader)
subBrandLabel.Size = UDim2.new(1, -46, 0, 12)
subBrandLabel.Position = UDim2.new(0, 44, 0, 26)
subBrandLabel.Text = "VELOCITY OPT v8"
subBrandLabel.TextColor3 = Color3.fromRGB(6, 182, 212)
subBrandLabel.Font = Enum.Font.Code
subBrandLabel.TextSize = 8.5
subBrandLabel.TextXAlignment = Enum.TextXAlignment.Left
subBrandLabel.BackgroundTransparency = 1
UI.categoryScroll = Instance.new("ScrollingFrame", leftSidebar)
UI.categoryScroll.Size = UDim2.new(1, -12, 1, -116)
UI.categoryScroll.Position = UDim2.new(0, 6, 0, 52)
UI.categoryScroll.BackgroundTransparency = 1
UI.categoryScroll.BorderSizePixel = 0
UI.categoryScroll.ScrollBarThickness = 2
UI.categoryScroll.ScrollBarImageColor3 = Color3.fromRGB(6, 182, 212)
UI.categoryScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.categoryScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local categoryLayout = Instance.new("UIListLayout", UI.categoryScroll)
categoryLayout.FillDirection = Enum.FillDirection.Vertical
categoryLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
categoryLayout.Padding = UDim.new(0, 4)
categoryLayout.SortOrder = Enum.SortOrder.LayoutOrder
local accountCard = Instance.new("Frame", leftSidebar)
accountCard.Name = "RobloxAccountCard"
accountCard.Size = UDim2.new(1, -14, 0, 52)
accountCard.Position = UDim2.new(0, 7, 1, -59)
accountCard.BackgroundColor3 = Color3.fromRGB(16, 18, 25)
accountCard.BorderSizePixel = 0
Instance.new("UICorner", accountCard).CornerRadius = UDim.new(0, 8)
local accStroke = Instance.new("UIStroke", accountCard)
accStroke.Color = Color3.fromRGB(22, 78, 99)
accStroke.Thickness = 1
local avatarFrame = Instance.new("Frame", accountCard)
avatarFrame.Size = UDim2.new(0, 34, 0, 34)
avatarFrame.Position = UDim2.new(0, 8, 0.5, -17)
avatarFrame.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
avatarFrame.BorderSizePixel = 0
Instance.new("UICorner", avatarFrame).CornerRadius = UDim.new(1, 0)
local avStroke = Instance.new("UIStroke", avatarFrame)
avStroke.Color = Color3.fromRGB(6, 182, 212)
avStroke.Thickness = 1.2
local avatarImg = Instance.new("ImageLabel", avatarFrame)
avatarImg.Size = UDim2.new(1, 0, 1, 0)
avatarImg.BackgroundTransparency = 1
avatarImg.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", avatarImg).CornerRadius = UDim.new(1, 0)
if LocalPlayer and LocalPlayer.UserId then
avatarImg.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", LocalPlayer.UserId)
task.spawn(function()
local okThumb, thumbUrl, isReady = pcall(function()
return Svc.Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
if okThumb and isReady and thumbUrl and thumbUrl ~= "" and avatarImg and avatarImg.Parent then
avatarImg.Image = thumbUrl
end
end)
end
local onlineDot = Instance.new("Frame", avatarFrame)
onlineDot.Size = UDim2.new(0, 8, 0, 8)
onlineDot.Position = UDim2.new(1, -8, 1, -8)
onlineDot.BackgroundColor3 = Color3.fromRGB(52, 211, 153)
onlineDot.BorderSizePixel = 0
onlineDot.ZIndex = 3
Instance.new("UICorner", onlineDot).CornerRadius = UDim.new(1, 0)
local dotStroke = Instance.new("UIStroke", onlineDot)
dotStroke.Color = Color3.fromRGB(16, 18, 25)
dotStroke.Thickness = 1.5
local accDisplayName = Instance.new("TextLabel", accountCard)
accDisplayName.Size = UDim2.new(1, -50, 0, 15)
accDisplayName.Position = UDim2.new(0, 48, 0, 7)
accDisplayName.BackgroundTransparency = 1
accDisplayName.Font = Enum.Font.GothamBold
accDisplayName.TextSize = 10
accDisplayName.TextColor3 = Color3.fromRGB(244, 246, 250)
accDisplayName.TextXAlignment = Enum.TextXAlignment.Left
accDisplayName.TextTruncate = Enum.TextTruncate.AtEnd
accDisplayName.Text = (LocalPlayer and LocalPlayer.DisplayName) or "Player"
local accUsername = Instance.new("TextLabel", accountCard)
accUsername.Size = UDim2.new(1, -50, 0, 12)
accUsername.Position = UDim2.new(0, 48, 0, 21)
accUsername.BackgroundTransparency = 1
accUsername.Font = Enum.Font.Code
accUsername.TextSize = 8.5
accUsername.TextColor3 = Color3.fromRGB(148, 163, 184)
accUsername.TextXAlignment = Enum.TextXAlignment.Left
accUsername.TextTruncate = Enum.TextTruncate.AtEnd
accUsername.Text = "@" .. ((LocalPlayer and LocalPlayer.Name) or "user")
UI.accShieldBadge = Instance.new("TextLabel", accountCard)
UI.accShieldBadge.Size = UDim2.new(1, -50, 0, 12)
UI.accShieldBadge.Position = UDim2.new(0, 48, 0, 34)
UI.accShieldBadge.BackgroundTransparency = 1
UI.accShieldBadge.Font = Enum.Font.Code
UI.accShieldBadge.TextSize = 8
UI.accShieldBadge.TextColor3 = Color3.fromRGB(52, 211, 153)
UI.accShieldBadge.TextXAlignment = Enum.TextXAlignment.Left
UI.accShieldBadge.Text = "AC: " .. SafeRef.executorName:sub(1, 14)
UI.rightWorkspace = Instance.new("Frame", mainFrame)
UI.rightWorkspace.Size = UDim2.new(1, -158, 1, 0)
UI.rightWorkspace.Position = UDim2.new(0, 158, 0, 0)
UI.rightWorkspace.BackgroundTransparency = 1
local topBar = Instance.new("Frame", UI.rightWorkspace)
topBar.Size = UDim2.new(1, 0, 0, 44)
topBar.BackgroundTransparency = 1
UI.makeDraggable(topBar, mainFrame)
local searchBarFrame = Instance.new("Frame", topBar)
searchBarFrame.Size = UDim2.new(1, -92, 0, 26)
searchBarFrame.Position = UDim2.new(0, 12, 0.5, -13)
searchBarFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
searchBarFrame.BorderSizePixel = 0
Instance.new("UICorner", searchBarFrame).CornerRadius = UDim.new(0, 7)
local searchStroke = Instance.new("UIStroke", searchBarFrame)
searchStroke.Color = Color3.fromRGB(36, 44, 58)
local searchIcon = Instance.new("TextLabel", searchBarFrame)
searchIcon.Size = UDim2.new(0, 24, 1, 0)
searchIcon.Position = UDim2.new(0, 4, 0, 0)
searchIcon.BackgroundTransparency = 1
searchIcon.Text = "\u{1F50D}"
searchIcon.TextColor3 = Color3.fromRGB(6, 182, 212)
searchIcon.Font = Enum.Font.GothamBold
searchIcon.TextSize = 10
UI.searchBox = Instance.new("TextBox", searchBarFrame)
UI.searchBox.Size = UDim2.new(1, -54, 1, 0)
UI.searchBox.Position = UDim2.new(0, 28, 0, 0)
UI.searchBox.BackgroundTransparency = 1
UI.searchBox.Text = ""
UI.searchBox.TextColor3 = Color3.fromRGB(240, 244, 248)
UI.searchBox.PlaceholderColor3 = Color3.fromRGB(120, 130, 145)
UI.searchBox.Font = Enum.Font.GothamMedium
UI.searchBox.TextSize = 10
UI.searchBox.TextXAlignment = Enum.TextXAlignment.Left
UI.searchBox.ClearTextOnFocus = false
UI.searchClearBtn = Instance.new("TextButton", searchBarFrame)
UI.searchClearBtn.Size = UDim2.new(0, 20, 0, 18)
UI.searchClearBtn.Position = UDim2.new(1, -24, 0.5, -9)
UI.searchClearBtn.BackgroundColor3 = Color3.fromRGB(28, 36, 46)
UI.searchClearBtn.Text = "\u{2715}"
UI.searchClearBtn.TextColor3 = Color3.fromRGB(56, 189, 248)
UI.searchClearBtn.Font = Enum.Font.GothamBold
UI.searchClearBtn.TextSize = 9
UI.searchClearBtn.Visible = false
Instance.new("UICorner", UI.searchClearBtn).CornerRadius = UDim.new(0, 4)
local verBadge = Instance.new("TextLabel", topBar)
verBadge.Size = UDim2.new(0, 34, 0, 24)
verBadge.Position = UDim2.new(1, -72, 0.5, -12)
verBadge.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
verBadge.Text = "V0.9"
verBadge.TextColor3 = Color3.fromRGB(148, 163, 184)
verBadge.Font = Enum.Font.Code
verBadge.TextSize = 9.5
Instance.new("UICorner", verBadge).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", verBadge).Color = Color3.fromRGB(36, 44, 58)
UI.closeBtn = Instance.new("TextButton", topBar)
UI.closeBtn.Size = UDim2.new(0, 24, 0, 24)
UI.closeBtn.Position = UDim2.new(1, -34, 0.5, -12)
UI.closeBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
UI.closeBtn.Text = "\u{2715}"
UI.closeBtn.TextColor3 = Color3.fromRGB(185, 195, 210)
UI.closeBtn.Font = Enum.Font.GothamBold
UI.closeBtn.TextSize = 10
Instance.new("UICorner", UI.closeBtn).CornerRadius = UDim.new(0, 6)
UI.closeStroke = Instance.new("UIStroke", UI.closeBtn)
UI.closeStroke.Color = Color3.fromRGB(36, 44, 58)
end)() end
local OpenDropdowns = {}
local function closeAllDropdowns(exceptContainer)
for cont, setClosed in pairs(OpenDropdowns) do
if cont ~= exceptContainer and cont.Visible then
setClosed()
end
end
end
local OpenSettingsDrawers = {}
local function closeAllSettingsDrawers(exceptDrawer)
for drawer, closeFn in pairs(OpenSettingsDrawers) do
if drawer ~= exceptDrawer and drawer.Visible then
closeFn()
end
end
end
local function toggleMenu()
menuOpen = not menuOpen
mainFrame.Visible = menuOpen
if not menuOpen then
closeAllDropdowns(nil)
end
end
UI.closeBtn.MouseEnter:Connect(function()
UI.closeBtn.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
UI.closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
UI.closeStroke.Color = Color3.fromRGB(103, 232, 249)
end)
UI.closeBtn.MouseLeave:Connect(function()
UI.closeBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
UI.closeBtn.TextColor3 = Color3.fromRGB(185, 195, 210)
UI.closeStroke.Color = Color3.fromRGB(36, 44, 58)
end)
UI.closeBtn.MouseButton1Click:Connect(function()
playClickSound()
toggleMenu()
end)
local tabsContainer = Instance.new("Frame", UI.rightWorkspace)
tabsContainer.Size = UDim2.new(1, -20, 1, -52)
tabsContainer.Position = UDim2.new(0, 12, 0, 44)
tabsContainer.BackgroundTransparency = 1
local function createBentoTwoColScroll(parentObj, name)
local sc = Instance.new("ScrollingFrame", parentObj)
sc.Name = name
sc.Size = UDim2.new(1, 0, 1, 0)
sc.BackgroundTransparency = 1
sc.ScrollBarThickness = 3
sc.ScrollBarImageColor3 = Config.ThemeColor
sc.Visible = false
sc.CanvasSize = UDim2.new(0, 0, 0, 0)
sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
local pad = Instance.new("UIPadding", sc)
pad.PaddingTop = UDim.new(0, 2)
pad.PaddingBottom = UDim.new(0, 8)
pad.PaddingRight = UDim.new(0, 6)
local colLeft = Instance.new("Frame", sc)
colLeft.Name = "ColLeft"
colLeft.Size = UDim2.new(0.5, -4, 0, 0)
colLeft.Position = UDim2.new(0, 0, 0, 0)
colLeft.AutomaticSize = Enum.AutomaticSize.Y
colLeft.BackgroundTransparency = 1
local lLayout = Instance.new("UIListLayout", colLeft)
lLayout.Padding = UDim.new(0, 8)
lLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
lLayout.SortOrder = Enum.SortOrder.LayoutOrder
local colRight = Instance.new("Frame", sc)
colRight.Name = "ColRight"
colRight.Size = UDim2.new(0.5, -4, 0, 0)
colRight.Position = UDim2.new(0.5, 4, 0, 0)
colRight.AutomaticSize = Enum.AutomaticSize.Y
colRight.BackgroundTransparency = 1
local rLayout = Instance.new("UIListLayout", colRight)
rLayout.Padding = UDim.new(0, 8)
rLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
rLayout.SortOrder = Enum.SortOrder.LayoutOrder
sc:SetAttribute("CardCount", 0)
return sc
end
local function getNextBentoColumn(tabOrCol)
if not tabOrCol then return nil end
local colL = tabOrCol:FindFirstChild("ColLeft")
local colR = tabOrCol:FindFirstChild("ColRight")
if colL and colR then
local cnt = (tabOrCol:GetAttribute("CardCount") or 0) + 1
tabOrCol:SetAttribute("CardCount", cnt)
return (cnt % 2 == 1) and colL or colR
end
return tabOrCol
end
local searchResultsScroll = createBentoTwoColScroll(tabsContainer, "SearchResultsTab")
local tabs = {}
local tabButtons = {}
local activeTab = nil
local OriginalCardParents = {}
local function applyMenuSearchFilter(queryText)
local q = tostring(queryText or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
UI.searchClearBtn.Visible = (q ~= "")
if q == "" then
for card, origParent in pairs(OriginalCardParents) do
if card and card.Parent and origParent and origParent.Parent then
card.Parent = origParent
end
end
table.clear(OriginalCardParents)
searchResultsScroll.Visible = false
for tName, tFrame in pairs(tabs) do
tFrame.Visible = (tName == activeTab)
end
return
end
for _, tFrame in pairs(tabs) do
tFrame.Visible = false
end
searchResultsScroll.Visible = true
local sColL = searchResultsScroll:FindFirstChild("ColLeft")
local sColR = searchResultsScroll:FindFirstChild("ColRight")
local idx = 0
for _, tFrame in pairs(tabs) do
for _, colName in ipairs({"ColLeft", "ColRight"}) do
local col = tFrame:FindFirstChild(colName)
if col then
for _, child in ipairs(col:GetChildren()) do
if child:IsA("Frame") and child.Name ~= "" then
local combinedText = child.Name:lower()
for _, desc in ipairs(child:GetDescendants()) do
if desc:IsA("TextLabel") and desc.Text ~= "" then
combinedText = combinedText .. " " .. desc.Text:lower()
end
end
if combinedText:find(q, 1, true) then
if not OriginalCardParents[child] then
OriginalCardParents[child] = col
end
idx = idx + 1
child.Parent = (idx % 2 == 1) and sColL or sColR
end
end
end
end
end
end
for _, sCol in ipairs({sColL, sColR}) do
if sCol then
for _, child in ipairs(sCol:GetChildren()) do
if child:IsA("Frame") and OriginalCardParents[child] then
local combinedText = child.Name:lower()
for _, desc in ipairs(child:GetDescendants()) do
if desc:IsA("TextLabel") and desc.Text ~= "" then
combinedText = combinedText .. " " .. desc.Text:lower()
end
end
if not combinedText:find(q, 1, true) then
child.Parent = OriginalCardParents[child]
OriginalCardParents[child] = nil
end
end
end
end
end
end
UI.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
applyMenuSearchFilter(UI.searchBox.Text)
end)
UI.searchClearBtn.MouseButton1Click:Connect(function()
playClickSound()
UI.searchBox.Text = ""
applyMenuSearchFilter("")
end)
local activeBindingKey = nil
local activeBindingType = nil
local activeBindingCallback = nil
local activeBindingStatusUpdater = nil
local isListeningForBind = false
local UI_Elements = {}
local function registerText(obj, translationKey, suffix)
table.insert(UI_Elements, {instance = obj, key = translationKey, suffix = suffix or ""})
obj.Text = langStr(translationKey) .. (suffix or "")
end
local function refreshAllTranslations()
UI.titleLabel.Text = langStr("Title")
if UI.searchBox then
UI.searchBox.PlaceholderText = langStr("SearchPlaceholder")
end
for _, item in ipairs(UI_Elements) do
if item.instance and item.instance.Parent then
if item.updateFunc then
item.updateFunc()
else
item.instance.Text = langStr(item.key) .. (item.suffix or "")
end
end
end
end
local isConfiguringMenuBind = false
local FeatureCallbacks = {}
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if isConfiguringMenuBind then
return
end
if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == currentBind then
toggleMenu()
return
end
if isListeningForBind then
if input.UserInputType == Enum.UserInputType.Keyboard then
local code = input.KeyCode
if code ~= Enum.KeyCode.Unknown and code ~= Enum.KeyCode.Escape then
for oldKey, data in pairs(FeatureBinds) do
if data.configKey == activeBindingKey then
FeatureBinds[oldKey] = nil
end
end
FeatureBinds[code] = {
type = activeBindingType,
configKey = activeBindingKey,
callback = activeBindingCallback
}
ConfigKeyToBindName[activeBindingKey] = code.Name
isListeningForBind = false
if activeBindingStatusUpdater then
activeBindingStatusUpdater()
end
refreshAllTranslations()
elseif code == Enum.KeyCode.Escape then
isListeningForBind = false
if activeBindingStatusUpdater then
activeBindingStatusUpdater()
end
end
end
return
end
if gpe then return end
local bound = FeatureBinds[input.KeyCode]
if bound then
playClickSound()
if bound.type == "toggle" then
Config[bound.configKey] = not Config[bound.configKey]
local toggleRef = tabsContainer:FindFirstChild(bound.configKey, true)
local switch = toggleRef and toggleRef:FindFirstChild("Switch", true)
local dot = switch and switch:FindFirstChild("Dot")
local sDot = toggleRef and toggleRef:FindFirstChild("StatusDot", true)
if switch and dot then
local isSub = (dot.Size.X.Offset == 7)
switch.BackgroundColor3 = Config[bound.configKey] and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
if isSub then
dot.Position = Config[bound.configKey] and UDim2.new(1, -10, 0.5, -3.5) or UDim2.new(0, 3, 0.5, -3.5)
else
dot.Position = Config[bound.configKey] and UDim2.new(1, -11, 0.5, -4) or UDim2.new(0, 3, 0.5, -4)
end
end
if sDot then
sDot.BackgroundColor3 = Config[bound.configKey] and Config.ThemeColor or Color3.fromRGB(63, 68, 82)
end
if bound.callback then bound.callback(Config[bound.configKey]) end
elseif bound.type == "button" then
if bound.callback then bound.callback() end
end
end
end))
local function updateTabPositions()
end
local CategoryIcons = {
Movement = "\u{26A1}",
Combat = "\u{1F3AF}",
Vehicle = "\u{1F3CE}",
Visuals = "\u{1F441}",
Teleport = "\u{1F4CD}",
Dynamic = "\u{1F3AE}",
Fun = "\u{1F6E0}",
System = "\u{1F6E1}"
}
local function activateTabByName(name)
if UI.searchBox and UI.searchBox.Text ~= "" then
UI.searchBox.Text = ""
applyMenuSearchFilter("")
end
closeAllDropdowns(nil)
closeAllSettingsDrawers(nil)
for _, otherBtn in ipairs(tabButtons) do
otherBtn.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
otherBtn.BackgroundTransparency = 0.6
local lbl = otherBtn:FindFirstChild("TabText")
if lbl then lbl.TextColor3 = Color3.fromRGB(156, 163, 175) end
local bar = otherBtn:FindFirstChild("ActiveBar")
if bar then bar.Visible = false end
end
for _, otherTab in pairs(tabs) do
otherTab.Visible = false
end
local targetBtn = UI.categoryScroll:FindFirstChild("TabBtn_" .. name)
local targetTab = tabs[name]
if targetBtn and targetTab then
targetBtn.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
targetBtn.BackgroundTransparency = 0.82
local lbl = targetBtn:FindFirstChild("TabText")
if lbl then lbl.TextColor3 = Color3.fromRGB(255, 255, 255) end
local bar = targetBtn:FindFirstChild("ActiveBar")
if bar then bar.Visible = true end
targetTab.Visible = true
activeTab = name
end
end
local function createTab(name, displayNameKey)
local tabFrame = createBentoTwoColScroll(tabsContainer, "Tab_" .. name)
tabs[name] = tabFrame
local btn = Instance.new("TextButton", UI.categoryScroll)
btn.Name = "TabBtn_" .. name
btn.Size = UDim2.new(1, -4, 0, 28)
btn.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
btn.BackgroundTransparency = 0.6
btn.Text = ""
btn.BorderSizePixel = 0
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
local activeBar = Instance.new("Frame", btn)
activeBar.Name = "ActiveBar"
activeBar.Size = UDim2.new(0, 3, 0.65, 0)
activeBar.Position = UDim2.new(0, 0, 0.175, 0)
activeBar.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
activeBar.BorderSizePixel = 0
activeBar.Visible = false
Instance.new("UICorner", activeBar).CornerRadius = UDim.new(1, 0)
local iconLbl = Instance.new("TextLabel", btn)
iconLbl.Size = UDim2.new(0, 20, 1, 0)
iconLbl.Position = UDim2.new(0, 8, 0, 0)
iconLbl.BackgroundTransparency = 1
iconLbl.Text = CategoryIcons[name] or "\u{25C8}"
iconLbl.TextColor3 = Color3.fromRGB(56, 189, 248)
iconLbl.Font = Enum.Font.GothamBold
iconLbl.TextSize = 11
local txtLbl = Instance.new("TextLabel", btn)
txtLbl.Name = "TabText"
txtLbl.Size = UDim2.new(1, -32, 1, 0)
txtLbl.Position = UDim2.new(0, 30, 0, 0)
txtLbl.BackgroundTransparency = 1
txtLbl.TextColor3 = Color3.fromRGB(156, 163, 175)
txtLbl.Font = Enum.Font.GothamBold
txtLbl.TextSize = 10
txtLbl.TextXAlignment = Enum.TextXAlignment.Left
registerText(txtLbl, displayNameKey)
btn.MouseEnter:Connect(function()
if activeTab ~= name then
btn.BackgroundTransparency = 0.2
txtLbl.TextColor3 = Color3.fromRGB(226, 232, 240)
end
end)
btn.MouseLeave:Connect(function()
if activeTab ~= name then
btn.BackgroundTransparency = 0.6
txtLbl.TextColor3 = Color3.fromRGB(156, 163, 175)
end
end)
btn.MouseButton1Click:Connect(function()
playClickSound()
activateTabByName(name)
end)
table.insert(tabButtons, btn)
updateTabPositions()
return tabFrame
end
local function addSubToggle(container, featureKey, callback)
local row = Instance.new("Frame", container)
row.Name = featureKey
row.Size = UDim2.new(1, 0, 0, 26)
row.BackgroundColor3 = Color3.fromRGB(15, 16, 21)
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", row).Color = Color3.fromRGB(34, 40, 52)
local lbl = Instance.new("TextLabel", row)
lbl.Size = UDim2.new(0.75, 0, 1, 0)
lbl.Position = UDim2.new(0.03, 0, 0, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(205, 212, 224)
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 9
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.TextTruncate = Enum.TextTruncate.AtEnd
registerText(lbl, featureKey)
local sw = Instance.new("TextButton", row)
sw.Name = "Switch"
sw.Size = UDim2.new(0, 26, 0, 13)
sw.Position = UDim2.new(0.97, -26, 0.5, -6.5)
sw.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
sw.Text = ""
Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
local dot = Instance.new("Frame", sw)
dot.Name = "Dot"
dot.Size = UDim2.new(0, 7, 0, 7)
dot.Position = Config[featureKey] and UDim2.new(1, -10, 0.5, -3.5) or UDim2.new(0, 3, 0.5, -3.5)
dot.BackgroundColor3 = Color3.fromRGB(252, 252, 254)
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
sw.MouseButton1Click:Connect(function()
playClickSound()
Config[featureKey] = not Config[featureKey]
sw.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
dot.Position = Config[featureKey] and UDim2.new(1, -10, 0.5, -3.5) or UDim2.new(0, 3, 0.5, -3.5)
if callback then callback(Config[featureKey]) end
end)
end
local function addSubNumberInput(container, featureKey, minVal, maxVal, callback)
minVal = minVal or 0
maxVal = maxVal or 100000
local isRatingScale = (minVal == 1.0 and maxVal == 10.0)
local function fmtVal(v)
if isRatingScale then
return string.format("%.1f", tonumber(v) or 1.0)
end
return tostring(v)
end
local row = Instance.new("Frame", container)
row.Size = UDim2.new(1, 0, 0, 26)
row.BackgroundColor3 = Color3.fromRGB(15, 16, 21)
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", row).Color = Color3.fromRGB(34, 40, 52)
local lbl = Instance.new("TextLabel", row)
lbl.Size = UDim2.new(0.62, 0, 1, 0)
lbl.Position = UDim2.new(0.03, 0, 0, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(205, 212, 224)
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 9
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.TextTruncate = Enum.TextTruncate.AtEnd
local box
local function upd()
lbl.Text = langStr(featureKey)
if box and not box:IsFocused() then
box.Text = fmtVal(Config[featureKey])
end
end
lbl.Text = langStr(featureKey)
table.insert(UI_Elements, {instance = lbl, key = featureKey, updateFunc = upd})
box = Instance.new("TextBox", row)
box.Size = UDim2.new(0, 64, 0, 18)
box.Position = UDim2.new(0.97, -64, 0.5, -9)
box.BackgroundColor3 = Color3.fromRGB(11, 12, 16)
box.Text = fmtVal(Config[featureKey])
box.TextColor3 = Config.ThemeAccent
box.Font = Enum.Font.Code
box.TextSize = 9
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", box).Color = Color3.fromRGB(45, 55, 72)
box.FocusLost:Connect(function()
local cleaned = tostring(box.Text or ""):gsub(",", ".")
local num = tonumber(cleaned)
if num then
num = math.clamp(num, minVal, maxVal)
if isRatingScale then
num = math.floor(num * 10 + 0.5) / 10
end
Config[featureKey] = num
box.Text = fmtVal(num)
if callback then callback(num) end
else
box.Text = fmtVal(Config[featureKey])
end
end)
end
local function addSubDropdown(container, featureKey, options, callback)
local row = Instance.new("Frame", container)
row.Size = UDim2.new(1, 0, 0, 26)
row.BackgroundColor3 = Color3.fromRGB(15, 16, 21)
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", row).Color = Color3.fromRGB(34, 40, 52)
local lbl = Instance.new("TextLabel", row)
lbl.Size = UDim2.new(0.48, 0, 1, 0)
lbl.Position = UDim2.new(0.03, 0, 0, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(205, 212, 224)
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 9
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.TextTruncate = Enum.TextTruncate.AtEnd
registerText(lbl, featureKey)
local button = Instance.new("TextButton", row)
button.Name = "SubDropdownValueBtn"
button.Size = UDim2.new(0, 102, 0, 18)
button.Position = UDim2.new(0.97, -102, 0.5, -9)
button.BackgroundColor3 = Color3.fromRGB(11, 12, 16)
button.Text = tostring(Config[featureKey] or options[1] or "")
button.TextColor3 = Color3.fromRGB(235, 240, 248)
button.Font = Enum.Font.GothamBold
button.TextSize = 8.5
button.TextTruncate = Enum.TextTruncate.AtEnd
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", button).Color = Color3.fromRGB(45, 55, 72)
local function syncSubDropdownDisplay()
if button and button.Parent and Config[featureKey] ~= nil then
button.Text = tostring(Config[featureKey])
end
end
table.insert(UI_Elements, {instance = button, key = featureKey, updateFunc = syncSubDropdownDisplay})
local listActive = false
local listFrame = Instance.new("Frame", gui)
listFrame.Size = UDim2.new(0, 118, 0, #options * 18)
listFrame.BackgroundColor3 = Color3.fromRGB(14, 15, 20)
listFrame.BorderSizePixel = 0
listFrame.Visible = false
listFrame.ZIndex = 130
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", listFrame).Color = Config.ThemeColor
Instance.new("UIListLayout", listFrame)
local function closeList()
listFrame.Visible = false
listActive = false
end
OpenDropdowns[listFrame] = closeList
row.AncestryChanged:Connect(function(_, newParent)
if not newParent then
OpenDropdowns[listFrame] = nil
pcall(function() listFrame:Destroy() end)
end
end)
for _, opt in ipairs(options) do
local optBtn = Instance.new("TextButton", listFrame)
optBtn.Size = UDim2.new(1, 0, 0, 18)
optBtn.BackgroundTransparency = 1
optBtn.Text = tostring(opt)
optBtn.TextColor3 = Color3.fromRGB(185, 195, 210)
optBtn.Font = Enum.Font.GothamMedium
optBtn.TextSize = 8.5
optBtn.ZIndex = 131
optBtn.MouseEnter:Connect(function() optBtn.TextColor3 = Config.ThemeAccent end)
optBtn.MouseLeave:Connect(function() optBtn.TextColor3 = Color3.fromRGB(185, 195, 210) end)
optBtn.MouseButton1Click:Connect(function()
playClickSound()
Config[featureKey] = opt
button.Text = tostring(opt)
closeList()
if callback then callback(opt) end
end)
end
button.MouseButton1Click:Connect(function()
playClickSound()
listActive = not listActive
if listActive then
closeAllDropdowns(listFrame)
listFrame.Position = UDim2.new(0, button.AbsolutePosition.X, 0, button.AbsolutePosition.Y + button.AbsoluteSize.Y)
listFrame.Visible = true
else
closeList()
end
end)
end
local function createFeatureCard(parent, featureKey, opts)
opts = opts or {}
local targetCol = getNextBentoColumn(parent)
local cardWrapper = Instance.new("Frame", targetCol)
cardWrapper.Name = featureKey
cardWrapper.Size = UDim2.new(1, 0, 0, 36)
cardWrapper.AutomaticSize = Enum.AutomaticSize.Y
cardWrapper.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
cardWrapper.BorderSizePixel = 0
Instance.new("UICorner", cardWrapper).CornerRadius = UDim.new(0, 8)
local cardStroke = Instance.new("UIStroke", cardWrapper)
cardStroke.Color = Color3.fromRGB(36, 42, 54)
cardStroke.Thickness = 1.0
local cardLayout = Instance.new("UIListLayout", cardWrapper)
cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
cardLayout.Padding = UDim.new(0, 0)
local headerRow = Instance.new("Frame", cardWrapper)
headerRow.Name = "Header"
headerRow.Size = UDim2.new(1, 0, 0, 36)
headerRow.BackgroundTransparency = 1
headerRow.LayoutOrder = 1
local statusDot = Instance.new("Frame", headerRow)
statusDot.Name = "StatusDot"
statusDot.Size = UDim2.new(0, 5, 0, 5)
statusDot.Position = UDim2.new(0, 9, 0.5, -2.5)
statusDot.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(63, 68, 82)
statusDot.BorderSizePixel = 0
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
local rightControlsWidth = opts.isButton and 94 or 66
local infoReserve = opts.infoKey and 22 or 0
local label = Instance.new("TextLabel", headerRow)
label.Size = UDim2.new(1, -(22 + rightControlsWidth + infoReserve), 1, 0)
label.Position = UDim2.new(0, 19, 0, 0)
label.TextColor3 = Color3.fromRGB(235, 240, 248)
label.Font = Enum.Font.GothamMedium
label.TextSize = 9.5
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextTruncate = Enum.TextTruncate.AtEnd
label.BackgroundTransparency = 1
registerText(label, featureKey)
local infoBanner = nil
if opts.infoKey then
local infoBtn = Instance.new("TextButton", headerRow)
infoBtn.Name = "InfoBtn"
infoBtn.Size = UDim2.new(0, 15, 0, 15)
infoBtn.Position = UDim2.new(1, -(rightControlsWidth + 20), 0.5, -7.5)
infoBtn.BackgroundColor3 = Color3.fromRGB(22, 34, 46)
infoBtn.Text = "?"
infoBtn.TextColor3 = Color3.fromRGB(56, 189, 248)
infoBtn.Font = Enum.Font.GothamBold
infoBtn.TextSize = 9
Instance.new("UICorner", infoBtn).CornerRadius = UDim.new(1, 0)
local infoStroke = Instance.new("UIStroke", infoBtn)
infoStroke.Color = Color3.fromRGB(14, 116, 144)
infoStroke.Thickness = 1.0
infoBanner = Instance.new("Frame", cardWrapper)
infoBanner.Name = "InfoBanner"
infoBanner.Size = UDim2.new(1, 0, 0, 0)
infoBanner.AutomaticSize = Enum.AutomaticSize.Y
infoBanner.BackgroundColor3 = Color3.fromRGB(16, 28, 38)
infoBanner.BorderSizePixel = 0
infoBanner.Visible = false
infoBanner.LayoutOrder = 1
local infoPad = Instance.new("UIPadding", infoBanner)
infoPad.PaddingTop = UDim.new(0, 5)
infoPad.PaddingBottom = UDim.new(0, 6)
infoPad.PaddingLeft = UDim.new(0, 10)
infoPad.PaddingRight = UDim.new(0, 10)
local infoText = Instance.new("TextLabel", infoBanner)
infoText.Size = UDim2.new(1, 0, 0, 0)
infoText.AutomaticSize = Enum.AutomaticSize.Y
infoText.BackgroundTransparency = 1
infoText.Font = Enum.Font.Gotham
infoText.TextSize = 9
infoText.TextColor3 = Color3.fromRGB(205, 232, 245)
infoText.TextXAlignment = Enum.TextXAlignment.Left
infoText.TextWrapped = true
registerText(infoText, opts.infoKey)
infoBtn.MouseButton1Click:Connect(function()
playClickSound()
infoBanner.Visible = not infoBanner.Visible
infoBtn.BackgroundColor3 = infoBanner.Visible and Config.ThemeColor or Color3.fromRGB(22, 34, 46)
infoBtn.TextColor3 = infoBanner.Visible and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(56, 189, 248)
end)
end
local settingsBtn = Instance.new("TextButton", headerRow)
settingsBtn.Name = "SettingsBtn"
settingsBtn.Size = UDim2.new(0, 22, 0, 20)
settingsBtn.Position = UDim2.new(1, -28, 0.5, -10)
settingsBtn.BackgroundColor3 = Color3.fromRGB(26, 29, 38)
settingsBtn.Text = "\u{41D}"
settingsBtn.TextColor3 = Color3.fromRGB(170, 180, 195)
settingsBtn.Font = Enum.Font.GothamBold
settingsBtn.TextSize = 9.5
Instance.new("UICorner", settingsBtn).CornerRadius = UDim.new(0, 5)
local settingsBtnStroke = Instance.new("UIStroke", settingsBtn)
settingsBtnStroke.Color = Color3.fromRGB(45, 54, 68)
local mainCallback = opts.callback
if mainCallback then
FeatureCallbacks[featureKey] = mainCallback
end
if opts.isButton then
local runBtn = Instance.new("TextButton", headerRow)
runBtn.Size = UDim2.new(0, 56, 0, 20)
runBtn.Position = UDim2.new(1, -88, 0.5, -10)
runBtn.BackgroundColor3 = Color3.fromRGB(16, 42, 54)
runBtn.Text = "\u{25B6} RUN"
runBtn.TextColor3 = Color3.fromRGB(56, 189, 248)
runBtn.Font = Enum.Font.GothamBold
runBtn.TextSize = 8.5
Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 5)
Instance.new("UIStroke", runBtn).Color = Color3.fromRGB(14, 116, 144)
runBtn.MouseButton1Click:Connect(function()
playClickSound()
if mainCallback then mainCallback() end
end)
else
local switch = Instance.new("TextButton", headerRow)
switch.Name = "Switch"
switch.Size = UDim2.new(0, 28, 0, 14)
switch.Position = UDim2.new(1, -60, 0.5, -7)
switch.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
switch.Text = ""
Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)
local dot = Instance.new("Frame", switch)
dot.Name = "Dot"
dot.Size = UDim2.new(0, 8, 0, 8)
dot.Position = Config[featureKey] and UDim2.new(1, -11, 0.5, -4) or UDim2.new(0, 3, 0.5, -4)
dot.BackgroundColor3 = Color3.fromRGB(252, 252, 254)
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
switch.MouseButton1Click:Connect(function()
playClickSound()
Config[featureKey] = not Config[featureKey]
switch.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
dot.Position = Config[featureKey] and UDim2.new(1, -11, 0.5, -4) or UDim2.new(0, 3, 0.5, -4)
statusDot.BackgroundColor3 = Config[featureKey] and Config.ThemeColor or Color3.fromRGB(63, 68, 82)
if mainCallback then mainCallback(Config[featureKey]) end
end)
end
local drawer = Instance.new("Frame", cardWrapper)
drawer.Name = "SettingsDrawer"
drawer.Size = UDim2.new(1, 0, 0, 0)
drawer.AutomaticSize = Enum.AutomaticSize.Y
drawer.BackgroundColor3 = Color3.fromRGB(13, 15, 20)
drawer.BorderSizePixel = 0
drawer.Visible = false
drawer.LayoutOrder = 2
local drawerDiv = Instance.new("Frame", drawer)
drawerDiv.Size = UDim2.new(0.92, 0, 0, 1)
drawerDiv.Position = UDim2.new(0.04, 0, 0, 0)
drawerDiv.BackgroundColor3 = Color3.fromRGB(36, 44, 58)
drawerDiv.BorderSizePixel = 0
local drawerBody = Instance.new("Frame", drawer)
drawerBody.Size = UDim2.new(1, 0, 0, 0)
drawerBody.AutomaticSize = Enum.AutomaticSize.Y
drawerBody.BackgroundTransparency = 1
local drawerLayout = Instance.new("UIListLayout", drawerBody)
drawerLayout.Padding = UDim.new(0, 4)
drawerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
drawerLayout.SortOrder = Enum.SortOrder.LayoutOrder
local drawerPad = Instance.new("UIPadding", drawerBody)
drawerPad.PaddingTop = UDim.new(0, 6)
drawerPad.PaddingBottom = UDim.new(0, 7)
drawerPad.PaddingLeft = UDim.new(0, 8)
drawerPad.PaddingRight = UDim.new(0, 8)
local bindRow = Instance.new("Frame", drawerBody)
bindRow.Size = UDim2.new(1, 0, 0, 26)
bindRow.BackgroundColor3 = Color3.fromRGB(16, 24, 34)
bindRow.LayoutOrder = 0
Instance.new("UICorner", bindRow).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", bindRow).Color = Color3.fromRGB(22, 78, 99)
local bindLbl = Instance.new("TextLabel", bindRow)
bindLbl.Size = UDim2.new(0.52, 0, 1, 0)
bindLbl.Position = UDim2.new(0.03, 0, 0, 0)
bindLbl.BackgroundTransparency = 1
bindLbl.TextColor3 = Color3.fromRGB(186, 230, 253)
bindLbl.Font = Enum.Font.GothamBold
bindLbl.TextSize = 8.5
bindLbl.TextXAlignment = Enum.TextXAlignment.Left
bindLbl.TextTruncate = Enum.TextTruncate.AtEnd
registerText(bindLbl, "SettingsBindLabel")
local clearBindBtn = Instance.new("TextButton", bindRow)
clearBindBtn.Size = UDim2.new(0, 18, 0, 18)
clearBindBtn.Position = UDim2.new(0.97, -18, 0.5, -9)
clearBindBtn.BackgroundColor3 = Color3.fromRGB(45, 20, 24)
clearBindBtn.Text = "\u{2715}"
clearBindBtn.TextColor3 = Color3.fromRGB(248, 113, 113)
clearBindBtn.Font = Enum.Font.GothamBold
clearBindBtn.TextSize = 8.5
Instance.new("UICorner", clearBindBtn).CornerRadius = UDim.new(0, 4)
local bindKeyBtn = Instance.new("TextButton", bindRow)
bindKeyBtn.Size = UDim2.new(0, 68, 0, 18)
bindKeyBtn.Position = UDim2.new(0.97, -90, 0.5, -9)
bindKeyBtn.BackgroundColor3 = Color3.fromRGB(11, 12, 16)
bindKeyBtn.TextColor3 = Config.ThemeAccent
bindKeyBtn.Font = Enum.Font.Code
bindKeyBtn.TextSize = 8.5
Instance.new("UICorner", bindKeyBtn).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", bindKeyBtn).Color = Color3.fromRGB(22, 78, 99)
local function updateBindBadge()
local kName = ConfigKeyToBindName[featureKey]
if isListeningForBind and activeBindingKey == featureKey then
bindKeyBtn.Text = "[ ... ]"
bindKeyBtn.TextColor3 = Color3.fromRGB(251, 191, 36)
elseif kName then
bindKeyBtn.Text = "[" .. kName .. "]"
bindKeyBtn.TextColor3 = Config.ThemeAccent
else
bindKeyBtn.Text = "[ NONE ]"
bindKeyBtn.TextColor3 = Color3.fromRGB(130, 140, 155)
end
clearBindBtn.Visible = (kName ~= nil)
if not drawer.Visible then
settingsBtn.TextColor3 = kName and Config.ThemeAccent or Color3.fromRGB(170, 180, 195)
end
end
updateBindBadge()
table.insert(UI_Elements, {instance = bindKeyBtn, key = featureKey, updateFunc = updateBindBadge})
bindKeyBtn.MouseButton1Click:Connect(function()
playClickSound()
if isListeningForBind and activeBindingKey == featureKey then
isListeningForBind = false
updateBindBadge()
return
end
activeBindingKey = featureKey
activeBindingType = opts.isButton and "button" or "toggle"
activeBindingCallback = mainCallback
activeBindingStatusUpdater = updateBindBadge
isListeningForBind = true
updateBindBadge()
end)
clearBindBtn.MouseButton1Click:Connect(function()
playClickSound()
for oldKey, data in pairs(FeatureBinds) do
if data.configKey == featureKey then
FeatureBinds[oldKey] = nil
end
end
ConfigKeyToBindName[featureKey] = nil
if isListeningForBind and activeBindingKey == featureKey then
isListeningForBind = false
end
updateBindBadge()
end)
if opts.sub then
for _, subItem in ipairs(opts.sub) do
if subItem.type == "number" then
addSubNumberInput(drawerBody, subItem.key, subItem.min, subItem.max, subItem.callback)
elseif subItem.type == "dropdown" then
addSubDropdown(drawerBody, subItem.key, subItem.options, subItem.callback)
elseif subItem.type == "toggle" then
addSubToggle(drawerBody, subItem.key, subItem.callback)
end
end
end
local function setDrawerOpen(openState)
drawer.Visible = openState
if openState then
settingsBtn.BackgroundColor3 = Config.ThemeColor
settingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
settingsBtnStroke.Color = Color3.fromRGB(103, 232, 249)
cardStroke.Color = Color3.fromRGB(6, 182, 212)
else
settingsBtn.BackgroundColor3 = Color3.fromRGB(26, 29, 38)
settingsBtn.TextColor3 = ConfigKeyToBindName[featureKey] and Config.ThemeAccent or Color3.fromRGB(170, 180, 195)
settingsBtnStroke.Color = Color3.fromRGB(45, 54, 68)
cardStroke.Color = Color3.fromRGB(36, 42, 54)
closeAllDropdowns(nil)
end
end
OpenSettingsDrawers[drawer] = function()
setDrawerOpen(false)
end
settingsBtn.MouseButton1Click:Connect(function()
playClickSound()
local nextState = not drawer.Visible
if nextState then
closeAllSettingsDrawers(drawer)
end
setDrawerOpen(nextState)
end)
return cardWrapper, drawerBody
end
local function createToggle(parent, featureKey, callback)
return createFeatureCard(parent, featureKey, { callback = callback })
end
local function createDropdown(parent, featureKey, options, callback)
local targetCol = getNextBentoColumn(parent)
local dropFrame = Instance.new("Frame", targetCol)
dropFrame.Size = UDim2.new(1, 0, 0, 36)
dropFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Instance.new("UICorner", dropFrame).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", dropFrame).Color = Color3.fromRGB(36, 42, 54)
local label = Instance.new("TextLabel", dropFrame)
label.Size = UDim2.new(0.46, 0, 1, 0)
label.Position = UDim2.new(0.04, 0, 0, 0)
label.TextColor3 = Color3.fromRGB(235, 240, 248)
label.Font = Enum.Font.GothamMedium
label.TextSize = 9.5
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextTruncate = Enum.TextTruncate.AtEnd
label.BackgroundTransparency = 1
registerText(label, featureKey)
local button = Instance.new("TextButton", dropFrame)
button.Name = "DropdownValueBtn"
button.Size = UDim2.new(0, 108, 0, 21)
button.Position = UDim2.new(0.96, -108, 0.5, -10.5)
button.BackgroundColor3 = Color3.fromRGB(13, 15, 20)
button.Text = tostring(Config[featureKey] or options[1] or "")
button.TextColor3 = Color3.fromRGB(235, 240, 248)
button.Font = Enum.Font.GothamBold
button.TextSize = 8.5
button.TextTruncate = Enum.TextTruncate.AtEnd
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)
Instance.new("UIStroke", button).Color = Color3.fromRGB(45, 55, 72)
local function syncDropdownDisplay()
if button and button.Parent and Config[featureKey] ~= nil then
button.Text = tostring(Config[featureKey])
end
end
table.insert(UI_Elements, {instance = button, key = featureKey, updateFunc = syncDropdownDisplay})
local listActive = false
local container = Instance.new("Frame", gui)
container.Size = UDim2.new(0, 156, 0, #options * 19)
container.BackgroundColor3 = Color3.fromRGB(14, 15, 20)
container.BorderSizePixel = 0
container.Visible = false
container.ZIndex = 120
Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", container).Color = Config.ThemeColor
Instance.new("UIListLayout", container)
local function closeList()
container.Visible = false
listActive = false
end
OpenDropdowns[container] = closeList
dropFrame.AncestryChanged:Connect(function(_, newParent)
if not newParent then
OpenDropdowns[container] = nil
pcall(function() container:Destroy() end)
end
end)
for _, opt in ipairs(options) do
local optBtn = Instance.new("TextButton", container)
optBtn.Size = UDim2.new(1, 0, 0, 19)
optBtn.BackgroundTransparency = 1
optBtn.Text = tostring(opt)
optBtn.TextColor3 = Color3.fromRGB(185, 195, 210)
optBtn.Font = Enum.Font.GothamMedium
optBtn.TextSize = 8.5
optBtn.ZIndex = 121
optBtn.MouseEnter:Connect(function()
optBtn.TextColor3 = Config.ThemeAccent
end)
optBtn.MouseLeave:Connect(function()
optBtn.TextColor3 = Color3.fromRGB(185, 195, 210)
end)
optBtn.MouseButton1Click:Connect(function()
playClickSound()
Config[featureKey] = opt
button.Text = tostring(opt)
closeList()
if callback then callback(opt) end
end)
end
button.MouseButton1Click:Connect(function()
playClickSound()
listActive = not listActive
if listActive then
closeAllDropdowns(container)
container.Position = UDim2.new(0, button.AbsolutePosition.X, 0, button.AbsolutePosition.Y + button.AbsoluteSize.Y)
container.Visible = true
else
closeList()
end
end)
end
local function createTextBox(parent, textKey, placeholderKey, callback)
local targetCol = getNextBentoColumn(parent)
local boxFrame = Instance.new("Frame", targetCol)
boxFrame.Size = UDim2.new(1, 0, 0, 36)
boxFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Instance.new("UICorner", boxFrame).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", boxFrame).Color = Color3.fromRGB(36, 42, 54)
local label = Instance.new("TextLabel", boxFrame)
label.Size = UDim2.new(0.45, 0, 1, 0)
label.Position = UDim2.new(0.04, 0, 0, 0)
label.TextColor3 = Color3.fromRGB(235, 240, 248)
label.Font = Enum.Font.GothamMedium
label.TextSize = 9.5
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextTruncate = Enum.TextTruncate.AtEnd
label.BackgroundTransparency = 1
registerText(label, textKey)
local textBox = Instance.new("TextBox", boxFrame)
textBox.Size = UDim2.new(0, 112, 0, 21)
textBox.Position = UDim2.new(0.96, -112, 0.5, -10.5)
textBox.BackgroundColor3 = Color3.fromRGB(13, 15, 20)
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(238, 242, 248)
textBox.Font = Enum.Font.GothamBold
textBox.TextSize = 8.5
Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 5)
Instance.new("UIStroke", textBox).Color = Color3.fromRGB(45, 55, 72)
local function updatePlaceholder()
textBox.PlaceholderText = langStr(placeholderKey)
end
updatePlaceholder()
table.insert(UI_Elements, {instance = textBox, key = placeholderKey, updateFunc = updatePlaceholder})
textBox.FocusLost:Connect(function()
if callback then callback(textBox.Text) end
end)
end
local function createButton(parent, textKey, callback)
return createFeatureCard(parent, textKey, { isButton = true, callback = callback })
end
local speedTab = createTab("Movement", "TabMovement")
local aimTab = createTab("Combat", "TabCombat")
local vehicleTab = createTab("Vehicle", "TabVehicle")
local espTab = createTab("Visuals", "TabVisuals")
local teleportTab = createTab("Teleport", "TabTeleport")
local OriginalCollideCache = {}
local function restoreOriginalCollisions()
local char = getCharacter(LocalPlayer)
if char then
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then
if OriginalCollideCache[part] ~= nil then
part.CanCollide = OriginalCollideCache[part]
elseif part.Name == "HumanoidRootPart" or part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" then
part.CanCollide = true
end
end
end
end
table.clear(OriginalCollideCache)
end
local function ensureNaturalRunAnimation(char, hum)
if not char or not hum then return end
if hum.PlatformStand then
hum.PlatformStand = false
end
local animateScript = SafeRef.fastCharAnimate
if not animateScript or not animateScript.Parent then
animateScript = char:FindFirstChild("Animate")
SafeRef.fastCharAnimate = animateScript
end
if animateScript and animateScript:IsA("LocalScript") and not animateScript.Enabled then
animateScript.Enabled = true
end
local now = os.clock()
if (now - (SafeRef.lastRunAnimCheck or 0)) < 0.25 then return end
SafeRef.lastRunAnimCheck = now
local animator = SafeRef.fastCharAnimator
if not animator or not animator.Parent then
animator = hum:FindFirstChildOfClass("Animator")
SafeRef.fastCharAnimator = animator
end
if animator and hum.FloorMaterial ~= Enum.Material.Air then
local hasRunTrack = false
local tracks = animator:GetPlayingAnimationTracks()
for i = 1, #tracks do
local track = tracks[i]
local tName = track.Name:lower()
if tName:find("run", 1, true) or tName:find("walk", 1, true) then
hasRunTrack = true
break
end
local anim = track.Animation
if anim then
local aName = anim.Name:lower()
if aName:find("run", 1, true) or aName:find("walk", 1, true) then
hasRunTrack = true
break
end
end
end
if not hasRunTrack then
pcall(hum.ChangeState, hum, Enum.HumanoidStateType.Running)
end
end
end
createFeatureCard(speedTab, "SpeedOn", {
sub = {
{ type = "number", key = "SpeedPower", min = 1, max = 100000 },
{ type = "dropdown", key = "SpeedMethod", options = {"Natural Velocity", "CFrame Hybrid"} },
{ type = "toggle", key = "AdaptiveSpeed" },
{ type = "toggle", key = "AntiSlip" }
}
})
createFeatureCard(speedTab, "FlyOn", {
sub = {
{ type = "number", key = "FlySpeed", min = 1, max = 100000 }
}
})
createFeatureCard(speedTab, "NoClipOn", {
callback = function(state)
if not state then
restoreOriginalCollisions()
end
end,
sub = {
{ type = "toggle", key = "SmartNoClip" }
}
})
createFeatureCard(speedTab, "JumpOn", {
sub = {
{ type = "number", key = "JumpPower", min = 1, max = 100000 },
{ type = "toggle", key = "InfJumpOn" }
}
})
createFeatureCard(speedTab, "AntiRagdoll")
createFeatureCard(speedTab, "AirWalkOn", {
infoKey = "AirWalkInfo",
sub = {
{ type = "number", key = "AirWalkOffset", min = -15, max = 15 }
}
})
createFeatureCard(speedTab, "BHopOn", {
infoKey = "BHopInfo",
sub = {
{ type = "number", key = "BHopSpeed", min = 16, max = 500 }
}
})
createFeatureCard(speedTab, "DesyncOn", {
infoKey = "DesyncInfo",
sub = {
{ type = "number", key = "DesyncRate", min = 20, max = 1000 }
}
})
local performForwardDash
createFeatureCard(speedTab, "DashOn", {
infoKey = "DashInfo",
isButton = true,
callback = function()
if performForwardDash then performForwardDash() end
end,
sub = {
{ type = "number", key = "DashPower", min = 20, max = 400 },
{ type = "number", key = "DashCooldown", min = 0.1, max = 10 }
}
})
createFeatureCard(speedTab, "WallClimbOn", {
infoKey = "WallClimbInfo",
sub = {
{ type = "number", key = "WallClimbSpeed", min = 10, max = 200 }
}
})
createFeatureCard(speedTab, "AntiVoidOn", {
infoKey = "AntiVoidInfo",
sub = {
{ type = "number", key = "AntiVoidHeight", min = -5000, max = 500 }
}
})
createFeatureCard(speedTab, "SwimInAirOn", {
callback = function(state)
local char = getCharacter(LocalPlayer)
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, not state)
if state then
hum:ChangeState(Enum.HumanoidStateType.Swimming)
else
hum:ChangeState(Enum.HumanoidStateType.Running)
end
end
end
})
createFeatureCard(speedTab, "NoSlowdownOn")
do (function()
local lastDashTick = 0
local lastSafeGroundCF = nil
local wallRayParams = RaycastParams.new()
wallRayParams.FilterType = Enum.RaycastFilterType.Exclude
wallRayParams.IgnoreWater = true
local wallFilterChar = nil
local ws = Svc.Workspace
performForwardDash = function()
local now = os.clock()
if (now - lastDashTick) < (Config.DashCooldown or 0.8) then return end
lastDashTick = now
local _, root = SafeRef.getLocalRig()
local cam = ws.CurrentCamera
if root and cam then
local lv = cam.CFrame.LookVector
local look = Vector3.new(lv.X, 0.15, lv.Z)
local lMag = look.Magnitude
if lMag > 0.01 then
root.AssemblyLinearVelocity = (look / lMag) * (Config.DashPower or 95)
end
end
end
table.insert(connections, Svc.RunService.Heartbeat:Connect(function()
if not running then return end
if not Config.AntiVoidOn and not Config.WallClimbOn and not Config.SwimInAirOn and not Config.NoSlowdownOn then
return
end
local char, root, hum = SafeRef.getLocalRig()
if not root or not hum then return end
if Config.AntiVoidOn then
local voidY = Config.AntiVoidHeight or -60
local posY = root.Position.Y
if hum.FloorMaterial ~= Enum.Material.Air and posY > voidY + 5 then
lastSafeGroundCF = root.CFrame
elseif posY < voidY then
root.AssemblyLinearVelocity = Vector3.zero
if lastSafeGroundCF then
root.CFrame = lastSafeGroundCF + Vector3.new(0, 4, 0)
else
local p = root.Position
root.CFrame = CFrame.new(p.X, 50, p.Z)
end
end
end
if Config.WallClimbOn and hum.MoveDirection.Magnitude > 0.1 then
if wallFilterChar ~= char then
wallFilterChar = char
wallRayParams.FilterDescendantsInstances = {char}
end
local wallHit = ws:Raycast(root.Position, root.CFrame.LookVector * 2.6, wallRayParams)
if wallHit and wallHit.Instance and wallHit.Instance.CanCollide and math.abs(wallHit.Normal.Y) < 0.4 then
local curV = root.AssemblyLinearVelocity
root.AssemblyLinearVelocity = Vector3.new(curV.X, Config.WallClimbSpeed or 38, curV.Z)
end
end
if Config.SwimInAirOn and hum:GetState() ~= Enum.HumanoidStateType.Swimming then
hum:ChangeState(Enum.HumanoidStateType.Swimming)
end
if Config.NoSlowdownOn and not Config.SpeedOn and hum.WalkSpeed < 16 then
hum.WalkSpeed = 16
end
end))
end)() end
local destroyAirWalkPlatform
do (function()
local airWalkPart = nil
local airWalkY = nil
destroyAirWalkPlatform = function()
if airWalkPart then
pcall(function() airWalkPart:Destroy() end)
airWalkPart = nil
end
airWalkY = nil
end
local uisAW = Svc.UserInputService
local lastAWPos = nil
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running then return end
if not Config.AirWalkOn and not airWalkPart and not Config.BHopOn then return end
local _, root, hum = SafeRef.getLocalRig()
if not root or not hum then
if airWalkPart then destroyAirWalkPlatform(); lastAWPos = nil end
return
end
if Config.AirWalkOn and not Config.FlyOn then
local rPos = root.Position
local off = Config.AirWalkOffset or 0
if not airWalkPart or not airWalkPart.Parent then
airWalkPart = markStealthInstance(Instance.new("Part"))
airWalkPart.Name = generateNativeStealthName("TerrainStep_")
airWalkPart.Size = Vector3.new(14, 1, 14)
airWalkPart.Anchored = true
airWalkPart.CanCollide = true
airWalkPart.Transparency = 1
airWalkPart.Material = Enum.Material.SmoothPlastic
airWalkPart.Parent = Svc.Workspace
airWalkY = rPos.Y - 3.5 + off
lastAWPos = nil
end
if uisAW:IsKeyDown(Enum.KeyCode.LeftShift) then
if airWalkPart.CanCollide then airWalkPart.CanCollide = false end
airWalkY = rPos.Y - 3.5 + off
else
if not airWalkPart.CanCollide then airWalkPart.CanCollide = true end
if uisAW:IsKeyDown(Enum.KeyCode.Space) then
local floorY = rPos.Y - 3.5 + off
if not airWalkY or floorY > airWalkY then airWalkY = floorY end
elseif uisAW:IsKeyDown(Enum.KeyCode.LeftControl) then
airWalkY = (airWalkY or (rPos.Y - 3.5)) - (18 * (dt < 0.1 and (dt > 0.001 and dt or 0.001) or 0.1))
end
end
local targetPos = Vector3.new(rPos.X, (airWalkY or (rPos.Y - 3.5)) + off, rPos.Z)
if not lastAWPos or (targetPos - lastAWPos).Magnitude > 0.02 then
lastAWPos = targetPos
airWalkPart.CFrame = CFrame.new(targetPos)
end
elseif airWalkPart then
destroyAirWalkPlatform()
lastAWPos = nil
end
if Config.BHopOn and not Config.FlyOn and uisAW:IsKeyDown(Enum.KeyCode.Space) then
if hum.FloorMaterial ~= Enum.Material.Air then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
local moveDir = hum.MoveDirection
local flatMag = math.sqrt(moveDir.X * moveDir.X + moveDir.Z * moveDir.Z)
if flatMag > 0.05 then
local inv = 1 / flatMag
local fx, fz = moveDir.X * inv, moveDir.Z * inv
local curVel = root.AssemblyLinearVelocity
local curH = math.sqrt(curVel.X * curVel.X + curVel.Z * curVel.Z)
local bSpeed = math.max(Config.BHopSpeed or 52, curH)
root.AssemblyLinearVelocity = Vector3.new(fx * bSpeed, curVel.Y, fz * bSpeed)
end
end
end))
table.insert(threads, task.spawn(function()
while running do
if Config.DesyncOn then
local char = getCharacter(LocalPlayer)
local root = char and char:FindFirstChild("HumanoidRootPart")
local rateSec = math.clamp((Config.DesyncRate or 120) / 1000, 0.02, 1.0)
if root and sethiddenproperty then
pcall(function()
sethiddenproperty(root, "NetworkIsSleeping", true)
end)
task.wait(rateSec)
if root and root.Parent then
pcall(function()
sethiddenproperty(root, "NetworkIsSleeping", false)
end)
end
task.wait(0.03)
else
task.wait(0.1)
end
else
task.wait(0.2)
end
end
end))
end)() end
do (function()
local uis = Svc.UserInputService
local ws = Svc.Workspace
local ZERO_VEC = Vector3.zero
local UP_VEC = Vector3.yAxis
local CHEST_OFF = Vector3.new(0, 0.5, 0)
local HEAD_OFF = Vector3.new(0, 2.4, 0)
local STEP_UP_OFF = Vector3.new(0, 0.35, 0)
local DOWN_RAY = Vector3.new(0, -4.2, 0)
local speedRayParams = RaycastParams.new()
speedRayParams.FilterType = Enum.RaycastFilterType.Exclude
speedRayParams.IgnoreWater = true
local speedFilterChar = nil
local noclipRayParams = RaycastParams.new()
noclipRayParams.FilterType = Enum.RaycastFilterType.Exclude
noclipRayParams.IgnoreWater = true
local noclipFilterChar = nil
local lastFloorCheck = 0
local cachedKeepFloor = false
local lastFlyFlatLook = Vector3.new(0, 0, -1)
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running then return end
local flyOn = Config.FlyOn
local speedOn = Config.SpeedOn
if not flyOn and not speedOn then return end
local char, root, hum = SafeRef.getLocalRig()
if not root or not hum then return end
if dt > 0.1 then dt = 0.1 elseif dt < 0.001 then dt = 0.001 end
if flyOn then
local cam = ws.CurrentCamera
if not cam then return end
local camCF = cam.CFrame
local lookVec = camCF.LookVector
local rightVec = camCF.RightVector
local mx, my, mz = 0, 0, 0
if uis:IsKeyDown(Enum.KeyCode.W) then mx = mx + lookVec.X; my = my + lookVec.Y; mz = mz + lookVec.Z end
if uis:IsKeyDown(Enum.KeyCode.S) then mx = mx - lookVec.X; my = my - lookVec.Y; mz = mz - lookVec.Z end
if uis:IsKeyDown(Enum.KeyCode.D) then mx = mx + rightVec.X; my = my + rightVec.Y; mz = mz + rightVec.Z end
if uis:IsKeyDown(Enum.KeyCode.A) then mx = mx - rightVec.X; my = my - rightVec.Y; mz = mz - rightVec.Z end
if uis:IsKeyDown(Enum.KeyCode.Space) then my = my + 1 end
if uis:IsKeyDown(Enum.KeyCode.LeftShift) then my = my - 1 end
local nextPos = root.Position
local mSq = mx * mx + my * my + mz * mz
if mSq > 1e-6 then
local step = (Config.FlySpeed * dt) / math.sqrt(mSq)
nextPos = Vector3.new(nextPos.X + mx * step, nextPos.Y + my * step, nextPos.Z + mz * step)
end
root.AssemblyLinearVelocity = ZERO_VEC
root.AssemblyAngularVelocity = ZERO_VEC
local flatSq = lookVec.X * lookVec.X + lookVec.Z * lookVec.Z
if flatSq > 0.0025 then
local invF = 1 / math.sqrt(flatSq)
lastFlyFlatLook = Vector3.new(lookVec.X * invF, 0, lookVec.Z * invF)
end
root.CFrame = CFrame.lookAt(nextPos, nextPos + lastFlyFlatLook, UP_VEC)
return
end
if hum:GetState() == Enum.HumanoidStateType.Climbing then
local climbSpeed = math.clamp(Config.SpeedPower * 0.45, 20, 120)
local yVel = 0
if uis:IsKeyDown(Enum.KeyCode.W) then
yVel = climbSpeed
elseif uis:IsKeyDown(Enum.KeyCode.S) then
yVel = -climbSpeed
end
if yVel ~= 0 then
local curV = root.AssemblyLinearVelocity
root.AssemblyLinearVelocity = Vector3.new(curV.X, yVel, curV.Z)
end
return
end
local moveDir = hum.MoveDirection
local flatSq = moveDir.X * moveDir.X + moveDir.Z * moveDir.Z
if flatSq > 0.0025 then
local invF = 1 / math.sqrt(flatSq)
local sx, sz = moveDir.X * invF, moveDir.Z * invF
local targetSpeed = Config.SpeedPower
local rootPos = root.Position
if Config.AdaptiveSpeed and not Config.NoClipOn then
if speedFilterChar ~= char then
speedFilterChar = char
speedRayParams.FilterDescendantsInstances = {char}
end
local checkDist = targetSpeed * dt + 2.2
if checkDist < 2.5 then checkDist = 2.5 elseif checkDist > 6.0 then checkDist = 6.0 end
local rayVec = Vector3.new(sx * checkDist, 0, sz * checkDist)
local hit = ws:Raycast(rootPos + CHEST_OFF, rayVec, speedRayParams)
if hit and hit.Instance and hit.Instance.CanCollide then
local normal = hit.Normal
if normal.Y < 0.65 and normal.Y > -0.65 then
local upperHit = ws:Raycast(rootPos + HEAD_OFF, rayVec, speedRayParams)
if not upperHit then
root.CFrame = root.CFrame + STEP_UP_OFF
else
local dot = sx * normal.X + sz * normal.Z
local tx, tz = sx - dot * normal.X, sz - dot * normal.Z
local tSq = tx * tx + tz * tz
if tSq > 0.01 then
local invT = 1 / math.sqrt(tSq)
sx, sz = tx * invT, tz * invT
if targetSpeed > 28 then targetSpeed = 28 end
else
targetSpeed = 16
end
end
end
end
end
ensureNaturalRunAnimation(char, hum)
local curVel = root.AssemblyLinearVelocity
if Config.SpeedMethod == "Natural Velocity" then
root.AssemblyLinearVelocity = Vector3.new(sx * targetSpeed, curVel.Y, sz * targetSpeed)
else
local baseWalk = hum.WalkSpeed
if targetSpeed < baseWalk then baseWalk = targetSpeed end
root.AssemblyLinearVelocity = Vector3.new(sx * baseWalk, curVel.Y, sz * baseWalk)
local extraSpeed = targetSpeed - baseWalk
if extraSpeed > 0 then
local extra = extraSpeed * dt
root.CFrame = root.CFrame + Vector3.new(sx * extra, 0, sz * extra)
end
end
elseif Config.AntiSlip then
local curVel = root.AssemblyLinearVelocity
if curVel.X ~= 0 or curVel.Z ~= 0 then
root.AssemblyLinearVelocity = Vector3.new(0, curVel.Y, 0)
end
end
end))
local function applyPersistentNoClip()
if not running or not Config.NoClipOn then return end
local char, root = SafeRef.getLocalRig()
if not char then return end
local keepFloorSolid = false
if Config.SmartNoClip and not Config.FlyOn and root and not uis:IsKeyDown(Enum.KeyCode.LeftControl) then
local now = os.clock()
if (now - lastFloorCheck) >= 0.05 then
lastFloorCheck = now
if noclipFilterChar ~= char then
noclipFilterChar = char
noclipRayParams.FilterDescendantsInstances = {char}
end
local floorHit = ws:Raycast(root.Position, DOWN_RAY, noclipRayParams)
cachedKeepFloor = (floorHit ~= nil and floorHit.Instance ~= nil and floorHit.Instance.CanCollide and floorHit.Normal.Y > 0.65)
end
keepFloorSolid = cachedKeepFloor
end
local parts = SafeRef.fastCharBaseParts
local legs = SafeRef.fastCharLegParts
local partCount = #parts
if partCount == 0 then
parts = char:GetDescendants()
partCount = #parts
end
for i = 1, partCount do
local part = parts[i]
if part and part.Parent and part:IsA("BasePart") then
if OriginalCollideCache[part] == nil then
OriginalCollideCache[part] = part.CanCollide
end
if keepFloorSolid and legs[part] then
if not part.CanCollide then part.CanCollide = true end
elseif part.CanCollide then
part.CanCollide = false
end
end
end
end
table.insert(connections, Svc.RunService.Stepped:Connect(applyPersistentNoClip))
end)() end
table.insert(connections, Svc.UserInputService.JumpRequest:Connect(function()
if not running then return end
pcall(function()
local char = getCharacter(LocalPlayer)
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
if Config.InfJumpOn then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
if Config.JumpOn and root and (hum:GetState() == Enum.HumanoidStateType.Running or hum:GetState() == Enum.HumanoidStateType.Jumping) then
task.wait(0.015)
root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, Config.JumpPower, root.AssemblyLinearVelocity.Z)
end
end
end)
end))
createFeatureCard(aimTab, "AutoClickerOn", {
sub = {
{ type = "number", key = "AutoClickerCPS", min = 1, max = 100 },
{ type = "dropdown", key = "AutoClickerButton", options = {"LMB", "RMB"} }
}
})
createFeatureCard(aimTab, "AimbotOn", {
sub = {
{ type = "dropdown", key = "AimbotPart", options = {"Head", "HumanoidRootPart", "Torso"} },
{ type = "dropdown", key = "AimbotMethod", options = {"Camera CFrame", "Mouse Emulation"} },
{ type = "dropdown", key = "AimbotBind", options = {"MouseButton2", "MouseButton1", "E", "Q"} },
{ type = "number", key = "AimbotFOV", min = 1, max = 100000 },
{ type = "number", key = "AimbotSmoothness", min = 0, max = 2000 },
{ type = "toggle", key = "AimbotTeamCheck" },
{ type = "toggle", key = "AimbotWallCheck" },
{ type = "toggle", key = "AimbotPrediction" },
{ type = "number", key = "AimbotPredictionPower", min = 1, max = 2000 },
{ type = "toggle", key = "AimbotJitter" }
}
})
createFeatureCard(aimTab, "NPCAimbotOn", {
callback = function(state)
if state and SafeRef.triggerNPCScan then
SafeRef.triggerNPCScan()
end
end,
sub = {
{ type = "dropdown", key = "NPCAimbotPart", options = {"Head", "HumanoidRootPart", "Torso"} },
{ type = "dropdown", key = "NPCAimbotMethod", options = {"Camera CFrame", "Mouse Emulation"} },
{ type = "dropdown", key = "NPCAimbotBind", options = {"Always", "MouseButton2", "MouseButton1", "E", "Q"} },
{ type = "number", key = "NPCAimbotFOV", min = 1, max = 100000 },
{ type = "number", key = "NPCAimbotSmoothness", min = 0, max = 2000 },
{ type = "toggle", key = "NPCAimbotWallCheck" },
{ type = "number", key = "NPCAimbotMaxDist", min = 10, max = 25000 }
}
})
createFeatureCard(aimTab, "Triggerbot")
createFeatureCard(aimTab, "HitboxOn", {
sub = {
{ type = "dropdown", key = "HitboxPart", options = {"Head", "HumanoidRootPart"} },
{ type = "number", key = "HitboxSize", min = 2, max = 35 },
{ type = "number", key = "HitboxTransparency", min = 0, max = 1 }
}
})
createFeatureCard(aimTab, "AutoParryOn", {
sub = {
{ type = "number", key = "AutoParryDist", min = 4, max = 60 },
{ type = "dropdown", key = "AutoParryKey", options = {"F", "MouseButton1", "MouseButton2", "Q", "E"} }
}
})
createFeatureCard(aimTab, "SilentAimOn", {
sub = {
{ type = "number", key = "SilentAimFOV", min = 10, max = 1000 },
{ type = "dropdown", key = "SilentAimPart", options = {"Head", "HumanoidRootPart", "Torso"} },
{ type = "number", key = "SilentAimHitChance", min = 1, max = 100 }
}
})
createFeatureCard(aimTab, "TargetHUDOn")
createFeatureCard(aimTab, "RapidFireOn", {
sub = {
{ type = "number", key = "RapidFireDelay", min = 0.01, max = 1 }
}
})
createFeatureCard(aimTab, "NoRecoilOn")
createFeatureCard(aimTab, "ReachOn", {
callback = function(state)
if not state and SafeRef.restoreReachHandles then
SafeRef.restoreReachHandles()
end
end,
sub = {
{ type = "number", key = "ReachDistance", min = 4, max = 50 }
}
})
do (function()
local targetHUDFrame = Instance.new("Frame", gui)
targetHUDFrame.Name = "KrestikTargetHUD"
targetHUDFrame.Size = UDim2.new(0, 235, 0, 58)
targetHUDFrame.Position = UDim2.new(0.5, -117, 0.72, 0)
targetHUDFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
targetHUDFrame.BorderSizePixel = 0
targetHUDFrame.Visible = false
targetHUDFrame.ZIndex = 46
applyCyanDarkGradient(targetHUDFrame, 135, false)
Instance.new("UICorner", targetHUDFrame).CornerRadius = UDim.new(0, 8)
local tHudStroke = Instance.new("UIStroke", targetHUDFrame)
tHudStroke.Color = Color3.fromRGB(6, 182, 212)
tHudStroke.Thickness = 1.2
UI.makeDraggable(targetHUDFrame, targetHUDFrame)
local tHudName = Instance.new("TextLabel", targetHUDFrame)
tHudName.Size = UDim2.new(0.92, 0, 0, 20)
tHudName.Position = UDim2.new(0.04, 0, 0, 4)
tHudName.BackgroundTransparency = 1
tHudName.Font = Enum.Font.GothamBold
tHudName.TextSize = 10
tHudName.TextColor3 = Color3.fromRGB(245, 248, 252)
tHudName.TextXAlignment = Enum.TextXAlignment.Left
tHudName.ZIndex = 47
local tHudSub = Instance.new("TextLabel", targetHUDFrame)
tHudSub.Size = UDim2.new(0.92, 0, 0, 16)
tHudSub.Position = UDim2.new(0.04, 0, 0, 22)
tHudSub.BackgroundTransparency = 1
tHudSub.Font = Enum.Font.Code
tHudSub.TextSize = 9
tHudSub.TextColor3 = Color3.fromRGB(56, 189, 248)
tHudSub.TextXAlignment = Enum.TextXAlignment.Left
tHudSub.ZIndex = 47
local tHudHpBg = Instance.new("Frame", targetHUDFrame)
tHudHpBg.Size = UDim2.new(0.92, 0, 0, 6)
tHudHpBg.Position = UDim2.new(0.04, 0, 0, 44)
tHudHpBg.BackgroundColor3 = Color3.fromRGB(20, 30, 42)
tHudHpBg.BorderSizePixel = 0
tHudHpBg.ZIndex = 47
Instance.new("UICorner", tHudHpBg).CornerRadius = UDim.new(1, 0)
local tHudHpFill = Instance.new("Frame", tHudHpBg)
tHudHpFill.Size = UDim2.new(1, 0, 1, 0)
tHudHpFill.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
tHudHpFill.BorderSizePixel = 0
tHudHpFill.ZIndex = 48
Instance.new("UICorner", tHudHpFill).CornerRadius = UDim.new(1, 0)
_G._KrestikGetSilentTarget = function()
local isBS = (Config.ActiveGameMode == "BloxStrike" and Config.BSSilentAim)
if not Config.SilentAimOn and not isBS then return nil end
local part = SafeRef.silentTargetPart
if not part or not part.Parent then return nil end
local chance = SafeRef.silentTargetChance or 100
if chance < 100 and math.random(1, 100) > chance then
return nil
end
return part
end
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running then return end
local isBS = (Config.ActiveGameMode == "BloxStrike" and Config.BSSilentAim)
if not Config.SilentAimOn and not isBS then
SafeRef.silentTargetPart = nil
SafeRef.silentTargetPlayer = nil
return
end
local chance = isBS and (Config.BSHeadChance or 65) or (Config.SilentAimHitChance or 85)
SafeRef.silentTargetChance = chance
local fovLimit = isBS and (Config.BSFOV or 140) or (Config.SilentAimFOV or 160)
local partPref = isBS and "Head" or (Config.SilentAimPart or "Head")
local cam = Svc.Workspace.CurrentCamera
if not cam then
SafeRef.silentTargetPart = nil
SafeRef.silentTargetPlayer = nil
return
end
local mousePos = Svc.UserInputService:GetMouseLocation()
local mx, my = mousePos.X, mousePos.Y
local vp = cam.ViewportSize
local cx, cy = vp.X * 0.5, vp.Y * 0.5
local bestPart, bestPlayer = nil, nil
local bestDistSq = fovLimit * fovLimit
local players = Svc.Players:GetPlayers()
local myUid = LocalPlayer and LocalPlayer.UserId or 0
for i = 1, #players do
local p = players[i]
if p ~= LocalPlayer and p.UserId ~= myUid then
local char = getCharacter(p)
if char and isCharacterAlive(char) then
local isTeam = (Config.AimbotTeamCheck or isBS) and isPlayerTeammate(p, char)
if not isTeam then
local part = resolveTargetBodyPart(char, partPref)
if part then
local sp, onScreen = cam:WorldToViewportPoint(part.Position)
if onScreen and sp.Z > 0 then
local dmx, dmy = sp.X - mx, sp.Y - my
local dcx, dcy = sp.X - cx, sp.Y - cy
local dSq1 = dmx * dmx + dmy * dmy
local dSq2 = dcx * dcx + dcy * dcy
local dSq = (dSq1 < dSq2) and dSq1 or dSq2
if dSq < bestDistSq then
bestDistSq = dSq
bestPart = part
bestPlayer = p
end
end
end
end
end
end
end
SafeRef.silentTargetPart = bestPart
SafeRef.silentTargetPlayer = bestPlayer
end))
table.insert(threads, task.spawn(function()
while running do
task.wait(0.12)
if Config.TargetHUDOn then
local part, targetPlr = SafeRef.silentTargetPart, SafeRef.silentTargetPlayer
if part and targetPlr and part.Parent then
local hum = part.Parent:FindFirstChildOfClass("Humanoid")
local _, myRoot = SafeRef.getLocalRig()
local dist = myRoot and math.floor((part.Position - myRoot.Position).Magnitude) or 0
local hp = hum and math.max(0, math.floor(hum.Health)) or 0
local maxHp = (hum and hum.MaxHealth > 0) and math.floor(hum.MaxHealth) or 100
tHudName.Text = "\u{1F3AF} " .. targetPlr.DisplayName
tHudSub.Text = string.format("HP: %d/%d  |  Dist: %dm", hp, maxHp, dist)
tHudHpFill.Size = UDim2.new(math.clamp(hp / maxHp, 0, 1), 0, 1, 0)
targetHUDFrame.Visible = true
else
targetHUDFrame.Visible = false
end
elseif targetHUDFrame.Visible then
targetHUDFrame.Visible = false
end
if Config.ReachOn then
local char = SafeRef.getLocalRig()
local tool = char and char:FindFirstChildOfClass("Tool")
local activeHandle = tool and tool:FindFirstChild("Handle")
if activeHandle and activeHandle:IsA("BasePart") then
local rCache = SafeRef.reachHandleCache
if not rCache then rCache = {}; SafeRef.reachHandleCache = rCache end
for h, orig in pairs(rCache) do
if h ~= activeHandle then
if h and h.Parent then
pcall(function() h.Size = orig.Size; h.Massless = orig.Massless end)
end
rCache[h] = nil
end
end
if not rCache[activeHandle] then
rCache[activeHandle] = { Size = activeHandle.Size, Massless = activeHandle.Massless }
end
local rDist = math.clamp(tonumber(Config.ReachDistance) or 14, 4, 50)
local newSz = Vector3.new(rDist, rDist, rDist)
if activeHandle.Size ~= newSz then activeHandle.Size = newSz end
activeHandle.Massless = true
elseif SafeRef.restoreReachHandles and SafeRef.reachHandleCache and next(SafeRef.reachHandleCache) ~= nil then
SafeRef.restoreReachHandles()
end
elseif SafeRef.restoreReachHandles and SafeRef.reachHandleCache and next(SafeRef.reachHandleCache) ~= nil then
SafeRef.restoreReachHandles()
end
end
end))
SafeRef.restoreReachHandles = function()
local rCache = SafeRef.reachHandleCache
if not rCache then return end
for h, orig in pairs(rCache) do
if h and h.Parent then
pcall(function() h.Size = orig.Size; h.Massless = orig.Massless end)
end
end
table.clear(rCache)
end
table.insert(threads, task.spawn(function()
while running do
if Config.RapidFireOn then
if Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
local char = SafeRef.getLocalRig()
local tool = char and char:FindFirstChildOfClass("Tool")
if tool then
pcall(function() tool:Activate() end)
end
end
task.wait(math.clamp(tonumber(Config.RapidFireDelay) or 0.05, 0.01, 1.0))
else
task.wait(0.15)
end
end
end))
local prevCamLook = nil
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running then return end
if Config.NoRecoilOn or (Config.ActiveGameMode == "BloxStrike" and Config.BSNoRecoilSpread) then
local cam = Svc.Workspace.CurrentCamera
if cam and Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
if prevCamLook then
local curLook = cam.CFrame.LookVector
if (curLook.Y - prevCamLook.Y) > 0.002 and (curLook.Y - prevCamLook.Y) < 0.08 then
local rawFixed = Vector3.new(curLook.X, prevCamLook.Y, curLook.Z)
if rawFixed.Magnitude > 0.001 then
cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + rawFixed.Unit)
end
end
end
prevCamLook = cam.CFrame.LookVector
else
prevCamLook = nil
end
end
end))
end)() end
local restoreAllExpandedHitboxes
do (function()
local ExpandedHitboxCache = {}
SafeRef.expandedHitboxSet = ExpandedHitboxCache
restoreAllExpandedHitboxes = function()
for part, orig in pairs(ExpandedHitboxCache) do
if part and part.Parent then
pcall(function()
part.Size = orig.Size
part.Transparency = orig.Transparency
part.CanCollide = orig.CanCollide
end)
end
end
table.clear(ExpandedHitboxCache)
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.25)
if not Config.HitboxOn then
if next(ExpandedHitboxCache) ~= nil then
restoreAllExpandedHitboxes()
end
else
local targetPartName = Config.HitboxPart or "Head"
local sz = math.clamp(tonumber(Config.HitboxSize) or 6, 2, 35)
local transp = math.clamp(tonumber(Config.HitboxTransparency) or 0.7, 0, 1)
local targetVec = Vector3.new(sz, sz, sz)
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
local isTeam = (Config.AimbotTeamCheck and SafeRef.isSameTeam(p))
local char = getCharacter(p)
local hum = char and char:FindFirstChildOfClass("Humanoid")
local part = char and char:FindFirstChild(targetPartName)
if part and part:IsA("BasePart") and hum and hum.Health > 0 and not isTeam then
if not ExpandedHitboxCache[part] then
ExpandedHitboxCache[part] = {
Size = part.Size,
Transparency = part.Transparency,
CanCollide = part.CanCollide
}
end
if part.Size ~= targetVec then
part.Size = targetVec
end
part.Transparency = transp
part.CanCollide = false
part.Massless = true
elseif part and ExpandedHitboxCache[part] then
local orig = ExpandedHitboxCache[part]
pcall(function()
part.Size = orig.Size
part.Transparency = orig.Transparency
part.CanCollide = orig.CanCollide
end)
ExpandedHitboxCache[part] = nil
end
end
end
end
end
end))
local lastParryTick = 0
local function triggerParryInput()
local now = tick()
if (now - lastParryTick) < 0.35 then return end
lastParryTick = now
local bindName = Config.AutoParryKey or "F"
if bindName == "MouseButton1" then
performMouseClick(false)
elseif bindName == "MouseButton2" then
performMouseClick(true)
else
pcall(function()
local vim = game:GetService("VirtualInputManager")
local code = Enum.KeyCode[bindName] or Enum.KeyCode.F
vim:SendKeyEvent(true, code, false, game)
task.wait(0.02)
vim:SendKeyEvent(false, code, false, game)
end)
end
end
table.insert(connections, Svc.RunService.Heartbeat:Connect(function()
if not running or not Config.AutoParryOn then return end
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then return end
local maxDist = Config.AutoParryDist or 18
for _, obj in ipairs(Svc.Workspace:GetChildren()) do
if obj:IsA("BasePart") and not obj.Anchored and not isLocalCharPart(obj) then
local vel = obj.AssemblyLinearVelocity
local speed = vel.Magnitude
if speed > 32 then
local toMe = myRoot.Position - obj.Position
local dist = toMe.Magnitude
if dist > 0.01 and dist <= maxDist and vel.Unit:Dot(toMe.Unit) > 0.72 then
triggerParryInput()
return
end
end
elseif obj:IsA("Folder") or obj:IsA("Model") then
local nl = obj.Name:lower()
if nl:find("ball") or nl:find("proj") or nl:find("arrow") or nl:find("bullet") then
for _, part in ipairs(obj:GetChildren()) do
if part:IsA("BasePart") and not part.Anchored then
local vel = part.AssemblyLinearVelocity
if vel.Magnitude > 30 then
local toMe = myRoot.Position - part.Position
local pDist = toMe.Magnitude
if pDist > 0.01 and pDist <= maxDist and vel.Unit:Dot(toMe.Unit) > 0.72 then
triggerParryInput()
return
end
end
end
end
end
end
end
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
local isTeam = (Config.AimbotTeamCheck and SafeRef.isSameTeam(p))
if not isTeam then
local char = getCharacter(p)
local eRoot = char and char:FindFirstChild("HumanoidRootPart")
local eHum = char and char:FindFirstChildOfClass("Humanoid")
if eRoot and eHum and eHum.Health > 0 then
local dist = (eRoot.Position - myRoot.Position).Magnitude
if dist <= math.min(maxDist, 14) then
local tool = char:FindFirstChildOfClass("Tool")
if tool then
local animator = eHum:FindFirstChildOfClass("Animator")
if animator then
for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
local tn = (tr.Name .. " " .. (tr.Animation and tr.Animation.Name or "")):lower()
if tn:find("slash") or tn:find("swing") or tn:find("attack") or tn:find("hit") or tn:find("punch") or tn:find("strike") then
triggerParryInput()
return
end
end
end
end
end
end
end
end
end
end))
end)() end
local OriginalSeatStats = {}
local lastVehicleFlipTick = 0
createFeatureCard(vehicleTab, "VehicleSpeedOn", {
callback = function(state)
if not state then
for seat, orig in pairs(OriginalSeatStats) do
if seat and seat.Parent and seat:IsA("VehicleSeat") then
pcall(function()
seat.MaxSpeed = orig.MaxSpeed
seat.Torque = orig.Torque
end)
end
end
table.clear(OriginalSeatStats)
end
end,
sub = {
{ type = "number", key = "VehicleSpeed", min = 1, max = 2000 },
{ type = "dropdown", key = "VehicleSpeedMethod", options = {"Suspension Safe", "Seat Tune + Boost"} }
}
})
createFeatureCard(vehicleTab, "VehicleJumpOn", {
sub = {
{ type = "number", key = "VehicleJumpPower", min = 1, max = 1000 }
}
})
createFeatureCard(vehicleTab, "VehicleFlyOn", {
sub = {
{ type = "number", key = "VehicleFlySpeed", min = 1, max = 2000 }
}
})
createFeatureCard(vehicleTab, "VehicleNoFlip")
createFeatureCard(vehicleTab, "VehicleInstantBrake")
createFeatureCard(vehicleTab, "VehicleInfiniteNitro")
createFeatureCard(vehicleTab, "VehicleGodMode")
createFeatureCard(vehicleTab, "VehicleDriftTune", {
sub = {
{ type = "number", key = "VehicleDriftGrip", min = 0.05, max = 1 }
}
})
createFeatureCard(vehicleTab, "VehicleWaterDrive")
do (function()
local cachedVehObj = nil
local cachedVehScanClock = 0
local nitroVals, healthVals, poppedBools = {}, {}, {}
local nitroAttrs, healthAttrs = {}, {}
local NITRO_ATTR_NAMES = {"Nitro", "Boost", "NOS", "Stamina", "Fuel"}
local HEALTH_ATTR_NAMES = {"Health", "Durability", "EngineHealth"}
local uisV = Svc.UserInputService
local function refreshVehicleStatCache(veh)
cachedVehObj = veh
cachedVehScanClock = os.clock()
table.clear(nitroVals); table.clear(healthVals); table.clear(poppedBools)
table.clear(nitroAttrs); table.clear(healthAttrs)
for i = 1, #NITRO_ATTR_NAMES do
local a = NITRO_ATTR_NAMES[i]
if veh:GetAttribute(a) ~= nil then nitroAttrs[#nitroAttrs + 1] = a end
end
for i = 1, #HEALTH_ATTR_NAMES do
local a = HEALTH_ATTR_NAMES[i]
if veh:GetAttribute(a) ~= nil then healthAttrs[#healthAttrs + 1] = a end
end
local desc = veh:GetDescendants()
for i = 1, #desc do
local d = desc[i]
if d:IsA("NumberValue") or d:IsA("IntValue") then
local nl = d.Name:lower()
if nl:find("nitro", 1, true) or nl:find("boost", 1, true) or nl:find("nos", 1, true) or nl:find("fuel", 1, true) then
nitroVals[#nitroVals + 1] = d
elseif nl:find("health", 1, true) or nl:find("hp", 1, true) or nl:find("durab", 1, true) then
healthVals[#healthVals + 1] = d
end
elseif d:IsA("BoolValue") and d.Name:lower():find("popped", 1, true) then
poppedBools[#poppedBools + 1] = d
end
end
end
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running then return end
if not Config.VehicleInfiniteNitro and not Config.VehicleGodMode and not Config.VehicleDriftTune and not Config.VehicleWaterDrive then
return
end
if dt > 0.1 then dt = 0.1 elseif dt < 0.001 then dt = 0.001 end
pcall(function()
local seat, rootPart, vehicleModel = getVehicleData()
if not seat or not rootPart or not vehicleModel then
cachedVehObj = nil
return
end
if (Config.VehicleInfiniteNitro or Config.VehicleGodMode) and (vehicleModel ~= cachedVehObj or (os.clock() - cachedVehScanClock) >= 2.0) then
refreshVehicleStatCache(vehicleModel)
end
if Config.VehicleInfiniteNitro then
for i = 1, #nitroAttrs do vehicleModel:SetAttribute(nitroAttrs[i], 100) end
for i = 1, #nitroVals do
local v = nitroVals[i]
if v.Parent and v.Value ~= 100 then v.Value = 100 end
end
end
if Config.VehicleGodMode then
for i = 1, #healthAttrs do vehicleModel:SetAttribute(healthAttrs[i], 1000) end
for i = 1, #healthVals do
local v = healthVals[i]
if v.Parent and v.Value ~= 1000 then v.Value = 1000 end
end
for i = 1, #poppedBools do
local b = poppedBools[i]
if b.Parent and b.Value then b.Value = false end
end
end
if Config.VehicleDriftTune and (uisV:IsKeyDown(Enum.KeyCode.A) or uisV:IsKeyDown(Enum.KeyCode.D)) then
local rawLook = seat.CFrame.LookVector
local flatSq = rawLook.X * rawLook.X + rawLook.Z * rawLook.Z
if flatSq > 0.0001 then
local inv = 1 / math.sqrt(flatSq)
local fx, fz = rawLook.X * inv, rawLook.Z * inv
local curVel = rootPart.AssemblyLinearVelocity
local dot = curVel.X * fx + curVel.Z * fz
local px, pz = fx * dot, fz * dot
local factor = 1 - (Config.VehicleDriftGrip or 0.35) * dt * 2
rootPart.AssemblyLinearVelocity = Vector3.new(px + (curVel.X - px) * factor, curVel.Y, pz + (curVel.Z - pz) * factor)
end
end
if Config.VehicleWaterDrive and rootPart.Position.Y < 2.5 then
local curVel = rootPart.AssemblyLinearVelocity
rootPart.AssemblyLinearVelocity = Vector3.new(curVel.X, curVel.Y > 0 and curVel.Y or 0, curVel.Z)
rootPart.CFrame = CFrame.new(rootPart.Position.X, 2.5, rootPart.Position.Z) * rootPart.CFrame.Rotation
end
end)
end))
end)() end
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running then return end
if not Config.VehicleFlyOn and not Config.VehicleSpeedOn and not Config.VehicleNoFlip and not Config.VehicleInstantBrake then
return
end
dt = math.clamp(dt, 0.001, 0.1)
pcall(function()
local seat, rootPart, vehicleModel = getVehicleData()
if not seat or not rootPart then return end
if Config.VehicleFlyOn then
local camera = Svc.Workspace.CurrentCamera
local moveDir = Vector3.new(0, 0, 0)
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camera.CFrame.LookVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camera.CFrame.LookVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camera.CFrame.RightVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camera.CFrame.RightVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end
if moveDir.Magnitude > 0 then
moveDir = moveDir.Unit
end
rootPart.AssemblyLinearVelocity = (moveDir * Config.VehicleFlySpeed) + Vector3.new(0, Svc.Workspace.Gravity * dt * 0.5, 0)
rootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
return
end
if Config.VehicleInstantBrake and Svc.UserInputService:IsKeyDown(Enum.KeyCode.B) then
local curVel = rootPart.AssemblyLinearVelocity
rootPart.AssemblyLinearVelocity = Vector3.new(curVel.X * 0.72, curVel.Y, curVel.Z * 0.72)
rootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
return
end
if Config.VehicleSpeedOn then
if Config.VehicleSpeedMethod == "Seat Tune + Boost" and seat:IsA("VehicleSeat") then
if not OriginalSeatStats[seat] then
OriginalSeatStats[seat] = {MaxSpeed = seat.MaxSpeed, Torque = seat.Torque}
end
seat.MaxSpeed = math.max(OriginalSeatStats[seat].MaxSpeed, Config.VehicleSpeed * 6, 600)
seat.Torque = math.max(OriginalSeatStats[seat].Torque, Config.VehicleSpeed * 350)
end
local throttle = 0
if seat:IsA("VehicleSeat") and seat.ThrottleFloat ~= 0 then
throttle = seat.ThrottleFloat
else
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.W) then throttle = throttle + 1 end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.S) then throttle = throttle - 1 end
end
if math.abs(throttle) > 0.05 then
local rawLook = seat.CFrame.LookVector
local flatLook = Vector3.new(rawLook.X, 0, rawLook.Z)
if flatLook.Magnitude > 0.01 then
flatLook = flatLook.Unit
local curVel = rootPart.AssemblyLinearVelocity
local horizVel = Vector3.new(curVel.X, 0, curVel.Z)
local forwardSpeed = horizVel:Dot(flatLook)
local lateralVel = horizVel - (flatLook * forwardSpeed)
local accel = Config.VehicleSpeed * 2.2 * dt
local newForwardSpeed = forwardSpeed
if throttle > 0 then
newForwardSpeed = math.min(3000, forwardSpeed + (accel * throttle))
else
newForwardSpeed = math.max(-450, forwardSpeed + (accel * throttle * 1.2))
end
local finalHoriz = (flatLook * newForwardSpeed) + lateralVel
rootPart.AssemblyLinearVelocity = Vector3.new(finalHoriz.X, curVel.Y, finalHoriz.Z)
end
end
end
if Config.VehicleNoFlip and (tick() - lastVehicleFlipTick) > 0.8 then
local upDot = seat.CFrame.UpVector.Y
if upDot < 0.25 then
lastVehicleFlipTick = tick()
local _, ry, _ = seat.CFrame:ToOrientation()
rootPart.AssemblyLinearVelocity = Vector3.new(0, 6, 0)
rootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
if vehicleModel and vehicleModel.PrimaryPart then
local pivotPos = vehicleModel:GetPivot().Position + Vector3.new(0, 3.5, 0)
vehicleModel:PivotTo(CFrame.new(pivotPos) * CFrame.Angles(0, ry, 0))
else
rootPart.CFrame = CFrame.new(rootPart.Position + Vector3.new(0, 3.5, 0)) * CFrame.Angles(0, ry, 0)
end
end
end
end)
end))
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if gpe or not running then return end
if input.KeyCode == Enum.KeyCode.Space and Config.VehicleJumpOn then
pcall(function()
local _, rootPart = getVehicleData()
if rootPart then
local curVel = rootPart.AssemblyLinearVelocity
rootPart.AssemblyLinearVelocity = Vector3.new(
curVel.X,
Config.VehicleJumpPower,
curVel.Z
)
end
end)
end
end))
table.insert(threads, task.spawn(function()
while running do
if Config.AutoClickerOn then
pcall(function()
performMouseClick(Config.AutoClickerButton == "RMB")
task.wait(1 / math.clamp(Config.AutoClickerCPS, 1, 100))
end)
else
task.wait(0.15)
end
end
end))
do (function()
local fovCircle = Instance.new("Frame", gui)
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.BackgroundTransparency = 1
fovCircle.ZIndex = 0
fovCircle.Visible = false
local fovCorner = Instance.new("UICorner", fovCircle)
fovCorner.CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke", fovCircle)
fovStroke.Color = Config.ThemeColor
fovStroke.Thickness = 1.0
fovStroke.Transparency = 0.5
local function isPartVisible(part, char)
local camera = Svc.Workspace.CurrentCamera
if not camera then return true end
local origin = camera.CFrame.Position
local destination = part.Position
local direction = destination - origin
if direction.Magnitude < 1 then return true end
local ignoreList = {char, camera}
local myChar = getCharacter(LocalPlayer)
if myChar then table.insert(ignoreList, myChar) end
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.FilterDescendantsInstances = ignoreList
raycastParams.IgnoreWater = true
for _ = 1, 5 do
local result = Svc.Workspace:Raycast(origin, direction, raycastParams)
if not result then return true end
local hitInst = result.Instance
if not hitInst then return true end
if hitInst:IsDescendantOf(char) then return true end
if not hitInst.CanCollide or not hitInst.CanQuery or hitInst.Transparency >= 0.25 then
table.insert(ignoreList, hitInst)
raycastParams.FilterDescendantsInstances = ignoreList
else
return false
end
end
return false
end
local targetLockedPlayer = nil
local lastTriggerTick = 0
local function getClosestPlayerToMouse()
local camera = Svc.Workspace.CurrentCamera
if not camera then return nil end
local mousePos = Svc.UserInputService:GetMouseLocation()
local screenCenter = Vector2.new(camera.ViewportSize.X * 0.5, camera.ViewportSize.Y * 0.5)
if targetLockedPlayer and targetLockedPlayer.Parent then
local lockChar = targetLockedPlayer.Parent
local lockPlr = Svc.Players:GetPlayerFromCharacter(lockChar)
if isCharacterAlive(lockChar) and not (Config.AimbotTeamCheck and lockPlr and isPlayerTeammate(lockPlr, lockChar)) then
local targetPart = resolveTargetBodyPart(lockChar, Config.AimbotPart) or targetLockedPlayer
local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
if onScreen and screenPos.Z > 0 then
local spVec = Vector2.new(screenPos.X, screenPos.Y)
local dist = math.min((spVec - mousePos).Magnitude, (spVec - screenCenter).Magnitude)
if dist <= Config.AimbotFOV then
if not Config.AimbotWallCheck or isPartVisible(targetPart, lockChar) then
return targetPart
end
end
end
end
end
targetLockedPlayer = nil
local closest = nil
local maxDistance = Config.AimbotFOV
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
local char = getCharacter(p)
if char and isCharacterAlive(char) then
if Config.AimbotTeamCheck and isPlayerTeammate(p, char) then continue end
local targetPart = resolveTargetBodyPart(char, Config.AimbotPart)
if targetPart then
if Config.AimbotWallCheck and not isPartVisible(targetPart, char) then continue end
local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
if onScreen and screenPos.Z > 0 then
local spVec = Vector2.new(screenPos.X, screenPos.Y)
local dist = math.min((spVec - mousePos).Magnitude, (spVec - screenCenter).Magnitude)
if dist < maxDistance then
closest = targetPart
maxDistance = dist
end
end
end
end
end
end
if closest then
targetLockedPlayer = closest
end
return closest
end
local aimStepName = generateNativeStealthName("CameraAim_")
local function stepAimbotCamera()
if not running or not Config.AimbotOn then
targetLockedPlayer = nil
SafeRef.playerAimbotActive = false
return
end
local isPressed = false
if Config.AimbotBind == "MouseButton2" then
isPressed = Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
elseif Config.AimbotBind == "MouseButton1" then
isPressed = Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
else
local success, code = pcall(function() return Enum.KeyCode[Config.AimbotBind] end)
if success and code then
isPressed = Svc.UserInputService:IsKeyDown(code)
end
end
SafeRef.playerAimbotActive = isPressed
if isPressed then
local target = getClosestPlayerToMouse()
local camera = Svc.Workspace.CurrentCamera
if target and camera then
local targetPos = target.Position
if Config.AimbotPrediction then
local velocity = target.AssemblyLinearVelocity
if velocity.Magnitude > 150 then
velocity = velocity.Unit * 150
end
local dist = (target.Position - camera.CFrame.Position).Magnitude
local travelTime = dist / 1200
targetPos = targetPos + (velocity * travelTime * Config.AimbotPredictionPower)
end
if Config.AimbotJitter then
local jitterFactor = 0.15
targetPos = targetPos + Vector3.new(
math.random(-100, 100)/1000 * jitterFactor,
math.random(-100, 100)/1000 * jitterFactor,
math.random(-100, 100)/1000 * jitterFactor
)
end
if Config.AimbotMethod == "Camera CFrame" then
if (targetPos - camera.CFrame.Position).Magnitude < 0.05 then return end
local targetCFrame = CFrame.lookAt(camera.CFrame.Position, targetPos)
if Config.AimbotSmoothness <= 0 then
camera.CFrame = targetCFrame
else
local smoothness = math.clamp(Config.AimbotSmoothness, 1, 100000)
camera.CFrame = camera.CFrame:Lerp(targetCFrame, 1 / smoothness)
end
if mousemoverel then
local screenPos, onScreen = camera:WorldToViewportPoint(targetPos)
if onScreen and screenPos.Z > 0 then
local mPos = Svc.UserInputService:GetMouseLocation()
local dx = screenPos.X - mPos.X
local dy = screenPos.Y - mPos.Y
if math.abs(dx) > 4 or math.abs(dy) > 4 then
local div = (Config.AimbotSmoothness <= 0) and 2.5 or math.clamp(Config.AimbotSmoothness * 1.5, 2.5, 100)
mousemoverel(dx / div, dy / div)
end
end
end
elseif Config.AimbotMethod == "Mouse Emulation" and mousemoverel then
local screenPos, onScreen = camera:WorldToViewportPoint(targetPos)
if onScreen and screenPos.Z > 0 then
local mousePos = Svc.UserInputService:GetMouseLocation()
if Config.AimbotSmoothness <= 0 then
mousemoverel(screenPos.X - mousePos.X, screenPos.Y - mousePos.Y)
else
local deltaX = (screenPos.X - mousePos.X) / math.clamp(Config.AimbotSmoothness, 1.2, 100000)
local deltaY = (screenPos.Y - mousePos.Y) / math.clamp(Config.AimbotSmoothness, 1.2, 100000)
mousemoverel(deltaX, deltaY)
end
end
end
end
else
targetLockedPlayer = nil
end
end
pcall(function()
Svc.RunService:BindToRenderStep(aimStepName, Enum.RenderPriority.Last.Value + 1, stepAimbotCamera)
end)
_G._KrestikUnbindAimbot = function()
pcall(function()
Svc.RunService:UnbindFromRenderStep(aimStepName)
end)
end
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running then return end
if Config.AntiRagdoll then
local char = getCharacter(LocalPlayer)
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
if hum:GetState() == Enum.HumanoidStateType.FallingDown or hum:GetState() == Enum.HumanoidStateType.Ragdoll then
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end
end
fovCircle.Visible = Config.ShowFOV
if Config.ShowFOV then
local mousePos = Svc.UserInputService:GetMouseLocation()
local activeFov = (Config.NPCAimbotOn and (not Config.AimbotOn or not SafeRef.playerAimbotActive)) and (Config.NPCAimbotFOV or 280) or Config.AimbotFOV
local targetSize = activeFov * 2
fovCircle.Size = UDim2.new(0, targetSize, 0, targetSize)
fovCircle.Position = UDim2.new(0, mousePos.X, 0, mousePos.Y)
end
if Config.Triggerbot and (tick() - lastTriggerTick) >= 0.065 then
local mouse = LocalPlayer:GetMouse()
local target = mouse.Target
if target and target.Parent then
local targetModel = target:FindFirstAncestorOfClass("Model")
if targetModel and isCharacterAlive(targetModel) then
local targetPlayer = Svc.Players:GetPlayerFromCharacter(targetModel)
if not targetPlayer then
for _, pl in ipairs(Svc.Players:GetPlayers()) do
if getCharacter(pl) == targetModel then
targetPlayer = pl
break
end
end
end
if targetPlayer and not SafeRef.isLocalPlayer(targetPlayer) then
if not (Config.AimbotTeamCheck and isPlayerTeammate(targetPlayer, targetModel)) then
lastTriggerTick = tick()
performMouseClick(false)
end
end
end
end
end
end))
end)() end
local OriginalLighting = {
Brightness = Svc.Lighting.Brightness,
ClockTime = Svc.Lighting.ClockTime,
FogEnd = Svc.Lighting.FogEnd,
GlobalShadows = Svc.Lighting.GlobalShadows,
Ambient = Svc.Lighting.Ambient,
Gravity = Svc.Workspace.Gravity,
CameraMaxZoomDistance = LocalPlayer and LocalPlayer.CameraMaxZoomDistance or 128,
CameraMode = LocalPlayer and LocalPlayer.CameraMode or Enum.CameraMode.Classic
}
createFeatureCard(espTab, "ESPOn", {
sub = {
{ type = "dropdown", key = "ESPColorMode", options = {"Smart Role & Team", "Team Color Only", "Ally / Enemy"} },
{ type = "toggle", key = "ESPShowTeamRole" },
{ type = "toggle", key = "ESPStreamBypass" },
{ type = "toggle", key = "ESPChams" },
{ type = "toggle", key = "ESPTagsOn" },
{ type = "toggle", key = "ESPShowHP" },
{ type = "toggle", key = "ESPWeaponOn" },
{ type = "toggle", key = "ESPSkeletonOn" },
{ type = "toggle", key = "ESPBoxesOn" },
{ type = "toggle", key = "ESPTracers" },
{ type = "toggle", key = "ESPTeamCheck" },
{ type = "number", key = "ESPDistanceLimit", min = 1, max = 100000 }
}
})
createFeatureCard(espTab, "NPCESPOn", {
callback = function(state)
if state then
if SafeRef.triggerNPCScan then SafeRef.triggerNPCScan() end
else
if SafeRef.clearNPCVisuals then SafeRef.clearNPCVisuals() end
end
end,
sub = {
{ type = "number", key = "NPCESPDistanceLimit", min = 10, max = 25000 }
}
})
createFeatureCard(espTab, "CrosshairOn", {
sub = {
{ type = "number", key = "CrosshairSize", min = 2, max = 40 },
{ type = "number", key = "CrosshairGap", min = 0, max = 30 },
{ type = "toggle", key = "CrosshairDynamic" }
}
})
createFeatureCard(espTab, "CameraFOVOn", {
callback = function(state)
if not state and Svc.Workspace.CurrentCamera then
Svc.Workspace.CurrentCamera.FieldOfView = 70
end
end,
sub = {
{ type = "number", key = "CameraFOVValue", min = 50, max = 120 }
}
})
createFeatureCard(espTab, "ThirdPersonUnlock", {
callback = function(state)
if not LocalPlayer then return end
if state then
LocalPlayer.CameraMode = Enum.CameraMode.Classic
LocalPlayer.CameraMaxZoomDistance = 400
else
LocalPlayer.CameraMode = OriginalLighting.CameraMode
LocalPlayer.CameraMaxZoomDistance = OriginalLighting.CameraMaxZoomDistance
end
end
})
local espPlayersHUD
createFeatureCard(espTab, "ESPPlayersHUD", {
callback = function(state)
if espPlayersHUD then
espPlayersHUD.Visible = state
end
end
})
local toggleFreeCamState
createFeatureCard(espTab, "FreeCamOn", {
callback = function(state)
if toggleFreeCamState then
toggleFreeCamState(state)
end
end,
sub = {
{ type = "number", key = "FreeCamSpeed", min = 5, max = 500 }
}
})
createFeatureCard(espTab, "WorldVisualsOn", {
callback = function(state)
if not state and not Config.Fullbright then
pcall(function()
Svc.Lighting.Brightness = OriginalLighting.Brightness
Svc.Lighting.ClockTime = OriginalLighting.ClockTime
Svc.Lighting.FogEnd = OriginalLighting.FogEnd
Svc.Lighting.GlobalShadows = OriginalLighting.GlobalShadows
Svc.Lighting.Ambient = OriginalLighting.Ambient
end)
end
end,
sub = {
{ type = "number", key = "WorldTime", min = 0, max = 24 },
{ type = "toggle", key = "NoFogBlur" },
{ type = "dropdown", key = "WorldAmbient", options = {"Default", "Crimson Night", "Cyber Cyan", "Bright Day"} }
}
})
createFeatureCard(espTab, "ShowFOV")
createFeatureCard(espTab, "Fullbright", {
callback = function(state)
if not state and not Config.WorldVisualsOn then
pcall(function()
Svc.Lighting.Brightness = OriginalLighting.Brightness
Svc.Lighting.ClockTime = OriginalLighting.ClockTime
Svc.Lighting.FogEnd = OriginalLighting.FogEnd
Svc.Lighting.GlobalShadows = OriginalLighting.GlobalShadows
Svc.Lighting.Ambient = OriginalLighting.Ambient
end)
end
end
})
do (function()
local fcYaw = 0
local fcPitch = 0
local fcPos = Vector3.new()
local fcRotating = false
toggleFreeCamState = function(enabled)
local cam = Svc.Workspace.CurrentCamera
local char = getCharacter(LocalPlayer)
local hum = char and char:FindFirstChildOfClass("Humanoid")
if enabled then
if cam then
fcPos = cam.CFrame.Position
local rx, ry, _ = cam.CFrame:ToOrientation()
fcPitch = rx
fcYaw = ry
cam.CameraType = Enum.CameraType.Scriptable
end
else
fcRotating = false
if cam then
cam.CameraType = Enum.CameraType.Custom
if hum then
cam.CameraSubject = hum
end
end
end
end
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if not gpe and Config.FreeCamOn and input.UserInputType == Enum.UserInputType.MouseButton2 then
fcRotating = true
end
end))
table.insert(connections, Svc.UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton2 then
fcRotating = false
end
end))
table.insert(connections, Svc.UserInputService.InputChanged:Connect(function(input)
if Config.FreeCamOn and fcRotating and input.UserInputType == Enum.UserInputType.MouseMovement then
fcYaw = fcYaw - (input.Delta.X * 0.0035)
fcPitch = math.clamp(fcPitch - (input.Delta.Y * 0.0035), -1.52, 1.52)
end
end))
table.insert(connections, Svc.RunService.RenderStepped:Connect(function(dt)
if not running or not Config.FreeCamOn then return end
local cam = Svc.Workspace.CurrentCamera
if not cam then return end
if cam.CameraType ~= Enum.CameraType.Scriptable then
cam.CameraType = Enum.CameraType.Scriptable
end
dt = math.clamp(dt, 0.001, 0.1)
local rotCF = CFrame.fromOrientation(fcPitch, fcYaw, 0)
local move = Vector3.new()
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + rotCF.LookVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - rotCF.LookVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - rotCF.RightVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + rotCF.RightVector end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.Space) or Svc.UserInputService:IsKeyDown(Enum.KeyCode.E) then
move = move + Vector3.new(0, 1, 0)
end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or Svc.UserInputService:IsKeyDown(Enum.KeyCode.Q) then
move = move - Vector3.new(0, 1, 0)
end
if move.Magnitude > 0 then
fcPos = fcPos + (move.Unit * (Config.FreeCamSpeed or 65) * dt)
end
cam.CFrame = CFrame.new(fcPos) * rotCF
local char = getCharacter(LocalPlayer)
local root = char and char:FindFirstChild("HumanoidRootPart")
if root then
root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
end
end))
end)() end
espPlayersHUD = Instance.new("Frame", gui)
espPlayersHUD.Name = "KrestikESPPlayersHUD"
espPlayersHUD.Size = UDim2.new(0, 340, 0, 265)
espPlayersHUD.Position = UDim2.new(0, 18, 0.5, -132)
espPlayersHUD.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
espPlayersHUD.BorderSizePixel = 0
espPlayersHUD.Visible = Config.ESPPlayersHUD
espPlayersHUD.ZIndex = 48
applyCyanDarkGradient(espPlayersHUD, 135, false)
Instance.new("UICorner", espPlayersHUD).CornerRadius = UDim.new(0, 10)
do (function()
local espHUDStroke = Instance.new("UIStroke", espPlayersHUD)
espHUDStroke.Color = Color3.fromRGB(255, 255, 255)
espHUDStroke.Thickness = 1.2
applyCyanStrokeGradient(espHUDStroke, 135)
local espHUDTop = Instance.new("Frame", espPlayersHUD)
espHUDTop.Size = UDim2.new(1, 0, 0, 26)
espHUDTop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
applyCyanDarkGradient(espHUDTop, 0, true)
espHUDTop.BorderSizePixel = 0
espHUDTop.ZIndex = 49
Instance.new("UICorner", espHUDTop).CornerRadius = UDim.new(0, 10)
UI.makeDraggable(espHUDTop, espPlayersHUD)
UI.espHUDTitle = Instance.new("TextLabel", espHUDTop)
UI.espHUDTitle.Size = UDim2.new(0.84, 0, 1, 0)
UI.espHUDTitle.Position = UDim2.new(0.04, 0, 0, 0)
UI.espHUDTitle.BackgroundTransparency = 1
UI.espHUDTitle.Text = "ESP \u{420}\u{410}\u{414}\u{410}\u{420} \u{418}\u{413}\u{420}\u{41E}\u{41A}\u{41E}\u{412} (0/50)"
UI.espHUDTitle.TextColor3 = Config.ThemeAccent
UI.espHUDTitle.Font = Enum.Font.GothamBold
UI.espHUDTitle.TextSize = 10
UI.espHUDTitle.TextXAlignment = Enum.TextXAlignment.Left
UI.espHUDTitle.ZIndex = 50
local espHUDClose = Instance.new("TextButton", espHUDTop)
espHUDClose.Size = UDim2.new(0, 18, 0, 18)
espHUDClose.Position = UDim2.new(1, -22, 0.5, -9)
espHUDClose.BackgroundColor3 = Config.PanelColor
espHUDClose.Text = "\u{2715}"
espHUDClose.TextColor3 = Color3.fromRGB(180, 195, 210)
espHUDClose.Font = Enum.Font.GothamBold
espHUDClose.TextSize = 9
espHUDClose.ZIndex = 50
Instance.new("UICorner", espHUDClose).CornerRadius = UDim.new(0, 5)
espHUDClose.MouseButton1Click:Connect(function()
playClickSound()
Config.ESPPlayersHUD = false
espPlayersHUD.Visible = false
local toggleRef = tabsContainer:FindFirstChild("ESPPlayersHUD", true)
local switch = toggleRef and toggleRef:FindFirstChild("Switch", true)
local dot = switch and switch:FindFirstChild("Dot")
if switch and dot then
switch.BackgroundColor3 = Color3.fromRGB(38, 42, 52)
dot.Position = UDim2.new(0, 3, 0.5, -4)
end
end)
UI.espHUDScroll = Instance.new("ScrollingFrame", espPlayersHUD)
UI.espHUDScroll.Size = UDim2.new(1, -10, 1, -32)
UI.espHUDScroll.Position = UDim2.new(0, 5, 0, 29)
UI.espHUDScroll.BackgroundTransparency = 1
UI.espHUDScroll.ScrollBarThickness = 3
UI.espHUDScroll.ScrollBarImageColor3 = Config.ThemeColor
UI.espHUDScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.espHUDScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
UI.espHUDScroll.ZIndex = 49
local espHUDListLayout = Instance.new("UIListLayout", UI.espHUDScroll)
espHUDListLayout.Padding = UDim.new(0, 2)
espHUDListLayout.SortOrder = Enum.SortOrder.LayoutOrder
local espHUDPad = Instance.new("UIPadding", UI.espHUDScroll)
espHUDPad.PaddingRight = UDim.new(0, 4)
end)() end
local ESPHudRows = {}
do (function() for idx = 1, 50 do
local row = Instance.new("Frame", UI.espHUDScroll)
row.Name = "ESPRow_" .. idx
row.Size = UDim2.new(1, 0, 0, 20)
row.BackgroundColor3 = (idx % 2 == 1) and Color3.fromRGB(20, 23, 30) or Color3.fromRGB(16, 18, 24)
row.BorderSizePixel = 0
row.Visible = false
row.LayoutOrder = idx
row.ZIndex = 50
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
local lbl = Instance.new("TextLabel", row)
lbl.Size = UDim2.new(1, -8, 1, 0)
lbl.Position = UDim2.new(0, 4, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Font = Enum.Font.Code
lbl.TextSize = 9
lbl.TextColor3 = Color3.fromRGB(230, 238, 248)
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.RichText = true
lbl.ZIndex = 51
ESPHudRows[idx] = { frame = row, label = lbl, lastText = "" }
end end)() end
local lastESPHudTick = 0
local lastESPHudTitle = ""
local SmartRolePalette = {
Color3.fromRGB(239, 68, 68),
Color3.fromRGB(59, 130, 246),
Color3.fromRGB(34, 197, 94),
Color3.fromRGB(249, 115, 22),
Color3.fromRGB(168, 85, 247),
Color3.fromRGB(236, 72, 153),
Color3.fromRGB(250, 204, 21),
Color3.fromRGB(20, 184, 166),
Color3.fromRGB(132, 204, 22),
Color3.fromRGB(244, 63, 94),
Color3.fromRGB(99, 102, 241),
Color3.fromRGB(6, 182, 212),
Color3.fromRGB(217, 70, 239),
Color3.fromRGB(245, 158, 11),
Color3.fromRGB(16, 185, 129),
Color3.fromRGB(14, 165, 233)
}
local function color3ToHex(col)
local r = math.clamp(math.floor(col.R * 255 + 0.5), 0, 255)
local g = math.clamp(math.floor(col.G * 255 + 0.5), 0, 255)
local b = math.clamp(math.floor(col.B * 255 + 0.5), 0, 255)
return string.format("#%02X%02X%02X", r, g, b)
end
local function hashStringToPaletteColor(str)
local h = 5381
for i = 1, #str do
h = ((h * 33) + string.byte(str, i)) % 104729
end
return SmartRolePalette[(h % #SmartRolePalette) + 1]
end
local function boostTeamColorIfDull(col)
local h, s, v = col:ToHSV()
if s < 0.25 or v < 0.35 then
return nil
end
return Color3.fromHSV(h, math.max(s, 0.72), math.max(v, 0.88))
end
local function getKeywordRoleColor(roleNameLower)
if roleNameLower:find("murder") or roleNameLower:find("killer") or roleNameLower:find("impostor")
or roleNameLower:find("criminal") or roleNameLower:find("terror") or roleNameLower:find("bandit")
or roleNameLower:find("mafia") or roleNameLower:find("villain") or roleNameLower:find("traitor")
or roleNameLower:find("seeker") or roleNameLower:find("hunter") or roleNameLower:find("slasher")
or roleNameLower:find("\u{443}\u{431}\u{438}\u{439}\u{446}") or roleNameLower:find("\u{43C}\u{430}\u{43D}\u{44C}\u{44F}\u{43A}") or roleNameLower:find("\u{43A}\u{440}\u{438}\u{43C}\u{438}\u{43D}\u{430}\u{43B}")
or roleNameLower:find("\u{431}\u{430}\u{43D}\u{434}\u{438}\u{442}") or roleNameLower:find("\u{43F}\u{440}\u{435}\u{441}\u{442}\u{443}\u{43F}") or roleNameLower == "red" or roleNameLower:find("red team") then
return Color3.fromRGB(239, 68, 68)
elseif roleNameLower:find("sheriff") or roleNameLower:find("police") or roleNameLower:find("swat")
or roleNameLower:find("cop") or roleNameLower:find("guard") or roleNameLower:find("security")
or roleNameLower:find("detective") or roleNameLower:find("marshal") or roleNameLower:find("fbi")
or roleNameLower:find("counter") or roleNameLower:find("\u{448}\u{435}\u{440}\u{438}\u{444}") or roleNameLower:find("\u{43F}\u{43E}\u{43B}\u{438}\u{446}")
or roleNameLower:find("\u{441}\u{43F}\u{435}\u{446}\u{43D}\u{430}\u{437}") or roleNameLower:find("\u{43E}\u{445}\u{440}\u{430}\u{43D}") or roleNameLower == "blue" or roleNameLower:find("blue team") then
return Color3.fromRGB(59, 130, 246)
elseif roleNameLower:find("innocent") or roleNameLower:find("civilian") or roleNameLower:find("citizen")
or roleNameLower:find("survivor") or roleNameLower:find("crew") or roleNameLower:find("bystander")
or roleNameLower:find("hider") or roleNameLower:find("peace") or roleNameLower:find("\u{43C}\u{438}\u{440}\u{43D}")
or roleNameLower:find("\u{433}\u{440}\u{430}\u{436}\u{434}\u{430}\u{43D}") or roleNameLower:find("\u{432}\u{44B}\u{436}\u{438}\u{432}") or roleNameLower == "green" or roleNameLower:find("green team") then
return Color3.fromRGB(34, 197, 94)
elseif roleNameLower:find("prison") or roleNameLower:find("inmate") or roleNameLower:find("fugitive")
or roleNameLower:find("suspect") or roleNameLower:find("\u{437}\u{430}\u{43A}\u{43B}\u{44E}\u{447}") or roleNameLower == "orange" or roleNameLower:find("orange team") then
return Color3.fromRGB(249, 115, 22)
elseif roleNameLower:find("medic") or roleNameLower:find("doctor") or roleNameLower:find("ems")
or roleNameLower:find("paramedic") or roleNameLower:find("nurse") or roleNameLower:find("\u{43C}\u{435}\u{434}\u{438}\u{43A}")
or roleNameLower:find("\u{432}\u{440}\u{430}\u{447}") or roleNameLower == "pink" then
return Color3.fromRGB(236, 72, 153)
elseif roleNameLower:find("hero") or roleNameLower:find("vip") or roleNameLower:find("boss")
or roleNameLower:find("leader") or roleNameLower:find("king") or roleNameLower:find("\u{433}\u{435}\u{440}\u{43E}\u{439}")
or roleNameLower == "yellow" or roleNameLower:find("yellow team") then
return Color3.fromRGB(250, 204, 21)
elseif roleNameLower:find("zombie") or roleNameLower:find("infected") or roleNameLower:find("monster")
or roleNameLower:find("mutant") or roleNameLower:find("ghost") or roleNameLower:find("alien")
or roleNameLower:find("\u{437}\u{43E}\u{43C}\u{431}\u{438}") or roleNameLower:find("\u{43C}\u{43E}\u{43D}\u{441}\u{442}\u{440}") or roleNameLower == "purple" then
return Color3.fromRGB(168, 85, 247)
end
return nil
end
local RoleAttrCandidates = {"Role", "role", "Team", "team", "Faction", "faction", "Class", "class", "Job", "job", "Side", "side", "Alignment", "Group"}
local PlayerRoleCache = setmetatable({}, {__mode = "k"})
local function detectPlayerRoleAndTeam(player, char)
local now = tick()
local cachedRole = PlayerRoleCache[player]
if cachedRole and cachedRole.char == char and cachedRole.team == player.Team and cachedRole.mode == Config.ESPColorMode and (now - cachedRole.t) < 0.65 then
return cachedRole.label, cachedRole.color, cachedRole.hex, cachedRole.isAlly
end
local teamName = (player.Team and player.Team.Name ~= "") and player.Team.Name or nil
local roleName = nil
for _, attrKey in ipairs(RoleAttrCandidates) do
local v = player:GetAttribute(attrKey)
if type(v) == "string" and v ~= "" and v ~= "None" then
roleName = v
break
end
if char then
local cv = char:GetAttribute(attrKey)
if type(cv) == "string" and cv ~= "" and cv ~= "None" then
roleName = cv
break
end
end
end
if not roleName then
local containers = {player, player:FindFirstChild("leaderstats"), char}
for _, cont in ipairs(containers) do
if cont then
for _, attrKey in ipairs(RoleAttrCandidates) do
local valObj = cont:FindFirstChild(attrKey)
if valObj and valObj:IsA("StringValue") and valObj.Value ~= "" and valObj.Value ~= "None" then
roleName = valObj.Value
break
end
end
if roleName then break end
end
end
end
local inferredToolRole = nil
local hasKnife, hasGun, hasCuffs, hasKeycard, hasMedkit = false, false, false, false, false
local function scanTools(container)
if not container then return end
for _, item in ipairs(container:GetChildren()) do
if item:IsA("Tool") then
local nl = utf8Lower(item.Name)
if nl:find("knife") or nl:find("dagger") or nl:find("machete") or nl:find("scythe") or nl:find("\u{43D}\u{43E}\u{436}") then
hasKnife = true
elseif nl:find("gun") or nl:find("revolver") or nl:find("pistol") or nl:find("taser") or nl:find("glock") or nl:find("\u{43F}\u{438}\u{441}\u{442}\u{43E}\u{43B}\u{435}\u{442}") then
hasGun = true
elseif nl:find("handcuff") or nl:find("cuff") or nl:find("baton") or nl:find("\u{43D}\u{430}\u{440}\u{443}\u{447}") then
hasCuffs = true
elseif nl:find("keycard") or nl:find("crowbar") or nl:find("lockpick") or nl:find("\u{43E}\u{442}\u{43C}\u{44B}\u{447}") then
hasKeycard = true
elseif nl:find("medkit") or nl:find("bandage") or nl:find("heal") or nl:find("\u{430}\u{43F}\u{442}\u{435}\u{447}") then
hasMedkit = true
end
end
end
end
scanTools(char)
scanTools(player:FindFirstChild("Backpack"))
if hasKnife then
inferredToolRole = "Murderer"
elseif hasCuffs then
inferredToolRole = "Police"
elseif hasGun and (Config.ActiveGameMode == "MurderMystery2" or not teamName) then
inferredToolRole = "Sheriff"
elseif hasKeycard and not teamName then
inferredToolRole = "Criminal"
elseif hasMedkit and not teamName then
inferredToolRole = "Medic"
end
local displayGroup = nil
if teamName and roleName and teamName:lower() ~= roleName:lower() then
displayGroup = teamName .. " \u{2022} " .. roleName
elseif roleName then
displayGroup = roleName
elseif teamName then
if inferredToolRole and (teamName:lower() == "neutral" or teamName:lower() == "players" or teamName:lower() == "lobby") then
displayGroup = inferredToolRole
else
displayGroup = teamName
end
elseif inferredToolRole then
displayGroup = inferredToolRole
else
displayGroup = (Config.Language == "EN") and "Neutral" or "\u{411}\u{435}\u{437} \u{43A}\u{43E}\u{43C}\u{430}\u{43D}\u{434}\u{44B}"
end
local isAlly = isPlayerTeammate(player, char)
local mode = Config.ESPColorMode or "Smart Role & Team"
local finalColor
if mode == "Ally / Enemy" then
finalColor = isAlly and Color3.fromRGB(90, 235, 130) or Config.ThemeColor
elseif mode == "Team Color Only" then
if player.Team then
finalColor = boostTeamColorIfDull(player.TeamColor.Color) or hashStringToPaletteColor(player.Team.Name)
else
finalColor = hashStringToPaletteColor(displayGroup)
end
else
local keySrc = utf8Lower((roleName or "") .. " " .. (inferredToolRole or "") .. " " .. (teamName or ""))
local kwColor = getKeywordRoleColor(keySrc)
if kwColor then
finalColor = kwColor
elseif player.Team and player.Team.Name:lower() ~= "neutral" then
local boosted = boostTeamColorIfDull(player.TeamColor.Color)
finalColor = boosted or hashStringToPaletteColor(player.Team.Name)
else
finalColor = hashStringToPaletteColor(displayGroup)
end
end
local hexCol = color3ToHex(finalColor)
PlayerRoleCache[player] = {
char = char,
team = player.Team,
mode = Config.ESPColorMode,
t = now,
label = displayGroup,
color = finalColor,
hex = hexCol,
isAlly = isAlly
}
return displayGroup, finalColor, hexCol, isAlly
end
local PlayerESPRegistry = {}
local LastKnownPlayerPositions = {}
local SpectatingPlayer = nil
local esp2DLayer = markStealthInstance(Instance.new("Frame"))
esp2DLayer.Name = generateNativeStealthName("HudOverlay_")
esp2DLayer.Size = UDim2.new(1, 0, 1, 0)
esp2DLayer.Position = UDim2.new(0, 0, 0, 0)
esp2DLayer.BackgroundTransparency = 1
esp2DLayer.BorderSizePixel = 0
esp2DLayer.Active = false
esp2DLayer.Visible = true
esp2DLayer.Parent = gui
local function stopSpectatingPlayer()
SpectatingPlayer = nil
local cam = Svc.Workspace.CurrentCamera
local char = getCharacter(LocalPlayer)
local hum = char and char:FindFirstChildOfClass("Humanoid")
if cam and hum then
cam.CameraSubject = hum
end
end
local function toggleSpectatePlayer(targetPlr)
if SpectatingPlayer == targetPlr then
stopSpectatingPlayer()
return
end
local char = getCharacter(targetPlr)
local hum = char and char:FindFirstChildOfClass("Humanoid")
local cam = Svc.Workspace.CurrentCamera
if cam and hum then
SpectatingPlayer = targetPlr
cam.CameraSubject = hum
safeNotify("KRESTIK SPECTATE", "\u{41D}\u{430}\u{431}\u{43B}\u{44E}\u{434}\u{435}\u{43D}\u{438}\u{435} \u{437}\u{430} " .. targetPlr.DisplayName .. " (\u{43D}\u{430}\u{436}\u{43C}\u{438} \u{435}\u{449}\u{451} \u{440}\u{430}\u{437} \u{434}\u{43B}\u{44F} \u{432}\u{43E}\u{437}\u{432}\u{440}\u{430}\u{442}\u{430})", 3)
end
end
local function isFiniteWorldVec(v)
return typeof(v) == "Vector3"
and v.X == v.X and v.Y == v.Y and v.Z == v.Z
and math.abs(v.X) < 1e6 and math.abs(v.Y) < 1e6 and math.abs(v.Z) < 1e6
end
local function resolvePlayerWorldPosition(player, myOriginPos)
if not player or not SafeRef.isPlayerInGame(player) then
LastKnownPlayerPositions[player] = nil
return nil, nil, nil, false, 0
end
local now = tick()
local char = getCharacter(player)
if char then
if not isCharacterAlive(char) then
LastKnownPlayerPositions[player] = nil
return nil, nil, nil, false, 0
end
local root = char:FindFirstChild("HumanoidRootPart")
or char.PrimaryPart
or char:FindFirstChild("Head")
or char:FindFirstChild("UpperTorso")
or char:FindFirstChild("Torso")
or char:FindFirstChildWhichIsA("BasePart")
if root and SafeRef.isInWorkspace(root) and isFiniteWorldVec(root.Position) then
local rec = LastKnownPlayerPositions[player]
if not rec then
LastKnownPlayerPositions[player] = { pos = root.Position, t = now, attrPos = nil, attrT = 0 }
else
rec.pos = root.Position
rec.t = now
end
return root.Position, char, root, false, 0
end
end
local direct = player.Character
if direct and direct.Parent then
local dHum = direct:FindFirstChildOfClass("Humanoid")
if dHum and SafeRef.isDead(dHum) then
LastKnownPlayerPositions[player] = nil
return nil, nil, nil, false, 0
end
end
if Config.ESPStreamBypass then
local attrPos = player:GetAttribute("Position") or player:GetAttribute("LastPosition") or player:GetAttribute("Pos")
if isFiniteWorldVec(attrPos) and attrPos.Magnitude > 3 then
local rec = LastKnownPlayerPositions[player]
if not rec then
rec = { pos = attrPos, t = now, attrPos = attrPos, attrT = now }
LastKnownPlayerPositions[player] = rec
elseif not rec.attrPos or (attrPos - rec.attrPos).Magnitude > 0.25 then
rec.attrPos = attrPos
rec.attrT = now
rec.pos = attrPos
rec.t = now
end
local attrAge = now - (rec.attrT or now)
local nearEmpty = (myOriginPos ~= nil and (attrPos - myOriginPos).Magnitude < 220)
if attrAge <= 6.0 and not nearEmpty then
return attrPos, nil, nil, true, attrAge
end
end
local rec = LastKnownPlayerPositions[player]
if rec and isFiniteWorldVec(rec.pos) then
local age = now - (rec.t or 0)
local nearEmpty = (myOriginPos ~= nil and (rec.pos - myOriginPos).Magnitude < 220)
if age <= 6.0 and not nearEmpty then
return rec.pos, nil, nil, true, age
else
LastKnownPlayerPositions[player] = nil
end
end
else
LastKnownPlayerPositions[player] = nil
end
return nil, nil, nil, false, 0
end
local function hidePlayerESPEntry(entry)
if not entry then return end
entry.isVisibleNow = false
entry.isStreamedOut = false
entry.lastSeenTick = 0
if entry.hl then
if entry.hl.Enabled then entry.hl.Enabled = false end
if entry.hl.Adornee ~= nil then entry.hl.Adornee = nil end
end
if entry.bb then
if entry.bb.Enabled then entry.bb.Enabled = false end
if entry.streamAnchor and entry.bb.Adornee ~= entry.streamAnchor then
entry.bb.Adornee = entry.streamAnchor
end
end
if entry.box then
if entry.box.Visible then entry.box.Visible = false end
if entry.box.Adornee ~= nil then entry.box.Adornee = nil end
end
if entry.box2D and entry.box2D.Visible then entry.box2D.Visible = false end
if entry.line and entry.line.Visible then entry.line.Visible = false end
if entry.skelLine1 and entry.skelLine1.Visible then entry.skelLine1.Visible = false end
if entry.skelLine2 and entry.skelLine2.Visible then entry.skelLine2.Visible = false end
end
local function destroyPlayerESP(player)
CharacterCacheMap[player] = nil
CharacterScanTickMap[player] = nil
PlayerRoleCache[player] = nil
LastKnownPlayerPositions[player] = nil
local entry = PlayerESPRegistry[player]
if entry then
if entry.diedConn then
pcall(function() entry.diedConn:Disconnect() end)
entry.diedConn = nil
end
if entry.conns then
for _, c in ipairs(entry.conns) do
pcall(function() c:Disconnect() end)
end
table.clear(entry.conns)
end
pcall(function()
if entry.hl then entry.hl:Destroy() end
if entry.bb then entry.bb:Destroy() end
if entry.box then entry.box:Destroy() end
if entry.box2D then entry.box2D:Destroy() end
if entry.line then entry.line:Destroy() end
if entry.skelLine1 then entry.skelLine1:Destroy() end
if entry.skelLine2 then entry.skelLine2:Destroy() end
if entry.streamAnchor then entry.streamAnchor:Destroy() end
end)
PlayerESPRegistry[player] = nil
end
end
local function ensurePlayerESP(player)
if not player or SafeRef.isLocalPlayer(player) or not SafeRef.isPlayerInGame(player) then return nil end
local existing = PlayerESPRegistry[player]
if existing and existing.bb and existing.bb.Parent then
return existing
end
destroyPlayerESP(player)
local streamAnchor = markStealthInstance(Instance.new("Part"))
streamAnchor.Name = generateNativeStealthName("StreamBeacon_")
streamAnchor.Size = Vector3.new(1, 1, 1)
streamAnchor.Anchored = true
streamAnchor.CanCollide = false
streamAnchor.CanQuery = false
streamAnchor.CanTouch = false
streamAnchor.Transparency = 1
streamAnchor.Parent = EspContainer
local hl = Instance.new("Highlight")
hl.Name = "PlayerESP_HL"
hl.FillColor = Config.ThemeColor
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.5
hl.OutlineTransparency = 0.1
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Enabled = false
hl.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "PlayerESP_Tag"
bb.Adornee = streamAnchor
bb.Size = UDim2.new(0, 200, 0, 42)
bb.StudsOffset = Vector3.new(0, 3.0, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = math.huge
bb.Enabled = false
bb.Parent = EspContainer
local label = Instance.new("TextLabel", bb)
label.Name = "Label"
label.Size = UDim2.new(1, 0, 1, 0)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.Font = Enum.Font.GothamBold
label.TextSize = 10
label.TextStrokeTransparency = 0.15
label.TextStrokeColor3 = Color3.fromRGB(12, 12, 16)
label.RichText = true
local box = Instance.new("SelectionBox")
box.Name = "PlayerESP_Box"
box.Color3 = Config.ThemeColor
box.LineThickness = 0.04
box.SurfaceTransparency = 0.88
box.SurfaceColor3 = Config.ThemeColor
box.Visible = false
box.Parent = EspContainer
local terrainObj = Svc.Workspace and (Svc.Workspace.Terrain or Svc.Workspace:FindFirstChildOfClass("Terrain"))
local line = Instance.new("LineHandleAdornment")
line.Name = "PlayerESP_Line"
line.Adornee = terrainObj
line.Color3 = Config.ThemeColor
line.Thickness = 1.2
line.AlwaysOnTop = true
line.Visible = false
line.Parent = EspContainer
local skelLine1 = Instance.new("LineHandleAdornment")
skelLine1.Name = "PlayerESP_Skel1"
skelLine1.Adornee = terrainObj
skelLine1.Color3 = Color3.fromRGB(255, 255, 255)
skelLine1.Thickness = 1.6
skelLine1.AlwaysOnTop = true
skelLine1.Visible = false
skelLine1.Parent = EspContainer
local skelLine2 = Instance.new("LineHandleAdornment")
skelLine2.Name = "PlayerESP_Skel2"
skelLine2.Adornee = terrainObj
skelLine2.Color3 = Color3.fromRGB(255, 255, 255)
skelLine2.Thickness = 1.6
skelLine2.AlwaysOnTop = true
skelLine2.Visible = false
skelLine2.Parent = EspContainer
local box2D = Instance.new("Frame")
box2D.Name = "PlayerESP_2DBox"
box2D.BackgroundTransparency = 1
box2D.BorderSizePixel = 0
box2D.Visible = false
box2D.ZIndex = 12
box2D.Parent = esp2DLayer
local box2DStroke = Instance.new("UIStroke", box2D)
box2DStroke.Color = Config.ThemeColor
box2DStroke.Thickness = 1.3
box2DStroke.Transparency = 0.15
local hpBarBg = Instance.new("Frame", box2D)
hpBarBg.Name = "HPBg"
hpBarBg.Size = UDim2.new(0, 3, 1, 0)
hpBarBg.Position = UDim2.new(0, -6, 0, 0)
hpBarBg.BackgroundColor3 = Color3.fromRGB(15, 18, 24)
hpBarBg.BorderSizePixel = 0
hpBarBg.ZIndex = 13
local hpBarFill = Instance.new("Frame", hpBarBg)
hpBarFill.Name = "HPFill"
hpBarFill.AnchorPoint = Vector2.new(0, 1)
hpBarFill.Position = UDim2.new(0, 0, 1, 0)
hpBarFill.Size = UDim2.new(1, 0, 1, 0)
hpBarFill.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
hpBarFill.BorderSizePixel = 0
hpBarFill.ZIndex = 14
local entry = {
player = player,
char = nil,
root = nil,
head = nil,
hum = nil,
cachedRig = nil,
diedConn = nil,
conns = {},
streamAnchor = streamAnchor,
hl = hl,
bb = bb,
label = label,
box = box,
box2D = box2D,
box2DStroke = box2DStroke,
hpBarFill = hpBarFill,
line = line,
skelLine1 = skelLine1,
skelLine2 = skelLine2,
lastText = "",
activeDist = math.huge,
activePos = nil,
lastSeenTick = 0,
isStreamedOut = false,
isVisibleNow = false
}
table.insert(entry.conns, player.CharacterRemoving:Connect(function()
CharacterCacheMap[player] = nil
CharacterScanTickMap[player] = nil
PlayerRoleCache[player] = nil
LastKnownPlayerPositions[player] = nil
if entry.diedConn then
pcall(function() entry.diedConn:Disconnect() end)
entry.diedConn = nil
end
entry.char = nil
entry.root = nil
entry.head = nil
entry.hum = nil
entry.torso = nil
entry.lArm = nil
entry.rArm = nil
entry.cachedRig = nil
entry.activePos = nil
hidePlayerESPEntry(entry)
end))
table.insert(entry.conns, player.CharacterAdded:Connect(function()
CharacterCacheMap[player] = nil
CharacterScanTickMap[player] = nil
PlayerRoleCache[player] = nil
LastKnownPlayerPositions[player] = nil
if entry.diedConn then
pcall(function() entry.diedConn:Disconnect() end)
entry.diedConn = nil
end
entry.cachedRig = nil
entry.char = nil
entry.root = nil
entry.activePos = nil
hidePlayerESPEntry(entry)
end))
PlayerESPRegistry[player] = entry
return entry
end
do (function() for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
ensurePlayerESP(p)
end
end end)() end
table.insert(connections, Svc.Players.PlayerAdded:Connect(function(p)
if not SafeRef.isLocalPlayer(p) then
ensurePlayerESP(p)
end
end))
table.insert(connections, Svc.Players.PlayerRemoving:Connect(function(p)
if SpectatingPlayer == p then
stopSpectatingPlayer()
end
destroyPlayerESP(p)
end))
table.insert(threads, task.spawn(function()
local streamIdx = 1
while running do
task.wait(3.5)
if Config.ESPStreamBypass and (Config.ESPOn or Config.ESPTagsOn or Config.ESPTracers) and LocalPlayer.RequestStreamAroundAsync then
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart)
local allPlrs = Svc.Players:GetPlayers()
if myRoot and #allPlrs > 1 then
streamIdx = (streamIdx % #allPlrs) + 1
local targetP = allPlrs[streamIdx]
if targetP and not SafeRef.isLocalPlayer(targetP) and SafeRef.isPlayerInGame(targetP) and not targetP.Character then
local rec = LastKnownPlayerPositions[targetP]
local knownPos = rec and rec.pos
if knownPos and (tick() - (rec.t or 0)) <= 12 and (knownPos - myRoot.Position).Magnitude > 1800 then
pcall(function()
LocalPlayer:RequestStreamAroundAsync(knownPos)
end)
end
end
end
end
end
end))
table.insert(threads, task.spawn(function()
local visibleCandidates = {}
local wasAnyESPEnabled = false
local lastLightTick = 0
while running do
local anyESPEnabled = Config.ESPOn or Config.ESPTagsOn or Config.ESPBoxesOn or Config.ESPTracers or Config.ESPSkeletonOn
if not anyESPEnabled and not Config.ESPPlayersHUD and not Config.Fullbright and not Config.WorldVisualsOn then
if wasAnyESPEnabled then
wasAnyESPEnabled = false
for _, entry in pairs(PlayerESPRegistry) do
hidePlayerESPEntry(entry)
end
end
task.wait(0.35)
continue
end
task.wait(0.08)
pcall(function()
if (Config.Fullbright or Config.WorldVisualsOn) and (tick() - lastLightTick) >= 0.40 then
lastLightTick = tick()
pcall(function()
if Config.Fullbright then
Svc.Lighting.Brightness = 2
Svc.Lighting.ClockTime = 14
Svc.Lighting.FogEnd = 100000
Svc.Lighting.GlobalShadows = false
Svc.Lighting.Ambient = Color3.fromRGB(190, 195, 210)
end
if Config.WorldVisualsOn then
Svc.Lighting.ClockTime = Config.WorldTime or 14
if Config.NoFogBlur then
Svc.Lighting.FogEnd = 100000
for _, eff in ipairs(Svc.Lighting:GetChildren()) do
if eff:IsA("Atmosphere") then
eff.Density = 0
elseif eff:IsA("BlurEffect") or eff:IsA("DepthOfFieldEffect") then
eff.Enabled = false
end
end
end
local amb = Config.WorldAmbient
if amb == "Crimson Night" then
Svc.Lighting.Ambient = Color3.fromRGB(165, 55, 70)
Svc.Lighting.OutdoorAmbient = Color3.fromRGB(120, 40, 55)
elseif amb == "Cyber Cyan" then
Svc.Lighting.Ambient = Color3.fromRGB(55, 155, 195)
Svc.Lighting.OutdoorAmbient = Color3.fromRGB(45, 120, 165)
elseif amb == "Bright Day" then
Svc.Lighting.Brightness = 2.4
Svc.Lighting.Ambient = Color3.fromRGB(205, 210, 220)
end
end
end)
end
if not anyESPEnabled then
if wasAnyESPEnabled then
wasAnyESPEnabled = false
for _, entry in pairs(PlayerESPRegistry) do
hidePlayerESPEntry(entry)
end
end
else
wasAnyESPEnabled = true
local myChar = getCharacter(LocalPlayer) or LocalPlayer.Character
local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart or myChar:FindFirstChild("Head"))
local activeCam = Svc.Workspace.CurrentCamera
local myOriginPos = (myRoot and SafeRef.isInWorkspace(myRoot) and myRoot.Position) or (activeCam and activeCam.CFrame.Position)
local activePlayersSet = {}
local nowTick = tick()
table.clear(visibleCandidates)
for _, player in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(player) and SafeRef.isPlayerInGame(player) then
activePlayersSet[player] = true
local entry = PlayerESPRegistry[player] or ensurePlayerESP(player)
if entry then
local worldPos, char, root, isStreamedOut, ghostAge = resolvePlayerWorldPosition(player, myOriginPos)
if not myOriginPos or not worldPos then
hidePlayerESPEntry(entry)
else
local dist = (worldPos - myOriginPos).Magnitude
local groupLabel, espColor, espHex, isTeam = detectPlayerRoleAndTeam(player, char)
local skip = (Config.ESPTeamCheck and isTeam) or (dist > Config.ESPDistanceLimit)
if skip then
hidePlayerESPEntry(entry)
else
entry.isVisibleNow = true
entry.isStreamedOut = isStreamedOut
entry.lastSeenTick = isStreamedOut and (nowTick - (ghostAge or 0)) or nowTick
entry.char = char
entry.root = root
entry.activeDist = dist
entry.activePos = worldPos
entry.activeColor = espColor
if char and char.Parent then
if entry.cachedRig ~= char then
if entry.diedConn then
pcall(function() entry.diedConn:Disconnect() end)
entry.diedConn = nil
end
entry.cachedRig = char
entry.head = char:FindFirstChild("Head")
entry.hum = char:FindFirstChildOfClass("Humanoid")
entry.torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
entry.lArm = char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm")
entry.rArm = char:FindFirstChild("RightUpperArm") or char:FindFirstChild("Right Arm")
if entry.hum then
entry.diedConn = entry.hum.Died:Connect(function()
CharacterCacheMap[player] = nil
PlayerRoleCache[player] = nil
LastKnownPlayerPositions[player] = nil
hidePlayerESPEntry(entry)
end)
end
else
if not entry.head or not entry.head.Parent then entry.head = char:FindFirstChild("Head") end
if not entry.hum or not entry.hum.Parent then entry.hum = char:FindFirstChildOfClass("Humanoid") end
end
else
if entry.diedConn then
pcall(function() entry.diedConn:Disconnect() end)
entry.diedConn = nil
end
entry.cachedRig = nil
entry.head = nil
entry.hum = nil
entry.torso = nil
entry.lArm = nil
entry.rArm = nil
end
table.insert(visibleCandidates, {
entry = entry,
dist = dist,
char = char,
root = root,
isStreamedOut = isStreamedOut,
ghostAge = ghostAge or 0,
espColor = espColor,
espHex = espHex,
groupLabel = groupLabel,
isTeam = isTeam
})
end
end
end
end
end
for plr, _ in pairs(PlayerESPRegistry) do
if not activePlayersSet[plr] and not SafeRef.isPlayerInGame(plr) then
destroyPlayerESP(plr)
end
end
table.sort(visibleCandidates, function(a, b)
return a.dist < b.dist
end)
local highlightBudgetUsed = 0
local MAX_GPU_HIGHLIGHTS = Config.NPCESPOn and 12 or 24
for _, item in ipairs(visibleCandidates) do
local entry = item.entry
local char = item.char
local root = item.root
local espColor = item.espColor
if not item.isStreamedOut and char and root and root.Parent and SafeRef.isInWorkspace(char) then
local head = (entry.head and entry.head.Parent) and entry.head or root
if entry.bb.Adornee ~= head then
entry.bb.Adornee = head
end
else
entry.streamAnchor.Position = item.entry.activePos
if entry.bb.Adornee ~= entry.streamAnchor then
entry.bb.Adornee = entry.streamAnchor
end
end
if Config.ESPOn and not item.isStreamedOut and char and char.Parent and highlightBudgetUsed < MAX_GPU_HIGHLIGHTS then
highlightBudgetUsed = highlightBudgetUsed + 1
if entry.hl.Adornee ~= char then
entry.hl.Adornee = char
end
if not entry.hl.Enabled then entry.hl.Enabled = true end
if entry.hl.FillColor ~= espColor then
entry.hl.FillColor = espColor
end
local targetFillTransp = Config.ESPChams and 0.14 or 0.55
if entry.hl.FillTransparency ~= targetFillTransp then
entry.hl.FillTransparency = targetFillTransp
entry.hl.OutlineTransparency = Config.ESPChams and 0.35 or 0.1
end
elseif entry.hl.Enabled then
entry.hl.Enabled = false
if entry.hl.Adornee ~= nil then entry.hl.Adornee = nil end
end
if Config.ESPBoxesOn and not item.isStreamedOut and char and char.Parent and highlightBudgetUsed <= MAX_GPU_HIGHLIGHTS then
if entry.box.Adornee ~= char then
entry.box.Adornee = char
end
if not entry.box.Visible then entry.box.Visible = true end
if entry.box.Color3 ~= espColor then
entry.box.Color3 = espColor
entry.box.SurfaceColor3 = espColor
end
elseif entry.box.Visible then
entry.box.Visible = false
if entry.box.Adornee ~= nil then entry.box.Adornee = nil end
end
if entry.bb.Enabled ~= Config.ESPTagsOn then
entry.bb.Enabled = Config.ESPTagsOn
end
if Config.ESPTagsOn then
local hpText = ""
local hum = entry.hum
if Config.ESPShowHP and not item.isStreamedOut and hum and hum.MaxHealth > 0 then
local hp = math.max(0, math.floor(hum.Health))
local hpRatio = math.clamp(hp / hum.MaxHealth, 0, 1)
local hpHex = hpRatio > 0.6 and "#4ADE80" or (hpRatio > 0.3 and "#FBBF24" or "#F87171")
hpText = string.format(" <font color='%s'>[%d HP]</font>", hpHex, hp)
end
local weaponText = ""
if Config.ESPWeaponOn and not item.isStreamedOut and char then
local tool = char:FindFirstChildOfClass("Tool")
if tool then
weaponText = string.format("\n<font color='#38BDF8'>\u{1F52B} %s</font>", tool.Name)
end
end
local streamTag = item.isStreamedOut and string.format(" <font color='#FBBF24'>[LAST %.0fs]</font>", item.ghostAge) or ""
local nameHex = item.espHex or (item.isTeam and "#86EFAC" or "#67E8F9")
local teamHeader = ""
if Config.ESPShowTeamRole and item.groupLabel and item.groupLabel ~= "" then
teamHeader = string.format("<font color='%s'><b>[%s]</b></font>\n", nameHex, item.groupLabel)
end
local newText = string.format("%s<font color='%s'>%s</font> [%dm]%s%s%s", teamHeader, nameHex, entry.player.DisplayName, math.floor(item.dist), hpText, streamTag, weaponText)
if entry.lastText ~= newText then
entry.lastText = newText
entry.label.Text = newText
end
end
end
end
if Config.ESPPlayersHUD and (tick() - lastESPHudTick) >= 0.22 then
lastESPHudTick = tick()
if not espPlayersHUD.Visible then
espPlayersHUD.Visible = true
end
local hudChar = getCharacter(LocalPlayer) or LocalPlayer.Character
local hudRoot = hudChar and (hudChar:FindFirstChild("HumanoidRootPart") or hudChar.PrimaryPart or hudChar:FindFirstChild("Head"))
local hudCam = Svc.Workspace.CurrentCamera
local hudOriginPos = (hudRoot and SafeRef.isInWorkspace(hudRoot) and hudRoot.Position) or (hudCam and hudCam.CFrame.Position)
local rowsData = {}
for _, player in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(player) and SafeRef.isPlayerInGame(player) then
local isTeam = SafeRef.isSameTeam(player)
if not (Config.ESPTeamCheck and isTeam) then
local wPos, char = resolvePlayerWorldPosition(player, hudOriginPos)
local hum = char and char:FindFirstChildOfClass("Humanoid")
local dist = (hudOriginPos and wPos) and math.floor((wPos - hudOriginPos).Magnitude) or 999999
if dist <= Config.ESPDistanceLimit or not wPos then
local grpLabel, _, grpHex = detectPlayerRoleAndTeam(player, char)
local hp = (hum and hum.Health) and math.max(0, math.floor(hum.Health)) or 0
local maxHp = (hum and hum.MaxHealth and hum.MaxHealth > 0) and math.floor(hum.MaxHealth) or 100
table.insert(rowsData, {
player = player,
name = player.DisplayName,
dist = dist,
hasPos = (hudOriginPos ~= nil and wPos ~= nil),
hp = hp,
maxHp = maxHp,
isTeam = isTeam,
groupLabel = grpLabel,
groupHex = grpHex
})
end
end
end
end
table.sort(rowsData, function(a, b)
if a.dist ~= b.dist then
return a.dist < b.dist
end
return a.name < b.name
end)
local shownCount = math.min(#rowsData, 50)
local newHudTitle = string.format("ESP \u{420}\u{410}\u{414}\u{410}\u{420} \u{418}\u{413}\u{420}\u{41E}\u{41A}\u{41E}\u{412} (%d/50) \u{2022} \u{41A}\u{43B}\u{438}\u{43A}=\u{421}\u{43B}\u{435}\u{436}\u{43A}\u{430}", shownCount)
if lastESPHudTitle ~= newHudTitle then
lastESPHudTitle = newHudTitle
UI.espHUDTitle.Text = newHudTitle
end
for i = 1, 50 do
local slot = ESPHudRows[i]
local item = rowsData[i]
if item then
slot.boundPlayer = item.player
if not slot.clickBound then
slot.clickBound = true
slot.frame.InputBegan:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 and slot.boundPlayer then
playClickSound()
toggleSpectatePlayer(slot.boundPlayer)
end
end)
end
local isSpec = (SpectatingPlayer == item.player)
local nameCol = isSpec and "#FBBF24" or (item.groupHex or (item.isTeam and "#86EFAC" or "#67E8F9"))
local specBadge = isSpec and "\u{1F441} " or ""
local teamTag = (Config.ESPShowTeamRole and item.groupLabel) and string.format("<font color='%s'>[%s]</font> ", nameCol, item.groupLabel) or ""
local hpRatio = math.clamp(item.hp / math.max(1, item.maxHp), 0, 1)
local hpCol = (item.hp <= 0) and "#9CA3AF" or (hpRatio > 0.6 and "#4ADE80" or (hpRatio > 0.3 and "#FBBF24" or "#F87171"))
local distStr = item.hasPos and (tostring(item.dist) .. "m") or "?"
local hpStr = (item.hp > 0) and string.format("%d HP", item.hp) or "DEAD"
local rowTxt = string.format(
"<font color='#9CA3AF'>%02d.</font> %s%s<font color='%s'><b>%s</b></font> <font color='#38BDF8'>[%s]</font> <font color='%s'>[%s]</font>",
i, specBadge, teamTag, nameCol, item.name, distStr, hpCol, hpStr
)
if slot.lastText ~= rowTxt then
slot.lastText = rowTxt
slot.label.Text = rowTxt
end
if not slot.frame.Visible then
slot.frame.Visible = true
end
else
slot.boundPlayer = nil
if slot.frame.Visible then
slot.frame.Visible = false
end
end
end
elseif not Config.ESPPlayersHUD and espPlayersHUD.Visible then
espPlayersHUD.Visible = false
end
end)
end
end))
do (function()
local chContainer = Instance.new("Frame", gui)
chContainer.Name = "KrestikCrosshair"
chContainer.AnchorPoint = Vector2.new(0.5, 0.5)
chContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
chContainer.Size = UDim2.new(0, 40, 0, 40)
chContainer.BackgroundTransparency = 1
chContainer.Visible = false
chContainer.ZIndex = 45
local chDot = Instance.new("Frame", chContainer)
chDot.AnchorPoint = Vector2.new(0.5, 0.5)
chDot.Position = UDim2.new(0.5, 0, 0.5, 0)
chDot.Size = UDim2.new(0, 2, 0, 2)
chDot.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
chDot.BorderSizePixel = 0
local chTop = Instance.new("Frame", chContainer)
chTop.AnchorPoint = Vector2.new(0.5, 1)
chTop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chTop.BorderSizePixel = 0
local chBottom = Instance.new("Frame", chContainer)
chBottom.AnchorPoint = Vector2.new(0.5, 0)
chBottom.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chBottom.BorderSizePixel = 0
local chLeft = Instance.new("Frame", chContainer)
chLeft.AnchorPoint = Vector2.new(1, 0.5)
chLeft.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chLeft.BorderSizePixel = 0
local chRight = Instance.new("Frame", chContainer)
chRight.AnchorPoint = Vector2.new(0, 0.5)
chRight.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chRight.BorderSizePixel = 0
local lastChSz, lastChGap = -1, -1
local wsEsp = Svc.Workspace
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running then return end
local cam = wsEsp.CurrentCamera
if Config.CameraFOVOn and not Config.FreeCamOn and cam then
local targetFov = Config.CameraFOVValue or 90
if cam.FieldOfView ~= targetFov then
cam.FieldOfView = targetFov
end
end
if chContainer.Visible ~= Config.CrosshairOn then
chContainer.Visible = Config.CrosshairOn
end
local _, myRoot = SafeRef.getLocalRig()
if Config.CrosshairOn then
local sz = Config.CrosshairSize or 8
local gap = Config.CrosshairGap or 4
if Config.CrosshairDynamic and myRoot then
gap = gap + math.min(12, math.floor(myRoot.AssemblyLinearVelocity.Magnitude * 0.25))
end
if sz ~= lastChSz or gap ~= lastChGap then
lastChSz, lastChGap = sz, gap
chTop.Size = UDim2.fromOffset(2, sz)
chTop.Position = UDim2.new(0.5, 0, 0.5, -gap)
chBottom.Size = UDim2.fromOffset(2, sz)
chBottom.Position = UDim2.new(0.5, 0, 0.5, gap)
chLeft.Size = UDim2.fromOffset(sz, 2)
chLeft.Position = UDim2.new(0.5, -gap, 0.5, 0)
chRight.Size = UDim2.fromOffset(sz, 2)
chRight.Position = UDim2.new(0.5, gap, 0.5, 0)
end
end
local show2DBoxes = Config.ESPOn or Config.ESPBoxesOn
if not show2DBoxes and not Config.ESPTracers and not Config.ESPSkeletonOn then
if esp2DLayer.Visible then
esp2DLayer.Visible = false
for _, entry in pairs(PlayerESPRegistry) do
if entry.box2D and entry.box2D.Visible then entry.box2D.Visible = false end
if entry.line.Visible then entry.line.Visible = false end
if entry.skelLine1.Visible then entry.skelLine1.Visible = false end
if entry.skelLine2.Visible then entry.skelLine2.Visible = false end
end
end
return
end
if not esp2DLayer.Visible then
esp2DLayer.Visible = true
end
pcall(function()
local camCF = cam and cam.CFrame
local camPos = camCF and camCF.Position
local camLook = camCF and camCF.LookVector
if myRoot and not myRoot.Parent then myRoot = nil end
local refPos = (myRoot and myRoot.Position) or camPos
local nowFrame = tick()
for plr, entry in pairs(PlayerESPRegistry) do
if not SafeRef.isPlayerInGame(plr) then
hidePlayerESPEntry(entry)
continue
end
if entry.isVisibleNow then
local tPos = nil
local liveCharValid = false
if not entry.isStreamedOut then
local ch = entry.char
local rt = entry.root
local hm = entry.hum
if ch and SafeRef.isInWorkspace(ch)
and rt and SafeRef.isInWorkspace(rt)
and not (hm and hm.Parent and SafeRef.isDead(hm)) then
local pos = rt.Position
if refPos and (pos - refPos).Magnitude > Config.ESPDistanceLimit then
hidePlayerESPEntry(entry)
continue
end
tPos = pos
liveCharValid = true
else
hidePlayerESPEntry(entry)
continue
end
elseif Config.ESPStreamBypass and entry.activePos and (nowFrame - (entry.lastSeenTick or 0)) <= 6.0 then
local gDist = refPos and (entry.activePos - refPos).Magnitude or 9999
if gDist >= 220 and gDist <= Config.ESPDistanceLimit then
tPos = entry.activePos
else
LastKnownPlayerPositions[plr] = nil
hidePlayerESPEntry(entry)
continue
end
else
hidePlayerESPEntry(entry)
continue
end
local activeCol = entry.activeColor or Config.ThemeColor
if show2DBoxes and liveCharValid and cam and camPos and camLook and camLook:Dot(tPos - camPos) > 0 then
local headP = entry.head
local topWorld = (headP and headP.Parent) and (headP.Position + Vector3.new(0, 0.85, 0)) or (tPos + Vector3.new(0, 2.7, 0))
local botWorld = tPos - Vector3.new(0, 3.0, 0)
local topSP, topOn = cam:WorldToViewportPoint(topWorld)
local botSP, botOn = cam:WorldToViewportPoint(botWorld)
if (topOn or botOn) and topSP.Z > 0 and botSP.Z > 0 then
local h = math.max(14, math.floor(math.abs(botSP.Y - topSP.Y) + 0.5))
local w = math.max(9, math.floor(h * 0.56 + 0.5))
local bx = math.floor((topSP.X + botSP.X) * 0.5 - w * 0.5 + 0.5)
local by = math.floor(math.min(topSP.Y, botSP.Y) + 0.5)
if entry.lastBX ~= bx or entry.lastBY ~= by then
entry.lastBX, entry.lastBY = bx, by
entry.box2D.Position = UDim2.fromOffset(bx, by)
end
if entry.lastBW ~= w or entry.lastBH ~= h then
entry.lastBW, entry.lastBH = w, h
entry.box2D.Size = UDim2.fromOffset(w, h)
end
if entry.box2DStroke.Color ~= activeCol then
entry.box2DStroke.Color = activeCol
end
local hum = entry.hum
if hum and hum.Parent and hum.MaxHealth > 0 then
local ratio = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
local pct = math.floor(ratio * 100 + 0.5)
if entry.lastHpPct ~= pct then
entry.lastHpPct = pct
entry.hpBarFill.Size = UDim2.new(1, 0, ratio, 0)
entry.hpBarFill.BackgroundColor3 = ratio > 0.6 and Color3.fromRGB(74, 222, 128) or (ratio > 0.3 and Color3.fromRGB(251, 191, 36) or Color3.fromRGB(248, 113, 113))
end
elseif entry.lastHpPct ~= 100 then
entry.lastHpPct = 100
entry.hpBarFill.Size = UDim2.new(1, 0, 1, 0)
end
if not entry.box2D.Visible then entry.box2D.Visible = true end
elseif entry.box2D.Visible then
entry.box2D.Visible = false
end
elseif entry.box2D and entry.box2D.Visible then
entry.box2D.Visible = false
end
if Config.ESPTracers and refPos and entry.line.Adornee then
local originP = refPos - Vector3.new(0, 2.5, 0)
local tLen = (tPos - originP).Magnitude
if tLen > 0.05 then
if not entry.line.Visible then entry.line.Visible = true end
if entry.line.Color3 ~= activeCol then
entry.line.Color3 = activeCol
end
entry.line.Length = tLen
entry.line.CFrame = CFrame.lookAt(originP, tPos)
elseif entry.line.Visible then
entry.line.Visible = false
end
elseif entry.line.Visible then
entry.line.Visible = false
end
if Config.ESPSkeletonOn and liveCharValid and entry.head and entry.head.Parent and entry.torso and entry.torso.Parent then
if not entry.skelLine1.Visible then entry.skelLine1.Visible = true end
if entry.skelLine1.Color3 ~= activeCol then entry.skelLine1.Color3 = activeCol end
local sLen1 = (entry.torso.Position - entry.head.Position).Magnitude
if sLen1 > 0.01 then
entry.skelLine1.Length = sLen1
entry.skelLine1.CFrame = CFrame.lookAt(entry.head.Position, entry.torso.Position)
else
entry.skelLine1.Visible = false
end
if entry.lArm and entry.lArm.Parent and entry.rArm and entry.rArm.Parent then
local sLen2 = (entry.rArm.Position - entry.lArm.Position).Magnitude
if sLen2 > 0.01 then
if not entry.skelLine2.Visible then entry.skelLine2.Visible = true end
if entry.skelLine2.Color3 ~= activeCol then entry.skelLine2.Color3 = activeCol end
entry.skelLine2.Length = sLen2
entry.skelLine2.CFrame = CFrame.lookAt(entry.lArm.Position, entry.rArm.Position)
elseif entry.skelLine2.Visible then
entry.skelLine2.Visible = false
end
elseif entry.skelLine2.Visible then
entry.skelLine2.Visible = false
end
else
if entry.skelLine1.Visible then entry.skelLine1.Visible = false end
if entry.skelLine2.Visible then entry.skelLine2.Visible = false end
end
else
if entry.box2D and entry.box2D.Visible then entry.box2D.Visible = false end
if entry.line.Visible then entry.line.Visible = false end
if entry.skelLine1.Visible then entry.skelLine1.Visible = false end
if entry.skelLine2.Visible then entry.skelLine2.Visible = false end
end
end
end)
end))
end)() end
do (function()
local DiscoveredNPCs = {}
local NPCVisuals = {}
local playerCharSet = {}
local lastPlayerSetTick = 0
local isScanningNPCs = false
local lastFullNPCScanTick = 0
local cachedWorkspaceOtherHL = 0
local npc2DLayer = markStealthInstance(Instance.new("Frame"))
npc2DLayer.Name = generateNativeStealthName("NpcOverlay_")
npc2DLayer.Size = UDim2.new(1, 0, 1, 0)
npc2DLayer.Position = UDim2.new(0, 0, 0, 0)
npc2DLayer.BackgroundTransparency = 1
npc2DLayer.BorderSizePixel = 0
npc2DLayer.Active = false
npc2DLayer.Visible = false
npc2DLayer.ZIndex = 0
npc2DLayer.Parent = gui
local NPC_COLOR = Color3.fromRGB(255, 130, 45)
local NPC_OUTLINE = Color3.fromRGB(255, 255, 255)
local STROKE_COL = Color3.fromRGB(10, 10, 14)
local npcBoxPool = {}
local MAX_2D_BOXES = 120
local function getPooledNpcBox(idx)
local entry = npcBoxPool[idx]
if entry and entry.frame and entry.frame.Parent then
return entry
end
local fr = Instance.new("Frame")
fr.Name = "NPCBox_" .. idx
fr.BackgroundColor3 = NPC_COLOR
fr.BackgroundTransparency = 0.86
fr.BorderSizePixel = 0
fr.Active = false
fr.Visible = false
fr.ZIndex = 0
fr.Parent = npc2DLayer
local st = Instance.new("UIStroke", fr)
st.Color = NPC_COLOR
st.Thickness = 1.3
st.Transparency = 0.1
entry = { frame = fr, stroke = st, bx = -1, by = -1, bw = -1, bh = -1 }
npcBoxPool[idx] = entry
return entry
end
local function hideAllPooledNpcBoxes(fromIdx)
local startIdx = fromIdx or 1
for i = startIdx, #npcBoxPool do
local entry = npcBoxPool[i]
if entry and entry.frame and entry.frame.Visible then
entry.frame.Visible = false
end
end
end
local GENERIC_MODEL_NAMES = {
["rig"] = true, ["model"] = true, ["character"] = true,
["body"] = true, ["humanoid"] = true, ["npc"] = true, ["dummy"] = true
}
local PRIORITY_NPC_FOLDERS = {
"NPCs", "NPC", "Enemies", "Enemy", "Mobs", "Mob", "Zombies", "Zombie",
"Bots", "Bot", "Entities", "Monsters", "Bandits", "Guards", "Bosses", "Boss",
"Dummies", "Dummy", "Rigs", "Living", "Units", "Waves", "AI", "Targets",
"Creeps", "Scavs", "Raiders", "Hostiles", "Civilians", "Citizens",
"QuestNPCs", "Shops", "Vendors", "Trainers", "Critters", "Animals"
}
local function rebuildPlayerCharSet()
local now = os.clock()
if (now - lastPlayerSetTick) < 0.2 then return end
lastPlayerSetTick = now
table.clear(playerCharSet)
if LocalPlayer then
if LocalPlayer.Character then playerCharSet[LocalPlayer.Character] = true end
end
if SafeRef.fastChar then playerCharSet[SafeRef.fastChar] = true end
for _, p in ipairs(Svc.Players:GetPlayers()) do
if p.Character then playerCharSet[p.Character] = true end
local ch = CharacterCacheMap[p]
if ch then playerCharSet[ch] = true end
end
end
local function isPlayerModelFast(model)
if playerCharSet[model] then return true end
local okPlr, plr = pcall(function() return Svc.Players:GetPlayerFromCharacter(model) end)
if okPlr and plr ~= nil then
playerCharSet[model] = true
return true
end
return false
end
local function escapeRichText(s)
local cleaned = tostring(s or ""):gsub("[\r\n\t]+", " ")
cleaned = cleaned:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
return cleaned
end
local function getNPCDisplayName(model, hum)
local raw = ""
if hum and hum.Parent then
local okD, dName = pcall(function() return hum.DisplayName end)
if okD and type(dName) == "string" then
local t = dName:gsub("[\r\n\t]+", " "):match("^%s*(.-)%s*$") or ""
if t ~= "" and t:lower() ~= "humanoid" and t:lower() ~= "rig" then
raw = t
end
end
end
if raw == "" and model and model.Parent then
local mName = (model.Name:gsub("[\r\n\t]+", " "):match("^%s*(.-)%s*$")) or ""
if GENERIC_MODEL_NAMES[mName:lower()] and model.Parent:IsA("Model") and not SafeRef.isWorkspace(model.Parent) then
local pName = (model.Parent.Name:gsub("[\r\n\t]+", " "):match("^%s*(.-)%s*$")) or ""
if pName ~= "" and not GENERIC_MODEL_NAMES[pName:lower()] then
mName = pName
end
end
raw = mName
end
if raw == "" then raw = "NPC" end
return escapeRichText(raw)
end
local function isAccessoryOrToolDesc(part, model)
local p = part.Parent
while p and p ~= model do
if p:IsA("Accessory") or p:IsA("Tool") or p:IsA("Hat") then
return true
end
p = p.Parent
end
return false
end
local function findFirstBodyPart(model, hum, names, skipToolAcc)
if not model or not model.Parent then return nil end
for i = 1, #names do
local nm = names[i]
if nm == "@ROOT" then
if hum and hum.Parent then
local okR, hrp = pcall(function() return hum.RootPart end)
if okR and hrp and hrp:IsA("BasePart") and hrp.Parent then return hrp end
end
elseif nm == "@PRIMARY" then
local pp = model.PrimaryPart
if pp and pp:IsA("BasePart") and pp.Parent then return pp end
else
local direct = model:FindFirstChild(nm)
if direct and direct:IsA("BasePart") then return direct end
end
end
for i = 1, #names do
local nm = names[i]
if nm:sub(1, 1) ~= "@" then
local deep = model:FindFirstChild(nm, true)
if deep and deep:IsA("BasePart") and (not skipToolAcc or not isAccessoryOrToolDesc(deep, model)) then
return deep
end
end
end
local firstPart = model:FindFirstChildWhichIsA("BasePart")
if firstPart then return firstPart end
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("BasePart") and (not skipToolAcc or not isAccessoryOrToolDesc(d, model)) then
return d
end
end
return model:FindFirstChildWhichIsA("BasePart", true)
end
local HEAD_ORDER = { "Head", "UpperTorso", "Torso", "Chest", "@ROOT", "HumanoidRootPart", "@PRIMARY" }
local TORSO_ORDER = { "UpperTorso", "Torso", "Chest", "LowerTorso", "@ROOT", "HumanoidRootPart", "Head", "@PRIMARY" }
local ROOT_ORDER = { "@ROOT", "HumanoidRootPart", "UpperTorso", "Torso", "@PRIMARY", "Head" }
local function resolveNPCAimPart(model, hum, prefName)
if prefName == "Torso" then
return findFirstBodyPart(model, hum, TORSO_ORDER, true)
elseif prefName == "HumanoidRootPart" then
return findFirstBodyPart(model, hum, ROOT_ORDER, true)
else
return findFirstBodyPart(model, hum, HEAD_ORDER, true)
end
end
local function resolveNPCAttachPart(model, hum)
return findFirstBodyPart(model, hum, HEAD_ORDER, true)
end
local function findCustomHealthSource(model)
local hpObj, maxHpObj, hpAttr, maxHpAttr = nil, nil, nil, nil
local function scanContainer(cont)
for _, child in ipairs(cont:GetChildren()) do
if child:IsA("NumberValue") or child:IsA("IntValue") then
local nl = child.Name:lower()
if not hpObj and (nl == "health" or nl == "hp" or nl == "currenthealth") then
hpObj = child
elseif not maxHpObj and (nl == "maxhealth" or nl == "maxhp") then
maxHpObj = child
end
end
end
end
scanContainer(model)
if not hpObj then
for _, fName in ipairs({ "Stats", "Values", "Config", "Data", "Attributes" }) do
local sub = model:FindFirstChild(fName)
if sub then
scanContainer(sub)
if hpObj then break end
end
end
end
if not hpObj then
for _, ak in ipairs({ "Health", "HP", "CurrentHealth" }) do
local v = model:GetAttribute(ak)
if type(v) == "number" then
hpAttr = ak
break
end
end
for _, mak in ipairs({ "MaxHealth", "MaxHP" }) do
local mv = model:GetAttribute(mak)
if type(mv) == "number" then
maxHpAttr = mak
break
end
end
end
return hpObj, maxHpObj, hpAttr, maxHpAttr
end
local function buildNPCInfo(model)
if not model or not model.Parent or not model:IsA("Model") then return nil end
if SafeRef.isWorkspace(model) or isStealthInstance(model) then return nil end
if not SafeRef.isInWorkspace(model) then return nil end
local cam = Svc.Workspace.CurrentCamera
if cam and (model == cam or model:IsDescendantOf(cam)) then return nil end
if isPlayerModelFast(model) then return nil end
if model:FindFirstChildOfClass("VehicleSeat") then return nil end
if model:FindFirstAncestorOfClass("Tool") or model:FindFirstAncestorOfClass("Backpack") or model:FindFirstAncestorOfClass("Accessory") then return nil end
local hum = model:FindFirstChildOfClass("Humanoid")
if hum and hum.Parent then
local hasPart = resolveNPCAttachPart(model, hum)
if not hasPart then return nil end
return { hum = hum, hpObj = nil, maxHpObj = nil, hpAttr = nil, maxHpAttr = nil, halfH = 2.6, extTick = 0 }
end
if model:FindFirstChildOfClass("Seat") then return nil end
local hpObj, maxHpObj, hpAttr, maxHpAttr = findCustomHealthSource(model)
if not hpObj and not hpAttr then return nil end
local hasRigShape = model:FindFirstChildOfClass("AnimationController") ~= nil
or (model:FindFirstChild("Head") ~= nil and (
model:FindFirstChild("UpperTorso") ~= nil
or model:FindFirstChild("Torso") ~= nil
or model:FindFirstChild("LowerTorso") ~= nil
or model:FindFirstChild("HumanoidRootPart") ~= nil
))
if not hasRigShape then return nil end
local hasPart = resolveNPCAttachPart(model, nil)
if not hasPart then return nil end
return { hum = nil, hpObj = hpObj, maxHpObj = maxHpObj, hpAttr = hpAttr, maxHpAttr = maxHpAttr, halfH = 2.6, extTick = 0 }
end
local function getNPCStatus(model, info)
local hp, maxHp = 0, 0
if info.hum then
if not info.hum.Parent then return false, 0, 0 end
local okH, hVal, mVal = pcall(function()
return info.hum.Health, info.hum.MaxHealth
end)
if not okH or type(hVal) ~= "number" or hVal ~= hVal or hVal <= 0 then
return false, 0, 0
end
if SafeRef.isDead(info.hum) then
return false, 0, 0
end
hp = hVal
maxHp = (type(mVal) == "number" and mVal == mVal) and mVal or 0
else
if info.hpObj and info.hpObj.Parent then
hp = tonumber(info.hpObj.Value) or 0
elseif info.hpAttr then
hp = tonumber(model:GetAttribute(info.hpAttr)) or 0
else
return false, 0, 0
end
if hp ~= hp or hp <= 0 then
return false, 0, 0
end
if info.maxHpObj and info.maxHpObj.Parent then
maxHp = tonumber(info.maxHpObj.Value) or 0
elseif info.maxHpAttr then
maxHp = tonumber(model:GetAttribute(info.maxHpAttr)) or 0
end
if maxHp ~= maxHp then maxHp = 0 end
end
return true, hp, maxHp
end
local function refreshNPCExtents(model, info)
local now = os.clock()
if (now - (info.extTick or 0)) < 1.5 then return end
info.extTick = now
local okE, ext = pcall(function() return model:GetExtentsSize() end)
if okE and typeof(ext) == "Vector3" and ext.Y == ext.Y and ext.Y > 0.5 then
info.halfH = math.clamp(ext.Y * 0.5, 1.5, 12.0)
end
end
local function registerNPCFromNode(node)
if not node or not node.Parent then return end
local model = nil
if node:IsA("Humanoid") or node:IsA("AnimationController") then
model = node.Parent
elseif node:IsA("NumberValue") or node:IsA("IntValue") then
local nl = node.Name:lower()
if nl == "health" or nl == "hp" or nl == "currenthealth" then
model = node.Parent
if model and not model:IsA("Model") and model.Parent and model.Parent:IsA("Model") then
model = model.Parent
end
end
elseif node:IsA("BasePart") then
local p = node.Parent
if p and p:IsA("Model") and not DiscoveredNPCs[p] and p:FindFirstChildOfClass("Humanoid") then
model = p
end
elseif node:IsA("Model") then
model = node
end
if not model or not model:IsA("Model") or DiscoveredNPCs[model] then return end
local info = buildNPCInfo(model)
if info then
DiscoveredNPCs[model] = info
end
end
local function destroyNPCVisual(model)
local vis = NPCVisuals[model]
if not vis then return end
pcall(function()
if vis.hl then
vis.hl.Enabled = false
vis.hl.Adornee = nil
vis.hl:Destroy()
end
if vis.bb then
vis.bb:Destroy()
end
end)
NPCVisuals[model] = nil
end
local function clearAllNPCVisuals()
for model in pairs(NPCVisuals) do
destroyNPCVisual(model)
end
table.clear(NPCVisuals)
hideAllPooledNpcBoxes(1)
npc2DLayer.Visible = false
end
SafeRef.clearNPCVisuals = clearAllNPCVisuals
local function fastPriorityScan()
pcall(function()
rebuildPlayerCharSet()
for _, child in ipairs(Svc.Workspace:GetChildren()) do
if child:IsA("Model") then
registerNPCFromNode(child)
end
end
for _, fName in ipairs(PRIORITY_NPC_FOLDERS) do
local folder = Svc.Workspace:FindFirstChild(fName)
if folder then
local subDesc = folder:GetDescendants()
for i = 1, #subDesc do
local d = subDesc[i]
if d:IsA("Humanoid") or d:IsA("Model") then
registerNPCFromNode(d)
end
end
end
end
end)
end
local function scanNPCsAsync()
if isScanningNPCs then return end
isScanningNPCs = true
lastFullNPCScanTick = os.clock()
fastPriorityScan()
task.spawn(function()
local okScan = pcall(function()
rebuildPlayerCharSet()
local desc = Svc.Workspace:GetDescendants()
local otherHL = 0
local cam = Svc.Workspace.CurrentCamera
for i = 1, #desc do
if not running or (not Config.NPCESPOn and not Config.NPCAimbotOn) then
break
end
local d = desc[i]
if d:IsA("Humanoid") or d:IsA("AnimationController") then
registerNPCFromNode(d)
elseif d:IsA("Highlight") and d.Enabled and d.Adornee ~= nil and not isStealthInstance(d) then
if not (cam and d:IsDescendantOf(cam)) then
otherHL = otherHL + 1
end
elseif d:IsA("NumberValue") or d:IsA("IntValue") then
local nl = d.Name:lower()
if nl == "health" or nl == "hp" or nl == "currenthealth" then
registerNPCFromNode(d)
end
end
if i % 600 == 0 then
task.wait()
end
end
cachedWorkspaceOtherHL = otherHL
end)
isScanningNPCs = false
if not okScan then
lastFullNPCScanTick = os.clock()
end
end)
end
SafeRef.triggerNPCScan = scanNPCsAsync
table.insert(connections, Svc.Workspace.DescendantAdded:Connect(function(desc)
if not running or (not Config.NPCESPOn and not Config.NPCAimbotOn) then return end
local okChk, relevant = pcall(function()
return desc:IsA("Humanoid")
or desc:IsA("AnimationController")
or desc:IsA("Model")
or desc:IsA("BasePart")
or desc:IsA("NumberValue")
or desc:IsA("IntValue")
end)
if not okChk or not relevant then return end
pcall(function()
if desc:IsA("BasePart") then
local p = desc.Parent
if p and p:IsA("Model") and not DiscoveredNPCs[p] then
if p:FindFirstChildOfClass("Humanoid") then
rebuildPlayerCharSet()
registerNPCFromNode(p)
end
end
return
end
if desc:IsA("Humanoid") or desc:IsA("Model") or desc:IsA("AnimationController") then
rebuildPlayerCharSet()
registerNPCFromNode(desc)
task.defer(function()
if not running or (not Config.NPCESPOn and not Config.NPCAimbotOn) then return end
pcall(function()
rebuildPlayerCharSet()
registerNPCFromNode(desc)
end)
end)
else
task.defer(function()
if not running or (not Config.NPCESPOn and not Config.NPCAimbotOn) then return end
pcall(function()
rebuildPlayerCharSet()
registerNPCFromNode(desc)
end)
end)
end
end)
end))
table.insert(connections, Svc.Workspace.DescendantRemoving:Connect(function(desc)
pcall(function()
if DiscoveredNPCs[desc] then
DiscoveredNPCs[desc] = nil
destroyNPCVisual(desc)
elseif (desc:IsA("Humanoid") or desc:IsA("AnimationController")) and desc.Parent and DiscoveredNPCs[desc.Parent] then
local m = desc.Parent
DiscoveredNPCs[m] = nil
destroyNPCVisual(m)
end
end)
end))
local function countActiveNonNpcHighlights()
local count = cachedWorkspaceOtherHL
if EspContainer and EspContainer.Parent then
local children = EspContainer:GetChildren()
for i = 1, #children do
local c = children[i]
if c:IsA("Highlight") and c.Name ~= "NPCESP_HL" and c.Enabled and c.Adornee ~= nil then
count = count + 1
end
end
end
return count
end
local function destroyNPCHighlightOnly(vis)
if vis and vis.hl then
pcall(function()
vis.hl.Enabled = false
vis.hl.Adornee = nil
vis.hl:Destroy()
end)
vis.hl = nil
end
end
local fallback2DNPCs = {}
table.insert(threads, task.spawn(function()
local wasESPOn = false
local candidates = {}
while running do
local okLoop = pcall(function()
if not Config.NPCESPOn and not Config.NPCAimbotOn then
if wasESPOn then
wasESPOn = false
table.clear(fallback2DNPCs)
clearAllNPCVisuals()
end
task.wait(0.35)
return
end
local nowClk = os.clock()
local rescanInterval = (next(DiscoveredNPCs) == nil) and 4.0 or 10.0
if (nowClk - lastFullNPCScanTick) >= rescanInterval and not isScanningNPCs then
scanNPCsAsync()
end
rebuildPlayerCharSet()
local cam = Svc.Workspace.CurrentCamera
for model, info in pairs(DiscoveredNPCs) do
local invalid = (not model.Parent)
or (not SafeRef.isInWorkspace(model))
or (cam and (model == cam or model:IsDescendantOf(cam)))
or isPlayerModelFast(model)
or (info.hum and not info.hum.Parent)
if invalid then
DiscoveredNPCs[model] = nil
destroyNPCVisual(model)
end
end
if not Config.NPCESPOn then
if wasESPOn then
wasESPOn = false
table.clear(fallback2DNPCs)
clearAllNPCVisuals()
end
task.wait(0.25)
return
end
wasESPOn = true
if not npc2DLayer.Visible then npc2DLayer.Visible = true end
local _, myRoot = SafeRef.getLocalRig()
local originPos = (myRoot and myRoot.Parent and myRoot.Position) or (cam and cam.CFrame.Position)
local maxDist = math.max(10, tonumber(Config.NPCESPDistanceLimit) or 2500)
local otherActiveHL = countActiveNonNpcHighlights()
local maxHighlights = math.clamp(30 - otherActiveHL, 0, Config.ESPOn and 16 or 28)
local MAX_TAGS = 250
local tagMaxDist = math.max(maxDist + 500, 10000)
table.clear(candidates)
for model, info in pairs(DiscoveredNPCs) do
local alive, hp, maxHp = getNPCStatus(model, info)
if alive then
local attachPart = resolveNPCAttachPart(model, info.hum)
if attachPart and attachPart.Parent then
local dist = originPos and (attachPart.Position - originPos).Magnitude or 0
if dist <= maxDist then
refreshNPCExtents(model, info)
candidates[#candidates + 1] = {
model = model,
info = info,
hp = hp,
maxHp = maxHp,
name = getNPCDisplayName(model, info.hum),
part = attachPart,
dist = dist
}
end
end
end
end
table.sort(candidates, function(a, b)
return a.dist < b.dist
end)
local activeSet = {}
local hlUsed = 0
local newFallback = {}
local shown = math.min(#candidates, MAX_TAGS)
for i = 1, shown do
local item = candidates[i]
local model = item.model
activeSet[model] = true
local vis = NPCVisuals[model]
local offsetY = (item.part.Name == "Head")
and math.clamp(item.info.halfH * 0.4 + 1.4, 2.2, 6.5)
or math.clamp(item.info.halfH + 1.2, 2.8, 12.0)
if not vis or not vis.bb or not vis.bb.Parent then
if vis then destroyNPCVisual(model) end
local bb = Instance.new("BillboardGui")
bb.Name = "NPCESP_Tag"
bb.Adornee = item.part
bb.Size = UDim2.new(0, 220, 0, 36)
bb.StudsOffset = Vector3.new(0, offsetY, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = tagMaxDist
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Name = "Label"
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
lbl.TextStrokeTransparency = 0.12
lbl.TextStrokeColor3 = STROKE_COL
lbl.RichText = true
vis = { hl = nil, bb = bb, label = lbl, lastText = "", lastOffsetY = offsetY }
NPCVisuals[model] = vis
end
if vis.bb.Adornee ~= item.part then
vis.bb.Adornee = item.part
end
if vis.bb.MaxDistance ~= tagMaxDist then
vis.bb.MaxDistance = tagMaxDist
end
if math.abs((vis.lastOffsetY or 0) - offsetY) > 0.25 then
vis.lastOffsetY = offsetY
vis.bb.StudsOffset = Vector3.new(0, offsetY, 0)
end
if hlUsed < maxHighlights then
hlUsed = hlUsed + 1
if not vis.hl or not vis.hl.Parent then
destroyNPCHighlightOnly(vis)
local hl = Instance.new("Highlight")
hl.Name = "NPCESP_HL"
hl.FillColor = NPC_COLOR
hl.OutlineColor = NPC_OUTLINE
hl.FillTransparency = 0.52
hl.OutlineTransparency = 0.08
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Adornee = model
hl.Parent = EspContainer
vis.hl = hl
else
if vis.hl.Adornee ~= model then vis.hl.Adornee = model end
if not vis.hl.Enabled then vis.hl.Enabled = true end
end
else
if vis.hl then
destroyNPCHighlightOnly(vis)
end
if #newFallback < MAX_2D_BOXES then
newFallback[#newFallback + 1] = {
model = model,
info = item.info,
part = item.part
}
end
end
local hpStr, hpHex
if item.hp >= 1e12 then
hpHex = "#4ADE80"
hpStr = "INF HP"
else
local hpInt = math.max(0, math.floor(item.hp + 0.5))
if item.maxHp >= 1e12 then
hpHex = "#4ADE80"
hpStr = string.format("%d / INF HP", hpInt)
elseif item.maxHp > 0 then
local maxInt = math.max(1, math.floor(item.maxHp + 0.5))
local ratio = math.clamp(item.hp / item.maxHp, 0, 1)
hpHex = ratio > 0.6 and "#4ADE80" or (ratio > 0.3 and "#FBBF24" or "#F87171")
hpStr = string.format("%d / %d HP", hpInt, maxInt)
else
hpHex = "#4ADE80"
hpStr = string.format("%d HP", hpInt)
end
end
local newText = string.format("<font color='#FFFFFF'><b>%s</b></font>\n<font color='%s'>%s</font>", item.name, hpHex, hpStr)
if vis.lastText ~= newText then
vis.lastText = newText
vis.label.Text = newText
end
end
fallback2DNPCs = newFallback
for model in pairs(NPCVisuals) do
if not activeSet[model] then
destroyNPCVisual(model)
end
end
task.wait(0.1)
end)
if not okLoop then
task.wait(0.25)
end
end
end))
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running or not Config.NPCESPOn then
if npc2DLayer.Visible then
hideAllPooledNpcBoxes(1)
npc2DLayer.Visible = false
end
return
end
local count = #fallback2DNPCs
if count == 0 then
hideAllPooledNpcBoxes(1)
return
end
local cam = Svc.Workspace.CurrentCamera
if not cam then
hideAllPooledNpcBoxes(1)
return
end
pcall(function()
local camCF = cam.CFrame
local camPos = camCF.Position
local camLook = camCF.LookVector
local vp = cam.ViewportSize
local used = 0
for i = 1, count do
local fb = fallback2DNPCs[i]
local model = fb.model
local info = fb.info
if model and model.Parent and info then
local centerPart = (info.hum and info.hum.Parent and info.hum.RootPart)
or model:FindFirstChild("HumanoidRootPart")
or model:FindFirstChild("UpperTorso")
or model:FindFirstChild("Torso")
or fb.part
if centerPart and centerPart.Parent then
local pos = centerPart.Position
if camLook:Dot(pos - camPos) > 0 then
local hh = info.halfH or 2.6
local topW = pos + Vector3.new(0, hh, 0)
local botW = pos - Vector3.new(0, hh, 0)
local topSP = cam:WorldToViewportPoint(topW)
local botSP = cam:WorldToViewportPoint(botW)
if topSP.Z > 0 and botSP.Z > 0 then
local h = math.max(12, math.floor(math.abs(botSP.Y - topSP.Y) + 0.5))
local w = math.max(8, math.floor(h * 0.58 + 0.5))
local bx = math.floor((topSP.X + botSP.X) * 0.5 - w * 0.5 + 0.5)
local by = math.floor(math.min(topSP.Y, botSP.Y) + 0.5)
if bx + w >= 0 and bx <= vp.X and by + h >= 0 and by <= vp.Y then
used = used + 1
local box = getPooledNpcBox(used)
if box.bx ~= bx or box.by ~= by then
box.bx, box.by = bx, by
box.frame.Position = UDim2.fromOffset(bx, by)
end
if box.bw ~= w or box.bh ~= h then
box.bw, box.bh = w, h
box.frame.Size = UDim2.fromOffset(w, h)
end
if not box.frame.Visible then box.frame.Visible = true end
end
end
end
end
end
end
hideAllPooledNpcBoxes(used + 1)
end)
end))
local npcAimStepName = generateNativeStealthName("NPCAim_")
local targetLockedNPCModel = nil
local function isNPCPartVisible(part, npcModel)
local cam = Svc.Workspace.CurrentCamera
if not cam or not part or not part.Parent then return false end
local origin = cam.CFrame.Position
local direction = part.Position - origin
if direction.Magnitude < 1 then return true end
local ignoreList = { npcModel, cam }
local seenIgnore = { [npcModel] = true, [cam] = true }
local function addIgnore(inst)
if inst and not seenIgnore[inst] then
seenIgnore[inst] = true
ignoreList[#ignoreList + 1] = inst
end
end
if LocalPlayer then addIgnore(LocalPlayer.Character) end
addIgnore(SafeRef.fastChar)
addIgnore(getCharacter(LocalPlayer))
addIgnore(CachedLocalVehicleModel)
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.FilterDescendantsInstances = ignoreList
rayParams.IgnoreWater = true
for _ = 1, 12 do
local res = Svc.Workspace:Raycast(origin, direction, rayParams)
if not res then return true end
local hit = res.Instance
if not hit then return true end
if hit:IsDescendantOf(npcModel) then return true end
local isGlassOrFake = (not hit.CanCollide)
or (not hit.CanQuery)
or (hit.Transparency >= 0.15)
or (hit.ClassName == "ForceField")
or (hit:FindFirstAncestorOfClass("Accessory") ~= nil)
or (hit:FindFirstAncestorOfClass("Tool") ~= nil)
if isGlassOrFake then
ignoreList[#ignoreList + 1] = hit
rayParams.FilterDescendantsInstances = ignoreList
else
return false
end
end
return false
end
local function pickVisiblePartForNPC(model, hum, partPref, doWall)
local primary = resolveNPCAimPart(model, hum, partPref)
if not primary or not primary.Parent then return nil end
if not doWall or isNPCPartVisible(primary, model) then
return primary
end
local fallback = resolveNPCAimPart(model, hum, "HumanoidRootPart")
if fallback and fallback ~= primary and fallback.Parent and isNPCPartVisible(fallback, model) then
return fallback
end
local torso = resolveNPCAimPart(model, hum, "Torso")
if torso and torso ~= primary and torso ~= fallback and torso.Parent and isNPCPartVisible(torso, model) then
return torso
end
return nil
end
local aimCandidates = {}
local function getBestNPCTarget(allowOffscreen)
local cam = Svc.Workspace.CurrentCamera
if not cam then return nil, nil end
local camPos = cam.CFrame.Position
local mousePos = Svc.UserInputService:GetMouseLocation()
local screenCenter = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
local fovLimit = math.max(1, tonumber(Config.NPCAimbotFOV) or 280)
local maxDist = math.max(10, tonumber(Config.NPCAimbotMaxDist) or 1000)
local partPref = Config.NPCAimbotPart or "Head"
local doWall = Config.NPCAimbotWallCheck
local full360 = allowOffscreen and (fovLimit >= 900)
table.clear(aimCandidates)
for model, info in pairs(DiscoveredNPCs) do
if model.Parent and not isPlayerModelFast(model) and not (cam and model:IsDescendantOf(cam)) then
local alive = getNPCStatus(model, info)
if alive then
local part = resolveNPCAimPart(model, info.hum, partPref)
if part and part.Parent then
local dist3D = (part.Position - camPos).Magnitude
if dist3D <= maxDist then
local sp = cam:WorldToViewportPoint(part.Position)
local score = nil
if sp.Z > 0 then
local spVec = Vector2.new(sp.X, sp.Y)
local dist2D = math.min((spVec - mousePos).Magnitude, (spVec - screenCenter).Magnitude)
if dist2D <= fovLimit then
score = dist2D
end
elseif full360 then
score = 2000 + dist3D
end
if score then
if model == targetLockedNPCModel then
score = score * 0.82
end
aimCandidates[#aimCandidates + 1] = {
model = model,
hum = info.hum,
score = score
}
end
end
end
end
end
end
if #aimCandidates == 0 then
targetLockedNPCModel = nil
return nil, nil
end
table.sort(aimCandidates, function(a, b)
return a.score < b.score
end)
local maxChecks = doWall and math.min(#aimCandidates, 8) or 1
for i = 1, maxChecks do
local cand = aimCandidates[i]
local chosenPart = pickVisiblePartForNPC(cand.model, cand.hum, partPref, doWall)
if chosenPart then
targetLockedNPCModel = cand.model
return chosenPart, cand.model
end
end
targetLockedNPCModel = nil
return nil, nil
end
local function stepNPCAimbotCamera()
if not running or not Config.NPCAimbotOn or Config.FreeCamOn then
targetLockedNPCModel = nil
return
end
if Config.AimbotOn and SafeRef.playerAimbotActive then
return
end
if Svc.UserInputService:GetFocusedTextBox() then
return
end
local bind = Config.NPCAimbotBind or "Always"
if menuOpen and bind == "MouseButton1" then
targetLockedNPCModel = nil
return
end
local active = false
if bind == "Always" then
active = true
elseif bind == "MouseButton2" then
active = Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
elseif bind == "MouseButton1" then
active = Svc.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
else
local ok, code = pcall(function() return Enum.KeyCode[bind] end)
if ok and code then
active = Svc.UserInputService:IsKeyDown(code)
end
end
if not active then
targetLockedNPCModel = nil
return
end
local useMouse = (Config.NPCAimbotMethod == "Mouse Emulation") and (type(mousemoverel) == "function")
if menuOpen and useMouse then
return
end
pcall(function()
local cam = Svc.Workspace.CurrentCamera
if not cam then return end
local targetPart = getBestNPCTarget(not useMouse)
if not targetPart or not targetPart.Parent then return end
local targetPos = targetPart.Position
local smoothness = tonumber(Config.NPCAimbotSmoothness) or 0
if not useMouse then
if (targetPos - cam.CFrame.Position).Magnitude < 0.05 then return end
local targetCF = CFrame.lookAt(cam.CFrame.Position, targetPos)
if smoothness <= 0 then
cam.CFrame = targetCF
else
cam.CFrame = cam.CFrame:Lerp(targetCF, 1 / math.clamp(smoothness, 1, 100000))
end
if type(mousemoverel) == "function" and not menuOpen and Svc.UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
local sp, onScreen = cam:WorldToViewportPoint(targetPos)
if onScreen and sp.Z > 0 then
local mPos = Svc.UserInputService:GetMouseLocation()
local dx, dy = sp.X - mPos.X, sp.Y - mPos.Y
if math.abs(dx) > 4 or math.abs(dy) > 4 then
local div = (smoothness <= 0) and 2.5 or math.clamp(smoothness * 1.5, 2.5, 100)
mousemoverel(dx / div, dy / div)
end
end
end
else
local sp, onScreen = cam:WorldToViewportPoint(targetPos)
if onScreen and sp.Z > 0 then
local mPos = Svc.UserInputService:GetMouseLocation()
if smoothness <= 0 then
mousemoverel(sp.X - mPos.X, sp.Y - mPos.Y)
else
local div = math.clamp(smoothness, 1.2, 100000)
mousemoverel((sp.X - mPos.X) / div, (sp.Y - mPos.Y) / div)
end
end
end
end)
end
pcall(function()
Svc.RunService:BindToRenderStep(npcAimStepName, Enum.RenderPriority.Last.Value + 2, stepNPCAimbotCamera)
end)
SafeRef.unbindNPCAimbot = function()
pcall(function()
Svc.RunService:UnbindFromRenderStep(npcAimStepName)
end)
end
end)() end
createFeatureCard(teleportTab, "TweenTP", {
sub = {
{ type = "number", key = "TweenTPSpeed", min = 1, max = 100000 }
}
})
createFeatureCard(teleportTab, "ClickTP")
local function secureMove(pos)
local root = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if root then
if Config.TweenTP then
local dist = (root.Position - pos).Magnitude
local speed = math.max(1, tonumber(Config.TweenTPSpeed) or 100)
if dist < 0.05 then
root.CFrame = CFrame.new(pos)
else
local time = dist / speed
local tween = Svc.TweenService:Create(root, TweenInfo.new(time, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
tween:Play()
tween.Completed:Wait()
end
else
root.CFrame = CFrame.new(pos)
end
end
end
local coordDisplay = Instance.new("Frame", getNextBentoColumn(teleportTab))
coordDisplay.Size = UDim2.new(1, 0, 0, 36)
coordDisplay.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Instance.new("UICorner", coordDisplay).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", coordDisplay).Color = Color3.fromRGB(36, 42, 54)
local coordLabel = Instance.new("TextLabel", coordDisplay)
coordLabel.Size = UDim2.new(0.92, 0, 1, 0)
coordLabel.Position = UDim2.new(0.04, 0, 0, 0)
coordLabel.BackgroundTransparency = 1
coordLabel.TextColor3 = Color3.fromRGB(185, 195, 210)
coordLabel.Font = Enum.Font.Code
coordLabel.TextSize = 8.5
coordLabel.TextXAlignment = Enum.TextXAlignment.Left
coordLabel.TextTruncate = Enum.TextTruncate.AtEnd
local function updateCoordLabel()
if savedCoords then
coordLabel.Text = "\u{1F4CD} " .. langStr("SavedLocLabel") .. string.format("X: %.0f, Y: %.0f, Z: %.0f", savedCoords.X, savedCoords.Y, savedCoords.Z)
coordLabel.TextColor3 = Config.ThemeAccent
else
coordLabel.Text = "\u{1F4CD} " .. langStr("SavedLocLabel") .. langStr("None")
coordLabel.TextColor3 = Color3.fromRGB(165, 175, 190)
end
end
updateCoordLabel()
table.insert(UI_Elements, {instance = coordLabel, key = "SavedLocLabel", updateFunc = updateCoordLabel})
createTextBox(teleportTab, "CoordsInput", "CoordsPlaceholder", function(text)
local parsed = {}
for num in string.gmatch(text:gsub(",", " "), "%S+") do
table.insert(parsed, tonumber(num))
end
if #parsed >= 3 then
targetCoords.x = parsed[1]
targetCoords.y = parsed[2]
targetCoords.z = parsed[3]
end
end)
createFeatureCard(teleportTab, "WarpCoordsBtn", {
isButton = true,
callback = function()
secureMove(Vector3.new(targetCoords.x, targetCoords.y, targetCoords.z))
end
})
createFeatureCard(teleportTab, "SaveCoordsBtn", {
isButton = true,
callback = function()
local root = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if root then
savedCoords = root.Position
updateCoordLabel()
end
end
})
createFeatureCard(teleportTab, "WarpSavedBtn", {
isButton = true,
callback = function()
if savedCoords then
secureMove(savedCoords)
end
end
})
do (function()
local WAYPOINTS_FILE = "KrestikHub_Waypoints.json"
local currentPlaceKey = tostring(game.PlaceId)
local allGamesWaypoints = {}
local function loadWaypointsFromDisk()
if readfile and isfile then
pcall(function()
if isfile(WAYPOINTS_FILE) then
local raw = readfile(WAYPOINTS_FILE)
local dec = Svc.HttpService:JSONDecode(raw)
if type(dec) == "table" then
allGamesWaypoints = dec
end
end
end)
end
if type(allGamesWaypoints[currentPlaceKey]) ~= "table" then
allGamesWaypoints[currentPlaceKey] = {}
end
end
local function saveWaypointsToDisk()
if writefile then
pcall(function()
writefile(WAYPOINTS_FILE, Svc.HttpService:JSONEncode(allGamesWaypoints))
end)
end
end
loadWaypointsFromDisk()
local wpCard = Instance.new("Frame", getNextBentoColumn(teleportTab))
wpCard.Name = "WaypointsManagerCard"
wpCard.Size = UDim2.new(1, 0, 0, 165)
wpCard.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
wpCard.BorderSizePixel = 0
Instance.new("UICorner", wpCard).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", wpCard).Color = Color3.fromRGB(22, 78, 99)
local wpHeader = Instance.new("TextLabel", wpCard)
wpHeader.Size = UDim2.new(0.92, 0, 0, 24)
wpHeader.Position = UDim2.new(0.04, 0, 0, 4)
wpHeader.BackgroundTransparency = 1
wpHeader.Font = Enum.Font.GothamBold
wpHeader.TextSize = 9
wpHeader.TextColor3 = Config.ThemeAccent
wpHeader.TextXAlignment = Enum.TextXAlignment.Left
wpHeader.TextTruncate = Enum.TextTruncate.AtEnd
registerText(wpHeader, "CoordsManagerTitle")
local wpNameBox = Instance.new("TextBox", wpCard)
wpNameBox.Size = UDim2.new(0.55, 0, 0, 22)
wpNameBox.Position = UDim2.new(0.04, 0, 0, 30)
wpNameBox.BackgroundColor3 = Color3.fromRGB(13, 15, 20)
wpNameBox.Text = ""
wpNameBox.TextColor3 = Color3.fromRGB(238, 242, 248)
wpNameBox.Font = Enum.Font.GothamMedium
wpNameBox.TextSize = 8.5
wpNameBox.ClearTextOnFocus = false
Instance.new("UICorner", wpNameBox).CornerRadius = UDim.new(0, 5)
Instance.new("UIStroke", wpNameBox).Color = Color3.fromRGB(45, 55, 72)
local function updateWpPh()
wpNameBox.PlaceholderText = langStr("WaypointNamePh")
end
updateWpPh()
table.insert(UI_Elements, {instance = wpNameBox, key = "WaypointNamePh", updateFunc = updateWpPh})
local wpAddBtn = Instance.new("TextButton", wpCard)
wpAddBtn.Size = UDim2.new(0.35, 0, 0, 22)
wpAddBtn.Position = UDim2.new(0.61, 0, 0, 30)
wpAddBtn.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
wpAddBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
wpAddBtn.Font = Enum.Font.GothamBold
wpAddBtn.TextSize = 8.5
Instance.new("UICorner", wpAddBtn).CornerRadius = UDim.new(0, 5)
registerText(wpAddBtn, "WaypointSaveBtn")
local wpScroll = Instance.new("ScrollingFrame", wpCard)
wpScroll.Size = UDim2.new(0.92, 0, 0, 98)
wpScroll.Position = UDim2.new(0.04, 0, 0, 58)
wpScroll.BackgroundColor3 = Color3.fromRGB(13, 15, 20)
wpScroll.BorderSizePixel = 0
wpScroll.ScrollBarThickness = 2
wpScroll.ScrollBarImageColor3 = Config.ThemeColor
wpScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
wpScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Instance.new("UICorner", wpScroll).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", wpScroll).Color = Color3.fromRGB(34, 40, 52)
local wpListLayout = Instance.new("UIListLayout", wpScroll)
wpListLayout.Padding = UDim.new(0, 3)
wpListLayout.SortOrder = Enum.SortOrder.LayoutOrder
local wpPad = Instance.new("UIPadding", wpScroll)
wpPad.PaddingTop = UDim.new(0, 3)
wpPad.PaddingBottom = UDim.new(0, 3)
wpPad.PaddingLeft = UDim.new(0, 4)
wpPad.PaddingRight = UDim.new(0, 4)
local function rebuildWaypointsUI()
for _, child in ipairs(wpScroll:GetChildren()) do
if child:IsA("Frame") or child:IsA("TextLabel") then
child:Destroy()
end
end
local list = allGamesWaypoints[currentPlaceKey] or {}
if #list == 0 then
local emptyLbl = Instance.new("TextLabel", wpScroll)
emptyLbl.Size = UDim2.new(1, 0, 0, 26)
emptyLbl.BackgroundTransparency = 1
emptyLbl.Font = Enum.Font.Gotham
emptyLbl.TextSize = 8.5
emptyLbl.TextColor3 = Color3.fromRGB(145, 155, 170)
emptyLbl.TextWrapped = true
emptyLbl.Text = langStr("WaypointEmpty")
return
end
for idx, wp in ipairs(list) do
local row = Instance.new("Frame", wpScroll)
row.Size = UDim2.new(1, 0, 0, 24)
row.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
row.LayoutOrder = idx
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
local infoLbl = Instance.new("TextLabel", row)
infoLbl.Size = UDim2.new(0.62, 0, 1, 0)
infoLbl.Position = UDim2.new(0.03, 0, 0, 0)
infoLbl.BackgroundTransparency = 1
infoLbl.Font = Enum.Font.Code
infoLbl.TextSize = 8.5
infoLbl.TextColor3 = Color3.fromRGB(230, 238, 248)
infoLbl.TextXAlignment = Enum.TextXAlignment.Left
infoLbl.TextTruncate = Enum.TextTruncate.AtEnd
infoLbl.Text = string.format("%d. %s", idx, tostring(wp.name))
local tpBtn = Instance.new("TextButton", row)
tpBtn.Size = UDim2.new(0, 38, 0, 18)
tpBtn.Position = UDim2.new(0.98, -60, 0.5, -9)
tpBtn.BackgroundColor3 = Color3.fromRGB(16, 42, 54)
tpBtn.Text = "\u{25B6} \u{422}\u{41F}"
tpBtn.TextColor3 = Color3.fromRGB(56, 189, 248)
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextSize = 8
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 4)
local delBtn = Instance.new("TextButton", row)
delBtn.Size = UDim2.new(0, 18, 0, 18)
delBtn.Position = UDim2.new(0.98, -18, 0.5, -9)
delBtn.BackgroundColor3 = Color3.fromRGB(52, 20, 24)
delBtn.Text = "\u{2715}"
delBtn.TextColor3 = Color3.fromRGB(248, 113, 113)
delBtn.Font = Enum.Font.GothamBold
delBtn.TextSize = 8.5
Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 4)
tpBtn.MouseButton1Click:Connect(function()
playClickSound()
secureMove(Vector3.new(wp.x, wp.y, wp.z))
end)
delBtn.MouseButton1Click:Connect(function()
playClickSound()
table.remove(allGamesWaypoints[currentPlaceKey], idx)
saveWaypointsToDisk()
rebuildWaypointsUI()
end)
end
end
wpAddBtn.MouseButton1Click:Connect(function()
playClickSound()
local root = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if not root then return end
local rawName = tostring(wpNameBox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
local list = allGamesWaypoints[currentPlaceKey]
if rawName == "" then
rawName = "\u{422}\u{43E}\u{447}\u{43A}\u{430} #" .. tostring(#list + 1)
end
table.insert(list, {
name = rawName,
x = math.floor(root.Position.X * 10) / 10,
y = math.floor(root.Position.Y * 10) / 10,
z = math.floor(root.Position.Z * 10) / 10
})
wpNameBox.Text = ""
saveWaypointsToDisk()
rebuildWaypointsUI()
end)
rebuildWaypointsUI()
end)() end
createButton(teleportTab, "WarpRandomBtn", function()
local playersList = Svc.Players:GetPlayers()
local targets = {}
for _, p in ipairs(playersList) do
local char = getCharacter(p)
if not SafeRef.isLocalPlayer(p) and char and char:FindFirstChild("HumanoidRootPart") then
table.insert(targets, char.HumanoidRootPart)
end
end
if #targets > 0 then
local chosen = targets[math.random(1, #targets)]
secureMove(chosen.Position + Vector3.new(0, 3, 0))
end
end)
createButton(teleportTab, "WarpClosestBtn", function()
local myRoot = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if myRoot then
local closest = nil
local minDist = math.huge
for _, p in ipairs(Svc.Players:GetPlayers()) do
local char = getCharacter(p)
if not SafeRef.isLocalPlayer(p) and char and char:FindFirstChild("HumanoidRootPart") then
local dist = (myRoot.Position - char.HumanoidRootPart.Position).Magnitude
if dist < minDist then
minDist = dist
closest = char.HumanoidRootPart
end
end
end
if closest then
secureMove(closest.Position + Vector3.new(0, 3, 0))
end
end
end)
createButton(teleportTab, "RejoinBtn", function()
RejoinCurrentServer()
end)
createButton(teleportTab, "HopEmptyServerBtn", function()
JoinLowestPlayerServer()
end)
createButton(teleportTab, "CreateNewPublicServerBtn", function()
CreateOrJoinEmptyPublicServer()
end)
createFeatureCard(teleportTab, "OrbitPlayerOn", {
sub = {
{ type = "number", key = "OrbitRadius", min = 2, max = 50 },
{ type = "number", key = "OrbitSpeed", min = 1, max = 30 }
}
})
createFeatureCard(teleportTab, "AutoCollectOrbs", {
sub = {
{ type = "number", key = "CollectRadius", min = 5, max = 150 }
}
})
do (function()
local orbitAngle = 0
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running or not Config.OrbitPlayerOn then return end
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then return end
local targetRoot = nil
local minDist = math.huge
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
local c = getCharacter(p)
local r = c and c:FindFirstChild("HumanoidRootPart")
local h = c and c:FindFirstChildOfClass("Humanoid")
if r and h and h.Health > 0 then
local d = (r.Position - myRoot.Position).Magnitude
if d < minDist then
minDist = d
targetRoot = r
end
end
end
end
if targetRoot then
orbitAngle = orbitAngle + (dt * (Config.OrbitSpeed or 4))
local rad = Config.OrbitRadius or 8
local offset = Vector3.new(math.cos(orbitAngle) * rad, 1.5, math.sin(orbitAngle) * rad)
myRoot.AssemblyLinearVelocity = Vector3.zero
myRoot.CFrame = CFrame.lookAt(targetRoot.Position + offset, targetRoot.Position)
end
end))
local cachedOrbParts = setmetatable({}, {__mode = "k"})
local lastOrbScanClock = 0
local orbScanning = false
local function maybeTrackOrb(obj)
if not obj or not obj.Parent or not obj:IsA("TouchTransmitter") then return end
local part = obj.Parent
if not part or not part:IsA("BasePart") then return end
local nl = part.Name:lower()
local pl = part.Parent and part.Parent.Name:lower() or ""
if nl:find("coin", 1, true) or nl:find("orb", 1, true) or nl:find("cash", 1, true) or nl:find("money", 1, true)
or nl:find("gem", 1, true) or nl:find("star", 1, true) or nl:find("drop", 1, true)
or pl:find("coin", 1, true) or pl:find("orb", 1, true) or pl:find("drop", 1, true) or pl:find("collect", 1, true) then
cachedOrbParts[part] = true
end
end
table.insert(connections, Svc.Workspace.DescendantAdded:Connect(function(d)
if running and Config.AutoCollectOrbs and d:IsA("TouchTransmitter") then
maybeTrackOrb(d)
end
end))
local function rescanOrbsAsync()
if orbScanning then return end
orbScanning = true
lastOrbScanClock = os.clock()
task.spawn(function()
local desc = Svc.Workspace:GetDescendants()
for i = 1, #desc do
if not running or not Config.AutoCollectOrbs then break end
local d = desc[i]
if d:IsA("TouchTransmitter") then maybeTrackOrb(d) end
if i % 600 == 0 then task.wait() end
end
orbScanning = false
end)
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.25)
if Config.AutoCollectOrbs then
if (os.clock() - lastOrbScanClock) >= 20.0 then
rescanOrbsAsync()
end
local _, myRoot = SafeRef.getLocalRig()
if myRoot and firetouchinterest then
local rad = Config.CollectRadius or 35
local rPos = myRoot.Position
for part in pairs(cachedOrbParts) do
if not part.Parent then
cachedOrbParts[part] = nil
elseif (part.Position - rPos).Magnitude <= rad then
pcall(function()
firetouchinterest(myRoot, part, 0)
firetouchinterest(myRoot, part, 1)
end)
end
end
end
end
end
end))
end)() end
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if not gpe and Config.ClickTP and input.UserInputType == Enum.UserInputType.MouseButton1 then
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
local mouse = LocalPlayer:GetMouse()
if mouse and mouse.Hit then
secureMove(mouse.Hit.Position + Vector3.new(0, 3, 0))
end
end
end
end))
local currentDynamicTabFrame = nil
local modeHUD = Instance.new("Frame", gui)
modeHUD.Name = "KrestikModeHUD"
modeHUD.Size = UDim2.new(0, 325, 0, 225)
modeHUD.Position = UDim2.new(1, -340, 0, 50)
modeHUD.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
modeHUD.BorderSizePixel = 0
modeHUD.Visible = false
modeHUD.ZIndex = 50
applyCyanDarkGradient(modeHUD, 135, false)
Instance.new("UICorner", modeHUD).CornerRadius = UDim.new(0, 10)
do (function()
local modeHUDStroke = Instance.new("UIStroke", modeHUD)
modeHUDStroke.Color = Color3.fromRGB(255, 255, 255)
modeHUDStroke.Thickness = 1.2
applyCyanStrokeGradient(modeHUDStroke, 135)
local modeHUDTop = Instance.new("Frame", modeHUD)
modeHUDTop.Size = UDim2.new(1, 0, 0, 26)
modeHUDTop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
applyCyanDarkGradient(modeHUDTop, 0, true)
modeHUDTop.BorderSizePixel = 0
modeHUDTop.ZIndex = 51
Instance.new("UICorner", modeHUDTop).CornerRadius = UDim.new(0, 10)
UI.makeDraggable(modeHUDTop, modeHUD)
UI.modeHUDTitle = Instance.new("TextLabel", modeHUDTop)
UI.modeHUDTitle.Size = UDim2.new(0.85, 0, 1, 0)
UI.modeHUDTitle.Position = UDim2.new(0.04, 0, 0, 0)
UI.modeHUDTitle.BackgroundTransparency = 1
UI.modeHUDTitle.Text = "GAME HELPER HUD"
UI.modeHUDTitle.TextColor3 = Config.ThemeAccent
UI.modeHUDTitle.Font = Enum.Font.GothamBold
UI.modeHUDTitle.TextSize = 10
UI.modeHUDTitle.TextXAlignment = Enum.TextXAlignment.Left
UI.modeHUDTitle.ZIndex = 52
local modeHUDClose = Instance.new("TextButton", modeHUDTop)
modeHUDClose.Size = UDim2.new(0, 18, 0, 18)
modeHUDClose.Position = UDim2.new(1, -22, 0.5, -9)
modeHUDClose.BackgroundColor3 = Config.PanelColor
modeHUDClose.Text = "\u{2715}"
modeHUDClose.TextColor3 = Color3.fromRGB(180, 195, 210)
modeHUDClose.Font = Enum.Font.GothamBold
modeHUDClose.TextSize = 9
modeHUDClose.ZIndex = 52
Instance.new("UICorner", modeHUDClose).CornerRadius = UDim.new(0, 5)
modeHUDClose.MouseButton1Click:Connect(function()
playClickSound()
modeHUD.Visible = false
end)
local modeHUDScroll = Instance.new("ScrollingFrame", modeHUD)
modeHUDScroll.Size = UDim2.new(1, -12, 1, -34)
modeHUDScroll.Position = UDim2.new(0, 6, 0, 30)
modeHUDScroll.BackgroundTransparency = 1
modeHUDScroll.ScrollBarThickness = 2
modeHUDScroll.ScrollBarImageColor3 = Config.ThemeColor
modeHUDScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
modeHUDScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
modeHUDScroll.ZIndex = 51
UI.modeHUDBody = Instance.new("TextLabel", modeHUDScroll)
UI.modeHUDBody.Size = UDim2.new(1, -6, 0, 0)
UI.modeHUDBody.AutomaticSize = Enum.AutomaticSize.Y
UI.modeHUDBody.BackgroundTransparency = 1
UI.modeHUDBody.Text = ""
UI.modeHUDBody.TextColor3 = Color3.fromRGB(225, 235, 245)
UI.modeHUDBody.Font = Enum.Font.Code
UI.modeHUDBody.TextSize = 10
UI.modeHUDBody.TextXAlignment = Enum.TextXAlignment.Left
UI.modeHUDBody.TextYAlignment = Enum.TextYAlignment.Top
UI.modeHUDBody.TextWrapped = true
UI.modeHUDBody.RichText = true
UI.modeHUDBody.ZIndex = 52
end)() end
local lastHUDTitle, lastHUDBody = "", ""
local function showModeHUD(titleText, bodyText)
if lastHUDTitle ~= titleText then
lastHUDTitle = titleText
UI.modeHUDTitle.Text = titleText
end
if lastHUDBody ~= bodyText then
lastHUDBody = bodyText
UI.modeHUDBody.Text = bodyText
end
if not modeHUD.Visible then
modeHUD.Visible = true
end
end
local function getTargetPart(entity)
if not entity then return nil end
if entity:IsA("BasePart") then return entity end
if entity:IsA("Model") then
return entity.PrimaryPart or entity:FindFirstChild("Handle") or entity:FindFirstChild("HumanoidRootPart") or entity:FindFirstChildWhichIsA("BasePart")
end
return nil
end
local _M = {}
do (function()
local StealItemVisuals = {}
local StealMonsterVisuals = {}
local StealExitVisuals = {}
local DiscoveredStealItems = {}
local DiscoveredStealMonsters = {}
local DiscoveredStealExits = {}
_M.StealDescendantConn = nil
local isStealScanning = false
_M.clearAllStealVisuals = function()
for _, v in pairs(StealItemVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(StealItemVisuals)
for _, v in pairs(StealMonsterVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(StealMonsterVisuals)
for _, v in pairs(StealExitVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(StealExitVisuals)
end
_M.disconnectStealListener = function()
if _M.StealDescendantConn then
pcall(function() _M.StealDescendantConn:Disconnect() end)
_M.StealDescendantConn = nil
end
end
local function detectStealItemMetadata(entity, prompt)
local combined = entity.Name
if prompt then
combined = combined .. " " .. tostring(prompt.ObjectText) .. " " .. tostring(prompt.ActionText)
end
local rarityKey = nil
local priceVal = 0
local isUtilityTool = false
local function inspectAttrs(inst)
if not inst then return end
for k, v in pairs(inst:GetAttributes()) do
local kl = k:lower()
local vs = tostring(v)
if kl:find("rar") or kl:find("tier") or kl:find("grade") then
combined = combined .. " " .. vs
elseif kl:find("price") or kl:find("val") or kl:find("worth") or kl:find("cash") or kl:find("money") or kl:find("sell") then
local num = tonumber(vs:match("%d+"))
if num and num > priceVal then priceVal = num end
end
end
end
inspectAttrs(entity)
inspectAttrs(entity.Parent)
for _, desc in ipairs(entity:GetDescendants()) do
if desc:IsA("StringValue") then
local nl = desc.Name:lower()
if nl:find("rar") or nl:find("tier") or nl:find("name") or nl:find("grade") then
combined = combined .. " " .. desc.Value
end
elseif (desc:IsA("IntValue") or desc:IsA("NumberValue")) then
local nl = desc.Name:lower()
if nl:find("price") or nl:find("val") or nl:find("worth") or nl:find("cash") or nl:find("money") or nl:find("sell") then
if desc.Value > priceVal then priceVal = desc.Value end
end
elseif desc:IsA("TextLabel") and desc.Text ~= "" then
combined = combined .. " " .. desc.Text
local dollarNum = tonumber(desc.Text:gsub(",", ""):match("%$%s*(%d+)"))
if dollarNum and dollarNum > priceVal then priceVal = dollarNum end
end
end
local low = utf8Lower(combined)
if low:find("screwdriver") or low:find("\u{43E}\u{442}\u{432}\u{435}\u{440}\u{442}") or low:find("keycard") or low:find("crowbar") or low:find("wrench") then
isUtilityTool = true
end
if low:find("secret") or low:find("\u{441}\u{435}\u{43A}\u{440}\u{435}\u{442}") then
rarityKey = "Secret"
elseif low:find("legendary") or low:find("\u{43B}\u{435}\u{433}\u{435}\u{43D}\u{434}") then
rarityKey = "Legendary"
elseif low:find("mythic") or low:find("\u{43C}\u{438}\u{444}\u{438}\u{447}") then
rarityKey = "Mythic"
elseif low:find("epic") or low:find("\u{44D}\u{43F}\u{438}\u{447}") then
rarityKey = "Epic"
elseif low:find("rare") or low:find("\u{440}\u{435}\u{434}\u{43A}") then
rarityKey = "Rare"
elseif low:find("uncommon") or low:find("\u{43D}\u{435}\u{43E}\u{431}\u{44B}\u{447}\u{43D}") then
rarityKey = "Uncommon"
elseif low:find("common") or low:find("\u{43E}\u{431}\u{44B}\u{447}\u{43D}") then
rarityKey = "Common"
end
if not rarityKey then
if priceVal >= 2000 then
rarityKey = "Secret"
elseif priceVal >= 1000 then
rarityKey = "Legendary"
elseif priceVal >= 500 then
rarityKey = "Mythic"
elseif priceVal >= 250 then
rarityKey = "Epic"
elseif priceVal >= 120 then
rarityKey = "Rare"
elseif priceVal >= 50 then
rarityKey = "Uncommon"
else
rarityKey = "Common"
end
end
local rData = StealRarityOrder[rarityKey]
local displayName = (prompt and prompt.ObjectText ~= "" and prompt.ObjectText) or entity.Name
return {
name = displayName,
rarity = rarityKey,
rank = rData.rank,
label = rData.label,
hex = rData.hex,
color = isUtilityTool and Color3.fromRGB(56, 189, 248) or rData.color,
price = priceVal,
isTool = isUtilityTool
}
end
local function isStealMonsterModel(model)
if not model or not model:IsA("Model") or not model.Parent then return false end
if Svc.Players:GetPlayerFromCharacter(model) ~= nil then return false end
local hum = model:FindFirstChildOfClass("Humanoid")
local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
if not root then return false end
local nl = model.Name:lower()
local pl = model.Parent and model.Parent.Name:lower() or ""
if nl:find("shop") or nl:find("merchant") or nl:find("vendor") or nl:find("dummy") or nl:find("mannequin") or nl:find("statue") or pl:find("lobby") or pl:find("shop") then
return false
end
if hum and hum.Health > 0 then
return true
end
if nl:find("monster") or nl:find("entity") or nl:find("hunter") or nl:find("killer") or nl:find("stalker") or nl:find("enemy") or nl:find("creature") or nl:find("locust") or pl:find("entit") or pl:find("monster") then
return true
end
return false
end
_M.classifySingleStealNode = function(desc)
if not desc or not desc.Parent then return end
if desc:IsA("Model") and not DiscoveredStealMonsters[desc] then
if isStealMonsterModel(desc) then
local mPart = desc:FindFirstChild("HumanoidRootPart") or desc.PrimaryPart or desc:FindFirstChildWhichIsA("BasePart")
if mPart then
DiscoveredStealMonsters[desc] = {part = mPart, name = desc.Name}
return
end
end
elseif desc:IsA("Humanoid") and desc.Parent and desc.Parent:IsA("Model") and not DiscoveredStealMonsters[desc.Parent] then
if isStealMonsterModel(desc.Parent) then
local mPart = desc.Parent:FindFirstChild("HumanoidRootPart") or desc.Parent.PrimaryPart or desc.Parent:FindFirstChildWhichIsA("BasePart")
if mPart then
DiscoveredStealMonsters[desc.Parent] = {part = mPart, name = desc.Parent.Name}
return
end
end
end
if desc:IsA("Model") or desc:IsA("BasePart") then
local nl = desc.Name:lower()
if nl:find("exit") or nl:find("escape") or nl:find("extract") then
local ePart = getTargetPart(desc)
if ePart and not DiscoveredStealExits[desc] then
DiscoveredStealExits[desc] = {part = ePart, kind = "EXIT"}
end
return
elseif nl:find("vent") and desc:IsA("Model") then
local vPart = getTargetPart(desc)
if vPart and not DiscoveredStealExits[desc] then
DiscoveredStealExits[desc] = {part = vPart, kind = "VENT"}
end
return
end
end
local entity = nil
local prompt = nil
if desc:IsA("ProximityPrompt") or desc:IsA("ClickDetector") then
if desc:IsA("ProximityPrompt") then
prompt = desc
end
entity = desc.Parent
if entity and entity.Parent and entity.Parent:IsA("Model") and not SafeRef.isWorkspace(entity.Parent) then
entity = entity.Parent
end
elseif desc:IsA("Tool") then
entity = desc
prompt = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
elseif (desc:IsA("StringValue") or desc:IsA("IntValue") or desc:IsA("NumberValue")) and desc.Parent then
local vl = desc.Name:lower()
if vl == "rarity" or vl == "worth" or vl == "sellvalue" or vl == "itemvalue" then
entity = desc.Parent
if entity.Parent and entity.Parent:IsA("Model") and not SafeRef.isWorkspace(entity.Parent) then
entity = entity.Parent
end
prompt = entity:FindFirstChildWhichIsA("ProximityPrompt", true)
end
elseif (desc:IsA("Model") or desc:IsA("BasePart")) and desc.Parent then
local pl = desc.Parent.Name:lower()
local hasTag = false
pcall(function()
for _, tag in ipairs(Svc.CollectionService:GetTags(desc)) do
local tl = tag:lower()
if tl:find("item") or tl:find("loot") or tl:find("steal") or tl:find("valuab") or tl:find("pickup") then
hasTag = true
break
end
end
end)
if hasTag or pl:find("item") or pl:find("loot") or pl:find("steal") or pl:find("pickup") or pl:find("drop") or pl:find("valuab") or pl:find("goods") or pl:find("collect")
or desc:GetAttribute("Rarity") ~= nil or desc:GetAttribute("Value") ~= nil or desc:GetAttribute("Price") ~= nil or desc:GetAttribute("Worth") ~= nil then
entity = desc
prompt = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
end
end
if not entity or SafeRef.isWorkspace(entity) or DiscoveredStealItems[entity] then return end
if entity:FindFirstChildOfClass("Humanoid") then return end
local cur = entity.Parent
while cur and not SafeRef.isWorkspace(cur) do
if cur:FindFirstChildOfClass("Humanoid") or cur:IsA("Backpack") then
return
end
cur = cur.Parent
end
local el = entity.Name:lower()
if el:find("door") or el:find("vent") or el:find("locker") or el:find("closet") or el:find("exit") or el:find("escape") or el:find("elevator") or el:find("shop") then
return
end
if prompt then
local act = (prompt.ActionText .. " " .. prompt.ObjectText):lower()
if act:find("open") or act:find("close") or act:find("hide") or act:find("vent") or act:find("door") or act:find("exit") or act:find("escape") then
return
end
end
local part = getTargetPart(entity)
if part then
local meta = detectStealItemMetadata(entity, prompt)
DiscoveredStealItems[entity] = {part = part, prompt = prompt, meta = meta}
end
end
_M.scanStealOrDieMapAsync = function(showNotification, onComplete)
if isStealScanning then
if onComplete then onComplete() end
return
end
isStealScanning = true
task.spawn(function()
table.clear(DiscoveredStealItems)
table.clear(DiscoveredStealMonsters)
table.clear(DiscoveredStealExits)
local descendants = Svc.Workspace:GetDescendants()
local total = #descendants
for i = 1, total do
if not running or Config.ActiveGameMode ~= "StealOrDie" then
isStealScanning = false
return
end
_M.classifySingleStealNode(descendants[i])
if i % 250 == 0 then
task.wait()
end
end
isStealScanning = false
if showNotification then
local counts = {Common = 0, Uncommon = 0, Rare = 0, Epic = 0, Mythic = 0, Legendary = 0, Secret = 0}
local totalItems = 0
local monsterCount = 0
for entity, info in pairs(DiscoveredStealItems) do
if entity.Parent then
totalItems = totalItems + 1
counts[info.meta.rarity] = (counts[info.meta.rarity] or 0) + 1
end
end
for m, _ in pairs(DiscoveredStealMonsters) do
if m.Parent then monsterCount = monsterCount + 1 end
end
local summary = string.format(
"\u{41B}\u{443}\u{442}: %d (Sec:%d | Leg:%d | Myth:%d | Epic:%d) | \u{41C}\u{43E}\u{43D}\u{441}\u{442}\u{440}\u{43E}\u{432}: %d",
totalItems, counts.Secret, counts.Legendary, counts.Mythic, counts.Epic, monsterCount
)
safeNotify("Steal or Die \u{2022} \u{421}\u{43A}\u{430}\u{43D}", summary, 4)
end
if onComplete then
onComplete()
end
end)
end
_M.syncStealVisuals = function()
if not running or Config.ActiveGameMode ~= "StealOrDie" then
_M.clearAllStealVisuals()
return
end
local minRank = StealMinRankMap[Config.StealMinRarity] or 1
for model, vis in pairs(StealMonsterVisuals) do
if not Config.StealMonsterESP or not model.Parent or not DiscoveredStealMonsters[model] then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
StealMonsterVisuals[model] = nil
end
end
if Config.StealMonsterESP then
for model, mInfo in pairs(DiscoveredStealMonsters) do
if model.Parent and mInfo.part and mInfo.part.Parent and not StealMonsterVisuals[model] then
local hl = Instance.new("Highlight")
hl.Name = "StealMonster_HL"
hl.Adornee = model
hl.FillColor = Color3.fromRGB(255, 35, 35)
hl.OutlineColor = Color3.fromRGB(255, 220, 220)
hl.FillTransparency = 0.35
hl.OutlineTransparency = 0
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "StealMonster_Tag"
bb.Adornee = mInfo.part
bb.Size = UDim2.new(0, 180, 0, 38)
bb.StudsOffset = Vector3.new(0, 3.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 5000
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(255, 70, 70)
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 11
lbl.TextStrokeTransparency = 0.1
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
StealMonsterVisuals[model] = {HL = hl, BB = bb, Label = lbl, Part = mInfo.part, Name = mInfo.name, lastDist = -1}
end
end
end
for entity, vis in pairs(StealItemVisuals) do
local info = DiscoveredStealItems[entity]
local passRarity = info and ((info.meta.rank >= minRank) or info.meta.isTool)
if not Config.StealItemsESP or not entity.Parent or not info or not info.part or not info.part.Parent or not passRarity then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
StealItemVisuals[entity] = nil
end
end
if Config.StealItemsESP then
local activeGlowCount = 0
for _, vis in pairs(StealItemVisuals) do
if vis.HL then activeGlowCount = activeGlowCount + 1 end
end
for entity, info in pairs(DiscoveredStealItems) do
local passRarity = (info.meta.rank >= minRank) or info.meta.isTool
if entity.Parent and info.part and info.part.Parent and passRarity and not StealItemVisuals[entity] then
local hl = nil
if (info.meta.rank >= 5 or info.meta.isTool) and activeGlowCount < 14 then
hl = Instance.new("Highlight")
hl.Name = "StealItem_HL"
hl.Adornee = entity
hl.FillColor = info.meta.color
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = (info.meta.rank >= 6) and 0.25 or 0.45
hl.OutlineTransparency = 0
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
activeGlowCount = activeGlowCount + 1
end
local bb = Instance.new("BillboardGui")
bb.Name = "StealItem_Tag"
bb.Adornee = info.part
bb.Size = UDim2.new(0, 185, 0, 38)
bb.StudsOffset = Vector3.new(0, 2.0, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 2500
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = info.meta.color
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = (info.meta.rank >= 6) and 11 or 10
lbl.TextStrokeTransparency = 0.15
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
StealItemVisuals[entity] = {HL = hl, BB = bb, Label = lbl, Part = info.part, Meta = info.meta, lastDist = -1}
end
end
end
for entity, vis in pairs(StealExitVisuals) do
if not Config.StealExitESP or not entity.Parent or not DiscoveredStealExits[entity] then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
StealExitVisuals[entity] = nil
end
end
if Config.StealExitESP then
for entity, exInfo in pairs(DiscoveredStealExits) do
if entity.Parent and exInfo.part and not StealExitVisuals[entity] then
local col = (exInfo.kind == "EXIT") and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(56, 189, 248)
local hl = nil
if exInfo.kind == "EXIT" then
hl = Instance.new("Highlight")
hl.Name = "StealExit_HL"
hl.Adornee = entity
hl.FillColor = col
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.4
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
end
local bb = Instance.new("BillboardGui")
bb.Name = "StealExit_Tag"
bb.Adornee = exInfo.part
bb.Size = UDim2.new(0, 140, 0, 32)
bb.StudsOffset = Vector3.new(0, 2.8, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 2500
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = col
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.15
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
StealExitVisuals[entity] = {HL = hl, BB = bb, Label = lbl, Part = exInfo.part, Kind = exInfo.kind, lastDist = -1}
end
end
end
end
_M.lastFullStealScanTick = 0
table.insert(threads, task.spawn(function()
while running do
task.wait(0.2)
if Config.ActiveGameMode == "StealOrDie" then
pcall(function()
if ((tick() - _M.lastFullStealScanTick) > 45 or next(DiscoveredStealItems) == nil) and not isStealScanning then
_M.lastFullStealScanTick = tick()
_M.scanStealOrDieMapAsync(false, _M.syncStealVisuals)
end
if Config.StealItemsESP or Config.StealMonsterESP or Config.StealExitESP then
_M.syncStealVisuals()
end
local myChar = getCharacter(LocalPlayer) or LocalPlayer.Character
local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart or myChar:FindFirstChild("Head"))
local sCam = Svc.Workspace.CurrentCamera
local myOriginPos = (myRoot and myRoot.Position) or (sCam and sCam.CFrame.Position)
if Config.StealMonsterESP then
for _, vis in pairs(StealMonsterVisuals) do
if vis.Part and vis.Part.Parent and vis.Label then
local dist = myOriginPos and math.floor((vis.Part.Position - myOriginPos).Magnitude) or 0
if vis.lastDist ~= dist then
vis.lastDist = dist
local dStr = myOriginPos and string.format("[%dm]", dist) or ""
vis.Label.Text = string.format("\u{1F479} \u{41C}\u{41E}\u{41D}\u{421}\u{422}\u{420} (%s)\n%s", vis.Name, dStr)
end
end
end
end
if Config.StealItemsESP then
for _, vis in pairs(StealItemVisuals) do
if vis.Part and vis.Part.Parent and vis.Label then
local dist = myOriginPos and math.floor((vis.Part.Position - myOriginPos).Magnitude) or 0
if vis.lastDist ~= dist then
vis.lastDist = dist
local tagPrefix = vis.Meta.isTool and "\u{1F527} [TOOL]" or ("[" .. vis.Meta.label .. "]")
local priceStr = (vis.Meta.price > 0) and (" $" .. vis.Meta.price) or ""
local dStr = myOriginPos and string.format("[%dm]", dist) or ""
vis.Label.Text = string.format("%s %s%s\n%s", tagPrefix, vis.Meta.name, priceStr, dStr)
end
end
end
end
if Config.StealExitESP then
for _, vis in pairs(StealExitVisuals) do
if vis.Part and vis.Part.Parent and vis.Label then
local dist = myOriginPos and math.floor((vis.Part.Position - myOriginPos).Magnitude) or 0
if vis.lastDist ~= dist then
vis.lastDist = dist
local title = (vis.Kind == "EXIT") and "\u{1F6AA} \u{412}\u{42B}\u{425}\u{41E}\u{414} (EXIT)" or "\u{1F300} \u{412}\u{415}\u{41D}\u{422}\u{418}\u{41B}\u{42F}\u{426}\u{418}\u{42F}"
local dStr = myOriginPos and string.format(" [%dm]", dist) or ""
vis.Label.Text = string.format("%s%s", title, dStr)
end
end
end
end
if Config.StealAutoCollect and myRoot then
for entity, info in pairs(DiscoveredStealItems) do
if entity.Parent and info.part and info.prompt and info.prompt.Enabled then
local dist = (info.part.Position - myRoot.Position).Magnitude
if dist <= (info.prompt.MaxActivationDistance + 3) then
triggerPrompt(info.prompt)
end
end
end
end
if Config.StealLootHUD then
local minRank = StealMinRankMap[Config.StealMinRarity] or 1
local sorted = {}
local counts = {Secret = 0, Legendary = 0, Mythic = 0, Epic = 0, Rare = 0, Uncommon = 0, Common = 0}
for entity, info in pairs(DiscoveredStealItems) do
if entity.Parent and info.part then
counts[info.meta.rarity] = (counts[info.meta.rarity] or 0) + 1
if info.meta.rank >= minRank or info.meta.isTool then
local d = myRoot and math.floor((info.part.Position - myRoot.Position).Magnitude) or 0
table.insert(sorted, {info = info, dist = d})
end
end
end
table.sort(sorted, function(a, b)
if a.info.meta.rank ~= b.info.meta.rank then
return a.info.meta.rank > b.info.meta.rank
end
if a.info.meta.price ~= b.info.meta.price then
return a.info.meta.price > b.info.meta.price
end
return a.dist < b.dist
end)
local lines = {
string.format(
"<b>\u{1F4CA} \u{41B}\u{423}\u{422}:</b> <font color='#FF00E6'>Sec:%d</font> | <font color='#F59E0B'>Leg:%d</font> | <font color='#EF4444'>Myth:%d</font> | <font color='#A855F7'>Epic:%d</font>\n<font color='#3B82F6'>Rare:%d</font> | <font color='#22C55E'>Uncom:%d</font> | <font color='#B9C0CC'>Com:%d</font>\n",
counts.Secret, counts.Legendary, counts.Mythic, counts.Epic, counts.Rare, counts.Uncommon, counts.Common
)
}
if #sorted == 0 then
lines[#lines + 1] = "<font color='#9CA3AF'>\u{41D}\u{435}\u{442} \u{43F}\u{440}\u{435}\u{434}\u{43C}\u{435}\u{442}\u{43E}\u{432} \u{432}\u{44B}\u{431}\u{440}\u{430}\u{43D}\u{43D}\u{43E}\u{439} \u{440}\u{435}\u{434}\u{43A}\u{43E}\u{441}\u{442}\u{438}...</font>"
else
local maxShow = math.min(#sorted, 10)
for i = 1, maxShow do
local item = sorted[i]
local m = item.info.meta
local priceTxt = (m.price > 0) and string.format(" ($%d)", m.price) or ""
lines[#lines + 1] = string.format(
"%d. <font color='%s'><b>[%s]</b></font> %s%s \u{2014} <b>%dm</b>",
i, m.hex, m.label, m.name, priceTxt, item.dist
)
end
end
showModeHUD("STEAL OR DIE \u{2022} \u{420}\u{410}\u{414}\u{410}\u{420} \u{41B}\u{423}\u{422}\u{410}", table.concat(lines, "\n"))
end
end)
end
end
end))
_M.buildStealOrDieMode = function(parent)
createButton(parent, "StealScanBtn", function()
_M.lastFullStealScanTick = tick()
_M.scanStealOrDieMapAsync(true, _M.syncStealVisuals)
end)
createFeatureCard(parent, "StealItemsESP", {
callback = function()
_M.syncStealVisuals()
end,
sub = {
{
type = "dropdown",
key = "StealMinRarity",
options = {"All (Common+)", "Uncommon+", "Rare+", "Epic+", "Mythic+", "Legendary+", "Secret Only"},
callback = function()
_M.syncStealVisuals()
end
}
}
})
createToggle(parent, "StealMonsterESP", function()
_M.syncStealVisuals()
end)
createToggle(parent, "StealExitESP", function()
_M.syncStealVisuals()
end)
createToggle(parent, "StealLootHUD", function(state)
if not state then
modeHUD.Visible = false
end
end)
createToggle(parent, "StealAutoCollect")
createButton(parent, "StealTpBestBtn", function()
local myRoot = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
local bestPart = nil
local bestRank = -1
local bestPrice = -1
local bestDist = math.huge
for entity, info in pairs(DiscoveredStealItems) do
if entity.Parent and info.part then
local d = myRoot and (myRoot.Position - info.part.Position).Magnitude or 0
if info.meta.rank > bestRank or (info.meta.rank == bestRank and info.meta.price > bestPrice) or (info.meta.rank == bestRank and info.meta.price == bestPrice and d < bestDist) then
bestRank = info.meta.rank
bestPrice = info.meta.price
bestDist = d
bestPart = info.part
end
end
end
if bestPart then
secureMove(bestPart.Position + Vector3.new(0, 3, 0))
else
safeNotify("Steal or Die", langStr("StealNoItemAlert"), 3)
end
end)
createButton(parent, "StealTpClosestBtn", function()
local myRoot = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if not myRoot then return end
local minRank = StealMinRankMap[Config.StealMinRarity] or 1
local closestPart = nil
local minDist = math.huge
for entity, info in pairs(DiscoveredStealItems) do
if entity.Parent and info.part and (info.meta.rank >= minRank or info.meta.isTool) then
local d = (myRoot.Position - info.part.Position).Magnitude
if d < minDist then
minDist = d
closestPart = info.part
end
end
end
if closestPart then
secureMove(closestPart.Position + Vector3.new(0, 3, 0))
else
safeNotify("Steal or Die", langStr("StealNoItemAlert"), 3)
end
end)
createButton(parent, "StealTpExitBtn", function()
local exitPart = nil
for entity, exInfo in pairs(DiscoveredStealExits) do
if entity.Parent and exInfo.part and exInfo.kind == "EXIT" then
exitPart = exInfo.part
break
end
end
if exitPart then
secureMove(exitPart.Position + Vector3.new(0, 3, 0))
else
safeNotify("Steal or Die", langStr("StealNoExitAlert"), 3)
end
end)
end
end)() end
do (function()
local DECheckpointVisuals = {}
_M.DEActiveRunToken = 0
local OriginalVehicleCollideCache = {}
local DECollisionAppliedModel = nil
_M.DECachedCheckpoints = {}
local DEDescendantConn = nil
local DEIsScanning = false
local DELastFullScanTick = 0
_M.disconnectDEListener = function()
if DEDescendantConn then
pcall(function() DEDescendantConn:Disconnect() end)
DEDescendantConn = nil
end
end
_M.setVehicleFlightNoClip = function(vehicleModel, enableNoClip)
if enableNoClip then
if not vehicleModel or not vehicleModel.Parent then return end
if DECollisionAppliedModel == vehicleModel then
return
end
_M.setVehicleFlightNoClip(nil, false)
rebuildVehiclePartCache(vehicleModel)
DECollisionAppliedModel = vehicleModel
for _, part in ipairs(CachedVehiclePartsList) do
if part and part.Parent then
if OriginalVehicleCollideCache[part] == nil then
OriginalVehicleCollideCache[part] = part.CanCollide
end
if part.CanCollide then
part.CanCollide = false
end
end
end
else
DECollisionAppliedModel = nil
for part, origCollide in pairs(OriginalVehicleCollideCache) do
if part and part.Parent then
pcall(function()
part.CanCollide = origCollide
end)
end
end
table.clear(OriginalVehicleCollideCache)
end
end
local DrivingEmpireRaces = {
["Auto Detect"] = { aliases = {}, laps = 1, minSec = 10, defaultSec = 25, cpPerLap = 12, lapStuds = 9000, cpDesc = "\u{410}\u{432}\u{442}\u{43E}-\u{43E}\u{43F}\u{440}\u{435}\u{434}\u{435}\u{43B}\u{435}\u{43D}\u{438}\u{435}", wrText = "\u{417}\u{430}\u{432}\u{438}\u{441}\u{438}\u{442} \u{43E}\u{442} \u{442}\u{440}\u{430}\u{441}\u{441}\u{44B}", avgText = "\u{410}\u{432}\u{442}\u{43E}-\u{440}\u{435}\u{436}\u{438}\u{43C}" },
["Drag Race (Vine Hill)"] = { aliases = {"drag", "vine", "strip"}, laps = 1, minSec = 5, defaultSec = 6, cpPerLap = 2, lapStuds = 1650, cpDesc = "1 \u{43A}\u{440}\u{443}\u{433} \u{2022} 2 \u{442}\u{43E}\u{447}\u{43A}\u{438} (\u{432}\u{43A}\u{43B}\u{44E}\u{447}\u{430}\u{44F} \u{444}\u{438}\u{43D}\u{438}\u{448})", wrText = "~4\u{2013}5+ \u{441}\u{435}\u{43A}", avgText = "6\u{2013}8 \u{441}\u{435}\u{43A}" },
["Highway Race"] = { aliases = {"highway", "hwy"}, laps = 1, minSec = 22, defaultSec = 25, cpPerLap = 12, lapStuds = 13500, cpDesc = "1 \u{43A}\u{440}\u{443}\u{433} \u{2022} \u{432}\u{434}\u{43E}\u{43B}\u{44C} \u{448}\u{43E}\u{441}\u{441}\u{435}", wrText = "~23\u{2013}25 \u{441}\u{435}\u{43A}", avgText = "1:30\u{2013}1:40" },
["Circuit Race (Joya Costa)"] = { aliases = {"circuit", "joya", "costa", "speedway"}, laps = 2, minSec = 125, defaultSec = 130, cpPerLap = 18, lapStuds = 14250, cpDesc = "2 \u{43A}\u{440}\u{443}\u{433}\u{430} (\u{43A}\u{43E}\u{43B}\u{44C}\u{446}\u{435}\u{432}\u{430}\u{44F} \u{442}\u{440}\u{430}\u{441}\u{441}\u{430})", wrText = "~127.1 \u{441}\u{435}\u{43A} (2:07.1)", avgText = "2:20\u{2013}2:40" },
["Cross Country Race"] = { aliases = {"cross", "country"}, laps = 1, minSec = 125, defaultSec = 132, cpPerLap = 45, lapStuds = 34000, cpDesc = "1 \u{43A}\u{440}\u{443}\u{433} (\u{43F}\u{43E}\u{447}\u{442}\u{438} \u{432}\u{441}\u{44F} \u{43A}\u{430}\u{440}\u{442}\u{430})", wrText = "~128\u{2013}130 \u{441}\u{435}\u{43A}", avgText = "3:30\u{2013}4:15" },
["Drawbridge Sprint"] = { aliases = {"drawbridge", "bridge", "sprint"}, laps = 1, minSec = 72, defaultSec = 76, cpPerLap = 22, lapStuds = 16500, cpDesc = "1 \u{43A}\u{440}\u{443}\u{433} (\u{43C}\u{43E}\u{441}\u{442} + \u{433}\u{43E}\u{440}\u{43E}\u{434})", wrText = "~74.1 \u{441}\u{435}\u{43A} (1:14.1)", avgText = "1:20\u{2013}1:40" },
["Rush Hour"] = { aliases = {"rush", "hour", "wayfort", "downtown"}, laps = 1, minSec = 22, defaultSec = 26, cpPerLap = 14, lapStuds = 7200, cpDesc = "1 \u{43A}\u{440}\u{443}\u{433} (Wayfort)", wrText = "~23\u{2013}31 \u{441}\u{435}\u{43A}", avgText = "40\u{2013}60 \u{441}\u{435}\u{43A}" },
["Sandy Shores"] = { aliases = {"sandy", "shores", "island", "offroad"}, laps = 3, minSec = 65, defaultSec = 75, cpPerLap = 11, lapStuds = 6200, cpDesc = "3 \u{43A}\u{440}\u{443}\u{433}\u{430} (\u{43E}\u{441}\u{442}\u{440}\u{43E}\u{432} \u{43E}\u{444}\u{444}\u{440}\u{43E}\u{443}\u{434})", wrText = "\u{417}\u{430}\u{432}\u{438}\u{441}\u{438}\u{442} \u{43E}\u{442} \u{432}\u{435}\u{440}\u{441}\u{438}\u{438}", avgText = "3 \u{43A}\u{440}\u{443}\u{433}\u{430} \u{43F}\u{43E} \u{43E}\u{441}\u{442}\u{440}\u{43E}\u{432}\u{443}" }
}
local DERaceDropdownOrder = {
"Drag Race (Vine Hill)", "Highway Race", "Circuit Race (Joya Costa)",
"Cross Country Race", "Drawbridge Sprint", "Rush Hour", "Sandy Shores", "Auto Detect"
}
_M.clearAllDEVisuals = function()
for _, v in pairs(DECheckpointVisuals) do
pcall(function()
if v.Box then v.Box:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(DECheckpointVisuals)
end
local function getSelectedRaceData()
return DrivingEmpireRaces[Config.DERaceSelect] or DrivingEmpireRaces["Auto Detect"]
end
local CachedLapHudLabel = nil
local LastLapHudScanTick = 0
local function parseLapText(txt)
if not txt or txt == "" or #txt > 24 then return nil, nil end
local tl = utf8Lower(txt)
if tl:find("lap") or tl:find("\u{43A}\u{440}\u{443}\u{433}") then
local cur, tot = tl:match("(%d+)%s*/%s*(%d+)")
if cur and tot then
local cNum, tNum = tonumber(cur), tonumber(tot)
if cNum and tNum and tNum >= 1 and tNum <= 20 and cNum >= 1 and cNum <= tNum then
return cNum, tNum
end
end
end
return nil, nil
end
local function readDrivingEmpireLapHUD()
if CachedLapHudLabel and CachedLapHudLabel.Parent and CachedLapHudLabel.Visible then
local c, t = parseLapText(CachedLapHudLabel.Text)
if c and t then return c, t end
end
if (tick() - LastLapHudScanTick) < 1.5 then return nil, nil end
LastLapHudScanTick = tick()
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil, nil end
for _, obj in ipairs(pg:GetDescendants()) do
if obj:IsA("TextLabel") and obj.Visible and obj.Text ~= "" and #obj.Text <= 24 then
local c, t = parseLapText(obj.Text)
if c and t then
CachedLapHudLabel = obj
return c, t
end
end
end
return nil, nil
end
local function getTargetTotalLaps()
local override = tonumber(Config.DELapsCount) or 0
if override >= 1 then return math.floor(override) end
local _, hudTotal = readDrivingEmpireLapHUD()
if hudTotal and hudTotal >= 1 then return hudTotal end
local rData = getSelectedRaceData()
return rData.laps or 1
end
local function enforceDERecordMinimum(notifyUser)
local rData = getSelectedRaceData()
local baseLaps = math.max(1, rData.laps or 1)
local targetLaps = getTargetTotalLaps()
local minAllowed = math.max(5, math.floor((rData.minSec or 10) * (targetLaps / baseLaps)))
local current = tonumber(Config.DERecordSeconds) or rData.defaultSec
if current < minAllowed then
Config.DERecordSeconds = minAllowed
refreshAllTranslations()
if notifyUser then
safeNotify("Driving Empire", langStr("DEMinClampAlert") .. tostring(minAllowed) .. " \u{441}\u{435}\u{43A}", 3)
end
end
return Config.DERecordSeconds, minAllowed
end
local function isCheckpointVisuallyActive(part, cpModel)
if not part or not part.Parent then return false end
if part.CanTouch and part.Transparency < 0.95 then return true end
local target = cpModel or part
for _, d in ipairs(target:GetChildren()) do
if (d:IsA("ParticleEmitter") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("PointLight") or d:IsA("SpotLight")) and d.Enabled then
return true
elseif d:IsA("BasePart") and d.Transparency < 0.92 and d.Name:lower() ~= "hitbox" then
return true
end
end
return part.CanTouch
end
local function resolveBestCheckpointHitbox(inst)
if not inst or not inst.Parent then return nil, nil, nil, nil end
local model = inst:IsA("Model") and inst or nil
if not model and inst.Parent and inst.Parent:IsA("Model") and not SafeRef.isWorkspace(inst.Parent) then
local pn = inst.Parent.Name:lower()
if pn:find("check") or pn:find("gate") or pn:find("ring") or pn:find("finish") or pn:match("^%d+$") then
model = inst.Parent
end
end
if model then
local touchPart = nil
local triggerPart = nil
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("BasePart") then
if d:FindFirstChildOfClass("TouchTransmitter") then
touchPart = d
break
end
local dl = d.Name:lower()
if dl:find("hit") or dl:find("touch") or dl:find("trig") or dl:find("zone") or dl:find("center") or (not d.CanCollide and d.Transparency > 0 and d.Transparency < 0.98) then
triggerPart = d
end
end
end
local bboxCF, bboxSize = model:GetBoundingBox()
local chosenPart = touchPart or triggerPart or getTargetPart(model)
if chosenPart then
local bottomY = bboxCF.Position.Y - (bboxSize.Y * 0.5)
local exactPos = Vector3.new(bboxCF.Position.X, chosenPart.Position.Y, bboxCF.Position.Z)
return chosenPart, exactPos, model, bottomY
end
end
if inst:IsA("BasePart") then
local bottomY = inst.Position.Y - (inst.Size.Y * 0.5)
return inst, inst.Position, nil, bottomY
end
return nil, nil, nil, nil
end
local function makeCheckpointKey(part, pos)
local p = pos or part.Position
return string.format("%s_%d_%d_%d", part.Name, math.floor(p.X / 10), math.floor(p.Y / 10), math.floor(p.Z / 10))
end
local function evaluateSingleCheckpointNode(rawInst, rData, seenEntities, outList)
if not rawInst or not rawInst.Parent then return end
if isLocalCharPart(rawInst) or isLocalVehiclePart(rawInst) then return end
local targetObj = nil
local priorityBoost = 10
local forcedOrder = nil
if rawInst:IsA("Beam") and rawInst.Enabled then
local bName = rawInst.Name:lower()
local pName = rawInst.Parent and rawInst.Parent.Name:lower() or ""
if bName:find("race") or bName:find("check") or bName:find("way") or pName:find("race") or pName:find("check") then
if rawInst.Attachment1 and rawInst.Attachment1.Parent and rawInst.Attachment1.Parent:IsA("BasePart") then
targetObj = rawInst.Attachment1.Parent
priorityBoost = 60
forcedOrder = 1
end
end
elseif (rawInst:IsA("Highlight") or rawInst:IsA("SelectionBox") or rawInst:IsA("BillboardGui")) and rawInst.Adornee then
local iname = rawInst.Name:lower()
if iname:find("check") or iname:find("race") or iname:find("finish") or iname:find("gate") then
targetObj = rawInst.Adornee
priorityBoost = 50
forcedOrder = 1
end
elseif rawInst:IsA("BasePart") then
local nl = rawInst.Name:lower()
local pl = rawInst.Parent and rawInst.Parent.Name:lower() or ""
local gpl = (rawInst.Parent and rawInst.Parent.Parent) and rawInst.Parent.Parent.Name:lower() or ""
local inRaceFolder = pl:find("checkpoint") or pl:find("activerace") or pl:find("race_") or pl:find("gates")
or gpl:find("checkpoint") or gpl:find("activerace") or gpl:find("races")
local isCpPart = nl:find("checkpoint") or nl:find("finishline") or nl:find("finish_line")
or (nl == "finish") or (nl:match("^cp%d+$")) or (nl:match("^checkpoint%d+$"))
or (inRaceFolder and (nl:match("^%d+$") or nl:find("gate") or nl:find("ring") or nl:find("goal") or rawInst:FindFirstChildOfClass("TouchTransmitter") ~= nil))
if isCpPart then
targetObj = rawInst
priorityBoost = inRaceFolder and 20 or 10
end
end
if not targetObj or not targetObj.Parent then return end
if isLocalCharPart(targetObj) or isLocalVehiclePart(targetObj) then return end
local part, centerPos, cpModel, bottomY = resolveBestCheckpointHitbox(targetObj)
if not part or not part.Parent then return end
local keyEntity = cpModel or part
if seenEntities[keyEntity] then return end
local nl = part.Name:lower()
local mn = cpModel and cpModel.Name:lower() or ""
local pl = part.Parent and part.Parent.Name:lower() or ""
local gpl = (part.Parent and part.Parent.Parent) and part.Parent.Parent.Name:lower() or ""
local fullPath = (nl .. " " .. mn .. " " .. pl .. " " .. gpl)
if (fullPath:find("join") or fullPath:find("lobby")) and not fullPath:find("finish") then return end
if nl:find("start") and not nl:find("finish") and not fullPath:find("checkpoint") and not fullPath:find("active") then return end
seenEntities[keyEntity] = true
local isFinish = fullPath:find("finish") or fullPath:find("goal") or nl == "end" or mn == "end"
local num = forcedOrder
if not num then
num = tonumber(mn:match("(%d+)")) or tonumber(nl:match("(%d+)")) or tonumber(pl:match("(%d+)"))
end
if isFinish then
num = 999999
elseif not num then
num = 50000
end
local aliasMatch = 0
for _, al in ipairs(rData.aliases) do
if fullPath:find(al) then
aliasMatch = 10
break
end
end
local hasTouch = part:FindFirstChildOfClass("TouchTransmitter") ~= nil
local isActive = isCheckpointVisuallyActive(part, cpModel)
local posNow = centerPos or part.Position
table.insert(outList, {
part = part,
model = cpModel,
bottomY = bottomY or (part.Position.Y - part.Size.Y * 0.5),
posKey = makeCheckpointKey(part, posNow),
capturedPos = posNow,
order = num,
isFinish = isFinish,
isActive = isActive,
score = priorityBoost + aliasMatch + (hasTouch and 8 or 0) + (isActive and 15 or -20),
name = isFinish and "FINISH" or ("CP #" .. tostring(num < 50000 and num or (#outList + 1)))
})
end
local function refreshDrivingEmpireCacheAsync(onDone)
if DEIsScanning then
if onDone then onDone(_M.DECachedCheckpoints) end
return
end
DEIsScanning = true
DELastFullScanTick = tick()
task.spawn(function()
local newFound = {}
local seenEntities = {}
local rData = getSelectedRaceData()
for _, tagName in ipairs({"Checkpoint", "RaceCheckpoint", "FinishLine", "RaceGate"}) do
pcall(function()
for _, tagged in ipairs(Svc.CollectionService:GetTagged(tagName)) do
evaluateSingleCheckpointNode(tagged, rData, seenEntities, newFound)
end
end)
end
local descendants = Svc.Workspace:GetDescendants()
local total = #descendants
for i = 1, total do
if not running or Config.ActiveGameMode ~= "DrivingEmpire" then
DEIsScanning = false
return
end
evaluateSingleCheckpointNode(descendants[i], rData, seenEntities, newFound)
if i % 1200 == 0 then
task.wait()
end
end
table.sort(newFound, function(a, b)
if a.isActive ~= b.isActive then return a.isActive end
if a.order ~= b.order then return a.order < b.order end
return a.score > b.score
end)
_M.DECachedCheckpoints = newFound
DEIsScanning = false
if onDone then onDone(_M.DECachedCheckpoints) end
end)
end
local function getFastDrivingEmpireCheckpoints()
local rData = getSelectedRaceData()
local alive = {}
local seenEntities = {}
for _, cp in ipairs(_M.DECachedCheckpoints) do
if cp.part and cp.part.Parent then
local keyEntity = cp.model or cp.part
if not seenEntities[keyEntity] then
seenEntities[keyEntity] = true
local posNow = cp.part.Position
cp.posKey = makeCheckpointKey(cp.part, posNow)
cp.capturedPos = posNow
cp.isActive = isCheckpointVisuallyActive(cp.part, cp.model)
table.insert(alive, cp)
end
end
end
local char = getCharacter(LocalPlayer)
if char then
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("Beam") and d.Enabled then
evaluateSingleCheckpointNode(d, rData, seenEntities, alive)
end
end
end
table.sort(alive, function(a, b)
if a.isActive ~= b.isActive then return a.isActive end
if a.order ~= b.order then return a.order < b.order end
return a.score > b.score
end)
_M.DECachedCheckpoints = alive
if #alive == 0 and (tick() - DELastFullScanTick) > 3.0 and not DEIsScanning then
refreshDrivingEmpireCacheAsync(nil)
end
return alive
end
local function ensureDECheckpointListener()
if DEDescendantConn then return end
DEDescendantConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if not running or Config.ActiveGameMode ~= "DrivingEmpire" then return end
if desc:IsA("BasePart") then
if desc.CanCollide or desc.Transparency >= 0.96 then return end
local nl = desc.Name:lower()
if not (nl:find("check") or nl:find("finish") or nl:find("gate") or nl:find("ring") or nl:find("goal") or nl:match("^cp%d+$") or nl:match("^%d+$")) then
return
end
elseif not (desc:IsA("Beam") or desc:IsA("Highlight") or desc:IsA("SelectionBox") or desc:IsA("BillboardGui")) then
return
end
local seen = {}
for _, cp in ipairs(_M.DECachedCheckpoints) do
seen[cp.model or cp.part] = true
end
evaluateSingleCheckpointNode(desc, getSelectedRaceData(), seen, _M.DECachedCheckpoints)
end)
end
local function updateDECheckpointsESP(cpList)
if not Config.DEShowCheckpointsESP or not running or Config.ActiveGameMode ~= "DrivingEmpire" then
_M.clearAllDEVisuals()
return
end
cpList = cpList or getFastDrivingEmpireCheckpoints()
local activeSet = {}
for _, cp in ipairs(cpList) do
activeSet[cp.part] = cp
end
for part, vis in pairs(DECheckpointVisuals) do
if not part.Parent or not activeSet[part] then
pcall(function()
if vis.Box then vis.Box:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
DECheckpointVisuals[part] = nil
end
end
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
for idx, cp in ipairs(cpList) do
if idx <= 25 then
local vis = DECheckpointVisuals[cp.part]
if not vis then
local col = cp.isFinish and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(6, 182, 212)
local box = Instance.new("SelectionBox")
box.Name = "DE_CP_Box"
box.Adornee = cp.model or cp.part
box.Color3 = col
box.LineThickness = 0.06
box.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "DE_CP_Tag"
bb.Adornee = cp.part
bb.Size = UDim2.new(0, 150, 0, 34)
bb.StudsOffset = Vector3.new(0, 4, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 10000
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = col
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.15
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
vis = {Box = box, BB = bb, Label = lbl, CP = cp, lastDist = -1}
DECheckpointVisuals[cp.part] = vis
end
if vis and myRoot then
local dist = math.floor((cp.part.Position - myRoot.Position).Magnitude)
if vis.lastDist ~= dist then
vis.lastDist = dist
vis.Label.Text = string.format("\u{1F3C1} %s [%dm]", cp.isFinish and "\u{424}\u{418}\u{41D}\u{418}\u{428}" or ("\u{427}\u{415}\u{41A}\u{41F}\u{41E}\u{418}\u{41D}\u{422} #" .. idx), dist)
end
end
end
end
end
local function isRoadSurfaceHit(hit)
if not hit or not hit.Instance then return false end
local mat = hit.Material
if mat == Enum.Material.Asphalt or mat == Enum.Material.Concrete or mat == Enum.Material.Pavement or mat == Enum.Material.Cobblestone then
return true
end
local nl = hit.Instance.Name:lower()
local pl = hit.Instance.Parent and hit.Instance.Parent.Name:lower() or ""
if nl:find("road") or nl:find("street") or nl:find("highway") or nl:find("asphalt") or nl:find("bridge") or nl:find("track") or nl:find("lane") or nl:find("tunnel")
or pl:find("road") or pl:find("highway") or pl:find("street") or pl:find("bridge") or pl:find("track") or pl:find("tunnel") then
return true
end
return false
end
local function sampleSmartRoadFloor(x, refY, z, rayParams)
local upHit = Svc.Workspace:Raycast(Vector3.new(x, refY + 2.0, z), Vector3.new(0, 42, 0), rayParams)
local startY, dropDist
if upHit and upHit.Instance and (upHit.Instance.CanCollide or upHit.Instance:IsA("Terrain")) then
startY = upHit.Position.Y - 1.0
dropDist = 55
else
startY = refY + 85.0
dropDist = 220
end
local downHit = Svc.Workspace:Raycast(Vector3.new(x, startY, z), Vector3.new(0, -dropDist, 0), rayParams)
if downHit and downHit.Instance and (downHit.Instance.CanCollide or downHit.Instance:IsA("Terrain")) then
return downHit.Position.Y, isRoadSurfaceHit(downHit), (upHit ~= nil)
end
return nil, false, (upHit ~= nil)
end
local function getCheckpointRoadFloorY(cpEntry, rayParams)
local cpPart = cpEntry.part
local hitY = sampleSmartRoadFloor(cpPart.Position.X, cpPart.Position.Y, cpPart.Position.Z, rayParams)
return hitY or (cpPart.Position.Y - 2.0)
end
local function computeRoadFollowingDirection(curPos, targetPos, fallbackDir, currentRoadY, cpRoadY, rayParams)
local flatToTarget = Vector3.new(targetPos.X - curPos.X, 0, targetPos.Z - curPos.Z)
local dist = flatToTarget.Magnitude
if dist < 2 then return fallbackDir, currentRoadY end
local directDir = flatToTarget.Unit
if dist <= 42 then
local nearFloorY = sampleSmartRoadFloor(targetPos.X, targetPos.Y, targetPos.Z, rayParams)
return directDir, nearFloorY or cpRoadY
end
local angles = {0, -22, 22}
local bestDir = directDir
local bestScore = -99999
local lookaheadRoadY = currentRoadY
local expectedSlopeY = currentRoadY + (cpRoadY - currentRoadY) * math.min(1, 38 / dist)
for _, deg in ipairs(angles) do
local candDir
if deg == 0 then
candDir = directDir
else
local rad = math.rad(deg)
local cosA, sinA = math.cos(rad), math.sin(rad)
local rawCand = Vector3.new(directDir.X * cosA - directDir.Z * sinA, 0, directDir.X * sinA + directDir.Z * cosA)
candDir = (rawCand.Magnitude > 0.001) and rawCand.Unit or directDir
end
local probePos = curPos + (candDir * 38)
local gY, isRoad, inTunnel = sampleSmartRoadFloor(probePos.X, math.max(curPos.Y, expectedSlopeY), probePos.Z, rayParams)
local alignScore = candDir:Dot(directDir) * 35
local roadBonus = (isRoad or inTunnel) and 45 or 0
local roofPenalty = (gY and (gY - expectedSlopeY) > 28) and -75 or 0
local totalScore = alignScore + roadBonus + roofPenalty
if totalScore > bestScore then
bestScore = totalScore
bestDir = candDir
if gY and (gY - expectedSlopeY) <= 28 then
lookaheadRoadY = gY
end
end
end
return bestDir, lookaheadRoadY
end
local function getActiveBeamTargetPart()
local char = getCharacter(LocalPlayer)
if char then
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("Beam") and d.Enabled and d.Attachment1 and d.Attachment1.Parent and d.Attachment1.Parent:IsA("BasePart") then
local bn = d.Name:lower()
local pn = d.Parent and d.Parent.Name:lower() or ""
if bn:find("race") or bn:find("check") or bn:find("way") or pn:find("race") or pn:find("check") then
return d.Attachment1.Parent
end
end
end
end
local _, _, vehModel = getVehicleData()
if vehModel then
for _, d in ipairs(vehModel:GetDescendants()) do
if d:IsA("Beam") and d.Enabled and d.Attachment1 and d.Attachment1.Parent and d.Attachment1.Parent:IsA("BasePart") then
local bn = d.Name:lower()
local pn = d.Parent and d.Parent.Name:lower() or ""
if bn:find("race") or bn:find("check") or bn:find("way") or pn:find("race") or pn:find("check") then
return d.Attachment1.Parent
end
end
end
end
return nil
end
local function touchCheckpointDuringFlight(cpEntry, refPart, rootPart)
if not firetouchinterest or not cpEntry or not cpEntry.part or not cpEntry.part.Parent then return end
pcall(function()
local touchTargets = {cpEntry.part}
if cpEntry.model then
for _, d in ipairs(cpEntry.model:GetDescendants()) do
if d:IsA("BasePart") and d ~= cpEntry.part and d:FindFirstChildOfClass("TouchTransmitter") then
table.insert(touchTargets, d)
end
end
end
local carParts = {refPart}
if rootPart and rootPart ~= refPart then table.insert(carParts, rootPart) end
for i = 1, math.min(8, #CachedVehiclePartsList) do
local p = CachedVehiclePartsList[i]
if p and p.Parent then table.insert(carParts, p) end
end
for _, tPart in ipairs(touchTargets) do
for _, cPart in ipairs(carParts) do firetouchinterest(cPart, tPart, 0) end
end
for _, tPart in ipairs(touchTargets) do
for _, cPart in ipairs(carParts) do firetouchinterest(cPart, tPart, 1) end
end
end)
end
local function startDrivingEmpireRunner()
_M.DEActiveRunToken = _M.DEActiveRunToken + 1
local myToken = _M.DEActiveRunToken
ensureDECheckpointListener()
refreshDrivingEmpireCacheAsync(nil)
task.spawn(function()
local targetSec, minSec = enforceDERecordMinimum(true)
local rData = getSelectedRaceData()
local seat, rootPart, vehicleModel = getVehicleData()
if not seat or not rootPart then
safeNotify("Driving Empire", langStr("DENotInCarAlert"), 4)
end
local runStartTime = tick()
local currentLap = 1
local totalLaps = getTargetTotalLaps()
local touchedThisLap = 0
local totalTouchedAllLaps = 0
local takenCheckpointKeys = {}
local smoothedSpeed = 60
local lastHudUpdate = 0
local lastListRefresh = 0
local lastNavTick = 0
local cachedCpList = {}
local activeTargetKey = nil
local activeTargetStartTick = 0
local activeTargetWasActive = false
local passOscillationPhase = 0
local lastValidRoadY = (seat and seat.Position.Y or 10) - 3.0
local cachedLookaheadRoadY = lastValidRoadY
local cachedNavDir = nil
local cachedCarModel = nil
local cachedSeatClearance = 3.0
local cachedSeatToPivot = CFrame.identity
local sharedRayParams = RaycastParams.new()
sharedRayParams.FilterType = Enum.RaycastFilterType.Exclude
sharedRayParams.IgnoreWater = true
while running and Config.ActiveGameMode == "DrivingEmpire" and Config.DERecordActive and _M.DEActiveRunToken == myToken do
local dt = Svc.RunService.Heartbeat:Wait()
dt = math.clamp(dt, 0.001, 0.08)
targetSec, minSec = enforceDERecordMinimum(false)
rData = getSelectedRaceData()
local hudCurLap, hudTotLap = readDrivingEmpireLapHUD()
local configuredLaps = getTargetTotalLaps()
totalLaps = math.max(configuredLaps, hudTotLap or 1)
if hudCurLap and hudCurLap > currentLap and hudCurLap <= totalLaps then
currentLap = hudCurLap
touchedThisLap = 0
table.clear(takenCheckpointKeys)
activeTargetKey = nil
end
seat, rootPart, vehicleModel = getVehicleData()
local char = getCharacter(LocalPlayer)
local charRoot = char and char:FindFirstChild("HumanoidRootPart")
local refPart = seat or rootPart or charRoot
if vehicleModel and vehicleModel ~= cachedCarModel then
cachedCarModel = vehicleModel
local bboxCF, bboxSize = vehicleModel:GetBoundingBox()
local carBottomY = bboxCF.Position.Y - (bboxSize.Y * 0.5)
cachedSeatClearance = refPart and math.clamp(refPart.Position.Y - carBottomY, 1.8, 5.2) or 3.0
if refPart then
cachedSeatToPivot = refPart.CFrame:ToObjectSpace(vehicleModel:GetPivot())
lastValidRoadY = refPart.Position.Y - cachedSeatClearance
cachedLookaheadRoadY = lastValidRoadY
end
end
if (tick() - lastListRefresh) >= 0.15 then
lastListRefresh = tick()
cachedCpList = getFastDrivingEmpireCheckpoints()
if Config.DEShowCheckpointsESP then
updateDECheckpointsESP(cachedCpList)
end
end
local beamTarget = getActiveBeamTargetPart()
if beamTarget and beamTarget.Parent then
for _, cp in ipairs(cachedCpList) do
if cp.part == beamTarget or (cp.model and beamTarget:IsDescendantOf(cp.model)) then
if takenCheckpointKeys[cp.posKey] then
takenCheckpointKeys[cp.posKey] = nil
end
cp.isActive = true
break
end
end
end
local nextIdx = nil
for idx, cp in ipairs(cachedCpList) do
if cp.part and cp.part.Parent and not takenCheckpointKeys[cp.posKey] then
nextIdx = idx
break
end
end
if not nextIdx and #cachedCpList > 0 and touchedThisLap > 0 and currentLap < totalLaps then
currentLap = currentLap + 1
touchedThisLap = 0
table.clear(takenCheckpointKeys)
activeTargetKey = nil
nextIdx = 1
end
local elapsed = tick() - runStartTime
if not refPart or not nextIdx then
_M.setVehicleFlightNoClip(vehicleModel, false)
activeTargetKey = nil
if refPart then
lastValidRoadY = refPart.Position.Y - cachedSeatClearance
cachedLookaheadRoadY = lastValidRoadY
end
if (tick() - lastHudUpdate) >= 0.25 then
lastHudUpdate = tick()
showModeHUD(
"DRIVING EMPIRE \u{2022} \u{41F}\u{41E}\u{41B}\u{415}\u{422} \u{41D}\u{410}\u{414} \u{414}\u{41E}\u{420}\u{41E}\u{413}\u{41E}\u{419}",
string.format(
"\u{422}\u{440}\u{430}\u{441}\u{441}\u{430}: <b>%s</b> | \u{41A}\u{440}\u{443}\u{433}: <b>%d/%d</b>\n\u{426}\u{435}\u{43B}\u{44C}: <font color='#4ADE80'><b>%.1f \u{441}\u{435}\u{43A}</b></font> (\u{41C}\u{438}\u{43D}: %d \u{441}\u{435}\u{43A})\n\u{41F}\u{440}\u{43E}\u{439}\u{434}\u{435}\u{43D}\u{43E} \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{43E}\u{432}: <b>%d</b>\n\u{421}\u{442}\u{430}\u{442}\u{443}\u{441}: <font color='#FBBF24'>%s</font>",
Config.DERaceSelect, currentLap, totalLaps, targetSec, minSec, totalTouchedAllLaps,
not refPart and "\u{421}\u{44F}\u{434}\u{44C}\u{442}\u{435} \u{432} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{443}!" or "\u{41E}\u{436}\u{438}\u{434}\u{430}\u{43D}\u{438}\u{435} \u{441}\u{442}\u{430}\u{440}\u{442}\u{430} / \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{430}..."
)
)
end
else
if vehicleModel then
_M.setVehicleFlightNoClip(vehicleModel, true)
end
local currentCP = cachedCpList[nextIdx]
local cpPart = currentCP.part
if activeTargetKey ~= currentCP.posKey then
activeTargetKey = currentCP.posKey
activeTargetStartTick = tick()
activeTargetWasActive = isCheckpointVisuallyActive(cpPart, currentCP.model)
passOscillationPhase = 0
end
local remainingUntakenOnLapList = {}
for j = nextIdx, #cachedCpList do
local c = cachedCpList[j]
if c.part and c.part.Parent and not takenCheckpointKeys[c.posKey] then
table.insert(remainingUntakenOnLapList, c)
end
end
local remainingOnLap = #remainingUntakenOnLapList
local isLastLap = (currentLap >= totalLaps)
local isLastPointOfLap = currentCP.isFinish or (remainingOnLap == 1 and touchedThisLap + 1 >= rData.cpPerLap and #cachedCpList > 1)
local isFinalRaceFinish = isLastLap and isLastPointOfLap
local ignoreList = {cpPart}
if char then table.insert(ignoreList, char) end
if vehicleModel then table.insert(ignoreList, vehicleModel) end
if currentCP.model then table.insert(ignoreList, currentCP.model) end
sharedRayParams.FilterDescendantsInstances = ignoreList
local hoverOffset = Config.DEHoverHeight or 6
local cpRoadY = getCheckpointRoadFloorY(currentCP, sharedRayParams)
local horizDistNow = Vector2.new(cpPart.Position.X - refPart.Position.X, cpPart.Position.Z - refPart.Position.Z).Magnitude
local gatePassHeight = cpRoadY + cachedSeatClearance + hoverOffset
if horizDistNow <= 32 then
local centerTriggerY = math.max(cpRoadY + cachedSeatClearance + 0.6, cpPart.Position.Y)
gatePassHeight = math.min(gatePassHeight, centerTriggerY)
end
local targetPoint = Vector3.new(cpPart.Position.X, gatePassHeight, cpPart.Position.Z)
local toCpFlat = Vector3.new(targetPoint.X - refPart.Position.X, 0, targetPoint.Z - refPart.Position.Z)
local forwardFlat = (toCpFlat.Magnitude > 0.2) and toCpFlat.Unit or Vector3.new(refPart.CFrame.LookVector.X, 0, refPart.CFrame.LookVector.Z).Unit
local remainingTime = math.max(0.15, targetSec - elapsed)
local holdingBeforeFinish = false
if isFinalRaceFinish and (targetSec - elapsed) > 0.35 then
local holdPoint = targetPoint - (forwardFlat * 16)
local holdFloorY = sampleSmartRoadFloor(holdPoint.X, cpRoadY, holdPoint.Z, sharedRayParams) or cpRoadY
targetPoint = Vector3.new(holdPoint.X, holdFloorY + cachedSeatClearance + hoverOffset, holdPoint.Z)
holdingBeforeFinish = true
elseif not holdingBeforeFinish and horizDistNow <= 12 then
passOscillationPhase = passOscillationPhase + (dt * 9.0)
local sweepOffset = math.sin(passOscillationPhase) * 7.5
targetPoint = targetPoint + (forwardFlat * sweepOffset)
end
local distToTarget = (targetPoint - refPart.Position).Magnitude
local distLeftOnCurrentLap = distToTarget
if remainingOnLap > 1 then
for k = 1, remainingOnLap - 1 do
local pA = remainingUntakenOnLapList[k].part.Position
local pB = remainingUntakenOnLapList[k + 1].part.Position
distLeftOnCurrentLap = distLeftOnCurrentLap + (pB - pA).Magnitude
end
elseif not isLastPointOfLap then
local cpsLeftOnLap = math.max(0, rData.cpPerLap - touchedThisLap - 1)
local avgSeg = rData.lapStuds / math.max(1, rData.cpPerLap)
distLeftOnCurrentLap = distToTarget + (cpsLeftOnLap * avgSeg)
end
local futureFullLaps = math.max(0, totalLaps - currentLap)
local totalRemainingRaceDist = distLeftOnCurrentLap + (futureFullLaps * rData.lapStuds)
local desiredSpeed = totalRemainingRaceDist / remainingTime
if holdingBeforeFinish then
desiredSpeed = math.clamp(distToTarget / math.max(0.25, (targetSec - elapsed) * 0.65), 18, 320)
elseif horizDistNow <= 14 then
desiredSpeed = math.clamp(desiredSpeed, 55, 180)
else
desiredSpeed = math.clamp(desiredSpeed, 35, 650)
end
smoothedSpeed = smoothedSpeed + (desiredSpeed - smoothedSpeed) * math.min(1, dt * 8)
if (tick() - lastNavTick) >= 0.08 or cachedNavDir == nil then
lastNavTick = tick()
local curGroundY = sampleSmartRoadFloor(refPart.Position.X, math.max(refPart.Position.Y, cpRoadY), refPart.Position.Z, sharedRayParams)
if curGroundY then
lastValidRoadY = curGroundY
end
local navDir, nextRoadY = computeRoadFollowingDirection(refPart.Position, targetPoint, forwardFlat, lastValidRoadY, cpRoadY, sharedRayParams)
cachedNavDir = navDir
cachedLookaheadRoadY = nextRoadY
end
local moveDir = cachedNavDir or forwardFlat
local dist3D = (targetPoint - refPart.Position).Magnitude
if dist3D <= 42 then
moveDir = (dist3D > 0.05) and (targetPoint - refPart.Position).Unit or forwardFlat
end
local step = math.min(dist3D, smoothedSpeed * dt)
local nextPos = refPart.Position + (moveDir * step)
local slopeT = math.clamp(step / math.max(1, dist3D), 0, 1)
local interpolatedTargetY = refPart.Position.Y + (targetPoint.Y - refPart.Position.Y) * slopeT
local effectiveHover = (horizDistNow <= 32) and 0.6 or hoverOffset
local roadGuidedY = math.max(lastValidRoadY, cachedLookaheadRoadY) + cachedSeatClearance + effectiveHover
local desiredY = math.max(interpolatedTargetY, roadGuidedY)
local strictGroundFloorY = lastValidRoadY + cachedSeatClearance + 0.5
local smoothY = nextPos.Y + (desiredY - nextPos.Y) * math.min(1, dt * 16)
if smoothY < strictGroundFloorY then
smoothY = strictGroundFloorY
end
nextPos = Vector3.new(nextPos.X, smoothY, nextPos.Z)
local flatDir = Vector3.new(moveDir.X, 0, moveDir.Z)
if flatDir.Magnitude < 0.05 then
flatDir = forwardFlat
else
flatDir = flatDir.Unit
end
local targetSeatCF = CFrame.lookAt(nextPos, nextPos + flatDir, Vector3.yAxis)
local smoothSeatCF = refPart.CFrame:Lerp(targetSeatCF, math.min(1, dt * 14))
smoothSeatCF = CFrame.new(nextPos) * smoothSeatCF.Rotation
local antiGravVel = Vector3.new(0, Svc.Workspace.Gravity * dt * 0.5, 0)
local appliedVel = ((dist3D > 0.5) and (moveDir * smoothedSpeed) or Vector3.new(0, 0, 0)) + antiGravVel
if vehicleModel then
vehicleModel:PivotTo(smoothSeatCF * cachedSeatToPivot)
else
refPart.CFrame = smoothSeatCF
end
local physRoot = rootPart or refPart
physRoot.AssemblyLinearVelocity = appliedVel
physRoot.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
local horizDistToCp = Vector2.new(cpPart.Position.X - nextPos.X, cpPart.Position.Z - nextPos.Z).Magnitude
local vertDiffToCp = math.abs(targetPoint.Y - nextPos.Y)
local maxVertAllowed = math.max(18, hoverOffset + cachedSeatClearance + 8)
if not holdingBeforeFinish and horizDistToCp <= 18 and vertDiffToCp <= maxVertAllowed then
touchCheckpointDuringFlight(currentCP, refPart, rootPart)
local currentBeamTarget = getActiveBeamTargetPart()
local beamMovedAway = (currentBeamTarget ~= nil) and (currentBeamTarget ~= cpPart) and (not currentCP.model or not currentBeamTarget:IsDescendantOf(currentCP.model))
local partDestroyed = (not cpPart.Parent)
local partMovedToNext = cpPart.Parent and ((cpPart.Position - currentCP.capturedPos).Magnitude > 12)
local partDeactivated = cpPart.Parent and activeTargetWasActive and (not isCheckpointVisuallyActive(cpPart, currentCP.model))
local staticTimeout = (horizDistToCp <= 10) and ((tick() - activeTargetStartTick) > 3.5) and (currentBeamTarget == nil)
local serverConfirmed = partDestroyed or partMovedToNext or partDeactivated or beamMovedAway or staticTimeout
if serverConfirmed then
takenCheckpointKeys[currentCP.posKey] = true
activeTargetKey = nil
touchedThisLap = touchedThisLap + 1
totalTouchedAllLaps = totalTouchedAllLaps + 1
lastListRefresh = 0
lastNavTick = 0
if currentCP.isFinish then
if currentLap < totalLaps then
currentLap = currentLap + 1
touchedThisLap = 0
table.clear(takenCheckpointKeys)
lastListRefresh = 0
else
local finalElapsed = tick() - runStartTime
showModeHUD(
"DRIVING EMPIRE \u{2022} \u{424}\u{418}\u{41D}\u{418}\u{428}!",
string.format(
"\u{422}\u{440}\u{430}\u{441}\u{441}\u{430}: <b>%s</b> (%d/%d \u{43A}\u{440}.)\n\u{418}\u{442}\u{43E}\u{433}\u{43E}\u{432}\u{44B}\u{439} \u{440}\u{435}\u{43A}\u{43E}\u{440}\u{434}: <font color='#4ADE80'><b>%.2f \u{441}\u{435}\u{43A}</b></font> (\u{426}\u{435}\u{43B}\u{44C}: %.1f\u{441})\n\u{412}\u{441}\u{435}\u{433}\u{43E} \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{43E}\u{432}: <b>%d</b>\n%s",
Config.DERaceSelect, currentLap, totalLaps, finalElapsed, targetSec, totalTouchedAllLaps,
Config.DEAutoLoop and "<font color='#38BDF8'>\u{410}\u{432}\u{442}\u{43E}-\u{43F}\u{43E}\u{432}\u{442}\u{43E}\u{440}: \u{43E}\u{436}\u{438}\u{434}\u{430}\u{43D}\u{438}\u{435} \u{43D}\u{43E}\u{432}\u{43E}\u{433}\u{43E} \u{437}\u{430}\u{435}\u{437}\u{434}\u{430}...</font>" or "<font color='#9CA3AF'>\u{41F}\u{43E}\u{43B}\u{435}\u{442} \u{437}\u{430}\u{432}\u{435}\u{440}\u{448}\u{451}\u{43D}!</font>"
)
)
if Config.DEAutoLoop then
_M.setVehicleFlightNoClip(vehicleModel, false)
task.wait(2.5)
runStartTime = tick()
currentLap = 1
touchedThisLap = 0
totalTouchedAllLaps = 0
table.clear(takenCheckpointKeys)
activeTargetKey = nil
lastListRefresh = 0
else
Config.DERecordActive = false
_M.setVehicleFlightNoClip(vehicleModel, false)
local toggleRef = tabsContainer:FindFirstChild("DERecordActive", true)
local switch = toggleRef and toggleRef:FindFirstChild("Switch", true)
local dot = switch and switch:FindFirstChild("Dot")
if switch and dot then
switch.BackgroundColor3 = Color3.fromRGB(38, 42, 52)
dot.Position = UDim2.new(0, 3, 0.5, -4)
end
break
end
end
end
end
end
if (tick() - lastHudUpdate) >= 0.25 then
lastHudUpdate = tick()
local statusLine = ""
if holdingBeforeFinish then
statusLine = "\n<font color='#FBBF24'>\u{412}\u{44B}\u{434}\u{435}\u{440}\u{436}\u{43A}\u{430} \u{432}\u{440}\u{435}\u{43C}\u{435}\u{43D}\u{438} \u{443} \u{444}\u{438}\u{43D}\u{438}\u{448}\u{430}...</font>"
elseif horizDistToCp <= 18 then
statusLine = "\n<font color='#38BDF8'>\u{41F}\u{43E}\u{434}\u{442}\u{432}\u{435}\u{440}\u{436}\u{434}\u{435}\u{43D}\u{438}\u{435} \u{447}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{430} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}\u{43E}\u{43C}...</font>"
end
showModeHUD(
"DRIVING EMPIRE \u{2022} \u{41F}\u{41E}\u{41B}\u{415}\u{422} \u{41D}\u{410}\u{414} \u{414}\u{41E}\u{420}\u{41E}\u{413}\u{41E}\u{419}",
string.format(
"\u{422}\u{440}\u{430}\u{441}\u{441}\u{430}: <b>%s</b> | \u{41A}\u{440}\u{443}\u{433}: <font color='#38BDF8'><b>%d/%d</b></font>\n\u{426}\u{435}\u{43B}\u{44C}: <font color='#4ADE80'><b>%.1f \u{441}\u{435}\u{43A}</b></font> | \u{41F}\u{440}\u{43E}\u{448}\u{43B}\u{43E}: <b>%.1f \u{441}\u{435}\u{43A}</b>\n\u{421}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C}: <font color='#FBBF24'><b>%d st/s</b></font> | \u{414}\u{43E} \u{442}\u{43E}\u{447}\u{43A}\u{438}: <b>%dm</b>\n\u{427}\u{435}\u{43A}\u{43F}\u{43E}\u{438}\u{43D}\u{442}\u{44B}: <b>%d</b> (%s)%s",
Config.DERaceSelect, currentLap, totalLaps, targetSec, elapsed, math.floor(smoothedSpeed), math.floor(horizDistToCp), totalTouchedAllLaps, currentCP.name,
statusLine
)
)
end
end
end
local _, curRoot, curVeh = getVehicleData()
_M.setVehicleFlightNoClip(curVeh or vehicleModel, false)
if curRoot and curRoot.Parent then
curRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
curRoot.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end
end)
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.6)
if Config.ActiveGameMode == "DrivingEmpire" and Config.DEShowCheckpointsESP and not Config.DERecordActive then
pcall(function()
updateDECheckpointsESP(nil)
end)
end
end
end))
_M.buildDrivingEmpireMode = function(parent)
createDropdown(parent, "DERaceSelect", DERaceDropdownOrder, function(selected)
local rData = DrivingEmpireRaces[selected] or DrivingEmpireRaces["Auto Detect"]
Config.DERecordSeconds = rData.defaultSec
Config.DELapsCount = 0
refreshAllTranslations()
showModeHUD(
"DRIVING EMPIRE \u{2022} " .. selected:upper(),
string.format(
"<b>%s</b>\n\u{41A}\u{440}\u{443}\u{433}\u{43E}\u{432}: <b>%d</b> | %s\n\u{420}\u{435}\u{43A}\u{43E}\u{440}\u{434} WR (\u{442}\u{43E}\u{43F}): <font color='#FBBF24'>%s</font>\n\u{425}\u{43E}\u{440}\u{43E}\u{448}\u{438}\u{439} \u{440}\u{435}\u{437}\u{443}\u{43B}\u{44C}\u{442}\u{430}\u{442}: <font color='#4ADE80'>%s</font>\n\u{411}\u{435}\u{437}\u{43E}\u{43F}\u{430}\u{441}\u{43D}\u{44B}\u{439} \u{43C}\u{438}\u{43D}\u{438}\u{43C}\u{443}\u{43C}: <font color='#38BDF8'><b>%d \u{441}\u{435}\u{43A}</b></font> | \u{412}\u{44B}\u{431}\u{440}\u{430}\u{43D}\u{43E}: <b>%d \u{441}\u{435}\u{43A}</b>",
selected, rData.laps, rData.cpDesc, rData.wrText, rData.avgText, rData.minSec, Config.DERecordSeconds
)
)
end)
createFeatureCard(parent, "DERecordActive", {
callback = function(state)
if state then
startDrivingEmpireRunner()
else
_M.DEActiveRunToken = _M.DEActiveRunToken + 1
local _, _, curVeh = getVehicleData()
_M.setVehicleFlightNoClip(curVeh, false)
end
end,
sub = {
{ type = "number", key = "DERecordSeconds", min = 1, max = 3600, callback = function() enforceDERecordMinimum(true) end },
{ type = "number", key = "DELapsCount", min = 0, max = 20, callback = function() enforceDERecordMinimum(true) end },
{ type = "number", key = "DEHoverHeight", min = 2, max = 40 },
{ type = "toggle", key = "DEAutoLoop" }
}
})
createToggle(parent, "DEShowCheckpointsESP", function(state)
if state then
ensureDECheckpointListener()
refreshDrivingEmpireCacheAsync(updateDECheckpointsESP)
else
_M.clearAllDEVisuals()
end
end)
createButton(parent, "DEShowTracksBtn", function()
local lines = {"<b>\u{1F3CE} \u{421}\u{41F}\u{420}\u{410}\u{412}\u{41E}\u{427}\u{41D}\u{418}\u{41A} \u{413}\u{41E}\u{41D}\u{41E}\u{41A} \u{418} \u{41A}\u{420}\u{423}\u{413}\u{41E}\u{412} DRIVING EMPIRE:</b>\n"}
for i = 1, 7 do
local rName = DERaceDropdownOrder[i]
local info = DrivingEmpireRaces[rName]
lines[#lines + 1] = string.format(
"\u{2022} <b>%s</b> (<b>%d \u{43A}\u{440}.</b>)\n  WR: <font color='#FBBF24'>%s</font> | \u{41D}\u{43E}\u{440}\u{43C}: <font color='#4ADE80'>%s</font> | \u{41C}\u{438}\u{43D}: <font color='#38BDF8'><b>%d\u{441}</b></font>",
rName, info.laps, info.wrText, info.avgText, info.minSec
)
end
showModeHUD("DRIVING EMPIRE \u{2022} \u{422}\u{410}\u{411}\u{41B}\u{418}\u{426}\u{410} \u{420}\u{415}\u{41A}\u{41E}\u{420}\u{414}\u{41E}\u{412}", table.concat(lines, "\n"))
end)
end
end)() end
do (function()
local EHCameraVisuals = {}
local DiscoveredEHCameras = {}
local EHItemVisuals = {}
local DiscoveredEHItems = {}
local EHDescendantConn = nil
local isEHScanning = false
local lastFullEHScanTick = 0
_M.clearAllEHVisuals = function()
for _, v in pairs(EHCameraVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.Box then v.Box:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(EHCameraVisuals)
for _, v in pairs(EHItemVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.Box then v.Box:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(EHItemVisuals)
end
_M.disconnectEHListener = function()
if EHDescendantConn then
pcall(function() EHDescendantConn:Disconnect() end)
EHDescendantConn = nil
end
end
local function extractSpeedLimitFromCamera(entity)
local limitNum = nil
local function checkInst(inst)
if not inst then return end
for k, v in pairs(inst:GetAttributes()) do
local kl = k:lower()
if kl:find("speed") or kl:find("limit") or kl:find("max") or kl:find("kmh") then
local n = tonumber(tostring(v):match("%d+"))
if n and n >= 20 and n <= 250 then limitNum = n end
end
end
end
checkInst(entity)
if entity.Parent and not SafeRef.isWorkspace(entity.Parent) then checkInst(entity.Parent) end
for _, d in ipairs(entity:GetDescendants()) do
if (d:IsA("IntValue") or d:IsA("NumberValue")) then
local nl = d.Name:lower()
if nl:find("speed") or nl:find("limit") or nl:find("max") then
if d.Value >= 20 and d.Value <= 250 then limitNum = math.floor(d.Value) end
end
elseif d:IsA("TextLabel") and d.Text ~= "" then
local n = tonumber(d.Text:match("(%d+)"))
if n and n >= 20 and n <= 250 and (n % 5 == 0) then limitNum = n end
end
end
return limitNum
end
local function tryRegisterEHCameraNode(inst)
if not inst or not inst.Parent then return end
if isLocalCharPart(inst) or isLocalVehiclePart(inst) then return end
local nl = inst.Name:lower()
local pl = inst.Parent and inst.Parent.Name:lower() or ""
local gpl = (inst.Parent and inst.Parent.Parent) and inst.Parent.Parent.Name:lower() or ""
if nl:find("hand") or nl:find("gun") or nl:find("pistol") or nl:find("cctv") or nl:find("security") or nl:find("phone") then return end
local inCameraFolder = pl:find("speedcamera") or pl:find("speed_camera") or pl:find("speedtrap") or pl:find("blitzer") or pl:find("radarcamera")
or gpl:find("speedcamera") or gpl:find("speed_camera") or gpl:find("speedtrap") or gpl:find("blitzer")
local isCameraName = nl:find("speedcamera") or nl:find("speed_camera") or nl:find("speedtrap") or nl:find("speed_trap")
or nl:find("blitzer") or nl:find("radarcamera") or nl:find("radar_camera") or nl:find("speedradar")
or (inCameraFolder and (inst:IsA("Model") or inst:IsA("BasePart")))
if not isCameraName then return end
local entity = inst
if not entity:IsA("Model") and entity.Parent and entity.Parent:IsA("Model") and not SafeRef.isWorkspace(entity.Parent) then
local parentLow = entity.Parent.Name:lower()
if parentLow:find("camera") or parentLow:find("blitzer") or parentLow:find("radar") or parentLow:find("trap") or parentLow:find("pole") then
entity = entity.Parent
end
end
if entity:IsA("Folder") or (entity:IsA("Model") and #entity:GetChildren() > 25) then return end
if DiscoveredEHCameras[entity] then return end
local part = getTargetPart(entity)
if not part or not part.Parent then return end
local cur = entity.Parent
while cur and not SafeRef.isWorkspace(cur) do
if cur:FindFirstChildOfClass("Humanoid") or cur:IsA("Backpack") then return end
cur = cur.Parent
end
local speedLim = extractSpeedLimitFromCamera(entity)
DiscoveredEHCameras[entity] = { entity = entity, part = part, limit = speedLim }
end
local function inspectEHLootAndCash(entity, prompt)
local cashAmount = nil
local itemName = (prompt and prompt.ObjectText ~= "" and prompt.ObjectText) or entity.Name
local function readCashFromInst(inst)
if not inst then return end
for k, v in pairs(inst:GetAttributes()) do
local kl = k:lower()
if kl:find("cash") or kl:find("money") or kl:find("amount") or kl:find("value") or kl:find("reward") or kl:find("worth") then
local n = tonumber(tostring(v):gsub(",", ""):match("%d+"))
if n and n > 0 and (not cashAmount or n > cashAmount) then cashAmount = n end
elseif kl:find("item") or kl:find("loot") or kl:find("content") or kl:find("drop") then
local s = tostring(v)
if s ~= "" and s ~= "true" and s ~= "false" then itemName = s end
end
end
end
readCashFromInst(entity)
if entity.Parent and not SafeRef.isWorkspace(entity.Parent) then readCashFromInst(entity.Parent) end
for _, d in ipairs(entity:GetDescendants()) do
if d:IsA("IntValue") or d:IsA("NumberValue") then
local nl = d.Name:lower()
if nl:find("cash") or nl:find("money") or nl:find("amount") or nl:find("value") or nl:find("reward") or nl:find("worth") then
if d.Value > 0 and (not cashAmount or d.Value > cashAmount) then cashAmount = math.floor(d.Value) end
end
elseif d:IsA("StringValue") and d.Value ~= "" then
local nl = d.Name:lower()
if nl:find("item") or nl:find("loot") or nl:find("content") or nl:find("title") then itemName = d.Value end
elseif d:IsA("TextLabel") and d.Text ~= "" then
local clean = d.Text:gsub(",", ""):gsub("%.", "")
local n = tonumber(clean:match("%$%s*(%d+)")) or tonumber(clean:match("(%d+)%s*%$")) or tonumber(clean:match("(%d+)%s*\u{20AC}"))
if n and n > 0 and (not cashAmount or n > cashAmount) then cashAmount = n end
end
end
return itemName, cashAmount
end
local function tryRegisterEHItemNode(inst)
if not inst or not inst.Parent then return end
if isLocalCharPart(inst) or isLocalVehiclePart(inst) then return end
local prompt = nil
local clickDet = nil
local entity = nil
if inst:IsA("ProximityPrompt") then
prompt = inst
entity = inst.Parent
elseif inst:IsA("ClickDetector") then
clickDet = inst
entity = inst.Parent
elseif inst:IsA("Tool") then
entity = inst
prompt = inst:FindFirstChildWhichIsA("ProximityPrompt", true)
else
return
end
if not entity or SafeRef.isWorkspace(entity) then return end
if entity:IsA("BasePart") and entity.Parent and entity.Parent:IsA("Model") and not SafeRef.isWorkspace(entity.Parent) then
local parentModel = entity.Parent
local _, pSize = parentModel:GetBoundingBox()
if pSize.Magnitude <= 16 and #parentModel:GetDescendants() <= 45 then
entity = parentModel
end
end
if DiscoveredEHItems[entity] or DiscoveredEHCameras[entity] then return end
if entity:IsA("Folder") or entity:FindFirstChildOfClass("Humanoid") then return end
local part = getTargetPart(entity)
if not part or not part.Parent then return end
if entity:IsA("Model") then
local _, mSize = entity:GetBoundingBox()
if mSize.Magnitude > 18 then return end
elseif entity:IsA("BasePart") then
if entity.Size.Magnitude > 16 then return end
end
local cur = entity.Parent
while cur and not SafeRef.isWorkspace(cur) do
if cur:FindFirstChildOfClass("Humanoid") or cur:IsA("Backpack") or cur:FindFirstChildOfClass("VehicleSeat") then return end
cur = cur.Parent
end
local nl = entity.Name:lower()
local act = prompt and (prompt.ActionText .. " " .. prompt.ObjectText):lower() or ""
local full = nl .. " " .. act
if full:find("door") or full:find("seat") or full:find("wheel") or full:find("light")
or full:find("fuel") or full:find("pump") or full:find("gas") or full:find("hose")
or full:find("locker") or full:find("wardrobe") or full:find("uniform") or full:find("outfit")
or full:find("spawn") or full:find("garage") or full:find("repair") or full:find("wash")
or full:find("elevator") or full:find("chair") or full:find("bench") or full:find("bed")
or full:find("trash") or full:find("bin") or full:find("vending") or full:find("sit")
or full:find("enter") or full:find("exit") or full:find("drive") or full:find("talk") then
return
end
local isCashRegister = full:find("register") or full:find("kasse") or full:find("cashier")
or full:find("till") or full:find("safe") or full:find("vault") or full:find("atm")
local isLootItem = inst:IsA("Tool")
or full:find("loot") or full:find("drop") or full:find("gold") or full:find("bar")
or full:find("diamond") or full:find("jewel") or full:find("ring") or full:find("necklace")
or full:find("electronic") or full:find("laptop") or full:find("phone") or full:find("tablet")
or full:find("watch") or full:find("art") or full:find("painting") or full:find("statue")
or full:find("money") or full:find("cash") or full:find("bag") or full:find("duffel")
or full:find("steal") or full:find("rob") or full:find("collect") or full:find("take")
or full:find("pick up") or full:find("pickup") or full:find("grab")
or entity:GetAttribute("Loot") ~= nil or entity:GetAttribute("Cash") ~= nil
or entity:GetAttribute("Value") ~= nil or entity:GetAttribute("Worth") ~= nil
if not isCashRegister and not isLootItem then return end
local itemName, cashAmount = inspectEHLootAndCash(entity, prompt)
DiscoveredEHItems[entity] = {
entity = entity,
part = part,
prompt = prompt,
clickDet = clickDet,
isRegister = isCashRegister,
name = itemName,
cash = cashAmount
}
end
_M.scanEmergencyHamburgCamerasAsync = function(notifyUser)
if isEHScanning then return end
isEHScanning = true
lastFullEHScanTick = tick()
task.spawn(function()
table.clear(DiscoveredEHCameras)
table.clear(DiscoveredEHItems)
for _, tagName in ipairs({"SpeedCamera", "SpeedTrap", "Blitzer", "RadarCamera"}) do
pcall(function()
for _, tagged in ipairs(Svc.CollectionService:GetTagged(tagName)) do
tryRegisterEHCameraNode(tagged)
end
end)
end
local descendants = Svc.Workspace:GetDescendants()
local total = #descendants
for i = 1, total do
if not running or Config.ActiveGameMode ~= "EmergencyHamburg" then
isEHScanning = false
return
end
local d = descendants[i]
if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") or d:IsA("Tool") then
tryRegisterEHItemNode(d)
else
tryRegisterEHCameraNode(d)
end
if i % 250 == 0 then
task.wait()
end
end
isEHScanning = false
if notifyUser then
local camCount, itemCount = 0, 0
for ent, _ in pairs(DiscoveredEHCameras) do
if ent.Parent then camCount = camCount + 1 end
end
for ent, _ in pairs(DiscoveredEHItems) do
if ent.Parent then itemCount = itemCount + 1 end
end
safeNotify("Emergency Hamburg \u{2022} \u{421}\u{43A}\u{430}\u{43D}", string.format("\u{41A}\u{430}\u{43C}\u{435}\u{440}: %d | \u{41B}\u{443}\u{442}\u{430} \u{438} \u{43A}\u{430}\u{441}\u{441}: %d", camCount, itemCount), 3.5)
end
end)
end
local function syncEHCameraVisuals()
if not running or Config.ActiveGameMode ~= "EmergencyHamburg" then
_M.clearAllEHVisuals()
return
end
local maxDist = Config.EHCameraDist or 1800
local myChar = getCharacter(LocalPlayer) or LocalPlayer.Character
local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart or myChar:FindFirstChild("Head"))
local ehCam = Svc.Workspace.CurrentCamera
local ehOriginPos = (myRoot and myRoot.Position) or (ehCam and ehCam.CFrame.Position)
local currentKmh = 0
local _, vehRoot = getVehicleData()
local speedSource = vehRoot or myRoot
if speedSource then
local v = speedSource.AssemblyLinearVelocity
local flatSpeed = Vector3.new(v.X, 0, v.Z).Magnitude
currentKmh = math.floor(flatSpeed * 1.18)
end
for entity, vis in pairs(EHCameraVisuals) do
local info = DiscoveredEHCameras[entity]
local dist = (ehOriginPos and info and info.part and info.part.Parent) and (info.part.Position - ehOriginPos).Magnitude or math.huge
if not Config.EHCameraESP or not entity.Parent or not info or not info.part or not info.part.Parent or dist > maxDist then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.Box then vis.Box:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
EHCameraVisuals[entity] = nil
end
end
local nearestCam = nil
local nearestDist = math.huge
for entity, info in pairs(DiscoveredEHCameras) do
if entity.Parent and info.part and info.part.Parent then
local dist = ehOriginPos and (info.part.Position - ehOriginPos).Magnitude or 0
if dist < nearestDist then
nearestDist = dist
nearestCam = info
end
if Config.EHCameraESP and dist <= maxDist then
local isDanger = (dist <= 160) and (not info.limit or currentKmh > info.limit)
local camColor = isDanger and Color3.fromRGB(239, 68, 68) or Color3.fromRGB(245, 158, 11)
local vis = EHCameraVisuals[entity]
if not vis then
local box = Instance.new("SelectionBox")
box.Name = "EH_Cam_Box"
box.Adornee = entity
box.Color3 = camColor
box.LineThickness = 0.05
box.SurfaceTransparency = 0.82
box.SurfaceColor3 = camColor
box.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "EH_Cam_Tag"
bb.Adornee = info.part
bb.Size = UDim2.new(0, 175, 0, 38)
bb.StudsOffset = Vector3.new(0, 4.5, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 5000
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = camColor
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.12
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
lbl.RichText = true
vis = {Box = box, BB = bb, Label = lbl, lastText = "", lastDanger = nil}
EHCameraVisuals[entity] = vis
end
if vis.lastDanger ~= isDanger then
vis.lastDanger = isDanger
vis.Box.Color3 = camColor
vis.Box.SurfaceColor3 = camColor
vis.Label.TextColor3 = camColor
end
local distInt = math.floor(dist)
local limitBadge = ""
if Config.EHCameraLimit then
limitBadge = info.limit and string.format(" | \u{41B}\u{438}\u{43C}\u{438}\u{442}: %d \u{43A}\u{43C}/\u{447}", info.limit) or " | \u{420}\u{410}\u{414}\u{410}\u{420}"
end
local warnTag = isDanger and "\n<font color='#FCA5A5'>\u{26A0} \u{421}\u{411}\u{420}\u{41E}\u{421}\u{42C} \u{421}\u{41A}\u{41E}\u{420}\u{41E}\u{421}\u{422}\u{42C}!</font>" or ""
local newTxt = string.format("\u{1F4F8} \u{41A}\u{410}\u{41C}\u{415}\u{420}\u{410} [%dm]%s%s", distInt, limitBadge, warnTag)
if vis.lastText ~= newTxt then
vis.lastText = newTxt
vis.Label.Text = newTxt
end
end
end
end
local itemMaxRadius = Config.EHItemRadius or 350
for entity, vis in pairs(EHItemVisuals) do
local info = DiscoveredEHItems[entity]
local promptDisabled = (info and info.prompt and info.prompt.Parent and not info.prompt.Enabled)
local dist = (ehOriginPos and info and info.part and info.part.Parent) and (info.part.Position - ehOriginPos).Magnitude or math.huge
if not Config.EHItemESP or not entity.Parent or not info or not info.part or not info.part.Parent or promptDisabled or dist > itemMaxRadius then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.Box then vis.Box:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
EHItemVisuals[entity] = nil
end
end
if Config.EHItemESP and ehOriginPos then
local activeItemHLCount = 0
for _, v in pairs(EHItemVisuals) do
if v.HL then activeItemHLCount = activeItemHLCount + 1 end
end
for entity, info in pairs(DiscoveredEHItems) do
local promptReady = (not info.prompt) or (info.prompt.Parent and info.prompt.Enabled)
if entity.Parent and info.part and info.part.Parent and promptReady then
local dist = (info.part.Position - ehOriginPos).Magnitude
if dist <= itemMaxRadius then
local liveName, liveCash = inspectEHLootAndCash(entity, info.prompt)
info.name = liveName
info.cash = liveCash
local col = info.isRegister and Color3.fromRGB(74, 222, 128) or Color3.fromRGB(56, 189, 248)
local vis = EHItemVisuals[entity]
if not vis then
local hl = nil
if activeItemHLCount < 20 then
hl = Instance.new("Highlight")
hl.Name = "EH_Item_HL"
hl.Adornee = entity
hl.FillColor = col
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.35
hl.OutlineTransparency = 0.1
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
activeItemHLCount = activeItemHLCount + 1
end
local bb = Instance.new("BillboardGui")
bb.Name = "EH_Item_Tag"
bb.Adornee = info.part
bb.Size = UDim2.new(0, 185, 0, 36)
bb.StudsOffset = Vector3.new(0, 2.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 2500
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = col
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.12
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
lbl.RichText = true
vis = {HL = hl, BB = bb, Label = lbl, lastText = ""}
EHItemVisuals[entity] = vis
end
local dInt = math.floor(dist)
local txt
if info.isRegister then
local cashStr = info.cash and ("$" .. tostring(info.cash)) or "\u{41A}\u{410}\u{421}\u{421}\u{410} / \u{421}\u{415}\u{419}\u{424}"
txt = string.format("\u{1F4B5} %s [%dm]", cashStr, dInt)
else
local valStr = info.cash and (" ($" .. tostring(info.cash) .. ")") or ""
txt = string.format("\u{1F4E6} %s%s [%dm]", tostring(info.name), valStr, dInt)
end
if vis.lastText ~= txt then
vis.lastText = txt
vis.Label.Text = txt
end
end
end
end
end
if Config.EHCameraAlertHUD then
local totalCams = 0
for ent, _ in pairs(DiscoveredEHCameras) do
if ent.Parent then totalCams = totalCams + 1 end
end
if nearestCam then
local nDist = math.floor(nearestDist)
local limTxt = nearestCam.limit and (tostring(nearestCam.limit) .. " \u{43A}\u{43C}/\u{447}") or "\u{41D}\u{435} \u{443}\u{43A}\u{430}\u{437}\u{430}\u{43D}"
local statusTxt = (nDist <= 150) and "<font color='#F87171'><b>\u{26A0} \u{412} \u{417}\u{41E}\u{41D}\u{415} \u{412}\u{421}\u{41F}\u{42B}\u{428}\u{41A}\u{418} \u{41A}\u{410}\u{41C}\u{415}\u{420}\u{42B}!</b></font>"
or (nDist <= 320 and "<font color='#FBBF24'><b>\u{41F}\u{440}\u{438}\u{431}\u{43B}\u{438}\u{436}\u{435}\u{43D}\u{438}\u{435} \u{43A} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{435} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{438}</b></font>" or "<font color='#4ADE80'>\u{41A}\u{430}\u{43C}\u{435}\u{440}\u{430} \u{434}\u{430}\u{43B}\u{435}\u{43A}\u{43E} \u{2014} \u{43F}\u{443}\u{442}\u{44C} \u{447}\u{438}\u{441}\u{442}</font>")
showModeHUD(
"EMERGENCY HAMBURG \u{2022} \u{410}\u{41D}\u{422}\u{418}-\u{420}\u{410}\u{414}\u{410}\u{420}",
string.format(
"\u{41A}\u{430}\u{43C}\u{435}\u{440} \u{43D}\u{430} \u{43A}\u{430}\u{440}\u{442}\u{435}: <b>%d</b>\n\u{422}\u{432}\u{43E}\u{44F} \u{441}\u{43A}\u{43E}\u{440}\u{43E}\u{441}\u{442}\u{44C}: <font color='#38BDF8'><b>~%d \u{43A}\u{43C}/\u{447}</b></font>\n\u{411}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{430}\u{44F} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{430}: <font color='#FBBF24'><b>%dm</b></font> (\u{41B}\u{438}\u{43C}\u{438}\u{442}: %s)\n%s",
totalCams, currentKmh, nDist, limTxt, statusTxt
)
)
else
showModeHUD(
"EMERGENCY HAMBURG \u{2022} \u{410}\u{41D}\u{422}\u{418}-\u{420}\u{410}\u{414}\u{410}\u{420}",
string.format("\u{41A}\u{430}\u{43C}\u{435}\u{440} \u{43D}\u{430} \u{43A}\u{430}\u{440}\u{442}\u{435}: <b>%d</b>\n<font color='#9CA3AF'>\u{41D}\u{430}\u{436}\u{43C}\u{438}\u{442}\u{435} \u{AB}\u{41E}\u{431}\u{43D}\u{43E}\u{432}\u{438}\u{442}\u{44C} \u{441}\u{43A}\u{430}\u{43D} \u{43A}\u{430}\u{43C}\u{435}\u{440}\u{BB}, \u{435}\u{441}\u{43B}\u{438} \u{43A}\u{430}\u{440}\u{442}\u{430} \u{435}\u{449}\u{451} \u{43F}\u{440}\u{43E}\u{433}\u{440}\u{443}\u{436}\u{430}\u{435}\u{442}\u{441}\u{44F}.</font>", totalCams)
)
end
end
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.25)
if Config.ActiveGameMode == "EmergencyHamburg" then
pcall(function()
if ((tick() - lastFullEHScanTick) > 45 or next(DiscoveredEHCameras) == nil) and not isEHScanning then
_M.scanEmergencyHamburgCamerasAsync(false)
end
syncEHCameraVisuals()
end)
end
end
end))
_M.buildEmergencyHamburgMode = function(parent)
createFeatureCard(parent, "EHACShield", {
callback = function(state)
if state then
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
end
end
})
createButton(parent, "EHScanBtn", function()
_M.scanEmergencyHamburgCamerasAsync(true)
end)
createFeatureCard(parent, "EHCameraESP", {
callback = function(state)
if not state then
for _, v in pairs(EHCameraVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.Box then v.Box:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(EHCameraVisuals)
else
syncEHCameraVisuals()
end
end,
sub = {
{ type = "toggle", key = "EHCameraLimit" },
{ type = "number", key = "EHCameraDist", min = 100, max = 10000 },
{ type = "toggle", key = "EHCameraAlertHUD", callback = function(state) if not state then modeHUD.Visible = false end end }
}
})
createFeatureCard(parent, "EHItemESP", {
callback = function(state)
if not state then
for _, v in pairs(EHItemVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.Box then v.Box:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(EHItemVisuals)
else
syncEHCameraVisuals()
end
end,
sub = {
{ type = "number", key = "EHItemRadius", min = 30, max = 2500 }
}
})
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
_M.scanEmergencyHamburgCamerasAsync(true)
EHDescendantConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if running and Config.ActiveGameMode == "EmergencyHamburg" then
if desc:IsA("ProximityPrompt") or desc:IsA("ClickDetector") or desc:IsA("Tool") then
task.defer(function()
tryRegisterEHItemNode(desc)
end)
else
local nl = desc.Name:lower()
if nl:find("camera") or nl:find("blitzer") or nl:find("radar") or nl:find("trap") then
task.defer(function()
tryRegisterEHCameraNode(desc)
end)
end
end
end
end)
end
end)() end
do (function()
local DoorsVisuals = {}
local DoorsConn = nil
local DoorsClosetPrompts = setmetatable({}, {__mode = "k"})
local isDoorsScanning = false
local function trackClosetPrompt(desc)
if desc and desc:IsA("ProximityPrompt") then
local p = desc.Parent and desc.Parent.Parent
local pn = p and p.Name:lower() or ""
if pn:find("wardrobe", 1, true) or pn:find("closet", 1, true) or pn:find("bed", 1, true) then
DoorsClosetPrompts[desc] = true
end
end
end
_M.clearAllDoorsVisuals = function()
for _, v in pairs(DoorsVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(DoorsVisuals)
end
_M.disconnectDoorsListener = function()
if DoorsConn then
pcall(function() DoorsConn:Disconnect() end)
DoorsConn = nil
end
end
local function registerDoorsEntity(obj)
if not obj or not obj.Parent or DoorsVisuals[obj] then return end
local nl = obj.Name:lower()
local labelTxt = nil
local col = nil
if nl == "door" and obj.Parent and obj.Parent:IsA("Model") then
labelTxt = "\u{1F6AA} \u{414}\u{412}\u{415}\u{420}\u{42C}"
col = Color3.fromRGB(74, 222, 128)
elseif nl == "keyobtain" or nl == "leverforgate" or nl == "libraryhintpaper" or nl == "fuseobtain" or nl == "breakerpolepickup" then
labelTxt = "\u{1F511} " .. obj.Name:upper()
col = Color3.fromRGB(251, 191, 36)
end
if labelTxt and col then
local part = getTargetPart(obj)
if part then
local hl = Instance.new("Highlight")
hl.Name = "Doors_HL"
hl.Adornee = obj
hl.FillColor = col
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.45
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "Doors_Tag"
bb.Adornee = part
bb.Size = UDim2.new(0, 150, 0, 30)
bb.StudsOffset = Vector3.new(0, 2.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 1500
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = labelTxt
lbl.TextColor3 = col
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.15
DoorsVisuals[obj] = { HL = hl, BB = bb }
end
end
end
local function scanDoorsRoomsAsync()
if isDoorsScanning then return end
isDoorsScanning = true
task.spawn(function()
local curRooms = Svc.Workspace:FindFirstChild("CurrentRooms")
if curRooms then
for _, desc in ipairs(curRooms:GetDescendants()) do
if not running or Config.ActiveGameMode ~= "Doors" then
isDoorsScanning = false
return
end
if Config.DoorsDoorESP then
registerDoorsEntity(desc)
end
trackClosetPrompt(desc)
end
end
isDoorsScanning = false
end)
end
table.insert(connections, Svc.RunService.RenderStepped:Connect(function()
if not running or Config.ActiveGameMode ~= "Doors" then return end
if Config.DoorsAutoScreech then
local cam = Svc.Workspace.CurrentCamera
local screech = cam and cam:FindFirstChild("Screech") or Svc.Workspace:FindFirstChild("Screech")
if screech then
local sPart = getTargetPart(screech)
if sPart and cam then
if (sPart.Position - cam.CFrame.Position).Magnitude > 0.05 then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, sPart.Position) end
end
end
end
if Config.DoorsAvoidEyes then
local eyes = Svc.Workspace:FindFirstChild("Eyes") or Svc.Workspace:FindFirstChild("Lookman")
if eyes then
local cam = Svc.Workspace.CurrentCamera
if cam then
local look = cam.CFrame.LookVector
if look.Y > -0.45 then
local downLook = Vector3.new(look.X, -0.75, look.Z).Unit
cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + downLook)
end
end
end
end
end))
table.insert(threads, task.spawn(function()
while running do
task.wait(0.25)
if Config.ActiveGameMode == "Doors" then
pcall(function()
if Config.DoorsNoDarkness then
Svc.Lighting.Brightness = 2
Svc.Lighting.Ambient = Color3.fromRGB(185, 185, 195)
Svc.Lighting.FogEnd = 100000
end
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
if Config.DoorsEntityAlert then
local activeMonsters = {}
for _, child in ipairs(Svc.Workspace:GetChildren()) do
local nl = child.Name:lower()
if nl:find("rush") or nl:find("ambush") or nl:find("eyes") or nl:find("figure") or nl:find("seek") or nl:find("halt") then
local mPart = getTargetPart(child)
local dist = (myRoot and mPart) and math.floor((mPart.Position - myRoot.Position).Magnitude) or 0
table.insert(activeMonsters, { name = child.Name, dist = dist, isRush = (nl:find("rush") or nl:find("ambush")) })
end
end
if #activeMonsters > 0 then
local lines = { "<font color='#F87171'><b>\u{26A0} \u{412}\u{41D}\u{418}\u{41C}\u{410}\u{41D}\u{418}\u{415}! \u{41E}\u{411}\u{41D}\u{410}\u{420}\u{423}\u{416}\u{415}\u{41D} \u{41C}\u{41E}\u{41D}\u{421}\u{422}\u{420}:</b></font>\n" }
local needHide = false
for _, m in ipairs(activeMonsters) do
lines[#lines + 1] = string.format("\u{1F479} <b>%s</b> \u{2014} \u{434}\u{438}\u{441}\u{442}\u{430}\u{43D}\u{446}\u{438}\u{44F}: <font color='#FBBF24'><b>%dm</b></font>", m.name, m.dist)
if m.isRush and m.dist < 220 then
needHide = true
end
end
if needHide then
lines[#lines + 1] = "\n<font color='#4ADE80'><b>\u{25B6} \u{41D}\u{415}\u{41C}\u{415}\u{414}\u{41B}\u{415}\u{41D}\u{41D}\u{41E} \u{41F}\u{420}\u{42F}\u{427}\u{42C}\u{421}\u{42F} \u{412} \u{428}\u{41A}\u{410}\u{424}!</b></font>"
if Config.DoorsAutoCloset and myRoot then
local rPos = myRoot.Position
for prompt in pairs(DoorsClosetPrompts) do
if not prompt.Parent then
DoorsClosetPrompts[prompt] = nil
elseif prompt.Enabled then
local pPart = getTargetPart(prompt.Parent)
if pPart and (pPart.Position - rPos).Magnitude <= 18 then
triggerPrompt(prompt)
break
end
end
end
end
end
showModeHUD("DOORS \u{2022} \u{420}\u{410}\u{414}\u{410}\u{420} \u{41C}\u{41E}\u{41D}\u{421}\u{422}\u{420}\u{41E}\u{412}", table.concat(lines, "\n"))
else
showModeHUD("DOORS \u{2022} \u{41C}\u{41E}\u{41D}\u{418}\u{422}\u{41E}\u{420}\u{418}\u{41D}\u{413}", "<font color='#4ADE80'>\u{2714} \u{41F}\u{443}\u{442}\u{44C} \u{447}\u{438}\u{441}\u{442} \u{2014} \u{43C}\u{43E}\u{43D}\u{441}\u{442}\u{440}\u{43E}\u{432} \u{440}\u{44F}\u{434}\u{43E}\u{43C} \u{43D}\u{435}\u{442}</font>\n\u{429}\u{438}\u{442} \u{430}\u{43D}\u{442}\u{438}-\u{447}\u{438}\u{442}\u{430} DOORS: <b>\u{410}\u{41A}\u{422}\u{418}\u{412}\u{415}\u{41D}</b>")
end
end
end)
end
end
end))
_M.buildDoorsMode = function(parent)
createFeatureCard(parent, "DoorsACShield")
createFeatureCard(parent, "DoorsEntityAlert", {
callback = function(state)
if not state then modeHUD.Visible = false end
end
})
createFeatureCard(parent, "DoorsDoorESP", {
callback = function(state)
if state then scanDoorsRoomsAsync() else _M.clearAllDoorsVisuals() end
end
})
createFeatureCard(parent, "DoorsAutoScreech")
createFeatureCard(parent, "DoorsAvoidEyes")
createFeatureCard(parent, "DoorsAutoCloset")
createFeatureCard(parent, "DoorsNoDarkness")
if Config.DoorsDoorESP then
scanDoorsRoomsAsync()
end
DoorsConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if running and Config.ActiveGameMode == "Doors" then
if Config.DoorsDoorESP then
task.defer(registerDoorsEntity, desc)
end
if desc:IsA("ProximityPrompt") then
task.defer(trackClosetPrompt, desc)
end
end
end)
end
end)() end
do (function()
local BSBombVisuals = {}
_M.clearAllBSVisuals = function()
for _, v in pairs(BSBombVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(BSBombVisuals)
end
local bsFlashCache = setmetatable({}, {__mode = "k"})
local bsLastFlashScan = 0
local bsClearedSmokes = setmetatable({}, {__mode = "k"})
local bsLastTool = nil
local bsToolVals = {}
local RECOIL_ATTRS = {"Recoil", "Spread", "Kickback", "Bloom"}
table.insert(threads, task.spawn(function()
while running do
task.wait(0.2)
if Config.ActiveGameMode == "BloxStrike" then
pcall(function()
if Config.BSNoFlashSmoke then
local nowClk = os.clock()
if (nowClk - bsLastFlashScan) >= 2.0 then
bsLastFlashScan = nowClk
local pg = LocalPlayer:FindFirstChild("PlayerGui")
if pg then
local pgDesc = pg:GetDescendants()
for i = 1, #pgDesc do
local g = pgDesc[i]
if (g:IsA("Frame") or g:IsA("ImageLabel")) and g.Size.X.Scale >= 0.9 and g.Size.Y.Scale >= 0.9 then
local gName = g.Name:lower()
local pName = g.Parent and g.Parent.Name:lower() or ""
if (gName:find("flash", 1, true) or gName:find("blind", 1, true) or pName:find("flash", 1, true) or pName:find("blind", 1, true))
and not (gName:find("shop", 1, true) or gName:find("buy", 1, true) or gName:find("store", 1, true) or gName:find("menu", 1, true) or pName:find("shop", 1, true) or pName:find("buy", 1, true)) then
bsFlashCache[g] = true
end
end
end
end
end
for g in pairs(bsFlashCache) do
if not g.Parent then
bsFlashCache[g] = nil
elseif g.Visible then
g.Visible = false
end
end
for _, eff in ipairs(Svc.Lighting:GetChildren()) do
if eff:IsA("ColorCorrectionEffect") and eff.Brightness > 0.4 then
eff.Brightness = 0
end
end
for _, obj in ipairs(Svc.Workspace:GetChildren()) do
if not bsClearedSmokes[obj] and obj.Name:lower():find("smoke", 1, true) then
bsClearedSmokes[obj] = true
for _, d in ipairs(obj:GetDescendants()) do
if d:IsA("ParticleEmitter") then
d.Enabled = false
elseif d:IsA("BasePart") then
d.Transparency = 0.92
end
end
end
end
end
if Config.BSNoRecoilSpread then
local char = SafeRef.getLocalRig()
local tool = char and char:FindFirstChildOfClass("Tool")
if tool then
if tool ~= bsLastTool then
bsLastTool = tool
table.clear(bsToolVals)
for _, d in ipairs(tool:GetDescendants()) do
if d:IsA("NumberValue") or d:IsA("IntValue") then
local nl = d.Name:lower()
if nl:find("recoil", 1, true) or nl:find("spread", 1, true) or nl:find("kick", 1, true) or nl:find("bloom", 1, true) then
bsToolVals[#bsToolVals + 1] = d
end
end
end
end
for i = 1, #RECOIL_ATTRS do
local attr = RECOIL_ATTRS[i]
local v = tool:GetAttribute(attr)
if v ~= nil and v ~= 0 then tool:SetAttribute(attr, 0) end
end
for i = 1, #bsToolVals do
local d = bsToolVals[i]
if d.Parent and d.Value ~= 0 then d.Value = 0 end
end
else
bsLastTool = nil
end
end
for obj, vis in pairs(BSBombVisuals) do
if not Config.BSBombESP or not obj.Parent then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
BSBombVisuals[obj] = nil
end
end
if Config.BSBombESP then
for _, obj in ipairs(Svc.Workspace:GetChildren()) do
local nl = obj.Name:lower()
if nl == "c4" or nl:find("plantedbomb") or nl:find("bomb_planted") then
local part = getTargetPart(obj)
if part and not BSBombVisuals[obj] then
local hl = Instance.new("Highlight")
hl.Adornee = obj
hl.FillColor = Color3.fromRGB(239, 68, 68)
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.25
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Adornee = part
bb.Size = UDim2.new(0, 160, 0, 34)
bb.StudsOffset = Vector3.new(0, 2.5, 0)
bb.AlwaysOnTop = true
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "\u{1F4A3} \u{411}\u{41E}\u{41C}\u{411}\u{410} (C4)"
lbl.TextColor3 = Color3.fromRGB(248, 113, 113)
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 11
lbl.TextStrokeTransparency = 0.1
BSBombVisuals[obj] = { HL = hl, BB = bb, Label = lbl, Part = part }
end
end
end
end
end)
end
end
end))
table.insert(connections, Svc.RunService.Heartbeat:Connect(function()
if not running or Config.ActiveGameMode ~= "BloxStrike" or not Config.BSBunnyHop then return end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
local char = getCharacter(LocalPlayer)
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if root and hum then
if hum.FloorMaterial ~= Enum.Material.Air then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
if hum.MoveDirection.Magnitude > 0.05 then
local dir = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z).Unit
local cur = root.AssemblyLinearVelocity
root.AssemblyLinearVelocity = Vector3.new(dir.X * 28, cur.Y, dir.Z * 28)
end
end
end
end))
_M.buildBloxStrikeMode = function(parent)
if Config.BSEnemyESP then
Config.ESPOn = true
Config.ESPTagsOn = true
Config.ESPBoxesOn = true
Config.ESPTeamCheck = true
end
createFeatureCard(parent, "BloxStrikeACShield")
createFeatureCard(parent, "BSEnemyESP", {
callback = function(state)
Config.ESPOn = state
Config.ESPTagsOn = state
Config.ESPBoxesOn = state
Config.ESPTeamCheck = true
end
})
createFeatureCard(parent, "BSSilentAim", {
callback = function(state)
if state then
Config.AimbotTeamCheck = true
end
end,
sub = {
{ type = "number", key = "BSFOV", min = 15, max = 600 },
{ type = "number", key = "BSHeadChance", min = 1, max = 100 }
}
})
createFeatureCard(parent, "BSNoRecoilSpread")
createFeatureCard(parent, "BSNoFlashSmoke")
createFeatureCard(parent, "BSBombESP", {
callback = function(state)
if not state then _M.clearAllBSVisuals() end
end
})
createFeatureCard(parent, "BSBunnyHop")
end
end)() end
do (function()
local MM2RoleHighlights = {}
local MM2GunVisual = nil
_M.clearAllMM2Visuals = function()
for _, hl in pairs(MM2RoleHighlights) do
pcall(function() hl:Destroy() end)
end
table.clear(MM2RoleHighlights)
if MM2GunVisual then
pcall(function()
if MM2GunVisual.HL then MM2GunVisual.HL:Destroy() end
if MM2GunVisual.BB then MM2GunVisual.BB:Destroy() end
end)
MM2GunVisual = nil
end
end
local function detectMM2PlayerRole(player)
local char = getCharacter(player)
local bp = player:FindFirstChild("Backpack")
local function hasItem(nameLow)
if char then
for _, c in ipairs(char:GetChildren()) do
if c:IsA("Tool") and c.Name:lower():find(nameLow) then return true end
end
end
if bp then
for _, c in ipairs(bp:GetChildren()) do
if c:IsA("Tool") and c.Name:lower():find(nameLow) then return true end
end
end
return false
end
if hasItem("knife") then return "Murderer" end
if hasItem("gun") or hasItem("revolver") then return "Sheriff" end
return "Innocent"
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.35)
if Config.ActiveGameMode == "MurderMystery2" then
pcall(function()
local murdererName = "\u{41D}\u{435}\u{438}\u{437}\u{432}\u{435}\u{441}\u{442}\u{435}\u{43D}"
local sheriffName = "\u{41D}\u{435}\u{438}\u{437}\u{432}\u{435}\u{441}\u{442}\u{435}\u{43D}"
for mp, mhl in pairs(MM2RoleHighlights) do
if not SafeRef.isPlayerInGame(mp) then
pcall(function() mhl:Destroy() end)
MM2RoleHighlights[mp] = nil
end
end
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) then
local role = detectMM2PlayerRole(p)
if role == "Murderer" then murdererName = p.DisplayName end
if role == "Sheriff" then sheriffName = p.DisplayName end
local char = getCharacter(p)
if Config.MM2RoleESP and char and char.Parent and isCharacterAlive(char) then
local hl = MM2RoleHighlights[p]
if not hl or hl.Adornee ~= char or not hl.Parent then
if hl then pcall(function() hl:Destroy() end) end
hl = Instance.new("Highlight")
hl.Name = "MM2_Role_HL"
hl.Adornee = char
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.35
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
MM2RoleHighlights[p] = hl
end
if role == "Murderer" then
hl.FillColor = Color3.fromRGB(239, 68, 68)
elseif role == "Sheriff" then
hl.FillColor = Color3.fromRGB(59, 130, 246)
else
hl.FillColor = Color3.fromRGB(34, 197, 94)
end
elseif MM2RoleHighlights[p] then
pcall(function() MM2RoleHighlights[p]:Destroy() end)
MM2RoleHighlights[p] = nil
end
end
end
local gunDrop = Svc.Workspace:FindFirstChild("GunDrop", true)
if Config.MM2GunESP and gunDrop and gunDrop:IsA("BasePart") then
if not MM2GunVisual or MM2GunVisual.Part ~= gunDrop then
if MM2GunVisual then
pcall(function()
if MM2GunVisual.HL then MM2GunVisual.HL:Destroy() end
if MM2GunVisual.BB then MM2GunVisual.BB:Destroy() end
end)
end
local hl = Instance.new("Highlight")
hl.Adornee = gunDrop
hl.FillColor = Color3.fromRGB(56, 189, 248)
hl.FillTransparency = 0.2
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Adornee = gunDrop
bb.Size = UDim2.new(0, 150, 0, 30)
bb.StudsOffset = Vector3.new(0, 2, 0)
bb.AlwaysOnTop = true
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "\u{1F52B} \u{41F}\u{418}\u{421}\u{422}\u{41E}\u{41B}\u{415}\u{422} \u{428}\u{415}\u{420}\u{418}\u{424}\u{410}!"
lbl.TextColor3 = Color3.fromRGB(56, 189, 248)
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.1
MM2GunVisual = { Part = gunDrop, HL = hl, BB = bb }
end
elseif MM2GunVisual then
pcall(function()
if MM2GunVisual.HL then MM2GunVisual.HL:Destroy() end
if MM2GunVisual.BB then MM2GunVisual.BB:Destroy() end
end)
MM2GunVisual = nil
end
showModeHUD(
"MURDER MYSTERY 2 \u{2022} \u{420}\u{41E}\u{41B}\u{418}",
string.format(
"\u{1F52A} \u{423}\u{431}\u{438}\u{439}\u{446}\u{430}: <font color='#F87171'><b>%s</b></font>\n\u{1F52B} \u{428}\u{435}\u{440}\u{438}\u{444}: <font color='#38BDF8'><b>%s</b></font>\n\u{41F}\u{438}\u{441}\u{442}\u{43E}\u{43B}\u{435}\u{442} \u{43D}\u{430} \u{437}\u{435}\u{43C}\u{43B}\u{435}: <b>%s</b>",
murdererName, sheriffName, (gunDrop and "\u{414}\u{410}!" or "\u{41D}\u{435}\u{442}")
)
)
end)
end
end
end))
table.insert(threads, task.spawn(function()
while running do
if Config.ActiveGameMode == "MurderMystery2" and Config.MM2CoinFarm then
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
local coinContainer = Svc.Workspace:FindFirstChild("CoinContainer", true)
if myRoot and coinContainer then
local nearestCoin = nil
local minD = math.huge
for _, c in ipairs(coinContainer:GetChildren()) do
if c:IsA("BasePart") and c.Transparency < 0.9 then
local d = (c.Position - myRoot.Position).Magnitude
if d < minD and d < 250 then
minD = d
nearestCoin = c
end
end
end
if nearestCoin then
myRoot.CFrame = CFrame.new(nearestCoin.Position + Vector3.new(0, 1.5, 0))
end
end
task.wait(math.clamp(Config.MM2CoinDelay or 0.35, 0.2, 2.0))
else
task.wait(0.25)
end
end
end))
_M.buildMM2Mode = function(parent)
createFeatureCard(parent, "MM2ACShield")
createFeatureCard(parent, "MM2RoleESP", {
callback = function(state)
if not state then _M.clearAllMM2Visuals() end
end
})
createFeatureCard(parent, "MM2GunESP")
createButton(parent, "MM2GrabGunBtn", function()
local gunDrop = Svc.Workspace:FindFirstChild("GunDrop", true)
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
if gunDrop and gunDrop:IsA("BasePart") and myRoot then
local oldCF = myRoot.CFrame
myRoot.CFrame = gunDrop.CFrame
task.wait(0.12)
myRoot.CFrame = oldCF
end
end)
createFeatureCard(parent, "MM2CoinFarm", {
sub = {
{ type = "number", key = "MM2CoinDelay", min = 0.2, max = 2 }
}
})
createButton(parent, "MM2ShootMurdererBtn", function()
for _, p in ipairs(Svc.Players:GetPlayers()) do
if not SafeRef.isLocalPlayer(p) and detectMM2PlayerRole(p) == "Murderer" then
local mChar = getCharacter(p)
local mRoot = mChar and mChar:FindFirstChild("HumanoidRootPart")
local cam = Svc.Workspace.CurrentCamera
if mRoot and cam then
if (mRoot.Position - cam.CFrame.Position).Magnitude > 0.05 then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, mRoot.Position) end
performMouseClick(false)
end
break
end
end
end)
end
end)() end
do (function()
local ZSSVisuals = {}
local DiscoveredZSSTasks = {}
local ZSSDescendantConn = nil
local isZSSScanning = false
local lastFullZSSScanTick = 0
_M.clearAllZSSVisuals = function()
for _, v in pairs(ZSSVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(ZSSVisuals)
end
_M.disconnectZSSListener = function()
if ZSSDescendantConn then
pcall(function() ZSSDescendantConn:Disconnect() end)
ZSSDescendantConn = nil
end
end
local function classifyZSSTaskNode(inst)
if not inst or not inst.Parent then return end
if isLocalCharPart(inst) then return end
local prompt = inst:IsA("ProximityPrompt") and inst or nil
local clickDet = inst:IsA("ClickDetector") and inst or nil
if not prompt and not clickDet then return end
local entity = inst.Parent
if not entity or SafeRef.isWorkspace(entity) then return end
if entity:IsA("BasePart") and entity.Parent and entity.Parent:IsA("Model") and not SafeRef.isWorkspace(entity.Parent) then
local _, sz = entity.Parent:GetBoundingBox()
if sz.Magnitude <= 26 then
entity = entity.Parent
end
end
if DiscoveredZSSTasks[entity] then return end
local cur = entity.Parent
while cur and not SafeRef.isWorkspace(cur) do
if cur:FindFirstChildOfClass("Humanoid") or cur:IsA("Backpack") then
return
end
cur = cur.Parent
end
local nl = entity.Name:lower()
local pl = entity.Parent and entity.Parent.Name:lower() or ""
local act = prompt and (prompt.ActionText .. " " .. prompt.ObjectText):lower() or ""
local full = nl .. " " .. pl .. " " .. act
if full:find("sit") or full:find("chair") or full:find("bench") or full:find("wardrobe")
or full:find("uniform") or full:find("accessory") or full:find("clothes") or full:find("retire") then
return
end
local category = nil
local tagLabel = nil
local col = nil
if full:find("repair") or full:find("fix") or full:find("broken") or full:find("transformer") or full:find("wrench") then
category = "Repair"
tagLabel = "\u{1F527} \u{420}\u{415}\u{41C}\u{41E}\u{41D}\u{422}"
col = Color3.fromRGB(249, 115, 22)
elseif full:find("fuel") or full:find("nozzle") or full:find("pump") or full:find("gas") or full:find("tank") or full:find("windshield") then
category = "Refuel"
tagLabel = "\u{26FD} \u{417}\u{410}\u{41F}\u{420}\u{410}\u{412}\u{41A}\u{410} / \u{421}\u{422}\u{415}\u{41A}\u{41B}\u{41E}"
col = Color3.fromRGB(239, 68, 68)
elseif full:find("stain") or full:find("dirt") or full:find("spill") or full:find("mop") or full:find("trash")
or full:find("litter") or full:find("garbage") or full:find("clean") or full:find("wipe") or full:find("window") or full:find("wash") then
category = "Janitor"
tagLabel = "\u{1F9F9} \u{423}\u{411}\u{41E}\u{420}\u{41A}\u{410} / \u{41C}\u{423}\u{421}\u{41E}\u{420}"
col = Color3.fromRGB(56, 189, 248)
elseif full:find("scan") or full:find("checkout") or full:find("register") or full:find("cashier")
or full:find("stock") or full:find("restock") or full:find("shelf") or full:find("shelves") or full:find("box") or full:find("crate") then
category = "CashierStock"
tagLabel = "\u{1F6D2} \u{41A}\u{410}\u{421}\u{421}\u{410} / \u{41F}\u{41E}\u{41B}\u{41A}\u{410}"
col = Color3.fromRGB(74, 222, 128)
end
if not category then return end
local part = getTargetPart(entity)
if not part or not part.Parent then return end
DiscoveredZSSTasks[entity] = {
entity = entity,
part = part,
prompt = prompt,
clickDet = clickDet,
category = category,
label = tagLabel,
color = col
}
end
local function scanZSSStationAsync(notifyUser)
if isZSSScanning then return end
isZSSScanning = true
lastFullZSSScanTick = tick()
task.spawn(function()
table.clear(DiscoveredZSSTasks)
local descendants = Svc.Workspace:GetDescendants()
for i = 1, #descendants do
if not running or Config.ActiveGameMode ~= "ZachsServiceStation" then
isZSSScanning = false
return
end
local d = descendants[i]
if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then
classifyZSSTaskNode(d)
end
if i % 250 == 0 then
task.wait()
end
end
isZSSScanning = false
if notifyUser then
local cnt = 0
for ent, _ in pairs(DiscoveredZSSTasks) do
if ent.Parent then cnt = cnt + 1 end
end
safeNotify("Zach's Service Station", string.format("\u{41D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{43E} \u{440}\u{430}\u{431}\u{43E}\u{447}\u{438}\u{445} \u{442}\u{43E}\u{447}\u{435}\u{43A}: %d", cnt), 3)
end
end)
end
local function isZSSTaskActive(info)
if not info or not info.entity or not info.entity.Parent or not info.part or not info.part.Parent then
return false
end
if info.prompt then
if not info.prompt.Parent or not info.prompt.Enabled then
return false
end
end
return true
end
local function isCategoryAllowedForWork(cat)
if cat == "Refuel" then return Config.ZSSAutoRefuel end
if cat == "Janitor" then return Config.ZSSAutoJanitor end
if cat == "CashierStock" then return Config.ZSSAutoCashierStock end
if cat == "Repair" then return Config.ZSSAutoRepair end
return false
end
local function findNearestZSSTargetPart(filterKeyword)
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
local bestPart = nil
local bestDist = math.huge
for _, info in pairs(DiscoveredZSSTasks) do
if info.part and info.part.Parent then
local nl = (info.entity.Name .. " " .. info.category):lower()
if nl:find(filterKeyword) then
local d = myRoot and (info.part.Position - myRoot.Position).Magnitude or 0
if d < bestDist then
bestDist = d
bestPart = info.part
end
end
end
end
return bestPart
end
table.insert(threads, task.spawn(function()
local lastWalkGoalTick = 0
while running do
task.wait(0.22)
if Config.ActiveGameMode == "ZachsServiceStation" then
pcall(function()
if (tick() - lastFullZSSScanTick) > 12 and not isZSSScanning then
scanZSSStationAsync(false)
end
local myChar = getCharacter(LocalPlayer) or LocalPlayer.Character
local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart or myChar:FindFirstChild("Head"))
local zssCam = Svc.Workspace.CurrentCamera
local zssOriginPos = (myRoot and myRoot.Position) or (zssCam and zssCam.CFrame.Position)
local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
for entity, vis in pairs(ZSSVisuals) do
local info = DiscoveredZSSTasks[entity]
if not Config.ZSSTaskESP or not isZSSTaskActive(info) then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
ZSSVisuals[entity] = nil
end
end
local counts = { Refuel = 0, Janitor = 0, CashierStock = 0, Repair = 0 }
local nearestWorkInfo = nil
local nearestWorkDist = math.huge
local workRadius = Config.ZSSWorkRadius or 22
local activeHLCount = 0
for _, v in pairs(ZSSVisuals) do
if v.HL then activeHLCount = activeHLCount + 1 end
end
for entity, info in pairs(DiscoveredZSSTasks) do
if isZSSTaskActive(info) then
counts[info.category] = (counts[info.category] or 0) + 1
local dist = zssOriginPos and (info.part.Position - zssOriginPos).Magnitude or 0
if Config.ZSSTaskESP then
local vis = ZSSVisuals[entity]
if not vis then
local hl = nil
if activeHLCount < 22 then
hl = Instance.new("Highlight")
hl.Name = "ZSS_Task_HL"
hl.Adornee = entity
hl.FillColor = info.color
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.4
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
activeHLCount = activeHLCount + 1
end
local bb = Instance.new("BillboardGui")
bb.Name = "ZSS_Task_Tag"
bb.Adornee = info.part
bb.Size = UDim2.new(0, 175, 0, 32)
bb.StudsOffset = Vector3.new(0, 2.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 1200
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = info.color
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 10
lbl.TextStrokeTransparency = 0.12
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
vis = { HL = hl, BB = bb, Label = lbl, lastDist = -1 }
ZSSVisuals[entity] = vis
end
local dInt = math.floor(dist)
if vis.lastDist ~= dInt then
vis.lastDist = dInt
vis.Label.Text = string.format("%s [%dm]", info.label, dInt)
end
end
if Config.ZSSAutoWork and myRoot and isCategoryAllowedForWork(info.category) then
if dist <= workRadius then
if info.prompt and info.prompt.Enabled then
triggerPrompt(info.prompt)
elseif info.clickDet and fireclickdetector then
pcall(function() fireclickdetector(info.clickDet) end)
end
end
if dist < nearestWorkDist and dist < 260 then
nearestWorkDist = dist
nearestWorkInfo = info
end
end
end
end
if Config.ZSSAutoWork and Config.ZSSAutoWalkFarm and myRoot and myHum and nearestWorkInfo then
if nearestWorkDist > (workRadius * 0.7) and (tick() - lastWalkGoalTick) > 0.65 then
lastWalkGoalTick = tick()
myHum:MoveTo(nearestWorkInfo.part.Position)
end
end
if Config.ZSSStatusHUD then
local totalActive = counts.Refuel + counts.Janitor + counts.CashierStock + counts.Repair
local workState = Config.ZSSAutoWork
and (Config.ZSSAutoWalkFarm and "<font color='#4ADE80'><b>AFK \u{410}\u{412}\u{422}\u{41E}-\u{424}\u{410}\u{420}\u{41C}</b></font>" or "<font color='#38BDF8'><b>\u{410}\u{412}\u{422}\u{41E}-\u{420}\u{410}\u{411}\u{41E}\u{422}\u{410} \u{420}\u{42F}\u{414}\u{41E}\u{41C}</b></font>")
or "<font color='#9CA3AF'>\u{420}\u{443}\u{447}\u{43D}\u{43E}\u{439} \u{440}\u{435}\u{436}\u{438}\u{43C}</font>"
showModeHUD(
"ZACH'S SERVICE STATION \u{2022} \u{420}\u{410}\u{414}\u{410}\u{420}",
string.format(
"\u{420}\u{435}\u{436}\u{438}\u{43C}: %s | \u{410}\u{43A}\u{442}\u{438}\u{432}\u{43D}\u{44B}\u{445} \u{437}\u{430}\u{434}\u{430}\u{447}: <b>%d</b>\n\u{26FD} \u{417}\u{430}\u{43F}\u{440}\u{430}\u{432}\u{43A}\u{430} / \u{421}\u{442}\u{451}\u{43A}\u{43B}\u{430}: <font color='#F87171'><b>%d</b></font>\n\u{1F9F9} \u{423}\u{431}\u{43E}\u{440}\u{43A}\u{430} / \u{41C}\u{443}\u{441}\u{43E}\u{440}: <font color='#38BDF8'><b>%d</b></font>\n\u{1F6D2} \u{41A}\u{430}\u{441}\u{441}\u{430} / \u{41F}\u{43E}\u{43B}\u{43A}\u{438}: <font color='#4ADE80'><b>%d</b></font>\n\u{1F527} \u{420}\u{435}\u{43C}\u{43E}\u{43D}\u{442} \u{43E}\u{431}\u{43E}\u{440}\u{443}\u{434}\u{43E}\u{432}\u{430}\u{43D}\u{438}\u{44F}: <font color='#FBBF24'><b>%d</b></font>",
workState, totalActive, counts.Refuel, counts.Janitor, counts.CashierStock, counts.Repair
)
)
end
end)
end
end
end))
_M.buildZachsServiceStationMode = function(parent)
createButton(parent, "ZSSScanBtn", function()
scanZSSStationAsync(true)
end)
createFeatureCard(parent, "ZSSTaskESP", {
callback = function(state)
if not state then _M.clearAllZSSVisuals() end
end,
sub = {
{ type = "toggle", key = "ZSSStatusHUD", callback = function(state) if not state then modeHUD.Visible = false end end }
}
})
createFeatureCard(parent, "ZSSAutoWork", {
sub = {
{ type = "number", key = "ZSSWorkRadius", min = 6, max = 60 },
{ type = "toggle", key = "ZSSAutoRefuel" },
{ type = "toggle", key = "ZSSAutoJanitor" },
{ type = "toggle", key = "ZSSAutoCashierStock" },
{ type = "toggle", key = "ZSSAutoRepair" },
{ type = "toggle", key = "ZSSAutoWalkFarm" }
}
})
createButton(parent, "ZSSTpPumpBtn", function()
local p = findNearestZSSTargetPart("refuel") or findNearestZSSTargetPart("pump")
if p then secureMove(p.Position + Vector3.new(0, 3, 4)) end
end)
createButton(parent, "ZSSTpRegisterBtn", function()
local p = findNearestZSSTargetPart("cashier") or findNearestZSSTargetPart("register") or findNearestZSSTargetPart("scan")
if p then secureMove(p.Position + Vector3.new(0, 3, 3)) end
end)
createButton(parent, "ZSSTpGarageBtn", function()
local p = findNearestZSSTargetPart("repair") or findNearestZSSTargetPart("wash")
if p then secureMove(p.Position + Vector3.new(0, 3, 4)) end
end)
scanZSSStationAsync(true)
ZSSDescendantConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if running and Config.ActiveGameMode == "ZachsServiceStation" then
if desc:IsA("ProximityPrompt") or desc:IsA("ClickDetector") then
task.defer(function()
classifyZSSTaskNode(desc)
end)
end
end
end)
end
end)() end
local TaxiBossMod = {}
do (function()
local TBCustomerVisuals = {}
local TBDestBeacon = nil
local TBDestVisual = nil
local DiscoveredTBCustomers = {}
local TBDescendantConn = nil
local isTBScanning = false
local lastFullTBScanTick = 0
local TBActiveRunToken = 0
local TBCompletedOrders = 0
local TBAutoStatusText = "\u{41E}\u{436}\u{438}\u{434}\u{430}\u{43D}\u{438}\u{435} \u{437}\u{430}\u{43F}\u{443}\u{441}\u{43A}\u{430}..."
local TBMapMinStars = 1.0
local TBMapMaxStars = 10.0
local CachedCustomerBillboards = {}
local LastPlayerGuiBBScan = 0
local function roundStarOneDecimal(val)
local n = tonumber(val)
if not n then return nil end
if n < 1.0 or n > 10.0 then return nil end
return math.clamp(math.floor(n * 10 + 0.5) / 10, 1.0, 10.0)
end
local function formatStarRating(val)
return string.format("%.1f", tonumber(val) or 1.0)
end
local function formatCashAmount(amount)
local n = math.floor(tonumber(amount) or 0)
if n <= 0 then return "" end
local s = tostring(n)
local formatted = s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
return "$" .. formatted
end
local function refreshPlayerGuiBillboardCache(force)
local now = tick()
if not force and (now - LastPlayerGuiBBScan) < 0.75 then
return
end
LastPlayerGuiBBScan = now
table.clear(CachedCustomerBillboards)
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return end
for _, d in ipairs(pg:GetDescendants()) do
if d:IsA("BillboardGui") and d.Enabled and d.Adornee then
local ad = d.Adornee
if ad:IsA("Attachment") and ad.Parent then
ad = ad.Parent
end
local model = ad:IsA("Model") and ad or ad:FindFirstAncestorOfClass("Model")
if model and not SafeRef.isWorkspace(model) then
CachedCustomerBillboards[model] = CachedCustomerBillboards[model] or {}
table.insert(CachedCustomerBillboards[model], d)
end
CachedCustomerBillboards[ad] = CachedCustomerBillboards[ad] or {}
table.insert(CachedCustomerBillboards[ad], d)
end
end
end
function TaxiBossMod.clearAllVisuals()
for _, v in pairs(TBCustomerVisuals) do
pcall(function()
if v.HL then v.HL:Destroy() end
if v.BB then v.BB:Destroy() end
end)
end
table.clear(TBCustomerVisuals)
if TBDestVisual then
pcall(function()
if TBDestVisual.HL then TBDestVisual.HL:Destroy() end
if TBDestVisual.Box then TBDestVisual.Box:Destroy() end
if TBDestVisual.BB then TBDestVisual.BB:Destroy() end
end)
TBDestVisual = nil
end
if TBDestBeacon then
pcall(function() TBDestBeacon:Destroy() end)
TBDestBeacon = nil
end
end
function TaxiBossMod.disconnectListener()
if TBDescendantConn then
pcall(function() TBDescendantConn:Disconnect() end)
TBDescendantConn = nil
end
end
function TaxiBossMod.stopAutoOrders()
Config.TBAutoOrders = false
TBActiveRunToken = TBActiveRunToken + 1
local _, _, curVeh = getVehicleData()
_M.setVehicleFlightNoClip(curVeh, false)
end
function TaxiBossMod.getStarTierStyle(stars)
local s = tonumber(stars) or 1.0
if s >= 9.0 then
return Color3.fromRGB(250, 204, 21), "#FACC15", "TOP"
elseif s >= 7.0 then
return Color3.fromRGB(168, 85, 247), "#C084FC", "HIGH"
elseif s >= 4.5 then
return Color3.fromRGB(56, 189, 248), "#38BDF8", "MID"
else
return Color3.fromRGB(74, 222, 128), "#4ADE80", "LOW"
end
end
function TaxiBossMod.passesStarFilter(stars, minS, maxS)
local s = tonumber(stars) or 1.0
local a = math.clamp(tonumber(minS) or 1.0, 1.0, 10.0)
local b = math.clamp(tonumber(maxS) or 10.0, 1.0, 10.0)
local lo = math.min(a, b) - 0.001
local hi = math.max(a, b) + 0.001
return s >= lo and s <= hi
end
local function inspectGuiContainerForMeta(guiObj)
local bestStar = nil
local bestCash = 0
if not guiObj or not guiObj.Parent then
return nil, 0
end
for _, d in ipairs(guiObj:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible and d.Text ~= "" then
local rawTxt = d.Text
local trimmed = rawTxt:gsub("^%s+", ""):gsub("%s+$", "")
local low = trimmed:lower()
local cleanMoney = trimmed:gsub(",", "")
local dollarVal = tonumber(cleanMoney:match("%$%s*(%d+)")) or tonumber(cleanMoney:match("(%d+)%s*%$"))
if dollarVal and dollarVal > bestCash then
bestCash = dollarVal
end
local isMoneyOnly = (trimmed:find("%$") ~= nil) and (trimmed:find("\u{2605}") == nil) and (trimmed:find("\u{2B50}") == nil)
local isDistOnly = low:match("^%d+%.?%d*%s*m$") or low:match("^%d+%.?%d*%s*studs?$") or low:match("^%d+%.?%d*%s*km")
if not isMoneyOnly and not isDistOnly then
local explicitNum = tonumber(low:match("(%d+%.?%d*)%s*\u{2605}"))
or tonumber(low:match("\u{2605}%s*(%d+%.?%d*)"))
or tonumber(low:match("(%d+%.?%d*)%s*\u{2B50}"))
or tonumber(low:match("\u{2B50}%s*(%d+%.?%d*)"))
or tonumber(low:match("(%d+%.?%d*)%s*/%s*10"))
or tonumber(low:match("(%d+%.?%d*)%s*star"))
or tonumber(low:match("rating[:%s]+(%d+%.?%d*)"))
local parsedExp = roundStarOneDecimal(explicitNum)
if parsedExp and (not bestStar or parsedExp > bestStar) then
bestStar = parsedExp
end
if not parsedExp then
local standalone = trimmed:match("^(%d+%.?%d*)$")
if standalone then
local parsedNum = roundStarOneDecimal(tonumber(standalone))
if parsedNum then
local nameLow = d.Name:lower()
local pNameLow = d.Parent and d.Parent.Name:lower() or ""
local hasStarIconSibling = false
if d.Parent then
for _, sib in ipairs(d.Parent:GetChildren()) do
if sib:IsA("ImageLabel") or sib:IsA("ImageButton") then
hasStarIconSibling = true
break
end
end
end
if hasStarIconSibling or nameLow:find("star") or nameLow:find("rat") or nameLow:find("score")
or pNameLow:find("star") or pNameLow:find("rat") or trimmed:find("%.") then
if not bestStar or parsedNum > bestStar then
bestStar = parsedNum
end
elseif not bestStar then
bestStar = parsedNum
end
end
end
end
local emojiCnt = 0
for _ in rawTxt:gmatch("\u{2605}") do emojiCnt = emojiCnt + 1 end
for _ in rawTxt:gmatch("\u{2B50}") do emojiCnt = emojiCnt + 1 end
if emojiCnt >= 1 and emojiCnt <= 10 then
local eVal = roundStarOneDecimal(emojiCnt)
if eVal and (not bestStar or eVal > bestStar) then
bestStar = eVal
end
end
end
end
end
if not bestStar then
for _, frame in ipairs(guiObj:GetDescendants()) do
if frame:IsA("Frame") or frame:IsA("GuiObject") then
local fn = frame.Name:lower()
if fn:find("star") or fn:find("rat") then
local iconCount = 0
for _, child in ipairs(frame:GetChildren()) do
if (child:IsA("ImageLabel") or child:IsA("ImageButton")) and child.Visible and child.ImageTransparency < 0.45 then
iconCount = iconCount + 1
end
end
if iconCount >= 1 and iconCount <= 10 then
bestStar = roundStarOneDecimal(iconCount)
break
end
end
end
end
end
return bestStar, bestCash
end
function TaxiBossMod.extractCustomerMeta(model, pickupPart)
local stars = nil
local cash = 0
local displayName = model.Name
local function considerStar(rawVal)
local r = roundStarOneDecimal(rawVal)
if r and (not stars or r > stars) then
stars = r
end
end
local function readAttrs(inst)
if not inst or SafeRef.isWorkspace(inst) then return end
for k, v in pairs(inst:GetAttributes()) do
local kl = k:lower()
local vs = tostring(v):gsub(",", ".")
if kl:find("star") or kl:find("rat") or kl:find("tier") or kl:find("vip") or kl:find("quality") or kl:find("score") or kl:find("multi") then
local n = tonumber(vs:match("(%d+%.?%d*)"))
considerStar(n)
elseif kl:find("cash") or kl:find("money") or kl:find("fare") or kl:find("reward") or kl:find("price") or kl:find("pay") then
local n = tonumber(tostring(v):gsub(",", ""):match("(%d+)"))
if n and n > cash then
cash = n
end
end
end
end
readAttrs(model)
if pickupPart and pickupPart ~= model then
readAttrs(pickupPart)
end
if model.Parent and not SafeRef.isWorkspace(model.Parent) then
local pLow = model.Parent.Name:lower()
if not (pLow == "customers" or pLow == "passengers" or pLow == "clients" or pLow == "npcs") then
readAttrs(model.Parent)
end
end
local searchContainers = { model }
if pickupPart and pickupPart.Parent and not pickupPart:IsDescendantOf(model) then
table.insert(searchContainers, pickupPart)
end
if model.Parent and not SafeRef.isWorkspace(model.Parent) then
local pLow = model.Parent.Name:lower()
if not (pLow == "customers" or pLow == "passengers" or pLow == "clients" or pLow == "npcs") and #model.Parent:GetChildren() <= 12 then
table.insert(searchContainers, model.Parent)
end
end
for _, rootObj in ipairs(searchContainers) do
for _, d in ipairs(rootObj:GetDescendants()) do
if d:IsA("IntValue") or d:IsA("NumberValue") then
local nl = d.Name:lower()
if nl:find("star") or nl:find("rat") or nl:find("tier") or nl:find("vip") or nl:find("quality") or nl:find("score") or nl:find("multi") then
considerStar(d.Value)
elseif nl:find("cash") or nl:find("money") or nl:find("fare") or nl:find("reward") or nl:find("price") or nl:find("pay") then
if d.Value > cash then
cash = math.floor(d.Value)
end
end
elseif d:IsA("StringValue") and d.Value ~= "" then
local nl = d.Name:lower()
if nl:find("name") or nl:find("client") or nl:find("customer") then
displayName = d.Value
elseif nl:find("star") or nl:find("rat") or nl:find("tier") then
local n = tonumber(d.Value:gsub(",", "."):match("(%d+%.?%d*)"))
considerStar(n)
end
elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
local gStar, gCash = inspectGuiContainerForMeta(d)
if gStar then considerStar(gStar) end
if gCash and gCash > cash then cash = gCash end
end
end
end
refreshPlayerGuiBillboardCache(false)
local pgGuis = CachedCustomerBillboards[model] or (pickupPart and CachedCustomerBillboards[pickupPart])
if pgGuis then
for _, bb in ipairs(pgGuis) do
local gStar, gCash = inspectGuiContainerForMeta(bb)
if gStar then considerStar(gStar) end
if gCash and gCash > cash then cash = gCash end
end
end
return stars or 1.0, cash, displayName
end
function TaxiBossMod.findPickupPart(model)
local bestTouch = nil
local bestZone = nil
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("BasePart") then
local nl = d.Name:lower()
if d:FindFirstChildOfClass("TouchTransmitter") or d:FindFirstChildOfClass("ProximityPrompt") then
bestTouch = d
elseif nl:find("pickup") or nl:find("zone") or nl:find("ring") or nl:find("circle") or nl:find("pad") or nl:find("trig") then
bestZone = d
end
end
end
if not bestTouch and not bestZone and model.Parent and model.Parent:IsA("Model") and not SafeRef.isWorkspace(model.Parent) then
for _, sib in ipairs(model.Parent:GetChildren()) do
if sib:IsA("BasePart") then
local sl = sib.Name:lower()
if sib:FindFirstChildOfClass("TouchTransmitter") or sl:find("pickup") or sl:find("zone") or sl:find("ring") then
bestZone = sib
break
end
end
end
end
return bestTouch or bestZone or model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end
local function getOrMoveDestBeacon(worldPos)
if not worldPos or worldPos.Magnitude < 3 then return nil end
if not TBDestBeacon or not TBDestBeacon.Parent then
TBDestBeacon = markStealthInstance(Instance.new("Part"))
TBDestBeacon.Name = generateNativeStealthName("NavTarget_")
TBDestBeacon.Size = Vector3.new(2, 2, 2)
TBDestBeacon.Anchored = true
TBDestBeacon.CanCollide = false
TBDestBeacon.CanQuery = false
TBDestBeacon.CanTouch = false
TBDestBeacon.Transparency = 1
TBDestBeacon.Parent = EspContainer
end
TBDestBeacon.Position = worldPos
return TBDestBeacon
end
local function isValidWorldTargetPart(tp)
if not tp or not tp.Parent or SafeRef.isTerrain(tp) then return false end
if not tp:IsA("BasePart") then return false end
if isStealthInstance(tp) and tp ~= TBDestBeacon then return false end
if isLocalCharPart(tp) or isLocalVehiclePart(tp) then return false end
if tp.Position.Magnitude < 3 then return false end
return true
end
function TaxiBossMod.isCustomerModel(model)
if not model or not model:IsA("Model") or not model.Parent or SafeRef.isWorkspace(model) then return false end
if isStealthInstance(model) then return false end
if Svc.Players:GetPlayerFromCharacter(model) ~= nil then return false end
if isLocalCharPart(model) or isLocalVehiclePart(model) then return false end
local hum = model:FindFirstChildOfClass("Humanoid")
local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
if not root or SafeRef.isTerrain(root) or root.Position.Magnitude < 3 then return false end
local nl = model.Name:lower()
local pl = model.Parent and model.Parent.Name:lower() or ""
local gpl = (model.Parent and model.Parent.Parent) and model.Parent.Parent.Name:lower() or ""
local path = nl .. " " .. pl .. " " .. gpl
if path:find("dealer") or path:find("shop") or path:find("garage") or path:find("mechanic")
or path:find("vendor") or path:find("leaderboard") or path:find("statue") or path:find("dummy")
or path:find("traffic") or path:find("ai_car") or path:find("police") then
return false
end
local inCustFolder = pl:find("customer") or pl:find("passenger") or pl:find("client") or pl:find("pedestrian") or pl:find("npc") or pl:find("waiting")
or gpl:find("customer") or gpl:find("passenger") or gpl:find("client") or gpl:find("npc") or gpl:find("waiting")
local hasCustTag = false
pcall(function()
for _, tag in ipairs(Svc.CollectionService:GetTags(model)) do
local tl = tag:lower()
if tl:find("customer") or tl:find("passenger") or tl:find("client") or tl:find("npc") then
hasCustTag = true
break
end
end
end)
if inCustFolder or hasCustTag then
return true
end
if hum then
local hasStarOrGui = (model:FindFirstChildWhichIsA("BillboardGui", true) ~= nil)
or (model:FindFirstChildWhichIsA("SurfaceGui", true) ~= nil)
or (model:FindFirstChildWhichIsA("ProximityPrompt", true) ~= nil)
or (model:GetAttribute("Rating") ~= nil)
or (model:GetAttribute("Stars") ~= nil)
or (model:GetAttribute("Cash") ~= nil)
or (model:GetAttribute("Fare") ~= nil)
or (model:FindFirstChild("Rating", true) ~= nil)
or (model:FindFirstChild("Stars", true) ~= nil)
or (model:FindFirstChild("Cash", true) ~= nil)
or (CachedCustomerBillboards[model] ~= nil)
if hasStarOrGui then
return true
end
end
return false
end
function TaxiBossMod.isCustomerWaiting(model, info)
if not model or not model.Parent or not info or not info.part or not info.part.Parent then
return false
end
if info.part.Position.Magnitude < 3 then
return false
end
local hum = info.hum
if not hum or not hum.Parent then
hum = model:FindFirstChildOfClass("Humanoid")
info.hum = hum
end
if hum and (hum.Health <= 0 or hum.SeatPart ~= nil) then
return false
end
return true
end
function TaxiBossMod.registerNode(inst)
if not inst or not inst.Parent then return end
local model = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
if not model or SafeRef.isWorkspace(model) or DiscoveredTBCustomers[model] then return end
if TaxiBossMod.isCustomerModel(model) then
local part = TaxiBossMod.findPickupPart(model)
if part and not SafeRef.isTerrain(part) and part.Position.Magnitude >= 3 then
local stars, cash, dName = TaxiBossMod.extractCustomerMeta(model, part)
DiscoveredTBCustomers[model] = {
model = model,
part = part,
stars = stars,
cash = cash,
name = dName
}
end
end
end
function TaxiBossMod.findDestinationPart()
local char = getCharacter(LocalPlayer)
local _, _, vehModel = getVehicleData()
local function resolveAttachmentTarget(att)
if not att or not att:IsA("Attachment") then return nil end
local p = att.Parent
if not p then return nil end
if SafeRef.isTerrain(p) then
return getOrMoveDestBeacon(att.WorldPosition)
elseif isValidWorldTargetPart(p) then
return p
end
return nil
end
local function checkBeam(beam)
if beam and beam:IsA("Beam") and beam.Enabled and beam.Attachment0 and beam.Attachment1 then
local p0 = beam.Attachment0.Parent
local p1 = beam.Attachment1.Parent
local p0IsMe = (p0 ~= nil) and (isLocalCharPart(p0) or isLocalVehiclePart(p0))
local p1IsMe = (p1 ~= nil) and (isLocalCharPart(p1) or isLocalVehiclePart(p1))
if p0IsMe and not p1IsMe then
return resolveAttachmentTarget(beam.Attachment1)
elseif p1IsMe and not p0IsMe then
return resolveAttachmentTarget(beam.Attachment0)
elseif SafeRef.isTerrain(p0) and SafeRef.isTerrain(p1) then
local myPos = (vehModel and vehModel:GetPivot().Position) or (char and char:GetPivot().Position)
if myPos then
local d0 = (beam.Attachment0.WorldPosition - myPos).Magnitude
local d1 = (beam.Attachment1.WorldPosition - myPos).Magnitude
local farAtt = (d0 > d1) and beam.Attachment0 or beam.Attachment1
if (farAtt.WorldPosition - myPos).Magnitude > 15 then
return getOrMoveDestBeacon(farAtt.WorldPosition)
end
end
end
end
return nil
end
for _, container in ipairs({char, vehModel, Svc.Workspace.Terrain, Svc.Workspace}) do
if container then
for _, d in ipairs(container:GetDescendants()) do
if d:IsA("Beam") and d.Enabled then
local bTarget = checkBeam(d)
if bTarget then return bTarget end
end
end
end
end
for _, objHolder in ipairs({LocalPlayer, char, vehModel}) do
if objHolder then
for _, d in ipairs(objHolder:GetDescendants()) do
if d:IsA("ObjectValue") and d.Value then
local nl = d.Name:lower()
if nl:find("dest") or nl:find("dropoff") or nl:find("drop_off") or nl:find("target") or nl:find("goal") or nl:find("waypoint") then
if d.Value:IsA("Attachment") then
local bt = resolveAttachmentTarget(d.Value)
if bt then return bt end
else
local tp = getTargetPart(d.Value)
if isValidWorldTargetPart(tp) then
return tp
end
end
end
elseif (d:IsA("Vector3Value") or d:IsA("CFrameValue")) then
local nl = d.Name:lower()
if nl:find("dest") or nl:find("dropoff") or nl:find("drop_off") or nl:find("waypoint") then
local vPos = d:IsA("CFrameValue") and d.Value.Position or d.Value
if typeof(vPos) == "Vector3" and vPos.Magnitude >= 3 then
return getOrMoveDestBeacon(vPos)
end
end
end
end
end
end
for _, tagName in ipairs({"Dropoff", "DropOff", "Destination", "TaxiDestination", "Waypoint"}) do
local foundTagged = nil
pcall(function()
for _, tagged in ipairs(Svc.CollectionService:GetTagged(tagName)) do
local tp = getTargetPart(tagged)
if isValidWorldTargetPart(tp) and (tp.Transparency < 0.96 or tp:FindFirstChildWhichIsA("BillboardGui", true) or tp:FindFirstChildWhichIsA("ParticleEmitter", true)) then
foundTagged = tp
break
end
end
end)
if foundTagged then return foundTagged end
end
for _, folderName in ipairs({"Dropoffs", "DropOffs", "Destinations", "Waypoints", "Markers", "Delivery", "ActiveOrder", "TaxiMarkers"}) do
local folder = Svc.Workspace:FindFirstChild(folderName)
if folder then
for _, child in ipairs(folder:GetDescendants()) do
if isValidWorldTargetPart(child) and (child.Transparency < 0.94 or child:FindFirstChildWhichIsA("BillboardGui") or child:FindFirstChildWhichIsA("ParticleEmitter")) then
return child
end
end
end
end
for _, child in ipairs(Svc.Workspace:GetChildren()) do
if not isStealthInstance(child) and not isLocalCharPart(child) and not isLocalVehiclePart(child) and not DiscoveredTBCustomers[child] then
local nl = child.Name:lower()
if nl:find("dropoff") or nl:find("drop_off") or nl:find("destination") or nl:find("taxidest") or nl:find("deliveryzone") or nl:find("goalzone") or nl:find("arrow") or nl:find("marker") then
local tp = getTargetPart(child)
if isValidWorldTargetPart(tp) and (tp.Transparency < 0.95 or tp:FindFirstChildWhichIsA("BillboardGui", true) or tp:FindFirstChildWhichIsA("ParticleEmitter", true)) then
return tp
end
end
end
end
return nil
end
function TaxiBossMod.scanMapAsync(notifyUser)
if isTBScanning then return end
isTBScanning = true
lastFullTBScanTick = tick()
task.spawn(function()
refreshPlayerGuiBillboardCache(true)
table.clear(DiscoveredTBCustomers)
for _, folderName in ipairs({"Customers", "Passengers", "Clients", "WaitingCustomers", "NPCs"}) do
local folder = Svc.Workspace:FindFirstChild(folderName)
if folder then
for _, child in ipairs(folder:GetChildren()) do
TaxiBossMod.registerNode(child)
end
end
end
local descendants = Svc.Workspace:GetDescendants()
for i = 1, #descendants do
if not running or Config.ActiveGameMode ~= "TaxiBoss" then
isTBScanning = false
return
end
local d = descendants[i]
if d:IsA("Model") then
TaxiBossMod.registerNode(d)
end
if i % 250 == 0 then
task.wait()
end
end
isTBScanning = false
if notifyUser then
local cnt = 0
local minS, maxS = 99.9, 0.0
for model, info in pairs(DiscoveredTBCustomers) do
if TaxiBossMod.isCustomerWaiting(model, info) then
cnt = cnt + 1
if info.stars < minS then minS = info.stars end
if info.stars > maxS then maxS = info.stars end
end
end
if cnt == 0 then minS = 0.0 end
safeNotify("Taxi Boss \u{2022} \u{421}\u{43A}\u{430}\u{43D}", string.format("\u{41A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{43E}\u{432}: %d (\u{420}\u{435}\u{439}\u{442}\u{438}\u{43D}\u{433}: %.1f\u{2605} \u{2013} %.1f\u{2605})", cnt, minS, maxS), 3.5)
end
end)
end
function TaxiBossMod.selectBestCustomer(minS, maxS, priorityMode)
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
local _, vehRoot = getVehicleData()
local refPos = (vehRoot and vehRoot.Position) or (myRoot and myRoot.Position)
local candidates = {}
for model, info in pairs(DiscoveredTBCustomers) do
if TaxiBossMod.isCustomerWaiting(model, info) then
local st, csh, dName = TaxiBossMod.extractCustomerMeta(model, info.part)
info.stars = st
info.cash = csh
info.name = dName
if TaxiBossMod.passesStarFilter(st, minS, maxS) then
local dist = refPos and (info.part.Position - refPos).Magnitude or 0
table.insert(candidates, { model = model, info = info, dist = dist })
end
end
end
if #candidates == 0 then return nil end
table.sort(candidates, function(a, b)
if priorityMode == "Closest (\u{411}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{438}\u{435})" then
return a.dist < b.dist
elseif priorityMode == "Max Cash (\u{41C}\u{430}\u{43A}\u{441}. \u{43E}\u{43F}\u{43B}\u{430}\u{442}\u{430})" then
if a.info.cash ~= b.info.cash then
return a.info.cash > b.info.cash
end
return a.info.stars > b.info.stars
else
if math.abs(a.info.stars - b.info.stars) > 0.01 then
return a.info.stars > b.info.stars
end
return a.dist < b.dist
end
end)
return candidates[1].info
end
function TaxiBossMod.teleportToPosition(targetPos, holdZeroVel)
if not targetPos or targetPos.Magnitude < 3 then return false end
local seat, rootPart, vehicleModel = getVehicleData()
local char = getCharacter(LocalPlayer)
local charRoot = char and char:FindFirstChild("HumanoidRootPart")
local rayP = RaycastParams.new()
rayP.FilterType = Enum.RaycastFilterType.Exclude
local excl = {}
if char then table.insert(excl, char) end
if vehicleModel then table.insert(excl, vehicleModel) end
if TBDestBeacon then table.insert(excl, TBDestBeacon) end
rayP.FilterDescendantsInstances = excl
rayP.IgnoreWater = true
local groundPos = targetPos
local hit = Svc.Workspace:Raycast(targetPos + Vector3.new(0, 14, 0), Vector3.new(0, -45, 0), rayP)
if hit and hit.Instance and (hit.Instance.CanCollide or hit.Instance:IsA("Terrain")) then
groundPos = Vector3.new(targetPos.X, hit.Position.Y, targetPos.Z)
end
if seat and rootPart and vehicleModel then
local bboxCF, bboxSize = vehicleModel:GetBoundingBox()
local carBottomY = bboxCF.Position.Y - (bboxSize.Y * 0.5)
local clearance = math.clamp(seat.Position.Y - carBottomY, 1.8, 5.2)
local seatToPivot = seat.CFrame:ToObjectSpace(vehicleModel:GetPivot())
local _, yaw, _ = seat.CFrame:ToOrientation()
local destSeatCF = CFrame.new(groundPos + Vector3.new(0, clearance + 0.65, 0)) * CFrame.Angles(0, yaw, 0)
vehicleModel:PivotTo(destSeatCF * seatToPivot)
if holdZeroVel then
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
seat.AssemblyLinearVelocity = Vector3.zero
seat.AssemblyAngularVelocity = Vector3.zero
end
return true
elseif charRoot then
charRoot.CFrame = CFrame.new(groundPos + Vector3.new(0, 3.2, 0))
if holdZeroVel then
charRoot.AssemblyLinearVelocity = Vector3.zero
end
return true
end
return false
end
function TaxiBossMod.interactWithZone(zonePart, containerModel)
if not zonePart or not zonePart.Parent then return end
local seat, rootPart = getVehicleData()
local char = getCharacter(LocalPlayer)
local charRoot = char and char:FindFirstChild("HumanoidRootPart")
local touchers = {}
if seat then table.insert(touchers, seat) end
if rootPart and rootPart ~= seat then table.insert(touchers, rootPart) end
if charRoot then table.insert(touchers, charRoot) end
for i = 1, math.min(6, #CachedVehiclePartsList) do
local vp = CachedVehiclePartsList[i]
if vp and vp.Parent then table.insert(touchers, vp) end
end
if firetouchinterest and #touchers > 0 then
local targets = {zonePart}
if containerModel and containerModel.Parent then
for _, d in ipairs(containerModel:GetDescendants()) do
if d:IsA("BasePart") and d ~= zonePart and d:FindFirstChildOfClass("TouchTransmitter") then
table.insert(targets, d)
end
end
end
pcall(function()
for _, tPart in ipairs(targets) do
for _, cPart in ipairs(touchers) do
firetouchinterest(cPart, tPart, 0)
end
end
for _, tPart in ipairs(targets) do
for _, cPart in ipairs(touchers) do
firetouchinterest(cPart, tPart, 1)
end
end
end)
end
local prompt = zonePart:FindFirstChildOfClass("ProximityPrompt")
or (containerModel and containerModel:FindFirstChildWhichIsA("ProximityPrompt", true))
if prompt and prompt.Enabled then
triggerPrompt(prompt)
end
end
function TaxiBossMod.startAutoOrdersRunner()
TBActiveRunToken = TBActiveRunToken + 1
local myToken = TBActiveRunToken
task.spawn(function()
while running and Config.ActiveGameMode == "TaxiBoss" and Config.TBAutoOrders and TBActiveRunToken == myToken do
local seat, rootPart, vehicleModel = getVehicleData()
if not seat or not rootPart or not vehicleModel then
TBAutoStatusText = "<font color='#FBBF24'>\u{421}\u{44F}\u{434}\u{44C}\u{442}\u{435} \u{432} \u{43C}\u{430}\u{448}\u{438}\u{43D}\u{443} \u{442}\u{430}\u{43A}\u{441}\u{438}!</font>"
task.wait(0.35)
else
_M.setVehicleFlightNoClip(vehicleModel, true)
local activeDest = TaxiBossMod.findDestinationPart()
if not activeDest then
local minOrd = math.clamp(tonumber(Config.TBAutoMinStars) or 1.0, 1.0, 10.0)
local maxOrd = math.clamp(tonumber(Config.TBAutoMaxStars) or 10.0, 1.0, 10.0)
local chosen = TaxiBossMod.selectBestCustomer(minOrd, maxOrd, Config.TBAutoPriority)
if not chosen then
TBAutoStatusText = string.format(
"<font color='#9CA3AF'>\u{41F}\u{43E}\u{438}\u{441}\u{43A} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{430} (%.1f\u{2605}\u{2013}%.1f\u{2605})...</font>",
math.min(minOrd, maxOrd),
math.max(minOrd, maxOrd)
)
if (tick() - lastFullTBScanTick) > 3.5 and not isTBScanning then
TaxiBossMod.scanMapAsync(false)
end
task.wait(0.35)
else
TBAutoStatusText = string.format(
"<font color='#38BDF8'>\u{415}\u{434}\u{435}\u{43C} \u{43A} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{443}: <b>\u{2605} %.1f</b></font>",
chosen.stars
)
local pickupHold = math.clamp(tonumber(Config.TBAutoPickupWait) or 0.65, 0.15, 5.0)
local startWait = tick()
while running and Config.ActiveGameMode == "TaxiBoss" and Config.TBAutoOrders and TBActiveRunToken == myToken do
if not chosen.part or not chosen.part.Parent then break end
TaxiBossMod.teleportToPosition(chosen.part.Position, true)
TaxiBossMod.interactWithZone(chosen.part, chosen.model)
activeDest = TaxiBossMod.findDestinationPart()
if activeDest or not TaxiBossMod.isCustomerWaiting(chosen.model, chosen) then
break
end
if (tick() - startWait) >= pickupHold then
break
end
task.wait(0.08)
end
end
end
activeDest = activeDest or TaxiBossMod.findDestinationPart()
if activeDest and activeDest.Parent and running and Config.ActiveGameMode == "TaxiBoss" and Config.TBAutoOrders and TBActiveRunToken == myToken then
TBAutoStatusText = "<font color='#4ADE80'><b>\u{414}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{43A}\u{430} \u{43D}\u{430} \u{43A}\u{43E}\u{43D}\u{435}\u{446} \u{43C}\u{430}\u{440}\u{448}\u{440}\u{443}\u{442}\u{430} (\u{424}\u{438}\u{43D}\u{438}\u{448})!</b></font>"
local dropHold = math.clamp(tonumber(Config.TBAutoDropoffWait) or 0.65, 0.15, 5.0)
local dropStart = tick()
while running and Config.ActiveGameMode == "TaxiBoss" and Config.TBAutoOrders and TBActiveRunToken == myToken do
if not activeDest or not activeDest.Parent then break end
TaxiBossMod.teleportToPosition(activeDest.Position, true)
TaxiBossMod.interactWithZone(activeDest, activeDest.Parent)
local stillDest = TaxiBossMod.findDestinationPart()
if not stillDest or not activeDest.Parent then
break
end
if (tick() - dropStart) >= dropHold then
break
end
task.wait(0.08)
end
TBCompletedOrders = TBCompletedOrders + 1
TBAutoStatusText = string.format("<font color='#4ADE80'>\u{2714} \u{417}\u{430}\u{43A}\u{430}\u{437} #%d \u{432}\u{44B}\u{43F}\u{43E}\u{43B}\u{43D}\u{435}\u{43D}!</font>", TBCompletedOrders)
if not Config.TBAutoLoop then
Config.TBAutoOrders = false
local toggleRef = tabsContainer:FindFirstChild("TBAutoOrders", true)
local switch = toggleRef and toggleRef:FindFirstChild("Switch", true)
local dot = switch and switch:FindFirstChild("Dot")
if switch and dot then
switch.BackgroundColor3 = Color3.fromRGB(38, 42, 52)
dot.Position = UDim2.new(0, 3, 0.5, -4)
end
break
end
task.wait(0.25)
else
task.wait(0.15)
end
end
end
local _, _, curVeh = getVehicleData()
_M.setVehicleFlightNoClip(curVeh, false)
if not Config.TBAutoOrders then
TBAutoStatusText = "\u{412}\u{44B}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{43E}"
end
end)
end
function TaxiBossMod.syncVisuals()
if not running or Config.ActiveGameMode ~= "TaxiBoss" then
TaxiBossMod.clearAllVisuals()
return
end
local rawMin = math.clamp(tonumber(Config.TBESPMinStars) or 1.0, 1.0, 10.0)
local rawMax = math.clamp(tonumber(Config.TBESPMaxStars) or 10.0, 1.0, 10.0)
local minS = math.min(rawMin, rawMax)
local maxS = math.max(rawMin, rawMax)
local myChar = getCharacter(LocalPlayer)
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
local _, vehRoot = getVehicleData()
local refPos = (vehRoot and vehRoot.Position) or (myRoot and myRoot.Position)
local activeCount = 0
local matchingList = {}
local detectedMin, detectedMax = 99.9, 0.0
for model, vis in pairs(TBCustomerVisuals) do
local info = DiscoveredTBCustomers[model]
local valid = Config.TBCustomerESP and info and TaxiBossMod.isCustomerWaiting(model, info)
and TaxiBossMod.passesStarFilter(info.stars, minS, maxS)
if not valid then
pcall(function()
if vis.HL then vis.HL:Destroy() end
if vis.BB then vis.BB:Destroy() end
end)
TBCustomerVisuals[model] = nil
end
end
local now = tick()
for model, info in pairs(DiscoveredTBCustomers) do
if TaxiBossMod.isCustomerWaiting(model, info) then
local st, csh, dName = info.stars, info.cash, info.name
if not info.nextMetaTick or now >= info.nextMetaTick then
st, csh, dName = TaxiBossMod.extractCustomerMeta(model, info.part)
info.stars = st
info.cash = csh
info.name = dName
info.nextMetaTick = now + (st > 1.0 and 3.0 or 1.2)
end
activeCount = activeCount + 1
if st < detectedMin then detectedMin = st end
if st > detectedMax then detectedMax = st end
if TaxiBossMod.passesStarFilter(st, minS, maxS) then
local dist = refPos and math.floor((info.part.Position - refPos).Magnitude) or 0
table.insert(matchingList, { model = model, info = info, dist = dist })
end
end
end
table.sort(matchingList, function(a, b)
if math.abs(a.info.stars - b.info.stars) > 0.01 then
return a.info.stars > b.info.stars
end
return a.dist < b.dist
end)
local bestModel = matchingList[1] and matchingList[1].model or nil
if Config.TBCustomerESP then
local activeHLCount = 0
for _, vis in pairs(TBCustomerVisuals) do
if vis.HL then activeHLCount = activeHLCount + 1 end
end
for idx, item in ipairs(matchingList) do
local model = item.model
local info = item.info
local dist = item.dist
local st = info.stars
local csh = info.cash
local isBest = (model == bestModel)
local col, hex, tierTag = TaxiBossMod.getStarTierStyle(st)
local vis = TBCustomerVisuals[model]
if not vis then
local hl = nil
if activeHLCount < 24 then
hl = Instance.new("Highlight")
hl.Name = "TB_Cust_HL"
hl.Adornee = model
hl.FillColor = col
hl.OutlineColor = isBest and Color3.fromRGB(255, 255, 255) or col
hl.FillTransparency = isBest and 0.18 or ((st >= 7.0) and 0.30 or 0.48)
hl.OutlineTransparency = 0
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = EspContainer
activeHLCount = activeHLCount + 1
end
local bb = Instance.new("BillboardGui")
bb.Name = "TB_Cust_Tag"
bb.Adornee = info.part
bb.Size = UDim2.new(0, 220, 0, 44)
bb.StudsOffset = Vector3.new(0, 3.6, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 12000
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = col
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = isBest and 12 or ((st >= 7.0) and 11 or 10)
lbl.TextStrokeTransparency = 0.08
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
lbl.RichText = true
vis = { HL = hl, BB = bb, Label = lbl, lastText = "", lastStars = -1, lastBest = nil }
TBCustomerVisuals[model] = vis
end
if vis.lastStars ~= st or vis.lastBest ~= isBest then
vis.lastStars = st
vis.lastBest = isBest
vis.Label.TextColor3 = col
vis.Label.TextSize = isBest and 12 or ((st >= 7.0) and 11 or 10)
if vis.HL then
vis.HL.FillColor = col
vis.HL.OutlineColor = isBest and Color3.fromRGB(255, 255, 255) or col
vis.HL.FillTransparency = isBest and 0.18 or ((st >= 7.0) and 0.30 or 0.48)
end
end
local bestBadge = isBest and "<font color='#FDE047'>\u{1F451} BEST \u{2022} </font>" or ""
local starMain = string.format("%s<font color='%s'><b>\u{2605} %s / 10.0 [%s]</b></font>", bestBadge, hex, formatStarRating(st), tierTag)
local cashStr = formatCashAmount(csh)
local subLine = (cashStr ~= "")
and string.format("<font color='#4ADE80'><b>%s</b></font>  <font color='#94A3B8'>\u{2022}</font>  <font color='#E2E8F0'>%dm</font>", cashStr, dist)
or string.format("<font color='#E2E8F0'>\u{1F4CD} %dm</font>", dist)
local newTxt = starMain .. "\n" .. subLine
if vis.lastText ~= newTxt then
vis.lastText = newTxt
vis.Label.Text = newTxt
end
end
end
if activeCount == 0 then
TBMapMinStars, TBMapMaxStars = 0.0, 0.0
else
TBMapMinStars, TBMapMaxStars = detectedMin, detectedMax
end
local destPart = nil
if Config.TBESPShowDestination then
local dtSince = now - (TaxiBossMod._lastDestTick or 0)
if TaxiBossMod._cachedDest and TaxiBossMod._cachedDest.Parent and dtSince < 0.65 then
destPart = TaxiBossMod._cachedDest
elseif dtSince >= ((TaxiBossMod._cachedDest ~= nil) and 0.65 or 1.65) then
TaxiBossMod._lastDestTick = now
destPart = TaxiBossMod.findDestinationPart()
TaxiBossMod._cachedDest = destPart
end
end
if destPart and destPart.Parent then
if not TBDestVisual or TBDestVisual.Part ~= destPart then
if TBDestVisual then
pcall(function()
if TBDestVisual.HL then TBDestVisual.HL:Destroy() end
if TBDestVisual.Box then TBDestVisual.Box:Destroy() end
if TBDestVisual.BB then TBDestVisual.BB:Destroy() end
end)
end
local box = Instance.new("SelectionBox")
box.Name = "TB_Dest_Box"
box.Adornee = destPart
box.Color3 = Color3.fromRGB(34, 197, 94)
box.LineThickness = 0.06
box.Parent = EspContainer
local bb = Instance.new("BillboardGui")
bb.Name = "TB_Dest_Tag"
bb.Adornee = destPart
bb.Size = UDim2.new(0, 190, 0, 36)
bb.StudsOffset = Vector3.new(0, 4.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = 12000
bb.Parent = EspContainer
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(74, 222, 128)
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 11
lbl.TextStrokeTransparency = 0.1
lbl.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
TBDestVisual = { Part = destPart, Box = box, BB = bb, Label = lbl, lastDist = -1 }
end
if TBDestVisual and refPos then
local dDist = math.floor((destPart.Position - refPos).Magnitude)
if TBDestVisual.lastDist ~= dDist then
TBDestVisual.lastDist = dDist
TBDestVisual.Label.Text = string.format("\u{1F3C1} \u{424}\u{418}\u{41D}\u{418}\u{428} \u{41C}\u{410}\u{420}\u{428}\u{420}\u{423}\u{422}\u{410} [%dm]", dDist)
end
end
elseif TBDestVisual then
pcall(function()
if TBDestVisual.HL then TBDestVisual.HL:Destroy() end
if TBDestVisual.Box then TBDestVisual.Box:Destroy() end
if TBDestVisual.BB then TBDestVisual.BB:Destroy() end
end)
TBDestVisual = nil
end
if Config.TBStatusHUD then
local lines = {
string.format(
"\u{41D}\u{430} \u{43A}\u{430}\u{440}\u{442}\u{435}: <b>%d</b> \u{43A}\u{43B}. (\u{417}\u{432}\u{451}\u{437}\u{434}\u{44B}: <font color='#FACC15'><b>%.1f\u{2605} \u{2013} %.1f\u{2605}</b></font>)\n\u{424}\u{438}\u{43B}\u{44C}\u{442}\u{440} ESP: <font color='#38BDF8'><b>%.1f\u{2605} \u{2013} %.1f\u{2605}</b></font> (\u{41F}\u{43E}\u{434}\u{445}\u{43E}\u{434}\u{438}\u{442}: <b>%d</b>)\n\u{410}\u{432}\u{442}\u{43E}-\u{437}\u{430}\u{43A}\u{430}\u{437}\u{44B}: %s | \u{412}\u{44B}\u{43F}\u{43E}\u{43B}\u{43D}\u{435}\u{43D}\u{43E}: <b>%d</b>\n",
activeCount, TBMapMinStars, TBMapMaxStars, minS, maxS, #matchingList,
Config.TBAutoOrders and TBAutoStatusText or "<font color='#9CA3AF'>\u{412}\u{44B}\u{43A}\u{43B}</font>",
TBCompletedOrders
)
}
if #matchingList == 0 then
lines[#lines + 1] = "<font color='#9CA3AF'>\u{41D}\u{435}\u{442} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{43E}\u{432} \u{432} \u{432}\u{44B}\u{431}\u{440}\u{430}\u{43D}\u{43D}\u{43E}\u{43C} \u{434}\u{438}\u{430}\u{43F}\u{430}\u{437}\u{43E}\u{43D}\u{435} \u{437}\u{432}\u{451}\u{437}\u{434}...</font>"
else
local maxRows = math.min(#matchingList, 8)
for i = 1, maxRows do
local row = matchingList[i]
local _, hex = TaxiBossMod.getStarTierStyle(row.info.stars)
local cashTxt = (row.info.cash > 0) and string.format(" (<font color='#4ADE80'>%s</font>)", formatCashAmount(row.info.cash)) or ""
lines[#lines + 1] = string.format(
"%d. <font color='%s'><b>[\u{2605} %s]</b></font>%s \u{2014} <b>%dm</b>",
i, hex, formatStarRating(row.info.stars), cashTxt, row.dist
)
end
end
showModeHUD("TAXI BOSS \u{2022} \u{420}\u{410}\u{414}\u{410}\u{420} \u{41A}\u{41B}\u{418}\u{415}\u{41D}\u{422}\u{41E}\u{412}", table.concat(lines, "\n"))
end
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.25)
if Config.ActiveGameMode == "TaxiBoss" then
pcall(function()
if ((tick() - lastFullTBScanTick) > 45 or next(DiscoveredTBCustomers) == nil) and not isTBScanning then
TaxiBossMod.scanMapAsync(false)
end
TaxiBossMod.syncVisuals()
end)
end
end
end))
function TaxiBossMod.buildMode(parent)
createButton(parent, "TBScanBtn", function()
TaxiBossMod.scanMapAsync(true)
end)
createFeatureCard(parent, "TBCustomerESP", {
callback = function(state)
if not state then
TaxiBossMod.clearAllVisuals()
else
TaxiBossMod.syncVisuals()
end
end,
sub = {
{ type = "number", key = "TBESPMinStars", min = 1.0, max = 10.0, callback = function() TaxiBossMod.syncVisuals() end },
{ type = "number", key = "TBESPMaxStars", min = 1.0, max = 10.0, callback = function() TaxiBossMod.syncVisuals() end },
{ type = "toggle", key = "TBESPShowDestination", callback = function() TaxiBossMod.syncVisuals() end }
}
})
createFeatureCard(parent, "TBAutoOrders", {
callback = function(state)
if state then
TaxiBossMod.startAutoOrdersRunner()
else
TaxiBossMod.stopAutoOrders()
end
end,
sub = {
{ type = "number", key = "TBAutoMinStars", min = 1.0, max = 10.0 },
{ type = "number", key = "TBAutoMaxStars", min = 1.0, max = 10.0 },
{ type = "dropdown", key = "TBAutoPriority", options = {"Max Stars (\u{41B}\u{443}\u{447}\u{448}\u{438}\u{435} \u{2605})", "Closest (\u{411}\u{43B}\u{438}\u{436}\u{430}\u{439}\u{448}\u{438}\u{435})", "Max Cash (\u{41C}\u{430}\u{43A}\u{441}. \u{43E}\u{43F}\u{43B}\u{430}\u{442}\u{430})"} },
{ type = "number", key = "TBAutoPickupWait", min = 0.15, max = 5 },
{ type = "number", key = "TBAutoDropoffWait", min = 0.15, max = 5 },
{ type = "toggle", key = "TBAutoLoop" }
}
})
createToggle(parent, "TBStatusHUD", function(state)
if not state then
modeHUD.Visible = false
end
end)
createButton(parent, "TBTpBestCustomerBtn", function()
local chosen = TaxiBossMod.selectBestCustomer(
Config.TBAutoMinStars or Config.TBESPMinStars or 1.0,
Config.TBAutoMaxStars or Config.TBESPMaxStars or 10.0,
Config.TBAutoPriority
)
if chosen and chosen.part and chosen.part.Parent then
TaxiBossMod.teleportToPosition(chosen.part.Position, true)
TaxiBossMod.interactWithZone(chosen.part, chosen.model)
else
safeNotify("Taxi Boss", "\u{41F}\u{43E}\u{434}\u{445}\u{43E}\u{434}\u{44F}\u{449}\u{438}\u{439} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}!", 3)
end
end)
createButton(parent, "TBTpDestinationBtn", function()
local destPart = TaxiBossMod.findDestinationPart()
if destPart and destPart.Parent then
TaxiBossMod.teleportToPosition(destPart.Position, true)
TaxiBossMod.interactWithZone(destPart, destPart.Parent)
else
safeNotify("Taxi Boss", "\u{410}\u{43A}\u{442}\u{438}\u{432}\u{43D}\u{44B}\u{439} \u{43A}\u{43E}\u{43D}\u{435}\u{446} \u{43C}\u{430}\u{440}\u{448}\u{440}\u{443}\u{442}\u{430} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D} (\u{441}\u{43D}\u{430}\u{447}\u{430}\u{43B}\u{430} \u{432}\u{43E}\u{437}\u{44C}\u{43C}\u{438}\u{442}\u{435} \u{43A}\u{43B}\u{438}\u{435}\u{43D}\u{442}\u{430})!", 3)
end
end)
TaxiBossMod.scanMapAsync(true)
TBDescendantConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if running and Config.ActiveGameMode == "TaxiBoss" then
if desc:IsA("Model") or desc:IsA("BillboardGui") then
task.defer(function()
TaxiBossMod.registerNode(desc)
end)
end
end
end)
end
end)() end
local CartRideMod = {}
do (function()
local CartOrigCollide = {}
local CartNoClipKey = nil
local CartActiveKey = nil
local CartSeatToPivot = CFrame.identity
local CartBottomOffset = 1.6
local CartHoldPos = Vector3.zero
local CartCurrentYaw = 0
local CartWasFlying = false
local CartSettleUntil = 0
local CartSettleCollidedRestored = false
local CartSettleCF = nil
local CartSettleSeat = nil
local CartSettleModel = nil
local CartSettleSeatToPivot = CFrame.identity
local CartSettleRoot = nil
local CartGhostPart = nil
local CartGhostBox = nil
local CartGhostBB = nil
local CartGhostLabel = nil
local CartLastGhostTick = 0
local CartKeyConn = nil
local function syncCRSwitchUI(state)
local card = tabsContainer:FindFirstChild("CRCartFlyOn", true)
if not card then return end
local sw = card:FindFirstChild("Switch", true)
local dot = sw and sw:FindFirstChild("Dot")
local sDot = card:FindFirstChild("StatusDot", true)
if sw and dot then
sw.BackgroundColor3 = state and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
dot.Position = state and UDim2.new(1, -11, 0.5, -4) or UDim2.new(0, 3, 0.5, -4)
end
if sDot then
sDot.BackgroundColor3 = state and Config.ThemeColor or Color3.fromRGB(63, 68, 82)
end
end
local function getCartData()
local seat, rootPart, vehicleModel = getVehicleData()
if not seat then return nil, nil, nil end
if SafeRef.isWorkspace(vehicleModel) then
vehicleModel = nil
end
if vehicleModel and vehicleModel.Parent and vehicleModel.Parent:IsA("Model") and not SafeRef.isWorkspace(vehicleModel.Parent) then
local pModel = vehicleModel.Parent
local mLow = vehicleModel.Name:lower()
local pLow = pModel.Name:lower()
if (mLow:find("seat") or mLow:find("body") or mLow:find("chassis") or mLow:find("chair")
or pLow:find("cart") or pLow:find("minecart") or pLow:find("wagon")) then
local partCount = 0
local hasForeignHum = false
for _, d in ipairs(pModel:GetDescendants()) do
if d:IsA("BasePart") then
partCount = partCount + 1
if partCount > 85 then break end
elseif d:IsA("Humanoid") and not isLocalCharPart(d) then
hasForeignHum = true
break
end
end
if not hasForeignHum and partCount > 0 and partCount <= 85 then
vehicleModel = pModel
rebuildVehiclePartCache(vehicleModel)
end
end
end
return seat, rootPart, vehicleModel
end
local function collectCartParts(seat, vehicleModel)
local out = {}
local seen = {}
local function addPart(p)
if p and p:IsA("BasePart") and not seen[p] and not isLocalCharPart(p) then
seen[p] = true
table.insert(out, p)
end
end
if vehicleModel and vehicleModel.Parent then
for _, d in ipairs(vehicleModel:GetDescendants()) do
addPart(d)
end
end
if seat and seat.Parent and seat.GetConnectedParts then
pcall(function()
for _, cp in ipairs(seat:GetConnectedParts(true)) do
addPart(cp)
end
end)
end
addPart(seat)
return out
end
local function setCartNoClip(seat, vehicleModel, enable)
if enable then
if not seat then return end
local key = vehicleModel or seat
if CartNoClipKey == key then return end
setCartNoClip(nil, nil, false)
CartNoClipKey = key
for _, p in ipairs(collectCartParts(seat, vehicleModel)) do
if CartOrigCollide[p] == nil then
CartOrigCollide[p] = p.CanCollide
end
if p.CanCollide then
p.CanCollide = false
end
end
else
CartNoClipKey = nil
for p, orig in pairs(CartOrigCollide) do
if p and p.Parent then
pcall(function()
p.CanCollide = orig
end)
end
end
table.clear(CartOrigCollide)
end
end
local function zeroCartVelocity(seat, rootPart)
if rootPart and rootPart.Parent then
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
end
if seat and seat.Parent and seat ~= rootPart then
seat.AssemblyLinearVelocity = Vector3.zero
seat.AssemblyAngularVelocity = Vector3.zero
end
for p, _ in pairs(CartOrigCollide) do
if p and p.Parent then
p.AssemblyLinearVelocity = Vector3.zero
p.AssemblyAngularVelocity = Vector3.zero
end
end
end
local function computeCartBottomOffset(seat, vehicleModel)
local minY = -1.2
local foundAny = false
local invSeat = seat.CFrame:Inverse()
for _, p in ipairs(collectCartParts(seat, vehicleModel)) do
local origCol = CartOrigCollide[p]
local isSolid = (origCol == true) or (origCol == nil and p.CanCollide)
if p == seat or isSolid or p.Transparency < 0.95 then
local rel = invSeat * p.CFrame
local halfH = (
math.abs(rel.RightVector.Y) * p.Size.X
+ math.abs(rel.UpVector.Y) * p.Size.Y
+ math.abs(rel.LookVector.Y) * p.Size.Z
) * 0.5
local bottomY = rel.Position.Y - halfH
if not foundAny or bottomY < minY then
foundAny = true
minY = bottomY
end
end
end
return math.clamp(-minY, 0.25, 8.0)
end
local function ensureGhostVisuals()
if CartGhostPart and CartGhostPart.Parent then return end
CartGhostPart = markStealthInstance(Instance.new("Part"))
CartGhostPart.Name = generateNativeStealthName("RailGhost_")
CartGhostPart.Size = Vector3.new(3.8, 0.22, 6.2)
CartGhostPart.Anchored = true
CartGhostPart.CanCollide = false
CartGhostPart.CanQuery = false
CartGhostPart.CanTouch = false
CartGhostPart.Material = Enum.Material.Neon
CartGhostPart.Transparency = 0.62
CartGhostPart.Color = Color3.fromRGB(34, 197, 94)
CartGhostPart.Parent = EspContainer
CartGhostBox = Instance.new("SelectionBox")
CartGhostBox.Name = "RailGhost_Box"
CartGhostBox.Adornee = CartGhostPart
CartGhostBox.Color3 = Color3.fromRGB(74, 222, 128)
CartGhostBox.LineThickness = 0.05
CartGhostBox.SurfaceTransparency = 0.85
CartGhostBox.Parent = EspContainer
CartGhostBB = Instance.new("BillboardGui")
CartGhostBB.Name = "RailGhost_Tag"
CartGhostBB.Adornee = CartGhostPart
CartGhostBB.Size = UDim2.new(0, 175, 0, 28)
CartGhostBB.StudsOffset = Vector3.new(0, 1.5, 0)
CartGhostBB.AlwaysOnTop = true
CartGhostBB.MaxDistance = 800
CartGhostBB.Parent = EspContainer
CartGhostLabel = Instance.new("TextLabel", CartGhostBB)
CartGhostLabel.Size = UDim2.new(1, 0, 1, 0)
CartGhostLabel.BackgroundTransparency = 1
CartGhostLabel.Font = Enum.Font.GothamBold
CartGhostLabel.TextSize = 10
CartGhostLabel.TextColor3 = Color3.fromRGB(74, 222, 128)
CartGhostLabel.TextStrokeTransparency = 0.1
CartGhostLabel.TextStrokeColor3 = Color3.fromRGB(10, 12, 16)
end
function CartRideMod.hideGhost()
if CartGhostPart then
pcall(function() CartGhostPart:Destroy() end)
CartGhostPart = nil
end
if CartGhostBox then
pcall(function() CartGhostBox:Destroy() end)
CartGhostBox = nil
end
if CartGhostBB then
pcall(function() CartGhostBB:Destroy() end)
CartGhostBB = nil
CartGhostLabel = nil
end
end
local function getSortedAxes(part)
local cf = part.CFrame
local sz = part.Size
local axes = {
{ vec = cf.RightVector, len = sz.X },
{ vec = cf.UpVector,    len = sz.Y },
{ vec = cf.LookVector,  len = sz.Z }
}
table.sort(axes, function(a, b)
return a.len > b.len
end)
return axes[1], axes[2], axes[3]
end
local function findRailLandingPose(seat, vehicleModel, bottomOffset)
local char = getCharacter(LocalPlayer)
local excl = { EspContainer }
if char then table.insert(excl, char) end
if vehicleModel then table.insert(excl, vehicleModel) end
if seat and not vehicleModel then table.insert(excl, seat) end
if CartGhostPart then table.insert(excl, CartGhostPart) end
local ovParams = OverlapParams.new()
ovParams.FilterType = Enum.RaycastFilterType.Exclude
ovParams.FilterDescendantsInstances = excl
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.FilterDescendantsInstances = excl
rayParams.IgnoreWater = true
local seatPos = seat.Position
local flatLook = Vector3.new(seat.CFrame.LookVector.X, 0, seat.CFrame.LookVector.Z)
if flatLook.Magnitude < 0.05 then
flatLook = Vector3.new(0, 0, -1)
else
flatLook = flatLook.Unit
end
local rawParts = {}
local seenPart = {}
local function addCandidates(list)
for _, p in ipairs(list) do
if p and p:IsA("BasePart") and not SafeRef.isTerrain(p) and not seenPart[p] and not isStealthInstance(p) and not isLocalCharPart(p) then
seenPart[p] = true
table.insert(rawParts, p)
end
end
end
local okOv1, box1 = pcall(function()
return Svc.Workspace:GetPartBoundsInBox(
CFrame.new(seatPos.X, seatPos.Y - 12, seatPos.Z),
Vector3.new(26, 34, 26),
ovParams
)
end)
if okOv1 and box1 then
addCandidates(box1)
end
local downHit = Svc.Workspace:Raycast(seatPos + Vector3.new(0, 1.5, 0), Vector3.new(0, -240, 0), rayParams)
if downHit and downHit.Position then
local okOv2, box2 = pcall(function()
return Svc.Workspace:GetPartBoundsInBox(
CFrame.new(downHit.Position),
Vector3.new(24, 12, 24),
ovParams
)
end)
if okOv2 and box2 then
addCandidates(box2)
end
end
local railCandidates = {}
for _, p in ipairs(rawParts) do
if p.Anchored then
local pName = p.Name:lower()
local parName = (p.Parent and p.Parent.Name or ""):lower()
local gpName = (p.Parent and p.Parent.Parent and p.Parent.Parent.Name or ""):lower()
local pathLow = pName .. " " .. parName .. " " .. gpName
local nameMatch = pathLow:find("rail") or pathLow:find("track") or pathLow:find("ramp")
or pathLow:find("curve") or pathLow:find("turn") or pathLow:find("minecart")
or pathLow:find("sleeper") or pathLow:find("tie")
local isSleeper = pathLow:find("sleeper") or pathLow:find("tie") or pName:find("plank")
if p.CanCollide or nameMatch then
local longAx, midAx, shortAx = getSortedAxes(p)
if math.abs(longAx.vec.Y) <= 0.80 then
local delta = seatPos - p.Position
local halfLen = longAx.len * 0.5
local proj = math.clamp(delta:Dot(longAx.vec), -halfLen, halfLen)
local closestPt = p.Position + (longAx.vec * proj)
local perpHalfY = (math.abs(midAx.vec.Y) * midAx.len + math.abs(shortAx.vec.Y) * shortAx.len) * 0.5
local surfaceY = closestPt.Y + perpHalfY
if surfaceY <= (seatPos.Y + 4.5) then
local horizDist = Vector2.new(closestPt.X - seatPos.X, closestPt.Z - seatPos.Z).Magnitude
local vertDist = math.max(0, seatPos.Y - surfaceY)
local isRailShape = (longAx.len >= 3.0) and (shortAx.len <= 2.4)
and (longAx.len / math.max(0.2, math.min(midAx.len, shortAx.len)) >= 2.1)
and (midAx.len <= 10.5)
local isMetalMat = (p.Material == Enum.Material.Metal)
or (p.Material == Enum.Material.DiamondPlate)
or (p.Material == Enum.Material.CorrodedMetal)
local score = -(horizDist * 3.0) - (vertDist * 1.15)
if nameMatch then score = score + 30 end
if isRailShape then score = score + 24 end
if isRailShape and longAx.len >= 8.0 then
score = score + 14
elseif isRailShape and longAx.len >= 5.5 then
score = score + 6
end
if isMetalMat then score = score + 8 end
if isSleeper then score = score - 14 end
if horizDist < 4.5 then score = score + 18 end
if midAx.len > 14 then score = score - 18 end
if downHit and downHit.Instance == p then score = score + 20 end
table.insert(railCandidates, {
part = p,
longVec = longAx.vec,
longLen = longAx.len,
midLen = midAx.len,
shortLen = shortAx.len,
closestPt = closestPt,
surfaceY = surfaceY,
horizDist = horizDist,
vertDist = vertDist,
isRailShape = isRailShape,
nameMatch = nameMatch and true or false,
isSleeper = isSleeper and true or false,
score = score
})
end
end
end
end
end
table.sort(railCandidates, function(a, b)
return a.score > b.score
end)
local dropOffset = tonumber(Config.CRRailDropOffset) or 0.0
local best = nil
for _, c in ipairs(railCandidates) do
if c.isRailShape or c.nameMatch then
best = c
break
end
end
if best then
local dir = best.longVec
if best.isSleeper and best.longLen <= 8.0 then
dir = flatLook
else
if (dir.X * flatLook.X + dir.Z * flatLook.Z) < 0 then
dir = -dir
end
if math.abs(dir.Y) > 0.65 then
dir = Vector3.new(dir.X, 0, dir.Z)
end
if dir.Magnitude < 0.05 then
dir = flatLook
else
dir = dir.Unit
end
end
local right = Vector3.new(-dir.Z, 0, dir.X)
if right.Magnitude > 0.01 then
right = right.Unit
else
right = Vector3.xAxis
end
local centerPt = best.closestPt
local topY = best.surfaceY
local isPair = false
if not best.isSleeper then
local bestTwin = nil
local bestTwinLat = 0
local bestTwinScore = math.huge
for _, other in ipairs(railCandidates) do
if other ~= best and (other.isRailShape or other.nameMatch) and not other.isSleeper then
local dotAbs = math.abs(other.longVec:Dot(dir))
if dotAbs > 0.88 then
local lat = (other.closestPt - best.closestPt):Dot(right)
local absLat = math.abs(lat)
local dy = math.abs(other.surfaceY - best.surfaceY)
if absLat >= 1.2 and absLat <= 8.5 and dy <= 2.2 then
local tScore = math.abs(absLat - 3.6) + (dy * 3.0)
if tScore < bestTwinScore then
bestTwinScore = tScore
bestTwin = other
bestTwinLat = lat
end
end
end
end
end
if bestTwin then
centerPt = best.closestPt + (right * (bestTwinLat * 0.5))
topY = math.max(best.surfaceY, bestTwin.surfaceY)
isPair = true
end
end
local landingPos = Vector3.new(centerPt.X, topY + bottomOffset + 0.08 + dropOffset, centerPt.Z)
local alignDir = Config.CRAlignToRail and dir or flatLook
local landingCF = CFrame.lookAt(landingPos, landingPos + alignDir, Vector3.yAxis)
local ghostPos = Vector3.new(centerPt.X, topY + 0.14, centerPt.Z)
local ghostCF = CFrame.lookAt(ghostPos, ghostPos + alignDir, Vector3.yAxis)
return landingCF, ghostCF, true, isPair, (seatPos.Y - landingPos.Y)
end
if downHit and downHit.Instance and downHit.Position then
local topY = downHit.Position.Y
local landingPos = Vector3.new(downHit.Position.X, topY + bottomOffset + 0.08 + dropOffset, downHit.Position.Z)
local landingCF = CFrame.lookAt(landingPos, landingPos + flatLook, Vector3.yAxis)
local ghostPos = Vector3.new(downHit.Position.X, topY + 0.14, downHit.Position.Z)
local ghostCF = CFrame.lookAt(ghostPos, ghostPos + flatLook, Vector3.yAxis)
return landingCF, ghostCF, false, false, (seatPos.Y - landingPos.Y)
end
return nil, nil, false, false, 0
end
function CartRideMod.stopFlight(shouldSnap, silent)
CartWasFlying = false
Config.CRCartFlyOn = false
syncCRSwitchUI(false)
CartRideMod.hideGhost()
local seat, rootPart, vehicleModel = getCartData()
if not seat then
setCartNoClip(nil, nil, false)
CartActiveKey = nil
CartSettleUntil = 0
return
end
local sToP = vehicleModel and seat.CFrame:ToObjectSpace(vehicleModel:GetPivot()) or CartSeatToPivot
local bottomOff = computeCartBottomOffset(seat, vehicleModel)
if shouldSnap then
local landingCF, _, isRail, isPair = findRailLandingPose(seat, vehicleModel, bottomOff)
if landingCF then
CartSettleSeat = seat
CartSettleRoot = rootPart
CartSettleModel = vehicleModel
CartSettleSeatToPivot = sToP
CartSettleCF = landingCF
CartSettleCollidedRestored = false
CartSettleUntil = tick() + 0.28
if vehicleModel and vehicleModel.Parent then
vehicleModel:PivotTo(landingCF * sToP)
else
seat.CFrame = landingCF
end
zeroCartVelocity(seat, rootPart)
if not silent then
if isRail then
safeNotify(
"Cart Ride",
isPair and "\u{422}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{430} \u{43E}\u{442}\u{446}\u{435}\u{43D}\u{442}\u{440}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{43D}\u{430} \u{438} \u{43F}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{430} \u{440}\u{43E}\u{432}\u{43D}\u{43E} \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B}!" or "\u{422}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{430} \u{43F}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{430} \u{440}\u{43E}\u{432}\u{43D}\u{43E} \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{443}!",
2.5
)
else
safeNotify("Cart Ride", "\u{420}\u{435}\u{43B}\u{44C}\u{441}\u{44B} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{44B} \u{2014} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{430} \u{43F}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{430} \u{440}\u{43E}\u{432}\u{43D}\u{43E} \u{43D}\u{430} \u{43F}\u{43E}\u{432}\u{435}\u{440}\u{445}\u{43D}\u{43E}\u{441}\u{442}\u{44C}!", 2.5)
end
end
CartActiveKey = nil
return
elseif not silent then
safeNotify("Cart Ride", "\u{41F}\u{43E}\u{434} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{43E}\u{439} \u{43D}\u{435}\u{442} \u{440}\u{435}\u{43B}\u{44C}\u{441} \u{438}\u{43B}\u{438} \u{43F}\u{43E}\u{43B}\u{430} \u{2014} \u{43E}\u{441}\u{442}\u{430}\u{432}\u{43B}\u{435}\u{43D}\u{430} \u{440}\u{43E}\u{432}\u{43D}\u{43E} \u{432} \u{432}\u{43E}\u{437}\u{434}\u{443}\u{445}\u{435}!", 2.5)
end
end
setCartNoClip(nil, nil, false)
zeroCartVelocity(seat, rootPart)
CartActiveKey = nil
CartSettleUntil = 0
end
function CartRideMod.cleanup()
CartRideMod.hideGhost()
CartWasFlying = false
CartActiveKey = nil
CartSettleUntil = 0
setCartNoClip(nil, nil, false)
if CartKeyConn then
pcall(function() CartKeyConn:Disconnect() end)
CartKeyConn = nil
end
end
table.insert(connections, Svc.RunService.Heartbeat:Connect(function(dt)
if not running or Config.ActiveGameMode ~= "CartRideAroundNothing" then
if CartWasFlying or CartNoClipKey or CartGhostPart then
CartRideMod.hideGhost()
CartWasFlying = false
CartActiveKey = nil
CartSettleUntil = 0
setCartNoClip(nil, nil, false)
end
return
end
local now = tick()
if CartSettleUntil > 0 then
if now < CartSettleUntil and CartSettleSeat and CartSettleSeat.Parent and CartSettleCF then
if CartSettleModel and CartSettleModel.Parent then
CartSettleModel:PivotTo(CartSettleCF * CartSettleSeatToPivot)
else
CartSettleSeat.CFrame = CartSettleCF
end
if not CartSettleCollidedRestored and (CartSettleUntil - now) < 0.22 then
CartSettleCollidedRestored = true
setCartNoClip(nil, nil, false)
end
zeroCartVelocity(CartSettleSeat, CartSettleRoot)
return
else
CartSettleUntil = 0
setCartNoClip(nil, nil, false)
if CartSettleSeat and CartSettleSeat.Parent then
zeroCartVelocity(CartSettleSeat, CartSettleRoot)
end
CartSettleSeat = nil
CartSettleModel = nil
CartSettleRoot = nil
end
end
if not Config.CRCartFlyOn then
if CartWasFlying then
CartRideMod.stopFlight(Config.CRSnapOnDisable, false)
end
return
end
local seat, rootPart, vehicleModel = getCartData()
if not seat then
CartRideMod.hideGhost()
CartActiveKey = nil
setCartNoClip(nil, nil, false)
return
end
local key = vehicleModel or seat
if CartActiveKey ~= key then
CartActiveKey = key
CartSettleUntil = 0
CartSeatToPivot = (vehicleModel and vehicleModel.Parent) and seat.CFrame:ToObjectSpace(vehicleModel:GetPivot()) or CFrame.identity
CartBottomOffset = computeCartBottomOffset(seat, vehicleModel)
local fl = Vector3.new(seat.CFrame.LookVector.X, 0, seat.CFrame.LookVector.Z)
CartCurrentYaw = (fl.Magnitude > 0.05) and math.atan2(-fl.X, -fl.Z) or 0
CartHoldPos = seat.Position
setCartNoClip(seat, vehicleModel, true)
end
CartWasFlying = true
dt = math.clamp(dt, 0.001, 0.06)
local cam = Svc.Workspace.CurrentCamera
local camFwd = Vector3.new(0, 0, -1)
local camRight = Vector3.new(1, 0, 0)
if cam then
local fl = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
if fl.Magnitude > 0.01 then camFwd = fl.Unit end
local fr = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
if fr.Magnitude > 0.01 then camRight = fr.Unit end
end
local move = Vector3.zero
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + camFwd end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - camFwd end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + camRight end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - camRight end
if move.Magnitude > 0.01 then
move = move.Unit
end
local vert = 0
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.Space) then vert = vert + 1 end
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or Svc.UserInputService:IsKeyDown(Enum.KeyCode.Q) or Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
vert = vert - 1
end
local spd = math.clamp(tonumber(Config.CRFlySpeed) or 55, 5, 400)
local vertSpd = math.max(18, spd * 0.72)
CartHoldPos = CartHoldPos + (move * spd * dt) + Vector3.new(0, vert * vertSpd * dt, 0)
local targetYaw = math.atan2(-camFwd.X, -camFwd.Z)
local yawDiff = (targetYaw - CartCurrentYaw + math.pi) % (2 * math.pi) - math.pi
CartCurrentYaw = CartCurrentYaw + yawDiff * math.min(1, dt * 10)
local levelSeatCF = CFrame.new(CartHoldPos) * CFrame.Angles(0, CartCurrentYaw, 0)
if vehicleModel and vehicleModel.Parent then
vehicleModel:PivotTo(levelSeatCF * CartSeatToPivot)
else
seat.CFrame = levelSeatCF
end
zeroCartVelocity(seat, rootPart)
if Config.CRShowRailGhost and (now - CartLastGhostTick) >= 0.10 then
CartLastGhostTick = now
local _, ghostCF, isRail, isPair, dropDist = findRailLandingPose(seat, vehicleModel, CartBottomOffset)
if ghostCF then
ensureGhostVisuals()
local col = isRail and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(251, 191, 36)
CartGhostPart.CFrame = ghostCF
CartGhostPart.Color = col
CartGhostBox.Color3 = col
CartGhostLabel.TextColor3 = col
local tagName = isRail and (isPair and "\u{420}\u{415}\u{41B}\u{42C}\u{421}\u{42B}" or "\u{420}\u{415}\u{41B}\u{42C}\u{421}\u{410}") or "\u{41F}\u{41E}\u{41B}"
CartGhostLabel.Text = string.format("%s [%.1fm] \u{2022} R = \u{43F}\u{43E}\u{441}\u{430}\u{434}\u{43A}\u{430}", tagName, math.max(0, dropDist))
else
CartRideMod.hideGhost()
end
elseif not Config.CRShowRailGhost and CartGhostPart then
CartRideMod.hideGhost()
end
end))
function CartRideMod.buildMode(parent)
createFeatureCard(parent, "CRCartFlyOn", {
infoKey = "CRCartFlyInfo",
callback = function(state)
if state then
local seat = getCartData()
if not seat then
safeNotify("Cart Ride", "\u{421}\u{44F}\u{434}\u{44C} \u{432} \u{442}\u{435}\u{43B}\u{435}\u{436}\u{43A}\u{443}, \u{447}\u{442}\u{43E}\u{431}\u{44B} \u{432}\u{43A}\u{43B}\u{44E}\u{447}\u{438}\u{442}\u{44C} \u{440}\u{43E}\u{432}\u{43D}\u{44B}\u{439} \u{43F}\u{43E}\u{43B}\u{451}\u{442}!", 3)
else
safeNotify("Cart Ride", "\u{41F}\u{43E}\u{43B}\u{451}\u{442} \u{430}\u{43A}\u{442}\u{438}\u{432}\u{435}\u{43D}: WASD / Space / Shift \u{2022} R \u{2014} \u{43F}\u{43E}\u{441}\u{442}\u{430}\u{432}\u{438}\u{442}\u{44C} \u{43D}\u{430} \u{440}\u{435}\u{43B}\u{44C}\u{441}\u{44B}", 3)
end
else
CartRideMod.stopFlight(Config.CRSnapOnDisable, false)
end
end,
sub = {
{ type = "number", key = "CRFlySpeed", min = 5, max = 400 },
{ type = "toggle", key = "CRSnapOnDisable" },
{ type = "toggle", key = "CRAlignToRail" },
{ type = "toggle", key = "CRShowRailGhost" },
{ type = "number", key = "CRRailDropOffset", min = -2.0, max = 3.0 }
}
})
if CartKeyConn then
pcall(function() CartKeyConn:Disconnect() end)
end
CartKeyConn = Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if gpe or not running or Config.ActiveGameMode ~= "CartRideAroundNothing" then return end
if input.KeyCode == Enum.KeyCode.R and Config.CRCartFlyOn and ConfigKeyToBindName["CRCartFlyOn"] ~= "R" then
playClickSound()
Config.CRCartFlyOn = false
local card = tabsContainer:FindFirstChild("CRCartFlyOn", true)
local sw = card and card:FindFirstChild("Switch", true)
local dot = sw and sw:FindFirstChild("Dot")
local sDot = card and card:FindFirstChild("StatusDot", true)
if sw and dot then
sw.BackgroundColor3 = Color3.fromRGB(38, 42, 52)
dot.Position = UDim2.new(0, 3, 0.5, -4)
end
if sDot then
sDot.BackgroundColor3 = Color3.fromRGB(63, 68, 82)
end
CartRideMod.stopFlight(true, false)
end
end)
end
end)() end
local ChessMod = {}
do (function()
local FILES = "abcdefgh"
local PIECE_CHARS = { "P", "N", "B", "R", "Q", "K" }
local UNICODE_PIECES = {
["\u{2659}"] = 1,  ["\u{2658}"] = 2,  ["\u{2657}"] = 3,
["\u{2656}"] = 4,  ["\u{2655}"] = 5,  ["\u{2654}"] = 6,
["\u{265F}"] = -1, ["\u{265E}"] = -2, ["\u{265D}"] = -3,
["\u{265C}"] = -4, ["\u{265B}"] = -5, ["\u{265A}"] = -6
}
local FEN_CHAR_MAP = {
P = 1, N = 2, B = 3, R = 4, Q = 5, K = 6,
p = -1, n = -2, b = -3, r = -4, q = -5, k = -6
}
local MAT_VAL = { [1] = 100, [2] = 320, [3] = 335, [4] = 500, [5] = 900, [6] = 20000 }
local PHASE_W = { [1] = 0, [2] = 1, [3] = 1, [4] = 2, [5] = 4, [6] = 0 }
local PASSED_BONUS = { 0, 10, 22, 38, 65, 110, 165, 0 }
local MATE_SCORE = 30000
local START_BACK_TYPES = { 4, 2, 3, 5, 6, 3, 2, 4 }
local PST_MG = {
[1] = {
0,   0,   0,   0,   0,   0,   0,   0,
50,  50,  50,  50,  50,  50,  50,  50,
10,  10,  20,  30,  30,  20,  10,  10,
5,   5,  10,  27,  27,  10,   5,   5,
0,   0,   0,  24,  24,   0,   0,   0,
5,  -5, -10,   0,   0, -10,  -5,   5,
5,  10,  10, -20, -20,  10,  10,   5,
0,   0,   0,   0,   0,   0,   0,   0
},
[2] = {
-50, -40, -30, -30, -30, -30, -40, -50,
-40, -20,   0,   0,   0,   0, -20, -40,
-30,   0,  10,  15,  15,  10,   0, -30,
-30,   5,  15,  20,  20,  15,   5, -30,
-30,   0,  15,  20,  20,  15,   0, -30,
-30,   5,  10,  15,  15,  10,   5, -30,
-40, -20,   0,   5,   5,   0, -20, -40,
-50, -40, -30, -30, -30, -30, -40, -50
},
[3] = {
-20, -10, -10, -10, -10, -10, -10, -20,
-10,   0,   0,   0,   0,   0,   0, -10,
-10,   0,   5,  10,  10,   5,   0, -10,
-10,   5,   5,  10,  10,   5,   5, -10,
-10,   0,  10,  10,  10,  10,   0, -10,
-10,  10,  10,  10,  10,  10,  10, -10,
-10,   5,   0,   0,   0,   0,   5, -10,
-20, -10, -10, -10, -10, -10, -10, -20
},
[4] = {
0,   0,   0,   0,   0,   0,   0,   0,
5,  10,  10,  10,  10,  10,  10,   5,
-5,   0,   0,   0,   0,   0,   0,  -5,
-5,   0,   0,   0,   0,   0,   0,  -5,
-5,   0,   0,   0,   0,   0,   0,  -5,
-5,   0,   0,   0,   0,   0,   0,  -5,
-5,   0,   0,   0,   0,   0,   0,  -5,
0,   0,   0,   5,   5,   0,   0,   0
},
[5] = {
-20, -10, -10,  -5,  -5, -10, -10, -20,
-10,   0,   0,   0,   0,   0,   0, -10,
-10,   0,   5,   5,   5,   5,   0, -10,
-5,   0,   5,   5,   5,   5,   0,  -5,
0,   0,   5,   5,   5,   5,   0,  -5,
-10,   5,   5,   5,   5,   5,   0, -10,
-10,   0,   5,   0,   0,   0,   0, -10,
-20, -10, -10,  -5,  -5, -10, -10, -20
},
[6] = {
-30, -40, -40, -50, -50, -40, -40, -30,
-30, -40, -40, -50, -50, -40, -40, -30,
-30, -40, -40, -50, -50, -40, -40, -30,
-30, -40, -40, -50, -50, -40, -40, -30,
-20, -30, -30, -40, -40, -30, -30, -20,
-10, -20, -20, -20, -20, -20, -20, -10,
20,  20,   0,   0,   0,   0,  20,  20,
20,  30,  10,   0,   0,  10,  30,  20
}
}
local PST_EG_KING = {
-50, -40, -30, -20, -20, -30, -40, -50,
-30, -20, -10,   0,   0, -10, -20, -30,
-30, -10,  20,  30,  30,  20, -10, -30,
-30, -10,  30,  40,  40,  30, -10, -30,
-30, -10,  30,  40,  40,  30, -10, -30,
-30, -10,  20,  30,  30,  20, -10, -30,
-30, -30,   0,   0,   0,   0, -30, -30,
-50, -30, -30, -30, -30, -30, -30, -50
}
local bAND, bRSH, bLSH, bXOR = bit32.band, bit32.rshift, bit32.lshift, bit32.bxor
local SQ_RANK, SQ_FILE = {}, {}
local KNIGHT_TARGETS, KING_TARGETS = {}, {}
local DIAG_RAYS, ORTH_RAYS = {}, {}
local PAWN_ATK_BY_W, PAWN_ATK_BY_B = {}, {}
local PST_BAKED_MG, PST_BAKED_EG = {}, {}
local PHASE_SIGNED = {}
local function sqOf(r, c) return (r - 1) * 8 + c end
local function rankOf(sq) return SQ_RANK[sq] end
local function fileOf(sq) return SQ_FILE[sq] end
do (function()
local KNIGHT_DR = { -2, -2, -1, -1, 1, 1, 2, 2 }
local KNIGHT_DC = { -1, 1, -2, 2, -2, 2, -1, 1 }
local KING_DR   = { -1, -1, -1, 0, 0, 1, 1, 1 }
local KING_DC   = { -1, 0, 1, -1, 1, -1, 0, 1 }
local BISH_DR   = { -1, -1, 1, 1 }
local BISH_DC   = { -1, 1, -1, 1 }
local ROOK_DR   = { -1, 1, 0, 0 }
local ROOK_DC   = { 0, 0, -1, 1 }
for r = 1, 8 do
for c = 1, 8 do
local sq = (r - 1) * 8 + c
SQ_RANK[sq] = r; SQ_FILE[sq] = c
local kn = {}
for i = 1, 8 do
local nr, nc = r + KNIGHT_DR[i], c + KNIGHT_DC[i]
if nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 then kn[#kn + 1] = (nr - 1) * 8 + nc end
end
KNIGHT_TARGETS[sq] = kn
local kg = {}
for i = 1, 8 do
local nr, nc = r + KING_DR[i], c + KING_DC[i]
if nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 then kg[#kg + 1] = (nr - 1) * 8 + nc end
end
KING_TARGETS[sq] = kg
local drays = {}
for i = 1, 4 do
local ray = {}
local nr, nc = r + BISH_DR[i], c + BISH_DC[i]
while nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 do
ray[#ray + 1] = (nr - 1) * 8 + nc
nr = nr + BISH_DR[i]; nc = nc + BISH_DC[i]
end
drays[i] = ray
end
DIAG_RAYS[sq] = drays
local orays = {}
for i = 1, 4 do
local ray = {}
local nr, nc = r + ROOK_DR[i], c + ROOK_DC[i]
while nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 do
ray[#ray + 1] = (nr - 1) * 8 + nc
nr = nr + ROOK_DR[i]; nc = nc + ROOK_DC[i]
end
orays[i] = ray
end
ORTH_RAYS[sq] = orays
local pw = {}
if r > 1 then
if c > 1 then pw[#pw + 1] = (r - 2) * 8 + (c - 1) end
if c < 8 then pw[#pw + 1] = (r - 2) * 8 + (c + 1) end
end
PAWN_ATK_BY_W[sq] = pw
local pb = {}
if r < 8 then
if c > 1 then pb[#pb + 1] = r * 8 + (c - 1) end
if c < 8 then pb[#pb + 1] = r * 8 + (c + 1) end
end
PAWN_ATK_BY_B[sq] = pb
end
end
for pt = 1, 6 do
local mgW, egW, mgB, egB = {}, {}, {}, {}
local mat = MAT_VAL[pt]
for r = 1, 8 do
for c = 1, 8 do
local sq = (r - 1) * 8 + c
local piW = (8 - r) * 8 + c
local piB = (r - 1) * 8 + c
local mW = mat + PST_MG[pt][piW]
local mB = mat + PST_MG[pt][piB]
mgW[sq] = mW
egW[sq] = (pt == 6) and (mat + PST_EG_KING[piW]) or mW
mgB[sq] = -mB
egB[sq] = (pt == 6) and -(mat + PST_EG_KING[piB]) or -mB
end
end
PST_BAKED_MG[pt] = mgW; PST_BAKED_EG[pt] = egW
PST_BAKED_MG[-pt] = mgB; PST_BAKED_EG[-pt] = egB
PHASE_SIGNED[pt] = PHASE_W[pt]; PHASE_SIGNED[-pt] = PHASE_W[pt]
end
end)() end
local Z_H1, Z_H2, Z_CAST1, Z_CAST2, Z_EP1, Z_EP2 = {}, {}, {}, {}, {}, {}
local Z_TURN1, Z_TURN2 = 0, 0
do (function()
local zx = 2463534242
local function nextZ()
zx = bXOR(zx, bLSH(zx, 13))
zx = bXOR(zx, bRSH(zx, 17))
zx = bXOR(zx, bLSH(zx, 5))
return zx
end
for p = -6, 6 do
if p ~= 0 then
local t1, t2 = {}, {}
for sq = 1, 64 do t1[sq] = nextZ(); t2[sq] = nextZ() end
Z_H1[p] = t1; Z_H2[p] = t2
end
end
Z_TURN1, Z_TURN2 = nextZ(), nextZ()
for c = 0, 15 do Z_CAST1[c] = nextZ(); Z_CAST2[c] = nextZ() end
for ep = 0, 64 do Z_EP1[ep] = nextZ(); Z_EP2[ep] = nextZ() end
end)() end
local TT_MASK = 65535
local TT_LOCK, TT_SCORE, TT_DEPTH, TT_FLAG, TT_MOVE = {}, {}, {}, {}, {}
local function computeHash(st)
local h1, h2 = 0, 0
local b = st.b
for sq = 1, 64 do
local p = b[sq]
if p ~= 0 then
h1 = bXOR(h1, Z_H1[p][sq])
h2 = bXOR(h2, Z_H2[p][sq])
end
end
if st.turn == -1 then
h1 = bXOR(h1, Z_TURN1); h2 = bXOR(h2, Z_TURN2)
end
h1 = bXOR(h1, Z_CAST1[st.castle]); h2 = bXOR(h2, Z_CAST2[st.castle])
h1 = bXOR(h1, Z_EP1[st.ep]); h2 = bXOR(h2, Z_EP2[st.ep])
return h1, h2
end
local MAX_PLY = 32
local UNDO = {
frm = {}, to = {}, promo = {}, flag = {},
moved = {}, cap = {}, cast = {}, ep = {},
wk = {}, bk = {}, h1 = {}, h2 = {}
}
local MOVE_BUFS, SCORE_BUFS = {}, {}
for ply = 0, MAX_PLY do MOVE_BUFS[ply] = {}; SCORE_BUFS[ply] = {} end
local OPENING_BOOK = {
["rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w"] = { "e2e4", "d2d4", "c2c4", "g1f3" },
["rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b"] = { "e7e5", "c7c5", "e7e6", "c7c6" },
["rnbqkbnr/pppppppp/8/8/3P4/8/PPP1PPPP/RNBQKBNR b"] = { "d7d5", "g8f6" },
["rnbqkbnr/pppppppp/8/8/2P5/8/PP1PPPPP/RNBQKBNR b"] = { "e7e5", "g8f6", "c7c5" },
["rnbqkbnr/pppppppp/8/8/8/5N2/PPPPPPPP/RNBQKB1R b"] = { "d7d5", "g8f6" },
["rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w"] = { "g1f3", "f1c4" },
["rnbqkbnr/pppp1ppp/8/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R b"] = { "b8c6", "g8f6" },
["r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w"] = { "f1b5", "f1c4", "d2d4" },
["r1bqkbnr/pppp1ppp/2n5/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R b"] = { "f8c5", "g8f6" },
["r1bqk1nr/pppp1ppp/2n5/2b1p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w"] = { "c2c3", "d2d3", "e1g1" },
["r1bqkbnr/pppp1ppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R b"] = { "a7a6", "g8f6" },
["r1bqkbnr/1ppp1ppp/p1n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w"] = { "b5a4" },
["r1bqkbnr/1ppp1ppp/p1n5/4p3/B3P3/5N2/PPPP1PPP/RNBQK2R b"] = { "g8f6" },
["r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w"] = { "b1c3", "f1b5", "d2d3" },
["rnbqkb1r/pppp1ppp/5n2/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w"] = { "f3e5", "d2d4" },
["r1bqkbnr/pppp1ppp/2n5/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R b"] = { "e5d4" },
["r1bqkbnr/pppp1ppp/2n5/8/3pP3/5N2/PPP2PPP/RNBQKB1R w"] = { "f3d4" },
["rnbqkbnr/pp1ppppp/8/2p5/4P3/8/PPPP1PPP/RNBQKBNR w"] = { "g1f3", "b1c3" },
["rnbqkbnr/pp1ppppp/8/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R b"] = { "d7d6", "b8c6", "e7e6" },
["rnbqkbnr/pp2pppp/3p4/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w"] = { "d2d4" },
["r1bqkbnr/pp1ppppp/2n5/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w"] = { "d2d4" },
["rnbqkbnr/pp2pppp/3p4/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R b"] = { "c5d4" },
["rnbqkbnr/pp2pppp/3p4/8/3NP3/8/PPP2PPP/RNBQKB1R b"] = { "g8f6" },
["rnbqkbnr/pppp1ppp/4p3/8/4P3/8/PPPP1PPP/RNBQKBNR w"] = { "d2d4" },
["rnbqkbnr/pppp1ppp/4p3/8/3PP3/8/PPP2PPP/RNBQKBNR b"] = { "d7d5" },
["rnbqkbnr/ppp1pppp/4p3/3p4/3PP3/8/PPP2PPP/RNBQKBNR w"] = { "b1c3", "e4e5" },
["rnbqkbnr/pp1ppppp/2p5/8/4P3/8/PPPP1PPP/RNBQKBNR w"] = { "d2d4" },
["rnbqkbnr/pp1ppppp/2p5/8/3PP3/8/PPP2PPP/RNBQKBNR b"] = { "d7d5" },
["rnbqkbnr/pp2pppp/2p5/3p4/3PP3/8/PPP2PPP/RNBQKBNR w"] = { "b1c3", "e4e5" },
["rnbqkbnr/ppp1pppp/8/3p4/4P3/8/PPPP1PPP/RNBQKBNR w"] = { "e4d5" },
["rnbqkbnr/ppp1pppp/8/3P4/8/8/PPPP1PPP/RNBQKBNR b"] = { "d8d5", "g8f6" },
["rnbqkbnr/ppp1pppp/8/3p4/3P4/8/PPP1PPPP/RNBQKBNR w"] = { "c2c4", "g1f3", "c1f4" },
["rnbqkbnr/ppp1pppp/8/3p4/2PP4/8/PP2PPPP/RNBQKBNR b"] = { "e7e6", "c7c6" },
["rnbqkbnr/ppp1pppp/4p3/3p4/2PP4/8/PP2PPPP/RNBQKBNR w"] = { "b1c3", "g1f3" },
["rnbqkbnr/pp2pppp/2p5/3p4/2PP4/8/PP2PPPP/RNBQKBNR w"] = { "g1f3", "b1c3" },
["rnbqkb1r/pppppppp/5n2/8/3P4/8/PPP1PPPP/RNBQKBNR w"] = { "c2c4", "g1f3", "c1f4" },
["rnbqkb1r/pppppppp/5n2/8/2PP4/8/PP2PPPP/RNBQKBNR b"] = { "e7e6", "g7g6" },
["rnbqkb1r/pppp1ppp/4pn2/8/2PP4/8/PP2PPPP/RNBQKBNR w"] = { "b1c3", "g1f3" },
["rnbqkb1r/pppppp1p/5np1/8/2PP4/8/PP2PPPP/RNBQKBNR w"] = { "b1c3", "g1f3" },
["rnbqkb1r/pppppp1p/5np1/8/2PP4/2N5/PP2PPPP/R1BQKBNR b"] = { "f8g7", "d7d5" },
["rnbqkbnr/pppp1ppp/8/4p3/2P5/8/PP1PPPPP/RNBQKBNR w"] = { "b1c3", "g2g3" }
}
local function sqName(sq)
local c = SQ_FILE[sq]
return FILES:sub(c, c) .. tostring(SQ_RANK[sq])
end
local function parseSqName(s)
if not s or #s < 2 then return nil end
local f = FILES:find(s:sub(1, 1):lower(), 1, true)
local r = tonumber(s:sub(2, 2))
if f and r and r >= 1 and r <= 8 then return (r - 1) * 8 + f end
return nil
end
local function encodeMove(frm, to, promo, flag)
return (frm - 1) + bLSH(to - 1, 6) + bLSH(promo or 0, 12) + bLSH(flag or 0, 15)
end
local function decodeMove(m)
return bAND(m, 63) + 1, bAND(bRSH(m, 6), 63) + 1, bAND(bRSH(m, 12), 7), bRSH(m, 15)
end
local function moveUCI(m)
local frm, to, promo = decodeMove(m)
local s = sqName(frm) .. sqName(to)
if promo and promo > 0 then s = s .. PIECE_CHARS[promo]:lower() end
return s
end
local function newBoardState()
local b = {}
for i = 1, 64 do b[i] = 0 end
return { b = b, turn = 1, castle = 15, ep = 0, wKing = 5, bKing = 61, h1 = 0, h2 = 0 }
end
local function boardToKey(b)
local rows = {}
for r = 8, 1, -1 do
local empty, rowS, base = 0, "", (r - 1) * 8
for c = 1, 8 do
local p = b[base + c]
if p == 0 then
empty = empty + 1
else
if empty > 0 then rowS = rowS .. tostring(empty); empty = 0 end
local ch = PIECE_CHARS[p > 0 and p or -p]
rowS = rowS .. (p > 0 and ch or ch:lower())
end
end
if empty > 0 then rowS = rowS .. tostring(empty) end
rows[#rows + 1] = rowS
end
return table.concat(rows, "/")
end
local function parseFEN(fen)
if type(fen) ~= "string" then return nil end
local placement, side, castStr, epStr = fen:match("([pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+/[pnbrqkPNBRQK1-8]+)%s+([wb])%s*([KQkq%-]*)%s*([a-h1-8%-]*)")
if not placement or not side then return nil end
local st = newBoardState()
st.castle = 0
local r = 8
for rankStr in placement:gmatch("[^/]+") do
if r < 1 then return nil end
local c, base = 1, (r - 1) * 8
for i = 1, #rankStr do
local ch = rankStr:sub(i, i)
local num = tonumber(ch)
if num then
c = c + num
else
local p = FEN_CHAR_MAP[ch]
if not p or c > 8 then return nil end
local sq = base + c
st.b[sq] = p
if p == 6 then st.wKing = sq elseif p == -6 then st.bKing = sq end
c = c + 1
end
end
if c ~= 9 then return nil end
r = r - 1
end
if r ~= 0 then return nil end
st.turn = (side == "w") and 1 or -1
if castStr and castStr ~= "" and castStr ~= "-" then
if castStr:find("K", 1, true) then st.castle = st.castle + 1 end
if castStr:find("Q", 1, true) then st.castle = st.castle + 2 end
if castStr:find("k", 1, true) then st.castle = st.castle + 4 end
if castStr:find("q", 1, true) then st.castle = st.castle + 8 end
end
if epStr and #epStr == 2 and epStr ~= "-" then
local epSq = parseSqName(epStr)
if epSq then st.ep = epSq end
end
st.h1, st.h2 = computeHash(st)
return st
end
local function cloneState(st)
local nb, ob = {}, st.b
for i = 1, 64 do nb[i] = ob[i] end
local res = {
b = nb, turn = st.turn, castle = st.castle,
ep = st.ep, wKing = st.wKing, bKing = st.bKing,
h1 = st.h1 or 0, h2 = st.h2 or 0
}
if res.h1 == 0 and res.h2 == 0 then res.h1, res.h2 = computeHash(res) end
return res
end
local function isAttacked(st, sq, bySide)
local b = st.b
local pAtk = (bySide == 1) and PAWN_ATK_BY_W[sq] or PAWN_ATK_BY_B[sq]
for i = 1, #pAtk do if b[pAtk[i]] == bySide then return true end end
local kn = bySide * 2
local kTargets = KNIGHT_TARGETS[sq]
for i = 1, #kTargets do if b[kTargets[i]] == kn then return true end end
local kg = bySide * 6
local kgTargets = KING_TARGETS[sq]
for i = 1, #kgTargets do if b[kgTargets[i]] == kg then return true end end
local bi, qu = bySide * 3, bySide * 5
local drays = DIAG_RAYS[sq]
for i = 1, 4 do
local ray = drays[i]
for j = 1, #ray do
local p = b[ray[j]]
if p ~= 0 then if p == bi or p == qu then return true end; break end
end
end
local rk = bySide * 4
local orays = ORTH_RAYS[sq]
for i = 1, 4 do
local ray = orays[i]
for j = 1, #ray do
local p = b[ray[j]]
if p ~= 0 then if p == rk or p == qu then return true end; break end
end
end
return false
end
local function clearBit(mask, bitVal)
if bAND(mask, bitVal) ~= 0 then return mask - bitVal end
return mask
end
local function makeMoveFast(st, m, ply)
local b = st.b
local frm = bAND(m, 63) + 1
local to = bAND(bRSH(m, 6), 63) + 1
local promo = bAND(bRSH(m, 12), 7)
local flag = bRSH(m, 15)
local turn = st.turn
local moved = b[frm]
local captured = b[to]
local h1, h2 = st.h1, st.h2
local prevCastle, prevEp = st.castle, st.ep
UNDO.frm[ply] = frm; UNDO.to[ply] = to; UNDO.promo[ply] = promo; UNDO.flag[ply] = flag
UNDO.moved[ply] = moved; UNDO.cap[ply] = captured
UNDO.cast[ply] = prevCastle; UNDO.ep[ply] = prevEp
UNDO.wk[ply] = st.wKing; UNDO.bk[ply] = st.bKing
UNDO.h1[ply] = h1; UNDO.h2[ply] = h2
h1 = bXOR(h1, Z_EP1[prevEp], Z_CAST1[prevCastle], Z_H1[moved][frm])
h2 = bXOR(h2, Z_EP2[prevEp], Z_CAST2[prevCastle], Z_H2[moved][frm])
b[frm] = 0
if flag == 1 then
local capSq = to - turn * 8
captured = b[capSq]
UNDO.cap[ply] = captured
h1 = bXOR(h1, Z_H1[captured][capSq])
h2 = bXOR(h2, Z_H2[captured][capSq])
b[capSq] = 0
elseif captured ~= 0 then
h1 = bXOR(h1, Z_H1[captured][to])
h2 = bXOR(h2, Z_H2[captured][to])
end
local placed = (promo > 0) and (turn * promo) or moved
b[to] = placed
h1 = bXOR(h1, Z_H1[placed][to])
h2 = bXOR(h2, Z_H2[placed][to])
if flag == 2 then
if to == 7 then
b[6] = 4; b[8] = 0
h1 = bXOR(h1, Z_H1[4][8], Z_H1[4][6]); h2 = bXOR(h2, Z_H2[4][8], Z_H2[4][6])
elseif to == 3 then
b[4] = 4; b[1] = 0
h1 = bXOR(h1, Z_H1[4][1], Z_H1[4][4]); h2 = bXOR(h2, Z_H2[4][1], Z_H2[4][4])
elseif to == 63 then
b[62] = -4; b[64] = 0
h1 = bXOR(h1, Z_H1[-4][64], Z_H1[-4][62]); h2 = bXOR(h2, Z_H2[-4][64], Z_H2[-4][62])
elseif to == 59 then
b[60] = -4; b[57] = 0
h1 = bXOR(h1, Z_H1[-4][57], Z_H1[-4][60]); h2 = bXOR(h2, Z_H2[-4][57], Z_H2[-4][60])
end
end
local nc = prevCastle
if moved == 6 then
st.wKing = to
if bAND(nc, 1) ~= 0 then nc = nc - 1 end
if bAND(nc, 2) ~= 0 then nc = nc - 2 end
elseif moved == -6 then
st.bKing = to
if bAND(nc, 4) ~= 0 then nc = nc - 4 end
if bAND(nc, 8) ~= 0 then nc = nc - 8 end
end
if nc ~= 0 then
if (frm == 1 or to == 1) and bAND(nc, 2) ~= 0 then nc = nc - 2 end
if (frm == 8 or to == 8) and bAND(nc, 1) ~= 0 then nc = nc - 1 end
if (frm == 57 or to == 57) and bAND(nc, 8) ~= 0 then nc = nc - 8 end
if (frm == 64 or to == 64) and bAND(nc, 4) ~= 0 then nc = nc - 4 end
end
st.castle = nc
local newEp = (flag == 3) and (frm + turn * 8) or 0
st.ep = newEp
st.turn = -turn
st.h1 = bXOR(h1, Z_CAST1[nc], Z_EP1[newEp], Z_TURN1)
st.h2 = bXOR(h2, Z_CAST2[nc], Z_EP2[newEp], Z_TURN2)
end
local function unmakeMoveFast(st, ply)
local b = st.b
local turn = -st.turn
st.turn = turn
st.castle = UNDO.cast[ply]; st.ep = UNDO.ep[ply]
st.wKing = UNDO.wk[ply]; st.bKing = UNDO.bk[ply]
st.h1 = UNDO.h1[ply]; st.h2 = UNDO.h2[ply]
local frm, to, flag = UNDO.frm[ply], UNDO.to[ply], UNDO.flag[ply]
b[frm] = UNDO.moved[ply]
if flag == 1 then
b[to] = 0
b[to - turn * 8] = UNDO.cap[ply]
else
b[to] = UNDO.cap[ply]
end
if flag == 2 then
if to == 7 then b[8] = 4; b[6] = 0
elseif to == 3 then b[1] = 4; b[4] = 0
elseif to == 63 then b[64] = -4; b[62] = 0
elseif to == 59 then b[57] = -4; b[60] = 0 end
end
end
local function genPseudoMovesInto(st, capturesOnly, moves)
local b = st.b
local turn = st.turn
local n = 0
local isW = (turn == 1)
local epSq = st.ep
for sq = 1, 64 do
local p = b[sq]
if p ~= 0 and (isW and p > 0 or (not isW and p < 0)) then
local pt = isW and p or -p
if pt == 1 then
local r, c = SQ_RANK[sq], SQ_FILE[sq]
local fwdSq = sq + turn * 8
local promoRank = isW and 8 or 1
local nextR = r + turn
if fwdSq >= 1 and fwdSq <= 64 then
if b[fwdSq] == 0 then
if nextR == promoRank then
n = n + 1; moves[n] = encodeMove(sq, fwdSq, 5, 0)
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, fwdSq, 2, 0) end
elseif not capturesOnly then
n = n + 1; moves[n] = encodeMove(sq, fwdSq, 0, 0)
if r == (isW and 2 or 7) then
local dblSq = fwdSq + turn * 8
if b[dblSq] == 0 then n = n + 1; moves[n] = encodeMove(sq, dblSq, 0, 3) end
end
end
end
if c > 1 then
local capSq = fwdSq - 1
local t = b[capSq]
if t ~= 0 and (isW and t < 0 or (not isW and t > 0)) then
if nextR == promoRank then
n = n + 1; moves[n] = encodeMove(sq, capSq, 5, 0)
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, capSq, 2, 0) end
else
n = n + 1; moves[n] = encodeMove(sq, capSq, 0, 0)
end
elseif epSq ~= 0 and capSq == epSq then
n = n + 1; moves[n] = encodeMove(sq, capSq, 0, 1)
end
end
if c < 8 then
local capSq = fwdSq + 1
local t = b[capSq]
if t ~= 0 and (isW and t < 0 or (not isW and t > 0)) then
if nextR == promoRank then
n = n + 1; moves[n] = encodeMove(sq, capSq, 5, 0)
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, capSq, 2, 0) end
else
n = n + 1; moves[n] = encodeMove(sq, capSq, 0, 0)
end
elseif epSq ~= 0 and capSq == epSq then
n = n + 1; moves[n] = encodeMove(sq, capSq, 0, 1)
end
end
end
elseif pt == 2 then
local tgts = KNIGHT_TARGETS[sq]
for i = 1, #tgts do
local tSq = tgts[i]
local t = b[tSq]
if t == 0 then
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
elseif isW and t < 0 or (not isW and t > 0) then
n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0)
end
end
elseif pt == 6 then
local tgts = KING_TARGETS[sq]
for i = 1, #tgts do
local tSq = tgts[i]
local t = b[tSq]
if t == 0 then
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
elseif isW and t < 0 or (not isW and t > 0) then
n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0)
end
end
if not capturesOnly then
local cst = st.castle
if isW and sq == 5 and bAND(cst, 3) ~= 0 and not isAttacked(st, 5, -1) then
if bAND(cst, 1) ~= 0 and b[6] == 0 and b[7] == 0 and b[8] == 4 and not isAttacked(st, 6, -1) and not isAttacked(st, 7, -1) then
n = n + 1; moves[n] = encodeMove(5, 7, 0, 2)
end
if bAND(cst, 2) ~= 0 and b[4] == 0 and b[3] == 0 and b[2] == 0 and b[1] == 4 and not isAttacked(st, 4, -1) and not isAttacked(st, 3, -1) then
n = n + 1; moves[n] = encodeMove(5, 3, 0, 2)
end
elseif (not isW) and sq == 61 and bAND(cst, 12) ~= 0 and not isAttacked(st, 61, 1) then
if bAND(cst, 4) ~= 0 and b[62] == 0 and b[63] == 0 and b[64] == -4 and not isAttacked(st, 62, 1) and not isAttacked(st, 63, 1) then
n = n + 1; moves[n] = encodeMove(61, 63, 0, 2)
end
if bAND(cst, 8) ~= 0 and b[60] == 0 and b[59] == 0 and b[58] == 0 and b[57] == -4 and not isAttacked(st, 60, 1) and not isAttacked(st, 59, 1) then
n = n + 1; moves[n] = encodeMove(61, 59, 0, 2)
end
end
end
else
if pt == 3 or pt == 5 then
local drays = DIAG_RAYS[sq]
for i = 1, 4 do
local ray = drays[i]
for j = 1, #ray do
local tSq = ray[j]
local t = b[tSq]
if t == 0 then
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
else
if isW and t < 0 or (not isW and t > 0) then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
break
end
end
end
end
if pt == 4 or pt == 5 then
local orays = ORTH_RAYS[sq]
for i = 1, 4 do
local ray = orays[i]
for j = 1, #ray do
local tSq = ray[j]
local t = b[tSq]
if t == 0 then
if not capturesOnly then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
else
if isW and t < 0 or (not isW and t > 0) then n = n + 1; moves[n] = encodeMove(sq, tSq, 0, 0) end
break
end
end
end
end
end
end
end
return n
end
local function genLegalMoves(st, capturesOnly)
local pseudo = MOVE_BUFS[0]
local pn = genPseudoMovesInto(st, capturesOnly, pseudo)
local legal, turn, ln = {}, st.turn, 0
for i = 1, pn do
local m = pseudo[i]
makeMoveFast(st, m, 0)
local myKing = (turn == 1) and st.wKing or st.bKing
if myKing and myKing >= 1 and myKing <= 64 and not isAttacked(st, myKing, -turn) then
ln = ln + 1; legal[ln] = m
end
unmakeMoveFast(st, 0)
end
return legal
end
local function evaluate(st)
local b = st.b
local mg, eg, phase, wb, bb = 0, 0, 0, 0, 0
local wPF = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
local bPF = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
local wMaxP = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
local bMinP = { 9, 9, 9, 9, 9, 9, 9, 9, 9, 9 }
for sq = 1, 64 do
local p = b[sq]
if p ~= 0 then
mg = mg + PST_BAKED_MG[p][sq]
eg = eg + PST_BAKED_EG[p][sq]
phase = phase + PHASE_SIGNED[p]
if p == 3 then wb = wb + 1
elseif p == -3 then bb = bb + 1
elseif p == 1 then
local c, r = SQ_FILE[sq] + 1, SQ_RANK[sq]
wPF[c] = wPF[c] + 1
if r > wMaxP[c] then wMaxP[c] = r end
elseif p == -1 then
local c, r = SQ_FILE[sq] + 1, SQ_RANK[sq]
bPF[c] = bPF[c] + 1
if r < bMinP[c] then bMinP[c] = r end
end
end
end
if wb >= 2 then mg = mg + 35; eg = eg + 50 end
if bb >= 2 then mg = mg - 35; eg = eg - 50 end
for c = 2, 9 do
if wPF[c] > 0 then
local r = wMaxP[c]
if bMinP[c] >= r and bMinP[c - 1] >= r and bMinP[c + 1] >= r then
local pb = PASSED_BONUS[r]
eg = eg + pb; mg = mg + math.floor(pb * 0.5)
end
if wPF[c - 1] == 0 and wPF[c + 1] == 0 then mg = mg - 12; eg = eg - 15 end
if wPF[c] > 1 then mg = mg - 12; eg = eg - 18 end
end
if bPF[c] > 0 then
local r = bMinP[c]
if wMaxP[c] <= r and wMaxP[c - 1] <= r and wMaxP[c + 1] <= r then
local pb = PASSED_BONUS[9 - r]
eg = eg - pb; mg = mg - math.floor(pb * 0.5)
end
if bPF[c - 1] == 0 and bPF[c + 1] == 0 then mg = mg + 12; eg = eg + 15 end
if bPF[c] > 1 then mg = mg + 12; eg = eg + 18 end
end
end
if phase > 8 then
local wkF = SQ_FILE[st.wKing]
if SQ_RANK[st.wKing] == 1 then
if wkF >= 7 then
if b[14] == 1 then mg = mg + 12 end
if b[15] == 1 then mg = mg + 14 end
if b[16] == 1 then mg = mg + 10 end
elseif wkF <= 3 then
if b[9] == 1 then mg = mg + 10 end
if b[10] == 1 then mg = mg + 14 end
if b[11] == 1 then mg = mg + 12 end
end
end
local bkF = SQ_FILE[st.bKing]
if SQ_RANK[st.bKing] == 8 then
if bkF >= 7 then
if b[54] == -1 then mg = mg - 12 end
if b[55] == -1 then mg = mg - 14 end
if b[56] == -1 then mg = mg - 10 end
elseif bkF <= 3 then
if b[49] == -1 then mg = mg - 10 end
if b[50] == -1 then mg = mg - 14 end
if b[51] == -1 then mg = mg - 12 end
end
end
end
if phase > 24 then phase = 24 end
local score = math.floor((mg * phase + eg * (24 - phase)) / 24)
return (st.turn == 1) and score or -score
end
local function sortMovesBuf(b, moves, n, scores, pvMove, k1, k2, histTbl)
if n <= 1 then return end
for i = 1, n do
local m = moves[i]
local s = 0
if m == pvMove then
s = 1000000
else
local frm = bAND(m, 63) + 1
local to = bAND(bRSH(m, 6), 63) + 1
local promo = bAND(bRSH(m, 12), 7)
local flag = bRSH(m, 15)
local v = b[to]
local vic = (flag == 1) and 1 or (v >= 0 and v or -v)
if vic > 0 then
local a = b[frm]
local att = (a >= 0 and a or -a)
s = 50000 + MAT_VAL[vic] * 16 - MAT_VAL[att]
elseif m == k1 then
s = 40000
elseif m == k2 then
s = 35000
elseif flag == 2 then
s = 12000
elseif histTbl then
s = histTbl[frm * 64 + to] or 0
end
if promo > 0 then s = s + 45000 + MAT_VAL[promo] end
end
scores[i] = s
end
for i = 2, n do
local mv, sc, j = moves[i], scores[i], i - 1
while j >= 1 and scores[j] < sc do
moves[j + 1] = moves[j]; scores[j + 1] = scores[j]; j = j - 1
end
moves[j + 1] = mv; scores[j + 1] = sc
end
end
local ActiveSearchToken = 0
local CS = {
AssetPieceMap = {},
MeshPieceMap = {},
TileBgKeys = {},
CachedBoard = nil,
CachedFENSource = nil,
LastFENFullScanTick = 0,
CachedTurnLabel = nil,
LastTurnScanTick = 0,
CachedSideLabel = nil,
LastSideScanTick = 0,
LastBoardScanTick = 0,
LastStateKey = "",
LastStableKey = "",
LastStableTick = 0,
TrackedState = newBoardState(),
LastSentKey = nil,
LastPlayedMoveTick = 0,
RetryCount = 0,
LastRematchClickTick = 0,
CurrentBestMove = nil,
CurrentBestInfo = nil,
DetectedMySide = nil,
ManualSideFlip = false,
PieceCount = 0,
CalibratedWithoutLum = false,
DidAutoFlipMove1 = false,
GameHistory = {},
LastError = nil,
LastLoggedErr = nil,
StatusText = "\u{41F}\u{43E}\u{438}\u{441}\u{43A} \u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{43D}\u{43E}\u{439} \u{434}\u{43E}\u{441}\u{43A}\u{438}..."
}
local function findBestMove(origState, maxDepth, timeLimitSec, humanize, allowYield)
ActiveSearchToken = ActiveSearchToken + 1
local myToken = ActiveSearchToken
local st = cloneState(origState)
local legalRoot = genLegalMoves(st, false)
if #legalRoot == 0 then
local kingSq = (st.turn == 1) and st.wKing or st.bKing
local inCheck = (kingSq >= 1 and kingSq <= 64) and isAttacked(st, kingSq, -st.turn)
return nil, (inCheck and -MATE_SCORE or 0), 0, 0, (inCheck and "CHECKMATE" or "STALEMATE")
end
local bookKey = boardToKey(st.b) .. (st.turn == 1 and " w" or " b")
local bookList = OPENING_BOOK[bookKey]
if bookList and #bookList > 0 then
local pickUci = humanize and bookList[math.random(1, #bookList)] or bookList[1]
for _, m in ipairs(legalRoot) do
if moveUCI(m) == pickUci then
return m, 15, 0, 1, "BOOK"
end
end
end
if #legalRoot == 1 then
return legalRoot[1], evaluate(st), 1, 1, "FORCED"
end
local nodes, startT, lastYieldT, aborted = 0, os.clock(), os.clock(), false
local killers1, killers2, histTbl, rootScoresBuf = {}, {}, {}, {}
local pathH1, pathH2 = {}, {}
local gameHist = CS.GameHistory
local function isRepetition(ply)
local h1, h2 = st.h1, st.h2
for p = ply - 2, 0, -2 do
if pathH1[p] == h1 and pathH2[p] == h2 then return true end
end
for i = #gameHist, 1, -1 do
local gh = gameHist[i]
if gh.h1 == h1 and gh.h2 == h2 then return true end
end
return false
end
local function checkAbortAndYield()
if bAND(nodes, 2047) == 0 then
if myToken ~= ActiveSearchToken or not running then aborted = true; return end
local now = os.clock()
if (now - startT) >= timeLimitSec then aborted = true; return end
if allowYield and (now - lastYieldT) >= 0.012 then
task.wait()
lastYieldT = os.clock()
if myToken ~= ActiveSearchToken or not running then aborted = true end
end
end
end
local function quiesce(ply, alpha, beta, qDepth)
nodes = nodes + 1
checkAbortAndYield()
if aborted then return 0 end
local turn = st.turn
local kingSq = (turn == 1) and st.wKing or st.bKing
local inCheck = (kingSq >= 1 and kingSq <= 64) and isAttacked(st, kingSq, -turn)
local best = -MATE_SCORE - 100
local moves = MOVE_BUFS[ply]
local cn = 0
if not inCheck then
local stand = evaluate(st)
if qDepth <= 0 or ply >= MAX_PLY then return stand end
if stand >= beta then return stand end
if stand > alpha then alpha = stand end
best = stand
cn = genPseudoMovesInto(st, true, moves)
else
if qDepth <= 0 or ply >= MAX_PLY then return evaluate(st) end
cn = genPseudoMovesInto(st, false, moves)
end
sortMovesBuf(st.b, moves, cn, SCORE_BUFS[ply], 0, 0, 0, nil)
local legalCount = 0
for i = 1, cn do
local m = moves[i]
makeMoveFast(st, m, ply)
local myK = (turn == 1) and st.wKing or st.bKing
if myK >= 1 and myK <= 64 and not isAttacked(st, myK, -turn) then
legalCount = legalCount + 1
local sc = -quiesce(ply + 1, -beta, -alpha, qDepth - 1)
unmakeMoveFast(st, ply)
if aborted then return 0 end
if sc > best then best = sc end
if sc > alpha then alpha = sc end
if alpha >= beta then return best end
else
unmakeMoveFast(st, ply)
end
end
if inCheck and legalCount == 0 then return -MATE_SCORE + ply end
return best
end
local function negamax(depth, ply, alpha, beta, extLeft)
nodes = nodes + 1
checkAbortAndYield()
if aborted then return 0 end
if ply > 0 and isRepetition(ply) then return 0 end
local turn = st.turn
local kingSq = (turn == 1) and st.wKing or st.bKing
local inCheck = (kingSq >= 1 and kingSq <= 64) and isAttacked(st, kingSq, -turn)
if inCheck and extLeft > 0 and ply < MAX_PLY - 4 then
depth = depth + 1
extLeft = extLeft - 1
end
if depth <= 0 or ply >= MAX_PLY then
return quiesce(ply, alpha, beta, 4)
end
local origAlpha = alpha
local ttIdx = bAND(st.h1, TT_MASK) + 1
local ttLock = st.h2
local ttMove = 0
if TT_LOCK[ttIdx] == ttLock then
ttMove = TT_MOVE[ttIdx] or 0
local td = TT_DEPTH[ttIdx]
if td and td >= depth then
local ts = TT_SCORE[ttIdx]
local tf = TT_FLAG[ttIdx]
if ts > MATE_SCORE - 200 then ts = ts - ply
elseif ts < -MATE_SCORE + 200 then ts = ts + ply end
if tf == 0 then return ts
elseif tf == 1 and ts >= beta then return ts
elseif tf == 2 and ts <= alpha then return ts end
end
end
pathH1[ply] = st.h1; pathH2[ply] = st.h2
local pseudo = MOVE_BUFS[ply]
local pn = genPseudoMovesInto(st, false, pseudo)
sortMovesBuf(st.b, pseudo, pn, SCORE_BUFS[ply], ttMove, killers1[ply] or 0, killers2[ply] or 0, histTbl)
local legalCount = 0
local best = -MATE_SCORE - 100
local bestLocalMove = 0
for i = 1, pn do
local m = pseudo[i]
makeMoveFast(st, m, ply)
local myK = (turn == 1) and st.wKing or st.bKing
if myK >= 1 and myK <= 64 and not isAttacked(st, myK, -turn) then
legalCount = legalCount + 1
local sc = -negamax(depth - 1, ply + 1, -beta, -alpha, extLeft)
local capMade, promoMade = UNDO.cap[ply], UNDO.promo[ply]
unmakeMoveFast(st, ply)
if aborted then return 0 end
if sc > best then best = sc; bestLocalMove = m end
if sc > alpha then
alpha = sc
if alpha >= beta then
if capMade == 0 and promoMade == 0 then
if killers1[ply] ~= m then
killers2[ply] = killers1[ply] or 0
killers1[ply] = m
end
local hk = (bAND(m, 63) + 1) * 64 + (bAND(bRSH(m, 6), 63) + 1)
histTbl[hk] = math.min(25000, (histTbl[hk] or 0) + depth * depth)
end
local storeS = best
if storeS > MATE_SCORE - 200 then storeS = storeS + ply
elseif storeS < -MATE_SCORE + 200 then storeS = storeS - ply end
if not TT_LOCK[ttIdx] or depth >= (TT_DEPTH[ttIdx] or 0) or TT_LOCK[ttIdx] == ttLock then
TT_LOCK[ttIdx] = ttLock; TT_SCORE[ttIdx] = storeS
TT_DEPTH[ttIdx] = depth; TT_FLAG[ttIdx] = 1; TT_MOVE[ttIdx] = m
end
return best
end
end
else
unmakeMoveFast(st, ply)
end
end
if legalCount == 0 then return inCheck and (-MATE_SCORE + ply) or 0 end
local storeS = best
if storeS > MATE_SCORE - 200 then storeS = storeS + ply
elseif storeS < -MATE_SCORE + 200 then storeS = storeS - ply end
if not TT_LOCK[ttIdx] or depth >= (TT_DEPTH[ttIdx] or 0) or TT_LOCK[ttIdx] == ttLock then
TT_LOCK[ttIdx] = ttLock; TT_SCORE[ttIdx] = storeS; TT_DEPTH[ttIdx] = depth
TT_FLAG[ttIdx] = (best <= origAlpha) and 2 or 0
TT_MOVE[ttIdx] = bestLocalMove
end
return best
end
local bestMove, bestScore, completedDepth = legalRoot[1], 0, 0
local maxD = math.clamp(math.floor(tonumber(maxDepth) or 3), 1, 5)
local rootScores = {}
pathH1[0] = st.h1; pathH2[0] = st.h2
for d = 1, maxD do
sortMovesBuf(st.b, legalRoot, #legalRoot, rootScoresBuf, bestMove, 0, 0, histTbl)
local iterBestMove, iterBestScore = legalRoot[1], -MATE_SCORE - 100
local alpha, beta = -MATE_SCORE - 100, MATE_SCORE + 100
table.clear(rootScores)
for i = 1, #legalRoot do
local m = legalRoot[i]
makeMoveFast(st, m, 0)
local sc = -negamax(d - 1, 1, -beta, -alpha, 3)
unmakeMoveFast(st, 0)
if aborted and d > 1 then break end
rootScores[i] = { m = m, sc = sc }
if sc > iterBestScore then iterBestScore = sc; iterBestMove = m end
if sc > alpha then alpha = sc end
end
if not aborted or d == 1 then
bestMove = iterBestMove
bestScore = iterBestScore
completedDepth = d
if math.abs(bestScore) > (MATE_SCORE - 100) then break end
else
break
end
end
if humanize and not aborted and completedDepth >= 1 and math.abs(bestScore) < 20000 and #rootScores > 1 then
local nearBest = { { m = bestMove, sc = bestScore } }
local checked = 0
local floorSc = bestScore - 18
local verifyBeta = -(bestScore - 22)
local verifyAlpha = -(bestScore + 5)
for i = 1, #rootScores do
local cand = rootScores[i]
if cand.m ~= bestMove and cand.sc >= floorSc and checked < 8 then
checked = checked + 1
makeMoveFast(st, cand.m, 0)
local vsc = -negamax(completedDepth - 1, 1, verifyAlpha, verifyBeta, 3)
unmakeMoveFast(st, 0)
if aborted then break end
if vsc >= floorSc then
nearBest[#nearBest + 1] = { m = cand.m, sc = vsc }
end
end
end
if #nearBest > 1 then
local pick = nearBest[math.random(1, #nearBest)]
bestMove = pick.m; bestScore = pick.sc
end
end
if myToken ~= ActiveSearchToken then return nil, 0, 0, nodes, "CANCELLED" end
local tag = "OK"
makeMoveFast(st, bestMove, 0)
local oppK = (st.turn == 1) and st.wKing or st.bKing
if oppK and oppK >= 1 and oppK <= 64 and isAttacked(st, oppK, -st.turn) then
local oppMoves = genLegalMoves(st, false)
tag = (#oppMoves == 0) and "CHECKMATE!" or "CHECK"
end
unmakeMoveFast(st, 0)
return bestMove, bestScore, completedDepth, nodes, tag
end
local function formatEval(scoreCp, sideToMove)
local whiteCp = (sideToMove == 1) and scoreCp or -scoreCp
if math.abs(whiteCp) > (MATE_SCORE - 100) then
local plies = MATE_SCORE - math.abs(whiteCp)
local mateIn = math.max(1, math.ceil(plies / 2))
return (whiteCp > 0) and ("+M" .. tostring(mateIn)) or ("-M" .. tostring(mateIn))
end
return string.format("%+.2f", whiteCp / 100)
end
local function chessBrand()
return (Config.Language == "EN") and "CHESS" or "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}"
end
local function getColorLuminance(c)
if typeof(c) ~= "Color3" then return nil end
return c.R * 0.299 + c.G * 0.587 + c.B * 0.114
end
local function colorBucketKey(c)
if typeof(c) ~= "Color3" then return "nil" end
return string.format("%d_%d_%d", math.floor(c.R * 6 + 0.5), math.floor(c.G * 6 + 0.5), math.floor(c.B * 6 + 0.5))
end
local function getRefWorldPos()
local _, root, hum = SafeRef.getLocalRig()
if hum and hum.SeatPart then return hum.SeatPart.Position, true end
if root and root.Parent then return root.Position, false end
local cam = Svc.Workspace.CurrentCamera
if cam then return cam.CFrame.Position, false end
return nil, false
end
local function isGuiActuallyVisible(obj, stopAncestor)
local cur = obj
while cur and cur ~= stopAncestor do
if cur:IsA("GuiObject") and not cur.Visible then return false end
cur = cur.Parent
end
if stopAncestor then
if stopAncestor:IsA("ScreenGui") or stopAncestor:IsA("SurfaceGui") then
if not stopAncestor.Enabled then return false end
end
end
return true
end
local function isTileLikeContainerName(nm)
if not nm or nm == "" then return false end
local l = nm:lower()
if l:find("square", 1, true) or l:find("tile", 1, true) or l:find("cell", 1, true)
or l:find("slot", 1, true) or l:find("box", 1, true) or l:find("board", 1, true)
or l:find("dark", 1, true) or l:find("light", 1, true) then
return true
end
if l:match("^[a-h][1-8]$") or l:match("^r[0-8]c[0-8]$") then return true end
return false
end
local function getPieceColorFromWord(s)
if not s or s == "" then return nil end
local l = utf8Lower(s)
if l:find("white", 1, true) or l:find("ivory", 1, true) or l:find("cream", 1, true)
or l:find("light", 1, true) or l:find("bright", 1, true) or l:find("\u{431}\u{435}\u{43B}", 1, true) or l:find("\u{441}\u{432}\u{435}\u{442}\u{43B}", 1, true) then
return 1
end
if l:find("black", 1, true) or l:find("ebony", 1, true) or l:find("walnut", 1, true)
or l:find("dark", 1, true) or l:find("\u{447}\u{435}\u{440}\u{43D}", 1, true) or l:find("\u{447}\u{451}\u{440}\u{43D}", 1, true) or l:find("\u{442}\u{435}\u{43C}\u{43D}", 1, true) or l:find("\u{442}\u{451}\u{43C}\u{43D}", 1, true) then
return -1
end
return nil
end
local function getSafeParentColorHint(parentName)
if not parentName or parentName == "" then return nil end
if isTileLikeContainerName(parentName) then return nil end
local l = utf8Lower(parentName):gsub("[%s_%-]", "")
if l == "white" or l == "w" or l == "whitepieces" or l == "wpieces" or l == "teamwhite" or l == "whitep" or l == "\u{431}\u{435}\u{43B}\u{44B}\u{435}" then
return 1
end
if l == "black" or l == "b" or l == "blackpieces" or l == "bpieces" or l == "teamblack" or l == "blackp" or l == "\u{447}\u{435}\u{440}\u{43D}\u{44B}\u{435}" or l == "\u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435}" then
return -1
end
return nil
end
local function parsePieceTypeFromWord(s)
if not s or s == "" then return nil end
s = utf8Lower(s)
if s:find("knight", 1, true) or s:find("horse", 1, true) or s:find("\u{43A}\u{43E}\u{43D}\u{44C}", 1, true) or s:find("\u{43A}\u{43E}\u{43D}", 1, true) then return 2 end
if s:find("bishop", 1, true) or s:find("\u{441}\u{43B}\u{43E}\u{43D}", 1, true) then return 3 end
if s:find("rook", 1, true) or s:find("castle", 1, true) or s:find("tower", 1, true) or s:find("\u{43B}\u{430}\u{434}\u{44C}", 1, true) then return 4 end
if s:find("queen", 1, true) or s:find("dama", 1, true) or s:find("\u{444}\u{435}\u{440}\u{437}", 1, true) or s:find("\u{43A}\u{43E}\u{440}\u{43E}\u{43B}\u{435}\u{432}", 1, true) then return 5 end
if s:find("king", 1, true) or s:find("\u{43A}\u{43E}\u{440}\u{43E}\u{43B}", 1, true) then return 6 end
if s:find("pawn", 1, true) or s:find("peon", 1, true) or s:find("\u{43F}\u{435}\u{448}", 1, true) then return 1 end
return nil
end
local PT_CHAR_MAP = { p = 1, n = 2, b = 3, r = 4, q = 5, k = 6 }
local function parsePieceInfo(rawStr, allowSingleChar, parentHint)
local pCol = getSafeParentColorHint(parentHint)
if not rawStr or rawStr == "" then return nil, pCol, nil end
for sym, code in pairs(UNICODE_PIECES) do
if rawStr:find(sym, 1, true) then return code, (code > 0 and 1 or -1), math.abs(code) end
end
local trimmed = rawStr:match("^%s*(.-)%s*$") or rawStr
if trimmed == "" then return nil, pCol, nil end
if allowSingleChar and #trimmed == 1 then
local fc = FEN_CHAR_MAP[trimmed]
if fc then return fc, (fc > 0 and 1 or -1), math.abs(fc) end
end
local low = utf8Lower(trimmed)
if low:find("square", 1, true) or low:find("tile", 1, true) or low:find("button", 1, true)
or low:find("border", 1, true) or low:find("background", 1, true) or low:find("highlight", 1, true)
or low:find("indicator", 1, true) or low:find("shadow", 1, true) then
return nil, pCol, nil
end
local toks = {}
for tok in low:gmatch("[a-z]+") do toks[#toks + 1] = tok end
for i = 1, #toks do
local t = toks[i]
if #t == 2 then
local c1, c2 = t:sub(1, 1), t:sub(2, 2)
if (c1 == "w" or c1 == "b") and PT_CHAR_MAP[c2] then
local side = (c1 == "w") and 1 or -1
return side * PT_CHAR_MAP[c2], side, PT_CHAR_MAP[c2]
elseif PT_CHAR_MAP[c1] and (c2 == "w" or c2 == "b") then
local side = (c2 == "w") and 1 or -1
return side * PT_CHAR_MAP[c1], side, PT_CHAR_MAP[c1]
end
end
end
local sCompact = low:gsub("[%s_%-%d]", "")
if #sCompact == 2 then
local c1, c2 = sCompact:sub(1, 1), sCompact:sub(2, 2)
if (c1 == "w" or c1 == "b") and PT_CHAR_MAP[c2] then
local side = (c1 == "w") and 1 or -1
return side * PT_CHAR_MAP[c2], side, PT_CHAR_MAP[c2]
elseif PT_CHAR_MAP[c1] and (c2 == "w" or c2 == "b") then
local side = (c2 == "w") and 1 or -1
return side * PT_CHAR_MAP[c1], side, PT_CHAR_MAP[c1]
end
end
for i = 1, #toks - 1 do
local t1, t2 = toks[i], toks[i + 1]
if (t1 == "w" or t1 == "b") and PT_CHAR_MAP[t2] then
local side = (t1 == "w") and 1 or -1
return side * PT_CHAR_MAP[t2], side, PT_CHAR_MAP[t2]
elseif PT_CHAR_MAP[t1] and (t2 == "w" or t2 == "b") then
local side = (t2 == "w") and 1 or -1
return side * PT_CHAR_MAP[t1], side, PT_CHAR_MAP[t1]
end
end
local wordColor = getPieceColorFromWord(low) or pCol
local wordPt = parsePieceTypeFromWord(low)
if wordColor and not wordPt then
for i = 1, #toks do
local t = toks[i]
if #t == 1 and PT_CHAR_MAP[t] then
wordPt = PT_CHAR_MAP[t]; break
end
end
end
if not wordColor and wordPt then
for i = 1, #toks do
local t = toks[i]
if t == "w" then wordColor = 1; break
elseif t == "b" then wordColor = -1; break end
end
if not wordColor then
if low:match("^w[_%-%s]") or low:match("^w[pnbrqk]") or low:match("[_%-%s]w%d*$") then wordColor = 1
elseif low:match("^b[_%-%s]") or low:match("^b[pnbrqk]") or low:match("[_%-%s]b%d*$") then wordColor = -1 end
end
end
if wordColor and wordPt then return wordColor * wordPt, wordColor, wordPt end
return nil, wordColor, wordPt
end
local function normalizeAssetKey(img)
if type(img) ~= "string" or img == "" then return nil end
local id = img:match("(%d+)")
return id or img
end
local function get2DAssetKey(obj)
if not obj or not (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then return nil end
local id = normalizeAssetKey(obj.Image)
if not id then return nil end
local rs = obj.ImageRectSize
if rs.X > 0 and rs.Y > 0 then
local ro = obj.ImageRectOffset
return string.format("%s@%d,%d:%dx%d", id, math.floor(ro.X + 0.5), math.floor(ro.Y + 0.5), math.floor(rs.X + 0.5), math.floor(rs.Y + 0.5))
end
return id
end
local function get3DMeshKey(obj)
if not obj then return nil end
local mid, tid = nil, nil
if obj:IsA("MeshPart") then
if obj.MeshId ~= "" then mid = normalizeAssetKey(obj.MeshId) end
if obj.TextureID ~= "" then tid = normalizeAssetKey(obj.TextureID) end
end
if not mid then
local sm = obj:IsA("SpecialMesh") and obj or obj:FindFirstChildWhichIsA("SpecialMesh", true)
if sm then
if sm.MeshId ~= "" then mid = normalizeAssetKey(sm.MeshId) end
if sm.TextureId ~= "" and not tid then tid = normalizeAssetKey(sm.TextureId) end
end
end
if not mid then
local mp = obj:FindFirstChildWhichIsA("MeshPart", true)
if mp then
if mp.MeshId ~= "" then mid = normalizeAssetKey(mp.MeshId) end
if mp.TextureID ~= "" and not tid then tid = normalizeAssetKey(mp.TextureID) end
end
end
if not tid then
local sa = obj:FindFirstChildWhichIsA("SurfaceAppearance", true)
if sa and sa.ColorMap ~= "" then tid = normalizeAssetKey(sa.ColorMap) end
end
if not tid then
local dec = obj:FindFirstChildWhichIsA("Decal", true)
if dec and dec.Texture ~= "" then tid = normalizeAssetKey(dec.Texture) end
end
if mid and tid then return mid .. "~T" .. tid end
if mid then return mid end
if tid then return "T" .. tid end
local sz = nil
if obj:IsA("BasePart") then sz = obj.Size
elseif obj:IsA("Model") then
local okBB, _, bbSz = pcall(function() return obj:GetBoundingBox() end)
if okBB and typeof(bbSz) == "Vector3" then sz = bbSz end
end
if sz then
local qx, qy, qz = math.floor(sz.X * 10 + 0.5), math.floor(sz.Y * 10 + 0.5), math.floor(sz.Z * 10 + 0.5)
return string.format("SZ:%d_%d_%d", math.min(qx, qz), qy, math.max(qx, qz))
end
return nil
end
local function get3DObjColor(obj)
if not obj then return nil end
if obj:IsA("BasePart") then return (obj.Transparency < 0.85) and obj.Color or nil end
local bestPart, bestVol = nil, -1
for _, d in ipairs(obj:GetDescendants()) do
if d:IsA("BasePart") and d.Transparency < 0.85 then
local vol = d.Size.X * d.Size.Y * d.Size.Z
if vol > bestVol then bestVol = vol; bestPart = d end
end
end
return bestPart and bestPart.Color or nil
end
local function get3DObjPart(obj)
if not obj then return nil end
if obj:IsA("BasePart") then return obj end
if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true) end
return nil
end
local function get3DPieceWorldPos(obj)
if not obj then return nil end
if obj:IsA("BasePart") then return obj.Position end
if obj:IsA("Model") then
local ok, cf = pcall(function() return obj:GetBoundingBox() end)
if ok and typeof(cf) == "CFrame" then return cf.Position end
local p = get3DObjPart(obj)
return p and p.Position or nil
end
return nil
end
local function readPieceAttributesAndValues(obj, parentHint)
local aType = obj:GetAttribute("Piece") or obj:GetAttribute("PieceType") or obj:GetAttribute("Type") or obj:GetAttribute("Kind") or obj:GetAttribute("Role")
local aCol = obj:GetAttribute("Color") or obj:GetAttribute("Side") or obj:GetAttribute("Team") or obj:GetAttribute("PieceColor") or obj:GetAttribute("Owner")
if aType ~= nil then
local code, sH, tO = parsePieceInfo(tostring(aCol or "") .. " " .. tostring(aType), true, parentHint)
if code then return code, sH, tO end
end
local vType, vCol = nil, nil
for _, ch in ipairs(obj:GetChildren()) do
if ch:IsA("StringValue") then
local nl = ch.Name:lower()
if nl == "piece" or nl == "piecetype" or nl == "type" or nl == "kind" then vType = ch.Value
elseif nl == "color" or nl == "side" or nl == "team" or nl == "piececolor" then vCol = ch.Value end
end
end
if vType then
local code, sH, tO = parsePieceInfo(tostring(vCol or "") .. " " .. tostring(vType), true, parentHint)
if code then return code, sH, tO end
end
return nil, nil, nil
end
local rcOverlay = markStealthInstance(Instance.new("Frame"))
rcOverlay.Name = generateNativeStealthName("BoardHint_")
rcOverlay.Size = UDim2.new(1, 0, 1, 0)
rcOverlay.BackgroundTransparency = 1
rcOverlay.BorderSizePixel = 0
rcOverlay.Active = false
rcOverlay.Visible = false
rcOverlay.ZIndex = 36
rcOverlay.Parent = gui
local rcFromBox = Instance.new("Frame", rcOverlay)
rcFromBox.BackgroundColor3 = Color3.fromRGB(6, 182, 212)
rcFromBox.BackgroundTransparency = 0.72
rcFromBox.BorderSizePixel = 0
rcFromBox.ZIndex = 37; rcFromBox.Active = false
local rcFromStroke = Instance.new("UIStroke", rcFromBox)
rcFromStroke.Color = Color3.fromRGB(56, 189, 248); rcFromStroke.Thickness = 2
local rcToBox = Instance.new("Frame", rcOverlay)
rcToBox.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
rcToBox.BackgroundTransparency = 0.68
rcToBox.BorderSizePixel = 0
rcToBox.ZIndex = 37; rcToBox.Active = false
local rcToStroke = Instance.new("UIStroke", rcToBox)
rcToStroke.Color = Color3.fromRGB(74, 222, 128); rcToStroke.Thickness = 2
local rcArrowLine = Instance.new("Frame", rcOverlay)
rcArrowLine.AnchorPoint = Vector2.new(0.5, 0.5)
rcArrowLine.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
rcArrowLine.BackgroundTransparency = 0.22
rcArrowLine.BorderSizePixel = 0
rcArrowLine.ZIndex = 38; rcArrowLine.Active = false
Instance.new("UICorner", rcArrowLine).CornerRadius = UDim.new(1, 0)
local rcArrowDot = Instance.new("Frame", rcOverlay)
rcArrowDot.AnchorPoint = Vector2.new(0.5, 0.5)
rcArrowDot.Size = UDim2.new(0, 12, 0, 12)
rcArrowDot.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
rcArrowDot.BorderSizePixel = 0
rcArrowDot.ZIndex = 39; rcArrowDot.Active = false
Instance.new("UICorner", rcArrowDot).CornerRadius = UDim.new(1, 0)
local function hideOverlay()
if rcOverlay.Visible then rcOverlay.Visible = false end
end
local function getGuiInsetVec()
local ok, topLeft = pcall(function()
local gs = Svc.GuiService or game:GetService("GuiService")
return gs:GetGuiInset()
end)
if ok and typeof(topLeft) == "Vector2" then return topLeft end
return Vector2.new(0, 0)
end
local function surfaceGuiObjToWorld(obj, sgui)
if not obj or not sgui then return nil, nil end
local adornee = sgui.Adornee or sgui.Parent
if not adornee or not adornee:IsA("BasePart") then return nil, nil end
local csz = sgui.CanvasSize
if csz.X <= 1 or csz.Y <= 1 then return nil, nil end
local pos, sz = obj.AbsolutePosition, obj.AbsoluteSize
local u = (pos.X + sz.X * 0.5) / csz.X
local v = (pos.Y + sz.Y * 0.5) / csz.Y
local pSz, cf, face = adornee.Size, adornee.CFrame, sgui.Face
local lx, ly, lz = 0, 0, 0
local cellW = 1
if face == Enum.NormalId.Top then
lx = (u - 0.5) * pSz.X; ly = pSz.Y * 0.5; lz = (v - 0.5) * pSz.Z
cellW = (sz.X / csz.X) * pSz.X
elseif face == Enum.NormalId.Bottom then
lx = (0.5 - u) * pSz.X; ly = -pSz.Y * 0.5; lz = (v - 0.5) * pSz.Z
cellW = (sz.X / csz.X) * pSz.X
elseif face == Enum.NormalId.Front then
lx = (0.5 - u) * pSz.X; ly = (0.5 - v) * pSz.Y; lz = -pSz.Z * 0.5
cellW = (sz.X / csz.X) * pSz.X
elseif face == Enum.NormalId.Back then
lx = (u - 0.5) * pSz.X; ly = (0.5 - v) * pSz.Y; lz = pSz.Z * 0.5
cellW = (sz.X / csz.X) * pSz.X
elseif face == Enum.NormalId.Right then
lx = pSz.X * 0.5; ly = (0.5 - v) * pSz.Y; lz = (0.5 - u) * pSz.Z
cellW = (sz.X / csz.X) * pSz.Z
elseif face == Enum.NormalId.Left then
lx = -pSz.X * 0.5; ly = (0.5 - v) * pSz.Y; lz = (u - 0.5) * pSz.Z
cellW = (sz.X / csz.X) * pSz.Z
end
return (cf * CFrame.new(lx, ly, lz)).Position, cellW
end
local function getGuiObjScreenCenterAndSize(obj, ancestorSG)
if not obj or not obj.Parent then return nil, nil end
if ancestorSG and ancestorSG:IsA("SurfaceGui") then
local cam = Svc.Workspace.CurrentCamera
if not cam then return nil, nil end
local wPos, cellW = surfaceGuiObjToWorld(obj, ancestorSG)
if not wPos then return nil, nil end
local sp, onScr = cam:WorldToViewportPoint(wPos)
if not onScr or sp.Z <= 0 then return nil, nil end
local edge = cam:WorldToViewportPoint(wPos + cam.CFrame.RightVector * (cellW * 0.48))
local px = math.max(16, math.floor((Vector2.new(edge.X, edge.Y) - Vector2.new(sp.X, sp.Y)).Magnitude * 2))
return Vector2.new(sp.X, sp.Y), Vector2.new(px, px)
end
local pos, sz = obj.AbsolutePosition, obj.AbsoluteSize
if sz.X <= 4 or sz.Y <= 4 then return nil, nil end
local ox, oy = 0, 0
if ancestorSG and ancestorSG:IsA("ScreenGui") and not ancestorSG.IgnoreGuiInset then
local inset = getGuiInsetVec()
ox, oy = inset.X, inset.Y
end
return Vector2.new(pos.X + sz.X * 0.5 + ox, pos.Y + sz.Y * 0.5 + oy), Vector2.new(sz.X, sz.Y)
end
local function getGuiObjLocalRect(obj)
if not obj or not obj.Parent then return nil, nil end
local pos, sz = obj.AbsolutePosition, obj.AbsoluteSize
if sz.X <= 2 or sz.Y <= 2 then return nil, nil end
return Vector2.new(pos.X + sz.X * 0.5, pos.Y + sz.Y * 0.5), Vector2.new(sz.X, sz.Y)
end
local function getSquareWorldPos(boardInfo, sq)
local obj = boardInfo and boardInfo.squares and boardInfo.squares[sq]
if not obj then return nil, nil end
if type(obj) == "table" and obj.isVirtual then return obj.pos, obj.size end
if typeof(obj) == "Instance" and obj.Parent then
local part = get3DObjPart(obj)
if part then
local sz = math.max(part.Size.X, part.Size.Z)
return part.Position + Vector3.new(0, part.Size.Y * 0.5, 0), sz
end
end
return nil, nil
end
local function getSquareScreenRect(boardInfo, sq)
if not boardInfo or not boardInfo.squares then return nil, nil end
local obj = boardInfo.squares[sq]
if not obj then return nil, nil end
if boardInfo.kind == "2D" then
if type(obj) == "table" and obj.isVirtual2D then
local cont = boardInfo.container
if not cont or not cont.Parent then return nil, nil end
local cPos, cSz = cont.AbsolutePosition, cont.AbsoluteSize
local cellW, cellH = cSz.X / 8, cSz.Y / 8
local r = math.floor((sq - 1) / 8) + 1
local c = ((sq - 1) % 8) + 1
local colIdx = obj.flipped and (8 - c) or (c - 1)
local rowIdx = obj.flipped and (r - 1) or (8 - r)
local cx = cPos.X + (colIdx + 0.5) * cellW
local cy = cPos.Y + (rowIdx + 0.5) * cellH
local sg = boardInfo.screenGui
if sg and sg:IsA("ScreenGui") and not sg.IgnoreGuiInset then
local inset = getGuiInsetVec()
cx = cx + inset.X; cy = cy + inset.Y
end
return Vector2.new(cx, cy), Vector2.new(cellW, cellH)
end
if typeof(obj) == "Instance" and obj.Parent then
return getGuiObjScreenCenterAndSize(obj, boardInfo.screenGui)
end
return nil, nil
else
local cam = Svc.Workspace.CurrentCamera
if not cam then return nil, nil end
local wPos, cellSz = getSquareWorldPos(boardInfo, sq)
if not wPos then return nil, nil end
cellSz = cellSz or boardInfo.cellSize or 2.5
local sp, onScr = cam:WorldToViewportPoint(wPos + Vector3.new(0, 0.2, 0))
if not onScr or sp.Z <= 0 then return nil, nil end
local edge = cam:WorldToViewportPoint(wPos + cam.CFrame.RightVector * (cellSz * 0.45))
local px = math.max(18, math.floor((Vector2.new(edge.X, edge.Y) - Vector2.new(sp.X, sp.Y)).Magnitude * 2))
return Vector2.new(sp.X, sp.Y), Vector2.new(px, px)
end
end
local function updateOverlayArrow(boardInfo, m)
if not Config.RCShowBestMove or not boardInfo or not m or Config.ActiveGameMode ~= "Chess" then
hideOverlay(); return
end
local frm, to = decodeMove(m)
local p1, s1 = getSquareScreenRect(boardInfo, frm)
local p2, s2 = getSquareScreenRect(boardInfo, to)
if not p1 or not p2 or not s1 or not s2 then hideOverlay(); return end
rcFromBox.Position = UDim2.fromOffset(p1.X - s1.X * 0.5, p1.Y - s1.Y * 0.5)
rcFromBox.Size = UDim2.fromOffset(s1.X, s1.Y)
rcToBox.Position = UDim2.fromOffset(p2.X - s2.X * 0.5, p2.Y - s2.Y * 0.5)
rcToBox.Size = UDim2.fromOffset(s2.X, s2.Y)
local dx, dy = p2.X - p1.X, p2.Y - p1.Y
local len = math.sqrt(dx * dx + dy * dy)
rcArrowLine.Position = UDim2.fromOffset((p1.X + p2.X) * 0.5, (p1.Y + p2.Y) * 0.5)
rcArrowLine.Size = UDim2.fromOffset(math.max(6, len - 8), 5)
rcArrowLine.Rotation = math.deg(math.atan2(dy, dx))
rcArrowDot.Position = UDim2.fromOffset(p2.X, p2.Y)
rcOverlay.Visible = true
end
local function flipSquaresMapInPlace(boardInfo)
if not boardInfo or not boardInfo.squares then return end
if boardInfo.virtual2D then
for sq = 1, 64 do
boardInfo.squares[sq].flipped = not boardInfo.squares[sq].flipped
end
else
local flipped = {}
for sq = 1, 64 do flipped[65 - sq] = boardInfo.squares[sq] end
boardInfo.squares = flipped
end
boardInfo.isFlipped = not boardInfo.isFlipped
if boardInfo.lastPieceObjects then table.clear(boardInfo.lastPieceObjects) end
end
local function rotateSquaresMap90CW(boardInfo)
if not boardInfo or not boardInfo.squares or boardInfo.virtual2D then return end
local rot = {}
for r = 1, 8 do
for c = 1, 8 do
local nr, nc = 9 - c, r
rot[(nr - 1) * 8 + nc] = boardInfo.squares[(r - 1) * 8 + c]
end
end
boardInfo.squares = rot
if boardInfo.lastPieceObjects then table.clear(boardInfo.lastPieceObjects) end
end
local SQ_PREFIXES = {
"square", "sq", "tile", "cell", "box", "btn", "button",
"slot", "field", "grid", "pos", "sp", "space", "pad", "block", "chesssquare"
}
local function parseSquareAlgebraic(rawName)
if not rawName or #rawName < 2 or #rawName > 22 then return nil end
local s = rawName:lower()
local f, r = s:match("^([a-h])([1-8])$")
if not f then f, r = s:match("^([a-h])[_%-]([1-8])$") end
if not f then f, r = s:match("^[_%-]([a-h])[_%-]?([1-8])$") end
if not f then f, r = s:match("^[a-z0-9]+[_%-]([a-h])[_%-]?([1-8])$") end
if not f then
for i = 1, #SQ_PREFIXES do
local pfx = SQ_PREFIXES[i]
if s:sub(1, #pfx) == pfx then
local tail = s:sub(#pfx + 1):gsub("^[_%-]", "")
f, r = tail:match("^([a-h])[_%-]?([1-8])$")
if f then break end
end
end
end
if not f then
local head, tail = s:match("^([a-h])([1-8])[_%-]?([a-z]*)$")
if head and tail and (tail == "" or tail == "square" or tail == "sq" or tail == "tile" or tail == "cell" or tail == "box" or tail == "btn" or tail == "slot" or tail == "field" or tail == "bg" or tail == "frame") then
f, r = head, s:sub(2, 2)
end
end
if f and r then
local c = FILES:find(f, 1, true)
local rn = tonumber(r)
if c and rn then return (rn - 1) * 8 + c end
end
return nil
end
local function parseSquareRC(rawName)
if not rawName or #rawName < 3 or #rawName > 22 then return nil, nil end
local s = rawName:lower()
local r, c = s:match("^r(%d)c(%d)$")
if not r then r, c = s:match("^row[_%-]?(%d)[_%-]?col[_%-]?(%d)$") end
if not r then r, c = s:match("^(%d)[_,x%-](%d)$") end
if not r then r, c = s:match("^[a-z]*[_%-](%d)[_,x%-](%d)$") end
if r and c then return tonumber(r), tonumber(c) end
return nil, nil
end
local function buildNamedSquareMapFromChildren(objs, containerName)
if #objs < 64 then return nil, 0 end
local algMap, algCnt = {}, 0
local rcList, minRC, maxRC = {}, 9, -1
for i = 1, #objs do
local d = objs[i]
local nm = d.Name
local sq = parseSquareAlgebraic(nm)
if sq and not algMap[sq] then
algMap[sq] = d; algCnt = algCnt + 1
else
local rr, cc = parseSquareRC(nm)
if rr and cc and rr >= 0 and rr <= 8 and cc >= 0 and cc <= 8 then
rcList[#rcList + 1] = { r = rr, c = cc, obj = d }
if rr < minRC then minRC = rr end
if cc < minRC then minRC = cc end
if rr > maxRC then maxRC = rr end
if cc > maxRC then maxRC = cc end
end
end
end
if algCnt == 64 then return algMap, 64 end
if #rcList >= 64 and ((minRC == 0 and maxRC == 7) or (minRC == 1 and maxRC == 8)) then
local off = (minRC == 0) and 1 or 0
local rcMap, rcCnt = {}, 0
for i = 1, #rcList do
local it = rcList[i]
local r, c = it.r + off, it.c + off
if r >= 1 and r <= 8 and c >= 1 and c <= 8 then
local sq = (r - 1) * 8 + c
if not rcMap[sq] then rcMap[sq] = it.obj; rcCnt = rcCnt + 1 end
end
end
if rcCnt == 64 then return rcMap, 64 end
end
return nil, algCnt
end
local function buildSpatial2DGridMap(kids, isFlipped)
if #kids < 64 then return nil, 0 end
local pool = kids
if #kids > 64 then
local classCounts, minZ = {}, math.huge
for i = 1, #kids do
local k = kids[i]
classCounts[k.ClassName] = (classCounts[k.ClassName] or 0) + 1
if k.ZIndex < minZ then minZ = k.ZIndex end
end
local filteredZ = {}
for i = 1, #kids do if kids[i].ZIndex == minZ then filteredZ[#filteredZ + 1] = kids[i] end end
if #filteredZ == 64 then
pool = filteredZ
else
local bestCls, bestCnt = nil, 0
for cls, cnt in pairs(classCounts) do
if cnt >= 64 and (bestCnt == 0 or cnt < bestCnt) then bestCls = cls; bestCnt = cnt end
end
if bestCls then
local byCls = {}
for i = 1, #kids do if kids[i].ClassName == bestCls then byCls[#byCls + 1] = kids[i] end end
if #byCls >= 64 then pool = byCls end
end
end
end
local items = {}
local minX, maxX, minY, maxY = math.huge, -math.huge, math.huge, -math.huge
for i = 1, #pool do
local k = pool[i]
local ctr, sz = getGuiObjLocalRect(k)
if ctr and sz then
items[#items + 1] = { obj = k, x = ctr.X, y = ctr.Y, w = sz.X, h = sz.Y }
if ctr.X < minX then minX = ctr.X end; if ctr.X > maxX then maxX = ctr.X end
if ctr.Y < minY then minY = ctr.Y end; if ctr.Y > maxY then maxY = ctr.Y end
end
end
if #items < 64 then return nil, 0 end
local spanX, spanY = maxX - minX, maxY - minY
if spanX < 60 or spanY < 60 then return nil, 0 end
local stepX, stepY = spanX / 7, spanY / 7
if (stepX / stepY) < 0.72 or (stepX / stepY) > 1.38 then return nil, 0 end
local grid, filled = {}, 0
for i = 1, #items do
local it = items[i]
local ci = math.clamp(math.floor((it.x - minX) / stepX + 0.5), 0, 7)
local ri = math.clamp(math.floor((it.y - minY) / stepY + 0.5), 0, 7)
local key = ri * 8 + ci + 1
if not grid[key] or it.obj.ZIndex < grid[key].ZIndex then
if not grid[key] then filled = filled + 1 end
grid[key] = it.obj
end
end
if filled ~= 64 then return nil, filled end
local sqMap = {}
for rowIdx = 0, 7 do
for colIdx = 0, 7 do
local obj = grid[rowIdx * 8 + colIdx + 1]
local r = isFlipped and (rowIdx + 1) or (8 - rowIdx)
local c = isFlipped and (8 - colIdx) or (colIdx + 1)
sqMap[(r - 1) * 8 + c] = obj
end
end
return sqMap, 64
end
local function isStaticFENName(nm)
if not nm or nm == "" then return false end
local l = nm:lower()
return l:find("default", 1, true) or l:find("start", 1, true) or l:find("initial", 1, true)
or l:find("template", 1, true) or l:find("example", 1, true) or l:find("sample", 1, true)
or l:find("preset", 1, true) or l:find("demo", 1, true)
end
local function findFENState()
local function checkObj(inst)
if not inst or isStealthInstance(inst) or isStaticFENName(inst.Name) then return nil end
for _, attr in ipairs({ "FEN", "Fen", "fen", "BoardFEN", "Position", "BoardState" }) do
local v = inst:GetAttribute(attr)
if type(v) == "string" and #v >= 15 then
local st = parseFEN(v)
if st then return st, inst, attr end
end
end
if inst:IsA("StringValue") and #inst.Value >= 15 then
local st = parseFEN(inst.Value)
if st then return st, inst, "Value" end
elseif (inst:IsA("TextLabel") or inst:IsA("TextBox")) and #inst.Text >= 15 and #inst.Text <= 140 then
local st = parseFEN(inst.Text)
if st then return st, inst, "Text" end
end
return nil
end
if CS.CachedFENSource and CS.CachedFENSource.inst and CS.CachedFENSource.inst.Parent then
local s = CS.CachedFENSource.inst
local raw = nil
if CS.CachedFENSource.prop == "Value" then raw = s.Value
elseif CS.CachedFENSource.prop == "Text" then raw = s.Text
else raw = s:GetAttribute(CS.CachedFENSource.prop) end
if type(raw) == "string" then
local st = parseFEN(raw)
if st then return st end
end
CS.CachedFENSource = nil
end
local nowClk = os.clock()
if (nowClk - CS.LastFENFullScanTick) < 5.0 then return nil end
CS.LastFENFullScanTick = nowClk
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
for _, root in ipairs({ Svc.ReplicatedStorage, Svc.Workspace, LocalPlayer, pg }) do
if root then
local st, inst, prop = checkObj(root)
if st then CS.CachedFENSource = { inst = inst, prop = prop }; return st end
for _, d in ipairs(root:GetDescendants()) do
if d:IsA("StringValue") or d:IsA("TextLabel") or d:IsA("TextBox") or d:GetAttribute("FEN") ~= nil or d:GetAttribute("Fen") ~= nil then
local st2, inst2, prop2 = checkObj(d)
if st2 then CS.CachedFENSource = { inst = inst2, prop = prop2 }; return st2 end
end
end
end
end
return nil
end
local function parsePlayerSideText(txt)
if not txt or txt == "" or #txt > 52 then return nil end
local l = utf8Lower(txt)
if l:find("playing as white", 1, true) or l:find("you are white", 1, true) or l:find("you play white", 1, true)
or l:find("color: white", 1, true) or l:find("side: white", 1, true) or l:find("team: white", 1, true)
or l:find("\u{438}\u{433}\u{440}\u{430}\u{435}\u{448}\u{44C} \u{437}\u{430} \u{431}\u{435}\u{43B}", 1, true) or l:find("\u{432}\u{44B} \u{438}\u{433}\u{440}\u{430}\u{435}\u{442}\u{435} \u{437}\u{430} \u{431}\u{435}\u{43B}", 1, true)
or l:find("\u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430}: \u{431}\u{435}\u{43B}", 1, true) or l:find("\u{432}\u{44B} \u{431}\u{435}\u{43B}\u{44B}\u{435}", 1, true) or l:find("\u{442}\u{44B} \u{431}\u{435}\u{43B}\u{44B}\u{435}", 1, true) then
return 1
end
if l:find("playing as black", 1, true) or l:find("you are black", 1, true) or l:find("you play black", 1, true)
or l:find("color: black", 1, true) or l:find("side: black", 1, true) or l:find("team: black", 1, true)
or l:find("\u{438}\u{433}\u{440}\u{430}\u{435}\u{448}\u{44C} \u{437}\u{430} \u{447}\u{435}\u{440}\u{43D}", 1, true) or l:find("\u{438}\u{433}\u{440}\u{430}\u{435}\u{448}\u{44C} \u{437}\u{430} \u{447}\u{451}\u{440}\u{43D}", 1, true)
or l:find("\u{432}\u{44B} \u{438}\u{433}\u{440}\u{430}\u{435}\u{442}\u{435} \u{437}\u{430} \u{447}\u{435}\u{440}\u{43D}", 1, true) or l:find("\u{432}\u{44B} \u{438}\u{433}\u{440}\u{430}\u{435}\u{442}\u{435} \u{437}\u{430} \u{447}\u{451}\u{440}\u{43D}", 1, true)
or l:find("\u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430}: \u{447}\u{435}\u{440}\u{43D}", 1, true) or l:find("\u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430}: \u{447}\u{451}\u{440}\u{43D}", 1, true)
or l:find("\u{432}\u{44B} \u{447}\u{435}\u{440}\u{43D}\u{44B}\u{435}", 1, true) or l:find("\u{432}\u{44B} \u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435}", 1, true) or l:find("\u{442}\u{44B} \u{447}\u{435}\u{440}\u{43D}\u{44B}\u{435}", 1, true) or l:find("\u{442}\u{44B} \u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435}", 1, true) then
return -1
end
return nil
end
local function detectPlayerSideFromUI()
if Config.RCSide == "White" then return 1 end
if Config.RCSide == "Black" then return -1 end
for _, attr in ipairs({ "Color", "Side", "Team", "ChessColor", "PlayingAs", "PlayerColor", "PieceColor", "AssignedColor", "SeatColor", "CurrentColor" }) do
local v = LocalPlayer and LocalPlayer:GetAttribute(attr)
if type(v) == "string" then
local c = getPieceColorFromWord(v)
if c then return c end
local l = v:lower()
if l == "w" then return 1 elseif l == "b" then return -1 end
end
end
if LocalPlayer then
local iw = LocalPlayer:GetAttribute("IsWhite")
if type(iw) == "boolean" then return iw and 1 or -1 end
if LocalPlayer.Team and LocalPlayer.Team.Name ~= "" then
local tc = getPieceColorFromWord(LocalPlayer.Team.Name)
if tc then return tc end
end
end
if CS.CachedSideLabel and CS.CachedSideLabel.Parent and CS.CachedSideLabel.Visible then
local s = parsePlayerSideText(CS.CachedSideLabel.Text)
if s then return s end
end
local nowClk = os.clock()
if (nowClk - CS.LastSideScanTick) >= 2.0 then
CS.LastSideScanTick = nowClk
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if pg then
for _, d in ipairs(pg:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible and not isStealthInstance(d) and d.Text ~= "" and #d.Text <= 52 then
local s = parsePlayerSideText(d.Text)
if s then CS.CachedSideLabel = d; return s end
end
end
end
end
local cb = CS.CachedBoard
if cb and cb.kind == "3D" then
local refPos = getRefWorldPos()
if refPos then
local r1Sum, r1N, r8Sum, r8N = Vector3.zero, 0, Vector3.zero, 0
for c = 1, 8 do
local p1 = getSquareWorldPos(cb, c)
local p8 = getSquareWorldPos(cb, 56 + c)
if p1 then r1Sum = r1Sum + p1; r1N = r1N + 1 end
if p8 then r8Sum = r8Sum + p8; r8N = r8N + 1 end
end
if r1N > 0 and r8N > 0 then
local c1, c8 = r1Sum / r1N, r8Sum / r8N
local d1 = (c1.X - refPos.X)^2 + (c1.Z - refPos.Z)^2
local d8 = (c8.X - refPos.X)^2 + (c8.Z - refPos.Z)^2
if math.abs(d1 - d8) > 1.5 then return (d8 < d1) and -1 or 1 end
end
end
end
if cb and cb.isFlipped ~= nil then return cb.isFlipped and -1 or 1 end
return nil
end
local function parseTurnText(txt, objName)
if not txt or txt == "" or #txt > 44 then return nil end
local l = utf8Lower(txt)
if l:find("white to move", 1, true) or l:find("white's turn", 1, true) or l:find("white turn", 1, true)
or l:find("white's move", 1, true) or l:find("turn: white", 1, true)
or l:find("\u{445}\u{43E}\u{434} \u{431}\u{435}\u{43B}\u{44B}\u{445}", 1, true) or l:find("\u{431}\u{435}\u{43B}\u{44B}\u{435} \u{445}\u{43E}\u{434}\u{44F}\u{442}", 1, true) or l:find("\u{43E}\u{447}\u{435}\u{440}\u{435}\u{434}\u{44C} \u{431}\u{435}\u{43B}\u{44B}\u{445}", 1, true)
or l:find("\u{445}\u{43E}\u{434}: \u{431}\u{435}\u{43B}\u{44B}\u{435}", 1, true) or l:find("\u{43E}\u{447}\u{435}\u{440}\u{435}\u{434}\u{44C}: \u{431}\u{435}\u{43B}\u{44B}\u{445}", 1, true) then
return 1
elseif l:find("black to move", 1, true) or l:find("black's turn", 1, true) or l:find("black turn", 1, true)
or l:find("black's move", 1, true) or l:find("turn: black", 1, true)
or l:find("\u{445}\u{43E}\u{434} \u{447}\u{451}\u{440}\u{43D}\u{44B}\u{445}", 1, true) or l:find("\u{445}\u{43E}\u{434} \u{447}\u{435}\u{440}\u{43D}\u{44B}\u{445}", 1, true) or l:find("\u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435} \u{445}\u{43E}\u{434}\u{44F}\u{442}", 1, true)
or l:find("\u{43E}\u{447}\u{435}\u{440}\u{435}\u{434}\u{44C} \u{447}\u{435}\u{440}\u{43D}\u{44B}\u{445}", 1, true) or l:find("\u{43E}\u{447}\u{435}\u{440}\u{435}\u{434}\u{44C} \u{447}\u{451}\u{440}\u{43D}\u{44B}\u{445}", 1, true)
or l:find("\u{445}\u{43E}\u{434}: \u{447}\u{435}\u{440}\u{43D}\u{44B}\u{435}", 1, true) or l:find("\u{445}\u{43E}\u{434}: \u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435}", 1, true) then
return -1
elseif (l:find("your turn", 1, true) or l:find("\u{442}\u{432}\u{43E}\u{439} \u{445}\u{43E}\u{434}", 1, true) or l:find("\u{432}\u{430}\u{448} \u{445}\u{43E}\u{434}", 1, true)) and CS.DetectedMySide then
return CS.DetectedMySide
elseif (l:find("opponent's turn", 1, true) or l:find("waiting for opponent", 1, true) or l:find("\u{445}\u{43E}\u{434} \u{441}\u{43E}\u{43F}\u{435}\u{440}\u{43D}\u{438}\u{43A}\u{430}", 1, true)) and CS.DetectedMySide then
return -CS.DetectedMySide
end
if objName then
local nl = objName:lower()
if nl:find("turn", 1, true) or nl:find("move", 1, true) then
if l == "white" or l == "\u{431}\u{435}\u{43B}\u{44B}\u{435}" then return 1
elseif l == "black" or l == "\u{447}\u{435}\u{440}\u{43D}\u{44B}\u{435}" or l == "\u{447}\u{451}\u{440}\u{43D}\u{44B}\u{435}" then return -1 end
end
end
return nil
end
local function detectTurnFromUI()
if CS.CachedTurnLabel and CS.CachedTurnLabel.Parent and CS.CachedTurnLabel.Visible then
local t = parseTurnText(CS.CachedTurnLabel.Text, CS.CachedTurnLabel.Name)
if t then return t end
end
local nowClk = os.clock()
if (nowClk - CS.LastTurnScanTick) < 2.0 then return nil end
CS.LastTurnScanTick = nowClk
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil end
for _, d in ipairs(pg:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible and not isStealthInstance(d) and d.Text ~= "" and #d.Text <= 44 then
local t = parseTurnText(d.Text, d.Name)
if t then CS.CachedTurnLabel = d; return t end
end
end
return nil
end
local PIECE_LAYER_NAMES = {
"Pieces", "ChessPieces", "PieceLayer", "PiecesContainer", "PiecesFolder",
"BoardPieces", "Figures", "ActivePieces", "Sprites", "UnitLayer", "Tokens",
"PieceHolder", "PiecesFrame", "DragLayer", "BoardPiecesLayer"
}
local function find2DPieceLayer(container, sg)
local scopes = { container }
if container and container.Parent then scopes[#scopes + 1] = container.Parent end
if container and container.Parent and container.Parent.Parent then scopes[#scopes + 1] = container.Parent.Parent end
if sg then scopes[#scopes + 1] = sg end
for i = 1, #scopes do
local sc = scopes[i]
if sc then
for j = 1, #PIECE_LAYER_NAMES do
local f = sc:FindFirstChild(PIECE_LAYER_NAMES[j])
if f and f ~= container then return f end
end
end
end
return nil
end
local function isNoiseGuiName(nm)
if not nm or nm == "" then return false end
local l = nm:lower()
return l:find("dot", 1, true) or l:find("circle", 1, true) or l:find("highlight", 1, true)
or l:find("select", 1, true) or l:find("indicator", 1, true) or l:find("ring", 1, true)
or l:find("glow", 1, true) or l:find("hint", 1, true) or l:find("lastmove", 1, true)
or l:find("shadow", 1, true) or l:find("outline", 1, true) or l:find("border", 1, true)
or l:find("hover", 1, true) or l:find("stroke", 1, true) or l:find("coord", 1, true)
or l:find("arrow", 1, true) or l:find("legal", 1, true)
end
local function scanFor2DBoard()
local roots = {}
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if pg then
for _, ch in ipairs(pg:GetChildren()) do
if (ch:IsA("ScreenGui") or ch:IsA("SurfaceGui")) and ch.Enabled and not isStealthInstance(ch) then
roots[#roots + 1] = ch
end
end
end
local wsDesc = Svc.Workspace:GetDescendants()
for i = 1, #wsDesc do
local d = wsDesc[i]
if d:IsA("SurfaceGui") and d.Enabled and not isStealthInstance(d) then
local nl = utf8Lower(d.Name .. " " .. (d.Parent and d.Parent.Name or ""))
if nl:find("chess", 1, true) or nl:find("board", 1, true) or nl:find("\u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}", 1, true) then
roots[#roots + 1] = d
end
end
end
local bestCand, bestScore = nil, -1
local function considerCand(info, bonus)
local refSz = info.container and info.container.AbsoluteSize or Vector2.new(300, 300)
local area = refSz.X * refSz.Y
local pieceVis = 0
if info.squares and not info.virtual2D then
for sq = 1, 64 do
local t = info.squares[sq]
if t then
if ((t:IsA("ImageLabel") or t:IsA("ImageButton")) and t.Image ~= "" and t.ImageTransparency < 0.9)
or t:FindFirstChildWhichIsA("ImageLabel", true)
or t:FindFirstChildWhichIsA("ImageButton", true)
or t:FindFirstChildWhichIsA("ViewportFrame", true) then
pieceVis = pieceVis + 1
end
end
end
end
local cn = utf8Lower((info.container and info.container.Name or "") .. " " .. (info.screenGui and info.screenGui.Name or ""))
local nameBonus = (cn:find("chess", 1, true) or cn:find("board", 1, true) or cn:find("\u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}", 1, true)) and 500000 or 0
local pLayerBonus = info.pieceLayer and 400000 or 0
local sGuiPenalty = (info.screenGui and info.screenGui:IsA("SurfaceGui")) and -50000 or 0
local score = bonus + nameBonus + pLayerBonus + sGuiPenalty + pieceVis * 6000 + area
if score > bestScore then bestScore = score; bestCand = info end
end
for ri = 1, #roots do
local sg = roots[ri]
local desc = sg:GetDescendants()
desc[#desc + 1] = sg
local byParent = {}
for i = 1, #desc do
local d = desc[i]
if d:IsA("GuiObject") and d.Visible and d.AbsoluteSize.X >= 10 and d.AbsoluteSize.Y >= 10 and isGuiActuallyVisible(d, sg) then
local p = d.Parent
if p then
local arr = byParent[p]
if not arr then arr = {}; byParent[p] = arr end
arr[#arr + 1] = d
end
end
end
for cont, kids in pairs(byParent) do
if #kids >= 64 then
local sqMap, cnt = buildNamedSquareMapFromChildren(kids, cont.Name)
if sqMap and cnt == 64 then
local a1, h8 = sqMap[1], sqMap[64]
local isFlipped = (a1 and h8) and (a1.AbsolutePosition.Y < h8.AbsolutePosition.Y) or false
local info = {
kind = "2D", named = true, squares = sqMap,
screenGui = sg, container = cont,
isFlipped = isFlipped, lastPieceObjects = {}
}
info.pieceLayer = find2DPieceLayer(cont, sg)
considerCand(info, 20000000)
end
end
end
for cont, kids in pairs(byParent) do
if #kids == 8 and cont:IsA("GuiObject") and isGuiActuallyVisible(cont, sg) then
local flat, okRows = {}, true
for j = 1, 8 do
local rowKids = byParent[kids[j]]
if not rowKids or #rowKids < 8 then okRows = false; break end
for k = 1, #rowKids do flat[#flat + 1] = rowKids[k] end
end
if okRows and #flat >= 64 then
local sqMapN, cntN = buildNamedSquareMapFromChildren(flat, cont.Name)
if sqMapN and cntN == 64 then
local a1, h8 = sqMapN[1], sqMapN[64]
local isFlipped = (a1 and h8) and (a1.AbsolutePosition.Y < h8.AbsolutePosition.Y) or false
considerCand({
kind = "2D", named = true, squares = sqMapN,
screenGui = sg, container = cont,
pieceLayer = find2DPieceLayer(cont, sg),
isFlipped = isFlipped, lastPieceObjects = {}
}, 18000000)
else
local isFlip = (Config.RCSide == "Black") or (Config.RCSide == "Auto" and CS.ManualSideFlip)
local sqMapG, cntG = buildSpatial2DGridMap(flat, isFlip)
if sqMapG and cntG == 64 then
considerCand({
kind = "2D", named = false, squares = sqMapG,
screenGui = sg, container = cont,
pieceLayer = find2DPieceLayer(cont, sg),
isFlipped = isFlip, lastPieceObjects = {}
}, 9000000)
end
end
end
end
end
for cont, kids in pairs(byParent) do
if #kids >= 64 and (cont == sg or (cont:IsA("GuiObject") and isGuiActuallyVisible(cont, sg))) then
local sz = cont.AbsoluteSize
if sz.X >= 120 and sz.Y >= 120 then
local ratio = sz.X / math.max(1, sz.Y)
if cont == sg or (ratio >= 0.72 and ratio <= 1.38) then
local expSize = math.min(sz.X, sz.Y) / 8
local sqKids = {}
for j = 1, #kids do
local csz = kids[j].AbsoluteSize
if math.abs(csz.X - expSize) <= expSize * 0.34 and math.abs(csz.Y - expSize) <= expSize * 0.34 then
sqKids[#sqKids + 1] = kids[j]
end
end
if #sqKids >= 64 then
local isFlip = (Config.RCSide == "Black") or (Config.RCSide == "Auto" and CS.ManualSideFlip)
local sqMap, cnt = buildSpatial2DGridMap(sqKids, isFlip)
if sqMap and cnt == 64 then
considerCand({
kind = "2D", named = false, squares = sqMap,
screenGui = sg, container = cont,
pieceLayer = find2DPieceLayer(cont, sg),
isFlipped = isFlip, lastPieceObjects = {}
}, 10000000)
end
end
end
end
end
end
if not bestCand then
for i = 1, #desc do
local d = desc[i]
if (d:IsA("ImageLabel") or d:IsA("ImageButton") or d:IsA("Frame")) and d.Visible and isGuiActuallyVisible(d, sg) then
local nl = d.Name:lower()
if nl == "board" or nl == "chessboard" or nl == "chess_board" or nl == "gameboard" then
local sz = d.AbsoluteSize
local ratio = sz.X / math.max(1, sz.Y)
if sz.X >= 140 and sz.Y >= 140 and ratio >= 0.85 and ratio <= 1.18 then
local pLayer = find2DPieceLayer(d, sg)
local pieceCnt = 0
local checkScope = pLayer or d
local cellSz = sz.X / 8
for _, ch in ipairs(checkScope:GetDescendants()) do
if ch:IsA("GuiObject") and ch.Visible and (ch:IsA("ImageLabel") or ch:IsA("ImageButton") or ch:IsA("TextLabel") or ch:IsA("ViewportFrame")) then
if ch.AbsoluteSize.X >= cellSz * 0.4 and ch.AbsoluteSize.X <= cellSz * 1.4 then
pieceCnt = pieceCnt + 1
end
end
end
if pieceCnt >= 2 then
local isFlip = (Config.RCSide == "Black") or (Config.RCSide == "Auto" and CS.ManualSideFlip)
local vSquares = {}
for sq = 1, 64 do vSquares[sq] = { isVirtual2D = true, flipped = isFlip } end
considerCand({
kind = "2D", named = false, virtual2D = true, squares = vSquares,
screenGui = sg, container = d, pieceLayer = pLayer,
isFlipped = isFlip, lastPieceObjects = {}
}, 2000000)
end
end
end
end
end
end
end
return bestCand
end
local function find3DPieceContainers(boardContainer)
local list, seen = {}, {}
local function addP(f)
if f and f ~= boardContainer and not seen[f] then seen[f] = true; list[#list + 1] = f end
end
local scopes = { boardContainer }
if boardContainer and boardContainer.Parent and not SafeRef.isWorkspace(boardContainer.Parent) then
scopes[#scopes + 1] = boardContainer.Parent
if boardContainer.Parent.Parent and not SafeRef.isWorkspace(boardContainer.Parent.Parent) then
scopes[#scopes + 1] = boardContainer.Parent.Parent
end
end
for i = 1, #scopes do
local sc = scopes[i]
if sc then
for j = 1, #PIECE_LAYER_NAMES do addP(sc:FindFirstChild(PIECE_LAYER_NAMES[j])) end
for _, ch in ipairs(sc:GetChildren()) do
if ch ~= boardContainer and (ch:IsA("Folder") or ch:IsA("Model")) then
local nl = ch.Name:lower()
if nl:find("piece", 1, true) or nl:find("figure", 1, true)
or nl == "white" or nl == "black" or nl == "whitepieces" or nl == "blackpieces"
or nl == "white_pieces" or nl == "black_pieces" then
addP(ch)
end
end
end
end
end
return list
end
local function orient3DGridFromSquares(tileParts, refPos)
local posList, sum = {}, Vector3.zero
for i = 1, #tileParts do
local p = get3DPieceWorldPos(tileParts[i]) or Vector3.zero
posList[i] = p; sum = sum + p
end
local center = sum / #tileParts
local p0 = posList[1]
local bestD, axisU = math.huge, Vector3.new(1, 0, 0)
for i = 2, #tileParts do
local diff = Vector3.new(posList[i].X - p0.X, 0, posList[i].Z - p0.Z)
local d = diff.Magnitude
if d > 0.1 and d < bestD then bestD = d; axisU = diff.Unit end
end
local axisV = Vector3.new(-axisU.Z, 0, axisU.X)
local minU, maxU, minV, maxV = math.huge, -math.huge, math.huge, -math.huge
local proj = {}
for i = 1, #tileParts do
local rel = posList[i] - center
local u = rel.X * axisU.X + rel.Z * axisU.Z
local v = rel.X * axisV.X + rel.Z * axisV.Z
proj[i] = { obj = tileParts[i], u = u, v = v }
if u < minU then minU = u end; if u > maxU then maxU = u end
if v < minV then minV = v end; if v > maxV then maxV = v end
end
local stepU = math.max(0.2, (maxU - minU) / 7)
local stepV = math.max(0.2, (maxV - minV) / 7)
local cellSize = (stepU + stepV) * 0.5
local sqMap, filled = {}, 0
for i = 1, #proj do
local it = proj[i]
local c = math.clamp(math.floor((it.u - minU) / stepU + 0.5), 0, 7) + 1
local rowIdx = math.clamp(math.floor((it.v - minV) / stepV + 0.5), 0, 7)
local sq = (7 - rowIdx) * 8 + c
if not sqMap[sq] then sqMap[sq] = it.obj; filled = filled + 1 end
end
if filled < 64 and #proj >= 64 then
table.sort(proj, function(a, b) return a.v < b.v end)
sqMap = {}
for rowIdx = 0, 7 do
local rowSlice = {}
for colIdx = 1, 8 do rowSlice[colIdx] = proj[rowIdx * 8 + colIdx] end
table.sort(rowSlice, function(a, b) return a.u < b.u end)
for colIdx = 0, 7 do
sqMap[(7 - rowIdx) * 8 + (colIdx + 1)] = rowSlice[colIdx + 1].obj
end
end
end
local isFlipped = false
if refPos then
local rel = refPos - center
local rv = rel.X * axisV.X + rel.Z * axisV.Z
isFlipped = (rv < 0)
end
return sqMap, cellSize, isFlipped, center
end
local function collect3DTilesNested(container)
local kids = container:GetChildren()
if #kids == 64 then return kids end
local collected = {}
for i = 1, #kids do
local ch = kids[i]
if ch:IsA("Model") or ch:IsA("Folder") then
for _, sub in ipairs(ch:GetChildren()) do
if sub:IsA("BasePart") or sub:IsA("Model") then collected[#collected + 1] = sub end
end
elseif ch:IsA("BasePart") then
collected[#collected + 1] = ch
end
end
return collected
end
local function scanFor3DBoard()
local refPos, isSeated = getRefWorldPos()
local candidates = {}
local function scoreAndPush(boardObj, scoreBonus)
local center = boardObj.center
local dist = (refPos and center) and (center - refPos).Magnitude or 0
local seatBonus = (isSeated and dist <= 24) and 10000 or 0
local nl = boardObj.container and utf8Lower(boardObj.container.Name) or ""
local nameBonus = (nl:find("chess", 1, true) or nl:find("\u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}", 1, true)) and 150 or 0
boardObj.score = seatBonus + scoreBonus + nameBonus - dist
candidates[#candidates + 1] = boardObj
end
local wsDesc = Svc.Workspace:GetDescendants()
for i = 1, #wsDesc do
local obj = wsDesc[i]
if not isStealthInstance(obj) then
if obj:IsA("Model") or obj:IsA("Folder") then
local kids = obj:GetChildren()
if #kids >= 2 and #kids <= 320 then
local tilePool = (#kids >= 64) and kids or nil
local nl = utf8Lower(obj.Name)
local maybeBoard = nl:find("board", 1, true) or nl:find("chess", 1, true) or nl:find("tile", 1, true)
or nl:find("square", 1, true) or nl:find("grid", 1, true) or nl:find("\u{434}\u{43E}\u{441}\u{43A}", 1, true) or nl:find("\u{448}\u{430}\u{445}\u{43C}\u{430}\u{442}", 1, true)
if not tilePool and maybeBoard then
local nested = collect3DTilesNested(obj)
if #nested >= 64 and #nested <= 128 then tilePool = nested end
end
if tilePool then
local sqMap, cnt = buildNamedSquareMapFromChildren(tilePool, obj.Name)
if sqMap and cnt == 64 then
local sum, n, cszSum = Vector3.zero, 0, 0
for sq = 1, 64 do
local p = get3DObjPart(sqMap[sq])
if p then sum = sum + p.Position; n = n + 1; cszSum = cszSum + math.max(p.Size.X, p.Size.Z) end
end
if n == 64 then
local pLayers = find3DPieceContainers(obj)
scoreAndPush({
kind = "3D", named = true, squares = sqMap, container = obj,
pieceLayers = pLayers, center = sum / 64, cellSize = cszSum / 64,
isFlipped = false, lastPieceObjects = {}
}, (#pLayers > 0) and 750 or 400)
end
elseif maybeBoard then
local flatParts = {}
for k = 1, #tilePool do
local ch = tilePool[k]
local p = get3DObjPart(ch)
if p and p.Size.X >= 0.25 and p.Size.Z >= 0.25 and p.Size.X <= 28 and p.Size.Z <= 28 then
local r = p.Size.X / math.max(0.01, p.Size.Z)
if r >= 0.75 and r <= 1.32 then flatParts[#flatParts + 1] = ch end
end
end
if #flatParts == 64 then
local sqMapG, cellSz, isFlip, center = orient3DGridFromSquares(flatParts, refPos)
local pLayers = find3DPieceContainers(obj)
scoreAndPush({
kind = "3D", named = false, squares = sqMapG, container = obj,
pieceLayers = pLayers, center = center, cellSize = cellSz,
isFlipped = isFlip, lastPieceObjects = {}
}, (#pLayers > 0) and 600 or 260)
end
end
end
end
elseif obj:IsA("BasePart") then
local nl = obj.Name:lower()
if nl == "board" or nl == "chessboard" or nl == "chess_board" or nl == "gameboard" or nl == "playarea" or nl == "playingfield" then
local sz = obj.Size
local ratio = sz.X / math.max(0.01, sz.Z)
if sz.X >= 3.0 and sz.Z >= 3.0 and sz.X <= 120 and sz.Z <= 120 and ratio >= 0.80 and ratio <= 1.25 and sz.Y <= math.max(3.5, sz.X * 0.28) then
local pLayers = find3DPieceContainers(obj)
local cf, topY = obj.CFrame, sz.Y * 0.5
local cellX, cellZ = sz.X / 8, sz.Z / 8
local cellSz = (cellX + cellZ) * 0.5
local vSquares = {}
for r = 1, 8 do
for c = 1, 8 do
local wPos = (cf * CFrame.new((c - 4.5) * cellX, topY, (4.5 - r) * cellZ)).Position
vSquares[(r - 1) * 8 + c] = { isVirtual = true, pos = wPos, size = cellSz, boardPart = obj }
end
end
local isFlip = refPos and (cf:PointToObjectSpace(refPos).Z < 0) or false
scoreAndPush({
kind = "3D", named = false, virtual = true, squares = vSquares,
container = obj, pieceLayers = pLayers, center = obj.Position,
cellSize = cellSz, isFlipped = isFlip, lastPieceObjects = {}
}, (#pLayers > 0) and 480 or 200)
end
end
end
end
end
if #candidates == 0 then return nil end
table.sort(candidates, function(a, b) return a.score > b.score end)
return candidates[1]
end
local function lookupMappedAsset(mapTable, assetKey, lum, threshold, colorKey)
if not assetKey then return nil end
if mapTable[assetKey] then return mapTable[assetKey] end
if colorKey and mapTable[assetKey .. "#C" .. colorKey] then
return mapTable[assetKey .. "#C" .. colorKey]
end
if lum and threshold then
local suffix = (lum >= threshold) and ":L" or ":D"
if mapTable[assetKey .. suffix] then return mapTable[assetKey .. suffix] end
end
return nil
end
local function invertAndSwapKQMap(mapTable)
local swapped = {}
for k, v in pairs(mapTable) do
local nv = -v
if nv == 5 then nv = 6 elseif nv == 6 then nv = 5
elseif nv == -5 then nv = -6 elseif nv == -6 then nv = -5 end
swapped[k] = nv
end
table.clear(mapTable)
for k, v in pairs(swapped) do mapTable[k] = v end
end
local function calibrateStartingAssets(boardInfo, sqEntries, mapTable)
local rowPatternOk = true
for r = 3, 6 do
for c = 1, 8 do
if sqEntries[(r - 1) * 8 + c] ~= nil then rowPatternOk = false; break end
end
if not rowPatternOk then break end
end
if rowPatternOk then
for _, r in ipairs({ 1, 2, 7, 8 }) do
for c = 1, 8 do
if sqEntries[(r - 1) * 8 + c] == nil then rowPatternOk = false; break end
end
if not rowPatternOk then break end
end
end
if not rowPatternOk and not boardInfo.named then
local colPatternOk = true
for c = 3, 6 do
for r = 1, 8 do
if sqEntries[(r - 1) * 8 + c] ~= nil then colPatternOk = false; break end
end
if not colPatternOk then break end
end
if colPatternOk then
for _, c in ipairs({ 1, 2, 7, 8 }) do
for r = 1, 8 do
if sqEntries[(r - 1) * 8 + c] == nil then colPatternOk = false; break end
end
if not colPatternOk then break end
end
end
if not colPatternOk then return false end
rotateSquaresMap90CW(boardInfo)
local rot = {}
for r = 1, 8 do
for c = 1, 8 do
local nr, nc = 9 - c, r
rot[(nr - 1) * 8 + nc] = sqEntries[(r - 1) * 8 + c]
end
end
sqEntries = rot
elseif not rowPatternOk then
return false
end
local lumLow, lumLowN, lumHigh, lumHighN = 0, 0, 0, 0
for c = 1, 8 do
for _, r in ipairs({ 1, 2 }) do
local l = sqEntries[(r - 1) * 8 + c].lum
if l then lumLow = lumLow + l; lumLowN = lumLowN + 1 end
end
for _, r in ipairs({ 7, 8 }) do
local l = sqEntries[(r - 1) * 8 + c].lum
if l then lumHigh = lumHigh + l; lumHighN = lumHighN + 1 end
end
end
local lumDiff = (lumLowN >= 4 and lumHighN >= 4) and ((lumHigh / lumHighN) - (lumLow / lumLowN)) or 0
CS.CalibratedWithoutLum = (math.abs(lumDiff) <= 0.10)
if not boardInfo.named and lumDiff > 0.10 then
flipSquaresMapInPlace(boardInfo)
local re = {}
for sq = 1, 64 do re[65 - sq] = sqEntries[sq] end
sqEntries = re
end
local wSet, hasOverlap = {}, false
for c = 1, 8 do
local e1, e2 = sqEntries[c], sqEntries[8 + c]
if e1 and e1.assetKey then wSet[e1.assetKey] = true end
if e2 and e2.assetKey then wSet[e2.assetKey] = true end
end
for c = 1, 8 do
local e7, e8 = sqEntries[48 + c], sqEntries[56 + c]
if (e7 and e7.assetKey and wSet[e7.assetKey]) or (e8 and e8.assetKey and wSet[e8.assetKey]) then
hasOverlap = true; break
end
end
local useColorKey = hasOverlap and (math.abs(lumDiff) <= 0.12)
for c = 1, 8 do
local bt = START_BACK_TYPES[c]
local wBack, wPawn = sqEntries[c], sqEntries[8 + c]
local bPawn, bBack = sqEntries[48 + c], sqEntries[56 + c]
if useColorKey then
if wBack and wBack.assetKey and wBack.colorKey then mapTable[wBack.assetKey .. "#C" .. wBack.colorKey] = bt end
if wPawn and wPawn.assetKey and wPawn.colorKey then mapTable[wPawn.assetKey .. "#C" .. wPawn.colorKey] = 1 end
if bPawn and bPawn.assetKey and bPawn.colorKey then mapTable[bPawn.assetKey .. "#C" .. bPawn.colorKey] = -1 end
if bBack and bBack.assetKey and bBack.colorKey then mapTable[bBack.assetKey .. "#C" .. bBack.colorKey] = -bt end
elseif hasOverlap then
if wBack and wBack.assetKey then mapTable[wBack.assetKey .. ":L"] = bt end
if wPawn and wPawn.assetKey then mapTable[wPawn.assetKey .. ":L"] = 1 end
if bPawn and bPawn.assetKey then mapTable[bPawn.assetKey .. ":D"] = -1 end
if bBack and bBack.assetKey then mapTable[bBack.assetKey .. ":D"] = -bt end
else
if wBack and wBack.assetKey then mapTable[wBack.assetKey] = bt end
if wPawn and wPawn.assetKey then mapTable[wPawn.assetKey] = 1 end
if bPawn and bPawn.assetKey then mapTable[bPawn.assetKey] = -1 end
if bBack and bBack.assetKey then mapTable[bBack.assetKey] = -bt end
end
end
return true, sqEntries
end
local function validateBoardSanity(b)
local total, wCnt, bCnt, wkCnt, bkCnt = 0, 0, 0, 0, 0
for sq = 1, 64 do
local p = b[sq]
if p ~= 0 then
total = total + 1
if p > 0 then wCnt = wCnt + 1 else bCnt = bCnt + 1 end
if p == 6 then wkCnt = wkCnt + 1
elseif p == -6 then bkCnt = bkCnt + 1
elseif p == 1 or p == -1 then
local r = SQ_RANK[sq]
if r == 1 or r == 8 then return false, "\u{43F}\u{435}\u{448}\u{43A}\u{430} \u{43D}\u{430} 1/8 \u{440}\u{44F}\u{434}\u{443}" end
end
end
end
if wkCnt ~= 1 or bkCnt ~= 1 then return false, string.format("\u{43A}\u{43E}\u{440}\u{43E}\u{43B}\u{438} W:%d B:%d", wkCnt, bkCnt) end
if total < 2 or wCnt > 16 or bCnt > 16 then return false, "\u{43D}\u{435}\u{432}\u{435}\u{440}\u{43D}\u{43E}\u{435} \u{43A}\u{43E}\u{43B}-\u{432}\u{43E} \u{444}\u{438}\u{433}\u{443}\u{440}" end
return true, total
end
local function identify2DPiece(obj)
if not obj then return nil, nil, nil, nil, nil, nil end
local isImg = obj:IsA("ImageLabel") or obj:IsA("ImageButton")
local isTxt = obj:IsA("TextLabel") or obj:IsA("TextButton")
local isVP = obj:IsA("ViewportFrame")
if isImg and (obj.Image == "" or obj.ImageTransparency >= 0.92) then return nil end
if isTxt and (obj.Text == "" or obj.TextTransparency >= 0.92) then return nil end
local imgKey = isImg and get2DAssetKey(obj) or nil
local lum, colKey = nil, nil
if isImg then
lum = getColorLuminance(obj.ImageColor3)
colKey = colorBucketKey(obj.ImageColor3)
elseif isTxt then
lum = getColorLuminance(obj.TextColor3)
colKey = colorBucketKey(obj.TextColor3)
end
if isVP then
local m = obj:FindFirstChildWhichIsA("Model") or obj:FindFirstChildWhichIsA("BasePart")
if m then
local mc = get3DObjColor(m)
lum = getColorLuminance(mc); colKey = colorBucketKey(mc)
imgKey = get3DMeshKey(m)
local code, sH, tO = parsePieceInfo(m.Name, false, obj.Name)
if code then return code, imgKey, lum, sH, tO, colKey end
end
end
local pName = obj.Parent and obj.Parent.Name or ""
local aCode, aSH, aTO = readPieceAttributesAndValues(obj, pName)
if aCode then return aCode, imgKey, lum, aSH, aTO, colKey end
local directCode = imgKey and CS.AssetPieceMap[imgKey]
if directCode then return directCode, imgKey, lum, (directCode > 0 and 1 or -1), math.abs(directCode), colKey end
local code, sH, tO = parsePieceInfo(obj.Name, false, pName)
if code then
if imgKey then CS.AssetPieceMap[imgKey] = code end
return code, imgKey, lum, sH, tO, colKey
end
if isTxt and #obj.Text <= 12 then
local tCode, tSH, tTO = parsePieceInfo(obj.Text, true, pName)
if tCode then return tCode, imgKey, lum, tSH, tTO, colKey end
if tTO and not tSH then tO = tTO end
end
if isImg and obj.Image ~= "" then
local iCode, iSH, iTO = parsePieceInfo(obj.Image, false, pName)
if iCode then
if imgKey then CS.AssetPieceMap[imgKey] = iCode end
return iCode, imgKey, lum, iSH, iTO, colKey
end
end
return nil, imgKey, lum, sH, tO, colKey
end
local function read2DBoardState(boardInfo)
local b, sqEntries, bestPriorities = {}, {}, {}
for sq = 1, 64 do b[sq] = 0; bestPriorities[sq] = -1 end
table.clear(boardInfo.lastPieceObjects)
local sg = boardInfo.screenGui
local tileSet = {}
local avgCellSz = 44
if not boardInfo.virtual2D then
local szSum, szN = 0, 0
for sq = 1, 64 do
local t = boardInfo.squares[sq]
if t then
tileSet[t] = true
szSum = szSum + t.AbsoluteSize.X; szN = szN + 1
end
end
if szN > 0 then avgCellSz = szSum / szN end
elseif boardInfo.container then
avgCellSz = boardInfo.container.AbsoluteSize.X / 8
end
local bgKeyCounts = {}
if not boardInfo.virtual2D then
for sq = 1, 64 do
local t = boardInfo.squares[sq]
if t and (t:IsA("ImageButton") or t:IsA("ImageLabel")) and t.Image ~= "" then
local k = get2DAssetKey(t)
if k then bgKeyCounts[k] = (bgKeyCounts[k] or 0) + 1 end
end
end
end
local function isTileBgTexture(aKey)
return aKey and ((bgKeyCounts[aKey] or 0) >= 20 or CS.TileBgKeys[aKey] == true)
end
local function isCoordNoiseLabel(d, tileSz)
if not (d:IsA("TextLabel") or d:IsA("TextButton")) then return false end
local nl = d.Name:lower()
if nl:find("coord", 1, true) or nl:find("rank", 1, true) or nl:find("file", 1, true)
or nl:find("index", 1, true) or nl:find("num", 1, true) or nl:find("letter", 1, true) then
return true
end
local t = d.Text:lower()
if #t == 1 then
if t:match("[1-8]") then return true end
if t:match("[a-h]") and (d.AbsoluteSize.X < tileSz * 0.48 or d.AbsoluteSize.Y < tileSz * 0.48) then return true end
end
return false
end
if not boardInfo.virtual2D then
for sq = 1, 64 do
local tile = boardInfo.squares[sq]
if tile and tile.Parent then
local tileSz = math.max(12, math.min(tile.AbsoluteSize.X, tile.AbsoluteSize.Y))
local bestCand, bestPrio = nil, -1
local bestCode, bestKey, bestLum, bestSH, bestTO, bestColKey = nil, nil, nil, nil, nil, nil
local function evalCand(cand, isSelfTile)
if not cand or not cand.Parent then return end
if not isSelfTile and (not cand.Visible or not isGuiActuallyVisible(cand, tile)) then return end
if not isSelfTile and isNoiseGuiName(cand.Name) then return end
if isCoordNoiseLabel(cand, tileSz) then return end
if not isSelfTile and (cand.AbsoluteSize.X < tileSz * 0.25 and cand.AbsoluteSize.Y < tileSz * 0.25) then return end
local code, aKey, lum, sH, tO, colKey = identify2DPiece(cand)
if not code and not aKey and not tO then return end
if isSelfTile and aKey and isTileBgTexture(aKey) and not code then return end
if aKey and isTileBgTexture(aKey) and not code then return end
local prio = 0
if code then prio = 1000
elseif tO then prio = 400
elseif aKey then
local cn = cand.Name:lower()
prio = (cn:find("piece", 1, true) or cn:find("icon", 1, true) or cn:find("sprite", 1, true)) and 300 or 200
end
if isSelfTile then prio = prio - 150 end
prio = prio + math.min(50, cand.ZIndex)
if cand.AbsoluteSize.X >= tileSz * 0.55 then prio = prio + 25 end
if prio > bestPrio then
bestPrio = prio; bestCand = cand
bestCode = code; bestKey = aKey; bestLum = lum
bestSH = sH; bestTO = tO; bestColKey = colKey
end
end
if (tile:IsA("ImageButton") or tile:IsA("ImageLabel")) and tile.Image ~= "" then evalCand(tile, true) end
if tile:IsA("TextButton") and tile.Text ~= "" and #tile.Text <= 6 then evalCand(tile, true) end
for _, d in ipairs(tile:GetDescendants()) do
if d:IsA("ImageLabel") or d:IsA("ImageButton") or d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("ViewportFrame") then
evalCand(d, false)
end
end
if bestCand then
if bestCode then b[sq] = bestCode end
sqEntries[sq] = { assetKey = bestKey, lum = bestLum, sH = bestSH, tO = bestTO, colorKey = bestColKey, obj = bestCand }
bestPriorities[sq] = bestPrio
boardInfo.lastPieceObjects[sq] = bestCand
end
end
end
end
local foundInside, hasWK1, hasBK1 = 0, false, false
for sq = 1, 64 do
if b[sq] ~= 0 or sqEntries[sq] ~= nil then foundInside = foundInside + 1 end
if b[sq] == 6 then hasWK1 = true elseif b[sq] == -6 then hasBK1 = true end
end
if boardInfo.virtual2D or boardInfo.pieceLayer ~= nil or not (hasWK1 and hasBK1) then
local centers = {}
for sq = 1, 64 do
local ctr
if boardInfo.virtual2D then
local cPos, cSz = boardInfo.container.AbsolutePosition, boardInfo.container.AbsoluteSize
local cw, ch = cSz.X / 8, cSz.Y / 8
local r, c = math.floor((sq - 1) / 8) + 1, ((sq - 1) % 8) + 1
local ci = boardInfo.squares[sq].flipped and (8 - c) or (c - 1)
local ri = boardInfo.squares[sq].flipped and (r - 1) or (8 - r)
ctr = Vector2.new(cPos.X + (ci + 0.5) * cw, cPos.Y + (ri + 0.5) * ch)
else
ctr = getGuiObjLocalRect(boardInfo.squares[sq])
end
centers[sq] = ctr
end
local scopes, seenScope = {}, {}
local function pushScope(sc)
if sc and sc.Parent and not seenScope[sc] then seenScope[sc] = true; scopes[#scopes + 1] = sc end
end
pushScope(boardInfo.pieceLayer)
pushScope(boardInfo.container)
if boardInfo.container and boardInfo.container.Parent then pushScope(boardInfo.container.Parent) end
local maxMatchD = avgCellSz * 0.65
for si = 1, #scopes do
local sc = scopes[si]
for _, pObj in ipairs(sc:GetDescendants()) do
if not tileSet[pObj] and pObj ~= boardInfo.container and pObj:IsA("GuiObject") and pObj.Visible then
if (pObj:IsA("ImageLabel") or pObj:IsA("ImageButton") or pObj:IsA("TextLabel") or pObj:IsA("TextButton") or pObj:IsA("ViewportFrame"))
and not isNoiseGuiName(pObj.Name) and isGuiActuallyVisible(pObj, sg) then
local psz = pObj.AbsoluteSize
if psz.X >= avgCellSz * 0.30 and psz.Y >= avgCellSz * 0.30 and psz.X <= avgCellSz * 1.65 and psz.Y <= avgCellSz * 1.65 then
local ctr = getGuiObjLocalRect(pObj)
if ctr and not isCoordNoiseLabel(pObj, avgCellSz) then
local bestSq, bestD = nil, maxMatchD
for sq = 1, 64 do
local c2 = centers[sq]
if c2 then
local d = (ctr - c2).Magnitude
if d < bestD then bestD = d; bestSq = sq end
end
end
if bestSq then
local code, aKey, lum, sH, tO, colKey = identify2DPiece(pObj)
if (code or aKey or tO) and not (aKey and isTileBgTexture(aKey) and not code) then
local prio = (code and 1000 or (tO and 400 or 200)) + math.min(50, pObj.ZIndex)
if not (b[bestSq] ~= 0 and not code) and prio > bestPriorities[bestSq] then
bestPriorities[bestSq] = prio
b[bestSq] = code or 0
sqEntries[bestSq] = { assetKey = aKey, lum = lum, sH = sH, tO = tO, colorKey = colKey, obj = pObj }
boardInfo.lastPieceObjects[bestSq] = pObj
end
end
end
end
end
end
end
end
end
end
local minL, maxL = 1, 0
for _, e in pairs(sqEntries) do
if e.lum then
if e.lum < minL then minL = e.lum end
if e.lum > maxL then maxL = e.lum end
end
end
local lumThresh = ((maxL - minL) >= 0.14) and ((minL + maxL) * 0.5) or nil
local unknownCount = 0
for sq, e in pairs(sqEntries) do
if b[sq] == 0 then
local mapped = lookupMappedAsset(CS.AssetPieceMap, e.assetKey, e.lum, lumThresh, e.colorKey)
if mapped then
b[sq] = mapped
elseif e.tO and e.sH then
b[sq] = e.sH * e.tO
elseif e.tO and lumThresh and e.lum then
b[sq] = (e.lum >= lumThresh) and e.tO or -e.tO
else
unknownCount = unknownCount + 1
end
end
end
if unknownCount > 0 then
local okCal, calEntries = calibrateStartingAssets(boardInfo, sqEntries, CS.AssetPieceMap)
if okCal then
sqEntries = calEntries
for sq = 1, 64 do b[sq] = 0 end
unknownCount = 0
for sq, e in pairs(sqEntries) do
local mapped = lookupMappedAsset(CS.AssetPieceMap, e.assetKey, e.lum, lumThresh or 0.5, e.colorKey)
if mapped then
b[sq] = mapped
elseif e.tO and e.sH then
b[sq] = e.sH * e.tO
elseif e.obj then
local rc = identify2DPiece(e.obj)
if rc then b[sq] = rc else unknownCount = unknownCount + 1 end
else
unknownCount = unknownCount + 1
end
end
end
end
local okSan, infoOrCount = validateBoardSanity(b)
if not okSan then return nil, unknownCount, infoOrCount end
return b, unknownCount, infoOrCount
end
local function read3DBoardState(boardInfo)
local b, sqEntries = {}, {}
for sq = 1, 64 do b[sq] = 0 end
table.clear(boardInfo.lastPieceObjects)
local sqPosList = {}
local minX, maxX, minZ, maxZ, avgY = math.huge, -math.huge, math.huge, -math.huge, 0
for sq = 1, 64 do
local wp = getSquareWorldPos(boardInfo, sq)
if wp then
sqPosList[sq] = wp
if wp.X < minX then minX = wp.X end; if wp.X > maxX then maxX = wp.X end
if wp.Z < minZ then minZ = wp.Z end; if wp.Z > maxZ then maxZ = wp.Z end
avgY = avgY + wp.Y
end
end
avgY = avgY / 64
local cellSz = boardInfo.cellSize or math.max(0.5, (maxX - minX) / 7)
local matchRad = cellSz * 0.72
local function is3DPieceVisible(obj)
if obj:IsA("BasePart") then return obj.Transparency < 0.88 end
for _, d in ipairs(obj:GetDescendants()) do
if d:IsA("BasePart") and d.Transparency < 0.88 then return true end
end
return false
end
local function is3DNoiseName(nm)
if not nm or nm == "" then return false end
local l = nm:lower()
return l:find("ghost", 1, true) or l:find("preview", 1, true) or l:find("highlight", 1, true)
or l:find("indicator", 1, true) or l:find("select", 1, true) or l:find("shadow", 1, true)
or l:find("captured", 1, true) or l:find("dead", 1, true) or l:find("taken", 1, true)
or l:find("arrow", 1, true) or l:find("marker", 1, true) or l:find("legal", 1, true)
end
local pObjs, seenPObj = {}, {}
local function pushPieceObj(ch)
if not ch or seenPObj[ch] or ch == boardInfo.container or isStealthInstance(ch) then return end
if not (ch:IsA("Model") or ch:IsA("BasePart")) then return end
if is3DNoiseName(ch.Name) or not is3DPieceVisible(ch) then return end
seenPObj[ch] = true; pObjs[#pObjs + 1] = ch
end
local pLayers = boardInfo.pieceLayers or {}
for li = 1, #pLayers do
local pl = pLayers[li]
if pl and pl.Parent then
for _, ch in ipairs(pl:GetChildren()) do
local cn = ch.Name:lower()
if (ch:IsA("Folder") or (ch:IsA("Model") and (cn:find("white", 1, true) or cn:find("black", 1, true) or cn == "w" or cn == "b"))) and #ch:GetChildren() >= 2 then
for _, sub in ipairs(ch:GetChildren()) do pushPieceObj(sub) end
else
pushPieceObj(ch)
end
end
end
end
if #pObjs < 2 then
local searchRoots = { boardInfo.container }
if boardInfo.container and boardInfo.container.Parent then
searchRoots[#searchRoots + 1] = boardInfo.container.Parent
end
searchRoots[#searchRoots + 1] = Svc.Workspace
local pad = cellSz * 0.9
local maxH = math.max(12, cellSz * 6.5)
for ri = 1, #searchRoots do
local sr = searchRoots[ri]
if sr and sr.Parent then
for _, ch in ipairs(sr:GetChildren()) do
if ch ~= boardInfo.container and not isStealthInstance(ch) then
if ch:IsA("Folder") then
local fn = ch.Name:lower()
if fn:find("piece", 1, true) or fn:find("white", 1, true) or fn:find("black", 1, true) then
for _, sub in ipairs(ch:GetChildren()) do pushPieceObj(sub) end
end
elseif ch:IsA("Model") or ch:IsA("BasePart") then
local pos = get3DPieceWorldPos(ch)
if pos and pos.X >= minX - pad and pos.X <= maxX + pad and pos.Z >= minZ - pad and pos.Z <= maxZ + pad
and pos.Y >= avgY - 1.5 and pos.Y <= avgY + maxH then
pushPieceObj(ch)
end
end
end
end
end
if #pObjs >= 2 then break end
end
end
local bestSqPrio, bestSqDist = {}, {}
for i = 1, #pObjs do
local pObj = pObjs[i]
local pos = get3DPieceWorldPos(pObj)
if pos then
local bestSq, bestD = nil, matchRad
local px, pz = pos.X, pos.Z
for sq = 1, 64 do
local sp = sqPosList[sq]
if sp then
local d = math.sqrt((px - sp.X)^2 + (pz - sp.Z)^2)
if d < bestD then bestD = d; bestSq = sq end
end
end
if bestSq then
local pHint = pObj.Parent and pObj.Parent.Name or ""
local code, sH, tO = readPieceAttributesAndValues(pObj, pHint)
if not code then
local c2, sh2, to2 = parsePieceInfo(pObj.Name, false, pHint)
code = c2 or code; sH = sh2 or sH; tO = to2 or tO
end
local meshKey = get3DMeshKey(pObj)
local mc = get3DObjColor(pObj)
local lum = getColorLuminance(mc)
local colKey = colorBucketKey(mc)
local prio = code and 3 or (tO and 2 or (meshKey and 1 or 0))
local prevPrio = bestSqPrio[bestSq] or -1
local prevDist = bestSqDist[bestSq] or math.huge
if prio > prevPrio or (prio == prevPrio and bestD < prevDist) then
bestSqPrio[bestSq] = prio
bestSqDist[bestSq] = bestD
b[bestSq] = code or 0
sqEntries[bestSq] = { assetKey = meshKey, lum = lum, sH = sH, tO = tO, colorKey = colKey, obj = pObj }
boardInfo.lastPieceObjects[bestSq] = pObj
end
end
end
end
local minL, maxL = 1, 0
for _, e in pairs(sqEntries) do
if e.lum then
if e.lum < minL then minL = e.lum end
if e.lum > maxL then maxL = e.lum end
end
end
local lumThresh = ((maxL - minL) >= 0.14) and ((minL + maxL) * 0.5) or nil
local unknownCount = 0
for sq, e in pairs(sqEntries) do
if b[sq] == 0 then
local mapped = lookupMappedAsset(CS.MeshPieceMap, e.assetKey, e.lum, lumThresh, e.colorKey)
if mapped then
b[sq] = mapped
elseif e.tO and e.sH then
b[sq] = e.sH * e.tO
elseif e.tO and lumThresh and e.lum then
b[sq] = (e.lum >= lumThresh) and e.tO or -e.tO
else
unknownCount = unknownCount + 1
end
end
end
if unknownCount > 0 then
local okCal, calEntries = calibrateStartingAssets(boardInfo, sqEntries, CS.MeshPieceMap)
if okCal then
sqEntries = calEntries
for sq = 1, 64 do b[sq] = 0 end
unknownCount = 0
for sq, e in pairs(sqEntries) do
local mapped = lookupMappedAsset(CS.MeshPieceMap, e.assetKey, e.lum, lumThresh or 0.5, e.colorKey)
if mapped then
b[sq] = mapped
elseif e.tO and e.sH then
b[sq] = e.sH * e.tO
elseif e.obj then
local pH = e.obj.Parent and e.obj.Parent.Name or ""
local rc = readPieceAttributesAndValues(e.obj, pH)
if not rc then rc = parsePieceInfo(e.obj.Name, false, pH) end
if rc then b[sq] = rc else unknownCount = unknownCount + 1 end
else
unknownCount = unknownCount + 1
end
end
end
end
local okSan, infoOrCount = validateBoardSanity(b)
if not okSan then return nil, unknownCount, infoOrCount end
return b, unknownCount, infoOrCount
end
local function syncTrackedStateFromBoard(newB, boardInfo)
local newKey = boardToKey(newB)
local startKey = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
if newKey == startKey then
local st = newBoardState()
for i = 1, 64 do st.b[i] = newB[i] end
st.h1, st.h2 = computeHash(st)
CS.TrackedState = st
CS.LastStateKey = newKey
CS.LastSentKey = nil
CS.RetryCount = 0
CS.DidAutoFlipMove1 = false
table.clear(CS.GameHistory)
CS.GameHistory[1] = { h1 = st.h1, h2 = st.h2 }
return false
end
if newKey ~= CS.LastStateKey then
local oldB = CS.TrackedState.b
local removed, added = {}, {}
for sq = 1, 64 do
if oldB[sq] ~= newB[sq] then
if oldB[sq] ~= 0 and newB[sq] == 0 then
removed[#removed + 1] = { sq = sq, p = oldB[sq] }
elseif newB[sq] ~= 0 then
added[#added + 1] = { sq = sq, p = newB[sq], old = oldB[sq] }
end
end
end
if CS.LastStateKey == startKey and CS.CalibratedWithoutLum and not CS.DidAutoFlipMove1 and #added == 1 and added[1].p < 0 and boardInfo then
CS.DidAutoFlipMove1 = true
CS.CalibratedWithoutLum = false
flipSquaresMapInPlace(boardInfo)
invertAndSwapKQMap((boardInfo.kind == "2D") and CS.AssetPieceMap or CS.MeshPieceMap)
CS.LastStateKey = ""
CS.LastSentKey = nil
CS.CurrentBestMove = nil
return true
end
local movedSide = nil
if #added >= 1 and #added <= 2 and #removed <= 2 then
movedSide = (added[1].p > 0) and 1 or -1
CS.TrackedState.ep = 0
if #removed == 1 and #added == 1 and math.abs(added[1].p) == 1 then
local r1, c1 = rankOf(removed[1].sq), fileOf(removed[1].sq)
local r2, c2 = rankOf(added[1].sq), fileOf(added[1].sq)
if c1 == c2 and math.abs(r2 - r1) == 2 then
CS.TrackedState.ep = sqOf(math.floor((r1 + r2) / 2), c1)
end
end
end
for sq = 1, 64 do
CS.TrackedState.b[sq] = newB[sq]
if newB[sq] == 6 then CS.TrackedState.wKing = sq
elseif newB[sq] == -6 then CS.TrackedState.bKing = sq end
end
if newB[5] ~= 6 then CS.TrackedState.castle = clearBit(clearBit(CS.TrackedState.castle, 1), 2) end
if newB[61] ~= -6 then CS.TrackedState.castle = clearBit(clearBit(CS.TrackedState.castle, 4), 8) end
if newB[1] ~= 4 then CS.TrackedState.castle = clearBit(CS.TrackedState.castle, 2) end
if newB[8] ~= 4 then CS.TrackedState.castle = clearBit(CS.TrackedState.castle, 1) end
if newB[57] ~= -4 then CS.TrackedState.castle = clearBit(CS.TrackedState.castle, 8) end
if newB[64] ~= -4 then CS.TrackedState.castle = clearBit(CS.TrackedState.castle, 4) end
if movedSide then
CS.TrackedState.turn = -movedSide
else
local uiTurn = detectTurnFromUI()
if uiTurn then CS.TrackedState.turn = uiTurn end
end
CS.TrackedState.h1, CS.TrackedState.h2 = computeHash(CS.TrackedState)
CS.LastStateKey = newKey
CS.RetryCount = 0
local gh = CS.GameHistory
gh[#gh + 1] = { h1 = CS.TrackedState.h1, h2 = CS.TrackedState.h2 }
if #gh > 24 then table.remove(gh, 1) end
end
return false
end
local function isPointBlockedByHubMenu(pt)
if not menuOpen or not mainFrame or not mainFrame.Visible then return false end
local mp, ms = mainFrame.AbsolutePosition, mainFrame.AbsoluteSize
return pt.X >= mp.X and pt.X <= mp.X + ms.X and pt.Y >= mp.Y and pt.Y <= mp.Y + ms.Y
end
local function vimClickAt(pt)
local vim = game:GetService("VirtualInputManager")
vim:SendMouseMoveEvent(pt.X, pt.Y, game)
task.wait(0.03)
vim:SendMouseButtonEvent(pt.X, pt.Y, 0, true, game, 1)
task.wait(0.03)
vim:SendMouseButtonEvent(pt.X, pt.Y, 0, false, game, 1)
end
local function vimDrag(p1, p2)
local vim = game:GetService("VirtualInputManager")
vim:SendMouseMoveEvent(p1.X, p1.Y, game)
task.wait(0.04)
vim:SendMouseButtonEvent(p1.X, p1.Y, 0, true, game, 1)
local steps = 8
for i = 1, steps do
local t = i / steps
vim:SendMouseMoveEvent(p1.X + (p2.X - p1.X) * t, p1.Y + (p2.Y - p1.Y) * t, game)
task.wait(0.015)
end
vim:SendMouseButtonEvent(p2.X, p2.Y, 0, false, game, 1)
end
local function tryClickPromotionQueen()
if not Config.RCAutoPromotion then return end
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return end
task.wait(0.18)
for _, d in ipairs(pg:GetDescendants()) do
if (d:IsA("TextButton") or d:IsA("ImageButton")) and d.Visible and not isStealthInstance(d) then
local nl = utf8Lower(d.Name .. " " .. (d:IsA("TextButton") and d.Text or ""))
if nl:find("queen", 1, true) or nl:find("\u{444}\u{435}\u{440}\u{437}", 1, true) or nl:find("dama", 1, true) or nl:find("\u{2655}", 1, true) or nl:find("\u{265B}", 1, true) or nl == "q" then
local pn = d.Parent and d.Parent.Name:lower() or ""
if pn:find("promo", 1, true) or pn:find("\u{432}\u{44B}\u{431}\u{43E}\u{440}", 1, true) or nl:find("queen", 1, true) or nl:find("\u{2655}", 1, true) or nl:find("\u{265B}", 1, true) then
local pt = getGuiObjScreenCenterAndSize(d, d:FindFirstAncestorOfClass("ScreenGui"))
if pt then pcall(vimClickAt, pt); return end
end
end
end
end
end
local function tryClickRematchButton()
if not Config.RCAutoRematch then return end
local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return end
for _, d in ipairs(pg:GetDescendants()) do
if d:IsA("TextButton") and d.Visible and not isStealthInstance(d) then
local l = utf8Lower(d.Text)
if l:find("rematch", 1, true) or l:find("play again", 1, true) or l:find("new game", 1, true)
or l:find("new match", 1, true) or l:find("find match", 1, true)
or l:find("\u{440}\u{435}\u{432}\u{430}\u{43D}\u{448}", 1, true) or l:find("\u{43D}\u{43E}\u{432}\u{430}\u{44F} \u{438}\u{433}\u{440}\u{430}", 1, true) or l:find("\u{441}\u{44B}\u{433}\u{440}\u{430}\u{442}\u{44C} \u{441}\u{43D}\u{43E}\u{432}\u{430}", 1, true) then
local pt = getGuiObjScreenCenterAndSize(d, d:FindFirstAncestorOfClass("ScreenGui"))
if pt and not isPointBlockedByHubMenu(pt) then pcall(vimClickAt, pt); return end
end
end
end
end
local function fireSquareSignal(obj)
if not firesignal or not obj then return false end
local ok = false
for _, sigName in ipairs({ "MouseButton1Click", "Activated", "MouseButton1Down", "MouseButton1Up" }) do
local sig = nil
local has = pcall(function() sig = obj[sigName] end)
if has and sig and pcall(firesignal, sig) then ok = true end
end
return ok
end
local function findInteractable3D(boardInfo, sq, preferPiece)
local pObj = boardInfo.lastPieceObjects and boardInfo.lastPieceObjects[sq]
local tObj = boardInfo.squares and boardInfo.squares[sq]
if type(tObj) == "table" then tObj = nil end
local order = preferPiece and { pObj, tObj } or { tObj, pObj }
for i = 1, 2 do
local o = order[i]
if o and o.Parent then
local cd = o:IsA("ClickDetector") and o or o:FindFirstChildWhichIsA("ClickDetector", true)
if cd then return "CD", cd end
local pr = o:IsA("ProximityPrompt") and o or o:FindFirstChildWhichIsA("ProximityPrompt", true)
if pr then return "PP", pr end
end
end
return nil, nil
end
local function executeMove(boardInfo, m)
if not boardInfo or not m then return false, "\u{41D}\u{435}\u{442} \u{434}\u{43E}\u{441}\u{43A}\u{438} \u{438}\u{43B}\u{438} \u{445}\u{43E}\u{434}\u{430}" end
local frm, to, promo = decodeMove(m)
local beforeKey = CS.LastStateKey
if boardInfo.kind == "3D" then
local k1, i1 = findInteractable3D(boardInfo, frm, true)
local k2, i2 = findInteractable3D(boardInfo, to, false)
if k1 == "CD" and k2 == "CD" and fireclickdetector then
pcall(fireclickdetector, i1)
task.wait(0.10)
pcall(fireclickdetector, i2)
if promo > 0 then tryClickPromotionQueen() end
task.wait(0.25)
local chk = read3DBoardState(boardInfo)
if chk and boardToKey(chk) ~= beforeKey then return true, "3D ClickDetector" end
elseif k1 == "PP" and k2 == "PP" then
triggerPrompt(i1); task.wait(0.12); triggerPrompt(i2)
if promo > 0 then tryClickPromotionQueen() end
return true, "3D Prompt"
end
end
local mode = Config.RCInputMode or "Auto (Click+Drag)"
if mode == "Signal (firesignal)" and boardInfo.kind == "2D" and not boardInfo.virtual2D then
local pObj = boardInfo.lastPieceObjects and boardInfo.lastPieceObjects[frm]
local s1 = fireSquareSignal(pObj) or fireSquareSignal(boardInfo.squares[frm])
task.wait(0.09)
local s2 = fireSquareSignal(boardInfo.squares[to])
if s1 and s2 then
if promo > 0 then tryClickPromotionQueen() end
return true, "Signal"
end
end
local p1 = getSquareScreenRect(boardInfo, frm)
local p2 = getSquareScreenRect(boardInfo, to)
if not p1 or not p2 then return false, "\u{41A}\u{43B}\u{435}\u{442}\u{43A}\u{430} \u{432}\u{43D}\u{435} \u{44D}\u{43A}\u{440}\u{430}\u{43D}\u{430}" end
if isPointBlockedByHubMenu(p1) or isPointBlockedByHubMenu(p2) then
return false, "\u{417}\u{430}\u{43A}\u{440}\u{43E}\u{439} \u{43C}\u{435}\u{43D}\u{44E} (RShift) \u{434}\u{43B}\u{44F} \u{43A}\u{43B}\u{438}\u{43A}\u{430}!"
end
local okExec = pcall(function()
if mode == "Drag Only" then
vimDrag(p1, p2)
else
vimClickAt(p1); task.wait(0.09); vimClickAt(p2)
end
end)
if promo > 0 then tryClickPromotionQueen() end
if mode == "Auto (Click+Drag)" then
task.wait(0.28)
local checkB = (boardInfo.kind == "2D") and read2DBoardState(boardInfo) or read3DBoardState(boardInfo)
if checkB and boardToKey(checkB) == beforeKey then
pcall(vimDrag, p1, p2)
if promo > 0 then tryClickPromotionQueen() end
return true, "Drag fallback"
end
end
return okExec, (mode == "Drag Only" and "Drag" or "Click")
end
function ChessMod.cleanup()
ActiveSearchToken = ActiveSearchToken + 1
hideOverlay()
CS.CurrentBestMove = nil; CS.CurrentBestInfo = nil
CS.CachedBoard = nil; CS.CachedFENSource = nil
CS.CachedTurnLabel = nil; CS.CachedSideLabel = nil
CS.LastFENFullScanTick = 0; CS.LastTurnScanTick = 0; CS.LastSideScanTick = 0
CS.LastSentKey = nil; CS.RetryCount = 0
end
local function rescanBoardNow(notify, clearLearnedMaps)
ActiveSearchToken = ActiveSearchToken + 1
CS.CachedFENSource = nil; CS.CachedTurnLabel = nil; CS.CachedSideLabel = nil
CS.LastFENFullScanTick = 0; CS.LastTurnScanTick = 0; CS.LastSideScanTick = 0
if clearLearnedMaps then
CS.AssetPieceMap = {}; CS.MeshPieceMap = {}; CS.TileBgKeys = {}
CS.CalibratedWithoutLum = false; CS.DidAutoFlipMove1 = false
end
CS.CachedBoard = scanFor2DBoard() or scanFor3DBoard()
CS.LastBoardScanTick = tick()
CS.LastStateKey = ""; CS.LastSentKey = nil; CS.RetryCount = 0
CS.CurrentBestMove = nil; CS.CurrentBestInfo = nil
if notify then
if CS.CachedBoard then
local desc = CS.CachedBoard.named and "\u{438}\u{43C}\u{435}\u{43D}\u{43E}\u{432}\u{430}\u{43D}\u{43D}\u{44B}\u{435} \u{43A}\u{43B}\u{435}\u{442}\u{43A}\u{438}"
or (CS.CachedBoard.virtual2D and "2D-\u{43A}\u{430}\u{440}\u{442}\u{438}\u{43D}\u{43A}\u{430} (\u{432}\u{438}\u{440}\u{442}\u{443}\u{430}\u{43B}\u{44C}\u{43D}\u{430}\u{44F} \u{441}\u{435}\u{442}\u{43A}\u{430})"
or (CS.CachedBoard.virtual and "3D-\u{441}\u{442}\u{43E}\u{43B} (\u{432}\u{438}\u{440}\u{442}\u{443}\u{430}\u{43B}\u{44C}\u{43D}\u{430}\u{44F} \u{441}\u{435}\u{442}\u{43A}\u{430})" or "\u{441}\u{435}\u{442}\u{43A}\u{430} 8x8"))
safeNotify(chessBrand(), string.format("\u{414}\u{43E}\u{441}\u{43A}\u{430} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{430} (%s, %s)!", CS.CachedBoard.kind, desc), 3)
else
safeNotify(chessBrand(), "\u{414}\u{43E}\u{441}\u{43A}\u{430} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{430} \u{2014} \u{43E}\u{442}\u{43A}\u{440}\u{43E}\u{439} \u{43F}\u{430}\u{440}\u{442}\u{438}\u{44E} \u{438} \u{43D}\u{430}\u{436}\u{43C}\u{438} \u{441}\u{43A}\u{430}\u{43D} \u{435}\u{449}\u{451} \u{440}\u{430}\u{437}", 3)
end
end
end
local function makeMoveOnce()
if not CS.CachedBoard then rescanBoardNow(false, false) end
if not CS.CachedBoard then safeNotify(chessBrand(), "\u{414}\u{43E}\u{441}\u{43A}\u{430} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{430}!", 3); return end
local bNow = (CS.CachedBoard.kind == "2D") and read2DBoardState(CS.CachedBoard) or read3DBoardState(CS.CachedBoard)
local fenSt = findFENState()
local evalSt = fenSt
if not evalSt and bNow then
syncTrackedStateFromBoard(bNow, CS.CachedBoard)
evalSt = CS.TrackedState
end
if not evalSt then safeNotify(chessBrand(), "\u{41D}\u{435} \u{443}\u{434}\u{430}\u{43B}\u{43E}\u{441}\u{44C} \u{43F}\u{440}\u{43E}\u{447}\u{438}\u{442}\u{430}\u{442}\u{44C} \u{444}\u{438}\u{433}\u{443}\u{440}\u{44B}!", 3); return end
local mv, sc, d, nodes, tag = findBestMove(evalSt, Config.RCThinkDepth or 3, 1.85, Config.RCHumanize, true)
if tag == "CANCELLED" then return end
if mv then
CS.CurrentBestMove = mv
CS.CurrentBestInfo = { score = sc, depth = d, nodes = nodes, tag = tag, side = evalSt.turn, key = boardToKey(evalSt.b) .. tostring(evalSt.turn) }
updateOverlayArrow(CS.CachedBoard, mv)
local ok, how = executeMove(CS.CachedBoard, mv)
CS.StatusText = ok and string.format("\u{425}\u{43E}\u{434} %s (%s)", moveUCI(mv), how) or how
end
end
local function renderChessHUD(sourceName)
if not Config.RCShowHUD then return end
local sideStr = "\u{410}\u{432}\u{442}\u{43E} (?)"
if CS.DetectedMySide == 1 then sideStr = "<font color='#F8FAFC'><b>\u{411}\u{435}\u{43B}\u{44B}\u{435}</b></font>"
elseif CS.DetectedMySide == -1 then sideStr = "<font color='#CBD5E1'><b>\u{427}\u{451}\u{440}\u{43D}\u{44B}\u{435}</b></font>" end
local turnStr = (CS.TrackedState.turn == 1) and "\u{411}\u{435}\u{43B}\u{44B}\u{445}" or "\u{427}\u{451}\u{440}\u{43D}\u{44B}\u{445}"
local bestStr, evalStr, metaStr = "\u{2014}", "0.00", ""
if CS.CurrentBestMove and CS.CurrentBestInfo then
bestStr = string.format("<font color='#4ADE80'><b>%s</b></font> (%s)", moveUCI(CS.CurrentBestMove), CS.CurrentBestInfo.tag)
evalStr = string.format("<font color='#38BDF8'><b>%s</b></font>", formatEval(CS.CurrentBestInfo.score, CS.CurrentBestInfo.side))
metaStr = string.format(" | d=%d (%d \u{443}\u{437}\u{43B}.)", CS.CurrentBestInfo.depth, CS.CurrentBestInfo.nodes)
end
local hudTitle = (Config.Language == "EN") and "CHESS \u{2022} AUTO PLAY v6" or "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B} \u{2022} \u{410}\u{412}\u{422}\u{41E}-\u{418}\u{413}\u{420}\u{410} v6"
local hudBody = string.format(
"\u{418}\u{441}\u{442}\u{43E}\u{447}\u{43D}\u{438}\u{43A}: <b>%s</b> | \u{424}\u{438}\u{433}\u{443}\u{440}: <b>%d</b>\n\u{422}\u{432}\u{43E}\u{44F} \u{441}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430}: %s | \u{425}\u{43E}\u{434}: <b>%s</b>\n\u{41E}\u{446}\u{435}\u{43D}\u{43A}\u{430}: %s%s\n\u{41B}\u{443}\u{447}\u{448}\u{438}\u{439} \u{445}\u{43E}\u{434}: %s\n\u{410}\u{432}\u{442}\u{43E}-\u{438}\u{433}\u{440}\u{430}: %s\n\u{421}\u{442}\u{430}\u{442}\u{443}\u{441}: <font color='#FBBF24'>%s</font>",
sourceName, CS.PieceCount or 0, sideStr, turnStr, evalStr, metaStr, bestStr,
Config.RCAutoPlay and "<font color='#4ADE80'><b>\u{412}\u{41A}\u{41B}</b></font>" or "<font color='#9CA3AF'>\u{412}\u{44B}\u{43A}\u{43B}</font>",
CS.StatusText
)
showModeHUD(hudTitle, hudBody)
end
table.insert(threads, task.spawn(function()
while running do
task.wait(0.22)
if Config.ActiveGameMode == "Chess" then
local okLoop, errLoop = pcall(function()
local now = tick()
local cb = CS.CachedBoard
local needRescan = (not cb) or (cb.container and not cb.container.Parent)
if not needRescan and cb.kind == "3D" and cb.center and (now - CS.LastBoardScanTick) >= 4.0 then
local rPos, seated = getRefWorldPos()
if seated and rPos and (cb.center - rPos).Magnitude > 35 then needRescan = true end
end
if needRescan and (now - CS.LastBoardScanTick) >= 3.0 then
rescanBoardNow(false, false); cb = CS.CachedBoard
end
local fenSt = findFENState()
local readB, unk, cntOrReason = nil, 0, nil
if cb then
if cb.kind == "2D" then readB, unk, cntOrReason = read2DBoardState(cb)
else readB, unk, cntOrReason = read3DBoardState(cb) end
end
if fenSt and readB and boardToKey(fenSt.b) == "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
and boardToKey(readB) ~= "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR" then
CS.CachedFENSource = nil
fenSt = nil
end
local boardOk, sourceName = false, "\u{41E}\u{436}\u{438}\u{434}\u{430}\u{43D}\u{438}\u{435}..."
if fenSt then
CS.TrackedState = fenSt
CS.LastStateKey = boardToKey(fenSt.b)
local pc = 0
for sq = 1, 64 do if fenSt.b[sq] ~= 0 then pc = pc + 1 end end
CS.PieceCount = pc
boardOk = true
sourceName = "FEN + " .. (cb and cb.kind or "\u{431}\u{435}\u{437} UI")
elseif readB then
CS.PieceCount = tonumber(cntOrReason) or 0
local needReread = syncTrackedStateFromBoard(readB, cb)
if needReread then
if cb.kind == "2D" then readB, unk, cntOrReason = read2DBoardState(cb)
else readB, unk, cntOrReason = read3DBoardState(cb) end
if readB then syncTrackedStateFromBoard(readB, cb) end
end
if readB then
boardOk = true
sourceName = (cb.kind == "2D") and (cb.virtual2D and "2D \u{41A}\u{430}\u{440}\u{442}\u{438}\u{43D}\u{43A}\u{430}" or "2D GUI") or (cb.virtual and "3D \u{421}\u{442}\u{43E}\u{43B}" or "3D \u{414}\u{43E}\u{441}\u{43A}\u{430}")
end
elseif cb then
CS.PieceCount = 0
if (unk or 0) > 0 then
CS.StatusText = string.format("\u{41D}\u{435} \u{440}\u{430}\u{441}\u{43F}\u{43E}\u{437}\u{43D}\u{430}\u{43D}\u{44B} \u{444}\u{438}\u{433}\u{443}\u{440}\u{44B} (%d) \u{2014} \u{43D}\u{430}\u{447}\u{43D}\u{438} \u{43F}\u{430}\u{440}\u{442}\u{438}\u{44E} \u{441}\u{43E} \u{441}\u{442}\u{430}\u{440}\u{442}\u{430} \u{434}\u{43B}\u{44F} \u{43A}\u{430}\u{43B}\u{438}\u{431}\u{440}\u{43E}\u{432}\u{43A}\u{438}", unk)
else
CS.StatusText = string.format("%s \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}\u{430}, \u{43D}\u{43E} \u{444}\u{438}\u{433}\u{443}\u{440}\u{44B} \u{43D}\u{435} \u{432}\u{438}\u{434}\u{43D}\u{44B} (%s)", cb.kind, tostring(cntOrReason or "0"))
end
end
if Config.RCSide == "White" then
CS.DetectedMySide = 1
elseif Config.RCSide == "Black" then
CS.DetectedMySide = -1
else
local rawSide = detectPlayerSideFromUI()
if rawSide then CS.DetectedMySide = CS.ManualSideFlip and -rawSide or rawSide
else CS.DetectedMySide = CS.ManualSideFlip and -1 or 1 end
end
if not boardOk then
hideOverlay(); renderChessHUD(sourceName); return
end
if CS.LastStateKey ~= CS.LastStableKey then
CS.LastStableKey = CS.LastStateKey
CS.LastStableTick = now
CS.CurrentBestMove = nil
CS.RetryCount = 0
hideOverlay()
end
local stableFor = now - CS.LastStableTick
local isMyTurn = (CS.TrackedState.turn == CS.DetectedMySide)
local needHint = (Config.RCShowBestMove or Config.RCAutoPlay) and (stableFor >= 0.26)
local curKey = CS.LastStateKey .. tostring(CS.TrackedState.turn)
if needHint and (not CS.CurrentBestMove or (CS.CurrentBestInfo and CS.CurrentBestInfo.key ~= curKey)) then
local maxD = math.clamp(math.floor(tonumber(Config.RCThinkDepth) or 3), 1, 5)
local timeCap = (maxD >= 5) and 3.5 or ((maxD >= 4) and 1.85 or ((maxD == 3) and 0.90 or 0.35))
local mv, sc, d, nodes, tag = findBestMove(CS.TrackedState, maxD, timeCap, Config.RCHumanize, true)
if tag == "CANCELLED" then return end
CS.CurrentBestMove = mv
CS.CurrentBestInfo = { score = sc, depth = d, nodes = nodes, tag = tag, side = CS.TrackedState.turn, key = curKey }
if not mv then
CS.StatusText = (tag == "CHECKMATE") and "\u{41C}\u{410}\u{422}! \u{418}\u{433}\u{440}\u{430} \u{43E}\u{43A}\u{43E}\u{43D}\u{447}\u{435}\u{43D}\u{430}" or "\u{41F}\u{410}\u{422} / \u{41D}\u{438}\u{447}\u{44C}\u{44F}!"
if Config.RCAutoRematch and (now - CS.LastRematchClickTick) >= 2.0 then
CS.LastRematchClickTick = now
tryClickRematchButton()
end
end
end
if CS.CurrentBestMove then updateOverlayArrow(cb, CS.CurrentBestMove) else hideOverlay() end
if Config.RCAutoPlay and isMyTurn and CS.CurrentBestMove and cb then
local delaySec = math.clamp(tonumber(Config.RCMoveDelay) or 0.65, 0.15, 10.0)
if Config.RCHumanize then delaySec = delaySec * (0.85 + math.random() * 0.35) end
local canRetry = (CS.LastSentKey == curKey and CS.RetryCount < 2 and (now - CS.LastPlayedMoveTick) >= 1.65)
if (CS.LastSentKey ~= curKey and (now - CS.LastPlayedMoveTick) >= delaySec) or canRetry then
if canRetry then CS.RetryCount = CS.RetryCount + 1 end
CS.LastPlayedMoveTick = now
local okExec, how = executeMove(cb, CS.CurrentBestMove)
if okExec then
CS.LastSentKey = curKey
CS.StatusText = string.format("\u{421}\u{44B}\u{433}\u{440}\u{430}\u{43D} %s (%s)", moveUCI(CS.CurrentBestMove), how)
else
CS.StatusText = how
end
elseif CS.LastSentKey == curKey then
CS.StatusText = "\u{416}\u{434}\u{443} \u{445}\u{43E}\u{434} \u{441}\u{43E}\u{43F}\u{435}\u{440}\u{43D}\u{438}\u{43A}\u{430}..."
end
elseif not isMyTurn then
CS.StatusText = "\u{425}\u{43E}\u{434} \u{441}\u{43E}\u{43F}\u{435}\u{440}\u{43D}\u{438}\u{43A}\u{430}..."
elseif CS.CurrentBestMove then
CS.StatusText = "\u{413}\u{43E}\u{442}\u{43E}\u{432} \u{445}\u{43E}\u{434}: " .. moveUCI(CS.CurrentBestMove)
end
CS.LastError = nil
renderChessHUD(sourceName)
end)
if not okLoop then
local errStr = tostring(errLoop or "unknown")
CS.LastError = errStr
CS.StatusText = "ERR: " .. errStr:sub(1, 68)
if CS.LastLoggedErr ~= errStr then
CS.LastLoggedErr = errStr
warn("[CHESS v6] Loop error: " .. errStr)
end
pcall(renderChessHUD, "ERR")
end
else
hideOverlay()
end
end
end))
function ChessMod.buildMode(parent)
createFeatureCard(parent, "RCAutoPlay", {
infoKey = "RCAutoPlayInfo",
callback = function(state)
if state then
rescanBoardNow(false, false)
CS.LastSentKey = nil; CS.RetryCount = 0
safeNotify(chessBrand(), "\u{410}\u{432}\u{442}\u{43E}-\u{438}\u{433}\u{440}\u{430} \u{432}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{430}! \u{414}\u{43B}\u{44F} 2D-\u{43A}\u{43B}\u{438}\u{43A}\u{43E}\u{432} \u{443}\u{431}\u{435}\u{434}\u{438}\u{441}\u{44C}, \u{447}\u{442}\u{43E} \u{43C}\u{435}\u{43D}\u{44E} \u{43D}\u{435} \u{437}\u{430}\u{43A}\u{440}\u{44B}\u{432}\u{430}\u{435}\u{442} \u{434}\u{43E}\u{441}\u{43A}\u{443} (RShift).", 4)
else
CS.StatusText = "\u{410}\u{432}\u{442}\u{43E}-\u{438}\u{433}\u{440}\u{430} \u{432}\u{44B}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{430}"
end
end,
sub = {
{ type = "dropdown", key = "RCSide", options = { "Auto", "White", "Black" }, callback = function()
CS.LastSentKey = nil; CS.CurrentBestMove = nil; CS.RetryCount = 0
if CS.CachedBoard and not CS.CachedBoard.named then rescanBoardNow(false, false) end
end },
{ type = "number", key = "RCThinkDepth", min = 1, max = 5, callback = function() CS.CurrentBestMove = nil end },
{ type = "number", key = "RCMoveDelay", min = 0.15, max = 10 },
{ type = "dropdown", key = "RCInputMode", options = { "Auto (Click+Drag)", "Click Only", "Drag Only", "Signal (firesignal)" } },
{ type = "toggle", key = "RCHumanize" },
{ type = "toggle", key = "RCAutoPromotion" },
{ type = "toggle", key = "RCAutoRematch" }
}
})
createToggle(parent, "RCShowBestMove", function(state)
if not state then hideOverlay() end
end)
createToggle(parent, "RCShowHUD", function(state)
if not state then modeHUD.Visible = false end
end)
createButton(parent, "RCScanBtn", function()
rescanBoardNow(true, true)
end)
createButton(parent, "RCMakeMoveBtn", function()
task.spawn(makeMoveOnce)
end)
createButton(parent, "RCFlipBtn", function()
CS.ManualSideFlip = not CS.ManualSideFlip
if CS.CachedBoard and not CS.CachedBoard.named then
flipSquaresMapInPlace(CS.CachedBoard)
end
CS.LastSentKey = nil; CS.CurrentBestMove = nil; CS.LastStateKey = ""; CS.RetryCount = 0
safeNotify(chessBrand(), "\u{421}\u{442}\u{43E}\u{440}\u{43E}\u{43D}\u{430} \u{438} \u{43E}\u{440}\u{438}\u{435}\u{43D}\u{442}\u{430}\u{446}\u{438}\u{44F} \u{434}\u{43E}\u{441}\u{43A}\u{438} \u{43F}\u{435}\u{440}\u{435}\u{43A}\u{43B}\u{44E}\u{447}\u{435}\u{43D}\u{44B}!", 2)
end)
createButton(parent, "RCDebugBtn", function()
local lines = {
"=== KRESTIK CHESS v6 DIAGNOSTIC ===",
"PlaceId: " .. tostring(game.PlaceId),
"Side: " .. tostring(CS.DetectedMySide) .. " | Turn: " .. tostring(CS.TrackedState.turn) .. " | PieceCount: " .. tostring(CS.PieceCount),
"Status: " .. tostring(CS.StatusText),
"LastError: " .. tostring(CS.LastError),
"FENSource: " .. (CS.CachedFENSource and CS.CachedFENSource.inst and (CS.CachedFENSource.inst:GetFullName() .. " [" .. tostring(CS.CachedFENSource.prop) .. "]") or "none")
}
local cb = CS.CachedBoard
if cb then
lines[#lines + 1] = string.format("Board: kind=%s named=%s v2D=%s v3D=%s flipped=%s", tostring(cb.kind), tostring(cb.named), tostring(cb.virtual2D), tostring(cb.virtual), tostring(cb.isFlipped))
lines[#lines + 1] = "Container: " .. (cb.container and cb.container:GetFullName() or "nil")
if cb.pieceLayer then lines[#lines + 1] = "PieceLayer2D: " .. cb.pieceLayer:GetFullName() end
if cb.pieceLayers and #cb.pieceLayers > 0 then
local plNames = {}
for i = 1, math.min(6, #cb.pieceLayers) do plNames[#plNames + 1] = cb.pieceLayers[i]:GetFullName() end
lines[#lines + 1] = "PieceLayers3D: " .. table.concat(plNames, " | ")
end
local sqSamples = {}
for _, sq in ipairs({ 1, 5, 13, 53, 61, 64 }) do
local s = cb.squares and cb.squares[sq]
if typeof(s) == "Instance" then
sqSamples[#sqSamples + 1] = sqName(sq) .. "=" .. s.Name .. "(" .. s.ClassName .. ")"
end
end
lines[#lines + 1] = "SquaresSample: " .. table.concat(sqSamples, ", ")
local pSamples, pc = {}, 0
if cb.lastPieceObjects then
for sq, po in pairs(cb.lastPieceObjects) do
if pc < 12 and po and po.Parent then
pc = pc + 1
local extra = ""
if po:IsA("ImageLabel") or po:IsA("ImageButton") then extra = " img=" .. tostring(get2DAssetKey(po)) .. " col=" .. colorBucketKey(po.ImageColor3)
elseif po:IsA("TextLabel") or po:IsA("TextButton") then extra = " txt='" .. tostring(po.Text):sub(1, 10) .. "'"
elseif po:IsA("Model") or po:IsA("BasePart") then extra = " mesh=" .. tostring(get3DMeshKey(po)) .. " col=" .. colorBucketKey(get3DObjColor(po)) end
pSamples[#pSamples + 1] = sqName(sq) .. ":" .. po.Name .. "(" .. po.ClassName .. extra .. ")"
end
end
end
lines[#lines + 1] = "PiecesSample: " .. table.concat(pSamples, " ; ")
else
lines[#lines + 1] = "Board: NIL"
end
lines[#lines + 1] = "FENKey: " .. tostring(CS.LastStateKey)
local dump = table.concat(lines, "\n")
print(dump)
if type(setclipboard) == "function" then
pcall(setclipboard, dump)
safeNotify(chessBrand(), "\u{414}\u{438}\u{430}\u{433}\u{43D}\u{43E}\u{441}\u{442}\u{438}\u{43A}\u{430} \u{441}\u{43A}\u{43E}\u{43F}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{43D}\u{430} \u{432} \u{431}\u{443}\u{444}\u{435}\u{440} \u{438} \u{432}\u{44B}\u{432}\u{435}\u{434}\u{435}\u{43D}\u{430} \u{432} F9!", 3)
else
safeNotify(chessBrand(), "\u{414}\u{438}\u{430}\u{433}\u{43D}\u{43E}\u{441}\u{442}\u{438}\u{43A}\u{430} \u{432}\u{44B}\u{432}\u{435}\u{434}\u{435}\u{43D}\u{430} \u{432} \u{43A}\u{43E}\u{43D}\u{441}\u{43E}\u{43B}\u{44C} F9!", 3)
end
end)
rescanBoardNow(true, false)
end
end)() end
local function clearDynamicTab()
if UI.searchBox and UI.searchBox.Text ~= "" then
UI.searchBox.Text = ""
applyMenuSearchFilter("")
end
if currentDynamicTabFrame then
currentDynamicTabFrame:Destroy()
currentDynamicTabFrame = nil
end
tabs["Dynamic"] = nil
local dynamicBtn = UI.categoryScroll:FindFirstChild("TabBtn_Dynamic")
if dynamicBtn then
for i, btn in ipairs(tabButtons) do
if btn == dynamicBtn then
table.remove(tabButtons, i)
break
end
end
dynamicBtn:Destroy()
end
local filteredUI = {}
for _, item in ipairs(UI_Elements) do
if item.instance and item.instance.Parent then
table.insert(filteredUI, item)
end
end
UI_Elements = filteredUI
updateTabPositions()
if activeTab == "Dynamic" then
activateTabByName("Movement")
end
end
local function setGameMode(modeName)
clearDynamicTab()
_M.disconnectStealListener()
_M.clearAllStealVisuals()
_M.disconnectEHListener()
_M.clearAllEHVisuals()
_M.disconnectDoorsListener()
_M.clearAllDoorsVisuals()
_M.clearAllBSVisuals()
_M.clearAllMM2Visuals()
_M.disconnectZSSListener()
_M.clearAllZSSVisuals()
_M.disconnectDEListener()
_M.clearAllDEVisuals()
table.clear(_M.DECachedCheckpoints)
TaxiBossMod.disconnectListener()
TaxiBossMod.clearAllVisuals()
TaxiBossMod.stopAutoOrders()
CartRideMod.cleanup()
ChessMod.cleanup()
Config.CRCartFlyOn = false
Config.RCAutoPlay = false
Config.DERecordActive = false
_M.DEActiveRunToken = _M.DEActiveRunToken + 1
_M.setVehicleFlightNoClip(nil, false)
modeHUD.Visible = false
lastHUDTitle, lastHUDBody = "", ""
if modeName == "None" or modeName == "\u{41E}\u{442}\u{441}\u{443}\u{442}\u{441}\u{442}\u{432}\u{443}\u{435}\u{442}" then
Config.ActiveGameMode = "None"
return
end
currentDynamicTabFrame = createTab("Dynamic", "TabDynamic")
if modeName == "Driving Empire" then
Config.ActiveGameMode = "DrivingEmpire"
_M.buildDrivingEmpireMode(currentDynamicTabFrame)
elseif modeName == "Steal or Die" then
Config.ActiveGameMode = "StealOrDie"
_M.buildStealOrDieMode(currentDynamicTabFrame)
_M.lastFullStealScanTick = tick()
_M.scanStealOrDieMapAsync(true, _M.syncStealVisuals)
_M.StealDescendantConn = Svc.Workspace.DescendantAdded:Connect(function(desc)
if running and Config.ActiveGameMode == "StealOrDie" then
task.defer(function()
_M.classifySingleStealNode(desc)
end)
end
end)
elseif modeName == "Emergency Hamburg" then
Config.ActiveGameMode = "EmergencyHamburg"
_M.buildEmergencyHamburgMode(currentDynamicTabFrame)
elseif modeName == "Doors" then
Config.ActiveGameMode = "Doors"
_M.buildDoorsMode(currentDynamicTabFrame)
elseif modeName == "BloxStrike" then
Config.ActiveGameMode = "BloxStrike"
_M.buildBloxStrikeMode(currentDynamicTabFrame)
elseif modeName == "Murder Mystery 2" then
Config.ActiveGameMode = "MurderMystery2"
_M.buildMM2Mode(currentDynamicTabFrame)
elseif modeName == "Zach's Service Station" then
Config.ActiveGameMode = "ZachsServiceStation"
_M.buildZachsServiceStationMode(currentDynamicTabFrame)
elseif modeName == "Taxi Boss" then
Config.ActiveGameMode = "TaxiBoss"
TaxiBossMod.buildMode(currentDynamicTabFrame)
elseif modeName == "Cart Ride Around Nothing" then
Config.ActiveGameMode = "CartRideAroundNothing"
CartRideMod.buildMode(currentDynamicTabFrame)
elseif modeName == "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}" or modeName == "\u{428}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{44B}" or modeName == "Chess" or modeName == "RoChess" then
Config.ActiveGameMode = "Chess"
Config.ActiveGameModeLabel = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}"
ChessMod.buildMode(currentDynamicTabFrame)
end
refreshAllTranslations()
activateTabByName("Dynamic")
end
do (function()
local funTab = createTab("Fun", "TabUtilities")
createToggle(funTab, "InstantInteract", function(state)
if state then
task.spawn(function()
for i, prompt in ipairs(Svc.Workspace:GetDescendants()) do
if prompt:IsA("ProximityPrompt") and prompt.HoldDuration > 0 then
prompt.HoldDuration = 0
end
if i % 500 == 0 then task.wait() end
end
end)
end
end)
createFeatureCard(funTab, "SpinBot", {
sub = {
{ type = "number", key = "SpinSpeed", min = 1, max = 100000 }
}
})
createFeatureCard(funTab, "LowGravity", {
callback = function(state)
if not state then
Svc.Workspace.Gravity = OriginalLighting.Gravity or 196.2
end
end,
sub = {
{ type = "number", key = "GravityValue", min = 0, max = 100000 }
}
})
createToggle(funTab, "ChatSpam")
createTextBox(funTab, "SpamTextLabel", "SpamTextPh", function(text)
if type(text) == "string" and text ~= "" then Config.SpamText = text end
end)
createToggle(funTab, "JesusWalk")
createToggle(funTab, "SitSpam")
createToggle(funTab, "RagdollSelf")
local deletedPartsCache = {}
SafeRef.restoreDeletedParts = function()
for _, rec in ipairs(deletedPartsCache) do
if rec.part then
pcall(function() rec.part.Parent = rec.parent end)
end
end
table.clear(deletedPartsCache)
end
createFeatureCard(funTab, "ClickDeleteTool")
createButton(funTab, "RestoreDeletedBtn", SafeRef.restoreDeletedParts)
local antiFlingCache = setmetatable({}, {__mode = "k"})
SafeRef.restoreAntiFlingCollisions = function()
for part, orig in pairs(antiFlingCache) do
if part and part.Parent then
pcall(function() part.CanCollide = orig end)
end
end
table.clear(antiFlingCache)
end
createFeatureCard(funTab, "AntiFlingOn", {
callback = function(state)
if not state then SafeRef.restoreAntiFlingCollisions() end
end
})
createButton(funTab, "ServerHopNewBtn", function()
HopToRandomServer()
end)
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input, gpe)
if not gpe and Config.ClickDeleteTool and input.UserInputType == Enum.UserInputType.MouseButton1 then
if Svc.UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
local mouse = LocalPlayer:GetMouse()
local targ = mouse and mouse.Target
if targ and targ:IsA("BasePart") and not SafeRef.isTerrain(targ) and not isLocalCharPart(targ) then
table.insert(deletedPartsCache, { part = targ, parent = targ.Parent })
targ.Parent = nil
end
end
end
end))
local myUidAF = LocalPlayer and LocalPlayer.UserId or 0
table.insert(connections, Svc.RunService.Stepped:Connect(function()
if not running or not Config.AntiFlingOn then return end
local plrs = Svc.Players:GetPlayers()
for i = 1, #plrs do
local p = plrs[i]
if p ~= LocalPlayer and p.UserId ~= myUidAF then
local c = p.Character
if c then
local kids = c:GetChildren()
for j = 1, #kids do
local part = kids[j]
if part:IsA("BasePart") and part.CanCollide then
if antiFlingCache[part] == nil then antiFlingCache[part] = true end
part.CanCollide = false
end
end
end
end
end
end))
createButton(funTab, "GetTpTool", function()
pcall(function()
local tool = Instance.new("Tool")
tool.RequiresHandle = false
tool.Name = "VectorWarp"
table.insert(connections, tool.Activated:Connect(function()
local mouse = LocalPlayer:GetMouse()
local root = getCharacter(LocalPlayer) and getCharacter(LocalPlayer):FindFirstChild("HumanoidRootPart")
if root and mouse and mouse.Hit then
root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
end
end))
tool.Parent = LocalPlayer.Backpack
end)
end)
local interactingPrompts = setmetatable({}, {__mode = "k"})
table.insert(connections, Svc.ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
if running and Config.InstantInteract and prompt and prompt.Parent and not interactingPrompts[prompt] then
interactingPrompts[prompt] = true
prompt.HoldDuration = 0
pcall(triggerPrompt, prompt)
interactingPrompts[prompt] = nil
end
end))
local wasLowGravity = false
table.insert(connections, Svc.RunService.Heartbeat:Connect(function()
if not running then return end
if not Config.SpinBot and not Config.LowGravity and not wasLowGravity and not Config.JesusWalk and not Config.SitSpam and not Config.RagdollSelf then
return
end
pcall(function()
local _, root, hum = SafeRef.getLocalRig()
if Config.SpinBot and root then
root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(Config.SpinSpeed), 0)
end
if Config.LowGravity then
wasLowGravity = true
Svc.Workspace.Gravity = Config.GravityValue
elseif wasLowGravity then
wasLowGravity = false
Svc.Workspace.Gravity = OriginalLighting.Gravity or 196.2
end
if Config.JesusWalk and root then
if root.Position.Y < 3 then
root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
root.CFrame = CFrame.new(root.Position.X, 3, root.Position.Z)
end
end
if Config.SitSpam and hum then hum.Sit = not hum.Sit end
if Config.RagdollSelf and hum then hum:ChangeState(Enum.HumanoidStateType.Physics) end
end)
end))
table.insert(threads, task.spawn(function()
while running do
task.wait(4)
if Config.ChatSpam then
pcall(function()
local events = Svc.ReplicatedStorage and Svc.ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
if events and events:FindFirstChild("SayMessageRequest") then
events.SayMessageRequest:FireServer(Config.SpamText, "All")
else
local tcs = Svc.TextChatService
local channels = tcs and tcs:FindFirstChild("TextChannels")
local general = channels and channels:FindFirstChild("RBXGeneral")
if general then
general:SendAsync(Config.SpamText)
end
end
end)
end
end
end))
end)() end
local sysTab = createTab("System", "TabSystem")
createDropdown(sysTab, "LangLabel", {"\u{420}\u{443}\u{441}\u{441}\u{43A}\u{438}\u{439}", "English"}, function(selected)
Config.LangLabel = selected
if selected == "\u{420}\u{443}\u{441}\u{441}\u{43A}\u{438}\u{439}" then
Config.Language = "RU"
else
Config.Language = "EN"
end
refreshAllTranslations()
end)
createDropdown(sysTab, "ActiveGameModeLabel", {"None", "Doors", "BloxStrike", "Murder Mystery 2", "Driving Empire", "Steal or Die", "Emergency Hamburg", "Zach's Service Station", "Taxi Boss", "Cart Ride Around Nothing", "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}"}, function(selected)
Config.ActiveGameModeLabel = selected
setGameMode(selected)
end)
createFeatureCard(sysTab, "AntiCheatBypass", {
callback = function(state)
if state then
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
end
end,
sub = {
{ type = "toggle", key = "ACStealthLegitMode" }
}
})
do (function()
local acStatusFrame = Instance.new("Frame", getNextBentoColumn(sysTab))
acStatusFrame.Size = UDim2.new(1, 0, 0, 36)
acStatusFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Instance.new("UICorner", acStatusFrame).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", acStatusFrame).Color = Color3.fromRGB(36, 42, 54)
UI.acStatusLabel = Instance.new("TextLabel", acStatusFrame)
UI.acStatusLabel.Size = UDim2.new(0.92, 0, 1, 0)
UI.acStatusLabel.Position = UDim2.new(0.04, 0, 0, 0)
UI.acStatusLabel.BackgroundTransparency = 1
UI.acStatusLabel.Font = Enum.Font.Code
UI.acStatusLabel.TextSize = 8.5
UI.acStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
UI.acStatusLabel.TextTruncate = Enum.TextTruncate.AtEnd
end)() end
local function updateACStatusLabel()
local shortEx = tostring(SafeRef.executorName or "Velocity"):sub(1, 10)
if Config.AntiCheatBypass then
local modeTag = SafeRef.hooksInstalled and ((Config.ACStealthLegitMode and not hasAggressivePhysicsFeatureEnabled()) and "LEGIT" or "HOOKS") or "SCAN"
UI.acStatusLabel.Text = "\u{1F6E1} [" .. shortEx .. "/" .. modeTag .. "] " .. langStr("ACShieldStatusLabel") .. tostring(ACBlockedCount)
UI.acStatusLabel.TextColor3 = Color3.fromRGB(74, 222, 128)
if UI.accShieldBadge then UI.accShieldBadge.Text = "AC: " .. shortEx .. " " .. modeTag end
else
UI.acStatusLabel.Text = "\u{26A0} " .. langStr("ACShieldOffLabel")
UI.acStatusLabel.TextColor3 = Color3.fromRGB(248, 113, 113)
if UI.accShieldBadge then UI.accShieldBadge.Text = "AC: OFF" end
end
end
updateACStatusLabel()
table.insert(UI_Elements, {instance = UI.acStatusLabel, key = "ACShieldStatusLabel", updateFunc = updateACStatusLabel})
table.insert(threads, task.spawn(function()
local lastShownCount = -1
while running do
task.wait(1.0)
if lastShownCount ~= ACBlockedCount then
lastShownCount = ACBlockedCount
updateACStatusLabel()
end
end
end))
createButton(sysTab, "ACReapplyBtn", function()
sanitizeAntiCheatConnections()
grantClientPhysicsAuthority()
updateACStatusLabel()
safeNotify("KRESTIK HUB", "Roblox Anti-Cheat Shield \u{43E}\u{431}\u{43D}\u{43E}\u{432}\u{43B}\u{451}\u{43D}!", 2.5)
end)
createFeatureCard(sysTab, "StaffDetectorOn", {
sub = {
{ type = "toggle", key = "StaffAutoLeave" }
}
})
createToggle(sysTab, "AntiAFK")
createFeatureCard(sysTab, "ActiveArrayListOn")
do (function()
local arrayHUD = Instance.new("Frame", gui)
arrayHUD.Name = "KrestikArrayList"
arrayHUD.Size = UDim2.new(0, 210, 0, 240)
arrayHUD.Position = UDim2.new(1, -220, 0, 12)
arrayHUD.BackgroundTransparency = 1
arrayHUD.Visible = false
arrayHUD.ZIndex = 44
local arrText = Instance.new("TextLabel", arrayHUD)
arrText.Size = UDim2.new(1, 0, 1, 0)
arrText.BackgroundTransparency = 1
arrText.Font = Enum.Font.Code
arrText.TextSize = 10
arrText.TextColor3 = Color3.fromRGB(56, 189, 248)
arrText.TextXAlignment = Enum.TextXAlignment.Right
arrText.TextYAlignment = Enum.TextYAlignment.Top
arrText.TextStrokeTransparency = 0.2
arrText.RichText = true
local trackedKeys = {
"SpeedOn", "FlyOn", "NoClipOn", "JumpOn", "AirWalkOn", "BHopOn", "DesyncOn",
"WallClimbOn", "AntiVoidOn", "SwimInAirOn", "NoSlowdownOn", "AimbotOn",
"SilentAimOn", "Triggerbot", "HitboxOn", "AutoParryOn", "RapidFireOn",
"NoRecoilOn", "ReachOn", "VehicleSpeedOn", "VehicleFlyOn", "ESPOn", "NPCESPOn", "NPCAimbotOn",
"FreeCamOn", "WorldVisualsOn", "Fullbright", "TweenTP", "ClickTP",
"OrbitPlayerOn", "AutoCollectOrbs", "AntiFlingOn", "CRCartFlyOn"
}
table.insert(threads, task.spawn(function()
while running do
task.wait(0.35)
arrayHUD.Visible = Config.ActiveArrayListOn
if Config.ActiveArrayListOn then
local activeLines = { "<font color='#FFFFFF'><b>KRESTIK HUB</b></font>" }
for _, k in ipairs(trackedKeys) do
if Config[k] == true then
activeLines[#activeLines + 1] = "\u{2022} " .. langStr(k)
end
end
arrText.Text = table.concat(activeLines, "\n")
end
end
end))
end)() end
do (function()
local checkedStaffUsers = {}
local function checkPlayerIsStaff(player)
if not running or not Config.StaffDetectorOn or not player or SafeRef.isLocalPlayer(player) then return end
if checkedStaffUsers[player.UserId] then return end
task.spawn(function()
local isStaff = false
local reason = ""
if game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId then
checkedStaffUsers[player.UserId] = true
isStaff = true
reason = "\u{421}\u{43E}\u{437}\u{434}\u{430}\u{442}\u{435}\u{43B}\u{44C} \u{438}\u{433}\u{440}\u{44B} (Owner)"
elseif game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
local okRank, rank = pcall(function()
return player:GetRankInGroup(game.CreatorId)
end)
local okRole, role = pcall(function()
return player:GetRoleInGroup(game.CreatorId)
end)
if okRank and okRole then checkedStaffUsers[player.UserId] = true end
local roleLow = okRole and tostring(role):lower() or ""
if (okRank and type(rank) == "number" and rank >= 100)
or roleLow:find("admin") or roleLow:find("mod") or roleLow:find("staff")
or roleLow:find("dev") or roleLow:find("owner") or roleLow:find("creator") or roleLow:find("helper") then
isStaff = true
reason = string.format("%s (Rank %s)", tostring(role or "Staff"), tostring(rank or "?"))
end
end
if isStaff and running and Config.StaffDetectorOn then
safeNotify("\u{26A0} STAFF DETECTOR!", string.format("\u{41D}\u{430} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440} \u{437}\u{430}\u{448}\u{451}\u{43B} %s (%s) \u{2014} %s", player.DisplayName, player.Name, reason), 8)
if Config.StaffAutoLeave then
task.wait(0.6)
LocalPlayer:Kick("[KRESTIK HUB] \u{41E}\u{431}\u{43D}\u{430}\u{440}\u{443}\u{436}\u{435}\u{43D} \u{43C}\u{43E}\u{434}\u{435}\u{440}\u{430}\u{442}\u{43E}\u{440}/\u{430}\u{434}\u{43C}\u{438}\u{43D}: " .. player.Name)
end
end
end)
end
for _, p in ipairs(Svc.Players:GetPlayers()) do
checkPlayerIsStaff(p)
end
table.insert(connections, Svc.Players.PlayerAdded:Connect(checkPlayerIsStaff))
end)() end
do (function()
local bindFrame = Instance.new("Frame", getNextBentoColumn(sysTab))
bindFrame.Size = UDim2.new(1, 0, 0, 36)
bindFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Instance.new("UICorner", bindFrame).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", bindFrame).Color = Color3.fromRGB(36, 42, 54)
local bindLabel = Instance.new("TextLabel", bindFrame)
bindLabel.Size = UDim2.new(0.52, 0, 1, 0)
bindLabel.Position = UDim2.new(0.04, 0, 0, 0)
bindLabel.TextColor3 = Color3.fromRGB(215, 222, 232)
bindLabel.Font = Enum.Font.GothamMedium
bindLabel.TextSize = 9.5
bindLabel.TextXAlignment = Enum.TextXAlignment.Left
bindLabel.TextTruncate = Enum.TextTruncate.AtEnd
bindLabel.BackgroundTransparency = 1
registerText(bindLabel, "MenuBind")
UI.bindBtn = Instance.new("TextButton", bindFrame)
UI.bindBtn.Size = UDim2.new(0, 92, 0, 20)
UI.bindBtn.Position = UDim2.new(0.96, -92, 0.5, -10)
UI.bindBtn.BackgroundColor3 = Config.BGColor
UI.bindBtn.Text = currentBind.Name
UI.bindBtn.TextColor3 = Config.ThemeAccent
UI.bindBtn.Font = Enum.Font.GothamBold
UI.bindBtn.TextSize = 8.5
Instance.new("UICorner", UI.bindBtn).CornerRadius = UDim.new(0, 5)
Instance.new("UIStroke", UI.bindBtn).Color = Config.BorderColor
isConfiguringMenuBind = false
UI.bindBtn.MouseButton1Click:Connect(function()
playClickSound()
isConfiguringMenuBind = true
UI.bindBtn.Text = "..."
end)
table.insert(connections, Svc.UserInputService.InputBegan:Connect(function(input)
if isConfiguringMenuBind then
if input.UserInputType == Enum.UserInputType.Keyboard then
if input.KeyCode == Enum.KeyCode.Escape then
UI.bindBtn.Text = currentBind.Name
isConfiguringMenuBind = false
elseif input.KeyCode ~= Enum.KeyCode.Unknown then
currentBind = input.KeyCode
UI.bindBtn.Text = currentBind.Name
isConfiguringMenuBind = false
end
end
end
end))
end)() end
do (function()
local CONFIG_FILE = "KrestikHub_Config.json"
local EXCLUDED_SAVE_KEYS = {
DERecordActive = true,
TBAutoOrders = true,
CRCartFlyOn = true,
RCAutoPlay = true,
FreeCamOn = true,
ThemeColor = true,
ThemeAccent = true,
BGColor = true,
PanelColor = true,
BorderColor = true
}
local function syncAllVisualControlsFromConfig()
Config.LangLabel = (Config.Language == "EN") and "English" or "\u{420}\u{443}\u{441}\u{441}\u{43A}\u{438}\u{439}"
local internalToDisplayMode = {
["None"] = "None",
["Doors"] = "Doors",
["BloxStrike"] = "BloxStrike",
["MurderMystery2"] = "Murder Mystery 2",
["DrivingEmpire"] = "Driving Empire",
["StealOrDie"] = "Steal or Die",
["EmergencyHamburg"] = "Emergency Hamburg",
["ZachsServiceStation"] = "Zach's Service Station",
["TaxiBoss"] = "Taxi Boss",
["CartRideAroundNothing"] = "Cart Ride Around Nothing",
["Chess"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}",
["RoChess"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}",
["\u{428}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{44B}"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}"
}
local targetDisplayMode = internalToDisplayMode[Config.ActiveGameMode] or Config.ActiveGameModeLabel or "None"
Config.ActiveGameModeLabel = targetDisplayMode
if UI.bindBtn and UI.bindBtn.Parent then
UI.bindBtn.Text = currentBind.Name
end
for k, v in pairs(Config) do
if type(v) == "boolean" then
local card = tabsContainer:FindFirstChild(k, true)
local sw = card and card:FindFirstChild("Switch", true)
local dot = sw and sw:FindFirstChild("Dot")
local sDot = card and card:FindFirstChild("StatusDot", true)
if sw and dot then
local isSub = (dot.Size.X.Offset == 7)
sw.BackgroundColor3 = v and Config.ThemeColor or Color3.fromRGB(38, 42, 52)
if isSub then
dot.Position = v and UDim2.new(1, -10, 0.5, -3.5) or UDim2.new(0, 3, 0.5, -3.5)
else
dot.Position = v and UDim2.new(1, -11, 0.5, -4) or UDim2.new(0, 3, 0.5, -4)
end
end
if sDot then
sDot.BackgroundColor3 = v and Config.ThemeColor or Color3.fromRGB(63, 68, 82)
end
end
end
refreshAllTranslations()
end
local function saveHubConfigToFile()
if not writefile then
safeNotify("KRESTIK HUB", "\u{42D}\u{43A}\u{437}\u{435}\u{43A}\u{443}\u{442}\u{43E}\u{440} \u{43D}\u{435} \u{43F}\u{43E}\u{434}\u{434}\u{435}\u{440}\u{436}\u{438}\u{432}\u{430}\u{435}\u{442} writefile!", 3)
return
end
Config.LangLabel = (Config.Language == "EN") and "English" or "\u{420}\u{443}\u{441}\u{441}\u{43A}\u{438}\u{439}"
local dumpCfg = {}
for k, v in pairs(Config) do
if not EXCLUDED_SAVE_KEYS[k] then
if type(v) == "number" or type(v) == "boolean" or type(v) == "string" then
dumpCfg[k] = v
end
end
end
local payload = {
config = dumpCfg,
binds = ConfigKeyToBindName,
menuBind = currentBind.Name
}
pcall(function()
writefile(CONFIG_FILE, Svc.HttpService:JSONEncode(payload))
end)
safeNotify("KRESTIK HUB", "\u{41A}\u{43E}\u{43D}\u{444}\u{438}\u{433}, \u{44F}\u{437}\u{44B}\u{43A}, \u{440}\u{435}\u{436}\u{438}\u{43C} \u{438} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{43C}\u{435}\u{43D}\u{44E} \u{441}\u{43E}\u{445}\u{440}\u{430}\u{43D}\u{435}\u{43D}\u{44B}!", 3)
end
local function loadHubConfigFromFile(silent)
if not readfile or not isfile then return false end
local okRead, raw = pcall(function()
if isfile(CONFIG_FILE) then
return readfile(CONFIG_FILE)
end
return nil
end)
if not okRead or not raw or raw == "" then
if not silent then
safeNotify("KRESTIK HUB", "\u{424}\u{430}\u{439}\u{43B} \u{43A}\u{43E}\u{43D}\u{444}\u{438}\u{433}\u{430} \u{43F}\u{43E}\u{43A}\u{430} \u{43D}\u{435} \u{43D}\u{430}\u{439}\u{434}\u{435}\u{43D}!", 3)
end
return false
end
local okDec, data = pcall(function()
return Svc.HttpService:JSONDecode(raw)
end)
if not okDec or type(data) ~= "table" then return false end
local savedModeToRestore = nil
if type(data.config) == "table" then
savedModeToRestore = data.config.ActiveGameModeLabel or data.config.ActiveGameMode
for k, v in pairs(data.config) do
if k ~= "ActiveGameMode" and k ~= "ActiveGameModeLabel" and Config[k] ~= nil and not EXCLUDED_SAVE_KEYS[k] then
if type(v) == "number" or type(v) == "boolean" or type(v) == "string" then
Config[k] = v
end
end
end
end
if type(data.menuBind) == "string" and data.menuBind ~= "" then
local okMB, mbCode = pcall(function() return Enum.KeyCode[data.menuBind] end)
if okMB and mbCode and mbCode ~= Enum.KeyCode.Unknown then
currentBind = mbCode
end
end
if savedModeToRestore then
local internalToDisplayMode = {
["None"] = "None",
["Doors"] = "Doors",
["BloxStrike"] = "BloxStrike",
["MurderMystery2"] = "Murder Mystery 2",
["DrivingEmpire"] = "Driving Empire",
["StealOrDie"] = "Steal or Die",
["EmergencyHamburg"] = "Emergency Hamburg",
["ZachsServiceStation"] = "Zach's Service Station",
["TaxiBoss"] = "Taxi Boss",
["CartRideAroundNothing"] = "Cart Ride Around Nothing",
["Chess"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}",
["RoChess"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}",
["\u{428}\u{430}\u{445}\u{43C}\u{430}\u{442}\u{44B}"] = "\u{428}\u{410}\u{425}\u{41C}\u{410}\u{422}\u{42B}"
}
local displayMode = internalToDisplayMode[savedModeToRestore] or savedModeToRestore
if displayMode ~= Config.ActiveGameModeLabel then
Config.ActiveGameModeLabel = displayMode
setGameMode(displayMode)
if type(data.config) == "table" then
for k, v in pairs(data.config) do
if k ~= "ActiveGameMode" and k ~= "ActiveGameModeLabel" and Config[k] ~= nil and not EXCLUDED_SAVE_KEYS[k] then
if type(v) == "number" or type(v) == "boolean" or type(v) == "string" then
Config[k] = v
end
end
end
end
end
end
if type(data.binds) == "table" then
table.clear(FeatureBinds)
table.clear(ConfigKeyToBindName)
for cfgKey, keyName in pairs(data.binds) do
local okCode, code = pcall(function() return Enum.KeyCode[keyName] end)
if okCode and code and code ~= Enum.KeyCode.Unknown then
ConfigKeyToBindName[cfgKey] = keyName
FeatureBinds[code] = {
type = (type(Config[cfgKey]) == "boolean") and "toggle" or "button",
configKey = cfgKey,
callback = FeatureCallbacks[cfgKey]
}
end
end
end
syncAllVisualControlsFromConfig()
if not silent then
safeNotify("KRESTIK HUB", "\u{41A}\u{43E}\u{43D}\u{444}\u{438}\u{433}, \u{44F}\u{437}\u{44B}\u{43A}, \u{440}\u{435}\u{436}\u{438}\u{43C} \u{438} \u{43A}\u{43B}\u{430}\u{432}\u{438}\u{448}\u{430} \u{43C}\u{435}\u{43D}\u{44E} \u{437}\u{430}\u{433}\u{440}\u{443}\u{436}\u{435}\u{43D}\u{44B}!", 3)
end
return true
end
createButton(sysTab, "SaveConfigBtn", saveHubConfigToFile)
createButton(sysTab, "LoadConfigBtn", function()
loadHubConfigFromFile(false)
end)
createButton(sysTab, "ResetConfigBtn", function()
for k, defVal in pairs(DefaultConfig) do
if k ~= "ActiveGameMode" and k ~= "ActiveGameModeLabel" then
Config[k] = defVal
end
end
currentBind = Enum.KeyCode.RightShift
table.clear(FeatureBinds)
table.clear(ConfigKeyToBindName)
Config.ActiveGameModeLabel = "None"
setGameMode("None")
restoreOriginalCollisions()
if destroyAirWalkPlatform then destroyAirWalkPlatform() end
if restoreAllExpandedHitboxes then restoreAllExpandedHitboxes() end
if SafeRef.restoreReachHandles then SafeRef.restoreReachHandles() end
if SafeRef.restoreAntiFlingCollisions then SafeRef.restoreAntiFlingCollisions() end
if SafeRef.restoreDeletedParts then SafeRef.restoreDeletedParts() end
if SafeRef.clearNPCVisuals then SafeRef.clearNPCVisuals() end
if toggleFreeCamState then toggleFreeCamState(false) end
pcall(function()
Svc.Lighting.Brightness = OriginalLighting.Brightness
Svc.Lighting.ClockTime = OriginalLighting.ClockTime
Svc.Lighting.FogEnd = OriginalLighting.FogEnd
Svc.Lighting.GlobalShadows = OriginalLighting.GlobalShadows
Svc.Lighting.Ambient = OriginalLighting.Ambient
Svc.Workspace.Gravity = OriginalLighting.Gravity or 196.2
if Svc.Workspace.CurrentCamera then Svc.Workspace.CurrentCamera.FieldOfView = 70 end
if LocalPlayer then
LocalPlayer.CameraMode = OriginalLighting.CameraMode
LocalPlayer.CameraMaxZoomDistance = OriginalLighting.CameraMaxZoomDistance
end
for seat, orig in pairs(OriginalSeatStats) do
if seat and seat.Parent and seat:IsA("VehicleSeat") then
seat.MaxSpeed = orig.MaxSpeed
seat.Torque = orig.Torque
end
end
table.clear(OriginalSeatStats)
end)
syncAllVisualControlsFromConfig()
pcall(function()
if delfile and isfile and isfile(CONFIG_FILE) then
delfile(CONFIG_FILE)
end
end)
safeNotify("KRESTIK HUB", (Config.Language == "EN") and "Config reset to defaults!" or "\u{41A}\u{43E}\u{43D}\u{444}\u{438}\u{433} \u{441}\u{431}\u{440}\u{43E}\u{448}\u{435}\u{43D} \u{43F}\u{43E} \u{443}\u{43C}\u{43E}\u{43B}\u{447}\u{430}\u{43D}\u{438}\u{44E}!", 3)
end)
task.defer(function()
loadHubConfigFromFile(true)
end)
end)() end
createButton(sysTab, "FpsBoost", function()
task.spawn(function()
pcall(function()
Svc.Lighting.GlobalShadows = false
Svc.Lighting.FogEnd = 9e9
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
local descendants = Svc.Workspace:GetDescendants()
for i = 1, #descendants do
local obj = descendants[i]
if not isStealthInstance(obj) then
if obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
local skipDestroy = false
if (obj:IsA("Texture") or obj:IsA("Decal")) and obj.Parent then
local pl = utf8Lower(obj.Parent.Name)
if Config.ActiveGameMode == "Chess" or pl:find("chess", 1, true) or pl:find("board", 1, true) or pl:find("piece", 1, true) or pl:find("tile", 1, true) then
skipDestroy = true
end
end
if not skipDestroy then pcall(function() obj:Destroy() end) end
elseif obj:IsA("BasePart") then
obj.Material = Enum.Material.SmoothPlastic
obj.CastShadow = false
end
end
if i % 500 == 0 then task.wait() end
end
safeNotify("KRESTIK HUB", "Ultra FPS Boost \u{43F}\u{440}\u{438}\u{43C}\u{435}\u{43D}\u{451}\u{43D}!", 3)
end)
end)
createButton(sysTab, "Discord", function()
if type(setclipboard) == "function" then
pcall(setclipboard, "https://discord.gg/krestikhub")
safeNotify("KRESTIK HUB", "\u{421}\u{441}\u{44B}\u{43B}\u{43A}\u{430} Discord \u{441}\u{43A}\u{43E}\u{43F}\u{438}\u{440}\u{43E}\u{432}\u{430}\u{43D}\u{430} \u{432} \u{431}\u{443}\u{444}\u{435}\u{440}!", 2.5)
else
safeNotify("KRESTIK HUB", "Discord: https://discord.gg/krestikhub", 4)
end
end)
local killBtn = Instance.new("TextButton", getNextBentoColumn(sysTab))
killBtn.Size = UDim2.new(1, 0, 0, 36)
killBtn.BackgroundColor3 = Color3.fromRGB(45, 22, 26)
killBtn.TextColor3 = Color3.fromRGB(248, 113, 113)
killBtn.Font = Enum.Font.GothamBold
killBtn.TextSize = 10
Instance.new("UICorner", killBtn).CornerRadius = UDim.new(0, 8)
local killStroke = Instance.new("UIStroke", killBtn)
killStroke.Color = Color3.fromRGB(110, 32, 38)
registerText(killBtn, "Unload")
killBtn.MouseEnter:Connect(function()
killBtn.BackgroundColor3 = Color3.fromRGB(65, 26, 32)
end)
killBtn.MouseLeave:Connect(function()
killBtn.BackgroundColor3 = Color3.fromRGB(45, 22, 26)
end)
local function unloadHubCleanly()
running = false
if SafeRef.hookCtx then
SafeRef.hookCtx.active = false
end
SafeRef.silentTargetPart = nil
SafeRef.silentTargetPlayer = nil
if SafeRef.clearFastCharCache then
SafeRef.clearFastCharCache()
end
if _G._KrestikUnbindAimbot then
_G._KrestikUnbindAimbot()
end
if SafeRef.unbindNPCAimbot then
SafeRef.unbindNPCAimbot()
end
_M.disconnectStealListener()
for _, conn in ipairs(connections) do
pcall(function() conn:Disconnect() end)
end
pcall(function()
stopSpectatingPlayer()
restoreOriginalCollisions()
if destroyAirWalkPlatform then destroyAirWalkPlatform() end
if restoreAllExpandedHitboxes then restoreAllExpandedHitboxes() end
if SafeRef.restoreReachHandles then SafeRef.restoreReachHandles() end
if SafeRef.restoreAntiFlingCollisions then SafeRef.restoreAntiFlingCollisions() end
if SafeRef.restoreDeletedParts then SafeRef.restoreDeletedParts() end
if SafeRef.clearNPCVisuals then SafeRef.clearNPCVisuals() end
if toggleFreeCamState and Config.FreeCamOn then toggleFreeCamState(false) end
_M.clearAllStealVisuals()
_M.disconnectEHListener()
_M.clearAllEHVisuals()
_M.disconnectDoorsListener()
_M.clearAllDoorsVisuals()
_M.clearAllBSVisuals()
_M.clearAllMM2Visuals()
_M.disconnectZSSListener()
_M.clearAllZSSVisuals()
_M.disconnectDEListener()
_M.clearAllDEVisuals()
TaxiBossMod.disconnectListener()
TaxiBossMod.clearAllVisuals()
TaxiBossMod.stopAutoOrders()
CartRideMod.cleanup()
ChessMod.cleanup()
_M.DEActiveRunToken = _M.DEActiveRunToken + 1
_M.setVehicleFlightNoClip(nil, false)
for p, _ in pairs(PlayerESPRegistry) do
destroyPlayerESP(p)
end
for seat, orig in pairs(OriginalSeatStats) do
if seat and seat.Parent and seat:IsA("VehicleSeat") then
seat.MaxSpeed = orig.MaxSpeed
seat.Torque = orig.Torque
end
end
Svc.Lighting.Brightness = OriginalLighting.Brightness
Svc.Lighting.ClockTime = OriginalLighting.ClockTime
Svc.Lighting.FogEnd = OriginalLighting.FogEnd
Svc.Lighting.GlobalShadows = OriginalLighting.GlobalShadows
Svc.Lighting.Ambient = OriginalLighting.Ambient
end)
pcall(function()
EspContainer:Destroy()
end)
if _EspFallbackSG then
pcall(function() _EspFallbackSG:Destroy() end)
_EspFallbackSG = nil
end
Svc.Workspace.Gravity = OriginalLighting.Gravity or 196.2
if Svc.Workspace.CurrentCamera then
Svc.Workspace.CurrentCamera.FieldOfView = 70
end
if LocalPlayer then
pcall(function()
LocalPlayer.CameraMode = OriginalLighting.CameraMode
LocalPlayer.CameraMaxZoomDistance = OriginalLighting.CameraMaxZoomDistance
end)
end
_G._KrestikGetSilentTarget = nil
_G._KrestikUnbindAimbot = nil
pcall(function() gui:Destroy() end)
end
pcall(function()
local env = (getgenv and getgenv()) or _G
if env then
env._KrestikHubCleanup = unloadHubCleanly
end
end)
killBtn.MouseButton1Click:Connect(function()
playClickSound()
unloadHubCleanly()
end)
activateTabByName("Movement")
refreshAllTranslations()
table.insert(connections, LocalPlayer.Idled:Connect(function()
if Config.AntiAFK and running then
pcall(function()
local cam = Svc.Workspace.CurrentCamera
if cam then
local virtualUser = game:GetService("VirtualUser")
virtualUser:Button2Down(Vector2.new(0, 0), cam.CFrame)
task.wait(0.2)
virtualUser:Button2Up(Vector2.new(0, 0), cam.CFrame)
end
end)
end
end))
pcall(function()
safeNotify("KRESTIK HUB", "Velocity Edition loaded (" .. tostring(SafeRef.executorName) .. ").\nHooks: " .. (SafeRef.hooksInstalled and "ACTIVE" or "FALLBACK") .. " \u{2022} Right Shift = GUI", 5)
end)