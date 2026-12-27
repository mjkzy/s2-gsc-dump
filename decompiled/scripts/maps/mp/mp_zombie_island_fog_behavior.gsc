// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level thread maps\mp\_utility::_id_6F74( ::monitor_fog_shots );
    level thread maps\mp\_utility::_id_6F74( ::monitor_reload );
    level thread maps\mp\_utility::_id_6F74( ::monitor_grenades );
    level thread _id_0547::perzombiethread( ::fog_turn_zombies_passive_thread );
    _id_053C::humanoid_passive_register_wakeup_func( ::activate_passive_fog_zombie );
    level.passive_wakeup_range_func = ::override_fog_passive_wakeup_range;
}

set_foggy_passive_behavior( var_0 )
{
    level.zmb_island_foggy_passive_behavior_enabled = var_0;
}

override_fog_passive_wakeup_range()
{
    var_0 = self;
    var_1 = undefined;

    if ( island_fog_is_active() )
        var_1 = var_0 can_see_a_player();
    else
        var_1 = _id_053C::humanoid_passive_default_should_wakeup_range();

    return var_1;
}

activate_passive_fog_zombie()
{
    var_0 = self;

    for (;;)
    {
        if ( common_scripts\utility::_id_562E( level.zmb_fog_passive_lock ) )
        {

        }
        else
        {
            if ( _id_0547::_id_5565( level.zmb_island_foggy_passive_behavior_enabled, 0 ) )
            {
                var_0 _id_053C::_id_4F7F( "passive behavior disabled for this objective" );
                return;
            }

            if ( isdefined( var_0._id_3043 ) || isdefined( var_0._id_1928 ) )
            {
                var_0 _id_053C::_id_4F7F( "jack-in-boxes or bossWaitingPoint" );
                return;
            }

            if ( var_0 _id_053C::humanoid_has_valid_targets() )
            {
                if ( !var_0 is_in_a_fog_filled_zone() )
                {
                    wait( _func_0A5( 1, 3 ) );
                    var_0 _id_053C::_id_4F7F( "fog doesnt exist here" );
                    return;
                }

                if ( common_scripts\utility::_id_562E( self.is_boss_buffed ) )
                {
                    var_0 _id_053C::_id_4F7F( "woken by boss assassin" );
                    return;
                }

                if ( !island_fog_is_active() )
                {
                    wait( _func_0A5( 1, 3 ) );
                    var_0 _id_053C::_id_4F7F( "fog hasnt left" );
                    return;
                }
            }
        }

        wait 1;
    }
}

fog_turn_zombies_passive_thread()
{
    var_0 = self;
    var_0 endon( "death" );

    if ( !common_scripts\utility::_id_0F79( [ "zombie_generic", "zombie_exploder", "zombie_heavy", "zombie_berserker" ], var_0._id_0A4B ) )
        return;

    thread maps\mp\mp_zombie_island_fog_zones::run_fog_callbacks( undefined, 1 );
    self.custom_passive_action = ::zombie_passive_with_turns;
    var_1 = 0.125;
    var_2 = int( 20 * var_1 );

    for (;; wait( var_1 ) )
    {
        if ( common_scripts\utility::_id_3794( "zombie_passive" ) )
        {

        }
        else if ( _id_0547::_id_5565( level.zmb_island_foggy_passive_behavior_enabled, 0 ) )
        {

        }
        else
        {
            if ( isdefined( self.passive_activation_time_ms ) )
            {
                var_4 = ( gettime() - self.passive_activation_time_ms ) / 1000;

                if ( var_4 < 13.5 )
                    continue;
            }

            if ( !is_in_a_fog_filled_zone() )
            {

            }
            else if ( !island_fog_is_active() )
            {

            }
            else if ( common_scripts\utility::_id_562E( self.is_boss_buffed ) )
            {

            }
            else if ( !island_fog_is_settled_long_enough() )
            {

            }
            else if ( can_see_a_player() )
            {

            }
            else if ( !has_entered_playable_area() )
            {

            }
            else if ( !is_allowed_to_go_passive() )
            {

            }
            else
            {
                if ( common_scripts\utility::_id_562E( self.woken_by_player_aggro ) )
                {
                    var_5 = 0;
                    var_6 = 512;
                    var_7 = _func_0DA( var_6 );

                    foreach ( var_9 in level.players )
                    {
                        if ( distancesquared( self.origin, var_9.origin ) > var_7 )
                            continue;

                        if ( !_id_053C::humanoid_is_valid_target( var_9 ) )
                            continue;

                        var_5 = 1;
                        break;
                    }

                    if ( var_5 )
                        continue;
                }

                common_scripts\utility::_id_379A( "zombie_passive" );
            }
        }
    }
}

