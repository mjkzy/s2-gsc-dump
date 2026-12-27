// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_51B2()
{
    self._id_33F5["crash"] = 0.4;
    self._id_33F5["stop"] = 0.6;
    self._id_33F5["new_driver"] = 0.0;
    self._id_33F5["play_anim"] = 0.0;
    self._id_33F6 = undefined;
    self._id_33F7 = 1.0;
    self._id_271F = 0;
    self._id_271E = 0.5;
    setdvarifuninitialized( "plane_debug", "0" );
}

_id_51B3()
{
    thread _id_02FA::_id_5FA8();
    self._id_35E8 = 3;
    self._id_35EC = 7.0;
    self._id_35E4 = undefined;
    self._id_35E5 = undefined;
    self._id_35E3 = ::_id_2B97;
    self._id_35E6 = ::_id_2B98;
}

_id_3D68( var_0 )
{
    self endon( "death" );
    var_1 = gettime() + var_0 * 1000;

    while ( gettime() < var_1 )
    {
        _id_0323::_id_A366( "all" );
        wait( _func_0A5( 0.05, 0.5 ) );
        _id_0323::_id_A365( "all" );
    }

    wait 1;
    _id_0323::_id_A365( "all" );
}

_id_30AF( var_0 )
{
    self endon( "death" );

    if ( !isdefined( var_0 ) )
    {
        playfx( common_scripts\utility::_id_44F5( "hovertank_aa_explosion" ), self.origin );
        thread _id_3D68( 2.0 );
        return;
    }
    else
    {
        var_1 = gettime() + var_0 * 1000;
        thread _id_3D68( var_0 + 1 );

        while ( gettime() < var_1 )
        {
            playfx( common_scripts\utility::_id_44F5( "hovertank_aa_explosion" ), self.origin );
            wait( _func_0A5( 1.0, 2.0 ) );
        }
    }
}

_id_491A( var_0 )
{
    _id_4918( var_0 );
}

_id_4918( var_0 )
{
    self endon( "death" );
    self notify( "once_default_emp_pause" );
    self endon( "once_default_emp_pause" );
    var_1 = self _meth_8283();
    thread _id_30AF( self._id_35EC );

    if ( _id_0323::_id_570E() || _id_0323::_id_5669() )
    {
        wait( self._id_35EC );
        var_2 = _id_40E1();
        var_3 = _func_0AE( var_2[2] - self.origin[2] ) / self._id_35EC;
        _id_35EA( var_2, 100.0, var_3, 10.0 );
        _id_4919( var_0 );
    }
    else
    {
        _id_4919( var_0 );

        if ( isdefined( self._id_35EC ) )
            wait( self._id_35EC );
    }

    if ( !_id_0328::_id_5649() )
    {
        if ( var_1 > 0 )
            self _meth_8280( var_1, 5, 5 );
    }
}

_id_4919( var_0 )
{
    if ( isdefined( self._id_35E4 ) && isdefined( self._id_35E9 ) && self._id_35E9 - self._id_35E8 > self._id_35E4 || !isdefined( self._id_35E4 ) )
        _id_0324::_id_4945( self._id_35E5, "guy_jumpout_emp_damage_function", var_0 );

    if ( _id_0328::_id_5649() )
        thread _id_0328::_id_33FE( "driver_emp_jumpedout_stop", level.player, 0 );
}

_id_2B97( var_0, var_1 )
{
    self endon( "death" );
    self notify( "once_default_emp_pause" );
    self endon( "once_default_emp_pause" );
    var_2 = self _meth_8283();
    _id_0328::_id_33FE( "emp", var_0, 1 );
    thread _id_30AF( self._id_35EC );

    if ( isdefined( self._id_35EC ) )
        wait( self._id_35EC );

    if ( var_2 > 0 )
        self _meth_8280( var_2 );
}

