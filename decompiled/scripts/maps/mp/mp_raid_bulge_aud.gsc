// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level thread _id_04F3::_id_533A();
    level thread objectivecountdownmusic();
    level._id_0777["tank_tiger"] = 7.0;
    level._id_0777["truck_opel_blitz"] = 13.666;
    level.ongascanphysics = ::gascanphysics;
}

_id_A3ED()
{
    var_0 = self;
    var_1 = undefined;

    if ( isdefined( var_0.model ) == 0 )
        var_1 = "no model!";
    else
    {
        switch ( var_0.model )
        {
            case "vehicle_usa_tank_sherman_75mm_no_turret":
            default:
                var_1 = "unhandled model '" + var_0.model + "'";
                break;
            case "vehicle_ger_tank_king_tiger_mp":
                var_0 thread _id_5360();
                break;
        }
    }
}

_id_5360()
{
    var_0 = 1;

    if ( var_0 == 0 )
    {
        var_1 = ( -166, 0, 80 );
        var_2 = ( 116, 0, 36 );
        var_3 = "tag_origin";
        var_4 = 0.25;
        var_5 = 8.0;
        var_6 = 0.25;
        var_7 = 4.0;
        var_8 = 1.0;
        var_9 = 1.0;
        var_10 = [];
        var_10["speed"] = [ var_4, var_5 ];
        var_10["scale"] = [ 0.8408964, 1.4142135 ];
        var_10["curve"] = [ "linear" ];
        var_11 = [];
        var_11["speed"] = [ var_6, var_7 / 1.3333334 ];
        var_11["scale"] = [ var_8, 0.0 ];
        var_11["curve"] = [ "xfade" ];
        var_12 = [];
        var_12["speed"] = [ var_4, var_5 ];
        var_12["scale"] = [ 0.5, 1.0 ];
        var_12["curve"] = [ "linear" ];
        var_13 = [];
        var_13["speed"] = [ var_6, var_7 ];
        var_13["scale"] = [ 0.0, var_8 ];
        var_13["curve"] = [ "xfade" ];
        var_14 = [];
        var_14["speed"] = [ var_4, var_5 ];
        var_14["scale"] = [ 0.59460354, 1.0 ];
        var_14["curve"] = [ "linear" ];
        var_15 = [];
        var_15["speed"] = [ var_6, var_7 / 2.0 ];
        var_15["scale"] = [ 0.0, var_9 ];
        var_15["curve"] = [ "easein" ];
        waitframe();
        self _meth_808C();
        _id_02EF::_id_8AAE( "tank_tiger_idle_low_lp", var_3, var_1, var_10, var_11 );
        _id_02EF::_id_8AAE( "tank_tiger_engine_lp", var_3, var_1, var_12, var_13 );
        _id_02EF::_id_8AAE( "tank_tiger_treads_lp", var_3, var_2, var_14, var_15 );
    }
}

_id_9413( var_0 )
{
    var_1 = 1;

    if ( isdefined( var_0 ) == 0 )
        var_0 = 0.1;

    if ( var_1 == 0 )
        _id_02EF::_id_8AB7( var_0 );
}

_id_A6CC( var_0 )
{
    var_1 = 10;
    var_2 = 0;

    if ( isdefined( var_0 ) == 0 )
        var_0 = 5.0;

    while ( isdefined( self ) == 1 && isdefined( _id_02EF::_id_8A93( "speed" ) ) == 1 )
    {
        if ( _id_02EF::_id_8A93( "speed" ) > 0.0 )
            var_2 = 0;
        else
            var_2 = var_2 + 1;

        if ( var_2 >= var_1 )
            break;

        waitframe();
    }

    _id_02EF::_id_8AB7( var_0, "easeinout" );
    wait( var_0 + 0.05 );
}

