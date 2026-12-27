// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("player");

_id_7225()
{
    level._id_80C5["player_world_body"]["player_explosion_death_01"] = %player_death_vb_knock_back;
    level._id_80C5["player_world_body"]["player_death_fall_left_01"] = %player_death_vb_fall_left;
    level._id_80C5["player_world_body"]["player_death_fall_right_01"] = %player_death_vb_fall_right;
    level._id_80C5["player_world_body"]["player_medic_revive_left"] = %medic_rescue_left_vb;
    level._id_80C5["player_world_body"]["player_medic_revive_right"] = %medic_rescue_right_vb;
    level._id_80C5["player_world_body"]["player_self_revive_left"] = %player_self_revive_left_vb;
    level._id_80C5["player_world_body"]["player_self_revive_right"] = %player_self_revive_right_vb;
    precachemodel( "player_usa_infantry_world_body" );
    precachemodel( "player_usa_infantry_world_body_dead" );
    precachemodel( "player_usa_infantry_world_dismembered_leg_l" );
    precachemodel( "player_usa_infantry_world_dismembered_leg_r" );
    setdvarifuninitialized( "morale_revive_enabled", 1 );
    setdvarifuninitialized( "morale_revive_debug", 0 );
}

#using_animtree("generic_human");

_id_681E()
{
    level._id_60C0[0] = "sp_hd_barroso_org1";
    level._id_60C0[1] = "sp_hd_joyce_org1";
    level._id_60C0[2] = "sp_hd_sweeney_org1";
    level._id_60C0[3] = "sp_hd_tabassomi_org1";

    foreach ( var_1 in level._id_60C0 )
        precachemodel( var_1 );

    level._id_80CD["medic"] = "usa_infantryg_org1";
    level._id_80C8["medic"] = #animtree;
    level._id_80C5["medic"]["player_medic_revive_left"] = %medic_rescue_left_guy;
    level._id_80C5["medic"]["player_medic_revive_right"] = %medic_rescue_right_guy;
}

_id_AA81()
{
    common_scripts\utility::flag_init( "flag_disable_player_death_world_body" );
    level.player waittill( "death", var_0, var_1, var_2 );

    if ( isdefined( level.player._id_3197 ) && isdefined( var_0 ) && isdefined( level.player._id_5B3F ) && level.player._id_5B3F == var_0 )
        level.player _meth_8078( level.player._id_3197, "tag_player", 0, 180, 180, 180, 180, 1 );
    else if ( isdefined( level.player._id_3197 ) )
    {
        if ( isdefined( level.player._id_5B3F ) )
            level.player._id_5B3F _meth_813C();

        level.player._id_3197 _meth_805C();
    }

    if ( getdvarint( "player_death_world_body" ) && !common_scripts\utility::_id_3C77( "flag_disable_player_death_world_body" ) )
        _id_AA82( var_0, var_1, level.player.origin, 0 );
}

_id_AA85()
{
    level.player endon( "death" );
    var_0 = level.player.health;
    thread _id_2D61();

    for (;;)
    {
        self waittill( "damage", var_1, var_2, var_3, var_4, var_5 );

        if ( var_0 != level.player.health )
        {
            if ( level.player.health == 1 && _id_55F8() )
            {
                if ( isdefined( var_5 ) && var_5 == "MOD_TRIGGER_HURT" )
                {
                    if ( !level._id_2D62 && level.player.health == 1 )
                    {
                        level.player _meth_84C0( 0 );
                        self _meth_805A();
                    }
                }

                level.player common_scripts\utility::_id_379A( "revive_pending" );
                _id_AA82( var_2, var_5, var_4, 1 );
            }
        }
    }
}

_id_2D61()
{
    level.player endon( "death" );
    waittillframeend;
    level._id_2D62 = 0;
    var_0 = 0;

    for (;;)
    {
        var_1 = _id_55F8();

        if ( var_0 != var_1 )
        {
            if ( var_1 )
            {
                if ( level.player _meth_85F0() )
                    level._id_2D62 = 1;
                else
                    level.player _meth_84C0( 1 );
            }
            else if ( !level._id_2D62 )
                level.player _meth_84C0( 0 );
        }

        var_0 = var_1;
        waitframe();
    }
}

