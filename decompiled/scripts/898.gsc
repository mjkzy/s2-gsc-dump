// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7683()
{
    _id_1169();
    thread init();
}

_id_1169()
{
    if ( getdvarint( "sm_enable" ) && getdvar( "r_zfeather" ) != "0" )
        level._effect["_attack_heli_spotlight"] = loadfx( "vfx/test/test_fx" );
    else
        level._effect["_attack_heli_spotlight"] = loadfx( "vfx/test/test_fx" );
}

init()
{
    if ( isdefined( level._id_119E ) )
        return;

    while ( !isdefined( level._id_3FD4 ) )
        waitframe();

    if ( !isdefined( level._id_267A ) )
        level._id_267A = [];

    if ( !isdefined( level._id_267A["25"] ) )
        level._id_267A["25"] = _func_0A7( 25 );

    if ( !isdefined( level._id_267A["35"] ) )
        level._id_267A["35"] = _func_0A7( 35 );

    if ( !isdefined( level._id_11A6 ) )
        level._id_11A6 = 3500;

    if ( !isdefined( level._id_11A2 ) )
        level._id_11A2 = 0;

    if ( !isdefined( level._id_11A0 ) )
        level._id_11A0 = _func_0A7( 30 );

    level._id_119E = 1;
    level._id_11A3 = 3;
    level._id_11A7 = 6;
    level._id_11A4 = 3;

    switch ( level._id_3FD4 )
    {
        case 0:
            level._id_11A5 = 9;
            level._id_11A8 = 1;
            break;
        case 1:
            level._id_11A5 = 7;
            level._id_11A8 = 2;
            break;
        case 2:
            level._id_11A5 = 5;
            level._id_11A8 = 3;
            break;
        case 3:
            level._id_11A5 = 3;
            level._id_11A8 = 5;
            break;
    }
}

_id_9192( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "kill_heli";

    var_1 = _id_0323::_id_901B( var_0 );
    var_1 = _id_1701( var_1 );
    return var_1;
}

_id_1701( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 endon( "heli_players_dead" );

    if ( level._id_3FD4 == 0 || level._id_3FD4 == 1 )
    {
        var_2 = spawn( "script_origin", var_0.origin + ( 0, 0, -20 ) );
        var_2 _meth_8055( var_0 );
        var_0 thread common_scripts\utility::_id_2D18( var_2 );
        var_3 = undefined;

        if ( level._id_3FD4 == 0 )
            var_3 = 2800;
        else
            var_3 = 2200;

        if ( !isdefined( var_0._id_66E2 ) )
        {
            var_0._id_11C9 = _func_195( var_2, var_3, 10000, level.player );

            if ( _id_0321::_id_554E() )
                var_0._id_11CA = _func_195( var_2, var_3, 10000, level._id_73AB );
        }
    }

    var_0 _meth_81B0();
    var_0._id_92E0 = spawn( "script_origin", var_0.origin );
    var_0 thread common_scripts\utility::_id_2D18( var_0._id_92E0 );

    if ( !isdefined( var_0._id_22F2 ) )
        var_0._id_22F2 = 0;

    var_0._id_0C2B = 1;
    var_0._id_3C39 = 0;
    var_0._id_64E3 = 1;
    var_0._id_57F8 = 0;
    var_0._id_4C7D = undefined;
    var_0 thread _id_67F2();
    var_0 thread _id_67F3();
    thread _id_5A0F( var_0, var_1 );
    var_0._id_9FA3 = undefined;
    var_0 _id_4C73();
    var_0 thread _id_2E4C();

    switch ( var_0._id_01C8 )
    {
        case "ny_harbor_hind":
        case "hind_blackice":
        case "hind":
            var_0._id_9FA3 = "default";
            break;
        case "mi28":
        case "nh90":
        case "mi17":
            var_0._id_9FA3 = "default";
            break;
        case "apache":
            var_0._id_9FA3 = "default";
            break;
        case "littlebird_spotlight":
        case "littlebird":
            var_0 _meth_8294( 90, 30, 20 );
            var_0 _meth_8296( 40, 40 );
            var_0 _meth_824A( 100, 20, 5 );
            var_0 _id_896C();
            break;
        default:
            break;
    }

    var_0._id_3885 = var_0._id_9825;

    if ( isdefined( var_0._id_8293 ) && var_0._id_8293 == 1 && !isdefined( var_0._id_9112 ) )
        var_0 thread _id_4C89( undefined, 1 );

    var_0 thread _id_1168();
    return var_0;
}

_id_2E4C()
{
    foreach ( var_1 in level.players )
        var_1 _id_0321::_id_098B( _id_0321::_id_A745, "death" );

    _id_0321::_id_30FE();
    self notify( "heli_players_dead" );
}

_id_4C73()
{
    var_0 = undefined;
    var_1 = undefined;

    switch ( self._id_01C8 )
    {
        case "ny_harbor_hind":
        case "hind_blackice":
        case "hind":
            var_1 = 600;
            var_0 = -100;
            break;
        case "mi28":
        case "nh90":
        case "mi17":
            var_1 = 600;
            var_0 = -100;
            break;
        case "apache":
            var_1 = 600;
            var_0 = -100;
            break;
        case "littlebird_spotlight":
        case "littlebird":
            var_1 = 600;
            var_0 = -204;
            break;
        default:
            break;
    }

    self._id_9825 = spawn( "script_origin", self.origin );
    self._id_9825.angles = self.angles;
    self._id_9825.origin = self.origin;
    var_2 = spawnstruct();
    var_2.entity = self._id_9825;
    var_2._id_3E3E = var_1;
    var_2._id_A08C = var_0;
    var_2 _id_0321::_id_9C88();
    self._id_9825 _meth_8055( self );
    self._id_9825 thread _id_4C72( self );
}

