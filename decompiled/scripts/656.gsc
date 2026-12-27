// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_0AAC()
{
    animscripts\shg_asm\blackboard::_id_177A( 1, "preferred_move_mode", "none" );
    animscripts\shg_asm\blackboard::_id_177A( 1, "grenade_throw_at_position", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_last_stand", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "smoke_grenade_type", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "accuracy_walk_multiplier", 0.85 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "accuracy_run_multiplier", 0.7 );
}

_id_0AAE()
{
    if ( !_func_0C1( self ) )
        return 0;

    if ( !isdefined( self._id_1075 ) )
        return 0;

    return getdvarint( "5485", 0 );
}

_id_0AD4( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "preferred_move_mode", var_0 );
}

_id_0AA6()
{
    return animscripts\shg_asm\blackboard::_id_1772( "preferred_move_mode" );
}

_id_0ACC( var_0 )
{
    self._id_15F2 = var_0;
}

_id_0AC2()
{
    self._id_15F2 = 1;
}

_id_0A68( var_0 )
{
    if ( !isalive( self ) )
        return;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55A2() )
        return;

    if ( isdefined( animscripts\shg_asm\blackboard::_id_1772( "grenade_throw_at_position" ) ) )
        return;

    animscripts\shg_asm\blackboard::_id_177C( "grenade_throw_at_position", var_0 );
    self _meth_8195( animscripts\shg_asm\soldier\grenade_throw_at_position::main, animscripts\shg_asm\soldier\grenade_throw_at_position::_id_0085, "grenade_throw_at_position" );
}

_id_0A69( var_0, var_1 )
{
    if ( !isalive( self ) )
        return;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55A2() )
        return;

    if ( isdefined( animscripts\shg_asm\blackboard::_id_1772( "grenade_throw_at_position" ) ) )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = "grenade_smoke_usa";

    animscripts\shg_asm\blackboard::_id_177C( "smoke_grenade_type", var_1 );
    animscripts\shg_asm\blackboard::_id_177C( "grenade_throw_at_position", var_0 );
    self _meth_8195( animscripts\shg_asm\soldier\grenade_throw_at_position::main, animscripts\shg_asm\soldier\grenade_throw_at_position::_id_0085, "grenade_throw_at_position" );
}

_id_0A9D()
{
    animscripts\shg_asm\blackboard::_id_177C( "force_last_stand", 1 );
}

_id_0AA4()
{
    return self._id_0B67._id_5B4C;
}

_id_0A80( var_0 )
{
    if ( !isdefined( var_0 ) || !var_0 )
        animscripts\shg_asm\soldier\common\shared::_id_309B();

    animscripts\shg_asm\soldier\common\aim_and_fire::_id_30E5();
}

_id_0ACE( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_106C( var_0 );
}

_id_4347()
{
    if ( _id_0AAE() )
        return self._id_0794._id_7587;
    else
        return self._id_0794._id_915E;
}

_id_0AD3( var_0 )
{
    animscripts\shg_asm\soldier\common\shared::_id_8561( var_0 );
}

_id_0AA5()
{
    return animscripts\shg_asm\soldier\common\shared::_id_42CB();
}

_id_0AC3()
{
    animscripts\shg_asm\soldier\common\shared::_id_8561( "none" );
}

_id_0AD5( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) && var_2 )
        _id_0A8E( 0 );

    var_3 = level._id_80C5[self._id_0EC4][var_0];

    if ( _func_0C0( var_3 ) )
    {
        if ( var_3.size > 0 )
            _id_0AB8( var_3[_func_0A4( 0, var_3.size )] );
    }
    else
        _id_0AB8( var_3 );
}

_id_0A79( var_0 )
{
    if ( isdefined( var_0 ) && var_0 )
        _id_0A8E( 1 );

    _id_0A78();
}

_id_0A8E( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "turns_enabled", var_0 );
}

_id_0AB8( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "run";

    _id_0AB7( var_1 + "_" + "forward", var_0 );
}

_id_0A78( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "run";

    _id_0A77( var_0 + "_" + "forward" );
}

_id_0AB7( var_0, var_1 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return;

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_0 ) )
        return;

    self._id_1075._id_0E2A[var_0] = var_1;
}

_id_0A77( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( isdefined( self._id_1075._id_0E2A[var_0] ) )
        self._id_1075._id_0E2A[var_0] = undefined;
}