objectivecountdownmusic()
{
    level endon( "game_ended" );
    _id_04F3::_id_A785();
    waittillframeend;
    var_0 = _id_02EF::randomarrayelement( [ "epic", "winter_01", "winter_02" ] );
    _id_04F3::raidmusicsetcountdown( var_0 );

    for (;;)
    {
        level waittill( "objectiveComplete", var_1 );

        switch ( var_1 )
        {
            default:
                break;
            case "tank_escort_3":
            case "tank_escort_2":
            case "tank_escort_1":
                break;
            case "escort_tanks":
                var_0 = _id_02EF::randomarrayelement( [ "epic", "action_04", "winter_01", "winter_02" ] );
                _id_04F3::raidmusicsetcountdown( var_0 );
                break;
            case "tank_refuel":
                var_2 = _id_02EF::randomarrayelement( [ "action_05", "default", "urban_02a" ] );
                _id_04F3::raidmusicsetcountdown( var_2 );
                break;
            case "bridge_escort":
                break;
        }
    }
}

_id_A57E( var_0 )
{
    var_0._id_56E8 = 1;
    _id_0502::_id_09FF( var_0 );
}

_id_54E4()
{
    var_0 = self;
    var_1 = 3.0;
    var_2 = 6.0;
    var_3 = 0.22387211;
    var_4 = 1.0 - var_3;
    var_5 = 14.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {
        var_7 = level._id_54D0["allies"].starttime;
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_vignette", 0.1, 1.0 );
        waitframe();
        var_0 _id_02F2::_id_8A9E( "mp_war_intro_vignette", var_4, var_1 );
        level waittill( "allies_intro_cleanup" );
        var_0 _id_02F2::_id_8A9F( "mp_war_intro_vignette", var_6 );
        wait( var_6 );
        wait 30.0;
    }
}

_id_54E5()
{
    var_0 = self;
    var_1 = 3.0;
    var_2 = 6.0;
    var_3 = 0.22387211;
    var_4 = 1.0 - var_3;
    var_5 = 25.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {
        var_7 = level._id_54D0["allies"].starttime;
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_vignette", 0.1, 1.0 );
        waitframe();
        var_0 _id_02F2::_id_8A9E( "mp_war_intro_vignette", var_4, var_1 );
        thread introvignetteaxissounds();
        level waittill( "axis_intro_cleanup" );
        var_0 _id_02F2::_id_8A9F( "mp_war_intro_vignette", var_6 );
        wait( var_6 );
        wait 30.0;
    }
}

introvignetteaxisplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.1;

    switch ( var_0 )
    {
        case 1:
        default:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_01", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_02", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_02", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_03", var_2 );
            break;
        case 4:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_03", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_04", var_2 );
            break;
        case 5:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_04", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_05", var_2 );
            level waittill( "axis_intro_cleanup" );
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_05", var_2 );
            break;
    }
}

introvignettealliesplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.2;

    switch ( var_0 )
    {
        case 1:
        default:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_01", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_02", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_02", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_03", var_2 );
            level waittill( "allies_intro_cleanup" );
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_03", var_2 );
            break;
    }
}

introvignetteaxissounds()
{
    level endon( "axis_intro_cleanup" );
    _id_04F3::_id_79CB( "ni_mortar_launchers_bg", ( -11788, 4308, 463 ) );
    _id_04F3::_id_79CB( "ni_charge", ( -11788, 4308, 463 ) );
    wait 6;
    _id_04F3::_id_79CB( "ni_tank_crunch", ( -10587, 3031, 425 ) );
    wait 4;
    _id_04F3::_id_79CB( "ni_charge_fs", ( -11788, 4308, 463 ) );
    wait 2.5;
    _id_04F3::_id_79CB( "ni_dontstopshooting", ( -11788, 4308, 463 ) );
    wait 5;
    _id_04F3::_id_79CB( "ni_artillery_strike_end", ( -7770, 3863, 727 ) );
}

_id_97B6()
{
    var_0 = ( 0, 0, 0 );
    _id_04F3::_id_79CB( "o3_crates_tank_smash", var_0 );
}

gascanphysics()
{
    self endon( "physics_finished" );
    _id_04F3::_id_79CC( "gascan_bounce_first", self );

    for (;;)
    {
        self waittill( "physics_impact", var_0, var_1, var_2, var_3 );

        if ( _func_0AE( var_2[0] ) > 2.5 || _func_0AE( var_2[1] ) > 2.5 || _func_0AE( var_2[2] ) > 2.5 )
            _id_04F3::_id_79CC( "gascan_bounce_" + var_3, self );
    }
}
