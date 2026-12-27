// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_A1FE = getdvarint( "4476", 0 ) != 0;
    level._id_A220 = level._id_A1FE;
    _id_04D9::_id_4F3E();
    _id_04AC::main();
    _id_0414::main();
    maps\mp\mp_hub_allies_fx::main();
    _id_0483::main();
    maps\mp\mp_hub_allies_lighting::main();
    maps\mp\mp_hub_allies_aud::main();
    _id_0472::_id_8A2F( "" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;
    level._id_A4BE["intensity"] = 0.5;
    level._id_A4BE["falloff"] = 1.2;
    level._id_A4BE["scaleX"] = 1;
    level._id_A4BE["scaleY"] = 1;
    level._id_A4BE["squareAspectRatio"] = 0;
    level._id_A4BE["lerpDuration"] = 0.4;
    level._id_6465["velocityscaler"] = 0;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;
    setdvar( "4135", "allies" );
    level._id_ACBC = undefined;
    level._id_ACBA = undefined;
    level._id_ACC0 = undefined;
    level._id_ACBD = undefined;
    level._id_ACBB = undefined;
    level._id_ACBF = undefined;
    level.devicesbegintrigger = _func_18E( "resistance_discoverable_begin", "targetname" );
    level.devicestructs = [];
    level.deviceinteract = _func_18E( "device_interact", "targetname" );
    thread _id_529F();
    thread _id_8A3A();
    setdvar( "4712", "2" );
    setdvar( "3286", 0 );
    setdvar( "3220", "3" );
}

_id_8A3A()
{
    _id_04E0::_id_4F45( "mp_hub_range_2_tr" );
    _id_897E();

    if ( getdvarint( "986", 0 ) == 0 )
    {
        _id_04E0::_id_4F45( "mp_hub_spawn_5_tr" );
        _id_897F();
        _id_04E0::_id_4F45( "mp_hub_main_2_tr" );
        _id_8980();
    }
}

_id_897E()
{

}

_id_897F()
{
    thread _id_530F();
    thread _id_5311();
    thread _id_5376();
    thread handlespecialeventents();
    thread theaterscreenswap();
}

_id_8980()
{
    thread _id_5318();
}

_id_529F()
{
    level endon( "game_ended" );
    setdvarifuninitialized( "hub_reveal_remove_nametags_on_kit", "" );
    setdvarifuninitialized( "hub_reveal_add_nametags_on_kit", "" );
    level._id_7E3B = [ "SHG-DKendall" ];
    level thread _id_63D6();
    level thread _id_6364();
}

_id_6363()
{
    level endon( "game_ended" );

    while ( getdvar( "hub_reveal_add_capture_kit" ) == "" )
        wait 1;

    var_0 = _func_117( getdvar( "hub_reveal_add_capture_kit" ) );

    if ( !common_scripts\utility::_id_0F79( level._id_7E3B, var_0 ) )
        level._id_7E3B[level._id_7E3B.size] = var_0;

    setdvar( "hub_reveal_add_capture_kit", "" );
    thread _id_6363();
}

_id_63D5()
{
    level endon( "game_ended" );

    while ( getdvar( "hub_reveal_remove_capture_kit" ) == "" )
        wait 1;

    var_0 = _func_117( getdvar( "hub_reveal_remove_capture_kit" ) );
    level._id_7E3B = common_scripts\utility::_id_0F93( level._id_7E3B, var_0 );
    setdvar( "hub_reveal_remove_capture_kit", "" );
    thread _id_63D5();
}

_id_63D6()
{
    level endon( "game_ended" );

    while ( getdvar( "hub_reveal_remove_nametags_on_kit" ) == "" )
        wait 1;

    var_0 = _func_117( getdvar( "hub_reveal_remove_nametags_on_kit" ) );

    foreach ( var_2 in level.players )
    {
        if ( _func_117( var_2.name ) == var_0 )
        {
            var_2 _id_04E0::_id_4D02();
            break;
        }
    }

    setdvar( "hub_reveal_remove_nametags_on_kit", "" );
    thread _id_63D6();
}

