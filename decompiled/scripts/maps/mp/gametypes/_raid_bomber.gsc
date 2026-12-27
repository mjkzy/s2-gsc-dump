// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

runbomberfirstframesetup()
{
    _id_02EF::rvn_audio_include_additional_soundtablefilenames( "soundtables/mp_raid_wb_bomber.csv" );
    thread maps\mp\mp_raid_wb_bomber_aud::main();
}

precache_anims()
{
    _func_162( "mp_usa_bomber_b17_death_forward" );
    _func_162( "mp_raids_husky_usa_thunderbolt_crash_left" );
    _func_162( "mp_raids_husky_usa_thunderbolt_crash_right" );
    _func_162( "mp_raids_husky_usa_thunderbolt_crash_up" );
    _func_162( "mp_raids_husky_usa_thunderbolt_crash_nose_dive" );
    _func_162( "mp_raids_husky_usa_thunderbolt_graveyard_spiral_down" );
}

load_vfx()
{
    level._effect["fighter_dmg_low_start"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_start" );
    level._effect["fighter_dmg_med_start"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_med_start" );
    level._effect["fighter_dmg_hvy_start"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_hvy_start" );
    level._effect["fighter_dmg_low_loop"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_lp_whitsmk" );
    level._effect["fighter_dmg_medium_loop"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_lp_smk" );
    level._effect["fighter_dmg_high_loop"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_lp_firesmk" );
    level._effect["fighter_dmg_high_stop"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_stop" );
    level._effect["bomber_dmg_low_loop"] = loadfx( "vfx/map/mp_raid_bomber/husky_damage_state_1" );
    level._effect["bomber_dmg_medium_loop"] = loadfx( "vfx/map/mp_raid_bomber/husky_damage_state_3" );
    level._effect["bomber_dmg_high_loop"] = loadfx( "vfx/map/mp_raid_bomber/husky_damage_state_2" );
    level._effect["bomber_dmg_high_stop"] = loadfx( "vfx/map/mp_raid_bomber/mp_raid_fighter_dmg_stop" );
    level._effect["flak_gun_explosion"] = loadfx( "vfx/scorestreaks/ss_flak_explosion_dlc2" );
}

b17_turret_cleanup( var_0 )
{
    foreach ( var_2 in var_0.turretarray )
        var_2._id_378F delete();
}

cleanup_all_turrets()
{
    level.match_ended = 1;

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
    {
        if ( isdefined( level.b17_array ) )
        {
            foreach ( var_1 in level.b17_array )
            {
                var_1 notify( "match_end" );
                b17_turret_cleanup( var_1 );
            }
        }
    }

    if ( isdefined( level.pp_array ) )
    {
        foreach ( var_4 in level.pp_array )
        {
            if ( isdefined( var_4 ) )
            {
                var_4 notify( "match_end" );
                var_4 vehicle_scripts\_fighter_mp::destroyturrets();
            }
        }
    }
}

plane_damage_sound_callback( var_0 )
{
    return;
}

on_host_migration_end()
{
    level waittill( "host_migration_end" );

    if ( isdefined( level.players ) )
    {
        foreach ( var_1 in level.players )
        {
            if ( isalive( var_1 ) )
            {
                if ( 1 )
                    var_1.occupied_plane spawn_fighter_vfx_states();
            }
        }
    }

    setdvar( "fd_pause_update", 0 );
}

_id_4ACC( var_0 )
{
    level endon( "game_ended" );
    level endon( "bomberObjectiveComplete" );

    for (;;)
    {
        level waittill( "host_migration_begin" );
        setdvar( "fd_pause_update", 1 );
        level thread on_host_migration_end();
        bomber_set_dvars();
        var_1 = isdefined( var_0 );

        if ( !var_1 )
            var_0 = ( 0, 0, 0 );

        update_map_center( var_0 );
        _func_021();
        thread create_bomber_clouds();
        _id_89D5();

        if ( isdefined( level.players ) )
        {
            foreach ( var_3 in level.players )
            {
                if ( isalive( var_3 ) )
                {
                    var_3 setclientdvars( "ui_raid_hide_fighter", "0", "ui_force_dont_draw_fighter_names", "0", "cg_drawVehicleCrosshair", "1" );
                    var_3 thread watch_boundary( var_3.occupied_plane );
                    var_3 thread _id_4A35();
                    var_3 thread p47_watch_for_player_switch( var_3.occupied_plane );
                    var_3.occupied_plane thread watch_fighter_collision();

                    if ( isbot( var_3 ) || _func_1EF( var_3 ) )
                        var_3 thread bot_planeflythink( var_3.occupied_plane );

                    if ( 1 )
                    {
                        if ( !isdefined( var_3.onhostmigrationbeginfunc ) )
                            var_3.onhostmigrationbeginfunc = ::onhostmigrationbegin;
                    }
                }
            }
        }

        var_5 = maps\mp\gametypes\_hostmigration::_id_A782();
    }
}

bomber_set_dvars()
{
    setdvarifuninitialized( "allies_spawn_fighters", 1 );
    setdvar( "1145", 3 );
    setdvar( "4350", 1 );
    setdvar( "bot_FlightDynamicsModeEnabled", 1 );
    setdvar( "bg_turretIgnoreAttachedEnt", 0 );
    setdvar( "1979", 0 );
    setdvarifuninitialized( "p47_maxhealth", 240 );
    setdvarifuninitialized( "b17_maxhealth", 44000 );

    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
        setdvarifuninitialized( "move_bombers", 0 );
    else
        setdvarifuninitialized( "move_bombers", 1 );

    setdvarifuninitialized( "fighter_firing_mode", 0 );

    if ( getdvarint( "fighter_firing_mode" ) == 1 )
        level.vehicleweapon_fire_mode = "SCRIPT";
    else
        level.vehicleweapon_fire_mode = "CODE";
}

bomber_reset_dvars()
{
    setdvar( "4350", 0 );
    setdvar( "bot_FlightDynamicsModeEnabled", 0 );
    setdvar( "bg_turretIgnoreAttachedEnt", 1 );
    setdvar( "1979", 1 );
}

fighter_set_perks( var_0 )
{
    var_0 maps\mp\_utility::_id_05E4();
}

fighter_clear_perks( var_0 )
{

}

end_bomber_objective()
{
    bomber_reset_dvars();

    foreach ( var_1 in level.players )
        var_1.fighterspawningfunc = undefined;

    level._id_297F = level.old_customplaydamagesound;
    level.nobotscorestreaks = 0;
    level._id_5A77 = 5000;
    level.disabledivisionskills = level.prevdisabledivisionskills;
    level.disabledivisionpassives = level.prevdisabledivisionpassives;
    level._id_4C1E = 0;
    level.disableplayerdamageimpactfx = undefined;
}

load_formation_nodes()
{
    var_0 = common_scripts\utility::_id_46B7( "formation_node", "targetname" );

    if ( var_0.size == 0 )
        return;

    foreach ( var_2 in var_0 )
    {
        var_3 = int( var_2._id_8260 );
        level.formation_nodes[var_3] = var_2;
    }

    for ( var_5 = 0; var_5 < 6; var_5++ )
    {
        if ( var_5 == 0 )
        {
            level.defender_formation_reference_org = ( 25000 + level._id_5FEB[0], level._id_5FEB[1], level._id_5FEB[2] );
            level.attacker_formation_reference_org = ( -25000 + level._id_5FEB[0], level._id_5FEB[1], level._id_5FEB[2] );
            level.defender_formation_late_spawn_ref_org = ( 19500 + level._id_5FEB[0], level._id_5FEB[1], level._id_5FEB[2] );
            level.attacker_formation_late_spawn_ref_org = ( -19500 + level._id_5FEB[0], level._id_5FEB[1], level._id_5FEB[2] );
        }
        else
        {
            var_6 = level.formation_nodes[var_5].origin - level.formation_nodes[0].origin;
            level.formation_nodes_offset[var_5] = var_6;
        }
    }
}

setup_minimap( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        var_2 = 0;
        var_3 = 0.5;

        if ( 1 )
            var_2 = 27000;
        else
            var_2 = 32000;

        var_4 = var_2 * var_3;
        var_5 = var_2 + var_4;
        var_6 = getentarray( "minimap_corner", "targetname" );
        var_7 = var_0[0] - var_5;
        var_8 = var_0[1] - var_5;
        var_9 = var_5 + var_0[0];
        var_10 = var_5 + var_0[1];
        var_6[0].origin = ( var_7, var_8, var_0[2] );
        var_6[1].origin = ( var_9, var_10, var_0[2] );
        _id_0472::_id_8A2F( var_1 );
    }
}

run_bomber_objective( var_0, var_1 )
{
    var_2 = isdefined( var_0 );

    if ( !var_2 )
        var_0 = ( 0, 0, 0 );

    level.bomber_start_time = gettime();
    level.prevdisabledivisionskills = level.disabledivisionskills;
    level.disabledivisionskills = 1;
    level.prevdisabledivisionpassives = level.disabledivisionpassives;
    level.disabledivisionpassives = 1;
    level.disableplayerdamageimpactfx = 1;
    level._id_4C1E = 1;
    level.flak_in_progress = 0;
    level.flak_scorestreak_id = 0;
    level.fighters_in_progress = 0;
    level.defender_formation_index = 0;
    level.attacker_formation_index = 0;
    level.defender_spawn_angles = ( 0, 0, 0 );
    level.attacker_spawn_angles = ( 0, 0, 0 );
    level.defender_formation_reference_org = ( 0, 0, 0 );
    level.attacker_formation_reference_org = ( 0, 0, 0 );
    level.defender_formation_late_spawn_ref_org = ( 0, 0, 0 );
    level.attacker_formation_late_spawn_ref_org = ( 0, 0, 0 );
    level.formation_nodes = [];
    level.formation_nodes_offset = [];
    level.numfighterkillsrequired = int( _id_0501::_id_4647( "deathmatch_scoreLimit" ) );
    setdvar( "fd_pause_update", 0 );
    level thread _id_4ACC( var_0 );
    bomber_set_dvars();

    foreach ( var_4 in level.players )
        var_4.fighterspawningfunc = ::get_random_spawn_origin_angles;

    level.old_customplaydamagesound = level._id_297F;
    level._id_297F = ::plane_damage_sound_callback;
    level.nobotscorestreaks = 1;
    level._id_5A77 = 0;
    level.bot_spawnagents_func = ::bot_spawnagents;
    _func_021();
    thread create_bomber_clouds();
    level._id_6465["velocityscaler"] = 1.5;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0.75;

    if ( isdefined( level.players ) )
    {
        foreach ( var_4 in level.players )
        {
            if ( isdefined( var_4 ) )
                var_4 _meth_866F( 1.5, 0, 1 );
        }
    }

    level.old_mapcenter_bomber = level._id_5FEB;
    setup_minimap( var_0, var_1 );
    _id_04F8::_id_7CCF();
    _id_04F4::deleteboundarytriggers();
    _id_0490::remove_all_special_weaps();

    foreach ( var_4 in level.players )
        var_4 _meth_86CB();

    _id_89D5();
    setup_bomber_turrets();

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        thread bot_spawnagents();

    _id_0503::_id_5282();
    position_vehicles( var_0 );
    update_map_center( var_0 );

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        thread update_bomber_average_origin_wrapper();

    thread create_bomber_cluster_origin();
    load_formation_nodes();

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        thread camera_shake_loop();

    _id_1E8D();
    level._id_17EF = 0;
    level.pp_array = [];

    if ( isdefined( level.players ) )
    {
        foreach ( var_4 in level.players )
        {
            if ( isalive( var_4 ) )
            {
                player_spawn_helper( var_4, 1 );
                continue;
            }

            var_4 _meth_82FF( "ui_hide_hud", 0 );
            var_4 _meth_8323();
            var_4 maps\mp\_utility::freezecontrolswrapper( 0 );
            var_4 setclientdvars( "ui_force_dont_draw_fighter_names", "0", "cg_drawVehicleCrosshair", "1" );
        }
    }

    thread onplayerconnect();
    thread watch_for_player_spawn();
    waitframe();
    thread watch_for_game_end();
    thread watch_for_level_exit();
    thread _id_31BF();
}

onplayerconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        create_bomber_clouds_for_player( var_0 );
        var_0 _meth_866F( 1.5, 0, 1 );
        var_0.fighterspawningfunc = ::get_random_spawn_origin_angles;
    }
}

watch_for_game_end()
{
    level waittill( "game_ended" );

    foreach ( var_1 in level.players )
    {
        var_1 setclientdvars( "ui_raid_hide_fighter", "1", "ui_raid_hide_scorestreaks", "1" );
        var_1.firstfighterspawn = undefined;
        var_1 set_in_bounds();
        var_2 = var_1 _meth_85E2();
        var_1 maps\mp\_utility::freezecontrolswrapper( 1 );

        if ( isdefined( var_2 ) )
            var_2 _meth_82C3( 0 );
    }
}

watch_for_level_exit()
{
    level waittill( "exitLevel_called" );
    setdvar( "1145", 1 );
}

position_vehicles( var_0 )
{
    var_1 = 1;
    var_2 = getentarray( "bomber_combat_box" + var_1, "targetname" );

    foreach ( var_4 in var_2 )
    {
        var_4.origin = var_0;
        var_4 _meth_8400();
    }

    var_6 = _func_18E( "p47_defender_dogfight", "targetname" );
    var_7 = _func_18E( "p47_attacker_dogfight", "targetname" );
    var_6 _meth_8400();
    var_7 _meth_8400();
}

camera_shake_loop()
{
    level endon( "game_ended" );
    var_0 = 0.1;

    for (;;)
    {
        if ( isdefined( level.b17_cluster_ent ) )
        {
            var_1 = [];
            var_2 = [];

            foreach ( var_4 in level.players )
            {
                if ( isdefined( var_4.b17 ) && isalive( var_4 ) )
                {
                    if ( var_4 _meth_8345() > 0.5 )
                    {
                        var_2 = common_scripts\utility::_id_0F6F( var_2, var_4 );
                        continue;
                    }

                    var_1 = common_scripts\utility::_id_0F6F( var_1, var_4 );
                }
            }

            if ( var_1.size > 0 )
                _func_17F( 0.08, var_0, level.b17_cluster_ent.origin, 20000, var_1 );

            if ( var_2.size > 0 )
                _func_17F( 0.06, var_0, level.b17_cluster_ent.origin, 20000, var_2 );
        }

        wait( var_0 );
    }
}

create_bomber_clouds()
{
    level thread common_scripts\_exploder::activate_clientside_exploder( 10 );
}

create_bomber_clouds_for_player( var_0 )
{
    level thread common_scripts\_exploder::activate_clientside_exploder( 10, var_0 );
}

stop_bomber_clouds()
{
    level thread common_scripts\_exploder::_id_2A6D( 10, undefined, 1 );
}

create_bomber_cluster_origin()
{
    level endon( "game_ended" );
    level.b17_cluster_ent = _id_0502::raid_spawn_tag_origin();
    var_0 = gettime();

    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
        level.b17_cluster_ent.origin = level._id_5FEB;
    else
    {
        var_1 = maps\mp\_utility::getaverageorigin( level.b17_array );
        level.b17_cluster_ent.origin = var_1;
    }

    if ( getdvarint( "move_bombers", 1 ) == 1 )
    {
        foreach ( var_3 in level.b17_array )
        {
            var_4 = var_3.origin - level.b17_cluster_ent.origin;
            var_3.cluster_offset = var_4;
        }

        var_6 = 0;
        var_7 = 0;
        var_8 = 45000;
        var_9 = 1500;
        var_10 = level.bomber_x_offset;
        var_11 = level.bomber_y_offset;

        for (;;)
        {
            if ( level.b17_array.size <= 0 )
                break;

            if ( gettime() > var_0 )
            {
                update_map_center( ( level.b17_cluster_ent.origin[0], level.b17_cluster_ent.origin[1], level.b17_cluster_ent.origin[2] ) );
                var_0 = gettime() + 5000;
            }

            if ( var_6 > 6.28312 )
                var_6 = 0;

            var_7 = var_6;
            var_6 = var_6 + 6.28312 / var_9;
            var_6 = var_6 * 57.296375;
            var_12 = 2 / ( 3 - _func_0A7( 2 * var_6 ) );
            var_13 = var_8 * var_12 * _func_0A7( var_6 );
            var_14 = var_8 * var_12 * _func_0A6( 2 * var_6 ) / 2;
            var_15 = level.b17_cluster_ent.origin;
            var_16 = ( var_13, var_14, level.b17_cluster_ent.origin[2] );
            level.b17_cluster_ent _meth_82B1( var_16, 0.1 );
            var_17 = vectornormalize( var_16 - var_15 );
            var_18 = vectortoangles( var_17 );
            level.b17_cluster_ent _meth_82B8( var_18, 0.1 );
            var_6 = var_6 * 0.017453112;
            wait 0.1;
        }
    }
    else
    {
        foreach ( var_3 in level.b17_array )
        {
            var_4 = var_3.origin - level.b17_cluster_ent.origin;
            var_3.cluster_offset = var_4;
        }

        for (;;)
        {
            level.b17_array = common_scripts\utility::_id_0FA0( level.b17_array );

            if ( level.b17_array.size <= 0 )
                break;

            wait 0.1;
        }
    }
}

update_bomber_average_origin()
{
    level endon( "game_ended" );

    for (;;)
    {
        level.b17_array = common_scripts\utility::_id_0FA0( level.b17_array );

        if ( level.b17_array.size <= 0 )
            break;

        var_0 = maps\mp\_utility::getaverageorigin( level.b17_array );
        level.b17_avg_target_ui.origin = var_0;
        waitframe();
    }
}

update_bomber_average_origin_wrapper()
{
    level.b17_avg_target_ui = common_scripts\utility::_id_8FFC();
    level.b17_avg_target_ui _meth_805B();
    update_bomber_average_origin();
    level.b17_avg_target_ui delete();
}

_id_7F89()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_04F4::_id_863D( "allies_C", "active", 5 );
    level waittill( "intelComplete" );
    _id_04F4::_id_863D( "allies_C", "inactive" );
}

_id_1E8D()
{
    level._id_28D8 = "original";
    level._id_1E8C = [];
    level._id_1E8C["original"] = spawnstruct();
    level._id_1E8C["original"]._id_9164 = 65;
    level._id_1E8C["original"]._id_0A10 = 45;
}

add_target_icon( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isplayer( var_0 ) )
        return;

    var_6 = self;
    var_7 = var_0._id_002B;

    if ( common_scripts\utility::_id_562E( var_0.firstfighterspawn ) )
        maps\mp\gametypes\_hostmigration::_id_A6F5( 3 );

    if ( isdefined( var_5 ) )
    {
        if ( common_scripts\utility::_id_562E( var_0.firstfighterspawn ) )
            var_5 = var_5 - 3;

        if ( var_5 > 0 )
            maps\mp\gametypes\_hostmigration::_id_A6F5( var_5 );
    }

    if ( !isdefined( self ) || !isalive( var_0 ) || var_6 != self || var_7 != var_0._id_002B || _id_0502::_id_5845( self ) && !fighter_is_alive() )
        return;

    var_8 = "dogfight_target_diamond";
    var_9 = "tag_origin";
    var_10 = 12500;
    var_11 = 15900;
    var_0 _meth_866C( &"target_add_icon", 8, self, 1, var_9, var_8, var_10, var_11, 0, 0.8 );
    var_0 _meth_866C( &"target_set_alpha_fade_when_close", 3, self, 1, 1 );

    if ( common_scripts\utility::_id_562E( var_3 ) )
        var_0 _meth_866C( &"target_set_swatch", 4, self, 1, "HUD", "friendlyTeam" );
    else
        var_0 _meth_866C( &"target_set_swatch", 4, self, 1, "HUD", "enemyTeam" );

    if ( common_scripts\utility::_id_562E( var_2 ) )
        var_0 _meth_866C( &"target_set_world_offset", 5, self, 1, 0, 0, 300 );

    if ( common_scripts\utility::_id_562E( var_1 ) )
        var_0 _meth_866C( &"target_set_scale", 3, self, 1, 2 );
    else
        var_0 _meth_866C( &"target_set_scale", 3, self, 1, 1.5 );

    var_0 _meth_866C( &"target_set_alignment", 4, self, 1, "center", "middle" );

    if ( common_scripts\utility::_id_562E( var_4 ) )
        var_0 _meth_866C( &"target_set_clamp", 3, self, 1, 1 );

    self notify( "dogfight_target_added" );
}

remove_target_on_death( var_0 )
{
    if ( isdefined( var_0 ) && isplayer( var_0 ) )
        var_0 _meth_866C( &"target_remove_all", 1, self );

    if ( isdefined( self ) && !_func_279( self ) )
    {

    }
}

spawn_player_p47( var_0 )
{
    if ( !isdefined( level.defender_pp_spawner ) )
        level.defender_pp_spawner = _func_18E( "p47_defender_dogfight", "targetname" );

    if ( !isdefined( level.attacker_pp_spawner ) )
        level.attacker_pp_spawner = _func_18E( "p47_attacker_dogfight", "targetname" );

    var_1 = undefined;

    if ( var_0.team == game["defenders"] )
        var_1 = level.defender_pp_spawner;
    else
        var_1 = level.attacker_pp_spawner;

    var_2 = _id_0503::_id_2838( var_1, var_0.team, 1, 0, 0, var_0 );
    var_2.team = var_0.team;
    var_3 = undefined;

    if ( var_2.team == "allies" )
        var_3 = "group_allies";
    else
        var_3 = "group_axis";

    var_2 _meth_8134( var_2.team );
    var_2 _meth_8173( var_3 );
    var_0 _meth_8173( var_3 );
    level.pp_array = common_scripts\utility::_id_0F6F( level.pp_array, var_2 );
    return var_2;
}

_id_31BF()
{
    thread _id_4A1D();
    thread _id_99BF();
}

spawn_fighter_vfx_states()
{
    var_0 = self;
    var_1 = "TAG_ORIGIN";
    var_2 = spawnstruct();
    var_2.health_threshold_frac = 0.75;
    var_2.vfx_tag = var_1;
    var_2.vfx_in = common_scripts\utility::_id_44F5( "fighter_dmg_low_start" );
    var_2.vfx_in_length = 0.5;
    var_2.vfx_loop = common_scripts\utility::_id_44F5( "fighter_dmg_low_loop" );
    var_2.vfx_out = common_scripts\utility::_id_44F5( "fighter_dmg_high_stop" );
    var_3 = spawnstruct();
    var_3.health_threshold_frac = 0.4;
    var_3.vfx_tag = var_1;
    var_3.vfx_in = common_scripts\utility::_id_44F5( "fighter_dmg_med_start" );
    var_3.vfx_in_length = 0.5;
    var_3.vfx_loop = common_scripts\utility::_id_44F5( "fighter_dmg_medium_loop" );
    var_3.vfx_out = common_scripts\utility::_id_44F5( "fighter_dmg_high_stop" );
    var_4 = spawnstruct();
    var_4.health_threshold_frac = 0.15;
    var_4.vfx_tag = var_1;
    var_4.vfx_in = common_scripts\utility::_id_44F5( "fighter_dmg_hvy_start" );
    var_4.vfx_in_length = 0.5;
    var_4.vfx_loop = common_scripts\utility::_id_44F5( "fighter_dmg_high_loop" );
    var_4.vfx_out = common_scripts\utility::_id_44F5( "fighter_dmg_high_stop" );
    var_5 = [ var_2, var_3, var_4 ];
    var_0 thread common_damage_state_fx_watcher( var_5, 1 );
}

onhostmigrationbegin()
{
    if ( !isdefined( self ) || !isdefined( self.occupied_plane ) )
        return;

    if ( isdefined( self.occupied_plane.vfx_obj_list ) )
    {
        foreach ( var_1 in self.occupied_plane.vfx_obj_list )
        {
            if ( !_func_279( var_1 ) )
                var_1 delete();
        }

        self.occupied_plane.vfx_obj_list = [];
    }

    if ( isdefined( self.onhostmigrationbegin ) )
        self.onhostmigrationbegin = undefined;
}

spawn_bomber_vfx_states()
{
    var_0 = self;
    var_1 = [ "Tag_fx_l_01", "Tag_fx_r_01" ];

    if ( randomint( 100 ) < 50 )
        var_1 = [ "Tag_fx_l_02", "Tag_fx_r_02" ];

    var_2 = spawnstruct();
    var_2.health_threshold_frac = 0.75;
    var_2.vfx_tag = var_1;
    var_2.vfx_in = undefined;
    var_2.vfx_in_length = undefined;
    var_2.vfx_loop = common_scripts\utility::_id_44F5( "bomber_dmg_low_loop" );
    var_2.vfx_out = common_scripts\utility::_id_44F5( "bomber_dmg_high_stop" );
    var_3 = spawnstruct();
    var_3.health_threshold_frac = 0.5;
    var_3.vfx_tag = var_1;
    var_3.vfx_in = undefined;
    var_3.vfx_in_length = undefined;
    var_3.vfx_loop = common_scripts\utility::_id_44F5( "bomber_dmg_medium_loop" );
    var_3.vfx_out = common_scripts\utility::_id_44F5( "bomber_dmg_high_stop" );
    var_4 = spawnstruct();
    var_4.health_threshold_frac = 0.25;
    var_4.vfx_tag = var_1;
    var_4.vfx_in = undefined;
    var_4.vfx_in_length = undefined;
    var_4.vfx_loop = common_scripts\utility::_id_44F5( "bomber_dmg_high_loop" );
    var_4.vfx_out = common_scripts\utility::_id_44F5( "bomber_dmg_high_stop" );
    var_5 = [ var_2, var_3, var_4 ];
    var_0 thread common_damage_state_fx_watcher( var_5, 1 );
}

random_point_on_sphere( var_0, var_1 )
{
    var_2 = 6.28312 * _func_0A3( 1.0 );
    var_3 = _func_0A5( 1.099546, 2.042014 );
    var_4 = var_1;
    var_2 = var_2 * 57.296375;
    var_3 = var_3 * 57.296375;
    var_5 = var_4 * _func_0A6( var_3 ) * _func_0A7( var_2 );
    var_6 = var_4 * _func_0A6( var_3 ) * _func_0A6( var_2 );
    var_7 = var_4 * _func_0A7( var_3 );
    return var_0 + ( var_5, var_6, var_7 );
}

random_point_on_cylinder( var_0, var_1 )
{
    var_2 = vectornormalize( ( _func_0A5( -1.0, 1.0 ), _func_0A5( -1.0, 1.0 ), 0 ) );
    var_3 = var_0 + var_1 * var_2;
    var_3 = var_3 + ( 0, 0, _func_0A5( -7000, 7000 ) );
    return var_3;
}

is_spawn_targeted( var_0 )
{
    foreach ( var_2 in level.players )
    {
        if ( !isdefined( var_2 ) || !maps\mp\_utility::isreallyalive( var_2 ) )
            continue;

        if ( var_2 == self || level.teambased && var_2.team == self.team )
            continue;

        if ( distancesquared( var_0, var_2.origin ) < 20250000 )
            return 1;

        var_3 = var_0 - var_2.origin;
        var_4 = anglestoforward( var_2.occupied_plane.angles );
        var_5 = vectordot( var_3, var_4 );

        if ( var_5 <= 0 )
            continue;

        var_3 = vectornormalize( var_3 );
        var_4 = vectornormalize( var_4 );
        var_5 = vectordot( var_3, var_4 );

        if ( var_5 < 0.9961947 )
            continue;

        var_6 = var_2.origin;
        var_7 = var_0;

        if ( _func_07E( var_0, var_2.origin, 0, self ) )
            return 1;
    }

    return 0;
}

is_spawn_valid( var_0, var_1 )
{
    return !is_spawn_targeted( var_0 );
}

get_random_spawn_origin_angles()
{
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = 0;

    if ( gettime() - level.bomber_start_time < 8000 )
        var_3 = 1;

    if ( var_3 && level.formation_nodes_offset.size > 0 )
    {
        if ( self.team == game["defenders"] )
        {
            if ( level.defender_formation_index == 0 )
            {
                var_1 = level.defender_formation_late_spawn_ref_org;
                var_2 = vectortoangles( level._id_5FEB - var_1 );
                level.defender_spawn_angles = var_2;
            }
            else
            {
                var_4 = level.formation_nodes_offset[level.defender_formation_index];
                var_1 = level.defender_formation_late_spawn_ref_org + var_4;
                var_2 = level.defender_spawn_angles;
            }

            level.defender_formation_index++;

            if ( level.defender_formation_index >= 6 )
                level.defender_formation_index = 0;
        }
        else
        {
            if ( level.attacker_formation_index == 0 )
            {
                var_1 = level.attacker_formation_late_spawn_ref_org;
                var_2 = vectortoangles( level._id_5FEB - var_1 );
                level.attacker_spawn_angles = var_2;
            }
            else
            {
                var_4 = level.formation_nodes_offset[level.attacker_formation_index];
                var_1 = level.attacker_formation_late_spawn_ref_org + ( -1 * var_4[0], var_4[1], var_4[2] );
                var_2 = level.attacker_spawn_angles;
            }

            level.attacker_formation_index++;

            if ( level.attacker_formation_index >= 6 )
                level.attacker_formation_index = 0;
        }
    }
    else
    {
        var_5 = 0;
        var_1 = undefined;
        var_2 = undefined;

        for ( var_6 = 0; var_6 < 5; var_6++ )
        {
            if ( 0 )
            {
                var_0 = _func_0A5( 25000, 29000 );
                var_1 = random_point_on_sphere( level._id_5FEB, var_0 );
            }
            else
            {
                var_0 = _func_0A5( 20500, 21000 );
                var_1 = random_point_on_cylinder( level._id_5FEB, var_0 );
            }

            var_7 = level._id_5FEB - var_1;
            var_2 = vectortoangles( var_7 );
            var_2 = ( 0, var_2[1], 0 );
            var_5 = is_spawn_valid( var_1, var_2 );

            if ( var_5 )
                break;
        }
    }

    if ( var_2[1] == 180.0 )
        var_2 = ( var_2[0], var_2[1] + 0.1, var_2[2] );

    var_2 = ( _func_0DD( var_2[0] ), _func_0DD( var_2[1] ), _func_0DD( var_2[2] ) );
    return [ var_1, var_2 ];
}

spawn_fighter( var_0, var_1 )
{
    var_2 = undefined;

    if ( var_1 )
    {
        var_0 setclientdvar( "vehCam_chaseFD_camStartMode", 1 );
        var_2 = 5000;
    }
    else
    {
        var_0 setclientdvar( "vehCam_chaseFD_camStartMode", 0 );
        var_2 = 750;
    }

    var_0 setclientdvar( "vehCam_chaseFD_camStartLerpDuration", var_2 );
    var_0 fighter_ui_hide();

    if ( var_1 && isbot( var_0 ) )
        var_0 maps\mp\_utility::freezecontrolswrapper( 0 );

    var_3 = spawn_player_p47( var_0 );
    var_3.maxhealth = getdvarint( "p47_maxhealth" );
    var_3.health = var_3.maxhealth;
    var_3 _meth_82C3( 1 );
    var_3.damagecallback = ::fighter_damage_callback;
    var_3 _meth_8511();

    if ( !level.flak_in_progress || ( !isdefined( var_0.flak_scorestreak_id ) || var_0.flak_scorestreak_id != level.flak_scorestreak_id ) )
        var_0.hasdiedtoflak = undefined;

    var_0._id_28D8 = "original";

    if ( !isdefined( var_0.firstfighterspawn ) )
        var_0.firstfighterspawn = 1;
    else
        var_0.firstfighterspawn = 0;

    var_3.occupied_player = var_0;
    var_0.occupied_plane = var_3;
    var_4 = undefined;

    if ( _func_1EF( var_0 ) )
    {
        var_0._id_00CE = 1;
        var_3._id_00CE = 1;
    }

    var_5 = undefined;

    if ( var_1 )
    {
        if ( var_2 == 5000 )
            var_5 = ( var_2 + 500 ) / 1000.0;

        var_6 = ( 0, 0, 0 );

        if ( 1 )
            var_6 = ( 0, 0, _func_0A5( -50, 50 ) );

        if ( var_0.team == game["defenders"] )
        {
            if ( level.defender_formation_index == 0 )
            {
                var_4 = level.defender_formation_reference_org + var_6;
                var_7 = vectortoangles( level._id_5FEB - var_4 );
                level.defender_spawn_angles = var_7;
            }
            else
            {
                var_8 = level.formation_nodes_offset[level.defender_formation_index];
                var_4 = level.defender_formation_reference_org + var_8 + var_6;
                var_7 = level.defender_spawn_angles;
            }

            level.defender_formation_index++;

            if ( level.defender_formation_index >= 6 )
                level.defender_formation_index = 0;
        }
        else
        {
            if ( level.attacker_formation_index == 0 )
            {
                var_4 = level.attacker_formation_reference_org + var_6;
                var_7 = vectortoangles( level._id_5FEB - var_4 );
                level.attacker_spawn_angles = var_7;
            }
            else
            {
                var_8 = level.formation_nodes_offset[level.attacker_formation_index];
                var_4 = level.attacker_formation_reference_org + ( -1 * var_8[0], var_8[1], var_8[2] ) + var_6;
                var_7 = level.attacker_spawn_angles;
            }

            level.attacker_formation_index++;

            if ( level.attacker_formation_index >= 6 )
                level.attacker_formation_index = 0;
        }
    }
    else if ( isdefined( var_0.fighterspawnorigin ) && isdefined( var_0.fighterspawnangles ) )
    {
        var_4 = var_0.fighterspawnorigin;
        var_7 = var_0.fighterspawnangles;
    }
    else
        [var_4, var_7] = var_0 get_random_spawn_origin_angles();

    if ( var_7[1] == 180.0 )
        var_7 = ( var_7[0], var_7[1] + 0.1, var_7[2] );

    var_7 = ( _func_0DD( var_7[0] ), _func_0DD( var_7[1] ), _func_0DD( var_7[2] ) );
    var_0 _meth_833E( var_7 );
    var_3 _meth_8279( var_4, var_7 );

    if ( _func_1EF( var_0 ) )
    {
        var_0._id_0009 = &"RAIDS_DOGFIGHT_AGENTNAME";

        if ( var_0._id_000A == game["attackers"] )
        {
            foreach ( var_11 in level.players )
            {
                if ( var_11.team == game["defenders"] )
                    var_3 thread add_target_icon( var_11, 0, 1, 0, undefined, var_5 );
            }
        }
    }

    var_3 _meth_8384( var_0 );
    var_0 mountvehiclesafe( var_3 );
    var_0 _meth_8331();
    var_13 = "turretweapon_usa_fighter_thunderbolt_player_mp";

    if ( var_0.team == game["defenders"] )
        var_13 = "turretweapon_ger_fighter_bf109_player_mp";

    var_3 vehicle_scripts\_fighter_mp::_id_51FB( var_13 );
    var_3 thread _id_4A31( 1, var_0 );
    var_3 _id_0378::_id_8D74( "aud_figher_spawn" );
    var_0 thread _id_4A35();
    var_0 thread watch_boundary( var_3 );

    if ( isbot( var_0 ) || _func_1EF( var_0 ) )
    {
        if ( var_1 )
            var_0.informationtransition = 1;

        var_0 thread bot_planeflythink( var_3 );
    }

    var_0 thread p47_watch_for_player_switch( var_3 );
    var_3 thread watch_fighter_collision();

    if ( 1 )
    {
        var_3 spawn_fighter_vfx_states();

        if ( !isdefined( var_0.onhostmigrationbeginfunc ) )
            var_0.onhostmigrationbeginfunc = ::onhostmigrationbegin;
    }

    var_0 thread spawn_client_fighter_fx( var_3 );

    if ( var_0.team == game["defenders"] )
    {
        if ( isdefined( var_0.b17 ) )
        {
            var_0.b17.players[var_0 getentitynumber()] = undefined;
            var_0.b17.players = common_scripts\utility::_id_0FA0( var_0.b17.players );
            var_0.b17 = undefined;
        }

        foreach ( var_11 in level.players )
        {
            var_15 = var_11 _meth_85E2();

            if ( var_11.team == game["attackers"] && isdefined( var_15 ) && var_15 fighter_is_alive() )
                var_15 thread add_target_icon( var_0, 0, 1, 0, undefined, var_5 );

            if ( var_11.team == game["attackers"] )
                var_3 thread add_target_icon( var_11, 0, 1, 0, undefined, var_5 );
        }

        if ( isdefined( level._id_0A4E ) )
        {
            foreach ( var_18 in level._id_0A4E )
            {
                var_15 = var_18 _meth_85E2();

                if ( isdefined( var_15 ) && var_18._id_000A == game["attackers"] )
                    var_15 thread add_target_icon( var_0, 0, 1, 0, undefined, var_5 );
            }
        }
    }
    else if ( isplayer( var_0 ) )
    {
        foreach ( var_11 in level.players )
        {
            var_15 = var_11 _meth_85E2();

            if ( var_11.team == game["defenders"] && isdefined( var_15 ) && var_15 fighter_is_alive() )
                var_15 thread add_target_icon( var_0, 0, 1, 0, undefined, var_5 );

            if ( var_11.team == game["defenders"] )
                var_3 thread add_target_icon( var_11, 0, 1, 0, undefined, var_5 );
        }
    }

    if ( isdefined( level.b17_avg_target_ui ) )
        level.b17_avg_target_ui thread add_target_icon( var_0, 1, 0, 1, 1, var_5 );

    var_3 thread show_plane();
    var_0 thread allow_controls_after_trans( var_3, var_2, var_1 );
}

fighter_ui_hide()
{
    self _meth_8322();

    if ( !_func_1EF( self ) )
    {
        maps\mp\_utility::freezecontrolswrapper( 1 );
        self setclientdvars( "ui_raid_hide_fighter", "1", "ui_force_dont_draw_fighter_names", "1", "cg_drawVehicleCrosshair", "0" );
    }

    self.ignoreboundary = 1;
}

fighter_ui_fade_up()
{
    self _meth_8323();

    if ( !_func_1EF( self ) )
    {
        self _meth_82FF( "ui_hide_hud", 0 );
        maps\mp\_utility::freezecontrolswrapper( 0 );
        self setclientdvars( "ui_raid_hide_fighter", "0", "ui_force_dont_draw_fighter_names", "0", "cg_drawVehicleCrosshair", "1" );
    }

    self.ignoreboundary = 0;
}

allow_controls_after_trans( var_0, var_1, var_2 )
{
    self endon( "disconnect" );

    if ( var_1 == 5000 )
        var_1 = var_1 + 500;

    common_scripts\utility::_id_A70D( var_1 / 1000.0, self, "death", var_0, "death" );

    if ( var_2 )
        self.informationtransition = 0;

    fighter_ui_fade_up();
}

show_plane()
{
    self endon( "death" );
    self endon( "disconnect" );
    wait 0.1;
    self _meth_805B();
}

mountvehiclesafe( var_0 )
{
    if ( isdefined( self._id_0117 ) )
        self _meth_8387( undefined );

    self _meth_80F3( var_0 );
}

spawn_client_fighter_fx( var_0 )
{
    var_1 = self;

    if ( isplayer( var_1 ) && !isbot( var_1 ) )
    {
        if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        {
            if ( var_1.team == game["defenders"] )
                _func_14D( level._effect["mp_raid_bomber_spawn_cloud"], var_0, "TAG_BODY", var_1 );

            waitframe();
        }

        _func_14D( level._effect["mp_raid_bomber_throttle_fighter"], var_0, "TAG_BODY", var_1 );
    }
}

remove_client_fighter_fx( var_0 )
{
    var_1 = self;

    if ( isplayer( var_1 ) && !isbot( var_1 ) )
    {
        if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        {
            if ( var_1.team == game["defenders"] )
                _func_294( level._effect["mp_raid_bomber_spawn_cloud"], var_0, "TAG_BODY", var_1 );

            waitframe();
        }

        _func_294( level._effect["mp_raid_bomber_throttle_fighter"], var_0, "TAG_BODY", var_1 );
    }
}

spawn_client_bomber_fx( var_0 )
{
    var_1 = self;

    if ( isplayer( var_1 ) && !isbot( var_1 ) )
        _func_14D( level._effect["mp_raid_bomber_b17_throttle_flying"], var_0, "tag_origin", var_1 );
}

remove_client_bomber_fx( var_0 )
{
    var_1 = self;

    if ( isplayer( var_1 ) && !isbot( var_1 ) )
        _func_294( level._effect["mp_raid_bomber_b17_throttle_flying"], var_0, "tag_origin", var_1 );
}

spawn_attacker( var_0 )
{
    var_0 notify( "disable_spawn_protection" );
    var_0._id_4B97 = undefined;
    var_0 b17playermountunoccupiedturret();
    var_0 thread spawn_client_bomber_fx( var_0.b17 );

    foreach ( var_2 in level.players )
    {
        var_3 = var_2 _meth_85E2();

        if ( var_2.team == game["defenders"] && isdefined( var_3 ) && var_3 fighter_is_alive() )
            var_3 thread add_target_icon( var_0, 0, 1, 0 );
    }

    var_0 thread bomber_watch_for_player_switch();
    var_0 setclientdvars( "ui_raid_hide_fighter", "1" );
}

watch_for_player_spawn()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "player_spawned", var_0 );
        thread player_spawn_helper( var_0 );
    }
}

