// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _func_0C8( "5371", 0 );
    setdvar( "player_active_reload_vo", 0 );
    level.player._id_A600 = "BILLPAXTON_VOICE";
    _id_8755();
    thread _id_917E();
}

_id_8755()
{
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success01"] = "exec_wpn_maxupgrd_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success02"] = "exec_killstreak_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success03"] = "exec_killstreak_06";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success04"] = "exec_killstreak_10";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success05"] = "exec_it_headshot_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success06"] = "exec_it_headshot_05";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success07"] = "exec_ss_grab_ocp_01";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success08"] = "exec_melee_instakill_02";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_success09"] = "wpn_rhino_tac_settle";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam01"] = "exec_host_attk_player_01";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam02"] = "exec_host_attk_player_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam03"] = "exec_pain_grunt_high_01";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam04"] = "exec_ss_zom_destroy_ocp_02";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam05"] = "exec_ss_zom_destroy_ocp_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam06"] = "exec_player_attk_host_01";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam07"] = "exec_player_attk_host_03";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reload_jam08"] = "wpn_rhino_qck_foley_start";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reloading01"] = "guard_reload_wpn_01";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reloading02"] = "guard_reload_wpn_02";
    level.scr_sound["BILLPAXTON_VOICE"]["active_reloading03"] = "guard_reload_wpn_03";
    level.scr_sound["jock_voice"]["active_reload_success01"] = "guard_killstreak_05";
    level.scr_sound["jock_voice"]["active_reload_success02"] = "guard_max_ammo_02";
    level.scr_sound["jock_voice"]["active_reload_success03"] = "guard_melee_instakill_02";
    level.scr_sound["jock_voice"]["active_reload_success04"] = "guard_pain_grunt_high_01";
    level.scr_sound["jock_voice"]["active_reload_success05"] = "guard_dismemb_05";
    level.scr_sound["jock_voice"]["active_reload_success06"] = "guard_distract_drone_02";
    level.scr_sound["jock_voice"]["active_reload_success06"] = "guard_fav_wallweapon_02";
    level.scr_sound["jock_voice"]["active_reload_jam01"] = "guard_dog_attk_player_03";
    level.scr_sound["jock_voice"]["active_reload_jam02"] = "guard_dog_attk_player_04";
    level.scr_sound["jock_voice"]["active_reload_jam03"] = "guard_host_infect_player_02";
    level.scr_sound["jock_voice"]["active_reload_jam04"] = "guard_pain_grunt_high_03";
    level.scr_sound["jock_voice"]["active_reload_jam05"] = "guard_sigh_01";
    level.scr_sound["jock_voice"]["active_reloading01"] = "guard_reload_wpn_01";
    level.scr_sound["jock_voice"]["active_reloading02"] = "guard_reload_wpn_02";
    level.scr_sound["jock_voice"]["active_reloading03"] = "guard_reload_wpn_03";
}

_id_917E()
{
    level.player endon( "death" );
    thread _id_7C26();
    var_0 = 0;

    for (;;)
    {
        if ( getdvarint( "player_active_reload_vo", 0 ) == 1 && getdvarint( "5371", 0 ) == 1 )
        {
            if ( level.player _meth_833A() )
            {
                if ( level.player _id_02FA::_id_7DCA() && var_0 )
                {
                    if ( level.player _id_56D4() )
                        level.player _id_74DA( level.player._id_A600, "active_reload_jam" );

                    if ( level.player _id_57EA() )
                        level.player _id_74DA( level.player._id_A600, "active_reload_success" );

                    if ( level.player _id_5744() )
                        level.player _id_74DA( level.player._id_A600, "active_reload_jam" );

                    while ( level.player _meth_833A() )
                        waitframe();
                }

                if ( !level.player _id_02FA::_id_7DCA() )
                    var_0 = 1;
            }
            else
                var_0 = 0;

            waitframe();
            continue;
        }

        var_0 = 0;
        waitframe();
    }
}

_id_56D4()
{
    return level.player._id_7C25 == "reload_start";
}

_id_57EA()
{
    return level.player._id_7C25 == "active_reload_success_window_start";
}

_id_5744()
{
    return level.player._id_7C25 == "active_reload_success_window_end";
}

_id_407F( var_0, var_1 )
{
    if ( !isdefined( level._id_80D3 ) )
        level._id_80D3 = [];

    if ( !isdefined( level._id_80D3[var_0] ) )
        level._id_80D3[var_0] = [];

    if ( !isdefined( level._id_80D3[var_0][var_1] ) )
    {
        level._id_80D3[var_0][var_1] = 0;

        for ( var_2 = 1; var_2 < 10; var_2++ )
        {
            if ( var_2 < 10 )
                var_3 = "0" + var_2;
            else
                var_3 = var_2;

            if ( isdefined( level.scr_sound[var_0][var_1 + var_3] ) )
            {
                level._id_80D3[var_0][var_1]++;
                continue;
            }

            break;
        }
    }

    var_3 = _func_0A4( 1, level._id_80D3[var_0][var_1] + 1 );

    if ( var_3 > 0 )
    {
        if ( var_3 < 10 )
            var_3 = "0" + var_3;

        return level.scr_sound[var_0][var_1 + var_3];
    }
    else
        return undefined;
}

_id_74DA( var_0, var_1 )
{
    var_1 = _id_407F( var_0, var_1 );

    if ( !isdefined( var_1 ) )
        return;

    if ( isdefined( level.player._id_8F35 ) )
        level.player._id_8F35 _meth_8614();

    if ( _func_344( var_1 ) )
        level.player._id_8F35 = _id_037C::_id_8E81( var_1, "oneshot", level.player geteye(), "2d", "kill_active_reload_sound" );
}

_id_7C26()
{
    level.player endon( "death" );
    level.player._id_7C25 = "not_reloading";
    thread _id_7C27();

    for (;;)
    {
        var_0 = level.player common_scripts\utility::_id_A715( "reload_start", "active_reload_success_window_start", "active_reload_success_window_end", "active_reload_jam_window_end" );
        level.player._id_7C25 = var_0;

        if ( var_0 == "reload_start" )
        {
            var_1 = level.player _meth_82F6();
            level.player _id_74DA( level.player._id_A600, "active_reloading" );
        }

        waitframe();
    }
}

_id_7C27()
{
    level.player endon( "death" );

    for (;;)
    {
        if ( !level.player _meth_833A() && level.player._id_7C25 != "not_reloading" )
            level.player._id_7C25 = "not_reloading";

        waitframe();
    }
}