_id_6364()
{
    level endon( "game_ended" );

    while ( getdvar( "hub_reveal_add_nametags_on_kit" ) == "" )
        wait 1;

    var_0 = _func_117( getdvar( "hub_reveal_add_nametags_on_kit" ) );

    foreach ( var_2 in level.players )
    {
        if ( _func_117( var_2.name ) == var_0 )
        {
            var_2 _id_04E0::_id_8BEB();
            break;
        }
    }

    setdvar( "hub_reveal_add_nametags_on_kit", "" );
    thread _id_6364();
}

_id_530F()
{
    var_0 = getentarray( "animated_soldier", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2._id_0165 ) )
            var_2._id_00B9 = var_2._id_0165;

        if ( isdefined( var_2.model ) )
            var_2._id_18A8 = var_2.model;

        var_2 _id_04E0::_id_8627();

        if ( isdefined( var_2.animation ) )
        {
            if ( var_2.animation == "mp_hub_reading_a_guy01" )
                var_2 attach( "cob_book_01", "tag_weapon_right" );

            if ( var_2.animation == "mp_hub_conversation_c_guy02" )
                var_2 attach( "npc_usa_m1garand_base", "tag_weapon_right" );

            if ( var_2.animation == "mp_hub_cleaning_rifle_guy01" )
            {
                var_3 = spawn( "script_model", ( 0, 0, 0 ) );
                var_3 setmodel( "npc_usa_m1garand_base" );
                var_3 _meth_8050( "tag_clip_extmag" );
                var_3 _meth_8055( var_2, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            }

            var_2 thread _id_71FE();
        }

        waitframe();
    }
}

_id_772F( var_0, var_1 )
{

}

