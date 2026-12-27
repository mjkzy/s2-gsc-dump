// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level thread _id_04F3::_id_533A();
    level thread initraidcobrasubmix();
    level thread objectivecountdownmusic();
    level thread _id_18F5();
}

initraidcobrasubmix()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread applyraidcobrasubmix();
    }
}

applyraidcobrasubmix()
{
    self endon( "disconnect" );
    var_0 = self;

    for (;;)
    {
        self waittill( "spawned_player" );
        var_0 _id_02F2::_id_8A9D( "mp_war_cobra_init_mix", 0.1, 1.0 );
    }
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
            default:
                var_1 = "unhandled model '" + var_0.model + "'";
                break;
            case "vehicle_usa_tank_sherman_75mm_no_turret":
                var_0 _id_535D();
                break;
        }
    }
}

_id_5362( var_0, var_1 )
{
    var_2 = 1;
    var_3 = "tag_origin";
    var_4 = ( -128, 0, 4 );
    var_5 = 8.0;

    if ( var_2 )
    {
        var_0._id_56E8 = 1;
        _id_0502::_id_09FF( var_0 );
    }
    else
    {
        var_6 = ( 120, 0, 40 );
        var_7 = ( -112, 44, 4 );
        var_8 = ( -112, -44, 4 );
        var_9 = ( -128, 0, 48 );
        var_10 = 0.25;
        var_11 = 6.666;
        var_12 = 0.25;
        var_13 = 6.666;
        var_14 = 1.0;
        var_15 = 1.0;
        var_16 = 1.0;
        var_17 = [];
        var_17["speed"] = [ var_10, var_11 ];
        var_17["scale"] = [ 1.0, 2.0 ];
        var_17["curve"] = [ "linear" ];
        var_18 = [];
        var_18["speed"] = [ var_12, var_13 ];
        var_18["scale"] = [ var_14, 0.0 ];
        var_18["curve"] = [ "xfade" ];
        var_19 = [];
        var_19["speed"] = [ var_10, var_11 ];
        var_19["scale"] = [ 0.5, 1.0 ];
        var_19["curve"] = [ "linear" ];
        var_20 = [];
        var_20["speed"] = [ var_12, var_13 ];
        var_20["scale"] = [ 0.0, var_14 ];
        var_20["curve"] = [ "xfade" ];
        var_21 = [];
        var_21["speed"] = [ var_10, var_11 ];
        var_21["scale"] = [ 0.5, 1.4142135 ];
        var_21["curve"] = [ "linear" ];
        var_22 = [];
        var_22["speed"] = [ var_12, var_13 / 4.0 ];
        var_22["scale"] = [ 0.0, var_15 ];
        var_22["curve"] = [ "easein" ];
        var_23 = [];
        var_23["speed"] = [ var_10, var_11 ];
        var_23["scale"] = [ 0.7071, 1.4142135 ];
        var_23["curve"] = [ "linear" ];
        var_24 = [];
        var_24["speed"] = [ var_12, var_13 / 3.0 ];
        var_24["scale"] = [ 0.0, var_15 ];
        var_24["curve"] = [ "easein" ];
        var_0 _meth_808C();
        wait 0.1;
        var_0 _meth_808C();
        var_0 _id_02EF::_id_8AAE( "truck_cckw_idle_lp", var_3, var_6, var_17, var_18 );
        var_0 _id_02EF::_id_8AAE( "truck_cckw_engine_lp", var_3, var_6, var_19, var_20 );
        var_0 _id_02EF::_id_8AAE( "truck_cckw_tires_lp", var_3, var_4, var_21, var_22 );
        var_0 _id_02EF::_id_8AAE( "truck_cckw_rattle_lp", var_3, var_9, var_23, var_24 );
    }

    var_25 = 14.666;
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_25 );
    var_26 = var_0 gettagorigin( var_3 );
    var_26 = var_26 + var_4;
    _id_04F3::_id_79CB( "truck_cckw_brake", var_26 );
    var_27 = 5.0;
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_27 );

    if ( var_2 )
        _id_0502::_id_7D03( var_0, var_5 );
    else
        var_0 _id_02EF::_id_8AB7( var_5, "easeout" );
}

_id_535C()
{

}

_id_8C36()
{
    if ( isdefined( level._id_05D2 ) == 1 )
    {
        for ( var_0 = 0; var_0 < level._id_05D2.size; var_0++ )
            level._id_05D2[var_0] _id_02EF::_id_8AB7( 0.1 );
    }
}