_id_43AD()
{
    if ( isdefined( self._id_9F96 ) )
        return self._id_9F96;

    _id_896C();
    return self._id_9F96;
}

_id_896C()
{
    self._id_9FA3 = "miniguns";
    self._id_6208 = 0;
    self._id_3C38 = 0;

    if ( !isdefined( self._id_615C ) )
        return;

    self._id_9F96 = self._id_615C;
    common_scripts\utility::_id_0FB2( self._id_9F96, ::_id_5DD7, self );
}

_id_4C72( var_0 )
{
    var_0 common_scripts\utility::_id_A732( "death", "crash_done" );

    if ( isdefined( self ) )
        self delete();
}

_id_91C0( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "kill_heli";

    var_2 = _id_0323::_id_901B( var_0 );
    var_2._id_92E0 = spawn( "script_origin", var_2.origin );
    var_2 thread common_scripts\utility::_id_2D18( var_2._id_92E0 );
    var_2._id_22F2 = 1;
    var_2._id_0C2B = 1;
    var_2._id_3C39 = 0;
    var_2 thread _id_67F2();
    var_2 thread _id_67F3();
    thread _id_5A0F( var_2, var_1 );
    return var_2;
}

_id_5A0F( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        var_0 = _id_0323::_id_901B( "kill_heli" );
        var_0._id_0C2B = 1;
        var_0._id_3C39 = 0;
        var_0 thread _id_67F2();
        var_0 thread _id_67F3();
    }

    var_2 = undefined;

    if ( !isdefined( var_0.script_airspeed ) )
        var_2 = 40;
    else
        var_2 = var_0.script_airspeed;

    if ( !isdefined( level._id_373A ) )
        level._id_373A = 0;

    if ( !isdefined( level._id_253F ) )
        level._id_253F = 0;

    if ( !isdefined( level._id_3739 ) )
        level._id_3739 = 0;

    level._id_116A = undefined;
    var_3 = getentarray( "attack_heli_safe_volume", "script_noteworthy" );

    if ( var_3.size > 0 )
        level._id_116A = var_3;

    if ( !level._id_373A )
        thread _id_2E98( var_0 );

    if ( !isdefined( var_0._id_4C9A ) )
    {
        switch ( var_0._id_01C8 )
        {
            case "mi28":
            case "nh90":
            case "mi17":
                _func_08D( var_0, ( 0, 0, -80 ) );
                break;
            case "ny_harbor_hind":
            case "hind_blackice":
            case "hind":
                _func_08D( var_0, ( 0, 0, -96 ) );
                break;
            case "apache":
                _func_08D( var_0, ( 0, 0, -96 ) );
                break;
            case "littlebird_spotlight":
            case "littlebird":
                _func_08D( var_0, ( 0, 0, -80 ) );
                break;
            default:
                break;
        }

        _func_098( var_0, 1 );
    }

    var_0 thread _id_4C6D();
    var_0 thread _id_4C6F();
    var_0 endon( "death" );
    var_0 endon( "heli_players_dead" );
    var_0 endon( "returning_home" );
    var_0 _meth_8262( "turret_attackheli" );

    if ( !isdefined( var_0._id_22F2 ) )
        var_0._id_22F2 = 0;

    if ( !var_0._id_22F2 )
    {
        var_0 _meth_8254( 100 );

        if ( !isdefined( var_0._id_3251 ) )
            var_0 waittill( "reached_dynamic_path_end" );
    }
    else
    {
        var_0 _meth_8254( 500 );
        var_0 waittill( "near_goal" );
    }

    var_0 thread _id_4C80();

    if ( var_0._id_22F2 )
        var_0 thread _id_4C6A( var_1, var_2 );
    else
        var_0 thread _id_4C7A( var_2 );
}

_id_4C6A( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "attack_heli_circle_node";

    var_2 = getentarray( var_0, "targetname" );

    if ( !isdefined( var_2 ) || var_2.size < 1 )
        var_2 = common_scripts\utility::_id_46B7( var_0, "targetname" );

    var_3 = self;
    var_3 endon( "stop_circling" );
    var_3 endon( "death" );
    var_3 endon( "returning_home" );
    var_3 endon( "heli_players_dead" );

    for (;;)
    {
        var_3 _meth_8280( var_1, var_1 / 4, var_1 / 4 );
        var_3 _meth_8254( 100 );
        var_4 = _id_0321::_id_4104( var_3.origin );
        var_5 = var_4.origin;
        var_3 _meth_8260( var_4 );
        var_6 = common_scripts\utility::_id_4461( var_5, var_2 );
        var_7 = getentarray( var_6.target, "targetname" );

        if ( !isdefined( var_7 ) || var_7.size < 1 )
            var_7 = common_scripts\utility::_id_46B7( var_6.target, "targetname" );

        var_8 = var_7[randomint( var_7.size )];
        var_3 _meth_8255( var_8.origin, 1 );
        var_3 waittill( "near_goal" );

        if ( !isdefined( var_4._id_554D ) )
        {
            wait 1;
            wait( _func_0A5( 0.8, 1.3 ) );
        }
    }
}