_id_92B9()
{
    var_0 = common_scripts\utility::_id_46B5( "baseball_scripted_node", "targetname" );
    _id_772F( "baseball_scripted_node", var_0 );
    var_1 = spawn( "script_model", var_0.origin );
    var_1 _id_04E0::_id_8627();
    var_2 = spawn( "script_model", var_0.origin );
    var_2 _id_04E0::_id_8627();
    var_3 = spawn( "script_model", var_0.origin );
    var_3 setmodel( "mp_hub_baseball_glove_01" );
    var_3 _meth_8055( var_1, "tag_weapon_left", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_4 = spawn( "script_model", var_0.origin );
    var_4 setmodel( "mp_hub_baseball_glove_01" );
    var_4 _meth_8055( var_2, "tag_weapon_left", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_5 = spawn( "script_model", ( 0, 0, 0 ) );
    var_5 setmodel( "mp_hub_baseball_01" );
    var_5 _meth_8055( var_1, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 _meth_8276( "mp_hub_baseball_guy1_glove" );
    var_4 _meth_8276( "mp_hub_baseball_guy2_glove" );
    var_5 _meth_8276( "mp_hub_baseball" );
    var_1 _meth_8495( "mp_hub_baseball_guy1", var_0.origin, var_0.angles );
    var_2 _meth_8495( "mp_hub_baseball_guy2", var_0.origin, var_0.angles );
}

_id_92E3()
{
    var_0 = common_scripts\utility::_id_46B5( "knife_thrower_scripted_node", "targetname" );
    _id_772F( "knife_thrower_scripted_node", var_0 );
    var_1 = spawn( "script_model", var_0.origin );
    var_1 setmodel( "usa_hubd_org1" );
    var_1 _id_04E0::_id_8627();
    var_2 = spawn( "script_model", var_0.origin );
    var_2 setmodel( "npc_usa_combat_knife" );
    var_2 _meth_8055( var_1, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 _meth_8495( "mp_hub_knife_throw_idle", var_0.origin, var_0.angles );
    var_2 _meth_8276( "mp_hub_knife" );
}

_id_92FE()
{
    var_0 = common_scripts\utility::_id_46B5( "scripted_node_requisitions_background", "targetname" );
    _id_772F( "scripted_node_requisitions_background", var_0 );
    var_1 = spawn( "script_model", var_0.origin );
    var_1 _id_04E0::_id_8627();
    var_2 = spawn( "script_model", var_0.origin );
    var_2 _id_04E0::_id_8627();
    var_3 = spawn( "script_model", var_0.origin );
    var_3 _id_04E0::_id_8627();
    var_4 = spawn( "script_model", var_0.origin );
    var_4 _id_04E0::_id_8627();
    var_5 = spawn( "script_model", var_0.origin );
    var_5 _id_04E0::_id_8627();
    var_6 = spawn( "script_model", var_0.origin );
    var_6 setmodel( "usa_phone_ee8" );
    var_7 = spawn( "script_model", var_0.origin );
    var_7 setmodel( "usa_phone_ee8" );
    var_8 = spawn( "script_model", var_0.origin );
    var_8 setmodel( "usa_phone_ee8" );
    var_9 = spawn( "script_model", var_0.origin );
    var_9 _id_04E0::_id_8627();
    var_10 = spawn( "script_model", var_0.origin );
    var_10 _id_04E0::_id_8627();
    var_1 _meth_8495( "mp_hub_ro_radio_guy_01_idle", var_0.origin, var_0.angles );
    var_2 _meth_8495( "mp_hub_ro_radio_guy_02_idle", var_0.origin, var_0.angles );
    var_3 _meth_8495( "mp_hub_ro_radio_guy_03_idle", var_0.origin, var_0.angles );
    var_4 _meth_8495( "mp_hub_ro_phone_guy_01_idle", var_0.origin, var_0.angles );
    var_5 _meth_8495( "mp_hub_ro_phone_guy_02_idle", var_0.origin, var_0.angles );
    var_6 _meth_8495( "mp_hub_ro_phone_guy_01_idle_phone", var_0.origin, var_0.angles );
    var_7 _meth_8495( "mp_hub_ro_phone_guy_02_idle_phone", var_0.origin, var_0.angles );
    var_8 _meth_8495( "mp_hub_ro_phone_guy_03_idle_phone", var_0.origin, var_0.angles );
    var_9 _meth_8495( "mp_hub_ro_teletype_guy_01_idle", var_0.origin, var_0.angles );
    var_10 _meth_8495( "mp_hub_ro_teletype_guy_02_idle", var_0.origin, var_0.angles );
}

_id_64A6()
{
    var_0 = _func_18E( "firing_range_wall", "targetname" );
    var_1 = _func_18E( "firing_range_wall_clip", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "firing_range_wall_position", "targetname" );
    var_3 = common_scripts\utility::_id_46B5( "firing_range_wall_door_position", "targetname" );
    var_4 = spawn( "script_model", var_2.origin );
    var_4 _meth_8275( var_0 );
    var_5 = spawn( "script_model", var_2.origin );
    var_5 _meth_8275( var_1 );
    var_6 = spawn( "script_model", var_3.origin );
    var_6 setmodel( "ndy_door_bunker_01" );
    var_6.angles = ( 0, 180, 0 );
    level._id_3C41 = 1;
    level thread _id_6397( var_4, var_5, var_6 );
}

_id_6397( var_0, var_1, var_2 )
{
    level waittill( "delete_fr_wall" );
    var_0 delete();
    var_1 delete();
    var_2 delete();
    level._id_3C41 = 0;
}

_id_5311()
{
    level endon( "game_ended" );
}

_id_749F()
{
    _func_147( common_scripts\utility::_id_44F5( "npc_footstep_spawner" ), self, "J_Ankle_LE" );
    _func_147( common_scripts\utility::_id_44F5( "npc_footstep_spawner" ), self, "J_Ankle_RI" );
}

_id_71FE()
{
    wait( _func_0A5( 0.01, 3.0 ) );
    self _meth_8276( self.animation );
}

_id_5319()
{
    level endon( "game_ended" );
    wait 5;
    var_0 = common_scripts\utility::_id_46B5( "animated_truck_scripted_node", "targetname" );
    var_1 = common_scripts\utility::_id_46B7( "animated_truck_spawner", "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3.animation ) )
            var_3 thread _id_9151( var_0 );

        waitframe();
    }
}

_id_9151( var_0 )
{
    level endon( "game_ended" );

    if ( !isdefined( var_0 ) )
        return;

    for (;;)
    {
        var_1 = spawn( "script_model", self.origin );
        var_1 setmodel( "vehicle_usa_trans_cckw_base_hub" );
        var_1.angles = self.angles;
        var_1.targetname = "truck";
        var_1 _meth_8495( self.animation, var_0.origin, var_0.angles, "animEnded" );
        var_1 _id_0378::_id_8D74( "truck_grp_a_moving" );
        var_2 = spawn( "script_model", ( 0, 0, 0 ) );
        var_2.angles = self.angles;
        var_2 _id_04E0::_id_8627();

        switch ( self.animation )
        {
            case "mp_hub_beach_road_truck_a":
                var_3 = "mp_hub_beach_road_truck_driver_a";
                break;
            case "mp_hub_beach_road_truck_b":
                var_3 = "mp_hub_beach_road_truck_driver_b";
                break;
            case "mp_hub_beach_road_truck_c":
                var_3 = "mp_hub_beach_road_truck_driver_c";
                break;
            case "mp_hub_beach_road_truck_d":
                var_3 = "mp_hub_beach_road_truck_driver_d";
                break;
            default:
                var_3 = "";
                break;
        }

        var_2 _meth_8495( var_3, var_0.origin, var_0.angles, "animEnded" );
        var_2.targetname = "truckDriver";
        var_1 thread _id_04E0::_id_2DD4( "animEnded" );
        var_2 thread _id_04E0::_id_2DD4( "animEnded" );
        wait 47.5;
    }
}

_id_9152()
{
    level endon( "game_ended" );
    var_0 = 2;
    var_1 = 0;

    while ( var_1 < var_0 )
    {
        var_2 = spawn( "script_model", self.origin );
        var_2 setmodel( "vehicle_usa_trans_cckw_base_hub" );
        var_2.angles = self.angles;
        var_2.targetname = "truck";
        var_2 _meth_8278( self.animation );
        _func_147( common_scripts\utility::_id_44F5( "ambient_truck_tread_sand" ), var_2, "tag_origin" );
        var_3 = spawn( "script_model", var_2.origin );
        var_3 _id_04E0::_id_8627();
        var_3.angles = var_2.angles;
        var_3 _meth_8278( "generic_land_driver_idle" );
        var_3.targetname = "truckDriver";
        var_3 linktosynchronizedparent( var_2, "tag_origin", ( 38, 10, 42 ), ( 0, 0, 0 ) );
        var_1++;
        wait 95;
    }
}

_id_4AF6()
{
    level waittill( "connected" );
    waitframe();

    if ( level._id_4F50 )
        return;

    wait 1;

    while ( !isdefined( level._id_781C ) )
        wait 1;

    var_0 = common_scripts\utility::_id_46B5( "animated_truck_spawner_spawn_1", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "animated_truck_spawner_spawn_2", "targetname" );
    var_2 = spawn( "script_model", var_0.origin );
    var_2 setmodel( "vehicle_usa_trans_cckw_base_hub" );
    var_2.angles = var_0.angles;
    _func_147( common_scripts\utility::_id_44F5( "ambient_truck_tread_sand" ), var_2, "tag_origin" );
    var_3 = spawn( "script_model", var_0.origin );
    var_3 _id_04E0::_id_8627();
    var_3.angles = var_0.angles;
    var_3 _meth_8278( "generic_land_driver_idle" );
    var_3 linktosynchronizedparent( var_2, "tag_origin", ( 38, 10, 42 ), ( 0, 0, 0 ) );
    var_4 = spawn( "script_model", var_1.origin );
    var_4 setmodel( "vehicle_usa_trans_cckw_base_hub" );
    var_4.angles = var_1.angles;
    _func_147( common_scripts\utility::_id_44F5( "ambient_truck_tread_sand" ), var_4, "tag_origin" );
    var_5 = spawn( "script_model", var_1.origin );
    var_5 _id_04E0::_id_8627();
    var_5.angles = var_1.angles;
    var_5 _meth_8278( "generic_land_driver_idle" );
    var_5 linktosynchronizedparent( var_4, "tag_origin", ( 38, 10, 42 ), ( 0, 0, 0 ) );
    var_2 thread _id_4AF5( "mp_hub_beach_road_truck_f", var_0 );
    var_4 thread _id_4AF5( "mp_hub_beach_road_truck_e", var_1 );
    _id_0378::_id_8D74( "truck_grp_b_moving", var_2, var_4 );
    level._id_781C._id_0EAC["mp_hub_quarter_master_twitch_a"] = spawnstruct();
    level._id_781C._id_0EAC["mp_hub_quarter_master_twitch_a"]._id_3F02 = _id_04E0::_id_83DE;
    level._id_781C._id_0EAC["mp_hub_quarter_master_twitch_a"]._id_0F5D = [ var_2, "truckDrive", var_4, "truckDrive" ];
    level._id_781C._id_0EAC["mp_hub_quarter_master_coffee_twitch_a"] = spawnstruct();
    level._id_781C._id_0EAC["mp_hub_quarter_master_coffee_twitch_a"]._id_3F02 = _id_04E0::_id_83DE;
    level._id_781C._id_0EAC["mp_hub_quarter_master_coffee_twitch_a"]._id_0F5D = [ var_2, "truckDrive", var_4, "truckDrive" ];
}

_id_4AF5( var_0, var_1 )
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "truckDrive" );
        self _meth_8277();
        self.origin = var_1.origin;
        self.angles = var_1.angles;
        self _meth_8278( var_0, "animEnded" );
    }
}

_id_5337()
{
    var_0 = common_scripts\utility::_id_46B5( "qmAnimEvent", "targetname" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 setmodel( "usa_hube_org1" );
    var_1 _meth_8495( "mp_hub_qm_load_box_qm_private_idle", var_0.origin, var_0.angles );
    wait 20;
    var_2 = spawn( "script_model", ( 0, 0, 0 ) );
    var_2 setmodel( "hub_lootcrate_a" );
    var_2 _meth_8495( "mp_hub_qm_load_box_crate", var_0.origin, var_0.angles );
    var_1 _meth_8495( "mp_hub_qm_load_box_private", var_0.origin, var_0.angles );
    var_3 = spawn( "script_model", ( 0, 0, 0 ) );
    var_3 setmodel( "usa_huba_org1" );
    var_3 _meth_8495( "mp_hub_qm_load_box_truck_guy", var_0.origin, var_0.angles );
    var_3 = spawn( "script_model", ( 0, 0, 0 ) );
    var_3 setmodel( "vehicle_usa_trans_cckw_base_hub" );
    var_3 _meth_8495( "mp_hub_qm_load_box_truck", var_0.origin, var_0.angles );
    var_3 _id_0378::_id_8D74( "truck_load" );
}

_id_5318()
{
    var_0 = getentarray( "animated_blimp", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2.animation ) )
            var_2 thread _id_71FE();

        waitframe();
    }
}