_id_AA82( var_0, var_1, var_2, var_3 )
{
    var_4 = level.player _meth_83F2();

    if ( isdefined( var_4 ) )
        return;

    self _meth_8237();
    self _meth_82DD( 0, 0.1 );
    var_5 = _func_082( self.origin, 16.0 );
    self setorigin( var_5 );
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;

    if ( var_3 == 0 && isdefined( var_1 ) && ( var_1 == "MOD_GRENADE" || var_1 == "MOD_GRENADE_SPLASH" || var_1 == "MOD_EXPLOSIVE" ) )
        var_7 = _id_3B7E( "player_explosion_death" );

    if ( !isdefined( var_7 ) )
    {
        if ( 1 )
            var_7 = _id_3B7F( "player_death_fall_", var_0 );

        if ( !isdefined( var_7 ) )
            var_7 = _id_3B7E( "player_death_fall_" );
    }

    if ( isdefined( var_7 ) )
    {
        var_6 = spawn( "script_origin", level.player.origin );
        var_6.angles = level.player.angles;
    }

    var_9 = _id_0321::_id_8F82( "player_world_body" );
    var_9 _meth_805C();
    var_9.origin = self.origin;
    var_6 _id_0293::_id_0E06( var_9, var_7 );
    var_10 = self.angles;

    if ( isdefined( var_0 ) )
    {
        var_11 = var_0.origin - level.player.origin;
        var_11 = ( var_11[0], var_11[1], 0.0 );
        var_10 = _func_0EA( var_11, _func_0E9( var_11, ( 0, 0, 1 ) ), ( 0, 0, 1 ) );
    }

    var_9.angles = var_10;
    _id_02FA::_id_898C( undefined, undefined, undefined, 0, undefined, undefined, 0 );
    self _meth_807B( var_9, "tag_player", 0, 0, 0 );
    var_12 = 0.05;
    common_scripts\utility::_id_2CBE( var_12, ::_meth_8078, var_9, "tag_player", 1, 30, 30, 30, 30, 1 );

    if ( var_3 )
        common_scripts\utility::_id_2CBE( var_12 + 0.05, ::_meth_8098, 0, 3.2, 1.6 );

    var_13 = 0.1;
    var_9 common_scripts\utility::_id_2CBE( var_13, ::_meth_805B );
    self _meth_848D();
    level.player _meth_80E6();
    var_14 = undefined;

    if ( isdefined( var_7 ) )
    {
        var_9._id_6C2C = var_6;
        var_9._id_2216 = var_7;

        if ( var_3 )
            var_14 = _func_2E2( var_9.origin, ( 100, 100, 100 ), ( 0, 0, 0 ), "axis" );

        var_6 _id_0293::_id_0E79( var_9, var_7 );
        var_9._id_6C2C = var_6;
        self notify( "death_anim_done" );
    }

    var_9 thread _id_5C7D( var_0 );

    if ( var_3 )
    {
        _id_AA86( var_9, var_6, var_7, var_0, var_1, var_2 );
        _func_2E4( var_14 );
    }

    self _meth_848C();
    self _meth_80E7();
}

_id_5C7D( var_0 )
{
    var_1 = common_scripts\utility::_id_8FFC();
    var_1.origin = level.player.origin;
    var_1.angles = level.player.angles;
    var_1.angles = ( var_1.angles[0], var_1.angles[1], self _meth_8181( "tag_player" )[2] );
    level.player _meth_8057();
    level.player _meth_8077( var_1, "tag_origin", 1 );
    var_2 = undefined;

    if ( isdefined( var_0 ) && _func_0C1( var_0 ) && _id_0321::_id_AA4D( var_0.origin, _func_0A7( 70 ) ) )
    {
        var_2 = vectortoangles( var_0.origin - var_1.origin );
        var_2 = ( var_2[0], var_2[1], var_1.angles[2] );
    }
    else if ( 0 )
    {
        var_3 = vectornormalize( ( 0, 0, 1 ) );
        var_4 = vectornormalize( anglestoforward( var_1.angles ) );
        var_2 = _func_10B( vectortoangles( var_4 ), vectortoangles( var_3 ), 0.1 );
    }
    else
    {
        var_5 = _func_0A5( 5.0, 15.0 );
        var_6 = _func_0A5( 5.0, 15.0 );

        if ( common_scripts\utility::_id_24A6() )
            var_5 = var_5 * -1.0;

        if ( common_scripts\utility::_id_24A6() )
            var_6 = var_6 * -1.0;

        var_7 = ( var_5, var_6, 0 );
        var_2 = _func_110( var_1.angles, var_7 );
    }

    var_1 _meth_82B8( var_2, 1.7, 0.85 );
}

_id_3B7E( var_0 )
{
    var_1 = [];

    foreach ( var_4, var_3 in level._id_80C5["player_world_body"] )
    {
        if ( issubstr( var_4, var_0 ) && !_func_2C2( var_3 ) )
            var_1[var_1.size] = var_4;
    }

    if ( var_1.size > 0 )
    {
        var_5 = randomint( var_1.size * 100000 );
        var_5 = int( var_5 / 100000 );
        var_6 = var_1[var_5];
        return var_6;
    }
    else
        return undefined;
}