_id_4C7A( var_0 )
{
    self endon( "death" );
    var_1 = getentarray( "kill_heli_spot", "targetname" );
    var_2 = self;
    var_3 = common_scripts\utility::_id_4461( var_2.origin, var_1 );
    var_4 = var_3;
    var_2 endon( "death" );
    var_2 endon( "returning_home" );
    var_2 endon( "heli_players_dead" );
    var_5 = undefined;

    for (;;)
    {
        waitframe();
        var_2 _meth_8280( var_0, var_0 / 2, var_0 / 10 );
        var_2 _meth_8254( 100 );
        var_6 = _id_0321::_id_4104( var_2.origin );
        var_7 = var_6.origin;

        if ( var_3 == var_4 && var_2._id_57F8 )
        {
            var_8 = _id_41EF( var_2, var_3, var_1, var_6, var_7 );
            var_3 = common_scripts\utility::_id_4461( var_7, var_8 );
        }

        var_2 _meth_8255( var_3.origin, 1 );
        var_2._id_64E3 = 1;
        var_6 = _id_0321::_id_4104( var_2.origin );

        if ( isdefined( self._id_3885 ) && isdefined( self._id_3885.classname ) && self._id_3885.classname == "script_origin" )
            var_5 = var_6;
        else if ( isdefined( self._id_3885 ) )
            var_5 = self._id_3885;
        else
            var_5 = self._id_9825;

        var_2 _meth_8260( var_5 );
        var_2 waittill( "near_goal" );
        var_2._id_64E3 = 0;

        if ( !_id_0321::_id_554E() )
        {
            if ( level._id_3FD4 == 0 || level._id_3FD4 == 1 )
            {
                while ( _id_72BE( var_2 ) )
                    wait 0.5;

                wait 3;
            }
        }

        var_6 = _id_0321::_id_4104( var_2.origin );
        var_7 = var_6.origin;
        var_8 = _id_41EF( var_2, var_3, var_1, var_6, var_7 );
        var_8[var_8.size] = var_3;
        var_4 = var_3;
        var_9 = common_scripts\utility::_id_4461( var_7, var_1 );
        var_10 = common_scripts\utility::_id_4461( var_7, var_8 );

        foreach ( var_12 in var_8 )
        {
            if ( var_6 _meth_81D8( var_12.origin, var_2 ) != 1 )
            {
                var_8 = common_scripts\utility::_id_0F93( var_8, var_12 );
                continue;
            }
        }

        var_14 = common_scripts\utility::_id_4461( var_7, var_8 );

        if ( var_8.size < 2 )
            var_3 = var_10;
        else if ( var_14 != var_9 )
            var_3 = var_14;
        else
        {
            var_15 = [];
            var_15[0] = var_14;
            var_8 = common_scripts\utility::_id_40B0( var_7, var_8, var_15, 2 );
            var_16 = randomint( var_8.size );

            if ( randomint( 100 ) > 50 )
                var_3 = var_8[var_16];
            else
                var_3 = var_9;
        }

        var_17 = _func_0A5( level._id_11A4 - 0.5, level._id_11A4 + 0.5 );
        common_scripts\utility::waittill_notify_or_timeout( "damage_by_player", var_17 );
    }
}

_id_72BE( var_0 )
{
    if ( !level.player _id_A257() )
        return 0;

    if ( !level.player _meth_8343() )
        return 0;

    var_1 = level.player geteye();

    if ( _func_07F( var_1, var_0.origin, 0, level.player ) )
        return 1;

    return 0;
}

_id_4C80()
{
    self endon( "stop_shooting" );
    self endon( "death" );
    self endon( "heli_players_dead" );
    thread _id_4C7E();
    var_0 = level._id_11A6 * level._id_11A6;
    level._id_11A1 = 0;

    while ( isdefined( self ) )
    {
        wait( _func_0A5( 0.8, 1.3 ) );

        if ( !_id_4C7C() || !_id_4C7B() )
        {
            var_1 = _id_4C79();

            if ( isplayer( var_1 ) )
                self._id_3885 = var_1;
        }

        if ( _id_4C7B() && level.players.size > 1 )
        {
            var_2 = _id_0321::_id_4104( self.origin );

            if ( self._id_3885 != var_2 )
            {
                var_1 = _id_4C79();

                if ( isplayer( var_1 ) )
                    self._id_3885 = var_1;
            }
        }

        if ( _id_4C7B() )
        {
            if ( !_id_4C69() || level._id_11A1 == 1 )
            {
                var_1 = _id_4C78();
                self._id_3885 = var_1;
            }
        }

        if ( isdefined( self._id_4C7D ) && isplayer( self._id_4C7D ) )
            self._id_3885 = self._id_4C7D;
        else if ( !_id_4C7C() )
        {
            var_1 = _id_4C78();
            self._id_3885 = var_1;
        }

        if ( !_id_4C7C() )
            continue;

        if ( self._id_3885 _id_5593( self ) )
            continue;

        if ( _id_4C7C() && distancesquared( self._id_3885.origin, self.origin ) > var_0 )
            continue;

        if ( self._id_9FA3 == "default" && _id_4C7B() )
        {
            _id_6235( self._id_3885 );
            wait( _func_0A5( 0.8, 1.3 ) );
            _id_6235( self._id_3885 );
            wait( _func_0A5( 0.8, 1.3 ) );

            while ( _id_1F25( self._id_3885 ) && !self._id_3885 _id_5593( self ) )
            {
                _id_3BBF();
                wait( _func_0A5( 2.0, 4.0 ) );
            }

            continue;
        }

        if ( isplayer( self._id_3885 ) || _func_0C1( self._id_3885 ) )
            _id_3BBF();

        if ( isplayer( self._id_3885 ) )
            thread _id_728E( self );

        common_scripts\utility::waittill_notify_or_timeout( "damage_by_player", level._id_11A7 );
    }
}