_id_4ABF()
{
    level endon( "game_ended" );
    setdvarifuninitialized( "hub_fr_wall", 0 );
    level._id_3C41 = 0;

    if ( getdvarint( "986", 0 ) == 1 )
        thread _id_64A6();
}

handlespecialeventents()
{
    waitframe();

    if ( getdvarint( "spv_hub_zombie_siege_event_enabled", 0 ) == 1 )
    {
        var_0 = _func_21F( "scriptable pigeons", "targetname" );

        if ( isdefined( var_0 ) )
        {
            foreach ( var_2 in var_0 )
                var_2 delete();
        }

        var_4 = _func_21F( "scriptable vista flag", "targetname" );

        if ( isdefined( var_4 ) )
        {
            foreach ( var_2 in var_4 )
                var_2 delete();
        }
    }
}

inithubholidayspawns()
{
    var_0 = spawn( "script_model", ( -182, 827.5, -23.5 ) );
    var_0.angles = ( 0, 0, 0 );
    var_0 setmodel( "foliage_s2_nor_spruce_tree_med_02" );
}

initresistancedevices()
{
    level endon( "game_ended" );

    if ( getdvarint( "spv_hub_resistance_event_enabled" ) == 1 && isdefined( level.devicesbegintrigger ) && isdefined( level.deviceinteract ) )
    {
        level.devicesbegintrigger _meth_80CE( &"HUB_DEVICES_01" );
        level.deviceinteract _meth_80CE( &"HUB_DEVICES_02" );

        for (;;)
        {
            level.devicesbegintrigger waittill( "trigger", var_0 );

            if ( isplayer( var_0 ) )
            {
                thread begindevicesequence();
                common_scripts\utility::_id_9D9F( "resistance_discoverable_begin", "targetname" );
            }

            level.devicesbegintrigger waittill( "event_complete" );
            common_scripts\utility::_id_9DA3( "resistance_discoverable_begin", "targetname" );
        }
    }
}

