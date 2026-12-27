// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_02F0::_id_7FE7();
    level thread _id_04F3::_id_533A();
    _id_51D8();
    _id_02F2::_id_524C();
    _id_5C22();
    thread _id_5C18();
    _id_7BD2();
    _id_02F0::_id_8014( "sndentity" );
}

_id_51D8()
{

}

_id_5C22()
{
    thread _id_18F5( "breach_01" );
    thread _id_18F5( "breach_02" );
    thread bell_emitter();
    thread bell_2_emitter();
    thread _id_35E1();
    thread mp_radio_static_01();
    thread mp_radio_static_02();
    thread mp_radio_static_03();
    thread mp_radio_static_04();
    thread mp_radio_static_05();
    thread mp_radio_static_06();
    thread mp_metal_rattle_01();
    thread mp_metal_rattle_02();
    thread mp_steam_01();
    thread mp_steam_02();
    thread mp_steam_03();
    thread mp_steam_04();
    thread mp_phone_01();
    thread mp_phone_02();
    thread mp_phone_03();
    thread mp_phone_04();
    thread mp_phone_05();
    thread mp_phone_06();
    thread mp_phone_07();
    thread mp_phone_08();
    thread mp_phone_09();
    thread mp_phone_10();
    thread mp_phone_11();
    thread mp_phone_12();
    thread mp_phone_13();
    thread mp_phone_14();
    thread mp_phone_15();
    thread mp_phone_16();
}

_id_5C18()
{
    wait 0.5;
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 6695, -2600, 1039 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 6696, -2063, 1039 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 6693, -1744, 1039 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 8130, -3131, 1200 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 7805, -3395, 1178 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 8580, -1221, 1203 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 8600, -1215, 1203 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 11418, -3437, 1048 ) );
    _id_0380::_id_6842( "emt_dlc4_clock", undefined, ( 11416, -3454, 1048 ) );
    _id_0380::_id_6842( "emt_dlc4_clock_grandfather", undefined, ( 8264, -2991, 1028 ) );
    _id_0380::_id_6842( "emt_dlc4_electricglobe", undefined, ( 8878, -821, 1211 ) );
    _id_0380::_id_6842( "emt_dlc4_sparks", undefined, ( 8883, -782, 1286 ) );
    _id_0380::_id_6842( "emt_dlc4_electric_drone", undefined, ( 9679, -3404, 1013 ) );
    _id_0380::_id_6842( "emt_dlc4_electric_drone", undefined, ( 9748, -4523, 1013 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 5873, -2302, 1050 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 7954, -3323, 1047 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 7387, -2157, 1042 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 9071, -1797, 1094 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 8910, -1630, 1094 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 8572, -1535, 1177 ) );
    _id_0380::_id_6842( "emt_dlc4_panel_hum", undefined, ( 8781, -1627, 1177 ) );
}

mp_radio_static_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 4766, -3548, 1138 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_radio_static_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 7434, -2480, 1042 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_radio_static_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 8172, -3063, 1011 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_radio_static_04()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 7916, -3350, 1145 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_radio_static_05()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 8486, -1286, 1204 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_radio_static_06()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_radio_static", undefined, ( 7824, -3393, 1146 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_metal_stress_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_metal_stress", undefined, ( 4731, -2440, 1255 ) );
        wait( _func_0A4( 7, 11 ) );
    }
}

mp_metal_rattle_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_metal_rattle", undefined, ( 12801, -3738, 1188 ) );
        wait( _func_0A4( 2, 3 ) );
    }
}

mp_metal_rattle_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_metal_rattle", undefined, ( 11272, -6123, 1221 ) );
        wait( _func_0A4( 2, 3 ) );
    }
}

mp_steam_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_gas_release", undefined, ( 8946, -1403, 1075 ) );
        wait( _func_0A4( 3, 5 ) );
    }
}

mp_steam_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_gas_release", undefined, ( 8996, -1333, 1084 ) );
        wait( _func_0A4( 3, 5 ) );
    }
}

mp_steam_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_gas_release", undefined, ( 9106, -1378, 1097 ) );
        wait( _func_0A4( 3, 5 ) );
    }
}

mp_steam_04()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_gas_release", undefined, ( 8807, -1244, 1113 ) );
        wait( _func_0A4( 3, 5 ) );
    }
}

mp_phone_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 6699, -1945, 1018 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 6699, -2611, 1018 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 7437, -2476, 1025 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_04()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 8664, -1659, 1177 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_05()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 8725, -1544, 1177 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_06()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 9433, -1165, 1177 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_07()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 9550, -1541, 1086 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_08()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 9485, -2239, 1100 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_09()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 8902, -1773, 1092 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_10()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 9580, -1657, 1092 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_11()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 9877, -2696, 1027 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_12()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 8767, -2970, 1018 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_13()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 8848, -3574, 1018 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_14()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 10035, -2750, 1028 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_15()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 11413, -3505, 1028 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

mp_phone_16()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_dlc4_phone", undefined, ( 10255, -4509, 1028 ) );
        wait( _func_0A4( 8, 13 ) );
    }
}