_id_728E( var_0 )
{
    level notify( "player_is_heli_target" );
    level endon( "player_is_heli_target" );
    level._id_11A1 = 1;
    var_0 common_scripts\utility::waittill_notify_or_timeout( "damage_by_player", level._id_11A5 );
    level._id_11A1 = 0;
}

_id_4C69()
{
    if ( !isdefined( self._id_3885 ) )
        return 0;

    var_0 = self._id_3885.origin + ( 0, 0, 32 );

    if ( isplayer( self._id_3885 ) )
        var_0 = self._id_3885 geteye();

    var_1 = self gettagorigin( "tag_flash" );
    var_2 = _func_07F( var_1, var_0, 0, self );
    return var_2;
}

_id_4C7B()
{
    if ( !isdefined( self._id_3885 ) )
        return 0;

    if ( isplayer( self._id_3885 ) )
        return 1;
    else
        return 0;
}

_id_4C7C()
{
    if ( !isdefined( self._id_3885 ) )
        return 0;

    if ( !isalive( self._id_3885 ) )
        return 0;

    if ( self._id_3885 == self._id_9825 )
        return 0;
    else
        return 1;
}

_id_4C77()
{
    var_0 = _id_02C2::_id_44B8( level._id_11A6, level._id_11A0, 1, 1, 0, 1, level._id_119F );

    if ( isdefined( var_0 ) && isplayer( var_0 ) )
        var_0 = self._id_9825;

    if ( !isdefined( var_0 ) )
        var_0 = self._id_9825;

    return var_0;
}

_id_4C79()
{
    var_0 = _func_0CB( "allies" );
    var_1 = _id_02C2::_id_44B8( level._id_11A6, level._id_11A0, 1, 0, 0, 0, var_0 );

    if ( !isdefined( var_1 ) )
        var_1 = self._id_9825;

    return var_1;
}

_id_4C78()
{
    var_0 = _id_02C2::_id_44B8( level._id_11A6, level._id_11A0, 1, 1, 0, 1, level.players );

    if ( !isdefined( var_0 ) )
        var_0 = self._id_9825;

    return var_0;
}

_id_4C7E()
{
    if ( !isdefined( self._id_8202 ) )
        return;

    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "stop_shooting" );
    var_0 = undefined;
    var_1 = "turret_attackheli";
    var_2 = "missile_attackheli";
    var_3 = undefined;
    var_4 = undefined;
    var_5 = [];

    switch ( self._id_01C8 )
    {
        case "mi28":
            var_0 = 1;
            var_3 = 1;
            var_4 = 0.5;
            var_5[0] = "tag_store_L_2_a";
            var_5[1] = "tag_store_R_2_a";
            var_5[2] = "tag_store_L_2_b";
            var_5[3] = "tag_store_R_2_b";
            var_5[4] = "tag_store_L_2_c";
            var_5[5] = "tag_store_R_2_c";
            var_5[6] = "tag_store_L_2_d";
            var_5[7] = "tag_store_R_2_d";
            break;
        case "littlebird":
        case "apache":
            var_0 = 1;
            var_3 = 1;
            var_4 = 0.5;
            var_5[0] = "tag_missile_left";
            var_5[1] = "tag_missile_right";
            break;
        default:
            break;
    }

    var_6 = -1;

    for (;;)
    {
        waitframe();
        self waittill( "fire_missiles", var_7 );

        if ( !isplayer( var_7 ) )
            continue;

        var_8 = var_7;

        if ( !_id_72C2( var_8 ) )
            continue;

        for ( var_9 = 0; var_9 < var_0; var_9++ )
        {
            var_6++;

            if ( var_6 >= var_5.size )
                var_6 = 0;

            self _meth_8262( var_2 );
            self._id_3C39 = 1;
            var_10 = self _meth_8263( var_5[var_6], 0, var_8 );
            var_10 thread _id_6247( var_4 );
            var_10 thread _id_623A();

            if ( var_9 < var_0 - 1 )
                wait( var_3 );
        }

        self._id_3C39 = 0;
        self _meth_8262( var_1 );
        wait 10;
    }
}

_id_72C2( var_0 )
{
    if ( self._id_64E3 )
        return 0;
    else
        return 1;
}