setupdevicestructs()
{
    if ( !isdefined( level.device01 ) )
        level.device01 = spawnstruct();

    level.device01.origin = ( -1518, 3728, -349.5 );
    level.device01.angles = ( 0, 333.8, 0 );
    level.devicestructs[0] = level.device01;

    if ( !isdefined( level.device02 ) )
        level.device02 = spawnstruct();

    level.device02.origin = ( -1554, 3407.5, -304.8 );
    level.device02.angles = ( 0, 77.6, 0 );
    level.devicestructs[1] = level.device02;

    if ( !isdefined( level.device03 ) )
        level.device03 = spawnstruct();

    level.device03.origin = ( -994.5, 3355.5, -309.5 );
    level.device03.angles = ( 0, 139.3, 0 );
    level.devicestructs[2] = level.device03;

    if ( !isdefined( level.device04 ) )
        level.device04 = spawnstruct();

    level.device04.origin = ( -822, 2697, -390 );
    level.device04.angles = ( 0, 125, 0 );
    level.devicestructs[3] = level.device04;

    if ( !isdefined( level.device05 ) )
        level.device05 = spawnstruct();

    level.device05.origin = ( -105.5, 3531, -321 );
    level.device05.angles = ( 0, 180, 0 );
    level.devicestructs[4] = level.device05;

    if ( !isdefined( level.device06 ) )
        level.device06 = spawnstruct();

    level.device06.origin = ( 738.5, 3073.5, -182 );
    level.device06.angles = ( 0, 345, 0 );
    level.devicestructs[5] = level.device06;

    if ( !isdefined( level.device07 ) )
        level.device07 = spawnstruct();

    level.device07.origin = ( 183, 3224, -252 );
    level.device07.angles = ( 0, 281, 0 );
    level.devicestructs[6] = level.device07;

    if ( !isdefined( level.device08 ) )
        level.device08 = spawnstruct();

    level.device08.origin = ( -463.5, 3611, -311 );
    level.device08.angles = ( 0, 308, 0 );
    level.devicestructs[7] = level.device08;

    if ( !isdefined( level.device09 ) )
        level.device09 = spawnstruct();

    level.device09.origin = ( -692.5, 3808.5, -341.3 );
    level.device09.angles = ( 0, 170, 0 );
    level.devicestructs[8] = level.device09;

    if ( !isdefined( level.device10 ) )
        level.device10 = spawnstruct();

    level.device10.origin = ( -660, 3373.5, -313.3 );
    level.device10.angles = ( 0, 36, 0 );
    level.devicestructs[9] = level.device10;

    if ( !isdefined( level.device11 ) )
        level.device11 = spawnstruct();

    level.device11.origin = ( -1556, 2323.5, -103 );
    level.device11.angles = ( 0, 155, 0 );
    level.devicestructs[10] = level.device11;

    if ( !isdefined( level.device12 ) )
        level.device12 = spawnstruct();

    level.device12.origin = ( -511, 2332.5, -118 );
    level.device12.angles = ( 1.23696, 172.769, 2.94067 );
    level.devicestructs[11] = level.device12;

    if ( !isdefined( level.device13 ) )
        level.device13 = spawnstruct();

    level.device13.origin = ( -1085.5, 2346, -1 );
    level.device13.angles = ( 353.859, 359.145, 7.94397 );
    level.devicestructs[12] = level.device13;

    if ( !isdefined( level.device14 ) )
        level.device14 = spawnstruct();

    level.device14.origin = ( -174.5, 2578, -144 );
    level.device14.angles = ( 341.999, 290.738, -18.5732 );
    level.devicestructs[13] = level.device14;

    if ( !isdefined( level.device15 ) )
        level.device15 = spawnstruct();

    level.device15.origin = ( -1183.5, 3884.5, -321 );
    level.device15.angles = ( 0, 226, 0 );
    level.devicestructs[14] = level.device15;

    if ( !isdefined( level.device16 ) )
        level.device16 = spawnstruct();

    level.device16.origin = ( -1603.5, 1874.5, -104 );
    level.device16.angles = ( 0, 132, 0 );
    level.devicestructs[15] = level.device16;

    if ( !isdefined( level.device17 ) )
        level.device17 = spawnstruct();

    level.device17.origin = ( -626, 1594.5, 59.8 );
    level.device17.angles = ( 0, 322, 0 );
    level.devicestructs[16] = level.device17;

    if ( !isdefined( level.device18 ) )
        level.device18 = spawnstruct();

    level.device18.origin = ( 265.5, 1718, 3.9 );
    level.device18.angles = ( 0, 253.7, 0 );
    level.devicestructs[17] = level.device18;

    if ( !isdefined( level.device19 ) )
        level.device19 = spawnstruct();

    level.device19.origin = ( -531, 793.5, 7.7 );
    level.device19.angles = ( 0, 127, 0 );
    level.devicestructs[18] = level.device19;

    if ( !isdefined( level.device20 ) )
        level.device20 = spawnstruct();

    level.device20.origin = ( 416.5, 597.5, 7.2 );
    level.device20.angles = ( 0, 215.9, 0 );
    level.devicestructs[19] = level.device20;
}