_id_535D( var_0 )
{
    var_1 = 1;
    var_2 = "tag_origin";

    if ( var_1 == 1 )
    {
        var_0._id_56E8 = 1;
        _id_0502::_id_09FF( var_0 );
    }
    else
    {
        var_3 = ( -108, 0, 32 );
        var_4 = ( 106, 0, 32 );
        var_5 = 0.25;
        var_6 = 8.0;
        var_7 = 0.25;
        var_8 = 8.0;
        var_9 = 1.0;
        var_10 = 1.0;
        var_11 = [];
        var_11["speed"] = [ var_5, var_6 ];
        var_11["scale"] = [ 1.0, 1.6817929 ];
        var_11["curve"] = [ "linear" ];
        var_12 = [];
        var_12["speed"] = [ var_7, var_8 / 1.3333334 ];
        var_12["scale"] = [ var_9, 0.0 ];
        var_12["curve"] = [ "xfade" ];
        var_13 = [];
        var_13["speed"] = [ var_5, var_6 ];
        var_13["scale"] = [ 0.5, 1.1892071 ];
        var_13["curve"] = [ "linear" ];
        var_14 = [];
        var_14["speed"] = [ var_7, var_8 ];
        var_14["scale"] = [ 0.0, var_9 ];
        var_14["curve"] = [ "xfade" ];
        var_15 = [];
        var_15["speed"] = [ var_5, var_6 ];
        var_15["scale"] = [ 0.70710677, 1.1892071 ];
        var_15["curve"] = [ "linear" ];
        var_16 = [];
        var_16["speed"] = [ var_7, var_8 / 4.0 ];
        var_16["scale"] = [ 0.0, var_10 ];
        var_16["curve"] = [ "easein" ];

        if ( getdvarint( "scr_raid_bandwidthTest", 0 ) == 0 )
        {
            _id_02EF::_id_8AAE( "tank_sherman_idle_low_lp", var_2, var_3, var_11, var_12 );
            _id_02EF::_id_8AAE( "tank_sherman_engine_lp", var_2, var_3, var_13, var_14 );
            _id_02EF::_id_8AAE( "tank_sherman_treads_lp", var_2, var_4, var_15, var_16 );
        }
    }
}

_id_9413( var_0 )
{
    var_1 = 1;
    var_2 = self;

    if ( isdefined( var_0 ) == 0 )
        var_0 = 0.1;

    if ( var_1 == 1 )
        _id_0502::_id_7D03( var_2, var_0 );
    else
        var_2 _id_02EF::_id_8AB7( var_0 );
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

_id_0C06()
{
    var_0 = self;
    var_1 = 3.0;
    var_2 = 6.0;
    var_3 = 0.707945;
    var_4 = 1.0 - var_3;
    var_5 = 20.0;
    var_6 = 5.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {
        var_7 = level._id_54D0["allies"].starttime;
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_master", 0.1, 1.0 );
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_vignette", 0.1, 1.0 );
        waitframe();
        var_0 _id_02F2::_id_8A9E( "mp_war_intro_master", var_4, var_1 );
        wait( var_1 );
        var_8 = gettime();
        var_9 = var_8 - var_7;
        var_10 = var_9 * 0.001;

        if ( var_10 < var_2 )
            var_2 = var_2 - var_10;

        var_0 _id_02F2::_id_8A9F( "mp_war_intro_master", var_2 );
        var_11 = var_5 - var_2 - var_1;

        if ( var_11 > 0.05 )
            wait( var_11 );

        var_0 _id_02F2::_id_8A9F( "mp_war_intro_vignette", var_6 );
    }
}

objectivecountdownmusic()
{
    level endon( "game_ended" );
    _id_04F3::_id_A785();
    waittillframeend;
    var_0 = _id_02EF::randomarrayelement( [ "default", "urban_02a", "urban_02b" ] );
    _id_04F3::raidmusicsetcountdown( var_0 );

    for (;;)
    {
        level waittill( "objectiveComplete", var_1 );

        switch ( var_1 )
        {
            default:
                break;
            case "farm_hardpoint":
                var_0 = _id_02EF::randomarrayelement( [ "default", "urban_02a", "urban_02b" ] );
                _id_04F3::raidmusicsetcountdown( var_0 );
                break;
            case "bridge_1":
                break;
            case "bridge_2":
                var_0 = _id_02EF::randomarrayelement( [ "action_05", "default", "action_05", "action_05" ] );
                _id_04F3::raidmusicsetcountdown( var_0 );
                break;
            case "town_destruction":
            case "town_bombplant":
                var_0 = _id_02EF::randomarrayelement( [ "default", "action_05" ] );
                _id_04F3::raidmusicsetcountdown( var_0 );
                break;
            case "tank_escort":
                break;
        }
    }
}

_id_18F5()
{
    var_0 = common_scripts\utility::_id_46B5( "town_bombplant", "targetname" );

    if ( isdefined( var_0 ) == 0 )
        return;

    level endon( "raidTownObjectiveComplete" );

    while ( isdefined( var_0 ) )
    {
        var_0 waittill( "bomb_planted" );
        _id_04F3::raidmusiconteam( "attackers", "objective_bomb_planted", "objective_bomb_defused" );
        var_0 waittill( "bomb_defused" );
        _id_04F3::raidmusiconteam( "defenders", "objective_bomb_planted", "objective_bomb_defused" );
    }
}