should_attacker_spawn_in_fighter( var_0 )
{
    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
        return 1;

    if ( _func_1EF( var_0 ) )
        return 1;

    if ( getdvarint( "allies_spawn_fighters" ) == 1 && ( common_scripts\utility::_id_562E( var_0.didspawninb17 ) || level.b17_array.size < 6 ) )
        return 1;

    return 0;
}

player_spawn_helper( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 = 1.0;
    var_0 _meth_84C0( 1 );
    var_0 _meth_805C();

    if ( 1 )
        var_0 setclientdvar( "cg_altimeterRange", 28000 );
    else
        var_0 setclientdvar( "cg_altimeterRange", 40000 );

    var_0 setclientdvar( "cg_altimeterCenter", level._id_5FEB[2] );
    var_0._id_4D13 = 1;
    var_0.hideshieldmodels = 1;

    if ( isbot( var_0 ) || _func_1EF( var_0 ) )
        var_0._id_0100 = 576000000;

    if ( var_0.team == game["defenders"] )
    {
        thread spawn_fighter( var_0, var_1 );

        if ( isplayer( var_0 ) && !isbot( var_0 ) )
        {
            var_0 maps\mp\gametypes\_class::_id_4773( var_0.team, var_0.class );
            fighter_set_perks( var_0 );
            var_0 _id_051E::_id_A16E();
            var_0 setclientdvar( "ui_raid_hide_scorestreaks", 0 );
            thread maps\mp\gametypes\_raid_bomber_scorestreaks::fighter_scorestreak_watcher( var_0 );
        }
    }
    else if ( should_attacker_spawn_in_fighter( var_0 ) )
    {
        thread spawn_fighter( var_0, var_1 );

        if ( isplayer( var_0 ) && !isbot( var_0 ) )
        {
            var_0 maps\mp\gametypes\_class::_id_4773( var_0.team, var_0.class );
            fighter_set_perks( var_0 );
            var_0 _id_051E::_id_A16E();
            var_0 setclientdvar( "ui_raid_hide_scorestreaks", 0 );
            thread maps\mp\gametypes\_raid_bomber_scorestreaks::fighter_scorestreak_watcher( var_0 );
        }
    }
    else
    {
        thread spawn_attacker( var_0 );
        var_2 = var_0.b17.health / var_0.b17.maxhealth;
    }

    var_0 _meth_82FF( "ui_raid_vehicle_health_percent", var_2 );
}

