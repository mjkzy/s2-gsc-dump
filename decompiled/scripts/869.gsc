// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8D1C()
{
    _id_7BA4();
    _id_037D::_id_8DF1();
    level._id_11CB = spawnstruct();
    level._id_11CB._id_2EFF = 0;
    level._id_11CB._id_2F00 = 0;
    level._id_11CB._id_2F04 = 0;
    level._id_11CB._id_613D = 0;
    level._id_11CB._id_4DEB = 0;
    thread _id_89B0();
    thread _id_3196();
    thread _id_158E();
    thread _id_8974();
    thread _id_2F01();
    thread _id_646E();
    thread _id_85D2();
    thread _id_85DD();
    thread _id_853C();
    thread _id_3D99();
    thread _id_8DFF();
    thread _id_8D5D();
    common_scripts\utility::flag_init( "flag_flak_yaw_start_lock" );
    common_scripts\utility::flag_init( "flag_flak_pitch_start_lock" );
    common_scripts\utility::flag_init( "flag_flak_yaw_stop_lock" );
    common_scripts\utility::flag_init( "flag_flak_pitch_stop_lock" );
    common_scripts\utility::flag_init( "flag_slomo_lockout" );
    common_scripts\utility::flag_init( "flag_is_dragging" );
    common_scripts\utility::flag_init( "flag_override_global_kubel_explo" );
    common_scripts\utility::flag_init( "flag_override_global_halftrack_explo" );
    common_scripts\utility::flag_init( "flag_override_global_simple_tank_explo" );
    common_scripts\utility::flag_init( "flag_override_global_long_tank_explo" );
}

_id_7BA4()
{
    _id_0363::_id_8DC7( "start_nogame", ::_id_9250 );
    _id_0363::_id_8DC7( "aud_morale_item_unclip", ::_id_640C );
    _id_0363::_id_8DC7( "aud_morale_item_toss", ::_id_640B );
    _id_0363::_id_8DC7( "plr_ammotoss_catch", ::_id_74F2 );
    _id_0363::_id_8DC7( "moral_mortar_signal_throw", ::_id_6405 );
    _id_0363::_id_8DC7( "moral_mortar_incoming", ::_id_6404 );
    _id_0363::_id_8DC7( "plr_health_pack_pickedup", ::_id_74F5 );
    _id_0363::_id_8DC7( "plr_health_pack_use", ::_id_74F6 );
    _id_0363::_id_8DC7( "aud_focus_mode_bullet_hit", ::_id_3D9A );
    _id_0363::_id_8DC7( "aud_flamethrower_tank_leak", ::_id_3D27 );
    _id_0363::_id_8DC7( "aud_fire_death_scream", ::_id_3BB6 );
    _id_0363::_id_8DC7( "ai_drag_pick_up", ::_id_0A86 );
    _id_0363::_id_8DC7( "ai_drag_audio", ::_id_0A84 );
    _id_0363::_id_8DC7( "ai_drag_death_drop", ::_id_0A85 );
    _id_0363::_id_8DC7( "ai_drag_safe_drop", ::_id_0A88 );
    _id_0363::_id_8DC7( "ai_drag_release_drop", ::_id_0A87 );
    _id_0363::_id_8DC7( "aud_bouncing_betty_planted", ::_id_11E8 );
    _id_0363::_id_8DC7( "mine_betty_explode", ::_id_61C3 );
    _id_0363::_id_8DC7( "mine_betty_spin", ::_id_61C4 );
    _id_0363::_id_8DC7( "teller_mine_exp", ::_id_98C9 );
    _id_0363::_id_8DC7( "player_death", ::_id_7250 );
    _id_0363::_id_8DC7( "snd_dan_bayo_charge_start", ::_id_8D22 );
    _id_0363::_id_8DC7( "snd_dan_bayo_charge_end", ::_id_8D21 );
    _id_0363::_id_8DC7( "snd_dan_bayo_charge_attack", ::_id_8D20 );
    _id_0363::_id_8DC7( "aud_dismemberment", ::_id_120C );
    _id_0363::_id_8DC7( "explo_ambientExp_dirt", ::_id_391C );
    _id_0363::_id_8DC7( "explo_ambientExp_fireball", ::_id_391D );
    _id_0363::_id_8DC7( "aud_kubelwagen_death", ::_id_5ACF );
    _id_0363::_id_8DC7( "aud_halftrack_death", ::_id_4965 );
    _id_0363::_id_8DC7( "aud_tank_simple_death", ::_id_971E );
    _id_0363::_id_8DC7( "aud_tank_long_death", ::_id_96F5 );
    _id_0363::_id_8DC7( "finish_mission_fade", ::_id_3BA0 );
    _id_0363::_id_8DC7( "mortar_concussion", ::_id_6431 );
    _id_0363::_id_8DC7( "shellshock_audio", ::_id_8AEB );
    _id_0363::_id_8DC7( "grenade_explode_tinnitus", ::_id_485D );
    _id_0363::_id_8DC7( "aud_s2_player_take_m1a1_mine", ::_id_12C4 );
    _id_0363::_id_8DC7( "aud_s2_player_take_teller_mine", ::_id_12C5 );
    _id_0363::_id_8DC7( "aud_s2_player_take_bouncing_betty", ::_id_12C3 );
    _id_0363::_id_8DC7( "anml_doberman", ::_id_0EED );
    _id_0363::_id_8DC7( "aud_s2_dog_death", ::_id_12C2 );
    _id_0363::_id_8DC7( "helmet_headshot_audio", ::_id_4CA2 );
    _id_0363::_id_8DC7( "pick_up_barbed_wire", ::_id_6FB7 );
    _id_0363::_id_8DC7( "handle_barbed_wire", ::_id_499D );
    _id_0363::_id_8DC7( "barbed_wire_initial_drag_one_shot", ::_id_158F );
    _id_0363::_id_8DC7( "silence_barbed_wire", ::_id_8C53 );
    _id_0363::_id_8DC7( "release_barbed_wire", ::_id_7C1A );
    _id_0363::_id_8DC7( "aud_start_cover_kick", ::_id_12E5 );
    _id_0363::_id_8DC7( "aud_start_cover_pull", ::_id_12E7 );
    _id_0363::_id_8DC7( "aud_start_cover_kick_ai", ::_id_12E6 );
    _id_0363::_id_8DC7( "aud_difficult_terrain_first_step", ::_id_1209 );
    _id_0363::_id_8DC7( "aud_difficult_terrain_handler", ::_id_120A );
    _id_0363::_id_8DC7( "aud_difficult_terrain_exit", ::_id_1208 );
    _id_0363::_id_8DC7( "flak38_plr_traversing", ::_id_3CD7 );
    _id_0363::_id_8DC7( "flak38_plr_stopped", ::_id_3CD6 );
    _id_0363::_id_8DC7( "flak38_plr_start_traversing", ::_id_3CD5 );
    _id_0363::_id_8DC7( "pak38_npc_crew_reload", ::_id_6E08 );
    _id_0363::_id_8DC7( "pak38_npc_survivor_reload", ::_id_6E0F );
    _id_0363::_id_8DC7( "pak38_npc_resite", ::_id_6E0B );
    _id_0363::_id_8DC7( "pak38_npc_lift", ::_id_6E09 );
    _id_0363::_id_8DC7( "pak38_npc_rotate", ::_id_6E0C );
    _id_0363::_id_8DC7( "pak38_npc_stop_rotating", ::_id_6E0D );
    _id_0363::_id_8DC7( "pak38_npc_stop_rotating_on_death", ::_id_6E0E );
    _id_0363::_id_8DC7( "pak38_npc_prepare_to_fire", ::_id_6E0A );
    _id_0363::_id_8DC7( "stuka_cannon_fire", ::_id_9492 );
}

_id_9250()
{
    _func_18C( "snd_plr_vox_enable()!!!!" );
    _id_037B::_id_8DB4( 1 );
    _id_037B::_id_8DB8( 0 );
}

_id_8DFF()
{
    self endon( "death" );
    var_0 = 1.0;
    var_1 = 0;
    var_2 = [ [ 0.0, 1.0 ], [ 0.125, 0.9999695 ], [ 0.2528, 0.9760956 ], [ 0.3848, 0.95219123 ], [ 0.5324, 0.9243028 ], [ 0.6734, 0.87649405 ], [ 0.7942, 0.7768924 ], [ 0.8904, 0.64541835 ], [ 0.9978, 0.4 ] ];
    wait 2;

    for (;;)
    {
        var_3 = _id_037F::_id_8D47();

        if ( var_3 != var_1 )
        {
            var_4 = clamp( var_3, 1, 35 );
            var_5 = var_4 / 35;
            var_0 = _id_0363::_id_8D72( var_5, var_2 );
            var_1 = var_3;
            _func_33D( "whizby_chance", var_0 );
        }

        waitframe();
    }
}

_id_8D5D()
{
    self endon( "death" );
    var_0 = 1.0;
    var_1 = 0;
    var_2 = [ [ 0.0, 1.0 ], [ 0.125, 0.9999695 ], [ 0.25, 0.99902344 ], [ 0.375, 0.9925842 ], [ 0.5257, 0.98406374 ], [ 0.6488, 0.95219123 ], [ 0.7763, 0.8685259 ], [ 0.8971, 0.7051793 ], [ 0.9978, 0.45 ] ];
    wait 2;

    for (;;)
    {
        var_3 = _id_037F::_id_8D47();

        if ( var_3 != var_1 )
        {
            var_4 = clamp( var_3, 1, 35 );
            var_5 = var_4 / 35;
            var_0 = _id_0363::_id_8D72( var_5, var_2 );
            var_1 = var_3;
            _func_33D( "impact_chance", var_0 );
        }

        waitframe();
    }
}

_id_8D78( var_0, var_1 )
{
    self endon( "disable" );
    self endon( "death" );
    level.player endon( "death" );
    var_2 = 0.5;
    var_3 = 1.15;
    var_4 = 1.3;
    var_5 = 2.0;

    if ( common_scripts\utility::_id_0F79( level._id_08C3, var_0 ) )
        return;

    while ( !common_scripts\utility::within_fov( level.player geteye(), level.player.angles, self.origin, _func_0A7( 30 ) ) && !_func_07F( level.player geteye(), self.origin, 0, level.player ) && isdefined( self ) && self _meth_80D7() )
    {
        if ( !common_scripts\utility::_id_0F79( level._id_08C3, var_0 ) )
            level._id_08C3 = common_scripts\utility::_id_0F6F( level._id_08C3, var_0 );

        var_6 = _func_0A5( var_2, var_3 );
        var_7 = _func_0A5( var_4, var_5 );
        wait( var_6 );
        _func_33D( var_0, 0 );
        wait 0.1;
        _id_8D7A( var_1 );
        wait( var_7 );
        _func_33D( var_0, 1.0 );
    }

    _func_33D( var_0, 1.0 );
    level._id_08C3 = common_scripts\utility::_id_0F93( level._id_08C3, var_0 );
}

