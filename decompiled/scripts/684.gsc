// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    common_scripts\utility::flag_init( "flag_in_difficult_terrain" );
    _id_89D2();
    _id_87D4();
}

_id_87A8()
{
    level._id_9142["default_terrain_setting"] = maps\camera_proc_code::_id_095C( level.player.origin, 3, 0, 2.5, 3, 0.3, 0.3, 0, 0.6, 1.0, 1.0 );
    level._id_9142["camstyle_foliage"] = maps\camera_proc_code::_id_095C( level.player.origin, 3, 7, 5, 3, 0.7, 0.3, 0, 0.5, 1, 0.7, 0, 3.0, 1, 0.75, 0, 0.7 );
    level._id_9142["camstyle_water"] = maps\camera_proc_code::_id_095C( level.player.origin, 7, 7, 3, 3, 0.3, 0.3, 0, 0.5, 0.5, 0.7, 0, 1.5, 0.5, 0.75, 0, 0.7 );
    level._id_9142["camstyle_mud"] = maps\camera_proc_code::_id_095C( level.player.origin, 0.3, 0.3, 0.3, 8, 0.2, 3, 0, 1.5, 1.25, 0.0, 0, 0.5, 1.0, 0.75, 0, 0.9 );
    level._id_9142["camstyle_snow"] = maps\camera_proc_code::_id_095C( level.player.origin, 15, 10, 5, 3, 0.3, 0.3, 0, 0.5, 0.5, 0.7, 0, 1.5, 0.5, 0.75, 0, 0.7 );
}

_id_7645()
{
    level._effect["fx_foilage"] = loadfx( "vfx/systems_pod/difficult_terrain_foliage" );
    level._effect["fx_water"] = loadfx( "vfx/systems_pod/difficult_terrain_water" );
    level._effect["fx_mud"] = loadfx( "vfx/systems_pod/difficult_terrain_mud" );
    level._effect["fx_snow"] = loadfx( "vfx/systems_pod/difficult_terrain_water" );
}

_id_89D2()
{
    _id_87A8();
    _id_7645();

    if ( !isdefined( level._id_2F03 ) )
    {
        _id_846D( "water", 0.8, level._id_9142["camstyle_water"], "fx_water", "va_terrain_walk_f", "va_terrain_walk_f" );
        _id_846D( "mud", 0.75, level._id_9142["camstyle_mud"], "fx_mud", "va_terrain_walk_f", "va_terrain_walk_f" );
        _id_846D( "foliage", 0.45, level._id_9142["camstyle_foliage"], "fx_foilage", "va_terrain_walk_f", "va_terrain_walk_f" );
        _id_846D( "snow", 0.6, level._id_9142["camstyle_snow"], "fx_snow", "va_terrain_walk_f", "va_terrain_walk_f" );
    }
}

_id_4145()
{
    return level._id_9142["default_terrain_setting"];
}

_id_846D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2 ) )
        var_2 = _id_4145();

    level._id_2F03[var_0]["speed"] = var_1;
    level._id_2F03[var_0]["terrain_settings"] = var_2;
    level._id_2F03[var_0]["vfx"] = var_3;
    level._id_2F03[var_0]["animation"] = var_4;
    level._id_2F03[var_0]["sprint_animation"] = var_5;
}

_id_87D4()
{
    var_0 = getarraykeys( level._id_2F03 );
    level.player._id_0BC9 = [];

    foreach ( var_2 in var_0 )
    {
        var_3 = "trigger_multiple_difficultterrain_" + var_2;
        var_4 = getentarray( var_3, "classname" );
        level.player._id_0BC9[var_2] = var_4;

        foreach ( var_6 in var_4 )
            var_6 thread _id_2F02( var_2 );
    }
}

_id_55A0( var_0 )
{
    var_1 = 0;

    foreach ( var_3 in var_0 )
    {
        foreach ( var_5 in var_3 )
        {
            if ( self istouching( var_5 ) )
            {
                var_1 = 1;
                break;
            }
        }
    }

    return var_1;
}

_id_2F02( var_0 )
{
    self notify( "enable_difficult_terrain" );
    self endon( "enable_difficult_terrain" );
    self endon( "death" );
    level.player endon( "death" );
    var_1 = 0;
    var_2 = 0;
    level.player._id_76CA = "-1";
    level.player._id_A63A = 0;
    var_3 = level._id_2F03[var_0];
    self waittill( "trigger" );

    for (;;)
    {
        var_4 = level.player istouching( self );
        level.player._id_931A = level.player maps\camera_proc_code::_id_4131( level.player._id_76CA );
        var_5 = level.player _meth_83B8();

        if ( var_1 != var_4 )
        {
            if ( var_4 )
            {
                common_scripts\utility::flag_set( "flag_in_difficult_terrain" );
                level.player thread _id_3618( var_3["speed"] );
                _id_0363::_id_8D74( "aud_difficult_terrain_handler", var_0 );
            }
            else if ( !level.player _id_55A0( level.player._id_0BC9 ) )
            {
                common_scripts\utility::_id_3C7B( "flag_in_difficult_terrain" );
                level.player thread _id_2F31();
                _id_23CC( var_3["animation"], var_3["sprint_animation"] );
                _id_0363::_id_8D74( "aud_difficult_terrain_exit", var_0 );
            }

            var_1 = var_4;
        }

        if ( var_4 )
        {
            if ( _id_55BE() )
            {
                if ( level.player._id_A63A == 0 )
                {
                    setdvar( "camera_procs", "0" );
                    thread _id_A63B( var_3["terrain_settings"], var_3["animation"], var_3["sprint_animation"] );

                    if ( isdefined( var_3["vfx"] ) )
                    {
                        var_6 = level.player.origin;
                        var_7 = anglestoforward( level.player.angles );
                        var_8 = level.player _meth_82F9();

                        if ( var_8[0] > 0 )
                            var_6 = var_6 + var_7 * 50 * var_8[0];

                        var_6 = var_6 + ( 0, 0, 10 );
                        var_9 = playfx( common_scripts\utility::_id_44F5( var_3["vfx"] ), var_6 );
                        _id_0363::_id_8D74( "aud_difficult_terrain_first_step", var_0 );
                    }
                }
            }
            else
            {
                _id_23CC( var_3["animation"], var_3["sprint_animation"] );
                setdvar( "camera_procs", "1" );
            }
        }

        if ( var_2 && !var_5 )
            _id_23CC( var_3["animation"], var_3["sprint_animation"] );

        level.player._id_76CA = level.player._id_931A;
        var_2 = var_5;
        waitframe();
    }
}

