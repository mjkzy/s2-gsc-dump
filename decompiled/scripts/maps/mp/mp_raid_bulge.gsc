// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04B5::main();
    _id_041C::main();
    _id_04B4::main();
    _id_02F2::_id_524C();
    _id_0483::main();
    maps\mp\mp_raid_bulge_lighting::main();
    maps\mp\mp_raid_bulge_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_raid_bulge" );
    game["attackers"] = "axis";
    game["defenders"] = "allies";
    level._id_6C5F = "mp_raid_bulge_osp";
    level._id_6C5E = "mp_raid_bulge_osp";
    level._id_3445 = "mp_raid_bulge_drone";
    level._id_343A = "mp_raid_bulge_drone";
    level._id_A853 = "mp_raid_bulge_warbird";
    level._id_A852 = "mp_raid_bulge_warbird";
    level._id_75EE = 7.0;
    level.overridemaxagents = getdvarint( "scr_default_maxagents" );
    _id_0503::initscriptedtanktargeting();
    level.tanktargethitfunc = ::_id_97DE;
    level._id_0A16 = 0;
    level._id_7919 = maps\mp\mp_raid_bulge_vo::_id_A617;
    level._id_1B45 = [ "tank_escort_1" ];
    var_0 = _id_0501::_id_4647( "escort3x_forwardSpeed" );
    var_1 = _id_0501::_id_4647( "escort3x_rollbackSpeed" );
    var_2 = _id_0501::_id_4648( "escort3x_contestable" );
    var_3 = _id_0501::_id_4648( "escort3x_turretActive" );
    _id_04FF::_id_86DA( "escort_tanks", "centerObjectiveName", "tank_escort_2" );
    _id_04FF::_id_86DA( "tank_escort_1", "speed", var_0 );
    _id_04FF::_id_86DA( "tank_escort_2", "speed", var_0 );
    _id_04FF::_id_86DA( "tank_escort_3", "speed", var_0 );
    _id_04FF::_id_86DA( "tank_escort_1", "speedReverse", var_1 );
    _id_04FF::_id_86DA( "tank_escort_2", "speedReverse", var_1 );
    _id_04FF::_id_86DA( "tank_escort_3", "speedReverse", var_1 );
    _id_04FF::_id_86DA( "tank_escort_1", "escort_contestable", var_2 );
    _id_04FF::_id_86DA( "tank_escort_2", "escort_contestable", var_2 );
    _id_04FF::_id_86DA( "tank_escort_3", "escort_contestable", var_2 );
    _id_04FF::_id_86DA( "tank_escort_1", "escort_turretActive", var_3 );
    _id_04FF::_id_86DA( "tank_escort_2", "escort_turretActive", var_3 );
    _id_04FF::_id_86DA( "tank_escort_3", "escort_turretActive", var_3 );
    _id_04FF::_id_86DA( "tank_refuel", "flagDeliverStartSound", "gascan_start" );
    _id_04FF::_id_86DA( "tank_refuel", "flagDeliverStopSound", "gascan_stop" );
    _id_04FF::_id_86DA( "tank_refuel", "flagDeliverStopSoundFade", 0.5 );
    _id_04FF::_id_86DA( "tank_refuel", "flagPickupStartSound", "gascan_fill_can" );
    _id_04FF::_id_86DA( "tank_refuel", "flagPickupStopSound", "gascan_stop" );
    _id_04FF::_id_86DA( "tank_refuel", "flagPickupStopSoundFade", 0.5 );
    _id_04FA::_id_52FD( 3 );
    maps\mp\_utility::gameflaginit( "raid_objective_a_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_b_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_c1_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_c2_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_c3_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_c4_complete", 0 );
    maps\mp\_utility::gameflaginit( "raid_objective_c_complete", 0 );
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
    level._id_696E = [ "escort_tanks", "tank_escort_1", "tank_escort_2", "tank_escort_3", "tank_refuel", "bridge_escort", "end" ];
    level._id_696F = [ "escort_tanks", "tank_refuel", "bridge_escort", "end" ];
    thread maps\mp\mp_raid_bulge_vo::_id_5366();
    thread _id_7FC4();
    thread _id_7FC0();
    thread maps\mp\mp_raid_bulge_vo::_id_7FDF();
    thread _id_7F89();
    thread _id_7FCF();
    thread _id_7F7D();
    thread _id_7FB5();
    thread _id_7FDB();
    thread _id_7FB4();
    level thread _id_97E4();
    level thread _id_97EA();
    level thread _id_7F6C();
}

_id_7FC4()
{

}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_bulge_allies_start_player01", "mp_raids_bulge_allies_start_player02", "mp_raids_bulge_allies_start_player03", "mp_raids_bulge_allies_start_player04", "mp_raids_bulge_allies_start_player05", "mp_raids_bulge_allies_start_player06" ];
    var_1 = [ "mp_raids_bulge_allies_start_cam01", "mp_raids_bulge_allies_start_cam02", "mp_raids_bulge_allies_start_cam03" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA ];
    level._id_54D0["allies"]._id_08F2 = "defenders";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_allies_start", "script_noteworthy" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 14.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_765B = ::_id_54D5;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"]._id_13B7 = ::_id_54D1;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
}

