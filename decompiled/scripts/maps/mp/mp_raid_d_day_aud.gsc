// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    register_mp_raid_dday_snd_messages();
    level thread _id_04F3::_id_533A();
    level thread init_dday_war_mix();
    level thread _id_18F5();
}

register_mp_raid_dday_snd_messages()
{
    _id_0378::_id_8DC7( "aud_intro_start_sfx", ::intro_start_sfx );
    _id_0378::_id_8DC7( "aud_intro_allies_mixing", ::intro_allies_mixing );
    _id_0378::_id_8DC7( "aud_intro_axis_mixing", ::intro_axis_mixing );
    _id_0378::_id_8DC7( "aud_allies_victory_sfx", ::allies_victory_sfx );
    _id_0378::_id_8DC7( "aud_axis_victory_sfx", ::axis_victory_sfx );
    _id_0378::_id_8DC7( "aud_beach_mortar", ::beach_mortar );
    _id_0378::_id_8DC7( "aud_beach_mortar_explode_npc", ::beach_mortars_explode_npc );
    _id_0378::_id_8DC7( "aud_interlude_artillery", ::interlude_artillery );
    _id_0378::_id_8DC7( "aud_cannon_firing", ::cannon_firing );
    _id_0378::_id_8DC7( "aud_cannon_bombed", ::cannon_bombed );
}

init_dday_war_mix()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread apply_dday_war_mix();
    }
}

apply_dday_war_mix()
{
    self endon( "disconnect" );
    var_0 = self;

    for (;;)
    {
        self waittill( "spawned_player" );
        var_0 _id_02F2::_id_8A9D( "mp_war_dday_init_mix", 0.1, 1.0 );
    }
}

_id_18F5()
{
    var_0 = common_scripts\utility::_id_46B5( "gun_01", "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    level endon( "guns_done" );

    for (;;)
    {
        var_0 waittill( "bomb_planted" );
        _id_04F3::raidmusiconteam( "attackers", "objective_bomb_planted", "objective_bomb_defused" );
        var_0 waittill( "bomb_defused" );
        _id_04F3::raidmusiconteam( "defenders", "objective_bomb_planted", "objective_bomb_defused" );
    }
}

intro_start_sfx()
{
    var_0 = 17;

    foreach ( var_2 in level.players )
    {
        var_2 _id_02F2::_id_8A9D( "mp_war_intro_master", 0.1, 1.0 );
        var_2 thread intro_mix_clear( var_0 );
    }

    _id_0380::_id_6840( "dday_intro_allies_planes", undefined );
    _id_0380::_id_6840( "dday_intro_allies_ocean", undefined );
    _id_0380::_id_6840( "dday_intro_allies_boat", undefined );
    wait 2.67;
    _id_0380::_id_6840( "dday_intro_allies_explosion", undefined );
    wait 11.14;
    _id_0380::_id_6840( "dday_intro_allies_beaching", undefined );
    wait 2.4;
    _id_0380::_id_6840( "dday_intro_allies_ramp", undefined );
    wait 4.22;
    _id_0380::_id_6840( "dday_intro_allies_footsteps", undefined );
    wait 0.98;
    _id_0380::_id_6840( "dday_intro_allies_mg42s", undefined );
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
    var_5 = 20.0;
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

beach_mortar()
{
    var_0 = self;
    wait 1;
    _id_0380::_id_6846( "dday_beach_exp_incoming", undefined, var_0 );
    wait( _func_0A5( 1, 1.3 ) );
    _id_0380::_id_6846( "dday_beach_exp_incoming_close", undefined, var_0 );
    var_0 waittill( "death" );

    if ( isdefined( var_0 ) )
    {
        var_1 = var_0.origin;
        _id_0380::_id_6842( "dday_beach_exp_close", undefined, var_1 );
    }
}

beach_mortars_explode_npc()
{
    var_0 = self.origin;
    _id_0380::_id_6842( "dday_beach_exp_close", undefined, var_0 );
}

interlude_artillery()
{
    var_0 = self;
    wait 1;
    _id_0380::_id_6846( "dday_beach_exp_incoming", undefined, var_0 );
    wait( _func_0A5( 1, 1.3 ) );
    _id_0380::_id_6846( "dday_beach_exp_incoming_close", undefined, var_0 );
    var_0 waittill( "death" );

    if ( isdefined( var_0 ) )
    {
        var_1 = var_0.origin;
        _id_0380::_id_6842( "ks_mstrike_exp", undefined, var_1 );
    }
}

cannon_firing()
{
    var_0 = self;
    _id_0380::_id_6844( "cannon_shot_tail", undefined, var_0 );
}

cannon_bombed( var_0, var_1, var_2 )
{
    var_3 = 1;
    var_4 = 1;
    var_5 = "aud_stop_intact_arty_lps";

    if ( isdefined( var_2 ) && isdefined( var_0 ) && isdefined( var_1 ) )
    {
        if ( var_2 == 1 )
        {
            var_6 = _id_0380::_id_2889( "mp_war_dday_arty_light_smolder_lp", undefined, var_1, var_3 );
            _id_0380::_id_05F2( var_6, var_4, var_5 );
        }

        if ( var_2 == 2 )
        {
            var_7 = _id_0380::_id_2889( "mp_war_dday_arty_thermite_lp", undefined, var_1, var_3 );
            _id_0380::_id_05F2( var_7, var_4, var_5 );
        }

        if ( var_2 == 3 )
        {
            var_8 = _id_0380::_id_2889( "mp_war_dday_arty_final_metal", undefined, var_0 );
            var_9 = _id_0380::_id_2889( "mp_war_dday_arty_final_smolder_lp", undefined, var_1, var_3 );
            level notify( var_5 );
        }
    }
}

allies_victory_sfx()
{
    _id_0380::_id_6840( "dday_allies_victory_amb_front", undefined );
    _id_0380::_id_6840( "dday_allies_victory_amb_rear", undefined );
    _id_0380::_id_6840( "dday_allies_victory_bodyfalls", undefined );
    _id_0380::_id_6840( "dday_allies_victory_bullets", undefined );
    _id_0380::_id_6840( "dday_allies_victory_explo", undefined );
    _id_0380::_id_6840( "dday_allies_victory_fire_fall", undefined );
    _id_0380::_id_6840( "dday_allies_victory_footsteps", undefined );
    _id_0380::_id_6840( "dday_allies_victory_guns", undefined );
    _id_0380::_id_6840( "dday_allies_victory_guy_gets_judoed", undefined );
}

axis_victory_sfx()
{
    _id_0380::_id_6840( "dday_axis_victory_mgs", undefined );
    _id_0380::_id_6840( "dday_axis_victory_exp", undefined );
    _id_0380::_id_6840( "dday_axis_victory_amb", undefined );
}