_id_1F0D()
{
    if ( !isalive( self ) || self _meth_8196() || isdefined( self._id_059B ) && self._id_059B > 0 )
        return 0;
    else
        return 1;
}

_id_42FA( var_0, var_1 )
{
    var_2 = "medic_revive";

    if ( var_1 == "self" )
        var_2 = "self_revive";

    var_3 = undefined;

    if ( issubstr( var_0, "left" ) )
        var_3 = _id_3B7E( var_2 + "_left" );
    else if ( issubstr( var_0, "right" ) )
        var_3 = _id_3B7E( var_2 + "_right" );
    else if ( issubstr( var_0, "forward" ) )
        var_3 = _id_3B7E( var_2 + "_forward" );
    else if ( issubstr( var_0, "back" ) )
        var_3 = _id_3B7E( var_2 + "_back" );

    if ( !isdefined( var_3 ) )
    {
        if ( 1 )
            var_3 = _id_3B7F( "prefix" );
    }

    return var_3;
}

_id_55CE( var_0 )
{
    var_1 = var_0[0];

    if ( distancesquared( level.player.origin, var_1.origin ) < 90000.0 )
    {
        if ( level.player _meth_8214( var_1.origin, 65, 300 ) )
            return 1;
    }

    return 0;
}

_id_AA86( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;

    if ( 0 )
    {
        var_9 = common_scripts\utility::_id_8FFC();
        var_10 = anglestoforward( level.player _meth_8566() );
        var_9.origin = level.player geteye() + var_10 * 100.0;
        var_9._id_A01E = "morale_system_medic";
        var_9 thread _id_02DC::_id_924D( var_9, undefined, 2000.0, "revive_morale_action", "revive_timer_result", "x" );
        var_11 = gettime() + 2000.0;
        var_8 = 0;

        while ( gettime() < var_11 )
        {
            if ( _id_02FA::_id_7DCA() )
            {
                var_8 = 1;
                var_9 notify( "revive_morale_action", 1 );
                break;
            }

            waitframe();
        }
    }
    else
        var_8 = 1;

    if ( var_8 )
    {
        var_12 = "none";
        var_13 = _id_459A();

        if ( var_13.size == 0 )
        {
            var_12 = "self";
            var_6 = _id_42FA( var_2, var_12 );
        }
        else if ( var_13.size == 1 || _id_55CE( var_13 ) )
        {
            var_12 = "use_existing_ally";
            var_6 = _id_42FA( var_2, var_12 );
        }
        else
        {
            var_12 = "spawn_medic";
            var_6 = _id_42FA( var_2, var_12 );
        }

        if ( isdefined( var_6 ) )
        {
            var_14 = undefined;
            var_15 = 0;

            if ( var_12 == "self" )
                var_7 = [ var_0 ];
            else if ( var_12 == "use_existing_ally" )
            {
                var_14 = var_13[0];
                var_14._id_0EC7 = var_14._id_0EC4;
                var_14._id_0EC4 = "medic";

                if ( !isdefined( var_14._id_5F6E ) || !var_14._id_5F6E )
                {
                    var_15 = 1;
                    var_14 _id_0321::_id_5F6E( 1 );
                }

                if ( level.player _meth_8214( var_14.origin, 65, 300 ) )
                {
                    var_16 = var_14._id_010D;
                    var_14._id_00AE = 30;
                    var_17 = _func_082( level.player.origin, 16.0 );
                    var_14 _meth_81A2( var_17 );
                    var_14 common_scripts\utility::_id_A71A( 10.0, "goal" );

                    if ( isdefined( var_16 ) )
                        var_14 _meth_81A1( var_16 );
                }

                var_14 _meth_808C();
                var_7 = [ var_0, var_14 ];
            }
            else
            {
                var_14 = _id_0321::_id_8F82( "medic", var_1.origin );
                var_18 = _func_0A4( 1, level._id_60C0.size );
                var_14 attach( level._id_60C0[var_18] );
                var_19 = 0.3;
                var_14 common_scripts\utility::_id_2CBE( var_19, ::_meth_805B );
                var_7 = [ var_0, var_14 ];
            }

            level.player notify( "morale_tier_3_used", var_14 );
            var_20 = _func_2E2( var_0.origin, ( 50, 50, 50 ), ( 0, 0, 0 ), "allies" );
            var_1 _id_0293::_id_0E6E( var_7, var_6 );
            _func_2E4( var_20 );

            if ( var_12 == "use_existing_ally" || var_12 == "spawn_medic" )
            {
                var_14._id_0EC4 = var_14._id_0EC7;
                var_14._id_0EC7 = undefined;

                if ( var_15 )
                    var_14 _id_0321::_id_93D8();
            }

            if ( var_12 == "spawn_medic" )
                var_14 delete();
        }
        else
            _func_18C( "Player Revive requested, but no revive animations are set up" );

        self.health = level.player.maxhealth;
        level.player _meth_8099( 0 );
        _id_02FA::_id_898A();
        var_0._id_6C2C delete();
        var_0 delete();
        _id_0331::_id_4877();
        level.player common_scripts\utility::_id_3796( "revive_pending" );
        self _meth_848C();
        wait 2.0;
        self _meth_80E7();
    }
    else
    {
        level.player _meth_8099( 0 );
        self _meth_80E7();
        level.player _meth_84C0( 0 );
        level.player _meth_805A();
    }
}

