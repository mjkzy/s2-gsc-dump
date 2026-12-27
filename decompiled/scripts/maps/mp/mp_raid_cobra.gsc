// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04B7::main();
    _id_041E::main();
    maps\mp\mp_raid_cobra_fx::main();
    _id_02F2::_id_524C();
    _id_0483::main();
    maps\mp\mp_raid_cobra_lighting::main();
    maps\mp\mp_raid_cobra_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_raid_cobra" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_raid_cobra_osp";
    level._id_6C5E = "mp_raid_cobra_osp";
    level._id_3445 = "mp_raid_cobra_drone";
    level._id_343A = "mp_raid_cobra_drone";
    level._id_A853 = "mp_raid_cobra_warbird";
    level._id_A852 = "mp_raid_cobra_warbird";
    level._id_6514 = 0;
    level._id_75EE = 7.0;
    level.overridemaxagents = getdvarint( "scr_default_maxagents" );
    level._id_1BB7 = ::_id_1BB7;
    level thread _id_1BB8();
    level._id_7919 = maps\mp\mp_raid_cobra_vo::_id_A617;
    level.modeltoanimrefmapfunc = ::modeltoanimrefmapfunc;

    if ( !isdefined( level._id_A3FB ) )
        level._id_A3FB = [];

    level._id_A3FB["aimAtTarget"] = ::_id_97DC;
    level._id_A3FB["canFireAtTarget"] = ::_id_9786;
    level._effect["b17_large_flame"] = loadfx( "vfx/map/mp_raid_cobra/b17_large_flame" );
    level._effect["us_tank_sherman_player_muzzle"] = loadfx( "vfx/muzzleflash/us_tank_sherman_player_muzzle" );
    level._effect["raid_flak88_death"] = loadfx( "vfx/map/mp_raid_cobra/raid_flak88_death" );
    level._effect["raid_flak88_flash"] = loadfx( "vfx/map/mp_flak/mp_flak88_flash" );
    level._effect["raid_flak88_death_smoke"] = loadfx( "vfx/smoke/vehicle_destroyed_smoke_white_m" );
    _func_162( "mp_raids_cobra_depot_tarp_explode" );
    _func_162( "mp_raids_cobra_depot_tarp_loop" );
    _id_04FF::_id_86DA( "town_bombplant", "onBombExplodeFunc", ::_id_6BB7 );
    _id_04FA::_id_52FD( 1 );
    level._id_696E = [ "farm_hardpoint", "bridge_1", "bridge_2", "town_bombplant", "tank_escort" ];
    _id_0502::_id_8671( "raid_stop_watch_mode", 0 );
    thread maps\mp\mp_raid_cobra_vo::_id_5366();
    thread _id_7FC0();
    thread maps\mp\mp_raid_cobra_vo::_id_7FDF();
    thread _id_7FCE();
    thread _id_7FDB();
    thread _id_7FA1();
    thread _id_7F89();
    thread _id_7FB3();
    thread maps\mp\mp_raid_cobra_bridge::init();
    thread _id_7FCD();
    thread _id_7F9C();
    thread _id_7FB0();
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_cobra_allies_start_player01", "mp_raids_cobra_allies_start_player02", "mp_raids_cobra_allies_start_player03", "mp_raids_cobra_allies_start_player04", "mp_raids_cobra_allies_start_player05", "mp_raids_cobra_allies_start_player06" ];
    var_1 = [ "vm_raids_cobra_allies_start_cam01", "vm_raids_cobra_allies_start_cam02", "vm_raids_cobra_allies_start_cam03", "vm_raids_cobra_allies_start_cam04" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA, ::_id_0BFB ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
    level._id_54D0["allies"]._id_13B7 = ::_id_54D2;
    level._id_54D0["allies"]._id_6F27 = 1;
}