_id_7BD2()
{
    _id_0378::_id_8DC7( "aud_intro_start_sfx", ::intro_start_sfx );
    _id_0378::_id_8DC7( "aud_intro_allies_mixing", ::intro_allies_mixing );
    _id_0378::_id_8DC7( "aud_intro_axis_mixing", ::intro_axis_mixing );
    _id_0378::_id_8DC7( "aud_allies_victory_sfx", ::allies_victory_sfx );
    _id_0378::_id_8DC7( "aud_axis_victory_sfx", ::axis_victory_sfx );
    _id_0378::_id_8DC7( "aud_tank_push_truck", ::tank_push_truck );
    _id_0378::_id_8DC7( "aud_tank_break_crate", ::tank_break_crate );
    _id_0378::_id_8DC7( "aud_tank_fires_at_bell", ::tank_fires_at_bell );
    _id_0378::_id_8DC7( "aud_bell_impact", ::tank_bell_impact );
}

intro_start_sfx()
{
    var_0 = 27;

    foreach ( var_2 in level.players )
    {
        var_2 thread _id_02F2::_id_8A9D( "mp_war_intro_master", 0.1, 1.0 );
        var_2 thread intro_mix_clear( var_0 );
    }

    thread play_allies_intro_sfx();
    thread play_axis_intro_sfx();
}

play_allies_intro_sfx()
{
    _id_0380::_id_2888( "mp_dlc4_allies_intro_tank_arrive", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_tank_depart", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_tank_shot", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_tank_impact", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_tank_impact_low", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_fs_00", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_fly_00", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_fs_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_fly_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_intro_bdy_fall", undefined );
}

play_axis_intro_sfx()
{
    _id_0380::_id_2888( "mp_dlc4_axis_intro_cart_push", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_chest_open", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_bomb_shake", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_alarm", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_flybys", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_fs_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_fly_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_grp_fs_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_grp_fly_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_fs_02", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_intro_fly_02", undefined );
}

intro_mix_clear( var_0 )
{
    wait( var_0 );
    _id_02F2::_id_8A9F( "mp_war_intro_master", 5.0 );
}

intro_spectator_mixing()
{
    _id_02F2::_id_8A9F( "mp_war_intro_allies_vignette", 1.0 );
    _id_02F2::_id_8A9F( "mp_war_intro_axis_vignette", 1.0 );
}

intro_allies_mixing()
{
    var_0 = self;
    var_1 = 1.0;
    var_2 = 6.0;
    var_3 = 0.707945;
    var_4 = 1.0 - var_3;
    var_5 = 30.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {
        var_7 = level._id_54D0["allies"].starttime;
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_allies_vignette", 0.1, 1.0 );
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

        var_0 _id_02F2::_id_8A9F( "mp_war_intro_allies_vignette", var_6 );
    }
}

intro_axis_mixing()
{
    var_0 = self;
    var_1 = 1.0;
    var_2 = 6.0;
    var_3 = 0.707945;
    var_4 = 1.0 - var_3;
    var_5 = 30.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["axis"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {
        var_7 = level._id_54D0["axis"].starttime;
        var_0 _id_02F2::_id_8A9D( "mp_war_intro_axis_vignette", 0.1, 1.0 );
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

        var_0 _id_02F2::_id_8A9F( "mp_war_intro_axis_vignette", var_6 );
    }
}

allies_victory_sfx()
{
    thread outro_vignette_submix();
    _id_0380::_id_2888( "mp_dlc4_allies_victory_tank_arrive", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_victory_tank_shot", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_victory_tank_impact", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_outro_fs_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_allies_outro_fly_01", undefined );
}

axis_victory_sfx()
{
    thread outro_vignette_submix();
    _id_0380::_id_2888( "mp_dlc4_axis_outro_fs_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_outro_fly_01", undefined );
    _id_0380::_id_2888( "mp_dlc4_axis_outro_bdy_drag", undefined );
    level notify( "aud_stop_bell_2_loop" );
}

outro_vignette_submix()
{
    foreach ( var_1 in level.players )
        var_1 _id_02F2::_id_8A9D( "mp_war_outro_vignette" );
}

_id_18F5( var_0 )
{
    var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );

    if ( !isdefined( var_1 ) )
        return;

    level endon( "breach_done" );

    for (;;)
    {
        var_1 waittill( "bomb_planted" );
        _id_04F3::raidmusiconteam( "attackers", "objective_bomb_planted", "objective_bomb_defused" );
        var_1 waittill( "bomb_defused" );
        _id_04F3::raidmusiconteam( "defenders", "objective_bomb_planted", "objective_bomb_defused" );
    }
}

bell_emitter()
{
    var_0 = _id_0380::_id_6842( "bell_emitter_lp", undefined, ( 12807, -3749, 1232 ) );
    level waittill( "aud_stop_bell_loop" );
    _id_0380::_id_6850( var_0, 0 );
}

bell_2_emitter()
{
    var_0 = _id_0380::_id_6842( "bell_emitter_lp", undefined, ( 11273, -6149, 1245 ) );
    level waittill( "aud_stop_bell_2_loop" );
    _id_0380::_id_6850( var_0, 4 );
}

tank_push_truck( var_0 )
{
    _id_0380::_id_2889( "tank_hit_truck_main", undefined, var_0.origin );
}

tank_break_crate()
{
    _id_0380::_id_2889( "tank_break_crate", undefined, self.origin );
}

tank_fires_at_bell( var_0 )
{

}

tank_bell_impact( var_0 )
{
    _id_0380::_id_2889( "tank_shoot_bell_impact", undefined, var_0.origin );
    level notify( "aud_stop_bell_loop" );
}