_id_623A()
{
    if ( distancesquared( self.origin, level.player.origin ) > 9000000 )
        return;

    var_0 = self.origin;

    while ( isdefined( self ) )
    {
        var_0 = self.origin;
        wait 0.1;
    }

    _func_17F( 0.7, 1.5, var_0, 1600 );
}

_id_6247( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    wait( var_0 );

    if ( isdefined( self ) )
        self _meth_81DB();
}

_id_414C( var_0 )
{
    for ( var_1 = 0; var_1 < level.players.size; var_1++ )
    {
        if ( var_0 != level.players[var_1] )
            return level.players[var_1];
    }

    return level.players[0];
}

_id_67F2()
{
    self notify( "notify_disable_thread" );
    self endon( "notify_disable_thread" );
    self endon( "death" );
    self endon( "heli_players_dead" );

    for (;;)
    {
        self waittill( "disable_turret" );
        self._id_0C2B = 0;
    }
}

_id_67F3()
{
    self notify( "notify_enable_thread" );
    self endon( "notify_enable_thread" );
    self endon( "death" );
    self endon( "heli_players_dead" );

    for (;;)
    {
        self waittill( "enable_turret" );
        self._id_0C2B = 1;
    }
}

_id_3BBF()
{
    switch ( self._id_9FA3 )
    {
        case "default":
            var_0 = _func_0A4( 5, 10 );
            var_1 = _func_1A2( "turret_attackheli" );
            _id_9F01( self._id_3885, var_0, var_1 );
            break;
        case "miniguns":
            var_0 = _id_4442( self._id_3885 );

            if ( self._id_0C2B && !self._id_3C39 )
                _id_9F33( self._id_3885, var_0 );

            break;
        default:
            break;
    }
}

_id_4442( var_0 )
{
    var_1 = undefined;

    if ( !isplayer( var_0 ) )
    {
        var_1 = level._id_119E;
        return var_1;
    }

    switch ( level._id_3FD4 )
    {
        case 3:
        case 2:
        case 1:
        case 0:
            var_1 = _func_0A4( 2, 3 );
            break;
    }

    return var_1;
}

_id_3BC3( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    wait( var_0 );

    if ( !isplayer( self._id_3885 ) )
        return;

    self notify( "fire_missiles", self._id_3885 );
}

_id_9F01( var_0, var_1, var_2 )
{
    thread _id_3BC3( _func_0A5( 0.2, 2 ) );

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        self _meth_825C( var_0, common_scripts\utility::_id_7A5F( 50 ) + ( 0, 0, 32 ) );

        if ( self._id_0C2B && !self._id_3C39 )
            self _meth_8263();

        wait( var_2 );
    }
}

_id_9F33( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self notify( "firing_miniguns" );
    self endon( "firing_miniguns" );
    var_3 = _id_43AD();
    common_scripts\utility::_id_0FB2( var_3, ::_id_9F34, var_0, self );

    if ( !self._id_6208 )
    {
        self._id_3C38 = 1;
        thread _id_0321::play_sound_on_tag( "littlebird_gatling_spinup", "tag_flash" );
        wait 2.1;
        thread _id_0321::_id_7154( "littlebird_minigun_spinloop", "tag_flash" );
    }

    self._id_6208 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 3;

    var_4 = 0.5;

    if ( var_4 > var_2 )
        var_4 = var_2;

    if ( var_4 > 0 )
        wait( _func_0A5( var_4, var_2 ) );

    _id_6203( var_0, var_1 );
    var_3 = _id_43AD();
    common_scripts\utility::_id_0F71( var_3, ::_meth_80D6 );
    thread _id_6205( var_0 );
    self notify( "stopping_firing" );
}

_id_6203( var_0, var_1 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );

    if ( isplayer( var_0 ) )
        self endon( "cant_see_player" );

    var_2 = _id_43AD();
    common_scripts\utility::_id_0F71( var_2, ::_meth_80D5 );
    wait( _func_0A5( 1, 2 ) );

    if ( isplayer( var_0 ) )
        thread _id_981B( var_0 );

    if ( isplayer( var_0 ) )
    {
        var_3 = _func_0A5( 0.5, 3 );
        thread _id_3BC3( var_3 );
    }

    wait( var_1 );
}

_id_981B( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "stopping_firing" );
    self notify( "tracking_player" );
    self endon( "tracking_player" );

    for (;;)
    {
        if ( !_id_1F25( var_0 ) )
            break;

        wait 0.5;
    }

    wait( level._id_11A8 );
    self notify( "cant_see_player" );
}

_id_9F34( var_0, var_1 )
{
    var_1 endon( "death" );
    var_1 endon( "heli_players_dead" );
    self notify( "miniguns_have_new_target" );
    self endon( "miniguns_have_new_target" );

    if ( !isplayer( var_0 ) && _func_0C1( var_0 ) && level._id_11A2 == 0 )
    {
        var_2 = spawn( "script_origin", var_0.origin + ( 0, 0, 100 ) );
        var_2 _meth_8055( var_0 );
        thread _id_6201( var_2 );
        var_0 = var_2;
    }

    for (;;)
    {
        wait 0.5;
        self _meth_80FD( var_0 );
    }
}

_id_6201( var_0 )
{
    common_scripts\utility::_id_A732( "death", "miniguns_have_new_target" );
    var_0 delete();
}