watch_for_boundary_death()
{
    self notify( "watch_boundary_death" );
    self endon( "disconnect" );
    self endon( "watch_boundary_death" );
    self waittill( "death" );
    _id_04F4::_id_7480( 0 );
    self _meth_82FF( "ui_raid_boundary_timer", 0 );
    self _meth_82FF( "ui_raid_boundary_type", -1 );
}

update_map_center( var_0 )
{
    level._id_5FEB = var_0;

    if ( isdefined( level._id_50A7 ) )
    {
        foreach ( var_2 in level._id_50A7 )
            var_2.origin = level._id_5FEB;
    }

    _id_02F0::rv_audio_update_entnotify_origin( level._id_5FEB );
    _id_04EA::end_game_music_ent_origin_update( level._id_5FEB );
    _func_136( level._id_5FEB );
}

is_plane_outside_boundary()
{
    var_0 = distancesquared( self.origin, level._id_5FEB );
    var_1 = _func_211( self.origin, level._id_5FEB );

    if ( 0 )
    {
        if ( var_0 >= 2025000000 )
            return 1;

        if ( 0 )
        {
            if ( var_0 > 1024000000 && var_0 <= 2025000000 && !common_scripts\utility::within_fov( self.origin, self.angles, level._id_5FEB, _func_0A7( 32.5 ) ) )
                return 1;
        }
        else if ( var_0 > 1024000000 && var_0 <= 2025000000 )
            return 1;

        if ( _func_0AE( self.origin[2] - level._id_5FEB[2] ) > 20000 )
            return 1;

        return 0;
    }
    else
    {
        var_2 = _func_0AE( self.origin[2] - level._id_5FEB[2] );

        if ( var_1 >= 729000000 )
            return 1;

        if ( var_2 >= 14000 )
            return 1;

        if ( 0 )
        {
            if ( ( var_2 > 10000 && var_2 < 14000 || var_1 > 484000000 && var_1 < 729000000 ) && !common_scripts\utility::within_fov( self.origin, self.angles, level._id_5FEB, _func_0A7( 32.5 ) ) )
                return 1;
        }
        else if ( var_2 > 10000 && var_2 < 14000 || var_1 > 484000000 && var_1 < 729000000 )
            return 1;

        return 0;
    }
}