_id_54D7()
{
    var_0 = level._id_54D0["allies"].origin;
    var_1 = level._id_54D0["allies"].angles;
    var_2 = level._id_54D0["allies"]._id_8097;
    var_3 = _func_18E( "allies_intro_blocker", "targetname" );

    if ( isdefined( var_3 ) )
        var_3 _meth_805C();

    var_4 = spawn( "script_model", var_0 );
    var_4 setmodel( "vehicle_usa_trans_cckw_nophysics" );
    var_4 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_4 _meth_8495( "mp_raids_cobra_allies_start_truck", var_0, var_1 );
    var_4 thread _id_0C03( "tag_wheel_back_left" );
    var_4 thread _id_0C03( "tag_wheel_back_right" );
    var_4 thread maps\mp\mp_raid_cobra_aud::_id_5362( var_4, var_2 );
    var_5 = spawn( "script_model", var_0 );
    var_5 setmodel( "vehicle_usa_tank_sherman_75mm_no_turret" );
    var_5 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_5._id_56E8 = 1;
    var_5 _meth_8495( "mp_raids_cobra_allies_start_tank", var_0, var_1 );
    var_5 thread _id_0C01( "tag_wheel_front_left" );
    var_5 thread _id_0C01( "tag_wheel_front_right" );
    var_5 thread _id_0C01( "tag_wheel_back_left" );
    var_5 thread _id_0C01( "tag_wheel_back_right" );
    var_5 thread maps\mp\mp_raid_cobra_aud::_id_535D( var_5 );
    var_6 = spawn( "script_model", var_0 );
    var_6 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_6 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_6 linktosynchronizedparent( var_5, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_7 = spawn( "script_model", var_0 );
    var_7._id_267E = [ 1, 1, 1, 0, 0, 0 ];
    var_7 _meth_84C7( var_7._id_267E, "allies" );
    var_7 _meth_8495( "mp_raids_cobra_allies_start_driver", var_0, var_1 );
    var_7 thread _id_0502::_id_8C21( game["attackers"], 0 );
    var_8 = spawn( "script_model", var_0 );
    var_8._id_267E = [ 6, 1, 6, 6, 6, 0 ];
    var_8 _meth_84C7( var_8._id_267E, "allies" );
    var_8 _meth_8495( "mp_raids_cobra_allies_start_commander", var_0, var_1 );
    var_8 thread _id_0502::_id_8C21( game["attackers"], 0 );
    level._id_0C6F = spawnstruct();
    level._id_0C6F._id_543A = var_3;
    level._id_0C6F._id_9DDD = var_4;
    level._id_0C6F._id_9600 = var_5;
    level._id_0C6F._id_97F3 = var_6;
    level._id_0C6F._id_33F3 = var_7;
    level._id_0C6F._id_253D = var_8;
}

_id_0C04( var_0 )
{
    common_scripts\utility::_id_A70C( self, "death", level, "truck_finished" );

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_0C03( var_0 )
{
    level endon( "truck_finished" );
    self endon( "death" );
    var_1 = _func_2A8( common_scripts\utility::_id_44F5( "tank_tread_dust" ), self, var_0 );
    var_1 thread _id_0502::_id_8C21( game["attackers"], 0 );
    thread _id_0C04( var_1 );

    for (;;)
    {
        _func_14C( var_1 );
        wait 0.4;
    }
}

_id_0C02( var_0 )
{
    common_scripts\utility::_id_A70C( self, "death", level, "game_ended" );

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_0C01( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    var_1 = _func_2A8( common_scripts\utility::_id_44F5( "tank_tread_dust" ), self, var_0 );
    var_1 thread _id_0502::_id_8C21( game["attackers"], 0 );
    thread _id_0C02( var_1 );

    for (;;)
    {
        _func_14C( var_1 );
        wait 0.2;
    }
}

_id_54D4( var_0 )
{
    thread maps\mp\mp_raid_cobra_aud::_id_0C06();
}

_id_54D2( var_0, var_1 )
{
    self endon( "death" );
    var_2 = 1;
    var_3 = 1;
    var_4 = 1;
    setdvarifuninitialized( "scr_introquake_dist", 100.0 );
    setdvarifuninitialized( "scr_introquake_scale", 0.25 );
    setdvarifuninitialized( "scr_introquake_duration", 0.4 );

    for (;;)
    {
        self waittill( var_1, var_5 );

        if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0["allies"] ) )
            continue;

        var_6 = level._id_54D0["allies"]._id_8CA7[var_0].player;

        if ( !isdefined( var_6 ) )
            continue;

        var_7 = self.origin;
        var_8 = "step";

        if ( common_scripts\utility::_id_9467( var_5, "footstep_left" ) )
        {
            var_8 = _func_36D( var_5, "footstep_left_" );
            var_7 = self gettagorigin( "J_Ankle_LE" );
        }
        else if ( common_scripts\utility::_id_9467( var_5, "footstep_right" ) )
        {
            var_8 = _func_36D( var_5, "footstep_right_" );
            var_7 = self gettagorigin( "J_Ankle_RI" );
        }

        if ( var_2 && ( var_5 == "footstep_right_land" || var_5 == "footstep_left_land" ) )
        {
            var_2 = 0;
            var_9 = getdvarfloat( "scr_introquake_dist", 100.0 );
            var_10 = getdvarfloat( "scr_introquake_scale", 0.25 );
            var_11 = getdvarfloat( "scr_introquake_duration", 0.4 );
            _func_17F( var_10, var_11, var_7, var_9 );
        }
        else if ( var_4 && var_5 == "footstep_left_land" )
        {
            var_4 = 0;
            playfx( common_scripts\utility::_id_44F5( "footstep_dirt" ), var_7 );
        }
        else if ( var_3 && var_5 == "footstep_right_land" )
            var_3 = 0;

        switch ( var_8 )
        {
            case "step":
            default:
                _id_04F3::_id_79CB( "step_run_dirt", var_7 );
                break;
            case "truck":
                _id_04F3::_id_79CB( "step_land_lt_metal_vehicle", var_7 );
                common_scripts\utility::_id_2CB4( 0.15, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
                break;
            case "land":
                playfx( common_scripts\utility::_id_44F5( "footstep_dirt" ), var_7 );
                _id_04F3::_id_79CB( "step_land_hv_dirt", var_7 );
                common_scripts\utility::_id_2CB4( 0.1, _id_04F3::_id_79CF, "gear_rattle_crouch_drop", self );
                break;
            case "scuff":
            case "scrape":
                playfx( common_scripts\utility::_id_44F5( "footstep_dirt" ), var_7 );
                _id_04F3::_id_79CB( "step_scrape_dirt", var_7 );
                break;
        }

        common_scripts\utility::_id_2CB4( 0.2, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
    }
}

_id_0BF8( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.25, 120, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 1.25, 450, 2.0, 4.0, 5.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0BF9( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.5, 86, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0BFA( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.5, 45, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_0BFB( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 200, 10.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 0.25, 4000, 10.0, 4.0, 1.2 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_54D3()
{
    var_0 = level._id_0C6F._id_543A;
    var_1 = level._id_0C6F._id_9600;
    var_2 = level._id_0C6F._id_9DDD;
    var_3 = level._id_0C6F._id_97F3;
    var_4 = level._id_0C6F._id_33F3;
    var_5 = level._id_0C6F._id_253D;
    level._id_0C6F = undefined;

    if ( isdefined( var_0 ) && getdvarint( "trailer_disable_boundaries", 0 ) == 0 )
        var_0 _meth_805B();

    var_1 maps\mp\mp_raid_cobra_aud::_id_A6CC();
    var_1 maps\mp\mp_raid_cobra_aud::_id_9413();
    var_1 delete();
    var_3 delete();
    var_4 delete();
    var_5 delete();
    level notify( "truck_finished" );
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_cobra_axis_start_player01", "mp_raids_cobra_axis_start_player02", "mp_raids_cobra_axis_start_player03", "mp_raids_cobra_axis_start_player04", "mp_raids_cobra_axis_start_player05", "mp_raids_cobra_axis_start_player06" ];
    var_1 = [ "mp_raids_cobra_axis_start_camera" ];
    var_2 = [ ::_id_147F ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_intro", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"]._id_13B7 = ::_id_54D8;
}

_id_54D8( var_0, var_1 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_1, var_2 );

        if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0["axis"] ) )
            continue;

        var_3 = level._id_54D0["axis"]._id_8CA7[var_0].player;

        if ( !isdefined( var_3 ) )
            continue;

        var_4 = self.origin;
        var_5 = "step";

        if ( common_scripts\utility::_id_9467( var_2, "footstep_left" ) )
        {
            var_5 = _func_36D( var_2, "footstep_left_" );
            var_4 = self gettagorigin( "J_Ankle_LE" );
        }
        else if ( common_scripts\utility::_id_9467( var_2, "footstep_right" ) )
        {
            var_5 = _func_36D( var_2, "footstep_right_" );
            var_4 = self gettagorigin( "J_Ankle_RI" );
        }

        switch ( var_5 )
        {
            case "step":
            default:
                _id_04F3::_id_79CB( "step_run_dirt", var_4 );
                break;
            case "truck":
                _id_04F3::_id_79CB( "step_land_lt_metal_vehicle", var_4 );
                common_scripts\utility::_id_2CB4( 0.15, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
                break;
            case "land":
                playfx( common_scripts\utility::_id_44F5( "footstep_dirt" ), var_4 );
                _id_04F3::_id_79CB( "step_land_hv_dirt", var_4 );
                common_scripts\utility::_id_2CB4( 0.1, _id_04F3::_id_79CF, "gear_rattle_crouch_drop", self );
                break;
            case "scuff":
            case "scrape":
                playfx( common_scripts\utility::_id_44F5( "footstep_dirt" ), var_4 );
                _id_04F3::_id_79CB( "step_scrape_dirt", var_4 );
                break;
        }

        common_scripts\utility::_id_2CB4( 0.2, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
    }
}

_id_147F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.85, 325, 2.0, 4.0, 0 );
    var_1 = _id_0505::_id_3187( var_1, 0.85, 800, 2.0, 4.0, 9.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_7FB3()
{
    var_0 = 12.0;
    var_1 = 8.0;
    var_2 = "plane_notify";
    var_3 = common_scripts\utility::_id_46B5( "anim_church_steeple", "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    var_4 = var_3.origin;

    if ( !isdefined( var_4 ) )
        var_4 = ( 0, 0, 0 );

    var_5 = var_3.angles;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    level waittill( "runBridgeObjectiveComplete" );
    wait( var_1 );
    var_6 = spawn( "script_model", var_4 );
    var_6 setmodel( "usa_bomber_b17_raid" );
    var_6 _meth_8495( "mp_raids_cobra_church_plane_start", var_4, var_5, var_2 );
    var_6 thread _id_7FB1( var_2 );
    var_6 thread _id_7FB2();
    var_7 = _func_18E( "church_collapse_steeple", "targetname" );

    if ( isdefined( var_7 ) )
        var_7 delete();

    var_8 = spawn( "script_model", var_4 );
    var_8 setmodel( "mp_raid_cobra_church_steeple_broken_01" );
    var_8 _meth_8495( "mp_raids_cobra_church_steeple_start", var_4, var_5 );
    wait( var_0 );
    var_6 notify( "delete" );
    waitframe();
    var_6 delete();
}

_id_7FB2()
{
    self _meth_808C();
    var_0 = spawn( "script_origin", self.origin );
    var_0 _meth_8055( self, "tag_origin" );
    waitframe();
    self _meth_808C();
    _id_04F3::_id_79CF( "b17_mid_air_expl_close", self );
    wait 0.2;
    _id_04F3::_id_79CF( "b17_mid_air_expl_close", self );
    wait 0.1;
    _id_04F3::_id_79CF( "b17_tower_by", self );

    while ( _func_279( self ) == 0 )
        self waittill( "death" );

    var_0 delete();
    var_0 = undefined;
}

_id_7FB1( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_0, var_1 );

        switch ( var_1 )
        {
            case "start_fx":
                _func_147( level._effect["b17_large_flame"], self, "tag_origin" );
                break;
            case "hit_fx":
                _func_213( 55 );
                _id_04F3::_id_79CB( "b17_mid_air_expl_close", ( 6415.13, 859.602, 1304.13 ) );
                common_scripts\utility::_id_2CB4( 0.1, _id_04F3::_id_79CB, "b17_tower_hit", ( 6415.13, 859.602, 1204.13 ) );
                break;
            case "explode_fx":
            case "end":
                _func_148( level._effect["b17_large_flame"], self, "tag_origin" );
                break;
            default:
                break;
        }
    }
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_cobra_allieswin_cam01", "mp_raids_cobra_allieswin_cam02", "mp_raids_cobra_allieswin_cam03", "mp_raids_cobra_allieswin_cam04", "mp_raids_cobra_allieswin_camhold" ];
    var_1 = [ ::_id_6C87, ::_id_6C88, ::_id_6C89, ::_id_6C8A, undefined ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_team_win", "targetname" );
    level._id_6C86["allies"]._id_8097 = 7.0;
    level._id_6C86["allies"]._id_1F03 = var_0;
    level._id_6C86["allies"]._id_1F05 = var_1;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
    level._id_6C86["allies"]._id_1F06 = "genericprop_x3";
    level._id_6C86["allies"]._id_1F08 = "j_prop_1";
}

_id_6C87( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 2, 200 );
    common_scripts\utility::_id_2CBE( 0.5, ::_meth_84B7, 2, 110 );
}

_id_6C88( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 5, 825 );
}

_id_6C89( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 0.8, 150 );
}

_id_6C8A( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 0.8, 1250 );
}

_id_6C8D()
{
    var_0 = "vignette_notify";
    maps\mp\mp_raid_cobra_aud::_id_8C36();
    var_1 = getentarray( "misc_turret_flak88", "classname" );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    var_2 = _func_1E1();

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4._id_9EDD ) )
            var_4._id_9EDD _meth_805C();

        var_4 _meth_805C();
    }

    var_6 = level._id_6C86["allies"].origin;
    var_7 = level._id_6C86["allies"].angles;
    var_8 = [ "mp_raids_cobra_allieswin_flak01", "mp_raids_cobra_allieswin_flak02", "mp_raids_cobra_allieswin_flak03", "mp_raids_cobra_allieswin_flak04", "mp_raids_cobra_allieswin_flak05" ];
    var_9 = [];

    for ( var_10 = 0; var_10 < 5; var_10++ )
    {
        var_11 = spawn( "script_model", var_6 );
        var_11 setmodel( "ger_btry_flak88_turret_up_01_mp" );
        var_11 _meth_8495( var_8[var_10], var_6, var_7, var_0 );
        var_11 thread _id_0C07( var_0 );
        var_9[var_9.size] = var_11;
    }

    var_12 = spawn( "script_model", var_6 );
    var_12 setmodel( "vehicle_usa_tank_sherman_75mm_no_turret" );
    var_12._id_56E8 = 1;
    var_12 _meth_8495( "mp_raids_cobra_allieswin_tank", var_6, var_7, var_0 );
    var_12 thread _id_0C07( var_0 );
    var_12 thread maps\mp\mp_raid_cobra_aud::_id_535D( var_12 );
    var_13 = [ "mp_raids_cobra_allieswin_plane01", "mp_raids_cobra_allieswin_plane02", "mp_raids_cobra_allieswin_plane03" ];
    var_14 = [];

    for ( var_15 = 0; var_15 < 3; var_15++ )
    {
        var_16 = spawn( "script_model", var_6 );
        var_16 setmodel( "usa_fighter_thunderbolt" );
        var_16 _meth_8495( var_13[var_15], var_6, var_7 );
        var_14[var_14.size] = var_16;
    }

    var_17 = [];
    var_18 = [];
    var_19 = [];
    var_20 = [ "mp_raids_cobra_allieswin_allies01", "mp_raids_cobra_allieswin_allies02", "mp_raids_cobra_allieswin_allies03" ];
    var_21 = [ "mp_raids_cobra_allieswin_axis01", "mp_raids_cobra_allieswin_axis02", "mp_raids_cobra_allieswin_axis03", "mp_raids_cobra_allieswin_axis04", "mp_raids_cobra_allieswin_axis05", "mp_raids_cobra_allieswin_axis06" ];
    var_22 = _id_0502::_id_4627( game["attackers"] );
    var_22 = common_scripts\utility::array_randomize( var_22 );

    for ( var_23 = 0; var_23 < 3; var_23++ )
    {
        var_24 = spawn( "script_model", var_6 );
        var_25 = "m1garand_mp";

        if ( var_23 < var_22.size && isdefined( var_22[var_23]._id_267E ) )
        {
            var_24 _meth_84C7( var_22[var_23]._id_267E, "allies" );
            var_25 = var_22[var_23] _id_0505::_id_470D( "m1garand_mp" );
        }
        else
            var_24 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "allies" );

        var_26 = spawn( "weapon_" + var_25, ( 0, 0, 0 ), 1 );
        var_26 _meth_8055( var_24, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_19[var_19.size] = var_26;
        var_24 _meth_8495( var_20[var_23], var_6, var_7 );
        var_18[var_18.size] = var_24;
    }

    for ( var_23 = 0; var_23 < 6; var_23++ )
    {
        var_27 = spawn( "script_model", var_6 );
        var_27 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
        var_26 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
        var_26 _meth_8055( var_27, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_19[var_19.size] = var_26;
        var_27 _meth_8495( var_21[var_23], var_6, var_7 );
        var_17[var_17.size] = var_27;
    }

    level._id_0C70 = spawnstruct();
    level._id_0C70._id_9F96 = var_9;
    level._id_0C70._id_3AAD = var_14;
    level._id_0C70._id_0C71 = var_18;
    level._id_0C70._id_148D = var_17;
    level._id_0C70._id_A9E7 = var_19;
    level waittillmatch( "camRigCut", "4" );
    var_12 maps\mp\mp_raid_cobra_aud::_id_9413();
    var_12 delete();
    var_14[0] common_scripts\utility::_id_2CB4( 0.3666, _id_04F3::_id_79CF, "p47_flyby_left", var_14[0] );
    var_14[1] common_scripts\utility::_id_2CB4( 0.6666, _id_04F3::_id_79CF, "p47_flyby", var_14[1] );
    var_14[2] common_scripts\utility::_id_2CB4( 0.8766, _id_04F3::_id_79CF, "p47_flyby_right", var_14[2] );
}

