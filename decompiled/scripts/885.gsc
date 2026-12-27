// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8D3A()
{
    _id_8D5F();
    _id_8D60();
    _id_8D6C();
    _id_8D6D();
}

_id_8DD5( var_0 )
{
    level._id_071D._id_28F6._id_5C77 = var_0;
    level.player _meth_8124( var_0, 0 );
}

_id_8D3E()
{
    return level._id_071D._id_28F6._id_5C77;
}

_id_8D5F()
{
    var_0 = spawnstruct();
    var_0._id_660A = [];
    var_0._id_660A[0] = "";
    var_0._id_660A[1] = "";
    var_0._id_5C77 = 0;
    level._id_071D._id_28F6 = var_0;
}

_id_8D3F( var_0 )
{
    return level._id_071D._id_28F6._id_660A[var_0];
}

_id_8DD0( var_0, var_1 )
{
    level._id_071D._id_28F6._id_660A[var_0] = var_1;
}

_id_8D60()
{
    var_0 = spawnstruct();
    var_0.name = "";
    level._id_071D._id_2908 = var_0;
    _id_8DD1( "" );
}

_id_8D40()
{
    return level._id_071D._id_2908.name;
}

_id_8DD1( var_0 )
{
    level._id_071D._id_2908.name = var_0;
}

_id_8D6B()
{
    var_0 = _id_0363::_id_8D8C( "DSP bus", [ "sounddata/dspbuses.csv" ], 2, "name", "name" );

    if ( isdefined( var_0 ) )
        level._id_071D._id_34C0 = var_0;
    else
        level._id_071D._id_34C0 = [];
}

_id_8D42()
{
    var_0 = [];

    foreach ( var_2 in level._id_071D._id_34C0 )
        var_0[var_0.size] = var_2.name;

    return var_0;
}

_id_8D65( var_0 )
{
    return isdefined( level._id_071D._id_34C0[var_0] );
}

_id_8D43()
{
    return "sounddata/dspbuses.csv";
}