is_plane_outside_hard_boundary()
{
    var_0 = _func_211( self.origin, level._id_5FEB );
    var_1 = _func_0AE( self.origin[2] - level._id_5FEB[2] );

    if ( var_0 >= 729000000 )
        return 1;

    if ( var_1 >= 14000 )
        return 1;

    return 0;
}

set_out_of_bounds( var_0 )
{
    _id_04F4::_id_7480( 1 );

    if ( 1 )
    {
        self _meth_82FF( "ui_raid_boundary_timer", var_0 );
        self _meth_82FF( "ui_raid_boundary_type", 0 );
    }
    else
    {
        self _meth_82FF( "ui_raid_boundary_timer", 0 );
        self _meth_82FF( "ui_raid_boundary_type", 3 );
    }
}

set_in_bounds()
{
    _id_04F4::_id_7480( 0 );
    self _meth_82FF( "ui_raid_boundary_timer", 0 );
    self _meth_82FF( "ui_raid_boundary_type", -1 );
}

get_flak_fx_for_direction( var_0 )
{
    if ( var_0 == "forward" )
        return level._effect["mp_raid_bomber_flak_rnr"];
    else if ( var_0 == "right" )
        return level._effect["mp_raid_bomber_flak_right_rnr"];
    else if ( var_0 == "left" )
        return level._effect["mp_raid_bomber_flak_left_rnr"];
    else if ( var_0 == "back" )
        return level._effect["mp_raid_bomber_flak_return_rnr"];

    {

    }
}

watch_boundary( var_0 )
{
    self notify( "boundaryWatch" );
    self endon( "deathSentence" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "boundaryWatch" );
    level endon( "game_ended" );

    if ( _func_1EF( self ) )
        return;

    thread watch_for_boundary_death();
    var_1 = gettime();
    var_2 = undefined;
    self._id_08D0 = 7000;
    var_3 = gettime();
    var_4 = undefined;

    if ( var_0 is_plane_outside_hard_boundary() && !isdefined( level.hostmigrationtimer ) )
    {

    }

    if ( !common_scripts\utility::within_fov( var_0.origin, var_0.angles, level._id_5FEB, _func_0A7( 30 ) ) && !isdefined( level.hostmigrationtimer ) )
    {

    }

    for (;;)
    {
        if ( common_scripts\utility::_id_562E( self.ignoreboundary ) || isdefined( level.hostmigrationtimer ) )
        {
            waitframe();
            continue;
        }

        if ( var_0 is_plane_outside_boundary() )
        {
            var_5 = 0;

            if ( 1 )
                var_5 = var_0 is_plane_outside_hard_boundary();

            if ( !common_scripts\utility::_id_562E( var_2 ) )
            {
                var_2 = 1;
                set_out_of_bounds( var_1 + 7000 );
                var_3 = gettime();
            }

            if ( var_3 <= gettime() )
            {
                var_6 = vectornormalize( var_0.origin - level._id_5FEB );
                var_7 = vectornormalize( var_0.angles );
                var_8 = vectornormalize( _func_234( var_6, var_0.angles ) );
                var_9 = _func_1E3( var_8[1], var_8[0] );
                var_6 = undefined;

                if ( var_9 < -45 && var_9 > -135 )
                    var_6 = "right";
                else if ( var_9 > 45 && var_9 < 135 )
                    var_6 = "left";
                else if ( var_9 >= -45 && var_9 <= 45 )
                    var_6 = "forward";
                else
                    var_6 = "back";

                if ( isdefined( var_4 ) )
                    _func_148( get_flak_fx_for_direction( var_4 ), var_0, "tag_origin" );

                _func_147( get_flak_fx_for_direction( var_6 ), var_0, "tag_origin" );
                var_4 = var_6;
                var_3 = gettime() + _func_0A4( 600, 800 );
            }

            var_10 = 0;

            if ( 1 )
                var_10 = gettime() - var_1 > 7000;

            if ( var_10 || var_5 )
            {
                if ( common_scripts\utility::_id_562E( var_2 ) )
                    set_in_bounds();

                plane_boundary_blowup( var_0 );
                return;
            }
        }
        else
        {
            if ( common_scripts\utility::_id_562E( var_2 ) )
            {
                var_2 = 0;
                set_in_bounds();

                if ( isdefined( var_4 ) )
                    _func_148( get_flak_fx_for_direction( var_4 ), var_0, "tag_origin" );
            }

            var_1 = gettime();
        }

        waitframe();
    }
}

plane_boundary_blowup( var_0 )
{
    var_1 = self;
    var_1._id_2AB1 = 1;
    var_1 _id_04F4::_id_747F();
    var_0 _meth_8059( var_0.maxhealth * 10, var_0.origin, undefined, undefined, "MOD_EXPLOSIVE" );
}

get_vehicleweapon_fire_mode()
{
    return level.vehicleweapon_fire_mode;
}

_id_4A31( var_0, var_1 )
{
    self notify( "handle_p47_50cals" );
    self endon( "handle_p47_50cals" );
    self endon( "death" );
    var_1 endon( "death" );

    if ( common_scripts\utility::_id_562E( var_0 ) )
    {
        while ( !isdefined( level._id_0D10 ) )
            waitframe();
    }

    _id_0378::_id_8D74( "p47_turret_plr" );
    var_2 = 0;
    var_3 = _func_0A4( 20, 40 );
    var_4 = var_3 + _func_0A4( 10, 20 );
    var_5 = [];

    if ( get_vehicleweapon_fire_mode() == "SCRIPT" )
    {
        var_1 _meth_8322();
        var_5[0] = common_scripts\utility::_id_44F5( "p47_muzzle01" );
        var_5[1] = common_scripts\utility::_id_44F5( "p47_muzzle02" );

        if ( isdefined( var_0 ) && var_0 )
        {
            var_5[0] = common_scripts\utility::_id_44F5( "p47_muzzle01_ext_vel" );
            var_5[1] = common_scripts\utility::_id_44F5( "p47_muzzle02_ext_vel" );
        }
    }

    var_6 = 0;
    var_7 = 8;
    var_8 = 3;
    var_9 = 2;
    var_10 = 0;
    self._id_2651 = 0;
    var_11 = 15;
    var_12 = 0.1;
    var_13 = 2.0;
    var_14 = 0;
    var_15 = undefined;
    var_16 = 0;
    var_17 = getdvarfloat( "cg_fov" );
    var_18 = 0.1;

    while ( isdefined( self ) )
    {
        var_19 = 0;
        var_19 = isdefined( self._id_830A ) && self._id_830A;

        if ( !var_19 && isdefined( var_0 ) && var_0 )
        {
            var_19 = var_1 _meth_8342();

            if ( self._id_2651 )
                var_19 = 0;
            else if ( var_19 )
            {
                if ( 1 )
                {
                    var_10 = var_10 + var_18;

                    if ( var_10 >= var_7 )
                    {
                        var_10 = var_7;
                        self._id_2651 = 1;

                        if ( get_vehicleweapon_fire_mode() == "CODE" )
                            var_1 _meth_8322();
                    }
                }
            }
        }

        if ( var_19 )
        {
            if ( get_vehicleweapon_fire_mode() == "SCRIPT" )
            {
                if ( !var_16 )
                {
                    var_1 _meth_80A0( "steady_rumble" );
                    var_16 = 1;
                }

                var_2++;
                var_20 = common_scripts\utility::_id_627D( var_2, var_5.size );
                _func_147( var_5[var_20], self, "TAG_ORIGIN" );
                var_21 = _func_280( self._id_615C[var_20] );

                if ( isdefined( var_21 ) )
                {
                    var_22 = var_1 geteye();
                    var_23 = var_1 _meth_8566();
                    var_24 = anglestoforward( var_23 );
                    var_25 = self gettagorigin( "prop" );
                    var_26 = distance( var_25, var_22 ) * 1.1;
                    var_27 = var_22 + var_24 * var_26;
                    var_28 = 25000;
                    var_29 = var_27 + var_24 * var_28;
                    _func_1B5( var_21, var_27, var_29, var_1, undefined, undefined, 1 );
                }
            }
        }
        else
        {
            if ( get_vehicleweapon_fire_mode() == "SCRIPT" )
            {
                if ( var_16 )
                {
                    var_1 _meth_80A1( "steady_rumble" );
                    var_16 = 0;
                }
            }

            if ( 1 )
            {
                if ( self._id_2651 )
                {
                    var_10 = var_10 - var_18 * var_8;

                    if ( var_10 <= 0 )
                    {
                        var_10 = 0;
                        self._id_2651 = 0;

                        if ( get_vehicleweapon_fire_mode() == "CODE" )
                            var_1 _meth_8323();
                    }
                }
                else
                    var_10 = max( var_10 - var_18 * var_9, 0 );
            }
        }

        var_30 = 0.0;

        if ( var_19 )
            var_30 = _func_0A5( 0.0025, 0.005 ) * common_scripts\utility::_id_98E7( common_scripts\utility::_id_24A6(), 1.0, -1.0 );

        if ( 1 )
        {
            var_31 = clamp( var_10 / var_7 + var_30, 0.0, 1.0 );
            var_1 _meth_82FF( "ui_raid_vehicle_overheat_percent", var_31 );
        }

        wait( var_18 );
    }
}

_id_4A35()
{
    self notify( "fighter_fov" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "fighter_fov" );

    if ( _func_1EF( self ) )
        return;

    var_0 = getdvarfloat( "cg_fov" );
    var_1 = level._id_1E8C[self._id_28D8]._id_0A10 / var_0;
    var_2 = level._id_1E8C[self._id_28D8]._id_9164 / var_0;
    self _meth_8036( var_2, 0.1 );
    self._id_28FB = var_2;
    var_3 = 0.4;
    var_4 = 1;
    self _meth_8036( var_2, var_4 );

    for (;;)
    {
        if ( !isdefined( self ) || _func_279( self ) )
            break;

        var_5 = self _meth_8343();

        if ( var_5 )
        {
            var_1 = level._id_1E8C[self._id_28D8]._id_0A10 / var_0;
            var_2 = level._id_1E8C[self._id_28D8]._id_9164 / var_0;
            self _meth_8036( var_1, var_3 );
            self._id_28FB = var_1;

            for ( self._id_6F1F = 1; var_5; var_5 = self _meth_8343() )
                waitframe();

            self _meth_8036( var_2, var_4 );
            self._id_28FB = var_2;
            self._id_6F1F = 0;
        }

        waitframe();
    }
}

hide_all_bombers()
{
    var_0 = 1;

    for (;;)
    {
        var_1 = getentarray( "bomber_combat_box" + var_0, "targetname" );

        if ( var_1.size == 0 )
            break;

        foreach ( var_3 in var_1 )
        {
            var_3 _meth_80B1();
            var_3 _meth_805C();
        }

        var_0++;
    }
}

_id_4A1D()
{
    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
        return;

    level._id_611D = [];
    level._id_611D[level._id_611D.size] = ( 0, 0, 0 );
    level._id_611C = [];
    level._id_611C[level._id_611C.size] = ( 0, 0, 0 );
    level._id_611F = [];
    level._id_611F[level._id_611F.size] = ( 0, 0, 0 );
    var_0 = [];
    var_0[0] = -1;
    var_0[1] = 1;
    var_1 = 1;
    var_2 = [];
    var_2[1] = 1;
    var_2[4] = 1;
    var_2[7] = 1;
    var_2[8] = 1;
    var_2[11] = 1;

    for (;;)
    {
        var_3 = getentarray( "bomber_combat_box" + var_1, "targetname" );

        if ( var_3.size == 0 )
            break;

        if ( isdefined( var_2[var_1] ) )
        {
            level._id_611C[var_1] = ( 0, 0, 0 );
            level._id_611F[var_1] = ( 0, 0, 0 );
            level._id_611D[var_1] = ( 0, 0, 0 );
        }
        else
        {
            level._id_611C[var_1] = ( 0, _func_0A3( ( 0, 200, 50 )[1] ), _func_0A3( ( 0, 200, 50 )[2] ) );
            level._id_611F[var_1] = ( 0, var_0[randomint( 2 )] * _func_0A5( 0.8, 1.2 ), var_0[randomint( 2 )] * _func_0A5( 0.8, 1.2 ) ) * ( 0, 0.5, 1 );
            level._id_611D[var_1] = ( 0, _func_0A6( level._id_611C[var_1][1] ) * ( 0, 200, 50 )[1], _func_0A6( level._id_611C[var_1][1] ) * ( 0, 200, 50 )[2] );
        }

        foreach ( var_5 in var_3 )
        {
            if ( isdefined( var_5._id_0164 ) )
                continue;

            if ( isdefined( var_5.script_exploder ) )
            {
                var_6 = var_5 common_scripts\utility::_id_41EC();

                if ( isdefined( var_6 ) )
                    var_6 _meth_8055( var_5 );
            }

            if ( !isdefined( var_5._id_522C ) )
                var_5 _id_51FC();

            var_5._id_611E = var_1;
        }

        var_1++;
    }

    var_8 = "b17_ambient_fire_root";

    while ( !isdefined( level._id_0CF1 ) )
        wait 0.1;

    var_9 = 0.3;

    for (;;)
    {
        for ( var_10 = 1; var_10 < var_1; var_10++ )
        {
            if ( !isdefined( var_2[var_10] ) )
            {
                level._id_611C[var_10] = level._id_611C[var_10] + level._id_611F[var_10];
                level._id_611D[var_10] = ( 0, _func_0A6( level._id_611C[var_10][1] ) * ( 0, 200, 50 )[1], _func_0A6( level._id_611C[var_10][1] ) * ( 0, 200, 50 )[2] );
            }
        }

        foreach ( var_5 in level._id_0CF1[var_8]._id_08E0 )
        {
            if ( isdefined( var_5 ) && isdefined( var_5._id_0852 ) && var_5 bomber_is_alive() )
            {
                var_5._id_0852 = var_5._id_0852 + var_5._id_6484;
                var_5._id_0851 = var_5._id_0851 + var_5._id_6473;

                if ( isdefined( var_5._id_18A7 ) )
                {
                    var_5 _meth_82B1( level._id_611D[var_5._id_611E] + level.b17_cluster_ent.origin + var_5.cluster_offset + ( _func_0A6( var_5._id_0852[0] ) * var_5._id_18A7[0], _func_0A6( var_5._id_0852[1] ) * var_5._id_18A7[1], _func_0A6( var_5._id_0852[2] ) * var_5._id_18A7[2] ), var_9 );
                    var_5 _meth_82B8( level.b17_cluster_ent.angles + ( 0, 0, _func_0A6( var_5._id_0851[2] ) * var_5._id_18A3[2] ), var_9 );
                    continue;
                }

                var_5 _meth_82B1( level._id_611D[var_5._id_611E] + level.b17_cluster_ent.origin + var_5.cluster_offset + ( _func_0A6( var_5._id_0852[0] ) * ( 120, 230, 200 )[0], _func_0A6( var_5._id_0852[1] ) * ( 120, 230, 200 )[1], _func_0A6( var_5._id_0852[2] ) * ( 120, 230, 200 )[2] ), var_9 );
                var_5 _meth_82B8( level.b17_cluster_ent.angles + ( 0, 0, _func_0A6( var_5._id_0851[2] ) * ( 0, 0, 2 )[2] ), var_9 );
            }
        }

        wait( var_9 );
    }
}