_id_54D7()
{
    var_0 = level._id_54D0["allies"].origin;
    var_1 = level._id_54D0["allies"].angles;
    var_2 = spawn( "script_model", var_0 );
    var_2 setmodel( "foliage_s2_blg_pine_tree_tall_02_artillery_01_anim" );
    var_2 _meth_8495( "mp_raids_bulge_allies_start_tree01", var_0, var_1 );
    var_2 thread _id_0502::_id_8C21( game["defenders"], 0 );
    var_3 = [ "ger_crate_ammo_closed_02_snow" ];
    var_4 = [ "j_prop_1" ];
    var_5 = spawn( "script_model", var_0 );
    var_5 setmodel( "genericprop_x10" );
    var_5 _meth_8495( "mp_raids_bulge_allies_start_props01", var_0, var_1, "prop_rig" );
    var_5 thread _id_0C05( "prop_rig" );
    var_6 = [];

    for ( var_7 = 0; var_7 < var_3.size; var_7++ )
    {
        var_8 = spawn( "script_model", var_0 );
        var_8 setmodel( var_3[var_7] );
        var_8 _meth_8055( var_5, var_4[var_7], ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_6[var_6.size] = var_8;
    }

    level._id_0BFF = [];
    level._id_0BFF = common_scripts\utility::_id_0F6F( level._id_0BFF, var_2 );
    level._id_0BFF = common_scripts\utility::_id_0F73( level._id_0BFF, var_6 );
    level._id_0BFF = common_scripts\utility::_id_0F6F( level._id_0BFF, var_5 );
    _id_08B5( 20 );
    wait 2.5;
    _id_04F3::_id_79CB( "allies_intro_artillery_background", ( -4363, 4355, 728 ) );
    wait 4;
    _id_04F3::_id_79CB( "allies_intro_walla", ( -3112, 4232, 1003 ) );
}

_id_0C05( var_0 )
{
    self endon( "death" );
    var_1 = [ "j_prop_3", "j_prop_4", "j_prop_5", "j_prop_6", "j_prop_7", "j_prop_8", "j_prop_9", "j_prop_10", "j_prop_3", "j_prop_4" ];
    var_2 = 0;

    for (;;)
    {
        self waittill( var_0, var_3 );

        switch ( var_3 )
        {
            case "fire_artillery":
                if ( var_2 < var_1.size )
                {
                    var_4 = var_1[var_2];
                    var_2++;
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_artillery_snow_impact" ), self, var_4 );
                    _id_04F3::_id_79CF( "allies_intro_mortar", self, var_4 );
                }
                else
                {
                    var_4 = var_1[randomint( var_1.size )];
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_artillery_snow_impact" ), self, var_4 );
                }

                break;
        }
    }
}

_id_54D5()
{
    level notify( "allies_intro_cleanup" );
    _id_2A79( [ 20 ], 1 );
    waitframe();
    _id_08B5( 21 );
}

_id_54D3()
{
    thread _id_A47A();
    common_scripts\utility::_id_0F71( level._id_0BFF, ::delete );
    level._id_0BFF = undefined;
}

_id_54D1( var_0, var_1 )
{
    if ( var_0 == 0 )
        thread _id_0C00( var_1 );
}

_id_54D4( var_0 )
{
    thread maps\mp\mp_raid_bulge_aud::_id_54E4();
}

_id_0BF8( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 9, 70, 1, 2, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignettealliesplayercameramix( 1 );
}

_id_0BF9( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 40, 3, 3, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignettealliesplayercameramix( 2 );
}

_id_0BFA( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 300, 10, 10, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 6, 900, 1, 2, 0.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignettealliesplayercameramix( 3 );
}

_id_0C00( var_0 )
{
    self endon( "death" );
    var_1 = 0;
    var_2 = 1;

    for (;;)
    {
        self waittill( var_0, var_3 );

        switch ( var_3 )
        {
            case "breath":
                if ( var_1 < var_2 )
                {
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_cold_breath_emitter" ), self, "j_head" );
                    var_1++;
                }

                break;
        }
    }
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_bulge_axis_start_player01", "mp_raids_bulge_axis_start_player02", "mp_raids_bulge_axis_start_player03", "mp_raids_bulge_axis_start_player04", "mp_raids_bulge_axis_start_player05", "mp_raids_bulge_axis_start_player06" ];
    var_1 = [ "mp_raids_bulge_axis_start_cam01", "mp_raids_bulge_axis_start_cam02", "mp_raids_bulge_axis_start_cam03", "mp_raids_bulge_axis_start_cam04", "mp_raids_bulge_axis_start_cam05" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482, ::_id_1483 ];
    level._id_54D0["axis"]._id_08F2 = "attackers";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_start", "script_noteworthy" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 25.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_765B = ::_id_54DD;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
    level._id_54D0["axis"]._id_6F27 = 1;
    level._id_54D0["axis"]._id_73E6 = ::_id_54DC;
}

_id_54E1()
{
    var_0 = level._id_54D0["axis"].origin;
    var_1 = level._id_54D0["axis"].angles;
    var_2 = spawn( "script_model", var_0 );
    var_2._id_267E = [ 4, 1, 4, 4, 4, 0 ];
    var_2 _meth_84C7( var_2._id_267E, "axis" );
    var_2 _meth_8495( "mp_raids_bulge_axis_start_commander", var_0, var_1 );
    var_2 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_3 = [ "mp_raids_bulge_axis_start_soldier01", "mp_raids_bulge_axis_start_soldier02", "mp_raids_bulge_axis_start_soldier03", "mp_raids_bulge_axis_start_soldier04", "mp_raids_bulge_axis_start_soldier05", "mp_raids_bulge_axis_start_soldier06", "mp_raids_bulge_axis_start_soldier07", "mp_raids_bulge_axis_start_soldier08", "mp_raids_bulge_axis_start_soldier09", "mp_raids_bulge_axis_start_soldier10" ];
    var_4 = [];

    for ( var_5 = 0; var_5 < var_3.size; var_5++ )
    {
        var_6 = spawn( "script_model", var_0 );
        var_6._id_267E = [ 2, 1, 2, 2, 2, 0 ];
        var_6 _meth_84C7( var_6._id_267E, "axis" );
        var_6 _meth_8495( var_3[var_5], var_0, var_1 );
        var_6 thread _id_0502::_id_8C21( game["attackers"], 0 );
        var_4[var_4.size] = var_6;
    }

    var_7 = spawn( "script_model", var_0 );
    var_7 setmodel( "foliage_s2_blg_pine_tree_tall_02_artillery_01_anim" );
    var_7 _meth_8495( "mp_raids_bulge_axis_start_tree01", var_0, var_1 );
    var_7 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_8 = [ "mp_raids_bulge_axis_start_tank01", "mp_raids_bulge_axis_start_tank02", "mp_raids_bulge_axis_start_tank03" ];
    var_9 = [ "vehicle_ger_tank_king_tiger_mp_snow_02", "vehicle_ger_tank_king_tiger_mp_snow_01", "vehicle_ger_tank_king_tiger_mp_snow_03" ];
    var_10 = [];
    var_11 = [];

    for ( var_12 = 0; var_12 < var_8.size; var_12++ )
    {
        var_13 = spawn( "script_model", var_0 );
        var_13 setmodel( var_9[var_12] );
        var_13._id_56E8 = 1;
        var_13 _meth_8495( var_8[var_12], var_0, var_1 );
        _id_0502::_id_09FF( var_13, game["attackers"] );
        var_13 thread _id_0502::_id_8C21( game["attackers"], 0 );
        var_10[var_10.size] = var_13;
        _func_147( common_scripts\utility::_id_44F5( "raid_bulge_tiger_tread_snow_viz" ), var_13, "tag_wheel_back_left" );
        _func_147( common_scripts\utility::_id_44F5( "raid_bulge_tiger_tread_snow_viz" ), var_13, "tag_wheel_back_right" );
        var_14 = spawn( "script_model", var_0 );
        var_14 setmodel( "npc_ger_mg42_tigerii_bucket_mp_snow" );
        var_14 thread _id_0502::_id_8C21( game["attackers"], 0 );
        var_14 _meth_8055( var_13, "TAG_TURRET_4", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_11[var_11.size] = var_14;
    }

    var_15 = [ "ger_mortar_static", "ger_mortar_static", "ger_mortar_static", "ger_mortar_static", "ger_mortar_static", "ger_mortar_static", "ger_mortar_crate_01", "ger_mortar_crate_01", "ger_mortar_crate_01", "ger_mortar_crate_01", "ger_mortar_crate_01", "ger_mortar_crate_01", "npc_ger_mortar_round", "npc_ger_mortar_round", "npc_ger_mortar_round", "npc_ger_mortar_round", "npc_ger_mortar_round", "npc_ger_mortar_round" ];
    var_16 = [ "j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4", "j_prop_5", "j_prop_6", "j_prop_7", "j_prop_8", "j_prop_9", "j_prop_10", "j_prop_11", "j_prop_12", "j_prop_13", "j_prop_14", "j_prop_15", "j_prop_16", "j_prop_17", "j_prop_18" ];
    var_17 = spawn( "script_model", var_0 );
    var_17 setmodel( "genericprop_x30" );
    var_17 _meth_8495( "mp_raids_bulge_axis_start_artillery", var_0, var_1, "prop_rig" );
    var_17 thread _id_1485( "prop_rig" );
    var_18 = [];

    for ( var_19 = 0; var_19 < var_15.size; var_19++ )
    {
        var_20 = spawn( "script_model", var_0 );
        var_20 setmodel( var_15[var_19] );
        var_20 _meth_8055( var_17, var_16[var_19], ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_18[var_18.size] = var_20;
    }

    level._id_1484 = spawnstruct();
    level._id_1484._id_253D = var_2;
    level._id_1484._id_8F0A = var_4;
    level._id_1484._id_9D3B = var_7;
    level._id_1484._id_97C5 = var_10;
    level._id_1484._id_9F96 = var_11;
    level._id_1484._id_7786 = var_17;
    level._id_1484._id_778F = var_18;
    _id_08B5( 200 );
}

_id_54DC( var_0 )
{
    thread maps\mp\mp_raid_bulge_aud::_id_54E5();
}

_id_54DB()
{
    self _meth_805C();

    if ( isdefined( self._id_9EDD ) )
        self._id_9EDD _meth_805C();

    if ( isdefined( self._id_3850 ) )
        self._id_3850 _meth_805C();

    if ( isdefined( self._id_9FA1 ) )
        self._id_9FA1 _meth_805C();
}

_id_54E0( var_0 )
{
    thread _id_0502::_id_8C21( var_0 );

    if ( isdefined( self._id_9EDD ) )
        self._id_9EDD thread _id_0502::_id_8C21( var_0 );

    if ( isdefined( self._id_3850 ) )
        self._id_3850 thread _id_0502::_id_8C21( var_0 );

    if ( isdefined( self._id_9FA1 ) )
        self._id_9FA1 thread _id_0502::_id_8C21( var_0 );
}

_id_54DF()
{
    _id_0502::_id_8C20();

    if ( isdefined( self._id_9EDD ) )
        self._id_9EDD _id_0502::_id_8C20();

    if ( isdefined( self._id_3850 ) )
        self._id_3850 _id_0502::_id_8C20();

    if ( isdefined( self._id_9FA1 ) )
        self._id_9FA1 _id_0502::_id_8C20();
}

_id_54DA()
{
    while ( !isdefined( level._id_9601 ) || !isdefined( level._id_9604 ) || !isdefined( level._id_9607 ) )
        waitframe();

    if ( maps\mp\_utility::gameflag( "prematch_done" ) )
        return;

    level._id_9601 _id_54DB();
    level._id_9604 _id_54DB();
    level._id_9607 _id_54DB();

    while ( !isdefined( level._id_79AE ) || !isdefined( level._id_79AE._id_08DB ) || level._id_79AE._id_08DB.size < 2 )
        waitframe();

    foreach ( var_1 in level._id_79AE._id_08DB )
    {
        if ( isdefined( var_1._id_383C ) )
            var_1._id_383C _id_04FF::_id_860F( 1 );
    }

    level._id_9601 _id_54DB();
    level._id_9604 _id_54DB();
    level._id_9607 _id_54DB();
    level waittill( "allies_intro_cleanup" );

    foreach ( var_1 in level._id_79AE._id_08DB )
    {
        if ( isdefined( var_1._id_383C ) )
            var_1._id_383C _id_04FF::_id_8612( game["defenders"], 1 );
    }

    level._id_9601 _id_54E0( game["defenders"] );
    level._id_9604 _id_54E0( game["defenders"] );
    level._id_9607 _id_54E0( game["defenders"] );
    level waittill( "axis_intro_cleanup" );

    foreach ( var_1 in level._id_79AE._id_08DB )
    {
        if ( isdefined( var_1._id_383C ) )
            var_1._id_383C _id_04FF::_id_8611( 1 );
    }

    level._id_9601 _id_54DF();
    level._id_9604 _id_54DF();
    level._id_9607 _id_54DF();
}

_id_147F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.5, 120, 1, 1, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignetteaxisplayercameramix( 1 );
}

_id_1480( var_0 )
{
    thread _id_A47B( self );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.7, 210, 1, 1, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignetteaxisplayercameramix( 2 );
}

_id_1481( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 120, 1, 1, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignetteaxisplayercameramix( 3 );
}

_id_1482( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 25, 30.5, 3, 3, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignetteaxisplayercameramix( 4 );
}

_id_1483( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3.25, 1570, 1, 1, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_bulge_aud::introvignetteaxisplayercameramix( 5 );
}

_id_54DD()
{
    level notify( "axis_intro_cleanup" );

    foreach ( var_1 in level._id_1484._id_97C5 )
    {
        _id_0502::_id_7D03( var_1 );
        var_1 _meth_805C();
    }

    foreach ( var_4 in level._id_1484._id_9F96 )
        var_4 _meth_805C();

    _id_2A79( [ 200 ], 0 );
}

_id_54D9()
{
    level._id_1484._id_253D delete();
    common_scripts\utility::_id_0F71( level._id_1484._id_8F0A, ::delete );
    level._id_1484._id_9D3B delete();
    common_scripts\utility::_id_0F71( level._id_1484._id_9F96, ::delete );
    common_scripts\utility::_id_0F71( level._id_1484._id_97C5, ::delete );
    level._id_1484._id_7786 delete();
    common_scripts\utility::_id_0F71( level._id_1484._id_778F, ::delete );
    level._id_1484 = undefined;
}

_id_1485( var_0 )
{
    self endon( "death" );
    var_1 = [ "j_prop_19", "j_prop_22", "j_prop_20", "j_prop_23", "j_prop_21", "j_prop_24" ];
    var_2 = 0;

    for (;;)
    {
        self waittill( var_0, var_3 );

        switch ( var_3 )
        {
            case "fire_artillery":
                if ( var_2 < var_1.size )
                {
                    var_4 = var_1[var_2];
                    var_2++;
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_60mm_mortar_muzzle" ), self, var_4 );
                }
                else
                {
                    var_4 = var_1[randomint( var_1.size )];
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_60mm_mortar_muzzle" ), self, var_4 );
                }

                break;
        }
    }
}

_id_7FB4()
{
    level thread _id_7FDC();
    level thread _id_7FDE();
}

_id_7FDC()
{
    var_0 = common_scripts\utility::_id_46B5( "anim_loc_vignette_bridge", "script_noteworthy" );

    if ( !isdefined( var_0.origin ) )
        var_0.origin = ( 0, 0, 0 );

    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_1 = spawn( "script_model", var_0.origin );
    var_1 setmodel( "rblg_bridge_destruct_vista_02_anim" );
    var_1 _meth_8495( "mp_raids_bulge_vista_bridge_preidle", var_0.origin, var_0.angles );
    level waittill( "vista_bridge_destroy" );
    _id_A48F();
    thread _id_7FDD();
    wait 0.6;
    var_2 = 11.5;
    var_1 thread _id_04B4::_id_A476();
    var_1 _meth_8495( "mp_raids_bulge_vista_bridge_start", var_0.origin, var_0.angles );
    wait( var_2 );
    var_1 _meth_8495( "mp_raids_bulge_vista_bridge_idle", var_0.origin, var_0.angles );
}

_id_7FDD()
{
    wait 2.5;
    thread _id_0506::_id_A618( "vista_bridge1" );
    thread _id_0506::_id_A618( "vista_bridge2" );
}

_id_7FDE()
{
    var_0 = common_scripts\utility::_id_46B5( "anim_loc_midpoint", "targetname" );

    if ( !isdefined( var_0.origin ) )
        var_0.origin = ( 0, 0, 0 );

    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    level waittill( "runObjectiveMultiEscortComplete" );
    var_1 = "vista_trucks";
    wait 2;
    var_2 = _id_90B8( var_0, "mp_raids_bulge_obj02truckpath_idle", "mp_raids_bulge_obj02truckpath_driver01_idle", var_1 );
    var_3 = _id_90B8( var_0, "mp_raids_bulge_obj02truckpath_truck02_idle", "mp_raids_bulge_obj02truckpath_driver02_idle", var_1 );
    var_4 = _id_90B8( var_0, "mp_raids_bulge_obj02truckpath_truck03_idle", "mp_raids_bulge_obj02truckpath_driver03_idle", var_1 );
    level waittill( "runObjectiveTankRefuelComplete" );
    var_2 thread _id_2D59( var_1 );
    var_3 thread _id_2D59( var_1 );
    var_4 thread _id_2D59( var_1 );
}

_id_90B8( var_0, var_1, var_2, var_3 )
{
    var_4 = spawn( "script_model", var_0.origin );
    var_4 setmodel( "vehicle_ger_trans_opel_blitz_snow" );
    var_4 _meth_8495( var_1, var_0.origin, var_0.angles, var_3 );
    var_4._id_56E8 = 1;
    var_4 thread maps\mp\mp_raid_bulge_aud::_id_A57E( var_4 );
    var_5 = spawn( "script_model", var_0.origin );
    var_5 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
    var_5 _meth_8495( var_2, var_0.origin, var_0.angles );
    var_4._id_33F3 = var_5;
    return var_4;
}

_id_2D59( var_0 )
{
    self waittillmatch( var_0, "end" );
    _id_0502::_id_7D03( self );
    self._id_33F3 delete();
    self delete();
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_bulge_allieswin_cam01", "mp_raids_bulge_allieswin_cam02", "mp_raids_bulge_allieswin_cam03", "mp_raids_bulge_allieswin_cam04", "mp_raids_bulge_allieswin_camhold" ];
    var_1 = [ ::_id_0C08, ::_id_0C09, ::_id_0C0A, ::_id_0C0B, ::_id_0C0C ];
    level._id_6C86["allies"]._id_08F2 = "defenders";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_allies_win", "script_noteworthy" );
    level._id_6C86["allies"]._id_8097 = 7.0;
    level._id_6C86["allies"]._id_1F03 = var_0;
    level._id_6C86["allies"]._id_1F05 = var_1;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
}

_id_6C8D()
{
    var_0 = "vignette_notify";
    _id_08B5( 86 );
    var_1 = level._id_6C86["allies"].origin;
    var_2 = level._id_6C86["allies"].angles;
    var_3 = common_scripts\utility::_id_46B5( "anim_loc_allies_win_destruction", "script_noteworthy" );

    if ( !isdefined( var_3 ) )
        return;

    var_4 = var_3.origin;

    if ( !isdefined( var_4 ) )
        var_4 = ( 0, 0, 0 );

    var_5 = var_3.angles;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    var_6 = _id_04FF::_id_5761( "tank_refuel" );
    _id_6C95();
    var_7 = spawn( "script_model", var_1 );
    var_7 setmodel( "genericprop_x10" );
    var_7 _meth_868E( 0 );
    var_7 _meth_8495( "mp_raids_bulge_allieswin_fx", var_1, var_2, var_0 );
    var_7 thread _id_0C0D( var_0 );
    var_8 = undefined;
    var_9 = undefined;
    var_10 = [];
    var_11 = [];

    if ( var_6 )
    {
        var_8 = spawn( "script_model", var_1 );

        if ( isdefined( level._id_960A ) )
            var_8 setmodel( level._id_960A _meth_83BE() );
        else
            var_8 setmodel( "vehicle_ger_tank_king_tiger_mp_snow_01" );

        var_8._id_56E8 = 1;
        var_8 _meth_868E( 0 );
        var_8 _meth_8495( "mp_raids_bulge_allieswin_tiger01", var_1, var_2, var_0 );
        var_9 = spawn( "script_model", var_1 );
        var_9 setmodel( "npc_ger_mg42_tigerii_bucket_mp_snow" );
        var_9 _meth_8055( var_8, "TAG_TURRET_4", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_9 _meth_868E( 0 );
        var_12 = [ "mp_raids_bulge_allieswin_axis01", "mp_raids_bulge_allieswin_axis02" ];
        var_13 = [ 2, 1, 2, 2, 2, 0 ];

        foreach ( var_15 in var_12 )
        {
            var_16 = spawn( "script_model", var_1 );
            var_16 _meth_84C7( var_13, "axis" );
            var_16 _meth_868E( 0 );
            var_16 _meth_8495( var_15, var_1, var_2 );
            var_17 = spawn( "weapon_mp40_mp", var_1, 1 );
            var_17 _meth_8055( var_16, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_10[var_10.size] = var_16;
            var_11[var_11.size] = var_17;
        }
    }

    var_19 = [ "mp_raids_bulge_allieswin_simbridge", "mp_raids_bulge_allieswin_gatepieces", "mp_raids_bulge_allieswin_leftbridgepieces", "mp_raids_bulge_allieswin_rightbridgepieces" ];
    var_20 = [];

    foreach ( var_15 in var_19 )
    {
        var_22 = spawn( "script_model", var_4 );
        var_22 setmodel( "rblg_bridge_destruct_01_anim" );
        var_22 _meth_868E( 0 );
        var_22 _meth_8495( var_15, var_4, var_5, var_0 );
        var_20[var_20.size] = var_22;
    }

    thread _id_A423();
    var_24 = spawn( "script_model", var_4 );
    var_24 setmodel( "rblg_tower_destruct_01_anim" );
    var_24 _meth_868E( 0 );
    var_24 _meth_8495( "mp_raids_bulge_allieswin_towerpieces", var_4, var_5, var_0 );
    var_20[var_20.size] = var_24;
    var_25 = spawn( "script_model", var_4 );
    var_25 setmodel( "genericprop_x10" );
    var_25 _meth_868E( 0 );
    var_25 _meth_8495( "mp_raids_bulge_allieswin_fx_destruct", var_4, var_5, var_0 );
    var_25 thread _id_0C0D( var_0 );
    var_26 = undefined;
    var_27 = undefined;

    if ( var_6 )
    {
        var_26 = spawn( "script_model", var_4 );

        if ( isdefined( level._id_960A ) )
            var_26 setmodel( level._id_960A _meth_83BE() );
        else
            var_26 setmodel( "vehicle_ger_tank_king_tiger_mp_snow_01" );

        var_26._id_56E8 = 1;
        var_26 _meth_868E( 0 );
        var_26 _meth_8495( "mp_raids_bulge_allieswin_tiger01_destruct", var_4, var_5, var_0 );
        var_26 thread _id_A46D( var_0 );
        var_27 = spawn( "script_model", var_4 );
        var_27 setmodel( "npc_ger_mg42_tigerii_bucket_mp_snow" );
        var_27 _meth_8055( var_26, "TAG_TURRET_4", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_27 _meth_868E( 0 );
    }

    thread _id_A424();
    level._id_0C70 = spawnstruct();
    level._id_0C70._id_778D = var_7;
    level._id_0C70._id_1C2C = var_20;
    level._id_0C70._id_778E = var_25;

    if ( var_6 )
    {
        level._id_0C70._id_97BD = 1;
        level._id_0C70._id_9600 = var_8;
        level._id_0C70._id_9EDD = var_9;
        level._id_0C70._id_8F0A = var_10;
        level._id_0C70._id_A9E7 = var_11;
        level._id_0C70._id_9782 = var_26;
        level._id_0C70._id_9F72 = var_27;
    }
}

_id_6C8B()
{
    var_0 = level._id_0C70._id_778D;
    var_1 = level._id_0C70._id_1C2C;
    var_2 = level._id_0C70._id_778E;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = level._id_0C70._id_97BD;

    if ( common_scripts\utility::_id_562E( var_9 ) )
    {
        var_3 = level._id_0C70._id_9600;
        var_4 = level._id_0C70._id_9EDD;
        var_5 = level._id_0C70._id_8F0A;
        var_6 = level._id_0C70._id_A9E7;
        var_7 = level._id_0C70._id_9782;
        var_8 = level._id_0C70._id_9F72;
    }

    level._id_0C70 = undefined;
    var_0 delete();
    common_scripts\utility::_id_0F71( var_1, ::delete );
    var_2 delete();

    if ( common_scripts\utility::_id_562E( var_9 ) )
    {
        var_4 delete();
        var_3 delete();
        common_scripts\utility::_id_0F71( var_6, ::delete );
        common_scripts\utility::_id_0F71( var_5, ::delete );
        var_8 delete();
        var_7 delete();
    }
}

_id_0C08( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 230, 3, 3, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0C09( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 850, 3, 3, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0C0A( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 300, 3, 3, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0C0B( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6, 1225, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0C0C( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6, 1225, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0C0D( var_0 )
{
    self endon( "death" );
    var_1 = [ "j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4", "j_prop_5" ];
    var_2 = 0;
    _id_08B5( 92 );

    for (;;)
    {
        self waittill( var_0, var_3 );

        switch ( var_3 )
        {
            case "fire_artillery":
                if ( var_2 < var_1.size )
                {
                    var_4 = var_1[var_2];
                    var_2++;
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_bridge_explosion_a" ), self, var_4 );
                }
                else
                {
                    var_4 = var_1[randomint( var_1.size )];
                    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_bridge_explosion_a" ), self, var_4 );
                }

                break;
        }
    }
}

_id_A46D( var_0 )
{
    self waittillmatch( var_0, "splash" );
    _id_08B5( 87 );
}

_id_A424()
{
    _id_08B5( 91 );
    wait 3;
    _id_08B5( 88 );
    _id_08B5( 85 );
}

_id_A423()
{
    wait 2.5;
    _id_08B5( 89 );
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_bulge_axiswin_cam01", "mp_raids_bulge_axiswin_cam02", "mp_raids_bulge_axiswin_camhold" ];
    var_1 = [ ::_id_1489, ::_id_148A, ::_id_148B ];
    level._id_6C86["axis"]._id_08F2 = "attackers";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_win", "script_noteworthy" );
    level._id_6C86["axis"]._id_8097 = 7.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
}

_id_6C94()
{
    var_0 = level._id_6C86["axis"].origin;
    var_1 = level._id_6C86["axis"].angles;
    var_2 = getentarray( "axis_win_outro_delete", "targetname" );

    foreach ( var_4 in var_2 )
        var_4 _id_0502::_id_7997();

    _id_6C95();
    var_6 = [];
    var_7 = [];

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_6[var_8] = [ 2, 1, 2, 2, 2, 0 ];
        var_7[var_8] = [ 2, 1, 2, 2, 2, 0 ];
    }

    var_9 = _id_0502::_id_4627( game["attackers"] );
    var_9 = common_scripts\utility::array_randomize( var_9 );

    for ( var_8 = 0; var_8 < var_9.size; var_8++ )
        var_6[var_8] = var_9[var_8]._id_267E;

    var_10 = [ "mp_raids_bulge_axiswin_axis01", "mp_raids_bulge_axiswin_axis02", "mp_raids_bulge_axiswin_axis03", "mp_raids_bulge_axiswin_axis04", "mp_raids_bulge_axiswin_axis05", "mp_raids_bulge_axiswin_axis06" ];
    var_11 = [ "mp_raids_bulge_axiswin_allies01", "mp_raids_bulge_axiswin_allies02", "mp_raids_bulge_axiswin_allies03", "mp_raids_bulge_axiswin_allies04", "mp_raids_bulge_axiswin_allies05", "mp_raids_bulge_axiswin_allies06" ];
    var_12 = [];
    var_13 = [];

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_14 = spawn( "script_model", var_0 );
        var_14 _meth_84C7( var_6[var_8], "axis" );

        if ( var_8 < var_9.size )
        {
            var_15 = var_9[var_8] _id_0505::_id_470D( "m1garand_mp" );

            if ( var_15 != "none" )
            {
                var_16 = "weapon_" + var_15;
                var_17 = spawn( var_16, ( 0, 0, 0 ), 1 );
                var_17 _meth_8055( var_14, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                var_13[var_13.size] = var_17;
            }
        }
        else
        {
            var_17 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
            var_17 _meth_8055( var_14, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_13[var_13.size] = var_17;
        }

        var_14 _meth_8495( var_10[var_8], var_0, var_1 );
        var_12[var_8] = var_14;
    }

    var_18 = [];

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_14 = spawn( "script_model", var_0 );
        var_14 _meth_84C7( var_7[var_8], "allies" );
        var_14 _meth_8495( var_11[var_8], var_0, var_1 );
        var_18[var_8] = var_14;
    }

    var_19 = [ "mp_raids_bulge_axiswin_truck01", "mp_raids_bulge_axiswin_truck02", "mp_raids_bulge_axiswin_truck03" ];
    var_20 = [];

    for ( var_8 = 0; var_8 < 3; var_8++ )
    {
        var_21 = spawn( "script_model", var_0 );
        var_21 setmodel( "vehicle_ger_trans_opel_blitz" );
        var_21 _meth_8495( var_19[var_8], var_0, var_1 );
        var_20[var_8] = var_21;
    }

    var_22 = spawn( "script_model", var_0 );

    if ( isdefined( level._id_960A ) )
        var_22 setmodel( level._id_960A _meth_83BE() );
    else
        var_22 setmodel( "vehicle_ger_tank_king_tiger_mp_snow_01" );

    var_22._id_56E8 = 1;
    var_22 _meth_8495( "mp_raids_bulge_axiswin_tiger01", var_0, var_1 );
    var_23 = spawn( "script_model", var_0 );
    var_23 setmodel( "npc_ger_mg42_tigerii_bucket_mp_snow" );
    var_23 _meth_8055( var_22, "TAG_TURRET_4", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    level notify( "show_plunger" );
    level._id_148C = spawnstruct();
    level._id_148C._id_148D = var_12;
    level._id_148C._id_148F = var_13;
    level._id_148C._id_0BEB = var_18;
    level._id_148C._id_9E03 = var_20;
    level._id_148C._id_9600 = var_22;
    level._id_148C._id_9EDD = var_23;
}

_id_6C92()
{
    var_0 = level._id_148C._id_148D;
    var_1 = level._id_148C._id_148F;
    var_2 = level._id_148C._id_0BEB;
    var_3 = level._id_148C._id_9E03;
    var_4 = level._id_148C._id_9600;
    var_5 = level._id_148C._id_9EDD;
    level._id_148C = undefined;
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    var_5 delete();
    var_4 delete();
    var_6 = getentarray( "axis_win_outro_delete", "targetname" );

    foreach ( var_8 in var_6 )
        var_8 _id_0502::_id_79C6();
}

_id_6C95()
{
    if ( isdefined( level._id_960A ) )
    {
        level._id_960A _meth_805C();

        if ( isdefined( level._id_960A._id_9EDD ) )
            level._id_960A._id_9EDD _meth_805C();

        _id_0502::_id_7D03( level._id_960A );
    }

    if ( isdefined( level._id_9601 ) )
        _id_0502::_id_7D03( level._id_9601 );

    if ( isdefined( level._id_9604 ) )
        _id_0502::_id_7D03( level._id_9604 );

    if ( isdefined( level._id_9607 ) )
        _id_0502::_id_7D03( level._id_9607 );
}

_id_1489( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6, 55, 10, 10, 0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_148A( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6.5, 130, 3, 3, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 5, 560, 1, 2, 2.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_148B( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 560, 1, 2, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_7F6C()
{
    var_0 = getentarray( "vignette_plunger", "targetname" );
    common_scripts\utility::_id_0FB2( var_0, _id_0502::_id_7997 );
    level waittill( "show_plunger" );
    common_scripts\utility::_id_0FB2( var_0, _id_0502::_id_79C6 );
}

_id_7F7D()
{
    thread _id_7FCD();
}

_id_7FCF()
{
    _func_2E9( "A", "A", "A" );
    thread _id_7CF9();
    maps\mp\_utility::gameflagwait( "raid_objective_a_complete" );
    _id_0502::_id_90A7( "C", "B", 20, "C", "C" );
    maps\mp\_utility::gameflagwait( "raid_objective_b_complete" );
    level waittill( "bridge_escort_checkpoint_1" );
    _id_0502::_id_90A4( "G", "W" );
    level waittill( "bridge_escort_checkpoint_2" );
    _id_0502::_id_90A4( "F", "D" );
    level waittill( "bridge_escort_checkpoint_3" );
    _id_0502::_id_90A4( "E", "E" );
    level waittill( "bridge_escort_checkpoint_4" );
    _id_0502::_id_90A4( "E", "H" );
}

_id_7CF9()
{
    level endon( "raid_objective_a_complete" );
    var_0 = _id_04FF::_id_6937( "tank_escort_1" );
    var_1 = _id_04FF::_id_6937( "tank_escort_2" );
    var_2 = _id_04FF::_id_6937( "tank_escort_3" );
    var_3 = level common_scripts\utility::_id_A716( var_0, var_1, var_2 );

    if ( var_3 == var_0 )
        _id_0502::_id_90A4( undefined, "X" );
    else if ( var_3 == var_1 )
        _id_0502::_id_90A4( undefined, "Y" );
    else
        _id_0502::_id_90A4( undefined, "Z" );
}

_id_7F89()
{
    waittillframeend;
    _id_92FD();
    _id_27D1( "ObjectiveA", ::_id_92BB );
    _id_27D1( "ObjectiveB", ::_id_92BC );
    _id_27D1( "ObjectiveC", ::_id_92BD );
    _id_27D1( "ObjectiveC1", ::_id_92BE );
    _id_27D1( "ObjectiveC2", ::_id_92BF );
    _id_27D1( "ObjectiveC3", ::_id_92C0 );
    _id_27D1( "ObjectiveC4", ::startboundries_objectivec_chk4 );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_20C5( "ObjectiveA" );
    maps\mp\_utility::gameflagwait( "raid_objective_a_complete" );
    _id_20C5( "ObjectiveB" );
    maps\mp\_utility::gameflagwait( "raid_objective_b_complete" );
    _id_20C5( "ObjectiveC" );
    maps\mp\_utility::gameflagwait( "raid_objective_c1_complete" );
    _id_20C5( "ObjectiveC1" );
    maps\mp\_utility::gameflagwait( "raid_objective_c2_complete" );
    _id_20C5( "ObjectiveC2" );
    maps\mp\_utility::gameflagwait( "raid_objective_c3_complete" );
    _id_20C5( "ObjectiveC3" );
    maps\mp\_utility::gameflagwait( "raid_objective_c4_complete" );
    _id_20C5( "ObjectiveC4" );
}

_id_92BB()
{
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_863D( "allies_B", "active", 5 );
    _id_04F4::_id_863D( "allies_C1", "active", 5 );
    _id_04F4::_id_863D( "allies_C2", "active", 5 );
    _id_04F4::_id_863D( "allies_C3", "active", 5 );
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
}

_id_92BC()
{
    level thread _id_04F4::_id_9C77( "axis_B", 20 );
    _id_04F4::_id_863D( "allies_A", "inactive" );
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    _id_04F4::_id_7D4E();
}

_id_92BD()
{
    level thread _id_04F4::_id_9C77( "axis_C", 20 );
    _id_04F4::_id_8BEF( [ "allies_B", "axis_C" ] );
    _id_04F4::_id_7D4E();
}

_id_92BE()
{
    level thread _id_04F4::_id_9C77( "axis_C1", 20 );
    _id_04F4::_id_863D( "allies_B", "inactive" );
    _id_04F4::_id_8BEF( [ "allies_C1", "axis_C1" ] );
    _id_04F4::_id_7D4E();
}

_id_92BF()
{
    level thread _id_04F4::_id_9C77( "axis_C2", 20 );
    _id_04F4::_id_863D( "allies_C1", "inactive" );
    _id_04F4::_id_8BEF( [ "allies_C2", "axis_C2" ] );
    _id_04F4::_id_7D4E();
}

_id_92C0()
{
    level thread _id_04F4::_id_9C77( "axis_C3", 20 );
    _id_04F4::_id_863D( "allies_C2", "inactive" );
    _id_04F4::_id_8BEF( [ "allies_C3", "axis_C3" ] );
    _id_04F4::_id_7D4E();
}

startboundries_objectivec_chk4()
{
    level thread _id_04F4::_id_9C77( "axis_C4", 20 );
    _id_04F4::_id_8BEF( [ "allies_C3", "axis_C4" ] );
    _id_04F4::_id_7D4E();
}

_id_92FD()
{
    if ( isdefined( level._id_792A ) )
    {

    }

    level._id_792A = spawnstruct();
    level._id_792A._id_2951 = "NO_BOUNDARY_ACTIVE";
    level._id_792A._id_7BE0 = [];
    _id_27D1( "NO_BOUNDARY_ACTIVE", undefined, undefined );
}

_id_20C5( var_0 )
{
    if ( !isdefined( level._id_792A ) )
    {

    }

    if ( !isdefined( level._id_792A._id_7BE0[var_0] ) )
        return;

    if ( level._id_792A._id_2951 != var_0 )
    {
        var_1 = level._id_792A._id_7BE0[level._id_792A._id_2951];

        if ( isdefined( var_1._id_36B1 ) )
            [[ var_1._id_36B1 ]]();

        var_2 = level._id_792A._id_7BE0[var_0];

        if ( isdefined( var_2._id_92C1 ) )
            [[ var_2._id_92C1 ]]();
    }
}

_id_27D1( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_792A ) )
        _id_92FD();

    var_3 = spawnstruct();
    var_3.name = var_0;
    var_3._id_92C1 = var_1;
    var_3._id_36B1 = var_2;
    level._id_792A._id_7BE0[var_0] = var_3;
}

_id_7FB5()
{

}

_id_7FDB()
{
    level._id_7961 = [];
    waittillframeend;
    thread _id_A483();
    thread _id_A489();
    thread _id_A48A();
    thread _id_A48B();
    thread _id_A487();
    thread _id_A484();
    thread _id_A486();
    thread _id_A480();
    thread _id_A485();
}

_id_08B5( var_0 )
{
    common_scripts\_exploder::exploder( var_0 );
    level._id_7961[level._id_7961.size] = var_0;
}

_id_2A79( var_0, var_1 )
{
    foreach ( var_3 in var_0 )
    {
        if ( common_scripts\utility::_id_0F79( level._id_7961, var_3 ) )
        {
            common_scripts\_exploder::_id_2A6D( var_3, undefined, var_1 );
            level._id_7961 = common_scripts\utility::_id_0F93( level._id_7961, var_3 );
            wait 0.1;
        }
    }
}

_id_A483()
{
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_08B5( 210 );
}

#using_animtree("raids");

_id_A489()
{
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = _func_18E( "tree_fall_01", "targetname" );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_preidle" );
        wait 35;
        _id_08B5( 50 );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_start" );
        wait( _func_065( %mp_raids_bulge_obj01treefall_tree01_start ) );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_idle" );
    }
}

_id_A48A()
{
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = _func_18E( "tree_fall_02", "targetname" );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_preidle" );
        level waittill( "runObjectiveMultiEscortComplete" );
        wait 5;
        _id_08B5( 56 );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_start" );
        wait( _func_065( %mp_raids_bulge_obj01treefall_tree01_start ) );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_idle" );
    }
}

_id_A48B()
{
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = _func_18E( "tree_fall_03", "targetname" );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_preidle" );
        level waittill( "tree_03" );
        _id_08B5( 53 );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_start" );
        wait( _func_065( %mp_raids_bulge_obj01treefall_tree01_start ) );
        var_0 _meth_8278( "mp_raids_bulge_obj01treefall_tree01_idle" );
    }
}

_id_A487()
{
    level endon( "transition_1_finished" );
    level waittill( "tent_crush_01" );
}

_id_A484()
{
    level waittill( "runObjectiveMultiEscortComplete" );
    _id_2A79( [ 200, 210 ], 0 );
    _id_08B5( 220 );
}

_id_A486()
{
    level waittill( "runObjectiveTankRefuelComplete" );
    _id_2A79( [ 200, 210 ], 0 );
    _id_08B5( 230 );
}

_id_A480()
{
    level waittill( "runObjectiveBridgeSecureComplete" );
    _id_2A79( [ 200, 210, 220, 230 ], 0 );
    _id_2A79( [ 21, 60, 63, 65 ], 0 );
    _id_08B5( 240 );
}

_id_A485()
{
    level waittill( "game_ended" );
    _id_2A79( [ 200, 210, 220, 230, 240 ], 0 );
    _id_2A79( [ 21, 60, 63, 65 ], 0 );
}

_id_A47A()
{
    var_0 = 10;
    var_1 = 12;
    var_2 = 30;

    for ( var_3 = 0; var_3 < var_0; var_3++ )
    {
        var_4 = var_2 + randomint( var_1 );
        common_scripts\_exploder::exploder( var_4 );
        wait( _func_0A5( 0.25, 0.85 ) );
    }
}

_id_A47B( var_0 )
{
    _id_08B5( 10 );
    _func_14D( common_scripts\utility::_id_44F5( "raid_bulge_intro_cut_snow" ), var_0, "tag_origin", var_0 );
}

_id_A47D()
{
    _id_08B5( 70 );
}

_id_A48F()
{
    _id_08B5( 80 );
}

_id_A47C()
{
    _id_08B5( 90 );
}

_id_7FC0()
{
    level endon( "game_ended" );
    waittillframeend;
    thread _id_0898();
    thread _id_2063();
    thread _id_9E02();
    thread _id_68F9();
    _id_7FBE();
    _id_0502::_id_7B35();
    _id_0504::_id_7986();
    thread _id_97EB();
    wait 0.1;
    _id_7FC1();
    _id_0502::_id_7B35();
    _id_7FBD();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

_id_7FBE()
{
    level notify( "runObjectiveMultiEscort" );
    _id_04FF::_id_6972( "escort_tanks" );
    _id_97E8();
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = _id_0502::_id_6514();
    _id_0502::_id_86DE( _id_0501::_id_4647( "escort3x_objectiveTime" ), 1 );
    level thread _id_7FA0();
    _id_04FF::_id_6982( "escort_tanks" );
    thread _id_04FF::_id_2CDA( 0.5, ( -6389, 2817, 379 ) );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "escort_tanks" );
    maps\mp\_utility::gameflagset( "raid_objective_a_complete" );
    level notify( "runObjectiveMultiEscortComplete" );
}

_id_7FA0()
{
    level endon( "escort_tanks" );
    level waittill( "objectiveComplete", var_0 );

    if ( var_0 == "tank_escort_1" || var_0 == "tank_escort_2" || var_0 == "tank_escort_3" )
    {
        _id_04F3::_id_79CE( game["music"]["stinger_pos"], game["attackers"] );
        _id_04F3::_id_79CE( game["music"]["stinger_neg"], game["defenders"] );
    }
}

_id_97DD()
{
    var_0 = _func_1DB( level._id_9601.target, "targetname" );
    var_1 = _func_1DB( level._id_9604.target, "targetname" );
    var_2 = _func_1DB( level._id_9607.target, "targetname" );
    var_0 thread _id_97C2();
    var_1 thread _id_97C2();
    var_2 thread _id_97C2();
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;

    for (;;)
    {
        var_6 = level common_scripts\utility::_id_A715( "checkpoint_1_1", "checkpoint_1_2", "checkpoint_1_3" );

        if ( var_6 == "checkpoint_1_1" )
            var_3 = 1;
        else if ( var_6 == "checkpoint_1_2" )
            var_4 = 1;
        else
            var_5 = 1;

        if ( var_3 == 1 && var_4 == 1 && var_5 == 1 )
            break;
    }

    _id_20C5( "ObjectiveA1" );
}

_id_97C1( var_0 )
{
    self waittill( "trigger", var_1 );
    level notify( self._id_8260 );
}

_id_97C2()
{
    var_0 = self;

    for ( var_1 = 1; isdefined( var_0 ); var_0 = _func_1DB( var_0.target, "targetname" ) )
    {
        if ( !var_1 )
        {
            if ( isdefined( var_0._id_8260 ) )
                var_0 thread _id_97C1();
        }

        if ( !isdefined( var_0.target ) )
            break;

        var_1 = 0;
    }
}

_id_97EB()
{
    level endon( "transition_1_finished" );
    var_0 = _id_04FF::_id_5761( "tank_escort_1" );
    var_1 = _id_04FF::_id_5761( "tank_escort_2" );
    var_2 = _id_04FF::_id_5761( "tank_escort_3" );
    var_3 = _func_1DB( "transition_path_1", "targetname" );
    var_4 = _func_1DB( "transition_path_2a", "targetname" );
    var_5 = _func_1DB( "transition_path_2b", "targetname" );
    var_6 = _func_1DB( "transition_path_3", "targetname" );
    var_7 = 1.0;
    var_8 = 2.0;
    level thread _id_97E7();
    level thread _id_97F0();
    level thread _id_97EE();

    if ( var_0 )
    {
        if ( var_1 )
        {
            _id_04FF::_id_6935( "tank_escort_3" );
            _id_97E9( level._id_9601, level._id_9604, var_3, var_5 );
            level notify( "bulge_tank_1_moving" );
            level._id_9607 thread _id_180B();
            wait( var_8 );
            _id_3A55( level._id_960A, level._id_964A );
            level._id_3836 = level._id_9601;
            level notify( "transition_1_started" );
            level._id_960A thread tanktransition_startnewpath( var_3, var_7 );
            var_3 _id_97F2();
            level._id_964A thread tanktransition_startnewpath( var_5, var_7 );
            var_5 _id_97F2();
        }
        else
        {
            _id_04FF::_id_6935( "tank_escort_2" );
            _id_97E9( level._id_9601, level._id_9607, var_3, var_6 );
            level notify( "bulge_tank_1_moving" );
            level._id_9604 thread _id_180B();
            wait( var_8 );
            _id_3A55( level._id_960A, level._id_964A );
            level._id_3836 = level._id_9601;
            level notify( "transition_1_started" );
            level._id_960A thread tanktransition_startnewpath( var_3, var_7 );
            var_3 _id_97F2();
            level._id_964A thread tanktransition_startnewpath( var_6, var_7 );
            var_6 _id_97F2();
        }
    }
    else
    {
        _id_04FF::_id_6935( "tank_escort_1" );
        _id_97E9( level._id_9604, level._id_9607, var_4, var_6 );
        level._id_9601 thread _id_180B();
        wait( var_8 );
        _id_3A55( level._id_960A, level._id_964A );
        level._id_3836 = level._id_9604;
        level notify( "transition_1_started" );
        level._id_960A thread tanktransition_startnewpath( var_4, var_7 );
        var_4 _id_97F2();
        level._id_964A thread tanktransition_startnewpath( var_6, var_7 );
        var_6 _id_97F2();
    }
}

_id_3A55( var_0, var_1 )
{
    if ( var_0._id_291C != var_0._id_693E )
    {
        var_0._id_01C7 = "forward";
        var_0._id_01C1 = "forward";
        var_0 _meth_8281( 200 );
    }

    if ( var_1._id_291C != var_1._id_693E )
    {
        var_1._id_01C7 = "forward";
        var_1._id_01C1 = "forward";
        var_1 _meth_8281( 200 );
    }

    for (;;)
    {
        if ( var_1._id_291C == var_1._id_693E && var_0._id_291C == var_0._id_693E )
            break;

        if ( var_0 _meth_8283() == 0 && var_1 _meth_8283() == 0 )
            break;

        waitframe();
    }
}

_id_97E7()
{

}

_id_97EE()
{
    var_0 = getentarray( "tank_1_to_delete", "targetname" );
    var_1 = common_scripts\utility::_id_46B7( "tank1_to_delete_by_link", "targetname" );
    var_2 = 0;

    foreach ( var_7 in var_1 )
    {
        var_8 = getentarray( var_7.script_exploder, "script_linkname" );

        foreach ( var_10 in var_8 )
        {
            var_0 = common_scripts\utility::_id_0F6F( var_0, var_10 );

            if ( isdefined( var_10._id_0E9E ) )
                var_0 = common_scripts\utility::_id_0F6F( var_0, var_10._id_0E9E );
        }
    }

    if ( !var_2 )
        level waittill( "bulge_tank_1_moving" );

    var_13 = common_scripts\utility::_id_46B5( "tank_1_to_shoot", "targetname" );
    var_14 = undefined;

    if ( isdefined( var_13 ) )
    {
        var_15 = level._id_9601 gettagorigin( "tag_barrel" );
        var_16 = vectornormalize( var_13.origin - var_15 );
        var_14 = var_15 + var_16 * 1200.0;
        level._id_9601._id_9734 = 1;
        level._id_9601 _meth_825B( var_14 );

        while ( !level._id_9601 _id_0503::_id_57FA( var_14 ) )
            waitframe();

        wait 1.0;
        _id_0503::_id_3C22( level._id_9601 );
        wait 0.1;
    }

    _id_08B5( 55 );

    if ( var_0.size != 0 )
    {
        foreach ( var_18 in var_0 )
            var_18 _id_0502::_id_7997();
    }

    if ( isdefined( var_13 ) )
    {
        wait 1.0;
        level._id_9601 _meth_825D();
        level._id_9601._id_9734 = 0;
    }
}

_id_97F0()
{
    level endon( "transition_1_finished" );
    level waittill( "path_1_End" );
    level waittill( "path_1_End" );
    level notify( "transition_1_finished" );
}

_id_97F1( var_0 )
{
    if ( isdefined( self._id_0165 ) )
    {
        var_1 = undefined;

        if ( !var_0 )
            self waittill( "trigger", var_1 );

        if ( isdefined( self._id_8260 ) )
            level notify( self._id_8260 );

        if ( self._id_0165 == "aim" )
        {
            if ( isdefined( self.script_exploder ) )
            {
                var_2 = common_scripts\utility::_id_46B5( self.script_exploder, "script_linkname" );

                if ( isdefined( var_2 ) )
                {
                    var_1._id_9734 = 1;
                    var_1 _meth_825B( var_2.origin );
                }
            }
        }
        else if ( self._id_0165 == "aimStop" )
        {
            var_1 _meth_825D();
            var_1._id_9734 = 0;
        }
        else
            level notify( self._id_0165 );
    }
}

tanktransition_startnewpath( var_0, var_1 )
{
    self._id_01C7 = "forward";
    self._id_01C1 = "forward";
    waitframe();
    self _meth_827C( var_0 );
    self _meth_8293( var_1 );
}

_id_97F2()
{
    var_0 = self;

    for ( var_1 = 1; isdefined( var_0 ); var_0 = _func_1DB( var_0.target, "targetname" ) )
    {
        var_0 thread _id_97F1( var_1 );

        if ( !isdefined( var_0.target ) )
            break;

        var_1 = 0;
    }
}

_id_97E4()
{
    level thread _id_97EF();
    level thread _id_97E5();
    level thread _id_97ED();
}

_id_97E6( var_0, var_1 )
{
    level endon( "transition_1_finished" );
    level waittill( var_0 );
    common_scripts\utility::flag_set( var_1 );
}

_id_97EC( var_0 )
{
    var_1 = common_scripts\utility::_id_46B5( "tank_tread_origin", "targetname" );
    var_2 = var_1.origin;

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    var_3 = var_1.angles;

    if ( !isdefined( var_3 ) )
        var_3 = ( 0, 0, 0 );

    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_tank_treads_hit" ), var_0, "tag_origin" );
    _id_04F3::_id_79CB( "tank_hit_treads_exp", var_2 );
    var_4 = 4.5;
    wait( var_4 );
    _func_148( common_scripts\utility::_id_44F5( "raid_bulge_tank_treads_hit" ), var_0, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_tank_treads_exp" ), var_0, "tag_origin" );
    _id_04F3::_id_79CB( "tank_death_treads_exp", var_2 );
    var_0 _meth_8695( "track_L_" );
    var_5 = spawn( "script_model", var_2 );
    var_5 setmodel( "rblg_ger_tank_tigerii_tread" );
    var_6 = 3.3;
    var_5 _meth_8495( "mp_raids_bulge_tanktreads_treads_start", var_2, var_3 );
    wait( var_6 );
    var_5 _meth_8495( "mp_raids_bulge_tanktreads_treads_idle", var_2, var_3 );
    _id_0502::_id_7D03( var_0, 8.0, 1 );
}

_id_97EA()
{
    var_0 = _func_18E( "sherman_alive", "targetname" );
    var_1 = _func_18E( "sherman_destroyed", "targetname" );

    if ( !isdefined( var_1 ) || !isdefined( var_0 ) )
        return;

    var_1 _id_0502::_id_7997();
    var_2 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_2._id_56E8 = 1;
    waitframe();
    _id_0502::_id_09FF( var_2 );
    level waittill( "transition_1_started" );
    common_scripts\utility::flag_init( "sherman_fire" );
    common_scripts\utility::flag_init( "tiger_fire" );
    level thread _id_97E6( "sherman_fire_node", "sherman_fire" );
    level thread _id_97E6( "tiger_fire_node", "tiger_fire" );
    var_3 = ( 0, 0, 60 );
    var_2 _meth_825C( level._id_964A, var_3 );
    common_scripts\utility::_id_3C9F( "sherman_fire" );
    _id_0503::_id_3C22( var_2 );
    level thread _id_97EC( level._id_964A );
    wait 1.0;
    _id_0506::_id_A618( "tank1_shot", 1.0 );
    var_2 _meth_825D();
    var_3 = ( 0, 0, 60 );
    level._id_960A _meth_825C( var_2, var_3 );
    level._id_960A._id_9734 = 1;
    common_scripts\utility::_id_3C9F( "tiger_fire" );

    for (;;)
    {
        var_4 = level._id_960A gettagorigin( "tag_flash" );
        var_5 = var_2.origin + var_3 - var_4;
        var_5 = vectornormalize( var_5 );
        var_6 = level._id_960A _meth_8181( "tag_flash" );
        var_6 = anglestoforward( var_6 );

        if ( vectordot( var_5, var_6 ) > 0.99 )
            break;

        waitframe();
    }

    _id_0503::_id_3C22( level._id_960A );
    wait 0.1;
    _id_04F3::_id_79CB( "emt_vehicle_fire_2_lp", ( -3063, 3642, 378 ) );
    _id_04F3::_id_79CB( "raid_tank_explode_sweet", ( -3063, 3642, 378 ) );
    playfx( common_scripts\utility::_id_44F5( "veh_opel_blitz_explo_1_rnr" ), var_2.origin, anglestoforward( var_2.angles ) );
    _id_0502::_id_7D03( var_2, 1.0 );
    var_2 _id_0502::_id_7997();
    var_1 _id_0502::_id_79C6();
    _id_08B5( 63 );
    _id_0506::_id_A618( "tank2_shot", 1.0 );
    wait 3.0;
    level._id_960A _meth_825D();
    level._id_960A._id_9734 = 0;
    var_2 delete();
}

_id_97EF()
{
    var_0 = _func_18E( "truck_01", "targetname" );
    var_1 = _func_18E( "truck_clip_01", "targetname" );
    var_2 = _func_18E( "truck_clip_final_pos", "targetname" );
    var_3 = getentarray( "truck_visblocker_01", "targetname" );
    var_4 = 0;
    var_1 _meth_8055( var_0 );

    if ( isdefined( var_2 ) )
        var_2 _id_0502::_id_7997();

    if ( !var_4 )
        level common_scripts\utility::_id_A732( "truck_push", "transition_1_finished" );

    var_1 thread _id_0502::_id_2FC2();
    var_0 _meth_8278( "mp_raids_bulge_tanktruck_push_truck_start" );
    _id_08B5( 45 );
    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_0, "tag_wheel_back_left" );
    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_0, "tag_wheel_back_right" );
    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_0, "tag_wheel_front_left" );
    _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_0, "tag_wheel_front_right" );

    foreach ( var_6 in var_3 )
        var_6 _id_0502::_id_7997();

    thread _id_A6D3( _func_065( %mp_raids_bulge_tanktruck_push_truck_start ), var_2 );
}

_id_A6D3( var_0, var_1 )
{
    wait( var_0 );

    if ( isdefined( var_1 ) )
    {
        var_1 _id_0502::_id_79C6();

        foreach ( var_3 in level.players )
        {
            if ( var_3 istouching( var_1 ) )
                var_1 _id_0488::_id_A047( var_3 );

            if ( isdefined( var_3._id_872A ) )
            {
                if ( var_3._id_872A istouching( var_1 ) )
                    level _id_052C::_id_2D54( var_3._id_872A );
            }
        }
    }
}

_id_97E5()
{
    var_0 = _func_18E( "barrel_01a", "targetname" );
    var_1 = _func_18E( "barrel_01b", "targetname" );
    var_2 = _func_18E( "barrel_clip_01a", "targetname" );
    var_3 = _func_18E( "barrel_clip_01b", "targetname" );
    var_4 = 0;
    var_2 _meth_8055( var_0 );
    var_3 _meth_8055( var_1 );

    if ( !var_4 )
        level common_scripts\utility::_id_A732( "truck_push", "transition_1_finished" );

    var_0 _meth_8278( "mp_raids_bulge_tanktruck_push_barrel01_start" );
    var_1 _meth_8278( "mp_raids_bulge_tanktruck_push_barrel02_start" );
}

_id_97ED()
{
    var_0 = _func_18E( "tent_crush_01", "targetname" );
    var_1 = _func_18E( "tent_crush_01_clip", "targetname" );
    var_2 = 0;

    if ( !var_2 )
        level waittill( "tent_crush_01" );

    var_0 _meth_8278( "mp_raids_bulge_tanktent_tent01_start" );
    var_1 _id_0502::_id_7997();
}

_id_97E8()
{
    var_0 = common_scripts\utility::_id_46B5( "tank_escort_1", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "tank_escort_2", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "tank_escort_3", "targetname" );
    level._id_9601 = var_0._id_A2C8;
    level._id_9604 = var_1._id_A2C8;
    level._id_9607 = var_2._id_A2C8;
    level thread _id_54DA();
}

_id_97E9( var_0, var_1, var_2, var_3 )
{
    level._id_960A = var_0;
    level._id_964A = var_1;
    level._id_960A._id_92ED = var_2;
    level._id_960A._id_36DA = var_2;

    for ( level._id_960A._id_6F45 = var_2; isdefined( level._id_960A._id_36DA.target ); level._id_960A._id_36DA = _func_1DB( level._id_960A._id_36DA.target, "targetname" ) )
        level._id_960A._id_6F45 = level._id_960A._id_36DA;

    level._id_964A._id_92ED = var_3;
    level._id_964A._id_36DA = var_3;

    for ( level._id_964A._id_6F45 = var_3; isdefined( level._id_964A._id_36DA.target ); level._id_964A._id_36DA = _func_1DB( level._id_964A._id_36DA.target, "targetname" ) )
        level._id_964A._id_6F45 = level._id_964A._id_36DA;
}

_id_7FC1()
{
    level notify( "runObjectiveTankRefuel" );
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    _id_04FF::_id_6972( "tank_refuel" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "ctf_objectiveTime" ), 2 );
    _id_04FF::_id_6982( "tank_refuel" );
    level thread _id_0500::_id_1E85( game["defenders"], 2, "tank_refuel" );
    maps\mp\_utility::gameflagset( "raid_objective_b_complete" );
    level notify( "runObjectiveTankRefuelComplete" );
}

_id_68F9()
{
    var_0 = _func_18E( "obj2_tank_cap_clip", "targetname" );
    var_1 = _func_18E( "obj2_tank_broken_clip", "targetname" );

    if ( isdefined( var_0 ) && isdefined( var_1 ) )
    {
        var_0 _id_0502::_id_7997();
        var_1 _id_0502::_id_7997();
        level waittill( "transition_1_finished" );
        var_0 _id_0502::_id_79C6();
        var_1 _id_0502::_id_79C6();

        foreach ( var_3 in level.players )
        {
            if ( var_3 _meth_8347() )
                continue;

            if ( var_3 istouching( var_0 ) )
                var_0 _id_0488::_id_A047( var_3 );
            else if ( var_3 istouching( var_1 ) )
                var_1 _id_0488::_id_A047( var_3 );

            if ( isdefined( var_3._id_872A ) )
            {
                if ( var_3._id_872A istouching( var_0 ) || var_3._id_872A istouching( var_1 ) )
                    _id_052C::_id_2D54( var_3._id_872A );
            }
        }

        level waittill( "runObjectiveBridgeSecure" );
        var_0 _id_0502::_id_7997();
    }
}

_id_7FBD()
{
    level endon( "objectiveComplete" );
    level notify( "runObjectiveBridgeSecure" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    level thread _id_1C6B();
    _id_0502::_id_86DE( _id_0501::_id_4647( "escort_objectiveTime" ), 3 );
    _id_04FF::_id_6972( "bridge_escort" );
    level waittill( "bridge_escort_checkpoint_1" );
    maps\mp\_utility::gameflagset( "raid_objective_c1_complete" );
    thread _id_2064();
    thread _id_A6D5();
    level waittill( "bridge_escort_checkpoint_2" );
    maps\mp\_utility::gameflagset( "raid_objective_c2_complete" );
    var_0 = level._id_79C2._id_693B["bridge_escort"]._id_6984.origin;
    _id_04F7::_id_2F99( var_0, 3000.0 );
    _id_0502::_id_8628( "bridge_escort" );
    level waittill( "bridge_escort_checkpoint_3" );
    maps\mp\_utility::gameflagset( "raid_objective_c3_complete" );
    thread _id_A6D4();
    thread _id_A6B3();
    level waittill( "bridge_escort_checkpoint_4" );
    maps\mp\_utility::gameflagset( "raid_objective_c4_complete" );
    _id_04FF::_id_6982( "bridge_escort" );
    maps\mp\_utility::gameflagset( "raid_objective_c_complete" );
    level notify( "runObjectiveBridgeSecureComplete" );
}

_id_1C6B()
{
    var_0 = getentarray( "destroyed_tank_turret", "script_noteworthy" );

    foreach ( var_2 in var_0 )
    {
        if ( var_2.classname == "misc_turret" )
        {
            _id_0502::_id_1D39( var_2 );
            var_2 _id_0502::_id_1D3A( var_2, 1 );
            var_2 _id_0502::_id_1D3B( 1 );
            break;
        }
    }
}

_id_1C6C()
{
    var_0 = common_scripts\utility::_id_46B5( "bridge_escort", "targetname" );
    var_1 = var_0._id_A2C8;
    var_0.target = level._id_960A;
    var_0._id_A2C8 = level._id_960A;
    var_1 delete();
    var_2 = _func_1DB( "transition_path_4", "targetname" );
    level._id_960A._id_92ED = var_2;
}

cavewaitforplantedplayer()
{
    level endon( "game_ended" );

    for (;;)
    {
        level.caveplantedkillvolume waittill( "trigger", var_0 );

        if ( var_0 _meth_803D() )
            var_0 maps\mp\_utility::_suicide();
    }
}

cavecheckforti()
{
    level endon( "game_ended" );
    var_0 = ( -1240, 5814, 319.155 );
    var_1 = ( -1176, 5870, 317.213 );

    foreach ( var_3 in level.players )
    {
        if ( isdefined( var_3._id_872A ) && var_3._id_872A.origin[0] == var_0[0] && var_3._id_872A.origin[1] == var_0[1] )
        {
            _id_052C::_id_2D54( var_3._id_872A );
            continue;
        }

        if ( isdefined( var_3._id_6E6B ) && var_3._id_6E6B && var_3.paratrooperinsertgroundposition[0] == var_0[0] && var_3.paratrooperinsertgroundposition[1] == var_0[1] )
            var_3 notify( "changeParachuteEndpoint", var_1 );
    }
}

_id_2063()
{
    var_0 = getentarray( "cavein_before", "targetname" );
    var_1 = getentarray( "cavein_after", "targetname" );

    if ( var_1.size != 0 )
    {
        foreach ( var_3 in var_1 )
            var_3 _id_0502::_id_7997();
    }

    if ( var_0.size != 0 )
    {
        foreach ( var_3 in var_0 )
            var_3 _id_0502::_id_79C6();
    }
}

_id_2064()
{
    var_0 = getentarray( "cavein_before", "targetname" );
    var_1 = getentarray( "cavein_after", "targetname" );

    if ( var_1.size != 0 )
    {
        _id_08B5( 70 );
        wait 2;

        if ( !isdefined( level.caveplantedkillvolume ) )
            level.caveplantedkillvolume = spawn( "trigger_radius", ( -1551, 5694, 310 ), 0, 277, 250 );

        level thread cavewaitforplantedplayer();
        level thread cavecheckforti();

        foreach ( var_3 in var_1 )
            var_3 _id_0502::_id_79C6();
    }

    if ( var_0.size != 0 )
    {
        foreach ( var_3 in var_0 )
            var_3 _id_0502::_id_7997();
    }
}

_id_A6D5()
{
    var_0 = getentarray( "fuel_depot_truck_push_models", "targetname" );
    var_1 = _func_18E( "fuel_depot_truck_push_collision_volume", "targetname" );
    var_2 = _func_18E( "fuel_depot_truck_push_collision_final", "targetname" );
    var_3 = [];
    var_4 = undefined;
    var_5 = 0;

    if ( !var_5 )
        level waittill( "fuel_depot_truck_push" );

    foreach ( var_8 in var_0 )
    {
        if ( !isdefined( var_8 ) )
            continue;

        if ( !isdefined( var_8._id_0165 ) )
        {
            var_8 _id_0502::_id_7997();
            continue;
        }

        if ( isdefined( var_8.target ) )
        {
            var_9 = _func_18E( var_8.target, "targetname" );
            var_9 _meth_8055( var_8 );
            var_9 thread _id_0502::_id_2FC2();
        }

        switch ( var_8._id_0165 )
        {
            case "truck":
                var_4 = var_8;
                var_4 _meth_8278( "mp_raids_bulge_obj03truckpush_truck01_start" );
                _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_4, "tag_wheel_back_left" );
                _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_4, "tag_wheel_back_right" );
                _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_4, "tag_wheel_front_left" );
                _func_147( common_scripts\utility::_id_44F5( "raid_bulge_truck_tread" ), var_4, "tag_wheel_front_right" );
                break;
            case "truck_attach":
                var_3[var_3.size] = var_8;
                break;
            case "barrel1":
                var_8 _meth_8278( "mp_raids_bulge_obj03truckpush_barrel01_start" );
                break;
            case "barrel2":
                var_8 _meth_8278( "mp_raids_bulge_obj03truckpush_barrel02_start" );
                break;
            case "barrel3":
                var_8 _meth_8278( "mp_raids_bulge_obj03truckpush_truckbarrel01_start" );
                break;
            case "barrel4":
                var_8 _meth_8278( "mp_raids_bulge_obj03truckpush_truckbarrel02_start" );
                break;
            case "barrel5":
                var_8 _meth_8278( "mp_raids_bulge_obj03truckpush_truckbarrel03_start" );
                break;
            default:
                var_8 _id_0502::_id_7997();
                break;
        }
    }

    foreach ( var_12 in var_3 )
        var_12 _meth_8055( var_4 );

    if ( isdefined( var_1 ) )
    {
        _id_04F3::_id_79CB( "blg_watchtower_hit", var_1.origin );
        var_1 _id_0502::_id_7997();
    }

    thread _id_A6D3( _func_065( %mp_raids_bulge_obj03truckpush_truck01_start ), var_2 );
}

_id_9E02()
{
    var_0 = _func_18E( "fuel_depot_truck_push_collision_final", "targetname" );

    if ( isdefined( var_0 ) )
        var_0 _id_0502::_id_7997();
}

_id_9E01( var_0 )
{
    self endon( "death" );
    self waittillmatch( var_0, "end" );
    _id_0502::_id_7997();
}

_id_9E00( var_0, var_1, var_2, var_3 )
{
    var_4 = "breakObject";
    maps\mp\_utility::_id_2CED( var_3, _id_04F3::_id_79CB, "wood_break_med_conc", self.origin );

    if ( var_2 > 0 )
        wait( var_2 );

    self setmodel( var_0 );
    self _meth_8278( var_1, var_4 );
    thread _id_9E01( var_4 );
}

_id_A6D4()
{
    var_0 = getentarray( "break_objects_A", "targetname" );
    var_1 = 0;

    if ( !var_1 )
        level waittill( "bridge_truck_push" );

    var_3 = [ "dun_wood_single_crate_war_chunks", "dun_wood_single_crate_war_chunks", "dun_wood_single_crate_war_chunks", "dun_wood_single_crate_war_chunks", "dun_wood_single_crate_war_chunks", "dun_wood_single_crate_war_chunks" ];
    var_4 = [ "mp_raids_bulge_tank_crates_group_a_01b_start", "mp_raids_bulge_tank_crates_group_a_01a_start", "mp_raids_bulge_tank_crates_group_a_02b_start", "mp_raids_bulge_tank_crates_group_a_02a_start", "mp_raids_bulge_tank_crates_group_a_03b_start", "mp_raids_bulge_tank_crates_group_a_03a_start" ];
    var_5 = [ 0.0, 0.0, 0.9, 0.9, 1.5, 1.5 ];
    var_6 = [ 0.05, 0.05, 1.05, 0.9, 1.45, 1.45 ];
    thread maps\mp\mp_raid_bulge_aud::_id_97B6();
    _id_08B5( 75 );

    foreach ( var_8 in var_0 )
    {
        if ( var_8.classname == "script_brushmodel" )
        {
            var_8 _id_0502::_id_7997();
            continue;
        }

        if ( var_8.classname == "script_model" )
        {
            if ( var_8._id_0165 == "delete" )
                var_8 _id_0502::_id_7997();
            else
            {
                var_9 = var_8._id_81E1;
                var_10 = var_3[var_9];
                var_11 = var_4[var_9];
                var_12 = var_5[var_9];
                var_13 = var_6[var_9];
                var_8 thread _id_9E00( var_10, var_11, var_12, var_13 );
            }
        }
    }
}

_id_A6B3()
{
    var_0 = getentarray( "bridge_push_pile", "targetname" );
    var_1 = 0;

    if ( !var_1 )
        level waittill( "bridge_pile_push" );

    _id_A47C();
    var_5 = 1;
    var_6 = undefined;

    foreach ( var_8 in var_0 )
    {
        if ( var_5 )
        {
            var_5 = 0;
            var_6 = var_8.origin;
            _id_04F3::_id_79CB( "blg_watchtower_hit", var_8.origin );
        }

        var_8 _id_0502::_id_7997();
    }

    if ( isdefined( var_6 ) )
        _func_175( var_6, 360.0, 360.0, 1.0 );
}

_id_0898()
{
    var_0 = _func_18E( "m1919_bucket", "targetname" );
    var_1 = [];

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8156( -45 );
        var_0._id_5DBC = 1;
        var_1 = getentarray( var_0.target, "targetname" );
    }

    if ( var_1.size != 0 )
    {
        foreach ( var_3 in var_1 )
        {
            if ( var_3.classname == "trigger_use_touch" )
            {
                thread _id_0502::_id_9FA2( var_3, game["defenders"], var_0 );

                if ( isdefined( var_3._id_9EDD ) )
                    var_3._id_9EDD thread _id_0504::_id_9F9B( game["defenders"] );
            }
        }
    }
}

blowuptank_handletank3toofarforward()
{
    if ( self._id_383C._id_695A != "tank_escort_3" )
        return;

    var_0 = -5700.0;

    if ( self.origin[0] > var_0 )
    {
        self._id_383C._id_79AD _id_04FF::_id_3845( "reverse" );

        while ( self.origin[0] > var_0 )
            waitframe();
    }
}

_id_180B()
{
    var_0 = [];

    if ( isdefined( self._id_3850 ) )
    {
        var_1 = self._id_3850 _id_0502::_id_207F();

        if ( isdefined( var_1 ) )
        {
            var_2 = var_1 _id_0502::_id_207D( "vehicle" );

            if ( var_2.size > 0 )
                var_0 = var_2[0] _id_0502::_id_207D( "turret_trigger" );
        }
    }

    if ( isdefined( self._id_3850 ) )
        self._id_3850 delete();

    common_scripts\utility::_id_0F71( var_0, ::delete );

    if ( isdefined( self._id_9EDD ) )
    {
        var_3 = self._id_9EDD _meth_80E2();

        if ( isdefined( var_3 ) )
            var_3 _meth_85E9();

        self._id_9EDD maps\mp\_utility::_id_871D();
    }

    if ( isdefined( self._id_383C ) && isdefined( self._id_383C._id_79AD ) )
        self._id_383C._id_79AD._id_6906 = 1;

    blowuptank_handletank3toofarforward();
    self _meth_8281( 0 );
    self._id_1809 = 1;
    _id_0502::_id_7D03( self );
    thread _id_A46C();
}

_id_A46C()
{
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone2_side_r_damage_2_heavysmoke" ), self, "tag_tread_zone_r" );
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone2_side_r_damage_2_heavysmoke" ), self, "right_wheel_02_jnt" );
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone2_side_r_damage_2_heavysmoke" ), self, "right_wheel_10_jnt" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone1_side_l_damage_2_heavysmoke" ), self, "left_wheel_02_jnt" );
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone1_side_l_damage_2_heavysmoke" ), self, "left_wheel_04_jnt" );
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_zone1_side_l_damage_2_heavysmoke" ), self, "left_wheel_08_jnt" );
    _func_147( common_scripts\utility::_id_44F5( "vehicle_tank_engine_damage_2_heavysmoke" ), self, "tag_engine" );
}

