// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_387F( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2._id_7584 = undefined;

    if ( isdefined( self ) && _func_296( self.origin ) && !isdefined( var_1 ) )
        var_2._id_7584 = self.origin;
    else if ( isdefined( var_1 ) )
        var_2._id_7584 = var_1;
    else
    {

    }

    switch ( var_0 )
    {
        case "exp_dirt":
            var_2._id_90EC = 1;
            var_2._id_34C4 = "exp_generic_explo_sub_kick";
            var_2._id_34C5 = 1000;
            var_2._id_391F = 40;
            var_2._id_3922 = "exp_generic_explo_tail";
            var_2._id_8ACC = 1800;
            var_2._id_391E = "exp_debris_mixed";
            var_2._id_487F = "exp_grnd_zero_rock_tear";
            var_2._id_4880 = 500;
            break;
        case "exp_fireball":
            var_2._id_90EC = 1;
            var_2._id_34C4 = "exp_generic_explo_sub_kick";
            var_2._id_34C5 = 1000;
            var_2._id_3922 = "exp_generic_explo_tail";
            var_2._id_8ACC = 1000;
            var_2._id_391E = "exp_fireball";
            var_2._id_487F = "exp_ground_zero";
            var_2._id_4880 = 500;
            break;
        default:
            var_2._id_90EC = 1;
            var_2._id_34C4 = "exp_generic_explo_sub_kick";
            var_2._id_34C5 = 1000;
            var_2._id_391F = 40;
            var_2._id_3922 = "exp_generic_explo_tail";
            var_2._id_8ACC = 1800;
            var_2._id_391E = "exp_debris_mixed";
            var_2._id_487F = "exp_grnd_zero_rock_tear";
            var_2._id_4880 = 500;
            break;
    }

    return var_2;
}

_id_387B()
{
    var_0 = [];
    var_0["asphalt"] = "exp_system_debris_asphalt";
    var_0["asphalt_debris"] = "exp_system_debris_asphalt";
    var_0["asphalt_wet"] = "exp_system_debris_asphalt";
    var_0["bark"] = "exp_system_debris_bark";
    var_0["brick_dark"] = "exp_system_debris_brick";
    var_0["brick_light"] = "exp_system_debris_brick";
    var_0["brick_red"] = "exp_system_debris_brick";
    var_0["carpet"] = "exp_system_debris_misc";
    var_0["ceramic"] = "exp_system_debris_misc";
    var_0["cloth"] = "exp_system_debris_misc";
    var_0["cushion"] = "exp_system_debris_misc";
    var_0["glass"] = "exp_system_debris_misc";
    var_0["ice"] = "exp_system_debris_misc";
    var_0["paper"] = "exp_system_debris_misc";
    var_0["rubber"] = "exp_system_debris_misc";
    var_0["concrete"] = "exp_system_debris_concrete";
    var_0["concrete_debris"] = "exp_system_debris_concrete";
    var_0["concrete_wet"] = "exp_system_debris_concrete";
    var_0["gravel"] = "exp_system_debris_gravel";
    var_0["dirt"] = "exp_system_debris_dirt";
    var_0["flesh"] = "exp_system_debris_dirt";
    var_0["foliage_debris"] = "exp_system_debris_dirt";
    var_0["foliage_leaves"] = "exp_system_debris_dirt";
    var_0["foliage_vegetation"] = "exp_system_debris_dirt";
    var_0["fruit"] = "exp_system_debris_dirt";
    var_0["grass"] = "exp_system_debris_dirt";
    var_0["grass_tall"] = "exp_system_debris_dirt";
    var_0["metal_debris"] = "exp_system_debris_metal";
    var_0["metal_grate"] = "exp_system_debris_metal";
    var_0["metal_hollow"] = "exp_system_debris_metal";
    var_0["metal_solid"] = "exp_system_debris_metal";
    var_0["metal_thin"] = "exp_system_debris_metal";
    var_0["metal_vehicle"] = "exp_system_debris_metal";
    var_0["metal_wet"] = "exp_system_debris_metal";
    var_0["paintedmetal"] = "exp_system_debris_metal";
    var_0["mud_dry"] = "exp_system_debris_mud";
    var_0["mud_wet"] = "exp_system_debris_mud";
    var_0["plaster"] = "exp_system_debris_plastic";
    var_0["plastic_hollow"] = "exp_system_debris_plastic";
    var_0["plastic_solid"] = "exp_system_debris_plastic";
    var_0["plastic_tarp"] = "exp_system_debris_plastic";
    var_0["riotshield"] = "exp_system_debris_plastic";
    var_0["rock"] = "exp_system_debris_rock";
    var_0["rock_debris"] = "exp_system_debris_rock";
    var_0["rock_wet"] = "exp_system_debris_rock";
    var_0["sand_dry"] = "exp_system_debris_sand";
    var_0["sand_wet"] = "exp_system_debris_sand";
    var_0["slush"] = "exp_system_debris_snow";
    var_0["snow"] = "exp_system_debris_snow";
    var_0["water_ankle"] = "exp_system_debris_water";
    var_0["water_knee"] = "exp_system_debris_water";
    var_0["water_waist"] = "exp_system_debris_water";
    var_0["wood_debris"] = "exp_system_debris_wood";
    var_0["wood_hollow"] = "exp_system_debris_wood";
    var_0["wood_solid"] = "exp_system_debris_wood";
    var_0["wood_wet"] = "exp_system_debris_wood";
    return var_0;
}

_id_3880( var_0 )
{
    return level._id_071D._id_380A._id_2ABB[var_0];
}
