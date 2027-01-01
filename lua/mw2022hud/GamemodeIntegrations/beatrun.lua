local isinfection = GetGlobalBool("GM_INFECTION")
local isdatatheft = GetGlobalBool("GM_DATATHEFT")
local isdeathmatch = GetGlobalBool("GM_DEATHMATCH")
local enemylead = nil

local function playersort(a, b)
	if isdatatheft then
		local ascore = a:GetNW2Int("DataBanked", 0)
		local bscore = b:GetNW2Int("DataBanked", 0)
		return ascore > bscore
	elseif isdeathmatch then
		local ascore = a:GetNW2Int("DeathmatchKills", 0)
		local bscore = b:GetNW2Int("DeathmatchKills", 0)
		return ascore > bscore
	else
		local ascore = a:GetNW2Int("DataBanked", 0)
		local bscore = b:GetNW2Int("DataBanked", 0)
		return ascore < bscore
	end
end

local AllyColor = Color(21, 182, 207)
local EnemyColor = Color(162,24,0)

local function scoreSetupInfection()
	local ply = LocalPlayer()

	isinfection = GetGlobalBool("GM_INFECTION")

	-- ...don't ask me but the way beatrun is designed, the server DOES NOT send an "infection ended" net event or smth
	-- this is the best I can think of and I am fucking sorry
	if !isinfection and CurTime() > Infection_StartTime then
		MW2022HUD.Score.SetActiveSource(false)
		MW2022HUD.Score.SetGamemodeNameOverride(false)
		return
	end

    local enemyscore = 0

    local allply = allply or player.GetAll()

	if isinfection then
		for k, v in ipairs(allply) do
			if IsValid(v) and v:GetNW2Bool("Infected") then
				enemyscore = enemyscore + 1
			end
		end
	end

	local InfectionEndTime = enemyscore < #allply and Infection_EndTime or CurTime()

	local FFAPos = false
	local FFAEnemyLead = ""
    local MaxScore = #allply
	local AllyScore = #allply - enemyscore
    local EnemyScore = enemyscore
	local RemainingTime = InfectionEnded and -1 or math.Round(math.max(InfectionEndTime - CurTime(), 0))
	if CurTime() < Infection_StartTime then
		RemainingTime = math.Round(Infection_StartTime - CurTime())
	end

	if ply:GetNW2Bool("Infected") then
		AllyScore, EnemyScore = EnemyScore, AllyScore
	end

	return MaxScore, AllyScore, EnemyScore, RemainingTime, FFAPos, FFAEnemyLead
end

local function playerStateDraw(x, y)
	local isInfected = LocalPlayer():GetNW2Bool("Infected") 
	
	local text = isInfected and "INFECTED" or "SURVIVOR"

	surface.SetFont("MW2022GamemodeTime")
	local textw,_ = surface.GetTextSize(text)

	surface.SetDrawColor(isInfected and EnemyColor or AllyColor)
	surface.DrawRect(x,y,textw + 8 * MW2022HUD.Scale,23 * MW2022HUD.Scale)
	draw.DrawText(text, "MW2022GamemodeTime", x + 3 * MW2022HUD.Scale, y, color_white, TEXT_ALIGN_LEFT)
end

local infectionStartReceiver = net.Receivers.infection_start
local infectionEndReceiver = net.Receivers.infection_end

net.Receive("Infection_Start", function(len, ply)
	infectionStartReceiver(len, ply)
	InfectionEnded = false
	MW2022HUD.Score.SetActiveSource("beatrun-infection")
	MW2022HUD.Score.SetGamemodeNameOverride("Beatrun: Infection")
end)
net.Receive("Infection_End", function(len, ply)
	infectionEndReceiver(len, ply)
	InfectionEnded = true
end)

MW2022HUD.Score.AddSource("beatrun-infection", false, scoreSetup, playerStateDraw)

MW2022HUD.MsgC(Color(191,191,191), "Score source set up: Beatrun (Infection)\n")

-- snippet used while testing sorting, ignore
-- for _, p in ipairs(player.GetAll()) do
-- 	if !IsValid(p) then continue end

-- 	p:SetNW2Int("DeathmatchKills", math.Rand(0, 32))
-- end