begindevicesequence()
{
    level endon( "game_ended" );
    setupdevicestructs();
    _func_18B( &"HUB_DEVICES_03" );
    var_0 = [];
    var_1 = 0;
    var_2 = 10;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = common_scripts\utility::random( level.devicestructs );
        var_0[var_3] = var_4;
        level.devicestructs = common_scripts\utility::_id_0F93( level.devicestructs, var_4 );
    }

    foreach ( var_6 in var_0 )
    {
        level.deviceinteract thread devicetimeout();
        level.deviceinteract.origin = var_6.origin;
        var_7 = spawn( "script_model", var_6.origin );
        var_7.angles = var_6.angles;
        var_7 setmodel( "hub_resistance_device_radio" );
        var_7 playsound( "mp_hammerhead_morse_lp" );
        _func_147( common_scripts\utility::_id_44F5( "hub_resistance_radio_ping" ), var_7, "tag_origin" );
        var_8 = level.deviceinteract common_scripts\utility::_id_A715( "timed_out", "trigger" );

        if ( var_8 == "timed_out" )
        {
            playsoundatpos( var_7.origin, "mp_ui_resistance_decoder_shutoff" );
            var_7 delete();
            var_1 = 0;
            break;
        }
        else
        {
            var_1++;

            if ( var_1 != var_2 )
                _func_18B( &"HUB_DEVICES_04" );

            level.deviceinteract notify( "decoded" );
            playfx( common_scripts\utility::_id_44F5( "hub_resistance_radio_ping" ), var_7.origin );
            playsoundatpos( var_7.origin, "mp_ui_resistance_decoder_shutoff" );
            var_7 delete();
        }
    }

    if ( var_1 == var_2 )
    {
        _func_18B( &"HUB_DEVICES_05" );
        level.deviceinteract.origin = ( -936, 4228, -544 );
        thread spawnresistancebomber();
        wait 120;
    }
    else
        _func_18B( &"HUB_DEVICES_06" );

    level.deviceinteract.origin = ( -936, 4228, -544 );
    level.devicesbegintrigger notify( "event_complete" );
}