_id_6205( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "firing_miniguns" );

    if ( isplayer( var_0 ) )
        wait( _func_0A5( 3, 4 ) );
    else
        wait( _func_0A5( 1, 2 ) );

    thread _id_6206();
    self._id_3C38 = 0;
}

_id_6206()
{
    self notify( "stop soundlittlebird_minigun_spinloop" );
    self._id_6208 = 0;
    _id_0321::play_sound_on_tag( "littlebird_gatling_cooldown", "tag_flash" );
}

_id_6235( var_0 )
{
    var_1 = anglestoforward( level.player.angles );
    var_2 = var_1 * 400;
    var_3 = var_2 + common_scripts\utility::_id_7A5F( 50 );
    var_4 = _func_0A4( 10, 20 );
    var_5 = _func_1A2( "turret_attackheli" );

    for ( var_6 = 0; var_6 < var_4; var_6++ )
    {
        var_3 = var_2 + common_scripts\utility::_id_7A5F( 50 );
        self _meth_825C( var_0, var_3 );

        if ( self._id_0C2B )
            self _meth_8263();

        wait( var_5 );
    }
}

_id_1F25( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    var_1 = self gettagorigin( "tag_flash" );
    var_2 = ( 0, 0, 0 );

    if ( isplayer( var_0 ) )
        var_2 = var_0 geteye();
    else
        var_2 = var_0.origin;

    if ( _func_07F( var_1, var_2, 0, undefined ) )
        return 1;
    else
        return 0;
}

_id_41EF( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];
    var_6 = strtok( var_1.script_exploder, " " );

    for ( var_7 = 0; var_7 < var_2.size; var_7++ )
    {
        for ( var_8 = 0; var_8 < var_6.size; var_8++ )
        {
            if ( var_2[var_7]._id_0164 == var_6[var_8] )
                var_5[var_5.size] = var_2[var_7];
        }
    }

    foreach ( var_10 in var_5 )
    {
        if ( var_10.origin[2] < var_4[2] )
        {
            var_5 = common_scripts\utility::_id_0F93( var_5, var_10 );
            continue;
        }
    }

    return var_5;
}

_id_4C6D()
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "crashing" );
    self endon( "leaving" );
    self._id_006A = 0;
    self._id_8384 = undefined;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( !isdefined( var_1 ) || !isplayer( var_1 ) )
            continue;

        self notify( "damage_by_player" );
        thread _id_4C6E();
        thread _id_1F22( var_1 );

        if ( _id_0321::_id_555C() )
            var_1 thread _id_A103();

        if ( _id_0321::_id_555D() )
            var_1 thread _id_A104();
    }
}

_id_4C6E()
{
    self notify( "taking damage" );
    self endon( "taking damage" );
    self endon( "death" );
    self endon( "heli_players_dead" );
    self._id_57F8 = 1;
    wait 1;
    self._id_57F8 = 0;
}

_id_1F22( var_0 )
{
    self notify( "attacker_seen" );
    self endon( "attacker_seen" );
    self._id_8384 = var_0;
    self._id_4C7D = var_0;
    wait( level._id_11A3 );
    self._id_4C7D = undefined;
    self._id_8384 = undefined;
}

_id_5593( var_0 )
{
    if ( isdefined( var_0._id_8384 ) )
    {
        if ( var_0._id_8384 == self )
            return 0;
    }

    if ( isdefined( level._id_116A ) )
    {
        foreach ( var_2 in level._id_116A )
        {
            if ( self istouching( var_2 ) )
                return 1;
        }
    }

    return 0;
}

_id_A103()
{
    if ( !isplayer( self ) )
        return;

    self._id_4F54 setshader( "damage_feedback", 24, 48 );
    self._id_4F54.alpha = 1;
    self._id_4F54 fadeovertime( 1 );
    self._id_4F54.alpha = 0;
}

_id_A104()
{
    if ( !isplayer( self ) )
        return;

    self playlocalsound( "player_feedback_hit_alert" );
}

_id_299B()
{
    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
    {
        var_1 = level.players[var_0];
        var_1._id_4F54 = _func_19B( var_1 );
        var_1._id_4F54._id_00C6 = "center";
        var_1._id_4F54._id_01CA = "middle";
        var_1._id_4F54.x = -12;
        var_1._id_4F54.y = -12;
        var_1._id_4F54.alpha = 0;
        var_1._id_4F54.archived = 1;
        var_1._id_4F54 setshader( "damage_feedback", 24, 48 );
    }
}

_id_4C6F()
{
    self waittill( "death" );
    level notify( "attack_heli_destroyed" );
    level._id_373A = 1;
    wait 15;
    level._id_3739 = 0;
}

_id_2E98( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "heli_players_dead" );
    wait 30;

    if ( !level._id_3739 )
        return;

    _id_253E( "co_cf_cmd_heli_small_fire" );

    if ( !level._id_3739 )
        return;

    _id_253E( "co_cf_cmd_rpg_stinger" );
    wait 30;

    if ( !level._id_3739 )
        return;

    _id_253E( "co_cf_cmd_heli_wonders" );
}

_id_253E( var_0 )
{
    while ( level._id_253F )
        wait 1;

    level._id_253F = 1;
    level.player playsound( var_0, "sounddone" );
    level.player waittill( "sounddone" );
    wait 0.5;
    level._id_253F = 0;
}

