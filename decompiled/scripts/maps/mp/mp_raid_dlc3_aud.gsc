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

}

_id_5C18()
{
    wait 0.5;
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( -3906, 3150, 424 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( -4009, 3141, 415 ) );
    _id_0380::_id_6842( "fire_metal_med_lp", undefined, ( -3787, 3133, 415 ) );
    _id_0380::_id_6842( "fire_metal_med_lp", undefined, ( -6116, 5037, 443 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( -3773, 5165, 410 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( -3018, 3298, 654 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( -2993, 3383, 576 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( -2747, 3625, 420 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -2072, 3309, 462 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -3588, 5151, 304 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( -707, 2102, 528 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -229, 2602, 467 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( -754, 2333, 384 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( 509, 2962, 513 ) );
    _id_0380::_id_6842( "fire_metal_med_lp", undefined, ( -1547, 2843, 426 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( 1055, 3250, 489 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( 1924, 2823, 495 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( 1939, 3976, 588 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 1828, 3913, 504 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 1424, 4400, 569 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 938, 4757, 590 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 1160, 4566, 554 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( 571, 4032, 666 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -890, 4497, 709 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -737, 2101, 482 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -1205, 4359, 709 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( -3056, 3294, 636 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 3092, 5386, 324 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( 5557, 6672, 373 ) );
    _id_0380::_id_6842( "fire_wolod_mked_lp", undefined, ( 2383, 4926, 361 ) );
    _id_0380::_id_6842( "fire_wolod_sml_lp", undefined, ( 3888, 5600, 326 ) );
    _id_0380::_id_6842( "fire_wolod_lrg_lp", undefined, ( 2705, 4525, 472 ) );
}

_id_7BD2()
{
    _id_0378::_id_8DC7( "aud_train_start_moving", ::train_start_moving );
    _id_0378::_id_8DC7( "aud_sandstorm_start", ::sandstorm_start );
    _id_0378::_id_8DC7( "aud_npc_tank_enter", ::npc_tank_enter );
    _id_0378::_id_8DC7( "aud_bridge_bomb_A_exp", ::bridge_bomb_a_exp );
    _id_0378::_id_8DC7( "aud_bridge_bomb_B_exp", ::bridge_bomb_b_exp );
    _id_0378::_id_8DC7( "aud_bridge_bomb_C_exp", ::bridge_bomb_c_exp );
    _id_0378::_id_8DC7( "aud_bridge_bomb_D_exp", ::bridge_bomb_d_exp );
    _id_0378::_id_8DC7( "aud_intro_start_sfx", ::intro_start_sfx );
    _id_0378::_id_8DC7( "aud_intro_allies_mixing", ::intro_allies_mixing );
    _id_0378::_id_8DC7( "aud_intro_axis_mixing", ::intro_axis_mixing );
    _id_0378::_id_8DC7( "aud_allies_victory_sfx", ::allies_victory_sfx );
    _id_0378::_id_8DC7( "aud_axis_victory_sfx", ::axis_victory_sfx );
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
    wait 0.1;
    _id_0380::_id_6840( "mp_tun_allies_intro_planes", undefined );
    wait 8.404;
    _id_0380::_id_6840( "mp_tun_allies_intro_fs_01", undefined );
    _id_0380::_id_6840( "mp_tun_allies_intro_fly_01", undefined );
    wait 7.227;
    _id_0380::_id_6840( "mp_tun_allies_intro_fs_02", undefined );
    _id_0380::_id_6840( "mp_tun_allies_intro_fly_02", undefined );
}

play_axis_intro_sfx()
{
    wait 2.906;
    _id_0380::_id_6840( "mp_tun_axis_intro_fs_01", undefined );
    _id_0380::_id_6840( "mp_tun_axis_intro_fly_01", undefined );
    _id_0380::_id_6840( "mp_tun_axis_intro_planes", undefined );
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
    _id_0380::_id_6840( "mp_tun_allies_outro_fs_01", undefined );
    _id_0380::_id_6840( "mp_tun_allies_outro_fly_01", undefined );
    _id_0380::_id_6840( "mp_tun_allies_outro_gun_shots", undefined );
    wait 0.285;
    _id_0380::_id_6840( "mp_tun_stun_grenade_exp", undefined );
}

axis_victory_sfx()
{
    thread outro_vignette_submix();
    _id_0380::_id_6840( "mp_tun_axis_outro_fs_01", undefined );
    _id_0380::_id_6840( "mp_tun_axis_outro_fly_01", undefined );
}

outro_vignette_submix()
{
    foreach ( var_1 in level.players )
        var_1 _id_02F2::_id_8A9D( "mp_war_outro_vignette" );
}

npc_tank_enter()
{
    wait 0.4;
    self endon( "death" );
    var_0 = 0;
    var_1 = _id_0380::_id_6844( "tunisia_tank_npc_med_lp", undefined, self, 1, 1 );
    var_2 = _id_0380::_id_6844( "tunisia_tank_npc_idle_lp", undefined, self, 1, 1 );
    var_3 = _id_0380::_id_6844( "tunisia_tank_npc_tread_lp", undefined, self, 1, 1 );
    var_4 = _id_0380::_id_6844( "tunisia_tank_npc_crunch_lp", undefined, self, 1, 1 );

    while ( isdefined( self ) == 1 )
    {
        var_5 = self _meth_8283();

        if ( var_5 == 0 )
        {
            if ( var_0 == 1 )
            {
                var_0 = 0;
                _id_0380::_id_6844( "tunisia_tank_npc_brake", undefined, self, 0, 1 );
                _id_0380::_id_684E( var_1, 0, 0.5 );
                _id_0380::_id_684E( var_3, 0, 0.5 );
                _id_0380::_id_684E( var_4, 0, 0.5 );
                _id_0380::_id_684E( var_2, 1, 0.5 );
            }
        }
        else if ( var_0 == 0 )
        {
            var_0 = 1;
            _id_0380::_id_6844( "tunisia_tank_npc_ramp_up", undefined, self, 0, 1 );
            _id_0380::_id_684E( var_1, 1, 0.5 );
            _id_0380::_id_684E( var_3, 1, 0.5 );
            _id_0380::_id_684E( var_4, 1, 0.5 );
            _id_0380::_id_684E( var_2, 0, 0.5 );
        }

        waitframe();
    }
}

train_start_moving()
{
    var_0 = self;
    var_1 = spawn( "script_origin", var_0.origin );
    wait 0.5;
    _id_0380::_id_6844( "train_whistle", undefined, var_1 );
    wait 3;
    _id_0380::_id_6844( "train_move", undefined, var_1 );
    wait 4;
    var_1 _meth_82B1( ( 246, 1450, 1217 ), 14 );
}

bridge_bomb_a_exp( var_0 )
{
    var_1 = ( -524, 4370, 799 );
    _func_349( "mp_tunisia_bridge_exp_mix" );
    _id_0380::_id_6842( "bridge_a_charge_explode", undefined, var_1 );
    wait( var_0 );
    _func_34A( "mp_tunisia_bridge_exp_mix" );
    _id_0380::_id_6842( "bridge_a_explode_main", undefined, var_1 );
    wait 0.85;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -427, 4200, 630 ) );
    wait 0.15;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -433, 4535, 630 ) );
    wait 0.5;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -427, 4200, 630 ) );
}

bridge_bomb_b_exp( var_0 )
{
    var_1 = ( -366, 3877, 774 );
    _id_0380::_id_6842( "bridge_b_charge_explode", undefined, var_1 );
    wait( var_0 );
    _id_0380::_id_6842( "bridge_b_explode_main", undefined, var_1 );
    wait 0.85;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -426, 4118, 645 ) );
    wait 0.1;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -252, 3694, 576 ) );
}

bridge_bomb_c_exp( var_0 )
{
    var_1 = ( -216, 3372, 683 );
    _id_0380::_id_6842( "bridge_c_charge_explode", undefined, var_1 );
    wait( var_0 );
    _id_0380::_id_6842( "bridge_c_explode_main", undefined, var_1 );
    wait 0.85;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( 51, 3151, 482 ) );
    wait 0.3;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -305, 3573, 578 ) );
    wait 0.3;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -8, 3237, 555 ) );
}

bridge_bomb_d_exp( var_0 )
{
    var_1 = ( -87, 2867, 668 );
    _id_0380::_id_6842( "bridge_d_charge_explode", undefined, var_1 );
    wait( var_0 );
    _id_0380::_id_6842( "bridge_d_explode_main", undefined, var_1 );
    wait 0.6;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -58, 3084, 453 ) );
    wait 1.15;
    _id_0380::_id_6842( "bridge_boulder_impact", undefined, ( -58, 3084, 453 ) );
}

sandstorm_start()
{
    if ( isdefined( level.players ) && level.players.size > 0 )
    {
        foreach ( var_1 in level.players )
            _id_0380::_id_6844( "sandstorm_lp", var_1, var_1, 10 );
    }
}