_id_2B98( var_0, var_1 )
{
    playfx( common_scripts\utility::_id_44F5( "hovertank_aa_explosion" ), self.origin );

    if ( _id_0323::_id_570E() || _id_0323::_id_5669() )
        _id_0328::_id_33FB( "emp", var_0 );
    else
        _id_0328::_id_33FE( "emp", var_0, 0 );
}

_id_4946( var_0, var_1, var_2 )
{
    setdvarifuninitialized( "scrVeh_no_explosion", 0 );
    var_3 = 0.75;
    var_4 = 3;
    var_5 = 60;
    var_6 = 1.5;
    var_7 = 39;
    var_8 = 1.8;
    var_9 = self._id_271F;

    if ( !isdefined( var_9 ) )
        var_9 = 1;

    if ( isdefined( self._id_A2E8 ) )
        return;

    thread _id_0324::_id_4945( var_1, var_2 );
    self._id_A2E8 = 1;
    self notify( "vehicle_crashing_now" );
    _id_0363::_id_8D74( "bus_chase_suv_lose_control" );
    var_10 = undefined;

    if ( var_9 )
        var_10 = _id_4949( var_3, var_4, var_5, var_6 );

    if ( !var_9 || !isdefined( var_10 ) )
        var_10 = _id_494A( 1000.0 );

    if ( isdefined( var_10 ) )
    {
        var_10._id_A203 = 1;
        var_11 = spawnstruct();
        var_11._id_2729 = var_10;
        var_11._id_A2C8 = self;
        var_11._id_A3CD = var_11._id_2729.origin - var_11._id_A2C8.origin;
        var_11._id_A3CE = vectornormalize( var_11._id_A3CD );
        var_11._id_7E87 = anglestoright( common_scripts\utility::_id_3D5C( vectortoangles( var_11._id_A3CE ) ) );
        var_11._id_4804 = var_11._id_2729.origin + vectornormalize( var_11._id_A3CD ) * var_7;
        var_11._id_2727 = max( self _meth_8283() * 17.6 * var_6, 1 );
        var_11._id_2728 = var_11._id_2727 / 17.6;
        var_11._id_A67A = length( var_11._id_A3CD ) / var_11._id_2727 * var_8;
        thread _id_4947( var_11 );
        _id_494B( var_11 );
    }
    else
    {

    }

    self._id_A3C2 = undefined;

    if ( getdvarint( "scrVeh_no_explosion", 0 ) == 0 )
    {
        if ( isdefined( var_0 ) && isdefined( self ) )
            self _meth_8059( self.health + 2000, self.origin, var_0, self );
        else if ( isdefined( self ) )
            self _meth_8059( self.health + 2000, self.origin );
    }
}

_id_494A( var_0 )
{
    var_1 = anglestoforward( self.angles );
    var_2 = _func_082( self.origin, 16.0 );
    var_2 = var_2 + var_1 * var_0;
    var_3 = spawnstruct();
    var_3.origin = var_2;
    var_3._id_5610 = 1;
    return var_3;
}

_id_4949( var_0, var_1, var_2, var_3 )
{
    var_4 = self _meth_8283() * 17.6 * var_3;
    var_5 = _func_0DA( var_4 * var_0 );
    var_6 = _func_0DA( var_4 * var_1 );
    var_7 = _func_0A7( var_2 );
    var_8 = _func_1AC( common_scripts\utility::_id_46B7( "vehicle_crash_struct", "script_noteworthy" ), self.origin );

    foreach ( var_10 in var_8 )
    {
        var_11 = distancesquared( var_10.origin, self.origin );

        if ( var_11 < var_5 )
            continue;

        if ( var_11 > var_6 )
            break;

        if ( isdefined( var_10._id_A203 ) )
            continue;

        if ( vectordot( vectornormalize( var_10.origin - self.origin ), anglestoforward( self.angles ) ) < var_7 )
            continue;

        return var_10;
    }

    return undefined;
}