_id_8D7A( var_0 )
{
    var_1 = _func_024();

    foreach ( var_3 in var_1 )
    {
        if ( issubstr( var_3.classname, "mg42" ) && var_3 _meth_80D7() )
        {
            if ( issubstr( var_3._id_01D1, var_0 ) )
                _id_0380::_id_288B( "wpn_mg42_burst_sim", undefined, var_3 );
        }
    }
}

_id_8D79()
{
    wait 2;

    if ( !isdefined( level._id_08C3 ) )
        level._id_08C3 = [];

    self endon( "disable" );
    self endon( "death" );
    level.player endon( "death" );

    for (;;)
    {
        var_0 = _func_024();

        foreach ( var_2 in var_0 )
        {
            if ( issubstr( var_2.classname, "mg42" ) && var_2 _meth_80D7() )
            {
                if ( issubstr( var_2._id_01D1, "snd_a" ) )
                {
                    var_2 thread _id_8D78( "mg42_alt1_vol", "snd_a" );
                    continue;
                }

                if ( issubstr( var_2._id_01D1, "snd_b" ) )
                    var_2 thread _id_8D78( "mg42_alt2_vol", "snd_b" );
            }
        }

        wait 0.75;
    }
}

_id_8D7B()
{
    wait 2;

    if ( !isdefined( level._id_08C3 ) )
        level._id_08C3 = [];

    self endon( "disable" );
    self endon( "death" );
    level.player endon( "death" );

    for (;;)
    {
        var_0 = _func_024();

        foreach ( var_2 in var_0 )
        {
            if ( issubstr( var_2.classname, "mg42" ) && var_2 _meth_80D7() )
            {
                if ( !issubstr( var_2._id_01D1, "snd_a" ) && !issubstr( var_2._id_01D1, "snd_b" ) )
                    var_2 thread _id_8D78( "mg42_npc_vol", "npc" );
            }
        }

        wait 0.75;
    }
}

_id_8D71()
{
    self endon( "disable" );
    self._id_1DBC = 1;
    thread _id_8D7B();
}

_id_8D6F()
{
    self._id_1DBC = 0;
    var_0 = _func_024();

    foreach ( var_2 in var_0 )
    {
        if ( issubstr( var_2.classname, "mg42" ) )
        {
            if ( !issubstr( var_2._id_01D1, "snd_a" ) && !issubstr( var_2._id_01D1, "snd_b" ) )
                var_2 notify( "disable" );
        }
    }

    self notify( "disable" );
}

_id_8D70( var_0 )
{
    if ( _id_0359::_id_5815( self._id_1DBC ) )
        self._id_1DBC = 0;

    if ( var_0 && !self._id_1DBC )
        _id_8D71();
    else if ( !var_0 && self._id_1DBC )
        _id_8D6F();
}

_id_8D12()
{
    self endon( "disable" );
    self._id_0CA7 = 1;
    thread _id_8D79();
}

_id_8D10()
{
    self._id_0CA7 = 0;
    var_0 = _func_024();

    foreach ( var_2 in var_0 )
    {
        if ( issubstr( var_2.classname, "mg42" ) )
        {
            if ( issubstr( var_2._id_01D1, "snd_a" ) || issubstr( var_2._id_01D1, "snd_b" ) )
                var_2 notify( "disable" );
        }
    }

    self notify( "disable" );
}

_id_8D11( var_0 )
{
    if ( _id_0359::_id_5815( self._id_0CA7 ) )
        self._id_0CA7 = 0;

    if ( var_0 && !self._id_0CA7 )
        _id_8D12();
    else if ( !var_0 && self._id_0CA7 )
        _id_8D10();
}

_id_8D22()
{
    var_0 = "plr_bayo_charge";
    var_1 = "plr_bayo_charge_intro";
    var_2 = 4;
    var_3 = 0;
    self._id_1655 = "";
    self._id_1656 = 1;
    self._id_1651 = 1;

    if ( _func_344( var_1 ) )
        self._id_1657 = _id_0380::_id_6840( var_1 );

    _id_0380::_id_684C( self._id_1657, level.player, "charge_intro_done" );
    level.player waittill( "charge_intro_done" );
    self._id_1656 = 0;
    self._id_1655 = "_0";

    for ( var_4 = randomint( var_2 ) + 1; var_4 == var_3; var_4 = randomint( var_2 ) + 1 )
    {

    }

    var_3 = var_4;
    self._id_1655 = self._id_1655 + var_4;
    var_0 = var_0 + self._id_1655;

    if ( _func_344( var_0 ) && self._id_1651 )
        self._id_1658 = _id_0380::_id_6840( var_0 );
}

_id_8D21()
{
    self._id_1651 = 0;
    var_0 = "plr_bayo_charge_end";

    if ( !self._id_1656 )
    {
        var_0 = var_0 + self._id_1655;
        _id_0380::_id_6850( self._id_1658, 0.1 );

        if ( _func_344( var_0 ) )
            _id_0380::_id_6840( var_0, undefined, 0.1 );
    }
}

_id_8D20()
{
    self._id_1651 = 0;
    var_0 = "plr_bayo_charge_attack";

    if ( !self._id_1656 )
        _id_0380::_id_6850( self._id_1658, 0.1 );
    else
        _id_0380::_id_6850( self._id_1657, 0.1 );

    if ( _func_344( var_0 ) )
        _id_0380::_id_6840( var_0, undefined, 0.1 );
}

_id_640C()
{
    _id_037C::_id_8DA2( "health_pack_unclip" );
}

_id_640B()
{
    _id_037C::_id_8DA2( "health_pack_toss" );
}

_id_74F2( var_0 )
{
    if ( var_0 == "ammo" )
        _id_037C::_id_8D95( "ammo_toss_catch" );

    if ( var_0 == "medkit" )
        _id_037C::_id_8D95( "ammo_toss_catch" );

    if ( var_0 == "mortar_strike" )
        _id_037C::_id_8D95( "morale_cannister_catch" );

    if ( var_0 == "grenade" )
        _id_037C::_id_8D95( "ammo_toss_catch" );
}

_id_6405( var_0 )
{
    var_0 _id_037C::_id_8DA2( "morale_cannister_throw" );
    level waittill( "notify_mortar_incoming" );
    var_1 = ( 0, 0, 500 );
    var_2 = var_0.origin + var_1;
    wait 1.9;
    _id_037C::_id_8D97( "morale_mortar_incoming_short", var_2 );
    wait 0.5;
    wait 0.5;
}

_id_6404()
{
    level notify( "notify_mortar_incoming" );
}

_id_74F5()
{
    if ( common_scripts\utility::_id_3C83( "stealth_enabled" ) && common_scripts\utility::_id_3C77( "stealth_enabled" ) )
    {
        if ( level.player._id_0723._id_2570 != "combat" )
        {
            _id_037C::_id_8D95( "stealth_health_pack_pickup" );
            return;
        }
    }

    _id_037C::_id_8D95( "health_pack_pickup" );
}

_id_74F6()
{
    if ( common_scripts\utility::_id_3C83( "stealth_enabled" ) && common_scripts\utility::_id_3C77( "stealth_enabled" ) )
    {
        if ( level.player._id_0723._id_2570 != "combat" )
        {
            _id_037C::_id_8D95( "stealth_health_pack_use", "aud_stop_medkit_sfx", undefined, 0.1 );
            return;
        }
    }

    _id_037C::_id_8D95( "health_pack_use", "aud_stop_medkit_sfx", undefined, 0.1 );
}

_id_3D99()
{
    waitframe();
    level endon( "death" );
    level._id_11CB._id_4DEB = 0;
    _id_037E::_id_8DDF( "shg_default" );

    for (;;)
    {
        if ( level.player _meth_8668() )
        {
            if ( level.player _meth_8667() )
            {
                if ( level._id_11CB._id_4DEB == 0 )
                {
                    level._id_11CB._id_4DEB = 1;
                    thread _id_3DA0();
                }
            }
            else if ( level._id_11CB._id_4DEB == 1 )
            {
                level._id_11CB._id_4DEB = 0;
                thread _id_3D9F();
            }
        }
        else if ( level._id_11CB._id_4DEB == 1 )
        {
            level._id_11CB._id_4DEB = 0;
            thread _id_3D9F();
        }

        waitframe();
    }
}

_id_3DA0()
{
    _id_035B::_id_626C( "focus_mode", 0.3 );
    _id_0362::_id_14A1( 1 );
    _id_0375::_id_8D38( "focus_mode", 0.3 );
    level.player _meth_8631( "snd_enveffectsprio_level", "sewer", 0.5, 0.3, 0.3 );
    _id_037E::_id_8DDF( "focus_mode" );
    _id_037C::_id_8D95( "focus_mode_begin", "aud_stop_focus_mode_sfx", 0.05, 0.05 );
    _id_037C::_id_8DA6( "focus_mode_lp", "aud_stop_focus_mode_sfx", 0.3, 0.1 );
    level notify( "aud_stop_focus_mode_exit_sfx" );
    level notify( "kill_grenade_ring" );
}

_id_3D9F()
{
    _id_035B::_id_6270( "focus_mode", 0.75 );
    _id_0362::_id_14A1( 0 );
    _id_0375::_id_8D39( 0.2 );
    level.player _meth_8632( "snd_enveffectsprio_level", 0.2 );
    _id_037E::_id_8DDF( "shg_default" );
    _id_037C::_id_8D95( "focus_mode_end", "aud_stop_focus_mode_exit_sfx" );
    level notify( "aud_stop_focus_mode_sfx" );
}

_id_3D9A( var_0 )
{
    if ( issubstr( var_0, "kar98_sp_sniper" ) || issubstr( var_0, "springfield_sp_sniper" ) || issubstr( var_0, "leeenfield_sp" ) )
        _id_037C::_id_8D98( "bullet_focus_mode_impact", 0.25 );
    else
        _id_037C::_id_8D98( "bullet_focus_mode_impact", 0.05 );
}