_id_3618( var_0 )
{
    level.player _id_0321::_id_1791( var_0, 0.75 );
}

_id_30EB( var_0, var_1 )
{
    level.player endon( "death" );
    level.player notify( "stop_additive_anim" );
    level.player endon( "stop_additive_anim" );

    for (;;)
    {
        if ( level.player _meth_8127() || level.player _meth_833A() || level.player _meth_833B() )
            var_2 = "NO_ANIM";
        else if ( level.player getcurrentweapon() == "combatknife_sp" )
            var_2 = "KNIFE";
        else if ( level.player _meth_83DD() )
            var_2 = "SPRINTING";
        else
            var_2 = "WALKING";

        var_3 = level.player _meth_85C1();

        if ( var_2 == "SPRINTING" )
        {
            if ( !isdefined( var_3 ) || var_3 != var_1 )
            {
                if ( isdefined( var_3 ) )
                {
                    level.player _meth_858C();
                    wait 0.25;
                }

                level.player _meth_84C5( var_1, 0.2, 0.2 );
            }
        }
        else if ( var_2 == "WALKING" )
        {
            if ( !isdefined( var_3 ) || var_3 != var_0 )
            {
                if ( isdefined( var_3 ) )
                {
                    level.player _meth_858C();
                    wait 0.25;
                }

                level.player _meth_84C5( var_0, 0.2, 0.2 );
            }
        }
        else if ( var_2 == "NO_ANIM" )
        {
            if ( isdefined( var_3 ) )
                level.player _meth_858C();
        }
        else if ( var_2 == "KNIFE" )
        {
            if ( !isdefined( var_3 ) || var_3 != "va_terrain_walk_f" )
            {
                if ( isdefined( var_3 ) )
                {
                    level.player _meth_858C();
                    wait 0.25;
                }

                level.player _meth_84C5( "va_terrain_walk_f", 0.2, 0.2 );
            }
        }

        waitframe();
    }
}

_id_A63B( var_0, var_1, var_2 )
{
    level.player _meth_8497( 0 );
    level.player _meth_8114( 0 );
    level.player _meth_8305( 0 );
    level.player._id_A63A = 1;
    level.player childthread _id_30EB( var_1, var_2 );
    waitframe();

    if ( !isdefined( var_0._id_32B6 ) )
        _func_221( level.player.origin, var_0._id_8084, var_0._id_8089, var_0._id_8085, var_0.duration, var_0._id_3513, var_0._id_3512, var_0.radius, var_0._id_3E9B, var_0._id_3E9D, var_0._id_3E9C );
    else
        _func_2CC( var_0._id_8F51, var_0._id_8084, var_0._id_8089, var_0._id_8085, var_0.duration, var_0._id_3513, var_0._id_3512, var_0.radius, var_0._id_3E9B, var_0._id_3E9D, var_0._id_3E9C, undefined, var_0._id_3105, var_0._id_9C90, var_0._id_9C8F, var_0._id_9C8E, var_0._id_9C5D, var_0._id_32B6, 2, 2.0, var_0._id_9C91 );

    var_3 = var_0.duration - var_0._id_3512 - var_0._id_3513;
    wait( var_3 );
    level.player._id_A63A = 0;
}

_id_23CC( var_0, var_1 )
{
    level.player _meth_8497( 1 );
    level.player _meth_8114( 1 );
    level.player _meth_8305( 1 );
    level.player notify( "stop_additive_anim" );
    level.player _meth_858C();
    level.player._id_A63A = 0;
    _func_2C8();
}

_id_2F31()
{
    level.player _id_0321::_id_1792( 0.75 );
    _func_2C8( 0.2 );
    setdvar( "camera_procs", "1" );
}

_id_55BE()
{
    if ( level.player._id_931A == "sprint_sliding" || level.player._id_931A == "sprinting_crouch" || level.player._id_931A == "moving_crouch" || level.player._id_931A == "walking" || level.player._id_931A == "sprinting_stand" || level.player._id_931A == "sprinting" )
        return 1;

    return 0;
}