zombie_passive_with_taunt_wakeup()
{
    self endon( "death" );
    self endon( "assassin_awoken" );
    var_0 = maps\mp\agents\_scripted_agent_anim_util::_id_434D( "idle_noncombat" );
    var_1 = maps\mp\agents\_scripted_agent_anim_util::_id_7A35( var_0 );
    self _meth_839C( "anim deltas" );
    self _meth_839B( "face angle abs", self.angles );

    for (;;)
        maps\mp\agents\_scripted_agent_anim_util::_id_71FA( var_0, var_1, 1.0, "idle_anim" );
}

zombie_passive_with_turns()
{
    self endon( "zombie_passive" );
    self endon( "death" );

    for (;;)
    {
        var_0 = maps\mp\agents\_scripted_agent_anim_util::_id_434D( "idle_noncombat_turn" );
        var_1 = maps\mp\agents\_scripted_agent_anim_util::_id_7A35( var_0 );
        self _meth_839C( "anim deltas" );
        self _meth_839B( "face angle abs", self.angles );
        maps\mp\agents\_scripted_agent_anim_util::_id_71FA( var_0, var_1, 1.0, "idle_anim" );
        maps\mp\agents\_scripted_agent_anim_util::_id_8410( "idle_noncombat" );
        wait( randomint( 4 ) + 4 );
    }
}

is_in_a_fog_filled_zone()
{
    return common_scripts\utility::_id_562E( self.isinfogzone );
}

is_allowed_to_go_passive()
{
    return !_id_0547::_id_5565( self.isobjectiveexemptfromfog, 1 ) && !_id_053C::is_passive_exempt();
}

has_entered_playable_area()
{
    return _id_0547::_id_4B2C() && !is_in_anti_passive_zone();
}

island_fog_is_thick()
{
    return common_scripts\utility::_id_562E( level.island_fog_is_thick );
}

island_fog_is_active()
{
    return maps\mp\mp_zombie_island_ee_fog_manager::get_is_fog_active();
}

island_fog_is_settled_long_enough()
{
    return isdefined( level.island_fog_settle_time ) && level.island_fog_settle_time > 4.3;
}

is_in_anti_passive_zone()
{
    var_0 = getentarray( "zmi_anti_passive_zone", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( self istouching( var_2 ) )
            return 1;
    }

    return 0;
}

monitor_fog_shots()
{
    var_0 = self;
    var_0 endon( "disconnect" );

    for (;;)
    {
        var_0 waittill( "weapon_fired", var_1 );

        if ( !issubstr( var_1, "austen_pap_zm" ) )
        {
            var_0 alarm_fog_zombies( 900 );
            continue;
        }

        waitframe();
    }
}

monitor_reload()
{
    var_0 = self;
    var_0 endon( "disconnect" );

    for (;;)
    {
        var_0 waittill( "reload_start" );
        var_0 alarm_fog_zombies( 500 );
    }
}

monitor_grenades()
{
    var_0 = self;
    var_0 endon( "disconnect" );

    for (;;)
    {
        var_0 waittill( "grenade_fire", var_1, var_2 );
        var_1 thread projectile_alarm_fog_zombies();
    }
}

projectile_alarm_fog_zombies()
{
    var_0 = self;
    var_0 waittill( "explode", var_1 );
    var_2 = spawn( "script_model", var_1 );
    var_2 setmodel( "tag_origin" );
    var_2 thread delete_after( 1.7 );
    var_0 alarm_fog_zombies( 2250.0, var_1, var_2 );
}

delete_after( var_0 )
{
    wait( var_0 );
    self delete();
}

alarm_fog_zombies( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = self.origin;

    var_3 = _id_0547::_id_408F();
    var_4 = _func_0DA( var_0 );

    foreach ( var_6 in var_3 )
    {
        if ( _id_0547::_id_5565( var_6._id_0A4B, "zombie_assassin" ) )
            var_6 maps\mp\zombies\zombie_assassin::assassin_notify_gunshot();

        if ( !var_6 common_scripts\utility::_id_3794( "zombie_passive" ) )
            continue;

        if ( distancesquared( var_6.origin, var_1 ) > var_4 )
            continue;

        if ( isdefined( var_2 ) && !isdefined( var_6._id_1928 ) && var_6 common_scripts\utility::_id_3794( "zombie_passive" ) )
            var_6._id_1928 = var_2;
        else if ( !var_6 _id_053C::humanoid_has_valid_targets() )
            continue;

        if ( isplayer( self ) )
            var_6.woken_by_player_aggro = 1;

        var_6 thread _id_053C::_id_4F7F( "fog alarmed", 0 );
    }
}

can_see_a_player()
{
    var_0 = self gettagorigin( "j_head" );

    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = self _meth_8181( "j_head" );
    var_2 = anglestoright( var_1 );

    foreach ( var_4 in level.players )
    {
        if ( !_id_053C::humanoid_is_valid_target( var_4 ) )
            continue;

        if ( distance( self.origin, var_4.origin ) > 96 )
            continue;

        if ( !maps\mp\_utility::findisfacingvectors( var_0, var_2, var_4.origin, 30 ) )
            continue;

        var_5 = var_4 _meth_81D8( var_0, self );

        if ( var_5 != 1 )
            continue;

        return 1;
    }

    return 0;
}