_id_97E0( var_0 )
{
    var_1 = _func_18E( "bulge_multi_escort_watchtower", "targetname" );
    var_2 = _func_18E( "bulge_multi_escort_watchtower_tarp", "targetname" );
    var_1 setmodel( "tkn_watchtower_01_destroyed" );
    var_2 _id_0502::_id_7997();
    _id_08B5( 65 );
}

_id_97E1( var_0 )
{
    var_1 = _func_18E( "bulge_fuel_dump_watchtower", "targetname" );
    var_1 setmodel( "tkn_watchtower_01_destroyed" );
    _id_08B5( 60 );
}

_id_97DF( var_0 )
{
    level notify( "bridge_pile_push" );
}

_id_97DE( var_0 )
{
    var_1 = common_scripts\utility::_id_46B5( var_0, "script_linkname" );
    var_2 = var_1.targetname;

    if ( isdefined( var_2 ) )
    {
        switch ( var_2 )
        {
            case "watchtower_1":
                level thread _id_97E0( var_1 );
                break;
            case "watchtower_2":
                level thread _id_97E1( var_1 );
                break;
            case "bridge_pile":
                level thread _id_97DF( var_1 );
                break;
        }
    }
}

_id_7FCD()
{
    level endon( "game_ended" );
    maps\mp\_utility::gameflagwait( "intro_vo_complete" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( _func_0A5( 10, 20 ) );
    var_0 = undefined;

    for (;;)
    {
        var_1 = 1.0;

        if ( level._id_79AE._id_08DB.size != 0 && !common_scripts\utility::_id_562E( level._id_79C2._id_6980 ) )
        {
            var_2 = _id_8A42( level._id_79AE._id_08DB[0]._id_695A );
            var_3 = 0;

            foreach ( var_5 in var_2 )
                var_3 = var_3 + var_5._id_A9FE;

            var_7 = common_scripts\utility::random( [ "allies", "axis" ] );
            var_8 = _func_0A3( var_3 );
            var_9 = undefined;

            while ( !isdefined( var_9 ) )
            {
                foreach ( var_5 in var_2 )
                {
                    var_8 = var_8 - var_5._id_A9FE;

                    if ( var_8 < 0 )
                    {
                        var_9 = var_5;
                        break;
                    }
                }

                if ( isdefined( var_0 ) && var_9._id_7B79 == var_0._id_7B79 && common_scripts\utility::_id_562E( var_9._id_6739 ) )
                    var_9 = undefined;
            }

            var_0 = var_9;
            var_15 = undefined;

            if ( var_9._id_7B79 == "airstrike" )
            {
                if ( level._id_79AE._id_08DB[0]._id_695A == "farm_hardpoint" )
                {
                    var_16 = ( 0, _func_0A5( -30, 0 ), 0 );
                    var_17 = spawnstruct();
                    var_17._id_61BC = 30;
                    var_17._id_6076 = 120;
                    var_18 = spawnstruct();
                    var_18._id_61BC = 210;
                    var_18._id_6076 = 300;
                    var_15 = [ var_17, var_18 ];
                }
                else
                {
                    var_16 = ( 0, _func_0A5( 0, 30 ), 0 );
                    var_17 = spawnstruct();
                    var_17._id_61BC = 60;
                    var_17._id_6076 = 150;
                    var_18 = spawnstruct();
                    var_18._id_61BC = 240;
                    var_18._id_6076 = 330;
                    var_15 = [ var_17, var_18 ];
                }
            }
            else
                var_16 = ( 0, _func_0A5( -60, 60 ), 0 );

            if ( var_7 == "axis" )
                var_16 = var_16 + ( 0, 180, 0 );

            var_19 = _id_0500::_id_4678( var_9._id_689D, var_9._id_7B79, var_7, var_16, var_15 );
            _id_0500::_id_1E8A( var_9._id_7B79, var_7, var_19 );
            var_1 = 14;

            switch ( level._id_79AE._id_08DB[0]._id_695A )
            {
                case "tank_escort_3":
                case "tank_escort_2":
                case "escort_tanks":
                case "tank_escort_1":
                    var_1 = var_1 + ( 6 + _func_0A3( 8 ) );
                    break;
                case "tank_refuel":
                    var_1 = var_1 + ( 4 + _func_0A3( 7 ) );
                    break;
                case "bridge_escort":
                    var_1 = 360;
                    break;
                default:
                    break;
            }
        }

        maps\mp\gametypes\_hostmigration::_id_A6F5( var_1 );
    }
}

_id_8A42( var_0 )
{
    var_1 = 1.0;
    var_2 = 1.0;

    switch ( var_0 )
    {
        case "tank_escort_3":
        case "tank_escort_2":
        case "escort_tanks":
        case "tank_escort_1":
            var_1 = 0.8;
            var_2 = 0.6;
            break;
        case "tank_refuel":
            var_1 = 0.9;
            var_2 = 0.75;
            break;
        case "bridge_escort":
            var_1 = 1.0;
            var_2 = 0.9;
            break;
        default:
            break;
    }

    var_3 = [];
    var_4 = spawnstruct();
    var_4._id_A9FE = 1.6 * var_1;
    var_4._id_689D = 3;
    var_4._id_7B79 = "mortar_strike";
    var_3[var_3.size] = var_4;
    var_5 = spawnstruct();
    var_5._id_A9FE = 1.4117646 * var_2;
    var_5._id_689D = 1;
    var_5._id_7B79 = "missile_strike";
    var_3[var_3.size] = var_5;
    var_6 = 0;

    foreach ( var_8 in var_3 )
        var_6 = var_6 + var_8._id_A9FE;

    return var_3;
}

_id_7FA1()
{
    var_0 = getentarray( "misc_turret_flak88", "classname" );
    common_scripts\utility::_id_0FB2( var_0, ::_id_3CD8 );
}

_id_3CD8()
{
    thread _id_3CD9();

    if ( isdefined( self.target ) )
    {
        var_0 = _func_18E( self.target, "targetname" );

        if ( isdefined( var_0 ) )
            var_0 _meth_8055( self, "tag_yaw" );
    }

    thread _id_3CDD();
}

_id_3CD9()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        level waittill( "player_spawned", var_0 );
        self disableplayeruse( var_0 );
    }
}