_id_6C8B()
{
    var_0 = level._id_0C70._id_9F96;
    var_1 = level._id_0C70._id_3AAD;
    var_2 = level._id_0C70._id_0C71;
    var_3 = level._id_0C70._id_148D;
    var_4 = level._id_0C70._id_A9E7;
    level._id_0C70 = undefined;
    common_scripts\utility::_id_0F71( var_4, ::delete );
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
}

_id_0C07( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_0, var_1 );

        switch ( var_1 )
        {
            case "hit_fx":
                _func_147( common_scripts\utility::_id_44F5( "raid_flak88_death" ), self, "tag_brass" );
                _id_04F3::_id_79CF( "flak88_explo", self, "tag_brass" );
                break;
            case "fire_artillery":
                _func_147( common_scripts\utility::_id_44F5( "us_tank_sherman_player_muzzle" ), self, "tag_flash" );
                _id_04F3::_id_79CF( "tank_sherman_turret_fire", self, "tag_flash" );
                break;
            case "switch_to_destroyed_model":
                self setmodel( self.model + "_destroyed" );
                break;
        }
    }
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_cobra_axiswin_cam01", "mp_raids_cobra_axiswin_cam02", "mp_raids_cobra_axiswin_cam03", "mp_raids_cobra_axiswin_cam04", "mp_raids_cobra_axiswin_camhold" ];
    var_1 = [ ::_id_6C8E, ::_id_6C8F, ::_id_6C90, ::_id_6C91, undefined ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_team_win", "targetname" );
    level._id_6C86["axis"]._id_8097 = 7.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
    level._id_6C86["axis"]._id_1F06 = "genericprop_x3";
    level._id_6C86["axis"]._id_1F08 = "j_prop_1";
}