_id_4CA2( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_2 = self;

    if ( issubstr( var_1, "helm" ) )
    {
        if ( var_0 == "player_shoot_axis" )
        {
            var_3 = level.player getcurrentweapon();

            if ( level._id_11CB._id_4DEB == 1 )
            {
                if ( var_3 == "kar98_sp_sniper" || var_3 == "springfield_sp_sniper" || var_3 == "leeenfield_sp" )
                    _id_037C::_id_8D98( "bullet_focus_mode_helmet_impact", 0.25 );
                else
                    _id_037C::_id_8D98( "bullet_focus_mode_helmet_impact", 0.05 );
            }
            else if ( issubstr( var_3, "sniper" ) || var_3 == "leeenfield_sp" || var_3 == "arisaka_sp" )
                _id_037C::_id_8D95( "bullet_sniper_helmet_impact" );
            else
                var_2 _id_037C::_id_8DA2( "bullet_helmet_headshot" );
        }

        if ( var_0 == "player_shoot_ally" )
            var_2 _id_037C::_id_8DA2( "bullet_helmet_headshot_allies" );

        if ( var_0 == "ally_shoot_axis" )
            var_2 _id_037C::_id_8DA2( "bullet_helmet_headshot_allies" );

        if ( var_0 == "axis_shoot_ally" )
            var_2 _id_037C::_id_8DA2( "bullet_helmet_headshot_allies" );
    }
}

_id_3D27( var_0 )
{
    _id_037C::_id_8DA2( "flamethrower_tank_explode_pop" );
    _id_0380::_id_288E( "flamethrower_tank_explode_leak_loop", undefined, self, 0, 1, 0, "aud_stop_flamethrower_leak_loop" );
    _id_0380::_id_288E( "npc_flamethrower_dude_death_scream", undefined, self, 0, 1, 0, "aud_stop_flamethrower_death_scream" );
    self waittillmatch( "anim_notetrack", "aud_flamethrower_tank_pre_explode" );
    self notify( "aud_stop_flamethrower_leak_loop" );

    if ( isdefined( var_0 ) )
        var_0 _id_037C::_id_8DA2( "flamethrower_tank_pre_explode" );
    else
        return;

    self waittillmatch( "anim_notetrack", "start_ragdoll" );

    if ( isdefined( var_0 ) )
    {
        self notify( "aud_stop_flamethrower_death_scream" );
        _id_037C::_id_8D97( "flamethrower_tank_explode_main", var_0.origin );
    }
}

_id_3BB6()
{
    var_0 = _id_0380::_id_288B( "fire_death_scream", undefined, self );
}

_id_0A84( var_0 )
{
    if ( var_0 > 0 && !common_scripts\utility::_id_3C77( "flag_is_dragging" ) )
    {
        _id_037C::_id_8DA6( "drag_ai_drag_lp", "kill_drag_audio", 0.1, 0.25 );
        _id_037C::_id_8D95( "drag_ai_start", "kill_drag_audio" );
        common_scripts\utility::flag_set( "flag_is_dragging" );
        _id_0A89();
        waitframe();
    }
    else if ( var_0 == 0 )
    {
        level notify( "kill_drag_audio" );

        if ( common_scripts\utility::_id_3C77( "flag_is_dragging" ) )
            _id_037C::_id_8D95( "drag_ai_stop" );

        common_scripts\utility::_id_3C7B( "flag_is_dragging" );
        waitframe();
    }

    waitframe();
}

_id_0A89()
{
    self endon( "death" );
    common_scripts\utility::_id_3C9F( "flag_is_dragging" );

    while ( common_scripts\utility::_id_3C77( "flag_is_dragging" ) )
    {
        self playsound( "npc_ebosco_drag", "drag_sound_done" );
        self waittill( "drag_sound_done" );
        var_0 = _func_0A5( 0.2, 1.5 );
        wait( var_0 );
    }
}

_id_0A86()
{
    _id_037C::_id_8D95( "drag_ai_pickup", "kill_drag_audio" );
}

_id_0A85()
{
    _id_037C::_id_8D95( "drag_ai_putdown" );
    level notify( "kill_drag_audio" );
    common_scripts\utility::_id_3C7B( "flag_is_dragging" );
}

_id_0A88()
{
    _id_037C::_id_8D95( "drag_ai_putdown" );
    level notify( "kill_drag_audio" );
    common_scripts\utility::_id_3C7B( "flag_is_dragging" );
}

_id_0A87()
{
    _id_037C::_id_8D95( "drag_ai_putdown" );
    level notify( "kill_drag_audio" );
    common_scripts\utility::_id_3C7B( "flag_is_dragging" );
}