_id_8D6C()
{
    level._id_071D._id_3ACA = spawnstruct();
    var_0 = [];
    var_0[var_0.size] = "soundtables/sp_defaults.csv";
    var_0[var_0.size] = "soundtables/" + level._id_015D + ".csv";
    level._id_071D._id_3ACA._id_76AC = _id_0363::_id_8D8C( "Filter", var_0, 6, "filter_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );
}

_id_8DD4( var_0, var_1, var_2 )
{
    if ( isdefined( level.player._id_3794 ) && isdefined( level.player._id_3794["player_has_red_flashing_overlay"] ) && level.player common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
        return;

    var_3 = 0;

    if ( isdefined( var_1 ) )
        var_3 = var_1;

    if ( !isdefined( var_0 ) || isdefined( var_0 ) && ( var_0 == "" || var_0 == "none" ) )
    {
        _id_8DD0( var_3, "" );
        level.player _meth_8123( var_3 );
        return;
    }

    var_4 = _id_8D44( var_0 );

    if ( !isdefined( var_4 ) )
        return;

    if ( _id_8D3F( var_3 ) != var_0 )
    {
        _id_8DD0( var_3, var_0 );
        thread _id_8DD6( var_3, var_4 );
    }
}

_id_8E77( var_0 )
{
    self endon( "fade_begin" );
    var_1 = 0.0;
    var_2 = 0.05 / var_0;

    while ( var_1 < 1.0 )
    {
        _id_8DD5( var_1 );
        var_1 = var_1 + var_2;
        waitframe();
    }

    _id_8DD5( 1.0 );
}

_id_8D38( var_0, var_1 )
{
    self notify( "fade_begin" );
    _id_8DD5( 0 );
    _id_8D17( 0 );
    _id_8D17( 1 );
    _id_8DD4( var_0 );
    thread _id_8E77( var_1 );
}

_id_8E78( var_0 )
{
    self endon( "fade_begin" );
    var_1 = _id_8D3E();
    var_2 = var_1 * ( 0.05 / var_0 );

    while ( var_1 > 0.0 )
    {
        _id_8DD5( var_1 );
        var_1 = var_1 - var_2;
        waitframe();
    }

    _id_8DD5( 0.0 );
}

_id_8D39( var_0 )
{
    self notify( "fade_begin" );
    thread _id_8E78( var_0 );
}

_id_8D44( var_0 )
{
    if ( isdefined( level._id_071D._id_3ACA._id_76AC[var_0] ) )
        return level._id_071D._id_3ACA._id_76AC[var_0];

    return undefined;
}

_id_8E79( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3._id_34BF = var_1;
    var_3._id_00D4 = var_0;
    var_3.type = var_2["type"];
    var_3._id_3F8F = var_2["gain"];
    var_3._id_3E9A = var_2["freq"];
    var_3._id_77EF = var_2["q"];
    return var_3;
}

_id_8DD6( var_0, var_1 )
{
    var_2 = _id_0363::_id_8D4D();
    var_3 = [];

    foreach ( var_5 in var_1._id_8746 )
    {
        var_6 = var_5["dsp_bus_name"];

        if ( var_6 == "all" || var_6 == "set_all" )
        {
            var_7 = _id_8D42();

            foreach ( var_9 in var_7 )
                var_3[var_9] = _id_8E79( var_0, var_9, var_5 );
        }
        else if ( _id_8D65( var_6 ) )
        {
            var_3[var_6] = _id_8E79( var_0, var_6, var_5 );
            continue;
        }
    }

    foreach ( var_13 in var_3 )
    {
        level.player _meth_8121( var_13._id_34BF, var_13._id_00D4, var_13.type, var_13._id_3F8F, var_13._id_3E9A, var_13._id_77EF );
        var_2 _id_0363::_id_8DF2();
    }
}

_id_8D17( var_0 )
{
    var_1 = 0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    _id_8DD4( undefined, var_1 );
}

_id_8D6D()
{
    level._id_071D._id_69A0 = spawnstruct();
    var_0 = [];
    var_0[var_0.size] = "soundtables/sp_defaults.csv";
    var_0[var_0.size] = "soundtables/" + level._id_015D + ".csv";
    level._id_071D._id_69A0._id_76AC = _id_0363::_id_8D8C( "Filter", var_0, 6, "occlusion_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );
}

_id_8DD8( var_0 )
{
    if ( isdefined( level.player._id_3794 ) && isdefined( level.player._id_3794["player_has_red_flashing_overlay"] ) && level.player common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
        return;

    if ( !isdefined( var_0 ) )
    {
        _id_8DD1( "" );
        thread _id_8D2B();
        return;
    }

    var_1 = _id_8D48( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    if ( _id_8D40() != var_0 )
    {
        _id_8DD1( var_0 );
        thread _id_8DD9( var_1._id_8746 );
    }
}

_id_8D48( var_0 )
{
    if ( isdefined( level._id_071D._id_69A0._id_76AC[var_0] ) )
        return level._id_071D._id_69A0._id_76AC[var_0];

    return undefined;
}

_id_8DD9( var_0 )
{
    var_1 = _id_0363::_id_8D4D();

    foreach ( var_3 in var_0 )
    {
        var_4 = var_3["dsp_bus_name"];

        if ( var_4 == "all" )
        {
            var_5 = _id_8D42();

            foreach ( var_7 in var_5 )
            {
                level.player _meth_8118( var_7, var_3["freq"], var_3["type"], var_3["gain"], var_3["q"] );
                var_1 _id_0363::_id_8DF2();
            }

            break;
        }
        else
        {
            if ( _id_8D65( var_4 ) )
                level.player _meth_8118( var_4, var_3["freq"], var_3["type"], var_3["gain"], var_3["q"] );
            else
            {

            }

            var_1 _id_0363::_id_8DF2();
        }
    }
}

_id_8D30()
{
    level._id_071D._id_69A0._id_556E = 1;
}

_id_8D2B()
{
    var_0 = _id_0363::_id_8D4D();
    var_1 = _id_8D42();

    foreach ( var_3 in var_1 )
    {
        level.player _meth_811A( var_3 );
        var_0 _id_0363::_id_8DF2();
    }
}

_id_8D2A()
{
    level._id_071D._id_69A0._id_556E = 0;
    thread _id_8D2B();
}

_id_8D2D()
{
    level._id_071D._id_AC81 = undefined;
}

_id_8D32()
{
    level._id_071D._id_AC81 = 1;
}

_id_8D4F()
{
    return isdefined( level._id_071D._id_AC81 );
}

_id_8D2E()
{
    _id_8DD4( undefined, 0 );
    _id_8DD4( undefined, 1 );
    _id_8D2A();
    _id_8D2D();
}

_id_8D33()
{
    var_0 = undefined;
    var_1 = "default";

    if ( isdefined( level._id_05A5._id_AC89._id_291F ) && isdefined( level._id_05A5._id_AC89._id_ACB3[level._id_05A5._id_AC89._id_291F] ) )
    {
        var_2 = _id_0362::_id_1490();
        var_3 = level._id_05A5._id_AC89._id_ACB3[var_2];

        if ( isdefined( var_3["occlusion"] ) && var_3["occlusion"] != "none" )
            var_1 = var_3["occlusion"];

        if ( isdefined( var_3["filter"] ) && var_3["filter"] != "none" )
            var_0 = var_3["filter"];
    }

    if ( _id_8D40() != var_1 )
        var_1 = _id_8D40();

    _id_8D32();
    _id_8DD4( var_0, 0 );
    _id_8DD4( undefined, 1 );
    _id_8DD8( var_1 );
}