_id_55F7()
{
    var_0 = level.player _meth_83F2();

    if ( isdefined( var_0 ) )
        return 0;

    var_1 = level.player _meth_8193();

    if ( isdefined( var_1 ) )
        return 0;

    var_2 = level.player _meth_85E2();

    if ( isdefined( var_2 ) )
        return 0;

    if ( !getdvarint( "player_death_world_body" ) )
        return 0;

    if ( !getdvarint( "morale_revive_enabled" ) )
        return 0;

    if ( common_scripts\utility::_id_3C77( "flag_disable_player_death_world_body" ) )
        return 0;

    return 1;
}

_id_459A()
{
    var_0 = _func_0CB( "allies" );
    var_1 = [];
    var_2 = [];
    var_3 = undefined;
    var_4 = undefined;

    foreach ( var_6 in var_0 )
    {
        if ( !var_6 _id_1F0D() )
            continue;

        var_7 = _func_211( var_6.origin, level.player.origin );

        if ( var_7 < 1000000.0 )
        {
            if ( level.player _meth_8214( var_6.origin, 65, 300 ) )
            {
                if ( !isdefined( var_3 ) || var_7 < var_3 )
                {
                    var_3 = var_7;
                    var_4 = var_1.size;
                }

                var_1[var_1.size] = var_6;
                continue;
            }

            var_2[var_2.size] = var_6;
        }
    }

    if ( var_1.size > 1 )
    {
        var_9 = var_1[0];
        var_1[0] = var_1[var_4];
        var_1[var_4] = var_9;
    }

    var_10 = common_scripts\utility::_id_0F73( var_1, var_2 );
    return var_10;
}

_id_55F8()
{
    return 0;
}

_id_3B7F( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = level.player.origin + ( 0, 0, 30 );
    var_4 = undefined;
    var_5 = [ "right", "left", "forward", "back" ];
    var_6 = [ anglestoright( level.player.angles ) * 60, anglestoright( level.player.angles ) * -1 * 60, anglestoforward( level.player.angles ) * 40, anglestoforward( level.player.angles ) * -1 * 40 ];
    var_7 = [];
    var_8 = -999.9;
    var_9 = undefined;

    for ( var_10 = 0; var_10 < var_5.size; var_10++ )
    {
        if ( isdefined( _id_3B7E( var_0 + var_5[var_10] ) ) )
        {
            var_11 = 0;
            var_4 = var_3 + var_6[var_10];
            var_12 = bullettrace( var_3, var_4, 1, self );
            var_13 = distance( var_3, var_12["position"] );

            if ( var_12["fraction"] >= 1.0 )
            {
                var_7[var_7.size] = var_5[var_10];
                var_11 = 1;
            }
            else if ( var_13 > var_8 )
            {
                var_8 = var_13;
                var_9 = var_5[var_10];
            }
        }
    }

    if ( var_7.size > 0 )
    {
        if ( isdefined( var_1 ) )
        {
            var_15 = vectornormalize( var_1.origin - level.player.origin );
            var_16 = vectornormalize( anglestoforward( level.player.angles ) );
            var_17 = vectornormalize( _func_234( var_15, level.player.angles ) );
            var_18 = _func_1E3( var_17[1], var_17[0] );

            if ( var_18 > 0 )
                var_2 = _id_3B7E( var_0 + "left" );
            else
                var_2 = _id_3B7E( var_0 + "right" );
        }
        else
        {
            var_19 = randomint( var_7.size );
            var_20 = var_7[var_19];
            var_2 = _id_3B7E( var_0 + var_20 );
        }
    }
    else
        var_2 = _id_3B7E( var_0 + var_9 );

    return var_2;
}