_id_85DD()
{
    waitframe();
    _id_0293::_id_09CC( "player_world_body", "aud_stealthkill_throatstab", ::_id_1322, "context_melee_kill_01_back" );
    _id_0293::_id_09CC( "player_world_body", "aud_stealthkill_throatslice", ::_id_1320, "context_melee_kill_02_back" );
    _id_0293::_id_09CC( "player_world_body", "aud_stealthkill_cheststab", ::_id_131C, "context_melee_kill_03_back" );
    _id_0293::_id_09CC( "player_world_body", "aud_stealthkill_neck_break", ::_id_131E, "context_melee_kill_04_back" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_throatstab", ::_id_1323, "context_melee_kill_01_back" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_throatslice", ::_id_1321, "context_melee_kill_02_back" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_cheststab", ::_id_131D, "context_melee_kill_03_back" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_neck_break", ::_id_131F, "context_melee_kill_04_back" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_alt_1", ::_id_131A, "context_melee_paris_01" );
    _id_0293::_id_09CC( "player_world_arms", "aud_stealthkill_alt_2", ::_id_131B, "context_melee_paris_02" );
}

_id_1322( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_neck_stab" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_1320( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_throat_slit" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131C( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_chest_stab" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131E( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_neck_break" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_1323( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_neck_stab" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_1321( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_throat_slit" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131D( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_chest_stab" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131F( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_neck_break" );
    wait 3.5;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131A( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_neck_stab" );
    wait 4;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_131B( var_0 )
{
    _id_035B::_id_626C( "stealth_kill" );
    _id_037C::_id_8D95( "stealth_kill_alt" );
    wait 4;
    _id_035B::_id_6270( "stealth_kill" );
}

_id_853C()
{
    waitframe();
    _id_0293::_id_09CC( "guy_axis", "aud_start_stab_the_victim_on_floor", ::_id_7160, "heroicsave_02_loop" );
    _id_0293::_id_09CC( "guy_ally", "aud_start_ally_surviving_floor_stab_attempt", ::_id_70AF, "heroicsave_02_succeed" );
}

_id_7160( var_0 )
{
    _id_035B::_id_626C( "grmn_stab_allied_sldr_on_ground" );
    _id_0380::_id_288B( "grmn_stab_allied_sldr_on_ground", undefined, var_0 );
    _id_0380::_id_288B( "grmn_stab_allied_sldr_on_ground_grunts", undefined, var_0 );
    wait 3.0;
    _id_035B::_id_6270( "grmn_stab_allied_sldr_on_ground", 1 );
}

_id_70AF( var_0 )
{
    _id_035B::_id_626C( "grmn_stab_allied_sldr_on_ground" );
    _id_0380::_id_288B( "ally_getting_up_from_floor_stab", undefined, var_0 );
    wait 5.0;
    _id_035B::_id_6270( "grmn_stab_allied_sldr_on_ground", 1 );
}

_id_646E()
{
    thread _id_646D();

    for (;;)
    {
        level.player waittill( "movable_turret_audio", var_0, var_1, var_2 );

        if ( var_0 == "movable_turret_deploy_clip_or_mantle" )
        {
            var_3 = "mg_deploy_cover_" + var_2;
            _id_037C::_id_8D95( var_3 );
        }

        if ( var_0 == "movable_turret_release" )
            _id_037C::_id_8D95( "mg_deploy_release" );

        if ( var_0 == "movable_turret_pickup" )
        {
            _id_035B::_id_626C( "mg_deploy" );
            _id_037C::_id_8D95( "mg_deploy_pickup" );
            common_scripts\utility::_id_2CB4( 1.1, _id_035B::_id_6270, "mg_deploy" );
        }

        if ( var_0 == "movable_turret_mount" )
            _id_037C::_id_8D95( "mg_deploy_mount" );

        if ( var_0 == "movable_turret_deploy_tripod" )
            _id_037C::_id_8D95( "mg_deploy_tripod" );

        if ( var_0 == "movable_turret_deploy_prone" )
            _id_037C::_id_8D95( "mg_deploy_prone" );

        if ( var_0 == "movable_turret_dropped" )
            _id_037C::_id_8D95( "mg_deploy_release" );

        if ( var_0 == "movable_turret_sprint_start" )
            level._id_11CB._id_613D = 1;

        if ( var_0 == "movable_turret_sprint_stop" )
            level._id_11CB._id_613D = 0;
    }
}

_id_646D()
{
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "foley", var_0 );

        switch ( var_0 )
        {
            case "sprint":
                if ( isdefined( level._id_11CB._id_613D ) && level._id_11CB._id_613D == 1 )
                    _id_037C::_id_8D95( "mg_deploy_rattle" );

                break;
        }
    }
}

_id_11E8()
{
    _id_035B::_id_626C( "bouncing_betty_submix" );
    _id_037C::_id_8D95( "wpn_betty_plant" );
    wait 2.5;
    _id_035B::_id_6270( "bouncing_betty_submix" );
}

_id_61C4()
{
    _id_037C::_id_8DA2( "wpn_betty_triggered" );
}

_id_61C3()
{
    var_0 = self.origin;
    _id_037C::_id_8D97( "wpn_betty_exp", var_0 );
}

_id_98C9()
{
    var_0 = self.origin;
    _id_037C::_id_8D97( "exp_mortar_generic", var_0 );
}

_id_7250()
{
    level.player notify( "kill_deaths_door_audio" );
    _id_035B::_id_6270( "deaths_door" );
    _id_035B::_id_626C( "player_dead" );
    _id_037C::_id_8D95( "bullet_large_fatal" );
}

_id_120C( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "head":
            var_1 _id_037C::_id_8DA2( "dismember_impact_head" );
            break;
        case "right_leg":
            var_1 _id_037C::_id_8DA2( "dismember_impact_limb" );
            break;
        case "left_leg":
            var_1 _id_037C::_id_8DA2( "dismember_impact_limb" );
            break;
        case "right_arm":
            var_1 _id_037C::_id_8DA2( "dismember_impact_limb" );
            break;
        case "left_arm":
            var_1 _id_037C::_id_8DA2( "dismember_impact_limb" );
            break;
    }
}

_id_6431()
{
    if ( !common_scripts\utility::_id_3C77( "flag_lock_out_concussion" ) )
    {
        if ( _id_0359::_id_1207( 20, 5 ) )
        {
            _id_035B::_id_626C( "concussion", 0.5 );
            _id_037C::_id_8D95( "concussion_hearing_loss" );
            wait 1;
            _id_035B::_id_6270( "concussion", 2 );
        }
        else
        {
            _id_035B::_id_626C( "concussion_foley" );
            _id_037C::_id_8D95( "concussion_foley" );
            wait 2;
            _id_035B::_id_6270( "concussion_foley" );
        }
    }
}

_id_8AEB( var_0 )
{

}

_id_485D()
{
    if ( level._id_11CB._id_4DEB == 0 )
    {
        _id_0362::_id_14A1( 1 );
        _id_035B::_id_626C( "concussion" );
        _id_0375::_id_8D38( "concussion", 0.5 );
        _id_037C::_id_8DA6( "deaths_door_tinnitus", "kill_grenade_ring", undefined, 4 );
        wait 2;
        level notify( "kill_grenade_ring" );
        _id_035B::_id_6270( "concussion", 4 );
        _id_0375::_id_8D39( 4 );
    }
}

_id_12C4()
{
    _id_037C::_id_8D95( "wpn_m1a1mine_pick_up_plr" );
}

_id_12C5()
{
    _id_037C::_id_8D95( "wpn_tellermine_pick_up_plr" );
}

_id_12C3()
{
    _id_037C::_id_8D95( "wpn_bouncingbetty_pick_up_plr" );
}

_id_5ACF()
{
    level endon( "death" );
    self waittill( "death" );

    if ( isdefined( self ) && !common_scripts\utility::_id_3C77( "flag_override_global_kubel_explo" ) )
    {
        var_0 = self.origin;
        _id_037C::_id_8D97( "kubelwagen_explode_body", self.origin );
    }
}

_id_4965()
{
    level endon( "death" );
    self waittill( "death" );

    if ( isdefined( self ) && !common_scripts\utility::_id_3C77( "flag_override_global_halftrack_explo" ) )
    {
        var_0 = self.origin;
        _id_037C::_id_8D97( "large_vehicle_explode_main", self.origin );
        _id_037C::_id_8DA7( "large_vehicle_burning_loop", self.origin );
    }
}

_id_971E()
{
    level endon( "death" );
    self waittill( "death" );

    if ( isdefined( self ) && !common_scripts\utility::_id_3C77( "flag_override_global_simple_tank_explo" ) )
    {
        var_0 = self.origin;
        _id_037C::_id_8D97( "large_vehicle_pre_explode", var_0 );
        wait 0.1;
        _id_035B::_id_626B( "dyn_tank_explode_rocket_duck", [ "explosion_rocket", 0.5 ] );
        _id_037C::_id_8D97( "tank_explode_main", var_0 );
        _id_037C::_id_8DA7( "large_vehicle_burning_loop", var_0 );
        wait 2;
        _id_035B::_id_6270( "dyn_tank_explode_rocket_duck", 2 );
    }
}

_id_96F5()
{
    level endon( "death" );
    self waittill( "death" );

    if ( isdefined( self ) && !common_scripts\utility::_id_3C77( "flag_override_global_long_tank_explo" ) )
    {
        var_0 = self.origin;
        _id_037C::_id_8D97( "large_vehicle_explode_main", var_0 );
        _id_037C::_id_8D97( "large_vehicle_burn_before_exp", var_0 );
        wait 7;
        _id_037C::_id_8D97( "large_vehicle_pre_explode", var_0 );
        wait 0.3;
        _id_037C::_id_8D97( "large_vehicle_explode_main", var_0 );
        _id_037C::_id_8DA7( "large_vehicle_burning_loop", var_0 );
    }
}

_id_3BA0( var_0 )
{
    _id_035B::_id_626C( "finish_mission_aar", var_0 );
}

_id_391C( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2._id_7584 = var_0;
    var_2._id_393C = var_1;
    var_2._id_50E4 = "exp_generic_incoming";
    var_2._id_90EC = 1;
    var_2._id_34C4 = "exp_generic_explo_sub_kick";
    var_2._id_34C5 = 1000;
    var_2._id_391F = 60;
    var_2._id_8ACC = 2000;
    var_2._id_391E = "exp_debris_dirt_chunks";
    var_2._id_487F = "exp_grnd_zero_stone";
    var_2._id_4880 = 500;
    _id_037D::_id_8D36( var_2 );
}

_id_391D( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_7584 = var_0;
    var_1._id_90EC = 1;
    var_1._id_34C4 = "exp_generic_explo_sub_kick";
    var_1._id_34C5 = 1000;
    var_1._id_391F = 60;
    var_1._id_8ACC = 2000;
    var_1._id_391E = "exp_debris_dirt_chunks";
    var_1._id_487F = "exp_grnd_zero_stone";
    var_1._id_4880 = 500;
    _id_037D::_id_8D36( var_1 );
}

_id_74A2( var_0 )
{
    if ( isdefined( self ) && isdefined( level._effect[var_0] ) )
        _func_147( common_scripts\utility::_id_44F5( var_0 ), self, "tag_origin" );
    else
    {

    }
}

_id_5A47( var_0 )
{
    if ( isdefined( self ) && isdefined( level._effect[var_0] ) )
        _func_149( common_scripts\utility::_id_44F5( var_0 ), self, "tag_origin" );
    else
    {

    }
}

_id_6F3E()
{
    var_0 = self;
    var_1 = var_0.origin;

    while ( isdefined( var_0 ) )
    {
        var_1 = var_0.origin;
        waitframe();
    }

    _id_037C::_id_8D97( "pdrone_exp", var_1 );
}

_id_6F3F( var_0 )
{
    var_0 _id_037C::_id_8DA2( "pdrone_emp_death" );
    var_0 _id_037C::_id_8DA2( "pdrone_deathspin", "kill_drone_deathspin" );
}

_id_6F3D( var_0 )
{
    _id_037C::_id_8D97( "pdrone_exp", var_0 );
    level notify( "kill_drone_deathspin" );
}

_id_3292()
{
    _id_037F::_id_8D31( "bullet_metal_vehicle" );
    _id_035B::_id_626C( "doorshield_rip_player" );
    _id_037C::_id_8D98( "doorshield_foley_plr", 0.15 );
    _id_037C::_id_8D98( "doorshield_grabs_plr", 0.2 );
    _id_037C::_id_8D98( "doorshield_tension_plr", 0.85 );
    _id_037C::_id_8D98( "doorshield_rip_plr", 1.1 );
    _id_037C::_id_8D98( "doorshield_debris_plr", 1.15 );
    wait 3;
    _id_035B::_id_6270( "doorshield_rip_player" );
}

_id_3293()
{
    _id_037C::_id_8D95( "exo_throw_start" );
    _id_037F::_id_8D2C( "bullet_metal_vehicle" );
}

_id_3904()
{
    _id_037C::_id_8D98( "exo_shield_open", 0.5 );
    _id_037F::_id_8D31( "bullet_metal_vehicle" );
}

_id_3901()
{
    _id_037C::_id_8D98( "exo_shield_close", 0.05 );
    _id_037F::_id_8D2C( "bullet_metal_vehicle" );
}

_id_9BAD( var_0 )
{
    var_0 _id_037C::_id_8DA2( "track_grenade_hover", "kill_tracking_loop" );
    var_0 _id_037C::_id_8DA9( "track_grenade_loop", "kill_tracking_loop", undefined, 1.2 );
    var_0 waittill( "death" );
    level notify( "kill_tracking_loop" );
}

_id_9BAE( var_0 )
{
    var_0 _id_037C::_id_8DA2( "track_grenade_jump" );
}

_id_9BAF( var_0 )
{
    var_0 _id_037C::_id_8DA2( "track_grenade_strike" );
    var_0 notify( "kill_tracking_loop" );
}

_id_9BAC( var_0 )
{
    var_0 _id_037C::_id_8DA2( "track_grenade_dud" );
    level notify( "kill_tracking_loop" );
}

_id_9BAB( var_0 )
{
    var_0 _id_037C::_id_8DA2( "track_grenade_beep" );
}

_id_0EED( var_0 )
{
    var_1 = "anml_doberman_" + var_0;

    if ( isdefined( self._id_8D50 ) )
        level notify( self._id_8D50 );

    self._id_8D50 = "anml_doberman_" + _id_0363::_id_8D86();

    if ( var_0 == "death" )
        _id_037C::_id_8D97( var_1, self.origin, self._id_8D50, 0, 0.1 );
    else
        _id_037C::_id_8DA2( var_1, self._id_8D50, 0, 0.15 );
}

_id_8D0E( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = 0;

    if ( isdefined( var_2 ) )
        var_5 = var_2;

    var_6 = 0;

    if ( isdefined( var_3 ) )
        var_6 = var_3;

    while ( isdefined( self ) )
    {
        if ( var_6 )
            var_7 = distance( self.origin, level.player.origin );
        else
            var_7 = _func_0E1( self.origin, level.player.origin );

        if ( var_7 < var_1 )
        {
            var_8 = spawn( "script_origin", self.origin );
            var_8 _meth_8055( self );
            var_8 playsound( var_0, "sounddone" );
            var_8 thread _id_8E6F( self, var_4 );
            var_8 thread _id_8E70();
            var_8 waittill( "flyby_ent", var_9 );

            if ( var_9 == "deathspin" )
            {
                var_8 _meth_861B( 0.0, 0.3 );
                wait 0.4;
                var_8 _meth_8614();
                var_8 delete();
                return;
            }
            else if ( var_9 == "sounddone" )
            {
                wait 0.1;
                var_8 delete();
                return;
            }
        }
        else
            waitframe();
    }
}

_id_8E6F( var_0, var_1 )
{
    self endon( "flyby_ent" );
    var_0 waittill( "deathspin" );
    self notify( "flyby_ent", "deathspin" );

    if ( isdefined( var_1 ) )
    {
        var_2 = spawn( "script_origin", self.origin );
        var_2 _meth_8055( self );
        var_2 playsound( var_1, "sounddone" );
        var_2 waittill( "sounddone" );
        var_2 delete();
    }
}

_id_8E70()
{
    self endon( "flyby_ent" );
    self waittill( "sounddone" );
    self notify( "flyby_ent", "sounddone" );
}

_id_A2AA( var_0 )
{
    level._id_134A = var_0;
    _id_037C::_id_8D95( "var_grenade_change_type" );
}

_id_6DEB()
{
    var_0 = self;
    _id_037C::_id_8D97( "wpn_paint_grenade_exp", var_0.origin );
}

_id_35E7()
{
    var_0 = self;
    _id_037C::_id_8D97( "wpn_emp_grenade_exp", var_0.origin );
}

_id_8CD2()
{
    level notify( "kill_tracking_loop" );
    var_0 = self;
    _id_037C::_id_8D97( "wpn_smart_grenade_exp", var_0.origin );
}

_id_3D94( var_0 )
{
    _id_035B::_id_626C( "foam_grenade_mix", 0.5 );
    var_1 = self.origin;
    wait 2.1;
    _id_0359::_id_2D7B( "foam_bomb_equip", var_0 );
    wait 1.1;
    _id_0359::_id_2D7B( "foam_bomb_pin_pull", var_0 );
    wait 1.3;
    _id_0359::_id_2D7C( "foam_bomb_wall_stick", var_1 );
    level waittill( "vfx_foam_corridor_explode_start" );
    _id_0359::_id_2D7C( "foam_bomb_corridor_exp", var_1 );
    wait 2.0;
    _id_035B::_id_6270( "foam_grenade_mix", 0.5 );
}

_id_1270()
{
    var_0 = self.origin;
    thread _id_037C::_id_8D97( "wpn_mw_grenade_exp", var_0 );
    var_1 = thread _id_037C::_id_8DA7( "wpn_mw_grenade_pulse_sweeps_lp", var_0, "mw_nade_death", 0.2, 0.45 );
    var_2 = thread _id_037C::_id_8DA7( "wpn_mw_grenade_pulse_big_lp", var_0, "mw_nade_death", 0.2, 0.45 );
    self waittill( "death" );
    thread _id_037C::_id_8D97( "wpn_mw_grenade_die", var_0 );

    if ( isdefined( var_2 ) )
        var_2 _meth_861B( 0, 0.3 );

    if ( isdefined( var_1 ) )
        var_1 _meth_861B( 0, 0.3 );

    wait 0.3;

    if ( isdefined( var_2 ) )
        var_2 _meth_8614();

    if ( isdefined( var_1 ) )
        var_1 _meth_8614();
}

_id_1272( var_0 )
{
    if ( isdefined( var_0 ) )
        thread _id_037C::_id_8D97( "wpn_mw_grenade_elect", var_0 );
}

_id_1271( var_0 )
{
    if ( isdefined( var_0 ) )
        var_0 thread _id_037C::_id_8DA2( "wpn_mw_grenade_elect" );
}

_id_8D1A()
{
    common_scripts\utility::flag_init( "snd_cloak_is_enabled" );
}

_id_38FD()
{
    _id_0359::_id_2D79( "exo_cloak_buttons" );
}

_id_38FF()
{
    if ( !common_scripts\utility::_id_3C77( "snd_cloak_is_enabled" ) )
    {
        common_scripts\utility::flag_set( "snd_cloak_is_enabled" );
        _id_0359::_id_2D7B( "exo_cloak_enable_click", level.player );
        _id_0359::_id_2D7B( "exo_cloak_enable", level.player );
        _id_0359::_id_2D6F( "exo_cloak_enable_wide", 0.4 );
    }

    thread _id_38FB();
}

_id_38FE()
{
    common_scripts\utility::_id_3C7B( "snd_cloak_is_enabled" );
    _id_0359::_id_2D7B( "exo_cloak_enable_click", level.player );
    _id_0359::_id_2D7B( "exo_cloak_disable", level.player );
    _id_0359::_id_2D6F( "exo_cloak_disable_wide", 0.2 );
    wait 1;
    thread _id_38FC();
}

_id_38FB()
{
    level notify( "kill_exo_cloak_battery_low" );
    level endon( "kill_exo_cloak_battery_low" );
    var_0 = level._id_05E7._id_242B;
    var_1 = undefined;

    while ( common_scripts\utility::_id_3C77( "snd_cloak_is_enabled" ) )
    {
        var_2 = level._id_05E7._id_242B;

        if ( var_2 <= 0.26 && var_0 > 0.26 )
            var_1 = _id_0359::_id_2D7B( "exo_cloak_battery_low", level.player, "loop", "notify_stop_exo_cloak_battery_low" );
        else if ( var_2 >= 0.26 && var_0 < 0.26 )
            level notify( "notify_stop_exo_cloak_battery_low" );

        var_0 = var_2;
        waitframe();
    }

    if ( isdefined( var_1 ) )
    {
        var_1 _meth_861B( 0, 0.25 );
        wait 0.25;
        level notify( "notify_stop_exo_cloak_battery_low" );
    }
}

_id_38FA()
{
    common_scripts\utility::_id_3C7B( "snd_cloak_is_enabled" );
    _id_0359::_id_2D7B( "exo_cloak_disable", level.player );
    _id_0359::_id_2D6F( "exo_cloak_battery_dead", 0.25 );
    wait 3;
    thread _id_38FC();
}

_id_38FC()
{
    var_0 = _id_0359::_id_2D79( "exo_cloak_battery_recharge" );

    while ( level._id_05E7._id_242B < 1.0 && !common_scripts\utility::_id_3C77( "snd_cloak_is_enabled" ) )
        wait 0.1;

    if ( isdefined( var_0 ) )
        var_0 _meth_861B( 0, 0.25 );
}

_id_6824( var_0 )
{
    var_1 = self;

    if ( var_0 == "cornercrouch_right_cloak_toggle" )
    {
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 1 );
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 6.5 );
    }
    else if ( var_0 == "cornercrouch_left_cloak_toggle" )
    {
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 1 );
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 6.75 );
    }
    else
    {
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 1.2 );
        _id_0359::_id_2D71( "exo_cloak_npc_buttons", var_1, 6.4 );
    }
}

