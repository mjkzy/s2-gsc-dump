// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_raid_aachen_precache::main();
    maps\createart\mp_raid_aachen_art::main();
    maps\mp\mp_raid_aachen_fx::main();
    _id_02F2::_id_524C();
    _id_0483::main();
    maps\mp\mp_raid_aachen_lighting::main();
    maps\mp\mp_raid_aachen_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_raid_aachen" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_raid_aachen_osp";
    level._id_6C5E = "mp_raid_aachen_osp";
    level._id_3445 = "mp_raid_aachen_drone";
    level._id_343A = "mp_raid_aachen_drone";
    level._id_A853 = "mp_raid_aachen_warbird";
    level._id_A852 = "mp_raid_aachen_warbird";
    level._id_75EE = 8.0;
    level.overridemaxagents = getdvarint( "scr_default_maxagents" );
    level.botsdestructionobjectivedefenseradius = 1400;
    level._id_0A16 = 0;
    _id_0503::initscriptedtanktargeting();
    level.tanktargethitfunc = ::_id_97DE;
    _id_04FA::_id_52FD( 3 );
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
    level._id_696E = [ "tram_fill", "hostage_a", "hostage_b", "objective_radio", "tank_escort", "end" ];
    level._id_696F = [ "tram_fill", "objective_radio", "tank_escort", "end" ];
    thread maps\mp\mp_raid_aachen_vo::_id_5366();
    thread _id_7FC0();
    thread maps\mp\mp_raid_aachen_vo::_id_7FDF();
    thread _id_7FCF();
    thread _id_7F7D();
    thread _id_7F89();
    thread _id_7FCD();
    thread _id_7FB5();
    thread _id_7FDB();
}

introvignette_avatarfuncforteam( var_0, var_1, var_2 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_2, var_3 );

        if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0[var_0] ) )
            continue;

        thread maps\mp\mp_raid_aachen_aud::footstepnotetrack( var_3 );
    }
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_aachen_allies_start_player01", "mp_raids_aachen_allies_start_player02", "mp_raids_aachen_allies_start_player03", "mp_raids_aachen_allies_start_player04", "mp_raids_aachen_allies_start_player05", "mp_raids_aachen_allies_start_player06" ];
    var_1 = [ "mp_raids_aachen_allies_start_cam01", "mp_raids_aachen_allies_start_cam02", "mp_raids_aachen_allies_start_cam03", "mp_raids_aachen_allies_start_cam04", "mp_raids_aachen_allies_start_cam05", "mp_raids_aachen_allies_start_cam06", "mp_raids_aachen_allies_start_cam07", "mp_raids_aachen_allies_start_cam08" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA, ::_id_0BFB, ::_id_0BFC, ::_id_0BFD, ::_id_0BFE, ::alliesintrocam08func ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_allies_start", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"]._id_13B7 = ::_id_54D2;
    level._id_54D0["allies"]._id_6F27 = 1;
}