_id_4947( var_0 )
{
    var_1 = 20;
    var_2 = 4;
    var_3 = 195;
    var_4 = var_3 * _func_0A8( var_1 );
    var_5 = self _meth_8283();
    var_6 = 0;
    self endon( "death" );

    for (;;)
    {
        var_7 = 0;

        if ( vectordot( var_0._id_2729.origin - self.origin, var_0._id_7E87 ) < 0 )
            var_7 = 1;

        var_8 = _func_0A3( var_4 );

        if ( var_7 )
            var_8 = var_8 * -1;

        var_9 = self.origin + var_0._id_A3CE * var_3 + var_0._id_7E87 * var_8;
        var_10 = clamp( var_6 / var_2, 0, 1 );
        var_11 = _func_2CA( var_5, var_0._id_2728, var_10 );
        self _meth_8224( var_9, var_0._id_2728 );
        var_12 = _func_0A5( 0.05, 0.2 );
        var_6 = var_6 + var_12;
        wait( var_12 );
    }
}

_id_494B( var_0 )
{
    thread _id_0321::_id_67F1( "max_time", var_0._id_A67A );
    thread _id_4948( var_0 );
    var_1 = common_scripts\utility::_id_A715( "max_time", "veh_collision", "script_vehicle_collision", "detect_crash" );

    if ( !isdefined( var_1 ) )
        var_1 = "unknown";

    self notify( "stop_vehicle_detect_crash" );
}

_id_4948( var_0 )
{
    self endon( "stop_vehicle_detect_crash" );
    waittillframeend;
    var_1 = _func_0DA( 234 );

    if ( isdefined( level._id_A2F4[self.classname] ) && isdefined( level._id_A2F4[self.classname]._id_7A63 ) )
        var_1 = _func_0DA( level._id_A2F4[self.classname]._id_7A63 * 0.75 );

    for (;;)
    {
        if ( _func_0AE( _func_0DD( self.angles[0] ) ) > 30 || _func_0AE( _func_0DD( self.angles[2] ) ) > 30 )
            break;

        if ( distancesquared( self.origin, level.player.origin ) < var_1 )
            break;

        if ( self _meth_8283() / var_0._id_2728 < 0.25 )
            break;

        if ( vectordot( var_0._id_4804 - self.origin, var_0._id_A3CE ) < 0 )
            break;

        waitframe();
    }

    self notify( "detect_crash" );
    _id_0363::_id_8D74( "bus_chase_suv_explode" );
}

_id_3F2D( var_0, var_1, var_2 )
{
    self endon( "death_finished" );
    self endon( "in_air_explosion" );
    self._id_272B = 1;

    if ( isdefined( var_2 ) && var_2 == "emp" )
    {
        self notify( "emp_death" );
        _id_0363::_id_8D74( "warbird_emp_death" );
        self._id_35E2 = 1;
    }

    self._id_A3C2 = 1;
    self notify( "newpath" );

    if ( _id_0323::_id_570E() )
        _id_032A::_id_4C95( self._id_35EC, 1 );

    thread _id_0324::_id_4945( var_1, var_2 );
    waittillframeend;

    if ( isdefined( self._id_3E10 ) && self._id_3E10 == gettime() )
        return;

    self notify( "deathspin" );
    thread _id_A851();
    var_3 = _id_4124( 1 );
    thread _id_35EA( var_3.origin, var_3.radius, 500.0, undefined, _func_0A5( 0.7, 1.5 ) );
    common_scripts\utility::_id_A70A( "goal", "near_goal" );

    if ( !isdefined( self ) )
        return;

    self._id_2A84 = 1;
    self notify( "stop_crash_loop_sound" );
    self notify( "crash_done" );
    _id_032A::_id_A353( var_0, var_2 );
    self notify( "death_finished" );

    if ( isdefined( var_0 ) )
        self _meth_805A( self.origin, var_0 );
    else
        self _meth_805A( self.origin );
}