_id_51FC()
{
    if ( getdvarint( "move_bombers", 1 ) == 1 )
    {
        self._id_522C = level.b17_cluster_ent.origin + self.cluster_offset;
        self._id_515C = level.b17_cluster_ent.angles;
    }
    else
    {
        self._id_522C = self.origin;
        self._id_515C = self.angles;
    }

    if ( !isdefined( self._id_6484 ) )
    {
        var_0 = undefined;
        var_1 = undefined;
        var_2 = undefined;

        if ( common_scripts\utility::_id_24A6() )
            var_0 = 1;
        else
            var_0 = -1;

        if ( common_scripts\utility::_id_24A6() )
            var_1 = 1;
        else
            var_1 = -1;

        if ( common_scripts\utility::_id_24A6() )
            var_2 = 1;
        else
            var_2 = -1;

        self._id_6484 = ( var_0 * _func_0A5( 0.8, 1.2 ), var_1 * _func_0A5( 0.8, 1.2 ), var_2 * _func_0A5( 0.8, 1.2 ) ) * ( 7.95, 7.75, 7.9 );
        var_3 = undefined;

        if ( common_scripts\utility::_id_24A6() )
            var_3 = 1;
        else
            var_3 = -1;

        self._id_6473 = ( 0, 0, var_3 * _func_0A5( 0.8, 1.2 ) ) * ( 1, 1, 2.4 );
    }

    self._id_0851 = ( 0, 0, 0 );
    self._id_0852 = ( 0, 0, 0 );

    if ( !isdefined( self._id_611E ) )
    {
        self._id_611E = 0;

        if ( !isdefined( level._id_611D ) )
        {
            level._id_611D = [];
            level._id_611D[self._id_611E] = ( 0, 0, 0 );
        }
    }

    if ( issubstr( self.model, "b17" ) )
        thread _id_18A5( -1 );
}

_id_18A5( var_0 )
{
    self notify( "stop_bob_in_space" );
    self endon( "stop_bob_in_space" );
    level endon( "kill_ambient_bobs" );
    self endon( "death" );

    if ( !isdefined( var_0 ) )
        var_0 = 16000;

    if ( !isdefined( self._id_522C ) )
        _id_51FC();

    self._id_18A4 = gettime() + var_0;
    var_1 = 0.3;

    while ( self._id_18A4 > gettime() || var_0 == -1 )
    {
        if ( !bomber_is_alive() )
            break;

        self._id_0852 = self._id_0852 + self._id_6484;
        self._id_0851 = self._id_0851 + self._id_6473;

        if ( isdefined( self._id_18A7 ) )
        {
            self _meth_82B1( level._id_611D[self._id_611E] + level.b17_cluster_ent.origin + self.cluster_offset + ( _func_0A6( self._id_0852[0] ) * self._id_18A7[0], _func_0A6( self._id_0852[1] ) * self._id_18A7[1], _func_0A6( self._id_0852[2] ) * self._id_18A7[2] ), var_1 );
            self _meth_82B8( level.b17_cluster_ent.angles + ( 0, 0, _func_0A6( self._id_0851[2] ) * self._id_18A3[2] ), var_1 );
        }
        else
        {
            self _meth_82B1( level._id_611D[self._id_611E] + level.b17_cluster_ent.origin + self.cluster_offset + ( _func_0A6( self._id_0852[0] ) * ( 120, 230, 200 )[0], _func_0A6( self._id_0852[1] ) * ( 120, 230, 200 )[1], _func_0A6( self._id_0852[2] ) * ( 120, 230, 200 )[2] ), var_1 );
            self _meth_82B8( level.b17_cluster_ent.angles + ( 0, 0, _func_0A6( self._id_0851[2] ) * ( 0, 0, 2 )[2] ), var_1 );
        }

        wait( var_1 );
    }
}

_id_99BF()
{
    level endon( "dogfight_done" );

    if ( !isdefined( level._id_0D10 ) )
        level._id_0D10 = 0;
}

add_player_turrets( var_0 )
{
    var_1 = [];
    var_1["0_top"] = [ 360, 360, 55, 20, "usa_bomber_b17_topturret", "TAG_TURRET_TOP" ];
    var_1["1_belly"] = [ 360, 360, 10, 80, "usa_bomber_b17_ballturret_raid", "TAG_TURRET_BELLY" ];

    if ( 0 )
    {
        var_1["2_left"] = [ 75, 75, 45, 30, "usa_bomber_b17_waistgun", "TAG_TURRET_LEFT" ];
        var_1["3_right"] = [ 75, 75, 45, 30, "usa_bomber_b17_waistgun", "TAG_TURRET_RIGHT" ];
    }

    if ( 0 )
    {
        var_1["4_back"] = [ 75, 75, 45, 45, "usa_bomber_b17_tailgun", "TAG_TURRET_BACK" ];
        var_1["5_front"] = [ 75, 75, 45, 45, "npc_ger_mg42_bipod_turret_raid", "TAG_TURRET_FRONT" ];
    }

    self.turretarray = [];
    self.players = [];
    self.numoccupied = 0;
    var_2 = 0;

    foreach ( var_4 in var_1 )
    {
        var_5 = undefined;

        if ( isdefined( var_4 ) )
        {
            var_5 = b17spawnturret( "turretweapon_plane_gunner_turret_mp_raids", var_4[4], self gettagorigin( var_4[5] ), self _meth_8181( var_4[5] ), var_4 );
            var_5 linktosynchronizedparent( self, var_4[5] );
            var_5 _meth_806C( "manual" );
            self.turretarray[var_2] = spawnstruct();
            self.turretarray[var_2]._id_378F = var_5;
            self.turretarray[var_2]._id_69A5 = 0;
            self.turretarray[var_2].turret_info = var_4;
            var_2++;
        }
    }
}

_id_08FD( var_0 )
{
    if ( !isdefined( level._id_0CF1 ) )
        level._id_0CF1 = [];

    if ( !isdefined( level._id_0CF1[var_0] ) )
    {
        var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );
        level._id_0CF1[var_0] = var_1;
        var_2 = var_1.origin;
        var_1.origin = ( 0, 0, 0 );
        var_1._id_9835 = getentarray( var_1.target, "targetname" );

        if ( var_1._id_9835.size == 0 )
            var_1._id_9835 = common_scripts\utility::_id_46B7( var_1.target, "targetname" );

        var_1._id_3BB7 = [];

        foreach ( var_4 in var_1._id_9835 )
        {
            var_4.origin = var_4.origin - var_2;

            if ( !isdefined( var_1._id_3BB7[var_4._id_8260] ) )
                var_1._id_3BB7[var_4._id_8260] = [];

            var_1._id_3BB7[var_4._id_8260][var_1._id_3BB7[var_4._id_8260].size] = var_4;
        }
    }

    if ( !isdefined( level._id_0CF1[var_0]._id_08E0 ) )
        level._id_0CF1[var_0]._id_08E0 = [];

    level._id_0CF1[var_0]._id_08E0[level._id_0CF1[var_0]._id_08E0.size] = self;
    self._id_3BB9 = 0;
}

_id_14DE( var_0, var_1 )
{
    var_2 = anglestoforward( self.angles );
    var_3 = anglestoright( self.angles );
    var_4 = 0;

    for (;;)
    {
        wait( _func_0A5( 1.0, 3.0 ) );

        if ( !common_scripts\utility::_id_24A6() )
            continue;

        var_5 = common_scripts\utility::random( level.pp_array );
        var_4 = gettime() + _func_0A5( 2.0, 4.0 ) * 1000;
        var_6 = _func_0E1( self.origin, var_5.origin );
        self notify( "turret_sound_on" );

        while ( isdefined( var_5 ) && var_5.health > 1 && ( var_4 > gettime() || var_6 < 7000 ) )
        {
            var_7 = 0;
            var_8 = var_5.origin - self.origin;
            var_8 = ( var_8[0], var_8[1], 0 );
            var_8 = vectornormalize( var_8 );
            var_9 = vectordot( var_8, var_2 );
            var_10 = vectordot( var_8, var_3 );

            switch ( var_1 )
            {
                case "belly":
                    if ( var_5.origin[2] < self.origin[2] )
                        var_7 = 1;

                    break;
                case "top":
                    if ( var_5.origin[2] > self.origin[2] + 96 )
                        var_7 = 1;

                    break;
                case "back":
                    if ( var_9 < -0.707 )
                        var_7 = 1;

                    break;
                case "front":
                    if ( var_9 > 0.707 )
                        var_7 = 1;

                    break;
                case "right":
                    if ( var_10 > 0.707 && var_9 <= 0.707 && var_9 >= -0.707 )
                        var_7 = 1;

                    break;
                case "left":
                    if ( var_10 < -0.707 && var_9 <= 0.707 && var_9 >= -0.707 )
                        var_7 = 1;

                    break;
            }

            if ( var_6 > 768 && var_7 )
            {
                var_11 = _func_110( var_0.angles, self.angles );

                foreach ( var_13 in var_0._id_3BB7[var_1] )
                {
                    var_14 = _func_112( var_13.origin, var_11 ) + self.origin;
                    var_15 = anglestoforward( var_5.angles ) * var_5 _meth_8283() * 7;
                    var_16 = vectornormalize( var_5.origin + var_15 - var_14 );
                    var_16 = common_scripts\utility::_id_7A60( var_16, 5 );
                    playfx( common_scripts\utility::_id_44F5( var_13._id_82EC ), var_14, var_16 );
                    var_5 notify( "b17_attacking", self );
                }
            }

            waitframe();

            if ( isdefined( var_5 ) )
                var_6 = _func_211( self.origin, var_5.origin );
        }

        self notify( "turret_sound_off" );
    }
}

_id_14C3( var_0 )
{
    self endon( "death" );
    var_1 = [];
    var_2 = [ "belly", "top", "front", "back", "right", "left" ];

    foreach ( var_4 in var_2 )
        childthread _id_14DE( var_0, var_4 );
}

_id_3742()
{
    self endon( "death" );
    self._id_1195 = 0;
    self._id_1194 = gettime() + 200.0;

    for (;;)
    {
        self waittill( "b17_attacking", var_0 );

        if ( !common_scripts\utility::_id_3794( "is_dogfight_target" ) && level._id_14DC >= 2 || level._id_14DC >= 1 && !( isdefined( level._id_7610._id_31E7 ) && level._id_7610._id_31E7 == self ) )
        {
            if ( self._id_1194 < gettime() )
            {
                self._id_1194 = gettime() + 200.0;
                self._id_1195 = 0;
            }

            self._id_1195++;

            if ( self._id_1195 * level._id_14DC > 5 )
            {
                if ( common_scripts\utility::within_fov( level.player geteye(), level.player _meth_8566(), self.origin, 0.83 ) )
                {
                    self notify( "damage" );
                    wait 0.2;
                    self._id_1195 = 0;
                }
            }
        }
    }
}

b17_turret_snd_loop()
{
    self endon( "death" );
    var_0 = _func_0A5( 1, 1.3 );

    for (;;)
    {
        self waittill( "turret_sound_on" );
        var_1 = "b17_stop_turret_" + _id_0378::_id_8D86();
        self waittill( "turret_sound_off" );
        level notify( var_1 );
    }
}

_id_89BA( var_0 )
{
    level._id_9B7B = common_scripts\utility::_id_46B5( "tr_bomber_bounds", "targetname" );

    if ( !isdefined( level._id_8F6D ) )
        level._id_8F6D = [];

    foreach ( var_2 in level._id_0CF1[var_0]._id_08E0 )
    {
        var_3 = level._id_9B7B.origin - var_2.origin;
        var_4 = int( var_3[0] / 8000 );
        var_5 = int( var_3[1] / 8000 );

        if ( !isdefined( level._id_8F6D[var_4] ) )
            level._id_8F6D[var_4] = [];

        if ( !isdefined( level._id_8F6D[var_4][var_5] ) )
            level._id_8F6D[var_4][var_5] = [];

        level._id_8F6D[var_4][var_5][level._id_8F6D[var_4][var_5].size] = var_2;
    }
}

setup_bomber_ambient_return_fire()
{
    thread _id_99BF();
    thread _id_3742();
}

setup_bomber_turrets()
{
    var_0 = getentarray( "b17_ambient_tracer", "script_noteworthy" );
    level.b17_array = var_0;

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
    {
        common_scripts\utility::_id_0FB2( var_0, ::_id_08FD, "b17_ambient_fire_root" );
        common_scripts\utility::_id_0FB2( var_0, ::add_player_turrets, "b17_ambient_fire_root" );
        common_scripts\utility::_id_0FB2( var_0, ::b17_damage_setup );
        common_scripts\utility::_id_0FB2( var_0, vehicle_scripts\_usa_bomber_b17_mp::_id_51FB );

        foreach ( var_2 in var_0 )
        {
            var_2 _meth_8134( "allies" );
            var_2 _meth_8173( "group_bombers" );
            var_2 _id_0378::_id_8D74( "b17_plane_impacts" );
            var_2 _id_0378::_id_8D74( "b17_death_sound" );

            if ( 1 )
                var_2 spawn_bomber_vfx_states();
        }
    }
    else
        hide_all_bombers();
}

_id_89D5()
{
    _func_0F8( "group_bombers" );
    _func_0F8( "group_allies" );
    _func_0F8( "group_axis" );
    _func_0FD( "group_axis", "group_bombers", 10000 );
    _func_0FD( "group_bombers", "group_axis", 10000 );
}

common_award_pending_assists( var_0, var_1 )
{
    var_2 = self;

    if ( isdefined( var_2.damageregistry ) && var_2.damageregistry.size > 0 )
    {
        var_3 = [];

        foreach ( var_5 in var_2.damageregistry )
        {
            var_6 = var_5[0];
            var_7 = var_5[1];

            if ( isdefined( var_0 ) && var_0 == var_6 )
                continue;

            if ( !isdefined( var_3[var_6] ) )
                var_3[var_6] = 0;

            var_3[var_6] = var_3[var_6] + var_7;
        }

        foreach ( var_6, var_7 in var_3 )
        {
            var_10 = undefined;

            foreach ( var_12 in level.players )
            {
                var_13 = var_12 maps\mp\_utility::_id_4704();

                if ( var_13 == var_6 )
                {
                    var_10 = var_12;
                    break;
                }
            }

            var_15 = int( 100 * var_7 / var_2.maxhealth );
            var_16 = "assist_low";

            if ( var_15 >= 40 && var_15 < 60 )
                var_16 = "assist_mid";
            else if ( var_15 >= 60 && var_15 < 80 )
                var_16 = "assist_high";
            else if ( var_15 >= 80 )
                var_16 = "assist_steal";

            var_10 thread _id_047A::_id_774E( var_1, var_16 );
        }
    }
}