_id_3CDD()
{
    if ( !isdefined( level._id_3CE5 ) )
    {
        level._id_3CE5 = common_scripts\utility::_id_46B7( "turret_target", "script_noteworthy" );

        if ( isdefined( level._id_3CE5 ) && level._id_3CE5.size )
        {
            level._id_3CE6 = 0;
            level._id_3CE4 = randomint( level._id_3CE5.size );
            level thread _id_3CDB();
        }
    }

    if ( !isdefined( level._id_3CE5 ) )
        return;

    var_0 = level._id_3CE5[level._id_3CE4].origin;
    var_1 = spawnstruct();
    var_1.origin = var_0;
    self _meth_8684( var_1.origin );
    thread _id_3CDA( var_1 );
    thread _id_3CDC( var_1 );
}

_id_3CDB()
{
    self endon( "death" );

    for (;;)
    {
        maps\mp\gametypes\_hostmigration::_id_A6F5( _func_0A4( 20, 30 ) );
        level._id_3CE4 = randomint( level._id_3CE5.size );
    }
}

_id_3CDC( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = level._id_3CE5[level._id_3CE4].origin;

        if ( common_scripts\utility::_id_562E( self._id_9827 ) )
        {
            var_1 = self.origin + anglestoforward( self.angles ) * 200 + ( 0, 0, 400 );
            level._id_3CE6 = 0;
        }

        if ( distancesquared( var_0.origin, var_1 ) > 1.0 )
        {
            if ( gettime() > level._id_3CE6 )
            {
                var_0.origin = var_1;
                self _meth_8684( var_0.origin );
                level._id_3CE6 = gettime() + _func_0A4( 800, 1200 );
            }
        }

        common_scripts\utility::_id_A71A( _func_0A5( 0.2, 0.4 ), "tank_targeting_ent" );
    }
}

_id_3CDA( var_0 )
{
    self endon( "death" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( _func_0A5( 1.0, 8.0 ) );

    for (;;)
    {
        var_1 = self _meth_8181( "tag_aim" );
        var_2 = var_0.origin - self gettagorigin( "tag_aim" );
        var_3 = vectortoangles( var_2 );
        var_4 = _func_10F( var_1, var_3 );

        if ( var_4 > 5.0 )
        {
            wait( _func_0A5( 0.2, 0.5 ) );
            continue;
        }

        self _meth_80E1( 1 );
        maps\mp\gametypes\_hostmigration::_id_A6F5( _func_0A5( 6.0, 12.0 ) );
    }
}