_id_0A9C( var_0, var_1 )
{
    self._id_3DEF = "crouch";

    if ( isdefined( var_0 ) && var_0 )
        self._id_3DEF = "prone";

    self _meth_8195( animscripts\shg_asm\soldier\grenade_cower::_id_30BA, animscripts\shg_asm\soldier\grenade_cower::_id_0085, "force_grenade_cower" );

    if ( !isdefined( var_1 ) )
        var_1 = 4;

    wait( var_1 );
    self._id_3DEF = undefined;
}

_id_0A9E( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( var_0 )
        _id_0321::_id_0AAA();
    else
        _id_0321::_id_0B20();

    animscripts\shg_asm\blackboard::_id_177C( "force_smoke_behavior", var_0 );
}

_id_0AAF()
{
    return animscripts\shg_asm\blackboard::_id_1772( "force_smoke_behavior" );
}

_id_0A8D( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "sprint_enabled", var_0 );

    if ( var_0 )
    {
        if ( isdefined( var_1 ) )
            animscripts\shg_asm\blackboard::_id_177C( "sprint_min_distance", var_1 );
        else
            animscripts\shg_asm\blackboard::_id_177C( "sprint_min_distance", animscripts\shg_asm\soldier\common\shared::_id_4143() );
    }
}

_id_0A8C( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "reactions_enabled", var_0 );
}

_id_0A8B( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "combat_move_enabled", var_0 );
}

_id_0A9B( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "force_combat_walk", var_0 );
}

_id_0A9A( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "force_combat_run", var_0 );
}

_id_0A83( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "dont_shoot", var_0 );
}

_id_0AD6( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "force_suppressive_fire", var_0 );
}

_id_0ACF( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    animscripts\shg_asm\blackboard::_id_177C( "force_frantic", var_0 );
}

_id_0ABC( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 16;

    level thread _id_0597();
    var_4 = undefined;

    if ( isdefined( self._id_0ABB ) && isdefined( self._id_0ABB[var_0] ) )
    {
        var_4 = self._id_0ABB[var_0];
        var_4._id_4800 = var_1;
        var_4._id_2F15 = var_3 * var_3;

        if ( common_scripts\utility::_id_562E( var_4._id_6F42 ) )
            return;
    }

    if ( !isdefined( var_4 ) )
        var_4 = spawnstruct();

    var_4._id_378F = self;
    var_4.name = var_0;
    var_4._id_4800 = var_1;
    var_4._id_6F42 = 1;
    var_4._id_66A1 = undefined;
    var_4._id_2F15 = var_3 * var_3;

    if ( !isdefined( self._id_0ABB ) )
        self._id_0ABB = [];

    self._id_0ABB[var_0] = var_4;

    if ( !isdefined( level._id_0ABE ) )
    {
        level._id_0ABE = var_4;
        level._id_0ABF = var_4;
    }
    else
    {
        level._id_0ABF._id_66A1 = var_4;
        level._id_0ABF = var_4;
    }

    if ( common_scripts\utility::_id_562E( var_2 ) )
    {
        self waittillmatch( "ai_queue_path_find", var_4, var_0 );
        return var_4;
    }
}

_id_0597()
{
    if ( common_scripts\utility::_id_562E( level._id_0ABD ) )
        return;

    level notify( "ai_queue_path_find_thread" );
    level endon( "ai_queue_path_find_thread" );
    level._id_0ABD = 1;
    var_0 = 16;
    var_1 = var_0 * var_0;
    waittillframeend;

    for (;;)
    {
        var_2 = 0;

        if ( isdefined( level._id_0ABE ) )
        {
            var_3 = level._id_0ABE;
            level._id_0ABE = level._id_0ABE._id_66A1;

            if ( level._id_0ABF == var_3 )
                level._id_0ABF = undefined;

            var_3._id_66A1 = undefined;
            var_3._id_6F42 = undefined;

            if ( isdefined( var_3._id_378F ) )
            {
                if ( !isdefined( var_3._id_6EB7 ) || var_3._id_2F15 <= 0 || distancesquared( var_3._id_6EC3, var_3._id_378F.origin ) > var_3._id_2F15 || distancesquared( var_3._id_6ED2, var_3._id_4800 ) > var_3._id_2F15 )
                {
                    var_3._id_6EC3 = var_3._id_378F.origin;
                    var_3._id_6ED2 = var_3._id_4800;
                    var_3._id_6EB7 = var_3._id_378F _meth_857B( var_3._id_6EC3, var_3._id_6ED2 );
                    var_3._id_39D8 = !isdefined( var_3._id_6EB7 ) || var_3._id_6EB7.size == 0 || distancesquared( var_3._id_6EB7[var_3._id_6EB7.size - 1], var_3._id_6ED2 ) > _func_0DA( var_0 );
                    var_2 = 1;
                }

                var_3._id_378F notify( "ai_queue_path_find", var_3.name, var_3 );
            }
        }

        if ( var_2 )
            waitframe();

        if ( !isdefined( level._id_0ABE ) )
        {
            level._id_0ABD = undefined;
            return;
        }
    }
}