_id_6825()
{
    var_0 = self;
    var_1 = gettime();

    if ( var_1 > 1000 )
    {

    }
}

_id_6CA0()
{
    level.player _meth_862E();
    _id_037F::_id_8D31( "slomo" );
    _id_0362::_id_14A8( 1 );
    level.player _meth_8631( "snd_enveffectsprio_level", "sewer", 1, 0.7, 1 );
    _id_0362::_id_14A1( 1 );
    _id_0375::_id_8D38( "overdrive", 1 );
    _id_035B::_id_626C( "overdrive", 1 );
    _id_037E::_id_8DDF( "overdrive_timescale" );
    _id_037C::_id_8D95( "overdrive_start", undefined, undefined, 0.25 );
    _id_037C::_id_8DA6( "overdrive_loop", "kill_overdrive_loop", 1, 2 );
    level.player waittill( "death" );
    _id_035B::_id_6270( "overdrive", 2.5 );
    level notify( "kill_overdrive_loop" );
}

_id_6C9F()
{
    _id_037C::_id_8D95( "overdrive_stop" );
    level notify( "kill_overdrive_loop" );
    _id_035B::_id_6270( "overdrive", 2 );
    _id_037E::_id_8DDF( "default" );
    level.player _meth_8632( "snd_enveffectsprio_level", 1 );
    _id_0362::_id_14A8( 0 );
    _id_0375::_id_8D39( 2 );
    _id_0362::_id_14A1( 0 );
    _id_037F::_id_8D2C( "slomo" );
    level.player _meth_862F();
}

_id_8F16()
{
    level._id_11CB._id_8F19 = 1;
    _id_035B::_id_626C( "sonic_attack" );
    _id_037C::_id_8D95( "sonic_attack_shoot" );
    _id_0375::_id_8D38( "sonic_attack", 0.25 );
    wait 1.5;
    _id_0375::_id_8D39( 3.0 );
}

_id_8F17()
{
    if ( isdefined( level._id_11CB._id_8F19 ) && level._id_11CB._id_8F19 == 1 )
        level._id_11CB._id_8F19 = 0;
    else
        _id_037C::_id_8D95( "sonic_attack_aftershock" );
}

_id_8F18()
{
    _id_035B::_id_6270( "sonic_attack" );
}

_id_3907()
{
    _id_037C::_id_8D95( "stim_activate" );
}

_id_89B0()
{
    waitframe();
    _id_0293::_id_09CC( "generic", "aud_start_cleaning_rifle_guy01_01", ::_id_70DC, "cob_camp_cleaning_rifle_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_cleaning_rifle_guy01_02", ::_id_70DD, "cob_camp_cleaning_rifle_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_cleaning_rifle_guy01_03", ::_id_70DE, "cob_camp_cleaning_rifle_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_cleaning_rifle_guy01_04", ::_id_70DF, "cob_camp_cleaning_rifle_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_cleaning_rifle_guy01_05", ::_id_70E0, "cob_camp_cleaning_rifle_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_resting_guy01_01", ::_id_70D4, "cob_camp_resting_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_resting_guy01_02", ::_id_70D5, "cob_camp_resting_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_resting_guy01_03", ::_id_70D6, "cob_camp_resting_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_resting_guy01_04", ::_id_70D7, "cob_camp_resting_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_reading_a_guy01_01", ::_id_70D1, "cob_camp_reading_a_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_reading_a_guy01_02", ::_id_70D2, "cob_camp_reading_a_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_reading_a_guy01_03", ::_id_70D3, "cob_camp_reading_a_guy01" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_smoking_b_guy02_01", ::_id_70D8, "cob_camp_smoking_b_guy02" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_smoking_b_guy02_02", ::_id_70D9, "cob_camp_smoking_b_guy02" );
    _id_0293::_id_09CC( "generic", "aud_start_camp_smoking_b_guy02_03", ::_id_70DA, "cob_camp_smoking_b_guy02" );
}

_id_70DC( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_cleaning_rifle_guy01_01", undefined, var_0 );
}

_id_70DD( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_cleaning_rifle_guy01_02", undefined, var_0 );
}

_id_70DE( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_cleaning_rifle_guy01_03", undefined, var_0 );
}

_id_70DF( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_cleaning_rifle_guy01_04", undefined, var_0 );
}

_id_70E0( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_cleaning_rifle_guy01_05", undefined, var_0 );
}

_id_70D4( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_resting_guy01_01", undefined, var_0 );
}

_id_70D5( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_resting_guy01_02", undefined, var_0 );
}

_id_70D6( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_resting_guy01_03", undefined, var_0 );
}

_id_70D7( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_resting_guy01_04", undefined, var_0 );
}

_id_70D1( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_reading_a_guy01_01", undefined, var_0 );
}

_id_70D2( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_reading_a_guy01_02", undefined, var_0 );
}

_id_70D3( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_reading_a_guy01_03", undefined, var_0 );
}

_id_70D8( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_smoking_b_guy02_01", undefined, var_0 );
}

_id_70D9( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_smoking_b_guy02_02a", undefined, var_0 );
    wait 3.05;
    var_2 = _id_0380::_id_288B( "camp_smoking_b_guy02_02b", undefined, var_0 );
}

_id_70DA( var_0 )
{
    var_1 = _id_0380::_id_288B( "camp_smoking_b_guy02_03", undefined, var_0 );
}