_id_40E1()
{
    var_0 = 325.0;
    var_1 = undefined;
    var_2 = self.origin;

    if ( self _meth_8445( "TAG_GROUND" ) != -1 )
        var_2 = self gettagorigin( "TAG_GROUND" );

    var_3 = self.origin + ( 0, 0, -2000 );
    var_4 = _func_080( var_2, var_3 );

    if ( var_4[2] == var_3[2] )
        var_1 = var_2 - ( 0, 0, var_0 );
    else
    {
        var_1 = var_4 + ( 0, 0, var_0 );

        if ( var_1[2] > self.origin[2] )
            var_1 = self.origin + ( 0, 0, 50 );
    }

    return var_1;
}

_id_4124( var_0 )
{
    var_1 = undefined;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( isdefined( level._id_43CE ) )
        var_1 = [[ level._id_43CE ]]();
    else if ( isdefined( level._id_41F5 ) )
        var_1 = [[ level._id_41F5 ]]();
    else if ( isdefined( self._id_271F ) && self._id_271F )
    {

    }
    else if ( isdefined( level._id_4C92 ) && level._id_4C92.size > 0 )
    {
        var_2 = _id_032A::_id_43B3();
        var_1 = common_scripts\utility::_id_4461( self.origin, var_2 );
    }
    else if ( isdefined( self._id_6F52 ) )
        var_1 = self._id_6F52;

    if ( !isdefined( var_1 ) )
    {
        var_3 = self _meth_8289();
        var_4 = self.origin + ( var_3[0] * 5, var_3[1] * 5, -2000 );
        var_5 = self.origin + vectornormalize( var_4 - self.origin ) * 100.0;
        var_6 = _func_080( var_5, var_4 );
        var_1 = spawnstruct();
        var_1.origin = var_6;
        var_1.radius = 100.0;
        var_1._id_8260 = undefined;

        if ( var_0 )
        {
            var_7 = _func_0E1( var_6, level.player.origin );

            if ( var_7 < 500.0 )
            {
                var_8 = undefined;

                if ( _func_0A4( 0, 100 ) < 50 )
                    var_8 = _func_0A5( 45.0, 135.0 );
                else
                    var_8 = _func_0A5( -135, -45.0 );

                var_9 = anglestoforward( level.player.angles );
                var_10 = _func_112( var_9 * 500.0, ( 0.0, var_8, 0.0 ) );
                var_1.origin = level.player.origin + var_10;
            }
        }
    }

    return var_1;
}

_id_A851()
{
    self endon( "crash_done" );
    self _meth_8261();

    if ( _id_0323::_id_5669() )
        return;

    _id_032A::_id_4C95( undefined, 0 );
    return;
}

_id_35EA( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = undefined;

    if ( !isdefined( var_3 ) )
        var_3 = 400.0;

    self endon( "death_finished" );
    self endon( "crash_done" );
    self _meth_8261();

    if ( _id_0328::_id_5650() )
    {
        self notify( "near_goal" );
        return;
    }

    if ( isdefined( var_4 ) )
        var_6 = gettime() + var_4 * 1000.0;

    var_7 = self.angles;

    if ( self _meth_8564() != "plane" )
        self _meth_8280( var_2, 20, 1000 );

    self _meth_8254( var_1 );

    if ( self _meth_8564() == "helicopter" )
    {
        self _meth_8255( var_0, 1 );
        var_8 = 400.0;
        self _meth_8294( var_3, var_8, 100 );
    }
    else
    {
        self notify( "newpath" );
        self _meth_8224( var_0, self _meth_8283() );
    }

    if ( var_0[2] > self.origin[2] )
        var_5 = 0;
    else
        var_5 = 1;

    if ( getdvarint( "plane_debug", 0 ) )
        thread _id_33D9( self, var_0 );

    var_9 = _func_0E4( self _meth_8549( 1.0, 1.0, 0.0 ) - self _meth_8549( -1.0, -1.0, 0.0 ) );
    thread _id_2170();

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        var_10 = 0;

        if ( var_5 )
        {
            if ( self.origin[2] < var_0[2] + var_1 )
                var_10 = 1;
            else if ( isdefined( self._id_4DE3 ) && self._id_4DE3 )
                var_10 = 1;
        }
        else if ( !var_5 )
        {
            if ( self.origin[2] > var_0[2] - var_1 )
                var_10 = 1;
        }

        if ( var_10 || isdefined( var_6 ) && gettime() > var_6 )
        {
            waittillframeend;
            waittillframeend;
            self notify( "near_goal" );
            break;
        }

        waitframe();
    }

    if ( isdefined( self ) && self _meth_8564() == "helicopter" )
    {
        self _meth_8258( var_7[1] );
        self _meth_8294( 60, 100, 100, 0.0 );
    }
}