_id_0ADC( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_8EBD ) )
        level._id_8EBD = [];

    if ( !isdefined( var_1 ) )
        var_1 = 0.8;

    if ( !isdefined( var_2 ) )
        var_2 = 2.0;

    if ( var_2 < 0 )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 4.0;

    if ( var_3 < var_2 )
        var_3 = var_2;

    if ( !isdefined( var_4 ) )
        var_4 = "sniper_glint";

    if ( !isdefined( var_5 ) )
        var_5 = "tag_flash";

    level._id_8EBD[var_0] = spawnstruct();
    level._id_8EBD[var_0]._id_47D2 = var_4;
    level._id_8EBD[var_0]._id_3F81 = var_5;
    level._id_8EBD[var_0]._id_2CC0 = var_1;
    level._id_8EBD[var_0]._id_2CE7 = var_2;
    level._id_8EBD[var_0]._id_2CE6 = var_3;
}

_id_0AA3( var_0 )
{
    var_1 = var_0 + "_enabled";
    return animscripts\shg_asm\blackboard::_id_1772( var_1 );
}

_id_0ACD( var_0, var_1 )
{
    var_2 = var_0 + "_enabled";
    var_3 = animscripts\shg_asm\blackboard::_id_1772( var_2 );
    animscripts\shg_asm\blackboard::_id_177C( var_2, var_1 );
    return var_3;
}

_id_0AD0( var_0 )
{
    _id_0ACD( "hero_last_stand", var_0 );

    if ( !var_0 )
        self notify( "hls_trigger_revive" );
}

_id_6F7A()
{
    var_0 = "TAG_EYE";
    self endon( "death" );
    self notify( "stop personal effect" );
    self endon( "stop personal effect" );

    while ( isdefined( self ) )
    {
        waitframe();

        if ( !isdefined( self ) )
            break;

        if ( isdefined( self._id_0794 ) && isdefined( self._id_0794._id_64B0 ) && self._id_0794._id_64B0 == "stop" )
        {
            if ( isdefined( self._id_571E ) && self._id_571E == 1 )
                continue;

            _func_147( level._effect["cold_breath"], self, var_0 );
            wait( 2.5 + _func_0A3( 3 ) );
            continue;
        }

        wait 0.5;
    }
}

_id_6F7C()
{
    self notify( "stop personal effect" );
}

_id_6F7B()
{
    self endon( "death" );
    self notify( "stop personal effect" );
    self endon( "stop personal effect" );

    for (;;)
    {
        self waittill( "spawned", var_0 );

        if ( _id_0321::_id_8FA3( var_0 ) )
            continue;

        var_0 thread _id_6F7A();
    }
}

_id_843A( var_0 )
{
    if ( var_0 == "cover" )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
            return;

        if ( common_scripts\utility::_id_3798( "stealth_enabled" ) && common_scripts\utility::_id_3794( "stealth_enabled" ) )
            return;
    }

    self._id_0057 = var_0;
}

_id_0ACA( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "aim_at_target", var_0 );
}

_id_0A76()
{
    animscripts\shg_asm\blackboard::_id_177C( "aim_at_target", undefined );
}

_id_0AD2( var_0 )
{
    if ( _func_0C1( self ) )
    {
        if ( var_0 )
            animscripts\shg_asm\blackboard::_id_177C( "headtrack_script_override", level.player );
        else
            animscripts\shg_asm\blackboard::_id_177C( "headtrack_script_override", undefined );
    }

    animscripts\shg_asm\soldier\common\shared::_id_8516( var_0 );
}

_id_0AD1( var_0, var_1 )
{
    if ( _func_0C1( self ) )
    {
        if ( var_1 )
            animscripts\shg_asm\blackboard::_id_177C( "headtrack_script_override", var_0 );
        else
            animscripts\shg_asm\blackboard::_id_177C( "headtrack_script_override", undefined );
    }

    animscripts\shg_asm\soldier\common\shared::_id_8515( var_0, var_1 );
}

_id_0ACB( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_106F( var_0 );
}