common_clear_pending_assists( var_0 )
{
    var_1 = self;

    if ( !isdefined( var_1.damageregistry ) )
        return;

    var_2 = [];

    foreach ( var_4 in var_1.damageregistry )
    {
        var_5 = var_4[0];
        var_6 = var_4[1];

        if ( var_0 <= 0 )
        {
            var_2 = common_scripts\utility::_id_0F6F( var_2, var_4 );
            continue;
        }

        if ( var_6 >= var_0 )
        {
            var_6 = var_6 - var_0;
            var_0 = 0;
            var_4[1] = var_6;
            var_2 = common_scripts\utility::_id_0F6F( var_2, var_4 );
            continue;
        }

        var_0 = var_0 - var_6;
        var_6 = 0;
    }

    var_1.damageregistry = var_2;
}

common_update_pending_assists( var_0, var_1, var_2 )
{
    var_3 = self;

    if ( !isdefined( var_3.damageregistry ) )
        var_3.damageregistry = [];

    for ( var_4 = var_3.damageregistry.size - 1; var_4 >= 0; var_4-- )
    {
        var_5 = var_3.damageregistry[var_4];
        var_6 = var_5[0];
        var_7 = var_5[1];
        var_8 = var_5[2];

        if ( var_6 == var_0 && var_2 - var_8 < 500 )
        {
            var_9[2] = var_7 + var_1;
            return;
        }
    }

    var_3.damageregistry = common_scripts\utility::_id_0F6F( var_3.damageregistry, [ var_0, var_1, var_2 ] );
}

fighter_calc_health_regen_mult()
{
    var_0 = self;
    var_1 = var_0.occupied_player;
    var_2 = 1.0;

    if ( isdefined( var_1 ) && isdefined( var_0._id_5B8A ) )
    {
        var_3 = var_0._id_5B8A;
        var_4 = gettime();

        if ( var_4 - var_3 > 10000 )
            var_2 = 3;
    }

    return var_2;
}

common_health_regen( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = self;
    var_7 = self.occupied_player;
    var_6 notify( "common_health_regen" );
    var_6 endon( "death" );
    var_6 endon( "common_health_regen" );
    wait( var_0 );
    var_8 = var_2 * var_6.maxhealth / 100;
    var_8 = int( clamp( var_8, var_5, var_6.maxhealth ) );

    while ( var_6.health > var_5 && var_6.health < var_6.maxhealth )
    {
        var_9 = 1;

        if ( isdefined( var_4 ) )
            var_9 = [[ var_4 ]]();

        var_10 = int( clamp( var_8 * var_9, var_5, var_6.maxhealth ) );
        var_6.health = var_6.health + var_10;

        if ( isdefined( var_7 ) )
        {
            var_11 = var_6.health / var_6.maxhealth;
            var_7.health = int( var_7.maxhealth * var_11 );
        }

        var_6 common_clear_pending_assists( var_10 );

        if ( var_6.health >= var_6.maxhealth )
            var_6.health = var_6.maxhealth;

        var_6 [[ var_3 ]]();
        wait( var_1 );
    }
}

compare_health_threshold_frac( var_0, var_1 )
{
    return var_0.health_threshold_frac > var_1.health_threshold_frac;
}

common_damage_state_fx_update_watcher( var_0, var_1 )
{
    self notify( "damage_state_fx_update_watcher_" + int( var_0.health_threshold_frac * 100 ) );
    self endon( "damage_state_fx_update_watcher_" + int( var_0.health_threshold_frac * 100 ) );
    self endon( "disconnect" );
    var_2 = self;

    if ( !_func_0C0( var_0.vfx_tag ) )
        var_0.vfx_tag = [ var_0.vfx_tag ];

    self.vfx_obj_list = [];

    for (;;)
    {
        if ( _func_279( var_2 ) || var_2.health <= var_1 || common_scripts\utility::_id_562E( level.match_ended ) )
        {
            foreach ( var_4 in self.vfx_obj_list )
            {
                if ( !_func_279( var_4 ) )
                    var_4 delete();
            }

            break;
        }

        if ( var_0._id_088A )
        {
            if ( !var_0._id_552B )
            {
                var_0._id_552B = 1;

                if ( isdefined( var_0.vfx_in ) )
                {
                    foreach ( var_7 in var_0.vfx_tag )
                        _func_147( var_0.vfx_in, var_2, var_7 );

                    wait( var_0.vfx_in_length );
                }

                foreach ( var_7 in var_0.vfx_tag )
                {
                    var_4 = _func_2A8( var_0.vfx_loop, var_2, var_7 );
                    setfxkillondelete( var_4, 1 );
                    _func_14C( var_4 );
                    self.vfx_obj_list[var_7] = var_4;
                }

                continue;
            }
        }
        else if ( var_0._id_552B )
        {
            var_0._id_552B = 0;

            foreach ( var_4 in self.vfx_obj_list )
                var_4 delete();

            if ( isdefined( var_0.vfx_out ) )
            {
                foreach ( var_7 in var_0.vfx_tag )
                    _func_147( var_0.vfx_out, var_2, var_7 );
            }

            continue;
        }

        var_2 common_scripts\utility::_id_A732( "health_update", "match_end" );
        waittillframeend;
    }
}

common_damage_state_fx_watcher( var_0, var_1 )
{
    self notify( "damage_state_fx_watcher" );
    self endon( "damage_state_fx_watcher" );
    var_2 = self;
    var_3 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 endon( "death" );
    var_0 = common_scripts\utility::_id_0FA5( var_0, ::compare_health_threshold_frac );

    foreach ( var_5 in var_0 )
    {
        var_5._id_088A = 0;
        var_5._id_552B = 0;
        var_2 thread common_damage_state_fx_update_watcher( var_5, var_1 );
    }

    var_2.damagevfxstates = var_0;

    for (;;)
    {
        var_7 = var_2.health / var_2.maxhealth;
        var_8 = -1;

        if ( var_7 < var_0[0].health_threshold_frac )
        {
            for ( var_9 = 0; var_9 < var_0.size; var_9++ )
            {
                var_5 = var_0[var_9];
                var_10 = var_5.health_threshold_frac;
                var_11 = 0;

                if ( var_9 < var_0.size - 1 )
                    var_11 = var_0[var_9 + 1].health_threshold_frac;

                if ( var_7 < var_10 && var_7 >= var_11 )
                {
                    var_8 = var_9;

                    if ( var_3 != var_8 )
                        _id_0378::_id_8D74( "aud_fighter_damage_state_change", var_8 );

                    var_3 = var_9;
                    break;
                }
            }
        }

        for ( var_9 = 0; var_9 < var_0.size; var_9++ )
        {
            var_5 = var_0[var_9];
            var_5._id_088A = var_8 == var_9;
        }

        var_2 waittill( "health_update" );
    }
}

fighter_is_alive()
{
    var_0 = self;

    if ( var_0.health > 1 )
        return 1;

    return 0;
}

fighter_on_health_update_func()
{
    var_0 = self;
    var_1 = var_0.occupied_player;
    var_0 notify( "health_update" );

    if ( isdefined( var_1 ) )
    {
        var_2 = var_0.health / var_0.maxhealth;
        var_1 _meth_82FF( "ui_raid_vehicle_health_percent", var_2 );
    }
}

fighter_death_anim_wait( var_0 )
{
    var_1 = self;

    if ( isdefined( var_0 ) )
    {
        var_1 endon( "vehicle_dismount" );
        var_0 waittillmatch( "fighter_anim_notetrack", "end" );
    }
    else
        var_1 waittill( "vehicle_dismount" );
}

fighter_get_crash_animation()
{
    if ( !1 )
        return undefined;

    var_0 = [ "mp_raids_husky_usa_thunderbolt_crash_right", "mp_raids_husky_usa_thunderbolt_graveyard_spiral_down", "mp_raids_husky_usa_thunderbolt_crash_left", "mp_raids_husky_usa_thunderbolt_crash_nose_dive", undefined ];
    return common_scripts\utility::random( var_0 );
}

#using_animtree("raids");

fighter_get_crash_anim_ref( var_0 )
{
    if ( var_0 == "mp_raids_husky_usa_thunderbolt_crash_right" )
        return %mp_raids_husky_usa_thunderbolt_crash_right;

    if ( var_0 == "mp_raids_husky_usa_thunderbolt_graveyard_spiral_down" )
        return %mp_raids_husky_usa_thunderbolt_graveyard_spiral_down;

    if ( var_0 == "mp_raids_husky_usa_thunderbolt_crash_left" )
        return %mp_raids_husky_usa_thunderbolt_crash_left;

    if ( var_0 == "mp_raids_husky_usa_thunderbolt_crash_up" )
        return %mp_raids_husky_usa_thunderbolt_crash_up;

    if ( var_0 == "mp_raids_husky_usa_thunderbolt_crash_nose_dive" )
        return %mp_raids_husky_usa_thunderbolt_crash_nose_dive;

    return undefined;
}

fighter_crash_anim_notetrack_watch()
{
    var_0 = self;
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "fighter_anim_notetrack", var_1 );

        if ( var_1 == "end" )
            break;

        if ( var_1 == "hide_plane" )
            var_0 _meth_8511();
    }
}

fighter_play_crash_anim( var_0, var_1, var_2, var_3 )
{
    waitframe();

    if ( var_3 )
    {
        var_1 _meth_8278( var_2, "fighter_anim_notetrack" );
        var_1 childthread fighter_crash_anim_notetrack_watch();
    }
    else
    {
        var_1 _meth_8276( var_2, undefined, 0, 0.01 );
        var_1 _meth_84CA( 1 );
        var_1 _meth_8511();
        var_0 _meth_81E2( var_1, "tag_player", 0 );
    }
}

fighter_death( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = self;

    if ( isdefined( level.alliedfightersdowned ) && isdefined( level.axisfightersdowned ) )
    {
        if ( var_0.team == game["attackers"] )
            level.alliedfightersdowned++;
        else if ( var_0.team == game["defenders"] )
            level.axisfightersdowned++;
    }

    if ( isdefined( level._id_7919 ) )
        thread [[ level._id_7919 ]]( "fighter_deathmatch", "death", var_0.team );

    if ( isdefined( var_5 ) && var_5 == "killstreak_flak_gun_raids" )
    {
        var_0.hasdiedtoflak = 1;
        var_0.flak_scorestreak_id = level.flak_scorestreak_id;
    }

    foreach ( var_9 in level.players )
    {
        if ( var_0 == var_9 )
            continue;

        var_10 = var_9 _meth_85E2();

        if ( isdefined( var_7 ) )
            var_7 remove_target_on_death( var_9 );

        if ( isdefined( var_10 ) )
            var_10 remove_target_on_death( var_0 );
    }

    var_0 clearagenticonsforplayer();

    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
    {
        if ( isdefined( level.fighters_downed ) && !_func_1EF( var_0 ) )
        {
            level.fighters_downed++;

            if ( isdefined( level.last_fighter_downed_time ) && level.last_fighter_downed_time == gettime() )
                waittillframeend;

            level.last_fighter_downed_time = gettime();
            level notify( "fighter_downed", var_0.team );
            waitframe();

            if ( level.fighters_downed >= 20 )
            {
                if ( issubstr( maps\mp\_utility::_id_4571(), "_wb_" ) )
                    level thread maps\mp\gametypes\_gamelogic::_id_3E1A();
                else
                    level notify( "bomber_objective_complete" );
            }
        }
    }

    if ( isdefined( var_2 ) )
    {
        var_12 = "raid_fighter_killshot";
        var_2 _id_04C7::_id_A102( var_12 );
    }

    var_13 = fighter_get_crash_animation();
    var_7 vehicle_scripts\_fighter_mp::deathcleanup();
    var_7 _meth_8511();
    var_14 = undefined;
    var_15 = 1.5;
    var_16 = 0;

    if ( isdefined( var_13 ) )
    {
        var_14 = spawn( "script_model", var_7.origin );
        var_14.angles = var_7.angles;
        var_14 setmodel( var_7.model );
        var_16 = !var_7 is_plane_outside_hard_boundary();

        if ( var_16 )
        {
            var_17 = fighter_get_crash_anim_ref( var_13 );
            var_18 = _func_065( var_17 ) + var_15;
            var_19 = int( var_18 * 1000 );
            var_0 _meth_8601( var_19 );
            var_0.onplayerkilledwaitfordeathduration = 1;
        }
        else
            var_15 = 2;

        thread fighter_play_crash_anim( var_0, var_14, var_13, var_16 );
        var_7 _id_0378::_id_8D74( "aud_fighter_start_death", var_14 );
    }

    var_0 setclientdvar( "ui_raid_hide_fighter", 1 );
    var_0 _meth_84C0( 0 );
    var_0 _meth_8059( 99999, var_1, var_2, var_3, var_4, var_5, var_6 );

    if ( !isbot( var_0 ) && !_func_1EF( var_0 ) )
        fighter_clear_perks( var_0 );

    var_7 _meth_82C3( 0 );
    var_7 _meth_80B1();

    if ( _func_1EF( var_0 ) )
        var_0 _meth_8322();
    else
        var_0 maps\mp\_utility::freezecontrolswrapper( 1 );

    if ( var_16 )
    {
        if ( _func_1EF( var_0 ) )
            var_7 fighter_death_anim_wait( var_14 );
        else
        {
            if ( isdefined( var_14 ) )
                var_0 _meth_81E2( var_14, "tag_player", 0 );

            var_7 fighter_death_anim_wait( var_14 );
        }
    }

    var_0 remove_client_fighter_fx( var_7 );

    if ( isdefined( var_14 ) )
    {
        var_20 = var_14 gettagorigin( "TAG_AIM" );
        var_7 _id_0378::_id_8D74( "aud_fighter_final_explosion", var_20 );

        if ( !var_16 )
            playfx( level._effect["mp_raid_fighter_bounds_death"], var_14 gettagorigin( "prop" ) );

        var_14 _meth_8511();
        wait( var_15 );

        if ( isdefined( var_14 ) )
            var_14 delete();
    }

    if ( isplayer( var_0 ) && isdefined( var_0.fighter_sshud ) )
        var_0.fighter_sshud destroy();

    if ( common_scripts\utility::_id_562E( level.gameended ) )
        level waittill( "mp_raid_dlc2_never" );

    delete_plane( var_7 );
}

