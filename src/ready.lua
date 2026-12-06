function mod.dump(o, depth, max_depth)
    max_depth = max_depth or 4
    depth = depth or 0
    if depth == max_depth then
        return tostring(o)
    end
    if type(o) == 'table' then
        local s = "\n" .. string.rep("\t", depth) .. '{\n'
        for k,v in pairs(o) do
            if type(k) == 'number' then k = '['..k..']' end
            s = s .. string.rep("\t",(depth+1)) .. k .. ' = ' .. mod.dump(v, depth + 1, max_depth) .. ',\n'
        end
        return s .. string.rep("\t", depth) .. '}'
    elseif type(o) == "string" then
        return "\"" .. o .. "\""
    else
        return tostring(o)
    end
end

mod.SprintBoons = {
    "HestiaSprintBoon",
    "AresSprintBoon",
    "ApolloSprintBoon",
    "ZeusSprintBoon",
    "HeraSprintBoon",
    "DemeterSprintBoon",
    "PoseidonSprintBoon",
    "AphroditeSprintBoon",
    "HephaestusSprintBoon",
    -- MelinoeCallsForAid
    "NemesisApolloSprintBoon",
}

game.OverwriteTableKeys( game.ProjectileData, {
    BlinkTrailProjectileHeraOmega =
    {
        InheritFrom = { "HeraColorProjectile" },
    },
    BlinkTrailZeusSpark =
    {
        InheritFrom = { "ZeusColorProjectile" },
        SelfMultiplier = 0,
    },
    PoseidonBlinkWave =
    {
        InheritFrom = { "PoseidonColorProjectile" },
    },
    HephMineBlast =
    {
        InheritFrom = { "HephaestusColorProjectile" }
    },
    BlinkTrailProjectileHestia =
    {
        InheritFrom = { "HestiaColorProjectile" },
        CanIgnite = true,
    },
    BlinkTrailProjectileFireHestia =
    {
        InheritFrom = { "HestiaColorProjectile" },
        CanIgnite = true,
    },
    BlinkTrailProjectileAres =
    {
        InheritFrom = { "AresColorProjectile" }
    },
    BlinkTrailProjectileApollo =
    {
        InheritFrom = { "NoSlowFrameProjectile", "NoShakeProjectile", "NoShakeEffect" },
		CancelArmorSpark = true,
		CancelArmorUnitShake = true,
		CancelUnitShake = true,
		CancelHitSpark = true,
		CancelUnitHitFlash = true,
		CancelVulnerabilitySpark = true,
        IgnoreAllModifiers = true,
        CancelRumble = true,
        SkipDamageText = true,
        BlockCrit = true,
        BlockDoubleDamage = true,
        BlockDamageFloor = true,
        IgnoreIndestructibleHitPresentation = true,
        IgnoreDamageShare = true,
    },
    BlinkTrailDemeterProjectile =
    {
        InheritFrom = { "NoSlowFrameProjectile", "DemeterColorProjectile" },
		CancelArmorSpark = true,
		CancelHitSpark = true,
		CancelUnitHitFlash = true,
		CancelVulnerabilitySpark = true,
    },
    BlinkTrailDemeterProjectileTracking =
    {
        InheritFrom = { "BlinkTrailDemeterProjectile" },
        OnDeathFunctionName = _PLUGIN.guid .. "." .. "CrystalBeamCleanup"
    },
    BlinkTrailProjectileAphrodite =
    {
        InheritFrom = { "AphroditeColorProjectile" },
    },
})

game.ConcatTableValues(game.WeaponSets.OlympianProjectileNames,{
    "BlinkTrailProjectileHeraOmega",
    "BlinkTrailZeusSpark",
    "PoseidonBlinkWave",
    "HephMineBlast",
    "BlinkTrailProjectileHestia",
    "BlinkTrailProjectileFireHestia",
    "BlinkTrailProjectileAres",
    "BlinkTrailDemeterProjectile",
    "BlinkTrailDemeterProjectileTracking",
    "BlinkTrailProjectileAphrodite",
})

