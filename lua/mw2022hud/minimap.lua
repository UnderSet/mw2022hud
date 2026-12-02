local radar = GMinimap and GMinimap.CreateRadar() or nil
local ply = LocalPlayer() or nil
local rotation = Angle(0, 0, 0) -- gets used in Minimap.Draw()

MW2022HUD.Minimap = {}

MW2022HUD.Minimap.Draw = function()
    if !GMinimap or !MW2022HUD.EnableMinimap:GetBool() then return end

    rotation.yaw = ply:EyeAngles().y
    
    radar.origin = ply:GetPos()
    radar.rotation = MW2022HUD.EnableMinimapRotation:GetBool() and rotation or angle_zero
    -- radar:SetOrigin(ply:GetPos())
    -- radar:SetRatio(10)
    -- radar:SetDimensions(20,20,200,200)
    -- radar:UpdateLayout()
    radar:Draw()
    GMinimap:DrawBlips(radar)
end

MW2022HUD.Minimap.UpdateLayout = function()
    if !radar then return end

    radar.ratio = 8
    radar:SetDimensions(MW2022HUD.LeftMargin + 26 * MW2022HUD.Scale, MW2022HUD.TopMargin + 22 * MW2022HUD.Scale,
    218 * MW2022HUD.Scale, 218 * MW2022HUD.Scale)
    radar:SetHeights(GMinimap.World:GetHeights())
    radar:UpdateLayout()
end

hook.Add("InitPostEntity", "MW2022MapInit", function()
    ply = LocalPlayer()

    if !radar then return end
    radar:SetHeights(GMinimap.World:GetHeights())
    radar:UpdateLayout()
end)

MW2022HUD.Minimap.UpdateLayout()

if radar then
    MW2022HUD.MsgC(Color(191,191,191), "Module loaded: Minimap\n")
else
    MW2022HUD.MsgC(Color(255,0,0), "Module failed to initialize: Minimap\n")
    MW2022HUD.MsgC(Color(255,191,0), "    [!] GMinimap is not installed\n")
end