_id_54D7()
{
    var_0 = "vignette_notify";
    _id_0505::_id_09AE( "mp40_mp", 1 );
    var_1 = level._id_54D0["allies"].origin;
    var_2 = level._id_54D0["allies"].angles;
    var_3 = spawn( "script_model", var_1 );
    var_3 setmodel( "vehicle_usa_tank_sherman_75mm_no_turret_dozer" );
    var_3._id_56E8 = 1;
    _id_0502::_id_09FF( var_3 );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), var_3, "tag_wheel_back_left" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), var_3, "tag_wheel_back_right" );
    var_3 _meth_8495( "mp_raids_aachen_allies_start_sherman", var_1, var_2 );
    var_3 thread vfx_tank_tread_notetracks( var_0 );
    var_3 thread _id_0502::_id_8C21( game["attackers"] );
    maps\mp\_utility::_id_2CED( 1.92, ::_id_08B5, "105" );
    thread introvignette_allies_sound( var_3 );
    var_4 = spawn( "script_model", var_1 );
    var_4 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_4 linktosynchronizedparent( var_3, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_4 thread _id_0502::_id_8C21( game["attackers"] );
    var_5 = spawn( "script_model", var_1 );
    var_5 setmodel( "mp_ger_war_train_cars" );
    var_5 _meth_8495( "mp_raids_aachen_allies_start_trainsingle_01", var_1, var_2 );
    var_6 = spawn( "script_model", var_1 );
    var_6 setmodel( "mp_raid_aachen_ally_intro_wall" );
    var_6 _meth_8495( "mp_raids_aachen_allies_start_wall", var_1, var_2 );
    var_7 = spawn( "script_model", var_1 );
    var_7 setmodel( "mp_raid_aachen_wall_murals" );
    var_7 _meth_8495( "mp_raids_aachen_allies_start_posters", var_1, var_2 );
    var_8 = spawn( "script_model", var_1 );
    var_8 setmodel( "genericprop_x5" );
    var_8 _meth_8495( "mp_raids_aachen_allies_start_props", var_1, var_2 );
    var_9 = [ "ach_wood_beam_dmg_05_dust", "cob_pg_concrete_rubble_chunk_09_dust" ];
    var_10 = [ "j_prop_1", "j_prop_2" ];
    var_11 = [];

    for ( var_12 = 0; var_12 < var_9.size; var_12++ )
    {
        var_13 = spawn( "script_model", var_1 );
        var_13 setmodel( var_9[var_12] );
        var_13 linktosynchronizedparent( var_8, var_10[var_12], ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_11[var_11.size] = var_13;
    }

    var_14 = [ "mp_raids_aachen_allies_start_fighter_01", "mp_raids_aachen_allies_start_fighter_02" ];
    var_15 = [];
    var_16 = 0;

    foreach ( var_18 in var_14 )
    {
        var_19 = spawn( "script_model", var_1 );

        if ( var_16 % 2 == 0 )
            var_19 setmodel( "mp_raid_aachen_hostage_f_01" );
        else
            var_19 setmodel( "mp_raid_aachen_hostage_m_01" );

        var_16++;
        var_19 _meth_8495( var_18, var_1, var_2 );
        var_15[var_15.size] = var_19;
    }

    var_21 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
    var_21 _meth_8055( var_15[0], "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_21 thread _id_0502::_id_2FA6();
    level._id_0BFF = spawnstruct();
    level._id_0BFF._id_9600 = var_3;
    level._id_0BFF._id_97F3 = var_4;
    level._id_0BFF.train = var_5;
    level._id_0BFF.wall = var_6;
    level._id_0BFF.poster = var_7;
    level._id_0BFF._id_778D = var_8;
    level._id_0BFF._id_778F = var_11;
    level._id_0BFF.captives = var_15;
    level._id_0BFF.captiveweapon = var_21;
    _id_08B5( 25 );
}

_id_54D2( var_0, var_1 )
{
    thread introvignette_avatarfuncforteam( "allies", var_0, var_1 );
}

vfx_tank_tread_notetracks( var_0 )
{
    wait 5;
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_allies_intro_dust_front" ), self, "TAG_GUY1" );
    self waittillmatch( var_0, "tankstop" );
    _func_148( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_left" );
    _func_148( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_right" );
    _func_148( common_scripts\utility::_id_44F5( "raid_aachen_allies_intro_dust_front" ), self, "TAG_GUY1" );
    self waittillmatch( var_0, "tankgo" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_left" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_right" );
}

introvignette_allies_sound( var_0 )
{
    wait 7.9;
    _id_04F3::_id_79CB( "allies_intro_distant_train", ( -10150, -8829, 1103 ) );
    wait 2;
    _id_04F3::_id_79CB( "allies_intro_amb_plane_by", ( -5394, -5676, 1412 ) );
}

_id_54D3()
{
    level notify( "allies_intro_cleanup" );
    var_0 = level._id_0BFF._id_9600;
    var_1 = level._id_0BFF._id_97F3;
    var_2 = level._id_0BFF.train;
    var_3 = level._id_0BFF.wall;
    var_4 = level._id_0BFF.poster;
    var_5 = level._id_0BFF._id_778D;
    var_6 = level._id_0BFF._id_778F;
    var_7 = level._id_0BFF.captives;
    var_8 = level._id_0BFF.captiveweapon;
    level._id_0BFF = undefined;
    _id_0505::_id_7CDC( "mp40_mp" );
    _id_0502::_id_7D03( var_0, 0.5 );
    var_1 delete();
    var_0 delete();
    var_2 delete();
    var_3 delete();
    var_4 delete();
    var_8 delete();
    common_scripts\utility::_id_0F71( var_6, ::delete );
    common_scripts\utility::_id_0F71( var_7, ::delete );
    var_5 delete();
}

_id_0BF8( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3.0, 190, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 1 );
}

_id_0BF9( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.0, 160, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 2 );
}

_id_0BFA( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.5, 180, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 3 );
}

_id_0BFB( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 1000, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 4 );
    wait 1;
    _id_04F3::_id_79CB( "allies_intro_walla_ally_1", ( -5312, -6888, 555 ) );
}

_id_0BFC( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.5, 46, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 5 );
    _id_04F3::_id_79CB( "allies_intro_close_footsteps", ( -5126, -6732, 476 ) );
    _id_04F3::_id_79CB( "allies_intro_walla_ally_f_1", ( -4948, -6589, 555 ) );
    wait 0.6;
    _id_04F3::_id_79CB( "allies_intro_walla_ally_2", ( -4992, -7027, 555 ) );
}

_id_0BFD( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6.0, 35, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 6 );
}

_id_0BFE( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 4.0, 133, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 7 );
}