devicetimeout()
{
    level endon( "game_ended" );
    self endon( "decoded" );
    wait 20;
    self notify( "timed_out" );
}

spawnresistancebomber()
{
    var_0 = _func_18E( "resistance_plane_spawn", "targetname" );
    var_1 = spawn( "script_model", var_0.origin );
    var_1.angles = ( 0, 90, 0 );
    var_1 setmodel( "usa_bomber_commando_vista" );
    var_1 _meth_8278( "mp_hub_resistance_bomber" );
    var_1 _id_0378::_id_8D74( "res_bomber_flyby_start" );
    wait 20;

    if ( isdefined( var_1 ) )
        var_1 delete();
}

monitorresistancebomber()
{
    level endon( "game_ended" );

    while ( getdvarint( "hub_complete_device_sequence", 0 ) == 0 )
        wait 1;

    spawnresistancebomber();
    setdvar( "hub_complete_device_sequence", 0 );
    thread monitorresistancebomber();
}

theaterscreenswap()
{
    var_0 = getdvarint( "spv_hub_cwl_theater_screen", 0 );

    if ( var_0 == 0 )
        return;

    if ( !level._id_0148 && !level._id_0149 )
        return;

    var_1 = "hub_theatre_screen_card_foreground";

    switch ( var_0 )
    {
        case 1:
            var_1 = "hub_theatre_screen_foreground_cwl";
            break;
        case 2:
            var_1 = "hub_theatre_screen_foreground_cwl_championship";
            break;
        case 3:
            var_1 = "hub_theatre_screen_foreground_cwl_atlanta";
            break;
        case 4:
            var_1 = "hub_theatre_screen_foreground_cwl_birmingham";
            break;
        case 5:
            var_1 = "hub_theatre_screen_foreground_cwl_seattle";
            break;
        case 6:
            var_1 = "hub_theatre_screen_foreground_cwl_anaheim";
            break;
        default:
            break;
    }

    var_2 = _func_18E( "theater_screen_foreground", "targetname" );
    var_2 delete();
    var_3 = spawn( "script_model", ( -1516.1, 2098.48, -21 ) );
    var_3 setmodel( var_1 );
    var_3.angles = ( 0, 85.4998, 0 );
}