_id_3196()
{
    waitframe();
    _id_0293::_id_09CC( "dog", "aud_start_dog_attack", ::_id_2153, "s2_dog_qte_start" );
    _id_0293::_id_09CC( "player_world_body", "aud_start_dog_success", ::_id_2155, "s2_dog_qte_success" );
    _id_0293::_id_09CC( "dog", "aud_start_dog_attack_v2", ::_id_2154, "s2_dog_qte_behind_start" );
    _id_0293::_id_09CC( "player_world_body", "aud_start_dog_success_v2", ::_id_2156, "s2_dog_qte_behind_success" );
}

_id_2153( var_0 )
{
    _id_0380::_id_288B( "s2_dog_attack", undefined, level.players[0] );
}

_id_2155( var_0 )
{
    _id_0380::_id_288B( "s2_dog_attack_success", undefined, level.players[0] );
    wait 4.0;
}

_id_2154( var_0 )
{
    _id_0380::_id_288B( "s2_dog_attack", undefined, level.players[0] );
    wait 2.91;
    _id_0380::_id_288B( "s2_dog_attack_behind_add", undefined, level.players[0] );
}

_id_2156( var_0 )
{
    _id_0380::_id_288B( "s2_dog_attack_success", undefined, level.players[0] );
    wait 4.0;
}

_id_12C2()
{
    var_0 = self;
    var_1 = _id_037C::_id_8D97( "s2_dog_death", var_0.origin );
}

_id_158E()
{
    common_scripts\utility::flag_init( "flag_aud_move_barbed_wire" );
}

_id_6FB7()
{
    if ( isdefined( self ) )
    {
        _id_035B::_id_626C( "barbed_wire_submix" );
        _id_037C::_id_8D95( "barbed_wire_pickup" );
        level._id_11CB._id_1596 = 0;
        level._id_11CB._id_1595 = 0;
        level._id_11CB._id_1588 = 0;
        level._id_11CB._id_1597 = 0;
        level._id_158D = self;
        level._id_1DE8 = spawnstruct();
        level._id_1DE8._id_1592 = 0.0;
        level._id_1DE8._id_1593 = 0.0;
        level._id_1DE8._id_5F25 = undefined;
        level._id_1DE8._id_60BF = undefined;
        level._id_1DE8._id_4D3A = undefined;
        var_0 = 0.0;
        var_1 = 1.0;
        level._id_1DE8._id_65D4 = [ [ var_0, 0.0 ], [ var_1, 1.0 ] ];
        level._id_1DE8._id_5F24 = [ [ var_0, 0.0 ], [ var_1 * 0.0438, 0.12643678 ], [ var_1 * 0.07, 0.3256705 ], [ var_1 * 0.0963, 0.5785441 ], [ var_1 * 0.1204, 0.77011496 ], [ var_1 * 0.1575, 0.9463602 ], [ var_1 * 0.221, 1.0 ], [ var_1 * 0.2538, 0.9233717 ], [ var_1 * 0.2845, 0.70881224 ], [ var_1 * 0.2998, 0.50574714 ], [ var_1 * 0.3239, 0.31800765 ], [ var_1 * 0.3523, 0.1724138 ], [ var_1 * 0.3895, 0.0 ], [ var_1, 0.0 ] ];
        level._id_1DE8._id_60BE = [ [ var_0, 0.0 ], [ var_1 * 0.2823, 0.0038314175 ], [ var_1 * 0.3457, 0.12643678 ], [ var_1 * 0.4026, 0.40613025 ], [ var_1 * 0.4245, 0.651341 ], [ var_1 * 0.453, 0.8927203 ], [ var_1 * 0.4989, 1.0 ], [ var_1 * 0.5449, 0.8965517 ], [ var_1 * 0.5733, 0.66283524 ], [ var_1 * 0.5908, 0.4099617 ], [ var_1 * 0.6127, 0.24904214 ], [ var_1 * 0.6586, 0.11111111 ], [ var_1 * 0.7068, 0.0038314175 ], [ var_1, 0.0 ] ];
        level._id_1DE8._id_4D39 = [ [ var_0, 0.0 ], [ var_1 * 0.5295, 0.0038314175 ], [ var_1 * 0.6083, 0.11111111 ], [ var_1 * 0.6455, 0.3218391 ], [ var_1 * 0.6827, 0.51724136 ], [ var_1 * 0.698, 0.6934866 ], [ var_1 * 0.7243, 0.7 ], [ var_1 * 0.7702, 0.734512 ], [ var_1 * 0.8534, 0.76823133 ], [ var_1 * 0.8687, 0.8354909 ], [ var_1 * 0.9278, 0.8909457 ], [ var_1 * 0.9716, 0.9421312 ], [ var_1, 1.0 ] ];
        level endon( "death" );
        level endon( "aud_barbed_wire_released" );

        for (;;)
        {
            level._id_1DE8._id_1592 = level.player _meth_82F9();
            level._id_1DE8._id_1593 = _func_0E4( level._id_1DE8._id_1592 );
            level._id_1DE8._id_5F25 = _id_0363::_id_8D72( level._id_1DE8._id_1593, level._id_1DE8._id_5F24 );
            level._id_1DE8._id_60BF = _id_0363::_id_8D72( level._id_1DE8._id_1593, level._id_1DE8._id_60BE );
            level._id_1DE8._id_4D3A = _id_0363::_id_8D72( level._id_1DE8._id_1593, level._id_1DE8._id_4D39 );
            waitframe();
        }
    }
}

_id_499D()
{
    waitframe();

    if ( common_scripts\utility::_id_3C77( "flag_aud_move_barbed_wire" ) )
    {
        level._id_11CB._id_1597 = 0;

        if ( !isdefined( level._id_1DE8._id_8EDD ) && !isdefined( level._id_1DE8._id_60BD ) && !isdefined( level._id_1DE8._id_4B15 ) )
        {
            level._id_1DE8._id_8EDD = level._id_158D _id_037C::_id_8DA9( "barbed_wire_soft_lp", "aud_stop_barbed_wire_loops", 0.6, 0.25 );
            level._id_1DE8._id_60BD = level._id_158D _id_037C::_id_8DA9( "barbed_wire_med_lp", "aud_stop_barbed_wire_loops", 0.6, 0.25 );
            level._id_1DE8._id_4B15 = level._id_158D _id_037C::_id_8DA9( "barbed_wire_hard_lp", "aud_stop_barbed_wire_loops", 0.6, 0.25 );
        }

        if ( isdefined( level._id_1DE8._id_8EDD ) && isdefined( level._id_1DE8._id_60BD ) && isdefined( level._id_1DE8._id_4B15 ) )
        {
            level._id_1DE8._id_8EDD _meth_861B( level._id_1DE8._id_5F25, 0.05 );
            level._id_1DE8._id_60BD _meth_861B( level._id_1DE8._id_60BF, 0.05 );
            level._id_1DE8._id_4B15 _meth_861B( level._id_1DE8._id_4D3A, 0.05 );
        }

        thread _id_1594();
        thread _id_1587();
    }
}

_id_158F()
{
    if ( !isdefined( level._id_1DE8._id_3350 ) )
    {
        level notify( "aud_stop_barbed_wire_settle" );
        level notify( "aud_stop_barbed_wire_oneshot" );
        level notify( "aud_stop_barbed_wire_stress" );
        level._id_1DE8._id_3350 = level._id_158D _id_037C::_id_8DA2( "barbed_wire_dirt_drag_accent", "aud_stop_barbed_wire_drag_one_shot", 0, 1.0 );
    }
}

_id_1594()
{
    if ( level._id_11CB._id_1595 == 0 && level._id_1DE8._id_1592 != ( 0, 0, 0 ) && !isdefined( level._id_1DE8._id_64E6 ) )
    {
        level._id_11CB._id_1595 = 1;
        level._id_1DE8._id_64E6 = level._id_158D _id_037C::_id_8DA2( "barbed_wire_oneshot", "aud_stop_barbed_wire_moving_oneshot", 0.15, 2.0 );
        var_0 = _func_0A4( 1, 2 );
        wait( var_0 );
        level._id_11CB._id_1595 = 0;
    }

    wait 1.0;
}

_id_1587()
{
    if ( level._id_11CB._id_1588 == 0 && level._id_1DE8._id_1592 != ( 0, 0, 0 ) && !isdefined( level._id_1DE8._id_084F ) )
    {
        level._id_11CB._id_1588 = 1;
        level._id_1DE8._id_084F = level._id_158D _id_037C::_id_8DA2( "barbed_wire_accent", "aud_stop_barbed_wire_accent", 0.15, 1.2 );
        var_0 = _func_0A5( 3, 6 );
        wait( var_0 );
        level._id_11CB._id_1588 = 0;
    }

    wait 0.5;
}

_id_8C53()
{
    if ( !common_scripts\utility::_id_3C77( "flag_aud_move_barbed_wire" ) )
    {
        level notify( "aud_stop_barbed_wire_drag_one_shot" );
        level notify( "aud_stop_barbed_wire_accent" );
        level notify( "aud_stop_barbed_wire_moving_oneshot" );
        level._id_1DE8._id_8EDD _meth_861B( 0.0, 0.5 );
        level._id_1DE8._id_60BD _meth_861B( 0.0, 0.5 );
        level._id_1DE8._id_4B15 _meth_861B( 0.0, 0.5 );

        if ( !isdefined( level._id_1DE8._id_8747 ) && !isdefined( level._id_1DE8._id_9411 ) )
        {
            level._id_1DE8._id_8747 = level._id_158D _id_037C::_id_8DA2( "barbed_wire_settling_rocks", "aud_stop_barbed_wire_settle", 0, 1.0 );
            level._id_1DE8._id_9411 = level._id_158D _id_037C::_id_8DA2( "barbed_wire_oneshot", "aud_stop_barbed_wire_oneshot", 0, 1.0 );
            level._id_11CB._id_1597 = 1;
        }

        level._id_1DE8._id_8EDD notify( "aud_stop_barbed_wire_loops" );
        level._id_1DE8._id_60BD notify( "aud_stop_barbed_wire_loops" );
        level._id_1DE8._id_4B15 notify( "aud_stop_barbed_wire_loops" );
        thread _id_1598();
    }
}

_id_1598()
{
    level endon( "death" );
    level endon( "aud_barbed_wire_released" );

    while ( !common_scripts\utility::_id_3C77( "flag_aud_move_barbed_wire" ) )
    {
        if ( level._id_11CB._id_1596 == 0 && !isdefined( level._id_1DE8._id_945D ) )
        {
            level._id_11CB._id_1596 = 1;
            wait 0.1;
            level._id_1DE8._id_945D = level._id_158D _id_037C::_id_8DA2( "barbed_wire_stress", "aud_stop_barbed_wire_stress", 0.1, 1.2 );
            var_0 = _func_0A4( 1, 3 );
            wait( var_0 );
            level._id_11CB._id_1596 = 0;
        }

        wait 0.5;
    }
}

