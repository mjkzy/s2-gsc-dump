// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7FEB( var_0 )
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    level._id_05A5._id_7E40 = spawnstruct();
    level._id_05A5._id_7E40._id_A1F2 = 0;
    level._id_05A5._id_7E40._id_2912 = "";
}

_id_7FEF()
{
    level._id_05A5._id_7E40._id_A1F2 = 1;
}

_id_7FEC( var_0, var_1 )
{
    var_1 = clamp( var_1, 0, 1.0 );
    var_0._id_34BD = var_1;
}

_id_7FED( var_0, var_1 )
{
    var_1 = clamp( var_1, 0, 1.0 );
    var_0._id_AA0F = var_1;
}

_id_7FE8( var_0, var_1 )
{
    if ( !isdefined( level._id_05A5._id_7E40._id_0F1F ) || level._id_05A5._id_7E40._id_0F1F != var_0 )
    {
        level._id_05A5._id_7E40._id_0F1F = var_0;
        var_2 = undefined;

        if ( isdefined( var_1 ) )
            var_2 = var_1;
        else
            var_2 = var_0._id_39CD;

        level.player _meth_8631( var_0.priority, var_0._id_7EDB, var_0._id_34BD, var_0._id_AA0F, var_2 );
    }
}

_id_7FEE( var_0, var_1 )
{
    if ( isdefined( level.player._id_3794 ) && isdefined( level.player._id_3794["player_has_red_flashing_overlay"] ) && level.player common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) && isdefined( level._id_05A5._id_50C9 ) && level._id_05A5._id_50C9 )
    {
        if ( isdefined( var_0 ) && var_0 != "none" )
        {
            var_2 = _id_7FF3( var_0 );

            if ( !isdefined( var_2 ) )
            {
                _id_0359::_id_12A8( "Failed to load reverb preset: " + var_0 );
                return;
            }

            if ( var_0 != "deathsdoor" )
            {
                _id_7FF5( var_0, var_2 );
                level._id_05A5._id_2AAF._id_7E40 = var_0;
            }
        }
        else
        {
            _id_7FF5( "none", undefined );
            level._id_05A5._id_2AAF._id_7E40 = "none";
        }

        return;
    }

    if ( ( isdefined( var_0 ) && var_0 == "none" || !isdefined( var_0 ) ) && isdefined( level._id_05A5._id_2912 ) )
    {
        level.player _meth_8632( "snd_enveffectsprio_level", 1 );
        level._id_05A5._id_2912 = undefined;
        level._id_05A5._id_7E40._id_2912 = "";
        return;
    }
    else if ( !isdefined( var_0 ) || isdefined( var_0 ) && var_0 == "none" )
        return;

    var_2 = _id_7FF3( var_0 );

    if ( !isdefined( var_2 ) )
    {
        _id_0359::_id_12A8( "Failed to load reverb preset: " + var_0 );
        return;
    }

    level._id_05A5._id_2912 = var_0;

    if ( var_0 != "deathsdoor" )
        _id_7FF5( var_0, var_2 );

    if ( level._id_05A5._id_7E40._id_2912 != var_0 )
    {
        level._id_05A5._id_7E40._id_2912 = var_0;
        _id_7FE8( var_2, var_1 );
    }
}

_id_7FF5( var_0, var_1 )
{
    if ( var_0 != "deathsdoor" )
    {
        level._id_7E44 = var_0;

        if ( var_0 == "none" && !isdefined( level._id_0D03["none"] ) )
            level._id_0D03["none"] = 1;
        else if ( !isdefined( level._id_0D03[var_0] ) )
        {
            level._id_0D03[var_0] = [];
            level._id_0D03[var_0]["priority"] = "snd_enveffectsprio_level";
            level._id_0D03[var_0]["roomtype"] = var_1._id_7EDB;
            level._id_0D03[var_0]["drylevel"] = var_1._id_34BD;
            level._id_0D03[var_0]["wetlevel"] = var_1._id_AA0F;
            level._id_0D03[var_0]["fadetime"] = var_1._id_39CD;
        }
    }
}

_id_7FE9()
{
    level._id_7E44 = "";
    level.player _meth_8632( "snd_enveffectsprio_level", 2 );
    level._id_05A5._id_2912 = undefined;
    level._id_05A5._id_7E40._id_2912 = "";
}

_id_7FEA()
{
    var_0 = undefined;

    if ( isdefined( level._id_05A5._id_7E40._id_0F1F ) )
        var_0 = level._id_05A5._id_7E40._id_0F1F;

    return var_0;
}

_id_7FF2( var_0, var_1 )
{
    var_2 = _id_0359::_id_42F9();
    var_3 = "soundtables/sp_defaults.csv";
    var_4 = [];

    if ( var_1 )
        var_4 = _id_7FF4( var_2, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        var_4 = _id_7FF4( var_3, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        return;

    return var_4;
}

_id_7FF4( var_0, var_1 )
{
    var_2 = [];
    var_3 = "";
    var_4 = "";
    var_5 = _func_274( var_0, "reverb_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_5 ) )
    {
        var_6 = 6;

        for ( var_7 = 1; var_7 < var_6; var_7++ )
        {
            var_3 = _func_275( var_0, 0, "reverb_names", var_7, var_5[0], var_5[1] );
            var_4 = _func_275( var_0, 0, var_1, var_7, var_5[0], var_5[1] );

            if ( var_3 != "comments" && var_4 != "" )
            {
                if ( var_3 != "roomtype" )
                {
                    var_2[var_3] = _func_0AD( var_4 );
                    continue;
                }

                var_2[var_3] = var_4;
            }
        }

        return var_2;
    }
}

_id_7FF0()
{
    while ( !isdefined( level.player ) )
        wait 0.5;

    _id_7FE8( level._id_05A5._id_7E40._id_2BB5 );
}

_id_7FF3( var_0 )
{
    if ( !isdefined( level._id_05A5._id_7E40._id_76A9 ) )
        level._id_05A5._id_7E40._id_76A9 = [];

    var_1 = _id_7FF1();
    var_2 = [];

    if ( isdefined( level._id_05A5._id_5CAC ) )
        var_2 = [[ level._id_05A5._id_5CAC ]]( var_0, var_2 );
    else if ( isdefined( level._id_05A5._id_7E40._id_76A9[var_0] ) )
        var_2 = level._id_05A5._id_7E40._id_76A9[var_0];
    else if ( level._id_05A5._id_7E40._id_A1F2 )
    {
        var_2 = _id_7FF2( var_0, 1 );

        if ( !isdefined( var_2 ) )
            return;

        level._id_05A5._id_7E40._id_76A9[var_0] = var_2;
    }
    else
    {
        var_2 = _id_7FF2( var_0, 0 );

        if ( !isdefined( var_2 ) )
            return;

        level._id_05A5._id_7E40._id_76A9[var_0] = var_2;
    }

    var_1.name = var_0;
    var_1._id_7EDB = var_2["roomtype"];
    var_1._id_34BD = var_2["drylevel"];
    var_1._id_AA0F = var_2["wetlevel"];
    var_1._id_39CD = var_2["fadetime"];
    return var_1;
}

_id_7FF1()
{
    var_0 = spawnstruct();
    var_0._id_7EDB = "generic";
    var_0._id_34BD = 1.0;
    var_0._id_AA0F = 0.5;
    var_0._id_39CD = 0;
    var_0.priority = "snd_enveffectsprio_level";
    return var_0;
}