_id_5376()
{
    waitframe();
    thread _id_52C5();
    thread _id_5355();
    thread _id_5298();
    thread _id_5324();
    thread _id_535F();
    thread _id_52BA();
}

_id_52C5()
{
    var_0 = _func_18E( "hq_zone_trigger", "targetname" );
    level._id_ACBC = var_0;
    level._id_ACBC thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_5298()
{
    var_0 = _func_18E( "beach_zone_trigger", "targetname" );
    level._id_ACBA = var_0;
    level._id_ACBA thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_5355()
{
    var_0 = _func_18E( "spawn_zone_trigger", "targetname" );
    level._id_ACBF = var_0;
    level._id_ACBF thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_5324()
{
    var_0 = _func_18E( "offTower_zone_trigger", "targetname" );
    level._id_ACBE = var_0;
    level._id_ACBE thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_535F()
{
    var_0 = _func_18E( "theatre_zone_trigger", "targetname" );
    level._id_ACC0 = var_0;
    level._id_ACC0 thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_52BA()
{
    var_0 = _func_18E( "firingrange_zone_trigger", "targetname" );
    level._id_ACBB = var_0;
    level._id_ACBB thread _id_0478::_id_9DC3( ::_id_4F46, ::_id_4F47 );
}

_id_4F46( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    if ( isdefined( self._id_295A ) && self._id_295A == var_0.targetname )
        return;

    if ( !isdefined( self._id_56C8 ) )
        self._id_56C8 = 0;

    if ( self._id_56C8 )
    {
        wait 2.5;

        if ( !var_0 _meth_858B( self.origin ) )
            return;
    }

    self._id_295A = var_0.targetname;

    if ( !self._id_572F )
        _id_04E0::_id_4F44( self._id_295A );
}

_id_4F47( var_0 )
{

}