alliesintrocam08func( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.9, 209, 10, 10, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 0.5, 2350, 10, 10, 2.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignettealliesplayercameramix( 8 );
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_aachen_axis_start_player01", "mp_raids_aachen_axis_start_player02", "mp_raids_aachen_axis_start_player03", "mp_raids_aachen_axis_start_player04", "mp_raids_aachen_axis_start_player05", "mp_raids_aachen_axis_start_player06" ];
    var_1 = [ "mp_raids_aachen_axis_start_cam01", "mp_raids_aachen_axis_start_cam02", "mp_raids_aachen_axis_start_cam03", "mp_raids_aachen_axis_start_cam04", "mp_raids_aachen_axis_start_cam05", "mp_raids_aachen_axis_start_cam06" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482, ::_id_1483, ::axisintrocam06func ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_start", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_13B7 = ::_id_54D8;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
    level._id_54D0["axis"].basecostume = [ 2, 1, 2, 2, 2, 0 ];
    level._id_54D0["axis"].forceavatars = [ 1, 0, 0, 1, 0, 0 ];
}

_id_54E1()
{
    var_0 = "vignette_notify";
    var_1 = level._id_54D0["axis"].origin;
    var_2 = level._id_54D0["axis"].angles;
    var_3 = [];
    var_4 = [ "mp_raids_aachen_axis_start_pow01", "mp_raids_aachen_axis_start_pow02", "mp_raids_aachen_axis_start_pow03", "mp_raids_aachen_axis_start_pow04", "mp_raids_aachen_axis_start_pow05", "mp_raids_aachen_axis_start_pow06" ];
    var_5 = 0;

    foreach ( var_7 in var_4 )
    {
        var_8 = spawn( "script_model", var_1 );

        if ( var_5 % 2 == 0 )
            var_8 setmodel( "mp_raid_aachen_hostage_m_01" );
        else
            var_8 setmodel( "mp_raid_aachen_hostage_f_01" );

        if ( var_7 == "mp_raids_aachen_axis_start_pow01" )
            var_8 thread vfx_axis_intro_notetrack( var_0 );

        var_8 _meth_8495( var_7, var_1, var_2, var_0 );
        var_3[var_3.size] = var_8;
    }

    var_10 = spawn( "script_model", var_1 );
    var_10 setmodel( "mp_raid_aachen_security_door" );
    var_10 _meth_8495( "mp_raids_aachen_axis_start_door01", var_1, var_2, var_0 );
    var_11 = spawn( "script_model", var_1 );
    var_11 setmodel( "mp_raid_aachen_security_door" );
    var_11 _meth_8495( "mp_raids_aachen_axis_start_door02", var_1, var_2, var_0 );
    var_12 = spawn( "script_model", var_1 );
    var_12 setmodel( "npc_gen_tarp_rope" );
    var_12 _meth_8495( "mp_raids_aachen_axis_start_rope", var_1, var_2, var_0 );
    var_13 = [];
    var_13[0] = var_10;
    var_13[1] = var_11;
    var_13[2] = var_12;
    var_14 = spawn( "script_model", var_1 );
    var_14 setmodel( "genericprop_x5" );
    var_14 _meth_8495( "mp_raids_aachen_axis_start_props", var_1, var_2 );
    var_15 = [ "tag_origin", "tag_origin", "hur_furniture_chair_02", "hur_furniture_chair_02", "hur_furniture_chair_02" ];
    var_16 = [ "j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4", "j_prop_5" ];
    var_17 = [];

    for ( var_18 = 0; var_18 < var_15.size; var_18++ )
    {
        var_19 = spawn( "script_model", var_1 );
        var_19 setmodel( var_15[var_18] );
        var_19 _meth_8055( var_14, var_16[var_18], ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_17[var_17.size] = var_19;
    }

    introvignette_showdoors( 0 );
    level notify( "axis_vingnette_start" );
    level._id_1484 = spawnstruct();
    level._id_1484.captives = var_3;
    level._id_1484._id_778D = var_14;
    level._id_1484._id_778F = var_17;
    level._id_1484.animateddoors = var_13;
    _id_08B5( 25 );
}

_id_54D8( var_0, var_1 )
{
    thread introvignette_avatarfuncforteam( "axis", var_0, var_1 );
}

_id_54D9()
{
    var_0 = level._id_1484.captives;
    var_1 = level._id_1484._id_778D;
    var_2 = level._id_1484._id_778F;
    var_3 = level._id_1484.animateddoors;
    level._id_1484 = undefined;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    var_1 delete();
    introvignette_showdoors( 1 );
    level notify( "axis_vingnette_end" );
}

introvignette_showdoors( var_0 )
{
    var_1 = [];
    var_2 = getentarray( "visuals", "script_noteworthy" );

    foreach ( var_4 in var_2 )
    {
        if ( var_4.classname == "script_model" && issubstr( var_4.model, "door" ) )
            var_1[var_1.size] = var_4;
    }

    if ( var_0 )
        common_scripts\utility::_id_0FB2( var_1, _id_0502::_id_79C6 );
    else
        common_scripts\utility::_id_0FB2( var_1, _id_0502::_id_7997 );
}

vfx_axis_intro_notetrack( var_0 )
{
    self waittillmatch( var_0, "hit" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_axis_intro_blood_impact" ), self, "j_head" );
}

_id_147F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 7.0, 20, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignetteaxisplayercameramix( 1 );
}

_id_1480( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 6.0, 100, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignetteaxisplayercameramix( 2 );
}

_id_1481( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3.0, 115, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignetteaxisplayercameramix( 3 );
}

_id_1482( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.0, 185, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignetteaxisplayercameramix( 4 );
}

_id_1483( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.1, 260, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::introvignetteaxisplayercameramix( 5 );
}

axisintrocam06func( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 890, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

midpointvingnette_bombingrun()
{
    var_0 = "vignette_notify";
    var_1 = common_scripts\utility::_id_46B5( "anim_loc_bomb_drop", "targetname" );
    wait 5;
    var_2 = spawn( "script_model", var_1.origin );
    var_2 setmodel( "ger_bomber_stuka" );
    var_2 _meth_8495( "mp_raids_aachen_obj03_bomber_start", var_1.origin, var_1.angles, var_0 );

    foreach ( var_4 in level.players )
        var_4 _id_04F3::_id_79F6( var_2 );

    maps\mp\_utility::_id_2CED( 5.333, _id_04F3::_id_79CC, "stuka_flyby", var_2 );
    maps\mp\_utility::_id_2CED( 6.5, ::_id_08B5, "220" );
    var_2 waittillmatch( var_0, "end" );

    foreach ( var_4 in level.players )
        var_4 _id_04F3::_id_79F7( var_2, 0.5 );

    var_2 delete();
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_aachen_allieswin_cam01", "mp_raids_aachen_allieswin_cam02", "mp_raids_aachen_allieswin_cam03", "mp_raids_aachen_allieswin_cam04", "mp_raids_aachen_allieswin_camhold" ];
    var_1 = [ ::_id_0C08, ::_id_0C09, ::_id_0C0A, ::_id_0C0B, undefined ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_allies_win", "targetname" );
    level._id_6C86["allies"]._id_8097 = 7.0;
    level._id_6C86["allies"]._id_1F03 = var_0;
    level._id_6C86["allies"]._id_1F05 = var_1;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
}

_id_6C8D()
{
    deactivateraidexploder( 25, 1 );
    var_0 = "vignette_notify";
    var_1 = level._id_6C86["allies"].origin;
    var_2 = level._id_6C86["allies"].angles;
    var_3 = spawn( "script_model", var_1 );
    var_3 setmodel( "vehicle_usa_tank_sherman_75mm_no_turret_dozer" );
    var_3._id_56E8 = 1;
    _id_0502::_id_09FF( var_3 );
    var_3 _meth_8495( "mp_raids_aachen_allieswin_tank01", var_1, var_2, var_0 );
    var_4 = spawn( "script_model", var_1 );
    var_4 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_4 linktosynchronizedparent( var_3, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_5 = spawn( "script_model", var_1 );
    var_5 setmodel( "mp_ger_war_train_cars" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_allies_outro_trainsmoke" ), var_5, "engine_TAG_BODY" );
    var_5 _meth_8495( "mp_raids_aachen_allieswin_trainsingle_01", var_1, var_2 );
    var_3 thread vfx_allies_outro_notetrack( var_0, var_5 );
    var_6 = spawn( "script_model", var_1 );
    var_6 setmodel( "genericprop_x5" );
    var_6 _meth_8495( "mp_raids_aachen_allieswin_props", var_1, var_2 );
    var_7 = [ "mp_raid_aachen__plattformwagen_base_01_static_des_dust", "cob_roof_dmg_section_rafters_03" ];
    var_8 = [ "j_prop_1", "j_prop_2" ];
    var_9 = [];

    for ( var_10 = 0; var_10 < var_7.size; var_10++ )
    {
        var_11 = spawn( "script_model", var_1 );
        var_11 setmodel( var_7[var_10] );
        var_11 _meth_8055( var_6, var_8[var_10], ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_9[var_9.size] = var_11;
    }

    var_12 = [];
    var_13 = [];

    for ( var_10 = 0; var_10 < 6; var_10++ )
    {
        var_12[var_10] = [ 2, 1, 2, 2, 2, 0 ];
        var_13[var_10] = [ 2, 1, 2, 2, 2, 0 ];
    }

    var_14 = [ "mp_raids_aachen_allieswin_player01", "mp_raids_aachen_allieswin_player02", "mp_raids_aachen_allieswin_player03" ];
    var_15 = [];

    for ( var_10 = 0; var_10 < 3; var_10++ )
    {
        var_16 = spawn( "script_model", var_1 );
        var_16 _meth_84C7( var_13[var_10], "allies" );
        var_16 _meth_8495( var_14[var_10], var_1, var_2 );
        var_15[var_10] = var_16;
    }

    outrovignette_hidetrain();
    level.alliesoutroobjects = spawnstruct();
    level.alliesoutroobjects._id_9600 = var_3;
    level.alliesoutroobjects._id_97F3 = var_4;
    level.alliesoutroobjects.train = var_5;
    level.alliesoutroobjects._id_778D = var_6;
    level.alliesoutroobjects._id_778F = var_9;
    level.alliesoutroobjects._id_0BEB = var_15;
}

vfx_allies_outro_notetrack( var_0, var_1 )
{
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_left" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_tank_tread_dirt" ), self, "tag_wheel_back_right" );
    self waittillmatch( var_0, "ledge" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_allies_outro_tankdust" ), self, "TAG_GUY1" );
    self waittillmatch( var_0, "hit" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_allies_outro_sparks" ), self, "TAG_GUY0" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_allies_outro_tanksteam" ), var_1, "engine_TAG_GUY1" );
}

_id_6C8B()
{
    var_0 = level.alliesoutroobjects._id_9600;
    var_1 = level.alliesoutroobjects._id_97F3;
    var_2 = level.alliesoutroobjects.train;
    var_3 = level.alliesoutroobjects._id_778D;
    var_4 = level.alliesoutroobjects._id_778F;
    var_5 = level.alliesoutroobjects._id_0BEB;
    level.alliesoutroobjects = undefined;
    _id_0502::_id_7D03( var_0, 0.5 );
    var_1 delete();
    var_0 delete();
    var_2 delete();
    common_scripts\utility::_id_0F71( var_4, ::delete );
    common_scripts\utility::_id_0F71( var_5, ::delete );
    var_3 delete();
}

_id_0C08( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.0, 1000, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignettealliesplayercameramix( 1 );
}

_id_0C09( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.7, 300, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignettealliesplayercameramix( 2 );
}

_id_0C0A( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.0, 340, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignettealliesplayercameramix( 3 );
}

_id_0C0B( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2.0, 340, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignettealliesplayercameramix( 4 );
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_aachen_axiswin_cam01", "mp_raids_aachen_axiswin_cam02", "mp_raids_aachen_axiswin_cam03", "mp_raids_aachen_axiswin_cam04", "mp_raids_aachen_axiswin_camhold" ];
    var_1 = [ ::_id_1489, ::_id_148A, ::_id_148B, ::axisoutrocam04func, undefined ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_win", "targetname" );
    level._id_6C86["axis"]._id_8097 = 7.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
}

_id_6C94()
{
    deactivateraidexploder( 25, 1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignetteaxisexplos();
    var_0 = level._id_6C86["axis"].origin;
    var_1 = level._id_6C86["axis"].angles;
    var_2 = "vignette_notify";
    var_3 = [ "mp_raids_aachen_axiswin_player01", "mp_raids_aachen_axiswin_player02", "mp_raids_aachen_axiswin_player03", "mp_raids_aachen_axiswin_player04", "mp_raids_aachen_axiswin_player05", "mp_raids_aachen_axiswin_player06" ];
    var_4 = [];

    for ( var_5 = 0; var_5 < 6; var_5++ )
        var_4[var_5] = [ 2, 1, 2, 2, 2, 0 ];

    var_6 = _id_0502::_id_4627( game["defenders"] );
    var_6 = common_scripts\utility::array_randomize( var_6 );

    for ( var_5 = 0; var_5 < var_6.size; var_5++ )
        var_4[var_5] = var_6[var_5]._id_267E;

    var_7 = [];
    var_8 = [];

    for ( var_5 = 0; var_5 < 6; var_5++ )
    {
        var_9 = spawn( "script_model", var_0 );
        var_9 _meth_84C7( var_4[var_5], "axis" );

        if ( var_5 < var_6.size )
        {
            var_10 = var_6[var_5] _id_0505::_id_470D( "m1garand_mp" );

            if ( var_10 != "none" )
            {
                var_11 = "weapon_" + var_10;
                var_12 = spawn( var_11, ( 0, 0, 0 ), 1 );
                var_12 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                var_8[var_8.size] = var_12;
            }
        }
        else
        {
            var_12 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
            var_12 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_8[var_8.size] = var_12;
        }

        var_9 _meth_8495( var_3[var_5], var_0, var_1 );
        var_7[var_5] = var_9;
    }

    var_13 = spawn( "script_model", var_0 );
    var_13 setmodel( "mp_ger_war_train_cars" );
    var_13 _meth_8495( "mp_raids_aachen_axiswin_trainsingle_01", var_0, var_1 );
    maps\mp\_utility::_id_2CED( 3.3, ::_id_08B5, "211" );
    var_14 = [ "mp_raids_aachen_axiswin_bomber01", "mp_raids_aachen_axiswin_bomber02", "mp_raids_aachen_axiswin_bomber03" ];
    var_15 = [];

    foreach ( var_17 in var_14 )
    {
        var_18 = spawn( "script_model", var_0 );
        var_18 setmodel( "ger_bomber_stuka" );

        if ( var_17 == "mp_raids_aachen_axiswin_bomber01" )
            var_18 thread vfx_axis_outro_notetrack( var_2 );
        else
            maps\mp\_utility::_id_2CED( _func_0A5( 0.2, 0.4 ), _id_04F3::_id_79CC, "stuka_flyby", var_18 );

        var_18 _meth_8495( var_17, var_0, var_1, var_2 );
        var_15[var_15.size] = var_18;
    }

    outrovignette_hidetrain();
    level._id_148C = spawnstruct();
    level._id_148C.train = var_13;
    level._id_148C._id_18E9 = var_15;
    level._id_148C._id_148D = var_7;
    level._id_148C._id_148F = var_8;
}

vfx_axis_outro_notetrack( var_0 )
{
    self waittillmatch( var_0, "bomb" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_axis_outro_bomb_drop" ), self, "TAG_ORIGIN" );
    wait 0.2;
    _id_08B5( 201 );
    self waittillmatch( var_0, "bomb" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_axis_outro_bomb_drop" ), self, "TAG_ORIGIN" );
    wait 0.2;
    _id_08B5( 202 );
    self waittillmatch( var_0, "bomb" );
    _func_147( common_scripts\utility::_id_44F5( "raid_aachen_axis_outro_bomb_drop" ), self, "TAG_ORIGIN" );
    wait 0.2;
    _id_08B5( 203 );
    wait 3;
    _id_08B5( 210 );
}

_id_6C92()
{
    var_0 = level._id_148C.train;
    var_1 = level._id_148C._id_18E9;
    var_2 = level._id_148C._id_148D;
    var_3 = level._id_148C._id_148F;
    level._id_148C = undefined;
    var_0 delete();
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
}

outrovignette_hidetrain()
{
    var_0 = getentarray( "train", "script_noteworthy" );
    common_scripts\utility::_id_0FB2( var_0, _id_0502::_id_7997 );
}

_id_1489( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 250, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignetteaxisplayercameramix( 1 );
}

_id_148A( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.65, 91, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignetteaxisplayercameramix( 2 );
}

_id_148B( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3.0, 300, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignetteaxisplayercameramix( 3 );
}

axisoutrocam04func( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 2000, 10, 10, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    thread maps\mp\mp_raid_aachen_aud::outrovignetteaxisplayercameramix( 4 );
}

_id_7F7D()
{

}

_id_7FCF()
{
    _func_2E9( "A", "A", "A" );
    thread movespawnsforpartialcompletion();
    level waittill( "runObjectiveTramMoveComplete" );
    level thread _id_0502::_id_90A7( "C", "B", 20, "C", "C" );
    level waittill( "runRadioObjectiveComplete" );
    level thread _id_0502::_id_90A7( "G", "X", 20, "G", "G" );
    level waittill( "tank_checkpoint_1" );
    level thread _id_0502::_id_90A7( "H", undefined, 5, "H", "H" );
    level waittill( "tank_checkpoint_2" );
    level thread _id_0502::_id_90A7( "I", undefined, 5, "I", "I" );
}

movespawnsforpartialcompletion()
{
    level endon( "runObjectiveTramMoveComplete" );
    var_0 = "hostage_a_complete";
    var_1 = "hostage_b_complete";
    var_2 = level common_scripts\utility::_id_A716( var_0, var_1 );

    if ( var_2 == var_0 )
        _id_0502::_id_90A4( "Z", undefined );
    else
        _id_0502::_id_90A4( "Y", undefined );

    _id_0502::_id_90A4( undefined, "W" );
}

getaachenrespawndelay()
{
    if ( self.team == game["attackers"] )
        var_0 = _id_0501::_id_4648( "raid_attackersRespawn" );
    else
    {
        var_0 = _id_0501::_id_4648( "raid_defendersRespawn" );

        if ( common_scripts\utility::_id_562E( level._id_79C2._id_6980 ) )
            var_0 = 0;
    }

    switch ( level._id_7DB3 )
    {
        case 0:
            return 0;
        case 1:
            return var_0;
        case 2:
            return _id_7A19( var_0 );
    }
}

_id_7A19( var_0 )
{
    var_0 = var_0 * 1000;
    var_1 = gettime();
    var_2 = _id_0502::_id_7978();
    var_3 = var_0 * int( var_2 / var_0 );
    var_0 = ( var_0 - ( var_1 - var_3 ) ) / 1000;
    return var_0;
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
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_20C5( "ObjectiveA" );
    level waittill( "runObjectiveTramMoveComplete" );
    _id_20C5( "ObjectiveB" );
    level waittill( "runRadioObjectiveComplete" );
    _id_20C5( "ObjectiveC" );
    level waittill( "tank_checkpoint_1" );
    _id_20C5( "ObjectiveC1" );
    level waittill( "tank_checkpoint_2" );
    _id_20C5( "ObjectiveC2" );
}

_id_92BB()
{
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_863D( "axis_B", "active", 5 );
    _id_04F4::_id_863D( "axis_C", "active", 5 );
    _id_04F4::_id_863D( "axis_C1", "active", 5 );
    _id_04F4::_id_863D( "axis_C2", "active", 5 );
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
}

_id_92BC()
{
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
    _id_04F4::_id_863D( "axis_A", "inactive", 5 );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
}

_id_92BD()
{
    level thread _id_04F4::_id_9C77( "allies_C", 20 );
    _id_04F4::_id_863D( "axis_B", "inactive", 5 );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C", "axis_C" ] );
}

_id_92BE()
{
    level thread _id_04F4::_id_9C77( "allies_C1", 20 );
    _id_04F4::_id_863D( "axis_C", "inactive", 5 );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C1", "axis_C1" ] );
}

_id_92BF()
{
    level thread _id_04F4::_id_9C77( "allies_C2", 20 );
    _id_04F4::_id_863D( "axis_C1", "inactive", 5 );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C2", "axis_C2" ] );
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
}

_id_08B5( var_0 )
{
    common_scripts\_exploder::exploder( var_0 );
    level._id_7961[level._id_7961.size] = var_0;
}

deactivateraidexploder( var_0, var_1 )
{
    common_scripts\_exploder::_id_2A6D( var_0, undefined, var_1 );
}

_id_7FC0()
{
    level endon( "game_ended" );
    _func_1DF( "usa_tank_sherman_mp" );
    waittillframeend;
    var_0 = common_scripts\utility::_id_46B5( "tank_escort", "targetname" );
    level._id_9600 = var_0._id_A2C8;
    runtrammoveobjective();
    _id_0502::_id_7B35();
    level _id_04FF::tanknotify( "tank_move_to_destruction" );
    rundestroyradioobjective();
    _id_0502::_id_7B35();
    thread watchobj3tankwallbust();
    wait 0.5;
    runescortobjective();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

runtrammoveobjective()
{
    level notify( "runObjectiveTramMove" );
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    _id_04FF::_id_6972( "tram_fill" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "hostage_objectiveTime" ), 1 );
    _id_04FF::_id_6982( "tram_fill" );
    level thread _id_0500::_id_1E85( game["defenders"], 16, "tram_fill" );
    level notify( "runObjectiveTramMoveComplete" );
}

_id_97DE( var_0 )
{
    vfxbarrierexplosion();
    var_1 = _func_18E( "tram_bust_wall", "targetname" );

    if ( isdefined( var_1 ) )
        var_1 _id_0502::_id_7997();
}

vfxbarrierexplosion()
{
    var_0 = ( -4406, -1570, 386 );
    _id_04F3::_id_79CB( "aac_barrier_hit", var_0 );
    _id_08B5( 210 );
}

rundestroyradioobjective()
{
    level notify( "run_objective_radio" );
    var_0 = "objective_radio";
    _id_04FF::_id_6972( var_0 );
    _id_0502::_id_697F( var_0 );
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    _id_0502::_id_86DE( _id_0501::_id_4647( "destroy_objectiveTime" ), 2 );
    level thread destroyobjectivetankmovement();
    _id_04FF::_id_6982( var_0 );
    level thread _id_0500::_id_1E85( game["defenders"], 13, var_0 );
    level notify( "runRadioObjectiveComplete" );
    level _id_04FF::tanknotify( "destruction_03" );
}

destroyobjectivetankmovement()
{
    level endon( "runRadioObjectiveComplete" );
    var_0 = 0.33;
    var_1 = 0.66;
    waitframe();
    var_2 = common_scripts\utility::_id_46B5( "objective_radio", "targetname" );
    var_3 = var_2._id_6896;
    var_4 = 0;

    for (;;)
    {
        var_5 = var_2 common_scripts\utility::_id_A715( "prop_destroyed", "objectiveComplete" );

        if ( var_5 == "objectiveComplete" )
        {
            if ( var_4 < var_0 )
                level _id_04FF::tanknotify( "destruction_01" );

            if ( var_4 < var_1 )
                level _id_04FF::tanknotify( "destruction_02" );

            return;
        }

        var_6 = var_3 - var_2._id_6896;
        var_7 = var_6 / var_3;

        if ( var_4 < var_0 && var_7 >= var_0 )
        {
            level _id_04FF::tanknotify( "destruction_01" );
            _id_0506::_id_A618( "destroy_tankprogress1" );
        }

        if ( var_4 < var_1 && var_7 >= var_1 )
        {
            level _id_04FF::tanknotify( "destruction_02" );
            _id_0506::_id_A618( "destroy_tankprogress2" );
            level._id_9600.dontteleport = 1;
        }

        var_4 = var_7;
    }
}

watchobj3tankwallbust()
{
    var_0 = _func_1DB( level._id_9600.target, "targetname" );
    var_0 thread tankpath();
    var_1 = getentarray( "obj3_tank_bust_wall", "targetname" );
    var_2 = 0;

    if ( !var_2 )
        level common_scripts\utility::_id_A70A( "obj3_tank_bust_wall", "escortVehicleTeleportToObjectiveStart" );

    level thread midpointvingnette_bombingrun();
    var_6 = spawn( "script_model", var_1[3].origin );
    var_6 setmodel( "mp_raid_aachen_arch_fx_01_anim" );
    var_6 _meth_8278( "mp_raids_aachen_arch_destruction", "breakObject" );
    _id_08B5( 150 );

    foreach ( var_4 in var_1 )
        var_4 _id_0502::_id_7997();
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

tankpath()
{
    var_0 = self;

    for ( var_1 = 1; isdefined( var_0 ); var_0 = _func_1DB( var_0.target, "targetname" ) )
    {
        var_0 thread tanknode( var_1 );

        if ( !isdefined( var_0.target ) )
            break;

        var_1 = 0;
    }
}

tanknode( var_0 )
{
    if ( isdefined( self._id_0165 ) )
    {
        if ( !var_0 )
            self waittill( "trigger", var_1 );

        level notify( self._id_0165 );
    }
}

runescortobjective()
{
    level notify( "runEscortObjective" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_04FF::_id_6972( "tank_escort" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "escort_objectiveTime" ), 3 );
    _id_04FF::_id_6982( "tank_escort" );
    level notify( "runEscortObjectiveComplete" );
}

gatherscorestreatknodes()
{
    level.ambienatscorestreaknodes = [];
    level.ambienatscorestreaknodes["tram_fill"] = [];
    level.ambienatscorestreaknodes["objective_radio"] = [];
    level.ambienatscorestreaknodes["tank_escort"] = [];
    var_0 = common_scripts\utility::_id_46B7( "ambientScorestreakNode", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2._id_0165 ) || !isdefined( var_2._id_8260 ) )
            continue;

        if ( !isdefined( var_2.angles ) )
            var_2.angles = ( 0, 90, 0 );

        var_3 = strtok( var_2._id_0165, "|" );
        var_4 = var_2._id_8260;

        foreach ( var_6 in var_3 )
        {
            if ( !isdefined( isdefined( level.ambienatscorestreaknodes[var_4] ) ) )
                level.ambienatscorestreaknodes[var_4] = [];

            if ( !isdefined( level.ambienatscorestreaknodes[var_4][var_6] ) )
                level.ambienatscorestreaknodes[var_4][var_6] = [];

            level.ambienatscorestreaknodes[var_4][var_6][level.ambienatscorestreaknodes[var_4][var_6].size] = var_2;
        }
    }
}

_id_7FCD()
{
    level endon( "game_ended" );
    gatherscorestreatknodes();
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
            var_15 = level._id_79AE._id_08DB[0]._id_695A;
            var_16 = undefined;
            var_17 = ( 0, 0, 0 );
            var_18 = [];

            if ( isdefined( level.ambienatscorestreaknodes[var_15] ) && isdefined( level.ambienatscorestreaknodes[var_15][var_9._id_7B79] ) )
            {
                var_19 = common_scripts\utility::random( level.ambienatscorestreaknodes[var_15][var_9._id_7B79] ).angles;
                var_20 = spawnstruct();
                var_20._id_61BC = var_19[1] - 15;
                var_20._id_6076 = var_19[1] + 15;
                var_21 = spawnstruct();
                var_21._id_61BC = var_20._id_61BC + 180;
                var_21._id_6076 = var_20._id_6076 + 180;
                var_16 = [ var_20, var_21 ];
                var_17 = var_19;

                if ( var_7 == "axis" )
                    var_17 = var_17 + ( 0, 180, 0 );

                for ( var_22 = 0; var_22 < var_9._id_689D; var_22++ )
                    var_18[var_18.size] = common_scripts\utility::random( level.ambienatscorestreaknodes[var_15][var_9._id_7B79] );
            }
            else
            {
                var_17 = ( 0, _func_0A5( -60, 60 ), 0 );

                if ( var_7 == "axis" )
                    var_17 = var_17 + ( 0, 180, 0 );

                var_18 = _id_0500::_id_4678( var_9._id_689D, var_9._id_7B79, var_7, var_17, var_16 );
            }

            _id_0500::_id_1E8A( var_9._id_7B79, var_7, var_18 );
            var_1 = 14;

            switch ( level._id_79AE._id_08DB[0]._id_695A )
            {
                case "tram_fill":
                    var_1 = var_1 + ( 6 + _func_0A3( 8 ) );
                    break;
                case "objective_radio":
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

    if ( var_0 == "tram_fill" )
    {
        var_1 = 0.8;
        var_2 = 0.6;
        var_3 = 0.4;
    }
    else if ( var_0 == "objective_radio" )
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