fighter_damage_callback( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self;
    var_13 = var_12.occupied_player;

    if ( !var_12 fighter_is_alive() )
        return;

    if ( isdefined( var_1.team ) && var_12.team == var_1.team )
        return;

    if ( var_4 == "MOD_CRUSH" )
        return;

    if ( common_scripts\utility::_id_562E( var_13._id_4B97 ) )
        return;

    if ( isdefined( level.hostmigrationtimer ) )
        return;

    var_14 = var_1 _meth_85E2();

    if ( isdefined( var_14 ) && var_14 != var_12 )
        var_2 = var_2 * 0.1;

    var_15 = "raid_fighter";
    var_1 _id_04C7::_id_A102( var_15 );
    var_12.health = var_12.health - int( var_2 );
    var_12._id_5B8A = gettime();
    var_12 fighter_on_health_update_func();

    if ( 1 && var_12.health > 1 )
        var_12 thread common_health_regen( 2, 0.25, 0.1, ::fighter_on_health_update_func, ::fighter_calc_health_regen_mult, 1 );

    if ( isdefined( var_13 ) )
    {
        var_16 = var_12.health / var_12.maxhealth;
        var_17 = int( var_13.maxhealth * var_16 );
        var_13 _meth_8059( var_13.health - var_17, var_1.origin, var_1, var_0, var_4, var_5, var_8 );
    }

    var_12 notify( "damage", var_2, var_1, var_7, var_6, var_4 );

    if ( var_12.health <= 1 )
    {
        _id_0503::clear_player_target( var_13 );
        var_12.health = 1;
        var_12 thread fighter_death( var_13, var_6, var_1, var_0, var_4, var_5, var_8 );

        if ( isplayer( var_1 ) )
            level thread maps\mp\gametypes\_rank::_id_1457( "raids_dogfight_kill", var_1, var_5, var_13, var_4, var_0 );
    }
    else if ( isplayer( var_1 ) )
    {
        var_18 = anglestoforward( var_13.angles );
        var_18 = vectornormalize( var_18 );
        var_19 = var_1.origin - self.origin;
        var_19 = vectornormalize( var_19 );
        var_20 = vectordot( var_18, var_19 );

        if ( var_20 < 0 )
        {
            if ( isdefined( level._id_7919 ) )
                thread [[ level._id_7919 ]]( "fighter_deathmatch", "onsix", var_13 );
        }
    }
}

clearagenticonsforplayer()
{
    if ( isdefined( level._id_0A4E ) )
    {
        foreach ( var_1 in level._id_0A4E )
        {
            var_2 = var_1 _meth_85E2();

            if ( isdefined( var_2 ) )
                var_2 thread remove_target_on_death( self );
        }
    }
}

b17_death( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self;
    var_12 notify( "b17_death_sound" );
    var_12 _meth_8278( "mp_usa_bomber_b17_death_forward", "b17_anim_notetrack" );
    var_12 waittillmatch( "b17_anim_notetrack", "end" );
    playfx( level._effect["b17_death_detonate"], var_12.origin, anglestoforward( var_12.angles ), ( 0, 0, 1 ) );
    b17_turret_cleanup( var_12 );

    if ( isdefined( var_12.players ) )
    {
        foreach ( var_14 in var_12.players )
        {
            if ( isdefined( var_14 ) )
            {
                var_14.didspawninb17 = 1;
                var_14 _meth_84C0( 0 );

                if ( isdefined( var_1 ) && isdefined( var_0 ) )
                    var_14 _meth_8059( var_14.health + 1, var_6, var_1, var_0, var_4, var_5, var_8 );
                else
                    var_14 _meth_8059( var_14.health + 1, var_6, undefined, undefined, var_4, var_5, var_8 );

                if ( isdefined( var_14.bomber_sshud ) )
                    var_14.bomber_sshud destroy();

                foreach ( var_16 in level.players )
                {
                    var_17 = var_16 _meth_85E2();

                    if ( var_16.team == game["defenders"] && isdefined( var_17 ) )
                        var_17 remove_target_on_death( var_14 );
                }
            }
        }
    }

    foreach ( var_21 in var_12 _meth_843A() )
    {
        if ( isdefined( var_21._id_8F4E ) && var_21._id_8F4E == "sndentity" )
        {
            var_21 _meth_863F();
            continue;
        }

        if ( isdefined( var_21.classname ) && var_21.classname == "script_brushmodel" )
            var_21 delete();
    }

    var_12 delete();
    level.b17_array = common_scripts\utility::_id_0FA0( level.b17_array );
    level notify( "bomber_destroyed" );

    if ( isdefined( level.num_bombers ) )
        level.num_bombers--;

    if ( level.b17_array.size <= 0 )
    {
        if ( issubstr( maps\mp\_utility::_id_4571(), "_wb_" ) )
            level thread maps\mp\gametypes\_gamelogic::_id_3E1A();
        else
            level notify( "bomber_objective_complete" );

        level._id_17EF = 1;
    }
}

bomber_is_alive()
{
    var_0 = self;

    if ( var_0.health > 1 )
        return 1;

    return 0;
}

b17_on_health_update_func()
{
    var_0 = self;

    if ( isdefined( var_0.players ) )
    {
        foreach ( var_2 in var_0.players )
        {
            if ( isdefined( var_2 ) )
            {
                var_3 = var_0.health / var_0.maxhealth;
                var_2 _meth_82FF( "ui_raid_vehicle_health_percent", var_3 );
            }
        }
    }

    var_0 vehicle_scripts\_usa_bomber_b17_mp::b17_check_health_and_remove_fx();
}

b17_get_health_regen_multiplier()
{
    var_0 = self;

    if ( common_scripts\utility::_id_562E( var_0.repairscorestreakenabled ) )
        return 15.0;

    return 1;
}

b17_damage_callback( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self;

    if ( !var_12 bomber_is_alive() )
        return;

    if ( isdefined( var_1.team ) && var_12.team == var_1.team )
        return;

    if ( var_4 == "MOD_CRUSH" )
        return;

    var_13 = "standard";
    var_12.health = var_12.health - var_2;
    var_12 b17_on_health_update_func();
    var_12 notify( "health_update" );

    if ( 1 && var_12.health > 1 )
        var_12 thread common_health_regen( 2, 0.25, 0.1, ::b17_on_health_update_func, ::b17_get_health_regen_multiplier, 1 );

    var_1 _id_04C7::_id_A102( var_13 );
    _id_0503::bomber_healthbar_update( var_1, var_12 );
    var_12 notify( "damage", var_2, var_1, var_7, var_6, var_4 );
    var_14 = undefined;

    if ( isplayer( var_1 ) || isbot( var_14 ) )
        var_14 = var_1 maps\mp\_utility::_id_4704();

    if ( var_12.health <= 1 )
    {
        foreach ( var_16 in var_12.players )
            common_award_pending_assists( var_14, var_16 );

        if ( isdefined( level._id_7919 ) )
            thread [[ level._id_7919 ]]( "fighter_deathmatch", "death" );

        var_12.health = 1;
        var_12 thread b17_death( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
    }
    else
    {
        level notify( "bomber_damage" );

        if ( isdefined( var_14 ) )
            common_update_pending_assists( var_14, var_2, gettime() );
    }
}

b17_is_dead()
{
    return self.health <= 1;
}

b17_damage_setup()
{
    var_0 = self;
    var_0 _meth_849F( 1 );
    var_0.damagecallback = ::b17_damage_callback;
    var_0 _meth_82C3( 1 );
    var_0.team = game["attackers"];
    var_0.maxhealth = getdvarint( "b17_maxhealth" );
    var_0.health = var_0.maxhealth;
}

delete_plane( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        level.pp_array = common_scripts\utility::_id_0F93( level.pp_array, var_0 );
        var_0 notify( "health_update" );
        var_0 vehicle_scripts\_fighter_mp::destroyturrets();
        var_0 delete();
    }
}

bomber_watch_for_player_switch()
{
    self notify( "end_bomber_switch_team_watcher" );
    self endon( "end_bomber_switch_team_watcher" );
    var_0 = self;
    var_1 = var_0 common_scripts\utility::_id_A716( "joined_team", "joined_spectators", "disconnect" );

    foreach ( var_3 in level.players )
    {
        var_4 = var_3 _meth_85E2();

        if ( var_3.team == game["defenders"] && isdefined( var_4 ) )
            var_4 remove_target_on_death( var_0 );
    }
}

p47_watch_for_player_switch( var_0 )
{
    self notify( "end_p47_switch_team_watcher" );
    self endon( "end_p47_switch_team_watcher" );
    var_1 = self;
    var_2 = var_1.team;
    var_3 = var_1 common_scripts\utility::_id_A716( "joined_team", "joined_spectators", "disconnect" );

    if ( isdefined( level.b17_avg_target_ui ) )
        level.b17_avg_target_ui remove_target_on_death( var_1 );

    if ( var_3 == "joined_team" || var_3 == "joined_spectators" )
        var_2 = var_1.team;

    var_4 = game["defenders"];

    if ( var_2 == game["defenders"] )
        var_4 = game["attackers"];

    foreach ( var_6 in level.players )
    {
        var_7 = var_6 _meth_85E2();

        if ( var_6.team == var_4 && isdefined( var_0 ) )
            var_0 remove_target_on_death( var_6 );

        if ( isdefined( var_7 ) )
            var_7 remove_target_on_death( var_1 );
    }

    var_1 clearagenticonsforplayer();

    if ( var_3 != "death" )
        delete_plane( var_0 );

    if ( isdefined( var_1 ) )
        var_1 setclientdvars( "ui_raid_hide_fighter", "1", "ui_raid_hide_scorestreaks", "1" );
}

watch_fighter_collision()
{
    self notify( "watchFighterCollision" );
    self endon( "watchFighterCollision" );
    self.occupied_player endon( "death" );
    self.occupied_player endon( "disconnect" );

    for (;;)
    {
        self waittill( "veh_collision", var_0, var_1, var_2, var_3 );

        if ( isdefined( var_2 ) )
        {
            if ( var_2 _meth_8564() == "plane" )
                var_2 _meth_8059( getdvarint( "p47_maxhealth" ) + 1, var_3, self );

            self _meth_8059( getdvarint( "p47_maxhealth" ) + 1, var_3, var_2 );
        }

        waitframe();
    }
}

b17initturrets()
{
    var_0 = common_scripts\utility::_id_46B7( "b17_parent", "targetname" );
    var_1 = [];
    var_1["turret_top"] = [ 360, 360, 45, 10, "usa_bomber_b17_ballturret_raid" ];
    var_1["turret_bottom"] = [ 360, 360, 10, 45, "usa_bomber_b17_ballturret_raid" ];
    var_1["turret_rear"] = [ 75, 75, 45, 45, "usa_bomber_b17_ballturret_raid" ];
    var_1["turret_front"] = [ 75, 75, 45, 45, "usa_bomber_b17_ballturret_raid" ];

    foreach ( var_3 in var_0 )
    {
        var_4 = getentarray( var_3.target, "targetname" );
        var_5 = common_scripts\utility::_id_46B7( var_3.target, "targetname" );
        var_3.turretarray = [];
        var_3.numoccupied = 0;

        foreach ( var_7 in var_4 )
        {
            if ( isdefined( var_7._id_0165 ) && var_7._id_0165 == "b17_turret_use" )
            {
                var_3.usetrigger = var_7;
                var_3.usetrigger _meth_80CE( "Press and hold to enter turrets" );
            }

            if ( isdefined( var_7._id_0165 ) && var_7._id_0165 == "b17_turret" )
            {
                var_3.turretarray[var_7._id_81E1] = spawnstruct();
                var_3.turretarray[var_7._id_81E1]._id_378F = var_7;
                var_3.turretarray[var_7._id_81E1]._id_69A5 = 0;
            }
        }

        foreach ( var_10 in var_5 )
        {
            if ( isdefined( var_10._id_0165 ) && issubstr( var_10._id_0165, "turret" ) )
            {
                var_11 = b17spawnturret( "turretweapon_plane_gunner_turret_mp_raids", var_1[var_10._id_0165][4], var_10.origin, var_10.angles, var_1[var_10._id_0165] );
                var_3.turretarray[var_10._id_81E1] = spawnstruct();
                var_3.turretarray[var_10._id_81E1]._id_378F = var_11;
                var_3.turretarray[var_10._id_81E1]._id_69A5 = 0;
            }
        }

        var_3 thread b17watchturretuse();
    }
}

b17watchturretuse()
{
    for (;;)
    {
        self.usetrigger waittill( "trigger", var_0 );
        var_1 = self.turretarray[0];
        var_0 set_turret_user_nameplate( var_1 );
        var_1 _meth_8093( var_0 );
        var_0.currentturretindex = 0;
        var_0 common_scripts\utility::_id_0601();
        var_0 thread b17watchturretswitch( self.turretarray );
    }
}

b17_compare_func( var_0, var_1 )
{
    return var_0.numoccupied < var_1.numoccupied;
}

b17_getoccupantsbitfield( var_0 )
{
    var_1 = 0;
    var_2 = 2;

    foreach ( var_4 in var_0.players )
    {
        if ( isdefined( var_4 ) )
        {
            var_5 = 1;

            if ( var_4 == self )
                var_5 = 2;

            var_1 = var_1 | var_5 << var_4.currentturretindex * var_2;
        }
    }

    return var_1;
}

b17_updateclientturretoccupants( var_0 )
{
    foreach ( var_2 in var_0.players )
    {
        if ( isdefined( var_2 ) )
        {

        }
    }
}

b17playermountunoccupiedturret()
{
    var_0 = [];
    var_0 = maps\mp\_utility::array_combine_no_dupes( var_0, level.b17_array );
    var_1 = -1;
    var_2 = undefined;
    var_0 = common_scripts\utility::_id_0FA5( var_0, ::b17_compare_func );

    foreach ( var_4 in var_0 )
    {
        for ( var_5 = 0; var_5 < var_4.turretarray.size; var_5++ )
        {
            if ( isdefined( var_4.turretarray[var_5]._id_378F ) && var_4.turretarray[var_5]._id_69A5 == 0 )
            {
                var_1 = var_5;
                var_2 = var_4;
                break;
            }
        }

        if ( isdefined( var_2 ) && var_4 bomber_is_alive() )
            break;
    }

    self _meth_8077( var_2, var_2.turretarray[var_1].turret_info[5], 1, var_2.turretarray[var_1].turret_info[1], var_2.turretarray[var_1].turret_info[0], var_2.turretarray[var_1].turret_info[2], var_2.turretarray[var_1].turret_info[3] );
    var_2.numoccupied = var_2.numoccupied + 1;
    set_turret_user_nameplate( var_2.turretarray[var_1]._id_378F );
    var_2.turretarray[var_1]._id_378F _meth_8093( self );
    self.currentturretindex = var_1;
    self.b17 = var_2;
    self.b17.turretarray[self.currentturretindex]._id_69A5 = 1;

    if ( !isdefined( var_2.players ) )
        var_2.players = [];

    var_2.players[self getentitynumber()] = self;
    b17_updateclientturretoccupants( var_2 );
    common_scripts\utility::_id_0601();
    thread _id_A893( var_2 );

    if ( 0 )
        thread b17watchturretswitch( var_2.turretarray );
    else if ( 1 )
        thread b17watchturretswitchtoggle( var_2.turretarray );
    else
        thread b17watchturretswitchdirect( var_2.turretarray );
}