_id_A257()
{
    var_0 = self getcurrentweapon();

    if ( !isdefined( var_0 ) )
        return 0;

    if ( issubstr( _func_117( var_0 ), "rpg" ) )
        return 1;

    if ( issubstr( _func_117( var_0 ), "stinger" ) )
        return 1;

    return 0;
}

_id_4C85( var_0 )
{
    common_scripts\utility::_id_A70A( "death", "crash_done", "turn_off_spotlight" );
    self._id_9112 = undefined;

    if ( isdefined( self ) )
        _func_148( common_scripts\utility::_id_44F5( "_attack_heli_spotlight" ), self, var_0 );
}

_id_4C86( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    var_1 = self._id_9825;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    var_1.targetname = "original_ent";
    self._id_5C68 = spawn( "script_origin", var_1.origin );
    self._id_5C68.origin = var_1.origin;
    self._id_5C68.angles = var_1.angles;
    self._id_5C68.targetname = "left_ent";
    self._id_7E88 = spawn( "script_origin", var_1.origin );
    self._id_7E88.origin = var_1.origin;
    self._id_7E88.angles = var_1.angles;
    self._id_7E88.targetname = "right_ent";
    var_2 = spawnstruct();
    var_2.entity = self._id_5C68;
    var_2._id_7E83 = 250;
    var_2 _id_0321::_id_9C88();
    self._id_5C68 _meth_8055( self );
    var_3 = spawnstruct();
    var_3.entity = self._id_7E88;
    var_3._id_7E83 = -250;
    var_3 _id_0321::_id_9C88();
    self._id_7E88 _meth_8055( self );
    var_4 = [];
    var_4[0] = var_1;
    var_4[1] = self._id_5C68;
    var_4[2] = self._id_7E88;
    level._id_9113 = var_4;
    self._id_9121 = var_1;
}

_id_4C87()
{
    if ( isdefined( level._id_9113 ) )
    {
        foreach ( var_1 in level._id_9113 )
        {
            if ( isdefined( var_1 ) )
                var_1 delete();
        }
    }
}

_id_4C83( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );

    if ( self._id_01C8 != "littlebird" )
        return;

    thread _id_4C8C( var_0 );
    var_1 = undefined;

    for (;;)
    {
        waitframe();

        switch ( self._id_01C8 )
        {
            case "littlebird_spotlight":
            case "littlebird":
                var_1 = self._id_9121;
                break;
            default:
                var_1 = self._id_3885;
                break;
        }

        if ( isdefined( var_1 ) )
            self _meth_825C( var_1, ( 0, 0, 0 ) );
    }
}

_id_4C8C( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    _id_4C86();
    common_scripts\utility::_id_0FB2( level._id_9113, ::_id_4C84, self );

    if ( isdefined( var_0 ) )
        self thread [[ var_0 ]]();
    else
    {
        for (;;)
        {
            wait( _func_0A5( 1, 3 ) );

            if ( _id_4C7B() && !_id_AA4E() )
                self._id_9121 = self._id_3885;
            else
            {
                var_1 = randomint( level._id_9113.size );
                self._id_9825 = level._id_9113[var_1];
                self._id_9121 = self._id_9825;
            }
        }
    }
}

_id_AA4E()
{
    self endon( "death" );
    self endon( "heli_players_dead" );

    if ( !isdefined( self._id_3885 ) )
        return 0;

    if ( !isplayer( self._id_3885 ) )
        return 0;

    var_0 = self._id_3885;
    var_1 = common_scripts\utility::within_fov( var_0 geteye(), var_0 getplayerangles(), self.origin, level._id_267A["35"] );
    return var_1;
}

_id_4C84( var_0 )
{
    var_0 common_scripts\utility::_id_A732( "death", "crash_done" );

    if ( isdefined( self ) )
        self delete();
}

_id_5DD7( var_0 )
{
    var_1 = self;
    var_1 _id_032A::_id_9F50( "manual" );

    if ( isdefined( var_0._id_9825 ) )
        var_1 _meth_80FD( var_0._id_9825 );

    var_1 _meth_806C( "manual" );
    var_0 waittill( "death" );

    if ( isdefined( var_0._id_3C38 ) && var_0._id_3C38 == 1 )
        thread _id_6206();
}

_id_1168()
{
    common_scripts\utility::_id_A732( "death", "crash_done" );

    if ( isdefined( self._id_11C9 ) )
        _func_199( self._id_11C9 );

    if ( isdefined( self._id_11CA ) )
        _func_199( self._id_11CA );
}

_id_4C71( var_0 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "stop_default_heli_missiles" );
    self._id_7674 = undefined;

    while ( isdefined( self ) )
    {
        waitframe();
        var_1 = undefined;
        var_2 = undefined;
        var_3 = undefined;
        self._id_7674 = undefined;
        var_4 = undefined;

        if ( isdefined( self._id_2944 ) && isdefined( self._id_2944.target ) )
            var_4 = common_scripts\utility::_id_44BD( self._id_2944.target, "targetname" );

        if ( isdefined( var_4 ) && isdefined( var_4.script_exploder ) )
            self._id_7674 = common_scripts\utility::_id_44BD( var_4.script_exploder, "script_linkname" );

        if ( isdefined( self._id_7674 ) )
        {
            var_1 = self._id_7674;
            var_2 = var_1._id_8282;
            var_3 = var_1.script_delay;
            var_4 waittill( "trigger" );
        }
        else
            common_scripts\utility::_id_A70A( "near_goal", "goal" );

        if ( isdefined( var_1 ) )
            thread _id_4C74( var_1, var_2, var_3, var_0 );
    }
}