_id_6C8E( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 0.6, 390 );
}

_id_6C8F( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 2.9, 50 );
    common_scripts\utility::_id_2CBE( 0.3, ::_meth_84B7, 2.9, 4400 );
}

_id_6C90( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 0.6, 1100 );
}

_id_6C91( var_0 )
{
    self _meth_84B4();
    self _meth_84B7( 0.45, 530 );
}

_id_6C94()
{
    var_0 = "vignette_notify";
    maps\mp\mp_raid_cobra_aud::_id_8C36();
    var_1 = getentarray( "misc_turret_flak88", "classname" );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    var_2 = level._id_6C86["axis"].origin;
    var_3 = level._id_6C86["axis"].angles;
    var_4 = common_scripts\utility::_id_46B5( "anim_team_win_2", "targetname" );

    if ( !isdefined( var_4 ) )
        return;

    var_5 = var_4.origin;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    var_6 = var_4.angles;

    if ( !isdefined( var_6 ) )
        var_6 = ( 0, 0, 0 );

    var_7 = [ "mp_raids_cobra_axiswin_flak01", "mp_raids_cobra_axiswin_flak02", "mp_raids_cobra_axiswin_flak03", "mp_raids_cobra_axiswin_flak04", "mp_raids_cobra_axiswin_flak05" ];
    var_8 = [];

    for ( var_9 = 0; var_9 < 5; var_9++ )
    {
        var_10 = spawn( "script_model", var_2 );
        var_10 setmodel( "ger_btry_flak88_turret_up_01_mp" );
        var_10 _meth_8495( var_7[var_9], var_2, var_3, var_0 );
        var_10 thread _id_1487( var_0 );
        var_8[var_8.size] = var_10;
    }

    var_11 = spawn( "script_model", var_2 );
    var_11 setmodel( "usa_bomber_b17_raid" );
    var_11 _meth_8495( "mp_raids_cobra_axiswin_plane", var_2, var_3, var_0 );
    var_11 thread _id_1487( var_0 );
    var_12 = [ "mp_raids_cobra_axiswin_farbomber01", "mp_raids_cobra_axiswin_farbomber02", "mp_raids_cobra_axiswin_farbomber03" ];
    var_13 = [];

    for ( var_14 = 0; var_14 < 3; var_14++ )
    {
        var_15 = spawn( "script_model", var_2 );
        var_15 setmodel( "usa_bomber_b17_vista" );
        var_15 _meth_8495( var_12[var_14], var_2, var_3 );
        var_13[var_13.size] = var_15;
    }

    var_16 = [];
    var_17 = [];
    var_18 = [ "mp_raids_cobra_axiswin_ger01", "mp_raids_cobra_axiswin_ger02", "mp_raids_cobra_axiswin_ger03", "mp_raids_cobra_axiswin_ger04", "mp_raids_cobra_axiswin_ger05", "mp_raids_cobra_axiswin_ger06" ];

    foreach ( var_20 in var_18 )
    {
        var_21 = spawn( "script_model", var_5 );
        var_21 setmodel( "mp_raid_cobra_ger_soldier" );
        var_21 _meth_8495( var_20, var_5, var_6 );
        var_22 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
        var_22 _meth_8055( var_21, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_17[var_17.size] = var_22;
        var_16[var_16.size] = var_21;
    }

    var_24 = _id_0502::_id_4627( game["defenders"] );
    var_24 = common_scripts\utility::array_randomize( var_24 );
    var_25 = [ "mp_raids_cobra_axiswin_axis01", "mp_raids_cobra_axiswin_axis02", "mp_raids_cobra_axiswin_axis03", "mp_raids_cobra_axiswin_axis04", "mp_raids_cobra_axiswin_axis05", "mp_raids_cobra_axiswin_axis06" ];
    var_26 = [];
    var_27 = [];

    for ( var_28 = 0; var_28 < 6; var_28++ )
    {
        var_29 = spawn( "script_model", var_2 );

        if ( var_28 < var_24.size )
        {
            var_29 _meth_84C7( var_24[var_28]._id_267E, "axis" );
            var_30 = var_24[var_28] _id_0505::_id_470D( "m1garand_mp" );
            var_31 = "weapon_" + var_30;
            var_32 = spawn( var_31, ( 0, 0, 0 ), 1 );
            var_32 _meth_8055( var_29, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_27[var_27.size] = var_32;
        }
        else
        {
            var_29 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
            var_32 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
            var_32 _meth_8055( var_29, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_27[var_27.size] = var_32;
        }

        var_29 _meth_8495( var_25[var_28], var_2, var_3 );
        var_26[var_26.size] = var_29;
    }

    var_33 = [];
    var_34 = [ "mp_raids_cobra_axiswin_truck01", "mp_raids_cobra_axiswin_truck02", "mp_raids_cobra_axiswin_truck03" ];

    foreach ( var_36 in var_34 )
    {
        var_37 = spawn( "script_model", var_5 );
        var_37 setmodel( "vehicle_ger_trans_opel_blitz" );
        var_37 _meth_8495( var_36, var_5, var_6 );
        var_33[var_33.size] = var_37;
    }

    var_39 = "mp_raids_cobra_axiswin_driver";
    var_40 = spawn( "script_model", var_5 );
    var_40 setmodel( "mp_raid_cobra_ger_soldier" );
    var_40 _meth_8495( var_39, var_5, var_6 );
    var_41 = "mp_raids_cobra_axiswin_tank01";
    var_42 = spawn( "script_model", var_5 );
    var_42 setmodel( "vehicle_ger_tank_king_tiger" );
    var_42._id_56E8 = 1;
    var_42 _meth_8495( var_41, var_5, var_6 );
    _func_147( common_scripts\utility::_id_44F5( "tank_tread_dust_mp_vin" ), var_42, "tag_wheel_back_left" );
    _func_147( common_scripts\utility::_id_44F5( "tank_tread_dust_mp_vin" ), var_42, "tag_wheel_back_right" );
    level._id_148C = spawnstruct();
    level._id_148C._id_9F96 = var_8;
    level._id_148C._id_18D7 = var_11;
    level._id_148C._id_18E9 = var_13;
    level._id_148C._id_8F0A = var_16;
    level._id_148C._id_A9E7 = var_17;
    level._id_148C._id_732F = var_26;
    level._id_148C._id_73A5 = var_27;
    level._id_148C._id_9E03 = var_33;
    level._id_148C._id_33F3 = var_40;
    level._id_148C._id_9600 = var_42;
}

_id_6C92()
{
    var_0 = level._id_148C._id_9F96;
    var_1 = level._id_148C._id_18D7;
    var_2 = level._id_148C._id_18E9;
    var_3 = level._id_148C._id_8F0A;
    var_4 = level._id_148C._id_A9E7;
    var_5 = level._id_148C._id_732F;
    var_6 = level._id_148C._id_73A5;
    var_7 = level._id_148C._id_9E03;
    var_8 = level._id_148C._id_33F3;
    var_9 = level._id_148C._id_9600;
    level._id_148C = undefined;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_4, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    common_scripts\utility::_id_0F71( var_6, ::delete );
    common_scripts\utility::_id_0F71( var_5, ::delete );
    common_scripts\utility::_id_0F71( var_7, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    var_8 delete();
    var_1 delete();
    var_9 delete();
}

_id_1487( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_0, var_1 );
        thread _id_1488( var_0, var_1 );
    }
}

_id_1488( var_0, var_1 )
{
    self endon( "death" );

    switch ( var_1 )
    {
        case "hit_fx":
            _func_147( common_scripts\utility::_id_44F5( "b17_vin_flak" ), self, "tag_origin" );
            _func_147( common_scripts\utility::_id_44F5( "raid_flak88_death" ), self, "tag_origin" );
            _func_147( common_scripts\utility::_id_44F5( "b17_large_flame" ), self, "tag_origin" );
            _func_147( common_scripts\utility::_id_44F5( "b17_crash_wing_effect" ), self, "J_Wing_Dest_LE" );
            _id_04F3::_id_79CF( "b17_mid_air_expl_close", self, "tag_origin" );
            _id_04F3::_id_79CF( "b17_death_fall", self, "tag_origin" );
            wait 2.333;
            playfx( common_scripts\utility::_id_44F5( "raid_b17_plane_impact_expl" ), self gettagorigin( "tag_origin" ) );
            break;
        case "fire_artillery":
            _func_147( common_scripts\utility::_id_44F5( "raid_flak88_flash" ), self, "tag_flash" );
            _id_04F3::_id_79CB( "flak88_fire", self gettagorigin( "tag_flash" ) + ( 0, 0, 8 ) );
            break;
        default:
            break;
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
                case "farm_hardpoint":
                    var_1 = var_1 + ( 6 + _func_0A3( 8 ) );
                    break;
                case "bridge_2":
                case "bridge_1":
                    var_1 = var_1 + ( 4 + _func_0A3( 7 ) );
                    break;
                case "town_bombplant":
                    var_1 = var_1 + ( 2 + _func_0A3( 6 ) );
                    break;
                case "tank_escort":
                    var_1 = var_1 + _func_0A3( 5 );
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
    var_3 = 1.0;

    if ( var_0 == "farm_hardpoint" )
    {
        var_1 = 0.8;
        var_2 = 0.6;
        var_3 = 0.4;
    }
    else if ( var_0 == "bridge_1" || var_0 == "bridge_2" )
    {
        var_1 = 0.9;
        var_2 = 0.75;
        var_3 = 0.6;
    }
    else if ( var_0 == "town_bombplant" )
    {
        var_1 = 1.0;
        var_2 = 0.9;
        var_3 = 0.8;
    }

    var_4 = [];
    var_5 = spawnstruct();
    var_5._id_A9FE = 2.2857141;
    var_5._id_689D = 1;
    var_5._id_7B79 = "fighter_strike";
    var_4[var_4.size] = var_5;
    var_6 = spawnstruct();
    var_6._id_A9FE = 1.6 * var_1;
    var_6._id_689D = 3;
    var_6._id_7B79 = "mortar_strike";
    var_4[var_4.size] = var_6;
    var_7 = spawnstruct();
    var_7._id_A9FE = 1.4117646 * var_2;
    var_7._id_689D = 1;
    var_7._id_7B79 = "missile_strike";
    var_4[var_4.size] = var_7;
    var_8 = spawnstruct();
    var_8._id_A9FE = 1.0 * var_3;
    var_8._id_689D = 1;
    var_8._id_7B79 = "airstrike";
    var_8._id_6739 = 1;
    var_4[var_4.size] = var_8;
    var_9 = 0;

    foreach ( var_11 in var_4 )
        var_9 = var_9 + var_11._id_A9FE;

    return var_4;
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

_id_7FC0()
{
    level endon( "game_ended" );
    common_scripts\utility::_id_0FB2( getentarray( "town_bombplant_show", "targetname" ), _id_0502::_id_7997 );
    waittillframeend;
    var_0 = _id_7F9E();
    _id_0502::_id_7B35();
    _id_0502::_id_86DE( _id_0501::_id_4647( "useHoldBuild_objectiveTime" ), 2 );
    _id_7F8B();
    _id_0502::_id_7B35();
    _id_0502::_id_86DE( _id_0501::_id_4647( "bomb_objectiveTime" ), 3 );
    childthread _id_4A69();
    var_0 = _id_7FD9();
    _id_0502::_id_7B35();
    _id_0502::_id_86DE( _id_0501::_id_4647( "escort_objectiveTime" ), 4 );
    _id_7FD1( var_0 );
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

_id_7F9E()
{
    level notify( "runFarmObjective" );

    if ( level._id_6514 )
        _id_04FF::_id_6972( "farm_bombplant" );

    _id_04FF::_id_6972( "farm_hardpoint" );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "capture_objectiveTime" ), 1 );
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    var_0 = _id_0502::_id_6514();
    var_0 thread _id_0502::_id_6517( "farm_hardpoint", _id_04FF::_id_6982, "farm_hardpoint" );

    if ( level._id_6514 )
        var_0 thread _id_0502::_id_6517( "farm_bombplant", _id_04FF::_id_6982, "farm_bombplant" );

    var_1 = getentarray( "farm_bombplant_show", "targetname" );

    foreach ( var_3 in var_1 )
        var_3 _meth_805C();

    var_5 = var_0 _id_0502::_id_6516();

    if ( var_5 == "farm_bombplant" )
    {
        _id_04FF::_id_6935( "farm_hardpoint" );
        var_6 = getentarray( "farm_bombplant_delete", "targetname" );

        foreach ( var_3 in var_6 )
            var_3 delete();

        foreach ( var_3 in var_1 )
            var_3 _meth_805B();
    }
    else if ( var_5 == "farm_hardpoint" )
    {
        if ( level._id_6514 )
            _id_04FF::_id_6935( "farm_bombplant" );
    }
    else
    {

    }

    level notify( "runFarmObjectiveComplete", var_5 );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "farm_hardpoint" );
    return var_5;
}

_id_7F8B()
{
    level notify( "runBridgeObjective" );
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_04FF::_id_6972( "bridge_1" );
    _id_04FF::_id_6982( "bridge_1" );
    _id_04FF::_id_6972( "bridge_2" );
    _id_04FF::_id_6982( "bridge_2" );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "bridge_2" );
    level notify( "runBridgeObjectiveComplete" );
}

_id_4A69()
{
    level._id_97C5[0] _id_0502::_id_93FE();
    level common_scripts\utility::_id_A71A( 40, "raidTownObjectiveComplete" );
    level._id_97C5[0] thread _id_0502::_id_2FC4();
}

_id_6BB7( var_0, var_1 )
{
    var_2 = getentarray( "town_bombplant_delete", "targetname" );
    common_scripts\utility::_id_0FB2( var_2, ::_id_9B74 );
    var_3 = getentarray( "town_bombplant_show", "targetname" );
    common_scripts\utility::_id_0FB2( var_3, ::_id_9B75 );
    var_4 = getentarray( "town_bombplant_swap", "targetname" );
    common_scripts\utility::_id_0FB2( var_4, ::_id_9B76 );
    thread _id_9B78();
}

#using_animtree("animated_props");

_id_9B78()
{
    var_0 = _func_18E( "town_bombplant_tarp", "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    var_0 setmodel( "mp_raid_cobra_supply_depot_tarp_01" );
    var_0 _meth_8276( "mp_raids_cobra_depot_tarp_explode" );
    var_1 = _func_065( %mp_raids_cobra_depot_tarp_explode );
    wait( var_1 );
    var_0 _meth_8276( "mp_raids_cobra_depot_tarp_loop" );
}

_id_9B77()
{
    if ( !isdefined( self.model ) )
        return;

    var_0 = 1.0;
    var_1["ger_wagon_supply_01"] = var_0;
    var_1["ger_wagon_supply_tarp_01"] = var_0;
    var_1["mp_raid_cobra_ammo_stack_01"] = var_0;
    var_1["mp_raid_cobra_ammo_stack_dest_01"] = var_0;
    var_2 = 0.85;
    var_1["mp_raid_cobra_ammo_stack_02"] = var_2;
    var_1["mp_raid_cobra_ammo_stack_dest_02"] = var_2;
    var_3 = 0.65;
    var_1["mp_raid_cobra_ammo_stack_03"] = var_3;
    var_1["mp_raid_cobra_ammo_stack_dest_03"] = var_3;
    var_4 = var_1[self.model];

    if ( !isdefined( var_4 ) )
        return;

    wait( var_4 );
}

_id_9B74()
{
    _id_9B77();
    self delete();
}

_id_9B75()
{
    _id_9B77();
    _id_0502::_id_79C6();
}

_id_9B76()
{
    var_0["ger_wagon_supply_01"] = "ger_wagon_supply_01_burned";
    _id_9B77();
    self setmodel( var_0[self.model] );
}

_id_7FD9( var_0 )
{
    level notify( "runAAGunObjective", var_0 );
    _id_0502::_id_697F( "ammoDepotObjective" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 6 );
    _id_04FF::_id_6972( "town_bombplant" );

    if ( level._id_6514 )
        _id_04FF::_id_6972( "town_destruction" );

    var_1 = _id_0502::_id_6514();
    var_1 thread _id_0502::_id_6517( "town_bombplant", _id_04FF::_id_6982, "town_bombplant" );

    if ( level._id_6514 )
        var_1 thread _id_0502::_id_6517( "town_destruction", _id_04FF::_id_6982, "town_destruction" );

    var_2 = var_1 _id_0502::_id_6516();

    if ( var_2 == "town_bombplant" )
    {
        if ( level._id_6514 )
            _id_04FF::_id_6935( "town_destruction" );

        level thread _id_7FD8();
    }
    else if ( var_2 == "town_destruction" )
        _id_04FF::_id_6935( "town_bombplant" );
    else
    {

    }

    level notify( "raidTownObjectiveComplete", var_2 );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "town_bombplant" );
    return var_2;
}

_id_7FD1( var_0 )
{
    _func_032( "ui_raid_objective_index_allies", 3 );
    _func_032( "ui_raid_objective_index_axis", 7 );
    var_1 = getentarray( "delete_for_tank_objective", "targetname" );

    foreach ( var_3 in var_1 )
        var_3 delete();

    if ( var_0 == "town_bombplant" )
        var_5 = "tank_escort";
    else
        var_5 = "tank_hedgerow";

    _id_04FF::_id_6972( var_5 );
    _id_04FF::_id_6982( var_5 );
    level notify( "raidTankObjectiveComplete" );
}

_id_7F89()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_863D( "axis_B", "active", 5 );
    _id_04F4::_id_863D( "axis_C", "active", 5 );
    _id_04F4::_id_863D( "axis_D", "active", 5 );
    _id_04F4::_id_863D( "axis_E", "active", 5 );
    _id_04F4::_id_863D( "axis_F", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
    level waittill( "runFarmObjectiveComplete" );
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
    _id_04F4::_id_863D( "axis_A", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    level waittill( "runBridgeObjectiveComplete" );
    level thread _id_04F4::_id_9C77( "allies_C", 20 );
    _id_04F4::_id_863D( "axis_B", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C", "axis_C" ] );
    level waittill( "raidTownObjectiveComplete" );
    level thread _id_04F4::_id_9C77( "allies_D", 20 );
    _id_04F4::_id_863D( "axis_C", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_D", "axis_D" ] );
    level waittill( "tank_checkpoint_1" );
    level thread _id_04F4::_id_9C77( "allies_E", 20 );
    _id_04F4::_id_863D( "axis_D", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_E", "axis_E" ] );
    level waittill( "tank_checkpoint_2" );
    level thread _id_04F4::_id_9C77( "allies_F", 20 );
    _id_04F4::_id_863D( "axis_E", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_F", "axis_F" ] );
}

_id_7FCE()
{
    _id_0502::_id_8691( "A", "A", "A" );
    level waittill( "runFarmObjectiveComplete" );
    level thread _id_0502::_id_90A7( "B", "Z", 20, "B", "B" );
    level waittill( "runBridgeObjectiveComplete" );
    level thread _id_0502::_id_90A7( "E", undefined, 20, "E", "E" );
    level waittill( "raidTownObjectiveComplete" );
    level thread _id_0502::_id_90A7( "F", undefined, 20, "F", "F" );
    level waittill( "tank_checkpoint_1" );
    level thread _id_0502::_id_90A7( "G", undefined, 20, "G", "G" );
    level waittill( "tank_checkpoint_2" );
    level thread _id_0502::_id_90A7( "H", undefined, 20, "H", "H" );
}

_id_7FDB()
{
    level._id_7961 = [];
    _id_08B5( 10 );
    wait 1;
    _id_08B5( 99 );
    thread _id_A482();
    thread _id_A47F();
    thread _id_A488();
    thread _id_A481();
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

_id_A482()
{
    level waittill( "runFarmObjectiveComplete" );
    _id_2A79( [ 10 ], 0 );
    _id_08B5( 20 );
}

_id_A47F()
{
    level waittill( "runBridgeObjectiveComplete" );
    _id_2A79( [ 10, 20 ], 0 );
    _id_08B5( 30 );
}

_id_A488()
{
    level waittill( "raidTownObjectiveComplete" );
    _id_2A79( [ 10, 20, 30 ], 0 );
    _id_08B5( 40 );
}

_id_A481()
{
    level waittill( "game_ended" );
    _id_2A79( [ 10, 20, 30, 40 ], 0 );
    _id_2A79( [ 99 ], 1 );
}

_id_7F9C()
{
    level waittill( "runFarmObjectiveComplete" );
    level notify( "tank_move_to_bridge" );

    if ( !isdefined( level._id_79C2._id_97C0 ) )
        level._id_79C2._id_97C0 = [];

    level._id_79C2._id_97C0["tank_move_to_bridge"] = 1;
    level waittill( "runBridgeObjectiveComplete" );
    level notify( "tank_move_to_ammo_dump" );

    if ( !isdefined( level._id_79C2._id_97C0 ) )
        level._id_79C2._id_97C0 = [];

    level._id_79C2._id_97C0["tank_move_to_ammo_dump"] = 1;
}

_id_7FB0()
{
    level endon( "runFarmObjectiveComplete" );
    level endon( "game_ended" );
    var_0 = _func_18E( "manor_damage_trigger", "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    var_1 = 5.0;
    var_2 = 500;
    var_3 = 500;

    for (;;)
    {
        var_0 waittill( "damage", var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 );

        if ( var_8 == "MOD_EXPLOSIVE" || var_8 == "MOD_GRENADE_SPLASH" )
        {
            var_3 = var_3 + var_4;

            if ( var_3 >= var_2 )
            {
                common_scripts\_exploder::exploder( 19 );
                var_3 = 0;
                wait( var_1 );
            }
        }
    }
}

_id_7FD8()
{
    common_scripts\_exploder::exploder( 31 );
    wait 1.5;
    common_scripts\_exploder::exploder( 32 );
}

_id_97DC( var_0, var_1 )
{
    level endon( "game_ended" );

    if ( isdefined( self._id_9716 ) && common_scripts\utility::_id_0F79( self._id_9716, var_0 ) )
        return;

    if ( isdefined( self._id_9696 ) && self._id_9696.targetname == var_0 )
    {
        self._id_9696._id_01A4._id_9827 = undefined;
        _id_97B3();
        return;
    }

    self notify( "stopRandomTankTargeting" );
    var_2 = getentarray( var_0, "targetname" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( var_5.classname == "script_brushmodel" )
        {
            var_5 delete();
            continue;
        }

        var_3[var_3.size] = var_5;
    }

    self._id_9734 = 1;
    self._id_9696 = spawnstruct();
    self._id_9696.targetname = var_0;
    self._id_9696._id_01A4 = var_3[0];
    self._id_9696._id_9832 = var_3[0].origin + ( 0, 0, 75 );
    self _meth_825B( self._id_9696._id_9832 );
    self._id_9696._id_01A4 notify( "tank_targeting_ent" );
    self._id_9696._id_01A4._id_9827 = 1;
}

_id_9786( var_0, var_1 )
{
    level endon( "game_ended" );

    if ( !isdefined( self._id_9696 ) )
        return;

    while ( isdefined( self._id_9696 ) && !_id_0503::_id_57FA( self._id_9696._id_9832 ) )
        waitframe();

    if ( !isdefined( self._id_9696 ) )
        return;

    _id_0503::_id_3C22( self );
    self._id_9696._id_01A4 thread _id_4AFA();

    if ( !isdefined( self._id_9716 ) )
        self._id_9716 = [];

    self._id_9716[self._id_9716.size] = var_0;
    wait 0.5;
    _id_97B3();
}

_id_4AFA()
{
    wait 0.15;
    var_0 = spawn( "script_model", self.origin );
    var_0.angles = self.angles;
    var_0 setmodel( self.model + "_destroyed" );
    var_0 _meth_8276( "ger_btry_flak88_turret_destroy", "flak88_anim" );
    _func_147( common_scripts\utility::_id_44F5( "raid_flak88_death" ), var_0, "tag_brass" );
    playfx( common_scripts\utility::_id_44F5( "raid_flak88_death_smoke" ), var_0.origin );
    _id_04F3::_id_79CF( "flak88_explo", var_0, "tag_pitch" );
    self delete();
    level notify( "tank_target_destroyed" );
}

_id_97B3()
{
    self._id_9696 = undefined;
    self._id_9734 = 0;
    self _meth_825D();
}

_id_1BBA( var_0, var_1 )
{
    var_2 = 0;
    var_3 = _func_0A5( 0.05, 0.35 );

    if ( isdefined( var_1 ) && _func_0C0( var_1 ) )
    {
        foreach ( var_5 in var_1 )
        {
            wait( var_5 );
            _id_04F3::_id_79CB( "wood_break_med_conc", var_0.origin );
        }
    }
}

_id_1BB4()
{
    self notify( "objectiveAnimNotetracks" );
    self endon( "objectiveAnimNotetracks" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "breakObject", var_0 );

        if ( var_0 == "end" )
            self delete();
    }
}

_id_1BB6( var_0, var_1, var_2 )
{
    if ( var_2 > 0 )
        wait( var_2 );

    var_0 setmodel( level._id_1BB9[var_0.model] );
    var_0 _meth_8278( var_1, "breakObject" );
    var_0 thread _id_1BB4();
}

_id_1BB3( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = 0;

    switch ( var_1 )
    {
        default:
            break;
        case "mp_raids_cobra_tank_crates_group_a_01b_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_a_01a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_a_02b_start":
            var_2 = [ 1.05 ];
            var_3 = 0.9;
            break;
        case "mp_raids_cobra_tank_crates_group_a_02a_start":
            var_2 = [ 0.9 ];
            var_3 = 0.9;
            break;
        case "mp_raids_cobra_tank_crates_group_a_03b_start":
            var_2 = [ 1.45 ];
            var_3 = 1.5;
            break;
        case "mp_raids_cobra_tank_crates_group_a_03a_start":
            var_2 = [ 1.45 ];
            var_3 = 1.5;
            break;
        case "mp_raids_cobra_tank_crates_group_b_05a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_04a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_04b_start":
            var_3 = 0.1;
            var_2 = [ 0.2 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_05b_start":
            var_2 = [ 0.2 ];
            var_3 = 0.1;
            break;
        case "mp_raids_cobra_tank_crates_group_b_06a_start":
            var_2 = [ 0.05 ];
            var_3 = 0.1;
            break;
        case "mp_raids_cobra_tank_crates_group_b_01b_start":
            var_2 = [ 0.85 ];
            var_3 = 0.8;
            break;
        case "mp_raids_cobra_tank_crates_group_b_01a_start":
            var_2 = [ 0.95 ];
            var_3 = 0.8;
            break;
        case "mp_raids_cobra_tank_crates_group_b_02b_start":
            var_2 = [ 1.85 ];
            var_3 = 1.7;
            break;
        case "mp_raids_cobra_tank_crates_group_b_02a_start":
            var_2 = [ 1.8 ];
            var_3 = 1.7;
            break;
        case "mp_raids_cobra_tank_crates_group_b_03a_start":
            var_2 = [ 3.8 ];
            var_3 = 1.3;
            break;
        case "mp_raids_cobra_tank_crates_group_c_02a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_c_02b_start":
            var_2 = [ 0.85 ];
            var_3 = 0.7;
            break;
        case "mp_raids_cobra_tank_crates_group_c_01b_start":
            var_2 = [ 1.15 ];
            var_3 = 0.9;
            break;
        case "mp_raids_cobra_tank_crates_group_c_01a_start":
            var_2 = [ 1.0 ];
            var_3 = 0.9;
            break;
    }

    var_0 thread _id_1BBA( var_0, var_2 );
    var_0 thread _id_1BB6( var_0, var_1, var_3 );
}

_id_1BB7( var_0 )
{
    var_1 = getentarray( var_0, "targetname" );
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( !isdefined( var_4._id_0165 ) )
            continue;

        switch ( var_4._id_0165 )
        {
            case "delete":
                var_4 delete();
                break;
            case "animate":
                _id_1BB3( var_4, level._id_1BB5[var_0][var_4._id_81E1] );
                break;
            default:
                break;
        }
    }
}

_id_1BB8()
{
    level._id_1BB9["dun_wood_crate_01"] = "dun_wood_single_crate_war_chunks";
    level._id_1BB9["farmtools_winebarrel_01"] = "farmtools_winebarrel_01_dirty_new_war_chunks";
    level._id_1BB9["dun_wood_palette_01"] = "dun_wood_palette_01_war_chunks";
    level._id_1BB5 = [];
    level._id_1BB5["break_objects_A"] = [ "mp_raids_cobra_tank_crates_group_a_01b_start", "mp_raids_cobra_tank_crates_group_a_01a_start", "mp_raids_cobra_tank_crates_group_a_02b_start", "mp_raids_cobra_tank_crates_group_a_02a_start", "mp_raids_cobra_tank_crates_group_a_03b_start", "mp_raids_cobra_tank_crates_group_a_03a_start" ];
    level._id_1BB5["break_objects_B"] = [ "mp_raids_cobra_tank_crates_group_b_05a_start", "mp_raids_cobra_tank_crates_group_b_04a_start", "mp_raids_cobra_tank_crates_group_b_04b_start", "mp_raids_cobra_tank_crates_group_b_05b_start", "mp_raids_cobra_tank_crates_group_b_06a_start", "mp_raids_cobra_tank_crates_group_b_01b_start", "mp_raids_cobra_tank_crates_group_b_01a_start", "mp_raids_cobra_tank_crates_group_b_02b_start", "mp_raids_cobra_tank_crates_group_b_02a_start", "mp_raids_cobra_tank_crates_group_b_03a_start" ];
    level._id_1BB5["break_objects_C"] = [ "mp_raids_cobra_tank_crates_group_c_02a_start", "mp_raids_cobra_tank_crates_group_c_02b_start", "mp_raids_cobra_tank_crates_group_c_01b_start", "mp_raids_cobra_tank_crates_group_c_01a_start" ];
}

#using_animtree("raids");

modeltoanimrefmapfunc( var_0 )
{
    var_0["mp_raid_bridge_01_a"] = %mp_raids_bridge_assemble_a;
    var_0["mp_raid_bridge_01_b"] = %mp_raids_bridge_assemble_b;
    return var_0;
}