_id_7C1A()
{
    level notify( "aud_barbed_wire_released" );
    level._id_1DE8 = undefined;
    _id_037C::_id_8D95( "barbed_wire_release" );
    wait 2.0;
    _id_035B::_id_6270( "barbed_wire_submix" );
}

_id_12E7( var_0, var_1 )
{
    if ( var_0 == "wood" || var_0 == "concrete" || var_0 == "asphalt" || var_0 == "rock" || var_0 == "brick" || var_0 == "dirt" )
    {
        if ( var_1 == "wood" )
        {
            _id_037C::_id_8D98( "table_flip_pull_foley", 0.1 );
            _id_037C::_id_8D98( "table_flip_pull_wood", 0.1 );
            _id_037C::_id_8D98( "table_flip_wood_low", 0.4 );
            _id_037C::_id_8D98( "table_flip_debris_rear", 1.35 );
        }

        if ( var_1 == "metal" )
        {
            _id_037C::_id_8D95( "table_flip_pull_metal" );
            _id_037C::_id_8D98( "table_flip_pull_foley", 0.1 );
            _id_037C::_id_8D98( "table_flip_debris_rear", 1.35 );
        }
    }
}

_id_12E5( var_0, var_1 )
{
    if ( var_0 == "wood" || var_0 == "concrete" || var_0 == "asphalt" || var_0 == "rock" || var_0 == "brick" || var_0 == "dirt" )
    {
        if ( var_1 == "wood" )
        {
            _id_037C::_id_8D95( "table_flip_kick_foley" );
            _id_037C::_id_8D95( "table_flip_kick_wood" );
            _id_037C::_id_8D98( "table_flip_wood_low", 0.13 );
        }

        if ( var_1 == "metal" )
        {
            var_2 = _id_0362::_id_1490();
            _id_037C::_id_8D95( "table_flip_kick_foley" );
            _id_037C::_id_8D95( "table_flip_kick_metal" );

            if ( var_2 == "int_church_hall" )
                _id_037C::_id_8D95( "table_flip_props" );
        }
    }
}

_id_12E6( var_0, var_1 )
{
    var_2 = self;

    if ( var_0 == "wood" || var_0 == "concrete" || var_0 == "asphalt" || var_0 == "rock" || var_0 == "brick" || var_0 == "dirt" )
    {
        if ( var_1 == "wood" )
        {
            _id_035B::_id_626C( "table_flip_submix" );
            wait 0.1;
            _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_2.origin );
            wait 0.3;
            _id_0380::_id_2889( "table_flip_kick_wood_ai", undefined, var_2.origin );
            wait 0.13;
            _id_0380::_id_2889( "table_flip_wood_low_ai", undefined, var_2.origin );
            wait 3.0;
            _id_035B::_id_6270( "table_flip_submix" );
        }

        if ( var_1 == "metal" )
        {
            _id_035B::_id_626C( "table_flip_submix" );
            wait 0.1;
            _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_2.origin );
            wait 0.1;
            _id_0380::_id_2889( "table_flip_kick_metal_ai", undefined, var_2.origin );
            wait 3.0;
            _id_035B::_id_6270( "table_flip_submix" );
        }
    }
}

_id_8974()
{
    waitframe();
    _id_0293::_id_09CC( "flip_table", "aud_start_table_flip_npc_notetrack", ::_id_7167, "hotel_anna_recover_table_flip" );
    _id_0293::_id_09CC( "ndy_metal_table_01", "aud_start_table_flip_npc_notetrack", ::_id_7168, "bunker_table_flip" );
    _id_0293::_id_09CC( "flip_table", "aud_start_table_flip_npc_notetrack", ::_id_7169, "table_flip" );
    _id_0293::_id_09CC( "flip_table", "aud_start_table_flip_npc_notetrack", ::_id_716A, "rem_tower_table_flip" );
}

_id_7167( var_0 )
{
    _id_035B::_id_626C( "table_flip_submix" );
    _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_0.origin );
    wait 0.1;
    _id_0380::_id_2889( "table_flip_kick_wood_ai", undefined, var_0.origin );
    wait 0.33;
    _id_0380::_id_2889( "table_flip_wood_low_ai", undefined, var_0.origin );
    wait 3.0;
    _id_035B::_id_6270( "table_flip_submix" );
}

_id_7168( var_0 )
{
    _id_035B::_id_626C( "table_flip_submix" );
    _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_0.origin );
    wait 0.1;
    _id_0380::_id_2889( "table_flip_kick_metal_ai", undefined, var_0.origin );
    wait 3.0;
    _id_035B::_id_6270( "table_flip_submix" );
}

_id_7169( var_0 )
{
    _id_035B::_id_626C( "table_flip_submix" );
    _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_0.origin );
    wait 0.1;
    _id_0380::_id_2889( "table_flip_kick_wood_ai", undefined, var_0.origin );
    wait 0.33;
    _id_0380::_id_2889( "table_flip_wood_low_ai", undefined, var_0.origin );
    wait 3.0;
    _id_035B::_id_6270( "table_flip_submix" );
}

_id_716A( var_0 )
{
    _id_035B::_id_626C( "table_flip_submix" );
    _id_0380::_id_2889( "table_flip_kick_foley_ai", undefined, var_0.origin );
    wait 0.1;
    _id_0380::_id_2889( "table_flip_kick_wood_ai", undefined, var_0.origin );
    wait 0.33;
    _id_0380::_id_2889( "table_flip_wood_low_ai", undefined, var_0.origin );
    wait 3.0;
    _id_035B::_id_6270( "table_flip_submix" );
}

_id_1209( var_0 )
{
    var_1 = level.player.origin + ( 0, 0, 60 );

    if ( var_0 == "foliage" )
        _id_037C::_id_8D97( "movement_foliage", var_1, undefined, undefined, undefined, 0.25 );
    else
    {
        if ( var_0 == "mud" )
            return;

        if ( var_0 == "water" )
            _id_037C::_id_8D97( "diff_terrain_water_walk", var_1, "kill_diff_terrain_audio", undefined, 0.5, 0.5 );
        else
        {

        }
    }
}

_id_120A( var_0 )
{
    var_1 = level.player.origin + ( 0, 0, 60 );
    _id_035B::_id_626C( "difficult_terrain" );

    if ( var_0 == "foliage" )
    {
        level._id_11CB._id_2EFF = 1;
        _id_037C::_id_8D97( "movement_foliage", var_1, undefined, undefined, undefined, 0.15 );
    }
    else if ( var_0 == "mud" )
        level._id_11CB._id_2F00 = 1;
    else if ( var_0 == "water" )
        level._id_11CB._id_2F04 = 1;
}

_id_1208( var_0 )
{
    var_1 = level.player.origin + ( 0, 0, 60 );
    _id_035B::_id_6270( "difficult_terrain" );

    if ( var_0 == "foliage" )
    {
        level._id_11CB._id_2EFF = 0;
        _id_037C::_id_8D97( "diff_terrain_foliage_leaves", var_1, undefined, undefined, undefined, 0.25 );
    }
    else if ( var_0 == "mud" )
        level._id_11CB._id_2F00 = 0;
    else if ( var_0 == "water" )
    {
        level._id_11CB._id_2F04 = 0;
        _id_037C::_id_8D97( "diff_terrain_water_exit", var_1 );
        level notify( "kill_diff_terrain_audio" );
    }
}

_id_2F01()
{
    var_0 = 1;
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "foley", var_1, var_2 );

        switch ( var_1 )
        {
            case "walk":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "diff_terrain_foliage" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", "kill_diff_terrain_audio", undefined, var_0 );

                break;
            case "sprint":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "diff_terrain_foliage" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_sprint", "kill_diff_terrain_audio", undefined, var_0 );

                break;
            case "stationarycrouchscuff":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_scrape_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.15 );

                break;
            case "crouchscuff":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_scrape_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.15 );

                break;
            case "runscuff":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_scrape_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.15 );

                break;
            case "sprintscuff":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_scrape_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.15 );

                break;
            case "lightland":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_land_lt_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                {
                    _id_037C::_id_8D95( "diff_terrain_water_sprint", "kill_diff_terrain_audio", undefined, var_0, 0.5 );
                    _id_037C::_id_8D95( "diff_terrain_water_accent", "kill_diff_terrain_audio", undefined, var_0, 0.5 );
                }

                break;
            case "mediumland":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_land_med_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                {
                    _id_037C::_id_8D95( "diff_terrain_water_sprint", "kill_diff_terrain_audio", undefined, var_0 );
                    _id_037C::_id_8D95( "diff_terrain_water_accent", "kill_diff_terrain_audio", undefined, var_0 );
                }

                break;
            case "heavyland":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_land_hv_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                {
                    _id_037C::_id_8D95( "diff_terrain_water_sprint", "kill_diff_terrain_audio", undefined, var_0 );
                    _id_037C::_id_8D95( "diff_terrain_water_accent", "kill_diff_terrain_audio", undefined, var_0 );
                }

                break;
            case "crouchwalk":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "diff_terrain_foliage" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", "kill_diff_terrain_audio", undefined, var_0, 0.25 );

                break;
            case "crouchrun":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "diff_terrain_foliage" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", "kill_diff_terrain_audio", undefined, var_0, 0.25 );

                break;
            case "prone":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_prone_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.25 );

                break;
            case "jump":
                if ( isdefined( level._id_11CB._id_2EFF ) && level._id_11CB._id_2EFF == 1 )
                    _id_037C::_id_8D95( "step_jump_foliage_debris" );
                else if ( isdefined( level._id_11CB._id_2F00 ) && level._id_11CB._id_2F00 == 1 )
                {

                }
                else if ( isdefined( level._id_11CB._id_2F04 ) && level._id_11CB._id_2F04 == 1 )
                    _id_037C::_id_8D95( "diff_terrain_water_walk", undefined, undefined, undefined, 0.15 );

                break;
        }
    }
}

_id_3CD7( var_0 )
{
    var_1 = self;

    if ( var_0 == "yaw" )
        var_1 _id_037C::_id_8DA9( "wpn_flak38_yaw_wheel_lp", "kill_yaw_wheel_loop", 0.15, 0.25 );
    else
        var_1 _id_037C::_id_8DA9( "wpn_flak38_pitch_wheel_lp", "kill_pitch_wheel_loop", 0.15, 0.25 );
}