_id_2170( var_0 )
{
    for (;;)
    {
        self waittill( "veh_collision", var_1, var_2, var_3 );

        if ( !isdefined( var_3 ) || !isplayer( var_3 ) )
            self._id_4DE3 = 1;
    }
}

_id_33D9( var_0, var_1 )
{
    var_2 = ( 0, 0, 1 );

    for (;;)
    {
        if ( !isalive( var_0 ) )
            var_2 = ( 1, 0, 0 );

        if ( !isdefined( var_0 ) )
            return;

        waitframe();
    }
}

_id_996C()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "veh_collision", var_0, var_1, var_2 );

        if ( !isdefined( var_2 ) || !isplayer( var_2 ) )
        {
            if ( isdefined( self._id_6703 ) && !self._id_6703 )
                self notify( "veh_collision_except_player" );
        }
        else
            var_3 = 0;
    }
}

_id_09B3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "end_additional_airplane_damage_fx" );
    var_6 = 0;
    var_7 = 0;
    var_8 = common_scripts\utility::_id_44F5( var_1 );
    var_9 = common_scripts\utility::_id_44F5( var_2 );
    thread _id_996C();

    for (;;)
    {
        var_10 = common_scripts\utility::_id_A715( "damage", "veh_collision_except_player", "death_finished" );

        if ( !isdefined( self ) )
            return;

        if ( isdefined( var_10 ) && var_10 == "damage" && !var_6 )
        {
            self._id_29B7 = 1;
            var_6 = 1;
            _func_147( var_8, self, var_0 );
            continue;
        }

        if ( !isdefined( var_10 ) && !var_7 && self.health > 0 )
        {
            if ( var_6 )
            {
                if ( var_8 == var_9 )
                    var_11 = 0;
                else
                {
                    _func_148( var_8, self, var_0 );
                    common_scripts\utility::_id_3796( "engineeffects" );
                    var_7 = 1;
                    var_12 = _func_147( var_9, self, var_0 );
                }
            }
            else
            {
                var_7 = 1;
                var_12 = _func_147( var_9, self, var_0 );
            }

            var_13 = _func_0A3( 100.0 ) * var_5.size;
            var_13 = int( var_13 * 0.01 );
            self _meth_8146( var_5[var_13] );
        }
        else if ( self.health < 0 || isdefined( var_10 ) && ( var_10 == "veh_collision_except_player" || var_10 == "death_finished" ) )
        {
            if ( var_6 )
                _func_148( var_8, self, var_0 );

            if ( var_7 )
                _func_148( var_9, self, var_0 );

            _func_147( common_scripts\utility::_id_44F5( var_4 ), self, var_3 );

            if ( self.health < 0 )
                self._id_3E10 = gettime();

            self notify( "crash_done" );
            self notify( "death" );
            self _meth_805C();
            wait 1;

            if ( isdefined( self ) )
                self delete();

            break;
        }
    }
}