_id_A893( var_0 )
{
    var_0 endon( "death" );
    common_scripts\utility::_id_A732( "death", "disconnect" );
    thread remove_client_bomber_fx( var_0 );
    var_0.turretarray[self.currentturretindex]._id_69A5 = 0;
    var_0.turretarray[self.currentturretindex]._id_378F clear_turret_user_nameplate();
    var_0.players = common_scripts\utility::_id_0F93( var_0.players, self );
    var_0.numoccupied = var_0.numoccupied - 1;
}

b17spawnturret( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_016( "misc_turret", var_2, var_0, 0 );
    var_5 setmodel( var_1 );
    var_5 _meth_85A9( 0, 0 );

    if ( isdefined( var_3 ) )
        var_5.angles = var_3;

    var_5.team = game["attackers"];
    var_5.health = 99999;
    var_5.maxhealth = 1000;
    var_5._id_006A = 0;
    var_5._id_94B9 = 0;
    var_5._id_94BB = 0.0;
    var_5 _meth_82C3( 0 );
    var_5 _meth_82C4( 0 );
    var_5 _meth_806C( "sentry_manual" );
    var_5 _meth_8151( var_4[0] );
    var_5 _meth_8150( var_4[1] );
    var_5 _meth_8152( var_4[2] );
    var_5 _meth_8153( var_4[3] );
    var_5 _meth_80FB( 0 );
    var_5._id_7C29 = 0;
    return var_5;
}

bot_planeshootthink( var_0 )
{
    var_1 = self;
    var_2 = 0.15;
    var_3 = int( var_2 * 20 );
    var_4 = 2;
    var_5 = 1.5;
    var_6 = 0;

    for (;;)
    {
        wait( var_2 );

        if ( !var_1 _meth_8648() )
            continue;

        foreach ( var_8 in level.players )
        {
            if ( var_8.team != var_1.team )
            {
                var_1 _meth_8379( var_8, var_8.origin );

                if ( isdefined( var_8.occupied_plane ) )
                    var_1 _meth_8379( var_8.occupied_plane, var_8.occupied_plane.origin );

                if ( isdefined( var_8.b17 ) )
                    var_1 _meth_8379( var_8.b17, var_8.b17.origin );
            }
        }

        var_10 = var_1._id_0088;

        if ( !isdefined( var_10 ) )
            continue;

        if ( distancesquared( var_10.origin, var_0.origin ) > 256000000 )
            continue;

        var_11 = vectornormalize( var_10.origin - var_0.origin );
        var_12 = vectortoangles( var_11 );
        var_13 = var_0.angles;
        var_14 = _func_0DD( var_12[1] - var_13[1] );
        var_15 = _func_0DD( var_12[0] - var_13[0] );

        if ( _func_0AE( var_14 ) < 30 && _func_0AE( var_15 ) < 30 )
            var_1 _meth_8380( "attack", 1 );

        var_6 = var_6 + var_2;

        if ( var_6 >= var_4 )
        {
            var_6 = 0;
            wait( var_5 );
        }
    }
}

bot_planeflythink( var_0 )
{
    var_1 = self;
    var_1 notify( "bot_fly_think" );
    var_1 endon( "death" );
    var_1 endon( "disconnect" );
    var_1 endon( "bot_fly_think" );
    var_0 endon( "death" );
    var_1 childthread bot_planeshootthink( var_0 );
    var_2 = 0.25;

    for (;;)
    {
        wait( var_2 );
        var_3 = undefined;
        var_4 = var_1._id_0088;
        var_5 = level._id_5FEB;

        if ( isdefined( var_4 ) )
        {
            var_3 = var_4.origin;
            var_6 = undefined;

            if ( 0 )
                var_6 = 1024000000;
            else
                var_6 = 484000000;

            if ( isdefined( var_5 ) && distancesquared( var_4.origin, var_5 ) >= var_6 )
                var_3 = var_5;
        }
        else
            var_3 = var_5;

        if ( !isdefined( var_3 ) )
            continue;

        var_7 = vectornormalize( var_3 - var_0.origin );
        var_8 = 9437184;

        if ( _func_1EF( var_1 ) && isdefined( var_4 ) )
            var_8 = 0;

        if ( var_8 > 0 && distancesquared( var_0.origin, var_3 ) < var_8 )
            var_7 = var_7 * -1;

        var_9 = vectortoangles( var_7 );
        var_10 = var_9[1];
        var_11 = var_9[0];

        if ( common_scripts\utility::_id_562E( var_1.informationtransition ) && isdefined( level.defender_spawn_angles ) && isdefined( level.attacker_spawn_angles ) )
        {
            if ( var_1.team == game["defenders"] )
            {
                var_10 = level.defender_spawn_angles[1];
                var_11 = level.defender_spawn_angles[0];
            }
            else
            {
                var_10 = level.attacker_spawn_angles[1];
                var_11 = level.attacker_spawn_angles[0];
            }
        }

        var_1 _meth_8355( var_10, var_2, 1, 1, 1, var_11 );
    }
}

get_anglesdiff( var_0, var_1 )
{
    var_2 = _func_0DD( var_0[0] - var_1[0] );
    var_3 = _func_0DD( var_0[1] - var_1[1] );
    return [ var_2, var_3 ];
}

bot_turretswitchthink()
{
    var_0 = self;
    var_1 = self.b17;
    var_2 = 1;
    var_3 = int( var_2 * 20 );
    var_4 = var_1.turretarray[0]._id_378F;
    var_5 = var_1.turretarray[1]._id_378F;
    var_6 = undefined;
    var_7 = undefined;

    if ( 0 )
    {
        var_6 = var_1.turretarray[2]._id_378F;
        var_7 = var_1.turretarray[3]._id_378F;
    }

    if ( 0 )
    {

    }

    var_8 = 30;
    var_9 = 15;
    var_10 = undefined;

    for (;;)
    {
        var_11 = var_0._id_0088;

        if ( !isdefined( var_11 ) )
        {
            wait( var_2 );
            continue;
        }

        if ( isdefined( var_10 ) )
        {
            if ( !isdefined( self.currentturret ) || self.currentturret != var_10 )
            {
                if ( 1 )
                    self notify( "toggle_bomber_turret" );
                else if ( var_10 == var_4 )
                    self notify( "cycle_turret_top" );
                else if ( var_10 == var_5 )
                    self notify( "cycle_turret_belly" );
                else if ( var_10 == var_6 )
                    self notify( "cycle_turret_left" );
                else if ( var_10 == var_7 )
                    self notify( "cycle_turret_right" );
            }
        }

        wait( var_2 );
        var_11 = var_0._id_0088;

        if ( !isdefined( var_11 ) )
            continue;

        var_10 = undefined;

        if ( 0 )
        {
            var_12 = vectornormalize( var_11.origin - var_6.origin );
            var_13 = vectortoangles( var_12 );
            var_14 = get_anglesdiff( var_13, var_6.angles );

            if ( _func_0AE( var_14[1] ) < var_8 )
            {
                var_10 = var_6;
                continue;
            }

            var_15 = vectornormalize( var_11.origin - var_7.origin );
            var_16 = vectortoangles( var_15 );
            var_17 = get_anglesdiff( var_16, var_7.angles );

            if ( _func_0AE( var_17[1] ) < var_8 )
            {
                var_10 = var_7;
                continue;
            }
        }

        var_18 = vectornormalize( var_11.origin - var_4.origin );
        var_19 = vectortoangles( var_18 );
        var_20 = get_anglesdiff( var_19, var_4.angles );

        if ( var_20[0] < var_9 )
        {
            var_10 = var_4;
            continue;
        }

        var_10 = var_5;
    }
}

agent_spawn( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = self;

    if ( !isdefined( var_0 ) )
        var_0 = ( 0, 0, 0 );

    if ( !isdefined( var_1 ) )
        var_1 = ( 0, 0, 0 );

    if ( !common_scripts\utility::_id_562E( var_7._id_565F ) )
    {
        var_7 _meth_838F( var_0, var_1 );
        var_7 _meth_83D6( 0 );
    }

    if ( isdefined( var_2 ) )
        maps\mp\agents\_agent_utility::_id_83FE( var_2.team, var_2 );

    var_7.maxhealth = 100;
    var_7.health = var_7.maxhealth;
    var_7.name = "Agent";
    var_7._id_565F = 1;
    var_7._id_4B60 = 0;
    var_7 thread agent_think();
}

agent_think()
{
    var_0 = self;
    thread player_spawn_helper( var_0 );
}

agent_damage( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    _id_0A40( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
}

_id_0A40( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    maps\mp\agents\_agents::_id_0A40( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

    if ( self.health <= 0 )
        agent_killed( var_0, var_1, var_2, var_4, var_5, var_7, var_8, var_9 );
}

agent_killed( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_npc_kill", var_1, var_4, self, var_3, var_0 );

    if ( isdefined( level._id_6A75 ) )
        [[ level._id_6A75 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

    if ( self._id_565F )
    {
        self._id_4B60 = 1;
        var_9 = self _meth_85E2();

        if ( isdefined( var_9 ) )
            self _meth_80F4();
    }
}

bot_spawnagents()
{
    var_0 = "bomberEscortFighterAgents";
    level._id_0A41[var_0] = [];
    level._id_0A41[var_0]["spawn"] = ::agent_spawn;
    level._id_0A41[var_0]["think"] = ::agent_think;
    level._id_0A41[var_0]["on_killed"] = ::agent_killed;
    level._id_0A41[var_0]["on_damaged"] = ::agent_damage;
    level._id_0A41[var_0]["on_damaged_finished"] = ::_id_0A40;
    var_1 = ( 0, 0, 0 );
    var_2 = ( 0, 0, 0 );
    var_3 = game["attackers"];

    if ( !isdefined( level.bomberescortfighteragents ) )
        level.bomberescortfighteragents = [];

    var_4 = 3;

    foreach ( var_6 in level.bomberescortfighteragents )
    {
        if ( var_6._id_565F && var_6._id_4B60 )
        {
            var_6 thread agent_spawn();
            var_4--;
        }
    }

    for ( var_8 = 0; var_8 < var_4; var_8++ )
        level.bomberescortfighteragents[level.bomberescortfighteragents.size] = [[ level._id_0A4D ]]( var_0, var_3, undefined, var_1, var_2, self, 0, 0, "recruit" );
}

b17watchturretswitch( var_0 )
{
    self endon( "death" );
    self _meth_82E1( "cycle_turret_clockwise", "+actionslot 2" );
    self _meth_82E1( "cycle_turret_counter", "+actionslot 1" );

    for (;;)
    {
        var_1 = common_scripts\utility::_id_A715( "cycle_turret_clockwise", "cycle_turret_counter" );
        thread b17switchturret( var_0, var_1 );
        waitframe();
    }
}

b17watchturretswitchdirect( var_0 )
{
    self endon( "death" );

    if ( isbot( self ) )
        childthread bot_turretswitchthink();
    else if ( isplayer( self ) )
    {
        self _meth_82E1( "cycle_turret_top", "+actionslot 1" );
        self _meth_82E1( "cycle_turret_belly", "+actionslot 2" );
        self _meth_82E1( "cycle_turret_left", "+actionslot 3" );
        self _meth_82E1( "cycle_turret_right", "+actionslot 4" );
    }

    for (;;)
    {
        var_1 = common_scripts\utility::_id_A715( "cycle_turret_top", "cycle_turret_belly", "cycle_turret_left", "cycle_turret_right" );
        thread b17switchturretdirect( var_0, var_1 );
        waitframe();
    }
}

b17watchturretswitchtoggle( var_0 )
{
    self endon( "death" );

    if ( isbot( self ) )
        childthread bot_turretswitchthink();
    else if ( isplayer( self ) )
        self _meth_82E1( "toggle_bomber_turret", "+weapnext" );

    for (;;)
    {
        self waittill( "toggle_bomber_turret" );
        thread b17switchturrettoggle( var_0 );
        waitframe();
    }
}

turret_switch_fade()
{
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0 setshader( "black", 640, 480 );
    var_0.alpha = 0;
    var_0 fadeovertime( 0.25 );
    var_0.alpha = 1;
    common_scripts\utility::_id_A71B( 0.25, "death" );
    self notify( "turret_switch" );
    var_1 = var_0.alpha * 0.25;
    var_0 fadeovertime( var_1 );
    var_0.alpha = 0;
    wait( var_1 );
    var_0 destroy();
}

switch_to_turret( var_0, var_1 )
{
    self.b17 endon( "death" );
    var_0[self.currentturretindex]._id_69A5 = 0;
    self.currentturretindex = var_1;
    self.currentturret = var_0[self.currentturretindex];
    b17_updateclientturretoccupants( self.b17 );
    thread turret_switch_fade();
    self waittill( "turret_switch" );
    common_scripts\utility::_id_0615();
    self _meth_85E9();
    common_scripts\utility::_id_0601();
    self _meth_8077( self.b17, var_0[self.currentturretindex].turret_info[5], 1, var_0[self.currentturretindex].turret_info[1], var_0[self.currentturretindex].turret_info[0], var_0[self.currentturretindex].turret_info[2], var_0[self.currentturretindex].turret_info[3] );
    set_turret_user_nameplate( var_0[self.currentturretindex]._id_378F );
    var_0[self.currentturretindex]._id_378F _meth_8093( self );
    var_0[self.currentturretindex]._id_69A5 = 1;
    waitframe();
}

b17switchturret( var_0, var_1 )
{
    self endon( "death" );
    var_2 = 0;
    var_3 = self.currentturretindex;

    for (;;)
    {
        if ( var_2 >= var_0.size )
            return;

        if ( var_3 != self.currentturretindex && var_0[var_3]._id_69A5 == 0 )
            break;
        else if ( var_1 == "cycle_turret_clockwise" )
        {
            var_3++;

            if ( var_3 >= var_0.size )
                var_3 = 0;
        }
        else
        {
            var_3--;

            if ( var_3 < 0 )
                var_3 = var_0.size - 1;
        }

        var_2++;
    }

    if ( var_3 != self.currentturretindex )
        switch_to_turret( var_0, var_3 );
}

b17switchturretdirect( var_0, var_1 )
{
    self endon( "death" );
    var_2 = self.currentturretindex;

    if ( var_1 == "cycle_turret_top" )
        var_2 = 0;
    else if ( var_1 == "cycle_turret_belly" )
        var_2 = 1;
    else if ( var_1 == "cycle_turret_left" )
        var_2 = 2;
    else if ( var_1 == "cycle_turret_right" )
        var_2 = 3;

    if ( var_0[var_2]._id_69A5 )
        return;

    if ( var_2 != self.currentturretindex )
        switch_to_turret( var_0, var_2 );
}

b17switchturrettoggle( var_0 )
{
    self endon( "death" );
    var_1 = self.currentturretindex;

    if ( var_1 == 0 )
        var_1 = 1;
    else
        var_1 = 0;

    if ( var_0[var_1]._id_69A5 )
        return;

    if ( var_1 != self.currentturretindex )
        switch_to_turret( var_0, var_1 );
}

clear_turret_user_nameplate()
{
    self _meth_8384( undefined );
}

set_turret_user_nameplate( var_0 )
{
    var_1 = self _meth_85E3();

    if ( isdefined( var_1 ) )
        var_1 clear_turret_user_nameplate();

    var_0 _meth_8384( self );
}