_id_3CD6( var_0 )
{
    var_1 = self;

    if ( var_0 == "yaw" )
    {
        level notify( "kill_yaw_wheel_loop" );

        if ( !common_scripts\utility::_id_3C77( "flag_flak_yaw_stop_lock" ) )
        {
            var_1 _id_037C::_id_8DA2( "wpn_flak38_yaw_wheel_stop" );
            common_scripts\utility::flag_set( "flag_flak_yaw_stop_lock" );
            wait 0.75;
            common_scripts\utility::_id_3C7B( "flag_flak_yaw_stop_lock" );
        }
    }
    else
    {
        level notify( "kill_pitch_wheel_loop" );

        if ( !common_scripts\utility::_id_3C77( "flag_flak_pitch_stop_lock" ) )
        {
            var_1 _id_037C::_id_8DA2( "wpn_flak38_pitch_wheel_stop" );
            common_scripts\utility::flag_set( "flag_flak_pitch_stop_lock" );
            wait 0.75;
            common_scripts\utility::_id_3C7B( "flag_flak_pitch_stop_lock" );
        }
    }
}

_id_3CD5( var_0 )
{
    var_1 = self;

    if ( var_0 == "yaw" )
    {
        level notify( "interrupt_yaw_stop" );

        if ( !common_scripts\utility::_id_3C77( "flag_flak_yaw_start_lock" ) )
        {
            var_1 _id_037C::_id_8DA2( "wpn_flak38_yaw_wheel_start", "kill_yaw_wheel_loop", undefined, 0.75 );
            common_scripts\utility::flag_set( "flag_flak_yaw_start_lock" );
            wait 0.75;
            common_scripts\utility::_id_3C7B( "flag_flak_yaw_start_lock" );
        }
    }
    else
    {
        level notify( "interrupt_pitch_stop" );

        if ( !common_scripts\utility::_id_3C77( "flag_flak_pitch_start_lock" ) )
        {
            var_1 _id_037C::_id_8DA2( "wpn_flak38_pitch_wheel_start", "kill_pitch_wheel_loop", undefined, 0.5 );
            common_scripts\utility::flag_set( "flag_flak_pitch_start_lock" );
            wait 0.75;
            common_scripts\utility::_id_3C7B( "flag_flak_pitch_start_lock" );
        }
    }
}

_id_9492()
{

}

_id_1234( var_0 )
{
    waitframe();
    _id_037C::_id_8D95( "wpn_flak38_plr_mount_a" );
}

_id_1235( var_0 )
{
    waitframe();
    _id_037C::_id_8D95( "wpn_flak38_plr_mount_b" );
}

_id_1236( var_0 )
{
    waitframe();
    _id_037C::_id_8D95( "wpn_flak38_plr_mount_c" );
}

_id_1233( var_0 )
{
    _id_037C::_id_8D95( "wpn_flak38_plr_dismount" );
}

_id_85D2()
{
    waitframe();
    _id_0293::_id_09CC( "player_world_body", "aud_ht_mg_plr_mount_bk", ::_id_1252, "hack_anim_string_single" );
    _id_0293::_id_09CC( "player_world_body", "aud_ht_mg_plr_mount_bk_alt", ::_id_1253, "hack_anim_string_single" );
    _id_0293::_id_09CC( "player_world_body", "aud_ht_mg_plr_mount_r", ::_id_1255, "hack_anim_string_single" );
    _id_0293::_id_09CC( "player_world_body", "aud_ht_mg_plr_mount_l", ::_id_1254, "hack_anim_string_single" );
    _id_0293::_id_09CC( "player_world_body", "aud_ht_mg_plr_exit_l", ::_id_1251, "hack_anim_string_single" );
}

_id_1252( var_0 )
{
    _id_035B::_id_626C( "halftrack_mg_mount" );
    _id_037C::_id_8D95( "wpn_halftrack_mg_mount_rear" );
    wait 3.5;
    _id_035B::_id_6270( "halftrack_mg_mount" );
}

_id_1253( var_0 )
{
    _id_035B::_id_626C( "halftrack_mg_mount" );
    _id_037C::_id_8D95( "wpn_halftrack_mg_mount_rear_alt" );
    wait 9;
    _id_035B::_id_6270( "halftrack_mg_mount" );
}

_id_1255( var_0 )
{
    _id_035B::_id_626C( "halftrack_mg_mount" );
    _id_037C::_id_8D95( "wpn_halftrack_mg_mount_side" );
    wait 2.5;
    _id_035B::_id_6270( "halftrack_mg_mount" );
}

_id_1254( var_0 )
{
    _id_035B::_id_626C( "halftrack_mg_mount" );
    _id_037C::_id_8D95( "wpn_halftrack_mg_mount_side" );
    wait 2.5;
    _id_035B::_id_6270( "halftrack_mg_mount" );
}

_id_1251( var_0 )
{
    wait 0.25;
    _id_035B::_id_626C( "halftrack_mg_mount" );
    _id_037C::_id_8D95( "wpn_halftrack_mg_exit" );
    wait 1.75;
    _id_035B::_id_6270( "halftrack_mg_mount" );
}

_id_6E08()
{
    var_0 = self;
    var_1 = [ "cob_gatgr_nachladen", "cob_gatgr_keinemunition", "cob_gatgr_brauchemehrmunition" ];
    var_2 = common_scripts\utility::random( var_1 );
    var_3 = 1000;
    var_4 = var_0.origin;
    var_5 = distance( level.player.origin, var_4 );

    if ( var_5 < var_3 )
    {
        if ( isdefined( var_0 ) && isalive( var_0 ) )
        {
            var_0 _id_037C::_id_8DA2( "pak38_npc_reload" );
            var_0 _id_037C::_id_8DA2( var_2 );
        }

        wait 1.3;

        if ( isdefined( var_0 ) && isalive( var_0 ) )
            var_0 _id_037C::_id_8DA2( "cob_gatgr_feuer" );
    }
}

_id_6E0F()
{
    var_0 = self;
    var_1 = 1000;
    var_2 = var_0.origin;
    var_3 = distance( level.player.origin, var_2 );

    if ( var_3 < var_1 )
    {
        if ( isdefined( var_0 ) && isalive( var_0 ) )
            var_0 _id_037C::_id_8DA2( "pak38_npc_reload" );
    }
}

_id_6E0B( var_0 )
{
    var_1 = self;
    var_2 = [ "cob_gatgs_neuesziel", "cob_gatgs_zielnichtgetroffen", "cob_gatgs_siekommenkannonebewegen", "cob_gatgs_schnellschnell", "cob_gatgs_loslos" ];
    var_3 = common_scripts\utility::random( var_2 );
    var_4 = 1000;
    var_5 = var_1.origin;
    var_6 = distance( level.player.origin, var_5 );

    if ( var_6 < var_4 )
    {
        if ( isdefined( var_1 ) && isalive( var_1 ) )
        {
            var_1 _id_037C::_id_8DA2( var_3 );
            var_0 _id_037C::_id_8D9A( "cob_gatgr_jawohl" );
        }
    }
}

_id_6E09()
{
    var_0 = self;
    var_1 = [ "cob_gatgs_jetzt", "cob_gatgs_hochheben", "cob_gatgs_hoch" ];
    var_2 = common_scripts\utility::random( var_1 );
    var_3 = 1000;
    var_4 = var_0.origin;
    var_5 = distance( level.player.origin, var_4 );

    if ( var_5 < var_3 )
    {
        wait 1;

        if ( isdefined( var_0 ) && isalive( var_0 ) )
        {
            var_0 _id_037C::_id_8DA2( "pak38_npc_pick_up_gun" );
            var_0 _id_037C::_id_8DA2( var_2 );
        }
    }
}

_id_6E0C( var_0, var_1, var_2 )
{
    var_3 = self;
    var_4 = [ "cob_gatgs_dreissiggradlinks", "cob_gatgs_zwanziggradrechts", "cob_gatgs_linkslinks", "cob_gatgs_linksschneller" ];
    var_5 = [ "cob_gatgs_nachrechts", "cob_gatgs_bewegung" ];
    var_6 = common_scripts\utility::random( var_4 );
    var_7 = common_scripts\utility::random( var_5 );
    var_8 = [ "cob_gatgr_links", "cob_gatgr_vestanden", "cob_gatgr_jawohl" ];
    var_9 = [ "cob_gatgr_vestanden", "cob_gatgr_rechts", "cob_gatgr_jawohl", "cob_gatgr_kanonewirdbewegt" ];
    var_10 = common_scripts\utility::random( var_8 );
    var_11 = common_scripts\utility::random( var_9 );
    var_12 = 1000;
    var_13 = var_3.origin;
    var_14 = distance( level.player.origin, var_13 );

    if ( var_14 < var_12 )
    {
        if ( var_0 == "ccw" )
        {
            var_1 _id_037C::_id_8DA2( var_6 );
            var_2 _id_037C::_id_8D9A( var_10, 1 );
        }

        if ( var_0 == "cw" )
        {
            var_1 _id_037C::_id_8DA2( var_7 );
            var_2 _id_037C::_id_8D9A( var_11, 1 );
        }
    }
}

_id_6E0D()
{
    var_0 = self;
    var_1 = [ "cob_gatgs_stop", "cob_gatgs_genauhier", "cob_gatgs_zurueckzurstellungen" ];
    var_2 = common_scripts\utility::random( var_1 );
    var_3 = [ "cob_gatgr_inpositition", "cob_gatgr_jawohl" ];
    var_4 = common_scripts\utility::random( var_3 );
    var_5 = 1000;
    var_6 = var_0.origin;
    var_7 = distance( level.player.origin, var_6 );

    if ( var_7 < var_5 )
    {
        var_0 _id_037C::_id_8DA2( var_2 );
        var_0 _id_037C::_id_8D9A( var_4, 0.75 );
        var_0 _id_037C::_id_8DA2( "pak38_npc_drop_gun" );
    }
}

_id_6E0E()
{
    var_0 = self;
    var_1 = 1000;
    var_2 = var_0.origin;
    var_3 = distance( level.player.origin, var_2 );

    if ( var_3 < var_1 )
        var_0 _id_037C::_id_8DA2( "pak38_npc_drop_gun" );
}

_id_6E0A( var_0 )
{
    var_1 = self;
    var_2 = [ "cob_gatgs_vorbereitenzumfeuern", "cob_gatgs_bereitzumfeuern" ];
    var_3 = common_scripts\utility::random( var_2 );
    var_4 = 1000;
    var_5 = var_1.origin;
    var_6 = distance( level.player.origin, var_5 );

    if ( var_6 < var_4 )
    {
        if ( var_0.size == 2 )
        {
            var_1 _id_037C::_id_8DA2( var_3 );
            wait 1.5;
            var_1 _id_037C::_id_8DA2( "cob_gatgr_feuer" );
        }
        else if ( var_0.size == 1 )
        {

        }
    }
}