_id_4C70()
{
    self notify( "stop_default_heli_missiles" );
}

_id_4C89( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "tag_barrel";

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    _func_147( common_scripts\utility::_id_44F5( "_attack_heli_spotlight" ), self, var_0 );
    self._id_9112 = 1;
    thread _id_4C85( var_0 );

    if ( var_2 )
        self _meth_825C( level.player );
    else if ( var_1 )
    {
        self endon( "death" );
        self endon( "heli_players_dead" );
        var_3 = self gettagorigin( "tag_origin" );

        if ( !isdefined( self._id_9825 ) )
            _id_4C73();

        self _meth_825C( self._id_9825 );
        thread _id_4C83();
    }
}

_id_4C88()
{
    self notify( "turn_off_spotlight" );
}

_id_4C8B()
{
    self endon( "death" );
    self endon( "heli_players_dead" );
    self endon( "stop_spotlight_random_targets" );

    if ( !isdefined( self._id_9825 ) )
        thread _id_4C73();

    if ( !isdefined( self._id_5C68 ) )
        thread _id_4C8C();

    while ( isdefined( self ) )
    {
        waitframe();
        self _meth_825C( self._id_9825, ( 0, 0, 0 ) );
    }
}

_id_4C8A()
{
    self notify( "stop_spotlight_random_targets" );
}

_id_4C74( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    self endon( "heli_players_dead" );

    if ( isdefined( self._id_2BD9 ) )
        var_4 = self._id_2BD9;
    else
        var_4 = "turret_attackheli";

    var_5 = "missile_attackheli";

    if ( isdefined( var_3 ) )
        var_5 = var_3;

    var_6 = undefined;
    var_7 = [];
    self _meth_8262( var_4 );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( var_0.classname ) )
    {
        if ( !isdefined( self._id_34D8 ) )
        {
            self._id_34D8 = spawn( "script_origin", var_0.origin );
            thread common_scripts\utility::_id_2D18( self._id_34D8 );
        }

        self._id_34D8.origin = var_0.origin;
        var_0 = self._id_34D8;
    }

    switch ( self._id_01C8 )
    {
        case "mi28":
            var_6 = 0.5;
            var_7[0] = "tag_store_L_2_a";
            var_7[1] = "tag_store_R_2_a";
            var_7[2] = "tag_store_L_2_b";
            var_7[3] = "tag_store_R_2_b";
            var_7[4] = "tag_store_L_2_c";
            var_7[5] = "tag_store_R_2_c";
            var_7[6] = "tag_store_L_2_d";
            var_7[7] = "tag_store_R_2_d";
            break;
        case "littlebird":
        case "apache":
            var_6 = 0.5;
            var_7[0] = "tag_missile_left";
            var_7[1] = "tag_missile_right";
            break;
        case "hind_battle":
            var_7[0] = "tag_missile_left";
            var_7[1] = "tag_missile_right";
            break;
        default:
            break;
    }

    var_8 = -1;

    for ( var_9 = 0; var_9 < var_1; var_9++ )
    {
        var_8++;

        if ( var_8 >= var_7.size )
            var_8 = 0;

        self _meth_8262( var_5 );
        self._id_3C39 = 1;
        var_10 = self _meth_8263( var_7[var_8], 0, var_0 );
        var_10 thread _id_623A();

        if ( var_9 < var_1 - 1 )
            wait( var_2 );
    }

    self._id_3C39 = 0;
    self _meth_8262( var_4 );
}

_id_1915()
{
    self waittill( "trigger", var_0 );
    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    var_1 = _id_0321::_id_0F85( var_1 );
    _id_1914( var_0, var_1 );
}

_id_1916()
{
    self waittill( "trigger", var_0 );
    var_1 = common_scripts\utility::_id_41F0();
    var_1 = _id_0321::_id_0F85( var_1 );
    _id_1914( var_0, var_1 );
}

_id_1914( var_0, var_1 )
{
    var_2 = [];
    var_2[0] = "tag_missile_right";
    var_2[1] = "tag_missile_left";

    if ( var_0._id_01C8 == "cobra" )
    {
        var_2[0] = "tag_store_L_1_a";
        var_2[1] = "tag_store_R_1_a";
    }

    var_3 = [];

    for ( var_4 = 0; var_4 < var_1.size; var_4++ )
    {
        var_3[var_4] = spawn( "script_origin", var_1[var_4].origin );
        var_0 _meth_8262( "littlebird_FFAR" );
        var_0 _meth_825C( var_3[var_4] );
        var_5 = var_0 _meth_8263( var_2[var_4 % var_2.size], 0, var_3[var_4], ( 0, 0, 0 ) );
        var_5 common_scripts\utility::_id_2CBE( 1, ::_meth_81DB );
        wait( _func_0A5( 0.2, 0.3 ) );
    }

    wait 2;

    foreach ( var_7 in var_3 )
        var_7 delete();
}