game.ConcatTableValues(game.WeaponSets.SprintProjectileNames,{
    "BlinkTrailProjectileHeraOmega",
    "BlinkTrailZeusSpark",
    "PoseidonBlinkWave",
    "HephMineBlast",
    "BlinkTrailProjectileHestia",
    "BlinkTrailProjectileFireHestia",
    "BlinkTrailProjectileAres",
    "BlinkTrailDemeterProjectile",
    "BlinkTrailDemeterProjectileTracking",
    "BlinkTrailProjectileAphrodite",
})

game.OverwriteTableKeys( game.ScreenData.RunClear.DamageSourceMap, {
    BlinkTrailProjectileHeraOmega = gods.GetInternalBoonName("HeraBlinkTrailBoon"),
    BlinkTrailZeusSpark = "ChainLightning_Name",
    PoseidonBlinkWave = gods.GetInternalBoonName("PoseidonBlinkTrailBoon"),
    HephMineBlast = gods.GetInternalBoonName("HephaestusBlinkTrailBoon"),
    BlinkTrailProjectileHestia = gods.GetInternalBoonName("HestiaBlinkTrailBoon"),
    BlinkTrailProjectileFireHestia = "Flame Blink Lava",
    BlinkTrailProjectileAres = gods.GetInternalBoonName("AresBlinkTrailBoon"),
    BlinkTrailDemeterProjectile = gods.GetInternalBoonName("DemeterBlinkTrailBoon"),
    BlinkTrailDemeterProjectileTracking = gods.GetInternalBoonName("DemeterBlinkTrailBoon"),
    BlinkTrailProjectileAphrodite = gods.GetInternalBoonName("AphroditeBlinkTrailBoon"),
    BlinkTrailProjectileApollo = gods.GetInternalBoonName("ApolloBlinkTrailBoon"),
})

local hephObstacle =
{
    DummyHephMineObs = {
        InheritFrom = { "BaseDestructible" },
        OnHitFunctionName = _PLUGIN.guid .. "." .. "ExplodeMineOnHit",
        OnHitFunctionArgs = {
            InvalidProjectiles = {
                "HestiaSprintPuddle",
                "DemeterSprintStorm",
                "PoseidonSprintBlast",
            }
        },
        MoneyDropOnDeath =
		{
			Chance = 0,
			IgnoreRoomMoneyStore = true,
		},
    }
}

game.OverwriteTableKeys( game.ObstacleData, hephObstacle)
hephObstacle = game.ObstacleData["DummyHephMineObs"]
hephObstacle.Name = "DummyHephMineObs"
game.ProcessDataInheritance( hephObstacle, game.ObstacleData )

modutil.mod.Path.Wrap("SetupMap", function (base,...)
    game.LoadPackages({Name = _PLUGIN.guid .. _PLUGIN.guid})
    base(...)
end)

modutil.mod.Path.Wrap("StartBlinkTrailPresentation",function (base, ...)
    local isBlinkFired = false
    if not game.MapState.BabyPolymorph then
        for _, data in pairs( game.GetHeroTraitValues( _PLUGIN.guid .. "OnSprintAction")) do
            -- print(data.FunctionName, data.FunctionArgs.DamageMultiplier)
            game.CallFunctionName( data.FunctionName, data.FunctionArgs )
            isBlinkFired = true
            break
        end
    end
    if not isBlinkFired then
        base(...)
    end
end)

function mod.CheckNoExistingBlinkBoons( source, args )
    local blinktrait = game.HasHeroTraitValue(_PLUGIN.guid .. "OnSprintAction")
    if blinktrait ~= nil and blinktrait.Name ~= source.Name then
        return false
    end
    return true
end

if modutil.mod.Path.Get("TraitData.ReboundingSparkBoon.AddOutgoingDamageModifiers") then
    game.TraitData.ReboundingSparkBoon.AddOutgoingDamageModifiersArray = {game.TraitData.ReboundingSparkBoon.AddOutgoingDamageModifiers}
    game.TraitData.ReboundingSparkBoon.AddOutgoingDamageModifiers = nil
    table.insert(game.TraitData.ReboundingSparkBoon.AddOutgoingDamageModifiersArray, {
        ProjectileName = "BlinkTrailZeusSpark",
        JumpMultiplier = 0.15,
    })
end