// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5206()
{
    level._id_615F["easy"]["convergenceTime"] = 2.5;
    level._id_615F["easy"]["suppressionTime"] = 3.0;
    level._id_615F["easy"]["accuracy"] = 0.38;
    level._id_615F["easy"]["playerSpread"] = 0.5;
    level._id_615F["medium"]["convergenceTime"] = 1.5;
    level._id_615F["medium"]["suppressionTime"] = 3.0;
    level._id_615F["medium"]["accuracy"] = 0.38;
    level._id_615F["medium"]["playerSpread"] = 0.5;
    level._id_615F["hard"]["convergenceTime"] = 0.8;
    level._id_615F["hard"]["suppressionTime"] = 3.0;
    level._id_615F["hard"]["accuracy"] = 0.38;
    level._id_615F["hard"]["playerSpread"] = 0.5;
    level._id_615F["fu"]["convergenceTime"] = 0.4;
    level._id_615F["fu"]["suppressionTime"] = 3.0;
    level._id_615F["fu"]["accuracy"] = 0.38;
    level._id_615F["fu"]["playerSpread"] = 0.5;
    _id_02D9::_id_7BCA();
    _id_02D9::_id_7B98();
    _id_02D9::_id_7BDA();
    _id_02D9::_id_7BD8();
}

main()
{
    _id_5206();

    if ( getdvar( "mg42" ) == "" )
        setdvar( "mgTurret", "off" );

    level._id_7578 = "J_Shoulder_RI";

    if ( !isdefined( level._id_8AD4 ) )
        level._id_8AD4 = [];

    level._id_5F70 = 24;
    var_0 = getentarray( "turretInfo", "targetname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] delete();
}

_id_7577()
{
    self detach( "weapon_mg42_carry", "tag_origin" );
    self endon( "death" );
    self._id_00AE = level._id_2BA0;

    if ( isdefined( self.target ) )
    {
        var_0 = _func_0B5( self.target, "targetname" );

        if ( isdefined( var_0 ) )
        {
            if ( isdefined( var_0.radius ) )
                self._id_00AE = var_0.radius;

            self _meth_81A1( var_0 );
        }
    }

    while ( !isdefined( self._id_010D ) )
        waitframe();

    var_1 = undefined;

    if ( isdefined( self.target ) )
    {
        var_0 = _func_0B5( self.target, "targetname" );
        var_1 = var_0;
    }

    if ( !isdefined( var_1 ) )
        var_1 = self._id_010D;

    if ( !isdefined( var_1 ) )
        return;

    if ( var_1.type != "Turret" )
        return;

    var_2 = _id_46BE();
    var_2[self._id_010D.origin + ""] = undefined;

    if ( isdefined( var_2[var_1.origin + ""] ) )
        return;

    var_3 = var_1._id_9EDD;

    if ( isdefined( var_3._id_7D29 ) )
        return;

    _id_7D28( var_3 );

    if ( var_3._id_57C6 )
        _id_5C5E( var_3 );
    else
        _id_7F7A( var_3 );

    _id_02D6::_id_48EE( var_1._id_9EDD );
}

_id_6153()
{
    self waittill( "trigger" );
    level notify( self.targetname );
    level._id_6153[self.targetname] = 1;
    self delete();
}

_id_615D( var_0 )
{
    var_0 waittill( "trigger" );
    var_1 = _func_0CB( "bad_guys" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( isdefined( var_1[var_2]._id_81FF ) && var_0._id_81FF == var_1[var_2]._id_81FF )
            var_1[var_2] notify( "auto_ai" );
    }

    var_3 = _func_0CD();

    for ( var_2 = 0; var_2 < var_3.size; var_2++ )
    {
        if ( isdefined( var_3[var_2]._id_81FF ) && var_0._id_81FF == var_3[var_2]._id_81FF )
            var_3[var_2]._id_0AB4 = "auto_ai";
    }

    var_0 delete();
}

_id_6150( var_0 )
{
    self endon( "death" );
    self endon( "stop_suppressionFire" );

    if ( !isdefined( self._id_94F4 ) )
        self._id_94F4 = 1;

    for (;;)
    {
        while ( self._id_94F4 )
        {
            self _meth_80FD( var_0[randomint( var_0.size )] );
            wait( 2 + _func_0A3( 2 ) );
        }

        self _meth_80FE();

        while ( !self._id_94F4 )
            wait 1;
    }
}

_id_5FD7( var_0 )
{
    var_1 = self.origin;
    self waittill( "auto_ai" );
    var_0 notify( "stopfiring" );
    var_0 _meth_806C( "auto_ai" );
    var_0 _meth_80FD( level.player );
}

_id_1DB6( var_0 )
{
    if ( var_0 == "delay" )
        return 0.2;
    else if ( var_0 == "delay_range" )
        return 0.5;
    else if ( var_0 == "burst" )
        return 0.5;
    else
        return 1.5;
}

_id_1DB9()
{
    self endon( "death" );
    self endon( "stop_burst_fire_unmanned" );

    if ( isdefined( self._id_8154 ) )
        var_0 = self._id_8154;
    else
        var_0 = _id_1DB6( "delay" );

    if ( isdefined( self._id_8153 ) )
        var_1 = self._id_8153 - var_0;
    else
        var_1 = _id_1DB6( "delay_range" );

    if ( isdefined( self._id_8132 ) )
        var_2 = self._id_8132;
    else
        var_2 = _id_1DB6( "burst" );

    if ( isdefined( self._id_8131 ) )
        var_3 = self._id_8131 - var_2;
    else
        var_3 = _id_1DB6( "burst_range" );

    var_4 = gettime();
    var_5 = "start";

    if ( isdefined( self._id_8AE5 ) )
        thread _id_9F54();

    for (;;)
    {
        var_6 = ( var_4 - gettime() ) * 0.001;

        if ( self _meth_80D7() && var_6 <= 0 )
        {
            if ( var_5 != "fire" )
            {
                var_5 = "fire";
                thread _id_32A9();
            }

            var_6 = var_2 + _func_0A3( var_3 );
            thread _id_9FA0( var_6 );
            self waittill( "turretstatechange" );
            var_6 = var_0 + _func_0A3( var_1 );
            var_4 = gettime() + int( var_6 * 1000 );
            continue;
        }

        if ( var_5 != "aim" )
            var_5 = "aim";

        thread _id_9FA0( var_6 );
        self waittill( "turretstatechange" );
    }
}

_id_32A9( var_0 )
{
    self endon( "death" );
    self endon( "turretstatechange" );

    if ( !isdefined( var_0 ) )
        var_0 = 0.1;

    for (;;)
    {
        self _meth_80E1();
        self notify( "turret_fire" );
        wait( var_0 );
    }
}

_id_9F54()
{
    self endon( "death" );
    self endon( "stop_burst_fire_unmanned" );

    if ( isdefined( self._id_8AE8 ) )
        self._id_8AE9 = 1;

    for (;;)
    {
        self waittill( "turret_fire" );
        _func_147( self._id_8AE5, self, "tag_origin" );

        if ( isdefined( self._id_8AE9 ) && self._id_8AE9 )
            thread _id_9F55();
    }
}

_id_9F55()
{
    self endon( "death" );
    self._id_8AE9 = 0;
    var_0 = self gettagorigin( "tag_origin" );
    var_1 = common_scripts\utility::_id_348B( var_0, -30 );
    var_2 = var_0[2] - var_1[2];
    var_3 = var_2 / 300;
    wait( var_3 );
    level thread common_scripts\utility::_id_71A9( self._id_8AE8, var_1 );
    wait 1;
    self._id_8AE9 = 1;
}

_id_9FA0( var_0 )
{
    if ( var_0 <= 0 )
        return;

    self endon( "turretstatechange" );
    wait( var_0 );

    if ( isdefined( self ) )
        self notify( "turretstatechange" );
}

_id_7A41( var_0 )
{
    self endon( "death" );
    self notify( "stop random_spread" );
    self endon( "stop random_spread" );
    self endon( "stopfiring" );
    self _meth_80FD( var_0 );

    for (;;)
    {
        if ( isplayer( var_0 ) )
            var_0.origin = self._id_5FD6 _meth_808F();
        else
            var_0.origin = self._id_5FD6.origin;

        var_0.origin = var_0.origin + ( 20 - _func_0A3( 40 ), 20 - _func_0A3( 40 ), 20 - _func_0A3( 60 ) );
        wait 0.2;
    }
}

_id_614B( var_0 )
{
    self notify( "stop_using_built_in_burst_fire" );
    self endon( "stop_using_built_in_burst_fire" );
    var_0 _meth_80D6();

    for (;;)
    {
        var_0 waittill( "startfiring" );
        thread _id_1DB4( var_0 );
        var_0 _meth_80D5();
        var_0 waittill( "stopfiring" );
        var_0 _meth_80D6();
    }
}

_id_1DB4( var_0, var_1 )
{
    var_0 endon( "stopfiring" );
    self endon( "stop_using_built_in_burst_fire" );

    if ( isdefined( var_0._id_8154 ) )
        var_2 = var_0._id_8154;
    else
        var_2 = _id_1DB6( "delay" );

    if ( isdefined( var_0._id_8153 ) )
        var_3 = var_0._id_8153 - var_2;
    else
        var_3 = _id_1DB6( "delay_range" );

    if ( isdefined( var_0._id_8132 ) )
        var_4 = var_0._id_8132;
    else
        var_4 = _id_1DB6( "burst" );

    if ( isdefined( var_0._id_8131 ) )
        var_5 = var_0._id_8131 - var_4;
    else
        var_5 = _id_1DB6( "burst_range" );

    for (;;)
    {
        var_0 _meth_80D5();

        if ( isdefined( var_1 ) )
            var_0 thread _id_7A41( var_1 );

        wait( var_4 + _func_0A3( var_5 ) );
        var_0 _meth_80D6();
        wait( var_2 + _func_0A3( var_3 ) );
    }
}

_id_0721()
{
    if ( !isdefined( self._id_3CBD ) )
        self._id_3CBD = 0;

    if ( !isdefined( self.targetname ) )
        return;

    var_0 = _func_0B5( self.targetname, "target" );

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_0._id_81FE ) )
        return;

    if ( !isdefined( var_0._id_614A ) )
        var_0._id_614A = 1;

    self._id_81FE = var_0._id_81FE;
    var_1 = 1;

    for (;;)
    {
        if ( var_1 )
        {
            var_1 = 0;

            if ( isdefined( var_0.targetname ) || self._id_3CBD )
                self waittill( "get new user" );
        }

        if ( !var_0._id_614A )
        {
            var_0 waittill( "enable mg42" );
            var_0._id_614A = 1;
        }

        var_2 = [];
        var_3 = _func_0CB();

        for ( var_4 = 0; var_4 < var_3.size; var_4++ )
        {
            var_5 = 1;

            if ( isdefined( var_3[var_4]._id_81FE ) && var_3[var_4]._id_81FE == self._id_81FE )
                var_5 = 0;

            if ( isdefined( var_3[var_4]._id_A204 ) )
                var_5 = 1;

            if ( var_5 )
                var_2[var_2.size] = var_3[var_4];
        }

        if ( var_2.size )
            var_3 = _id_0321::_id_40F6( var_0.origin, undefined, var_2 );
        else
            var_3 = _id_0321::_id_40F5( var_0.origin, undefined );

        var_2 = undefined;

        if ( isdefined( var_3 ) )
        {
            var_3 notify( "stop_going_to_node" );
            var_3 thread _id_02FC::_id_47F8( var_0 );
            var_3 waittill( "death" );
            continue;
        }

        self waittill( "get new user" );
    }
}

_id_6152()
{
    if ( !isdefined( self._id_0AB4 ) )
        self._id_0AB4 = "manual_ai";

    var_0 = _func_0B5( self.target, "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    var_1 = _func_18E( var_0.target, "targetname" );
    var_1._id_6C2C = var_0.origin;

    if ( isdefined( var_1.target ) )
    {
        if ( !isdefined( level._id_6153 ) || !isdefined( level._id_6153[var_1.target] ) )
        {
            level._id_6153[var_1.target] = 0;
            _func_18E( var_1.target, "targetname" ) thread _id_6153();
        }

        var_2 = 1;
    }
    else
        var_2 = 0;

    for (;;)
    {
        if ( self._id_005C == 0 )
            return;

        var_3 = undefined;

        while ( !isdefined( var_3 ) )
        {
            var_3 = self _meth_808D();
            wait 1;
        }

        var_3 thread _id_614D( var_1, var_2, self._id_0AB4 );
        var_3 thread _id_614B( var_1 );
        var_3 waittill( "death" );

        if ( isdefined( self.script_delay ) )
        {
            wait( self.script_delay );
            continue;
        }

        if ( isdefined( self._id_8154 ) && isdefined( self._id_8153 ) )
        {
            wait( self._id_8154 + _func_0A3( self._id_8153 - self._id_8154 ) );
            continue;
        }

        wait 1;
    }
}

_id_5A17( var_0, var_1, var_2, var_3 )
{
    var_0 waittill( var_1 );

    if ( isdefined( var_2 ) )
        var_2 delete();

    if ( isdefined( var_3 ) )
        var_3 delete();
}

_id_614D( var_0, var_1, var_2 )
{
    self endon( "death" );

    if ( var_2 == "manual_ai" )
    {
        for (;;)
        {
            thread _id_614C( var_0, var_1 );
            self waittill( "auto_ai" );
            _id_6498( var_0, "auto_ai" );
            self waittill( "manual_ai" );
        }
    }
    else
    {
        for (;;)
        {
            _id_6498( var_0, "auto_ai", level.player );
            self waittill( "manual_ai" );
            thread _id_614C( var_0, var_1 );
            self waittill( "auto_ai" );
        }
    }
}

_id_731A()
{
    if ( !isdefined( level._id_724A ) )
        return 0;

    if ( level.player _meth_8178() == "prone" )
        return 1;

    if ( level._id_724B == "cow" && level.player _meth_8178() == "crouch" )
        return 1;

    return 0;
}

_id_915F()
{
    if ( level.player _meth_8178() == "prone" )
        return ( 0, 0, 5 );
    else if ( level.player _meth_8178() == "crouch" )
        return ( 0, 0, 25 );

    return ( 0, 0, 50 );
}

_id_614C( var_0, var_1 )
{
    self endon( "death" );
    self endon( "auto_ai" );
    self._id_0118 = 1;
    self _meth_81A2( var_0._id_6C2C );
    self._id_00AE = level._id_5F70;
    self waittill( "goal" );

    if ( var_1 )
    {
        if ( !level._id_6153[var_0.target] )
            level waittill( var_0.target );
    }

    self._id_0118 = 0;
    var_0 _meth_806C( "auto_ai" );
    var_0 _meth_80FE();
    var_2 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_3 = spawn( "script_model", ( 0, 0, 0 ) );
    var_3._id_807E = 3;

    if ( getdvar( "mg42" ) != "off" )
        var_3 setmodel( "temp" );

    var_3 thread _id_98D9( var_0, var_2 );
    level thread _id_5A17( self, "death", var_2, var_3 );
    level thread _id_5A17( self, "auto_ai", var_2, var_3 );
    var_0._id_737B = 0;
    var_4 = 0;
    var_5 = getentarray( "mg42_target", "targetname" );

    if ( var_5.size > 0 )
    {
        var_6 = 1;
        var_7 = var_5[randomint( var_5.size )].origin;
        thread _id_8B15( var_5 );
        _id_6498( var_0 );
        self._id_9807 = var_2;
        var_0 _meth_806C( "manual_ai" );
        var_0 _meth_80FD( var_2 );
        var_0 notify( "startfiring" );
        var_8 = 15;
        var_9 = 0.08;
        var_10 = 0.05;
        var_2.origin = var_5[randomint( var_5.size )].origin;
        var_11 = 0;

        while ( !isdefined( level._id_724A ) )
        {
            var_7 = var_2.origin;

            if ( distance( var_7, var_5[self._id_48DD].origin ) > var_8 )
            {
                var_12 = vectornormalize( var_5[self._id_48DD].origin - var_7 );
                var_12 = var_12 * var_8;
                var_7 = var_7 + var_12;
            }
            else
                self notify( "next_target" );

            var_2.origin = var_7;
            wait 0.1;
        }

        for (;;)
        {
            for ( var_13 = 0; var_13 < 1; var_13 = var_13 + var_10 )
            {
                var_2.origin = var_7 * ( 1.0 - var_13 ) + ( level.player _meth_808F() + _id_915F() ) * var_13;

                if ( _id_731A() )
                    var_13 = 2;

                wait( var_9 );
            }

            var_14 = level.player _meth_808F();

            while ( !_id_731A() )
            {
                var_2.origin = level.player _meth_808F();
                var_15 = var_2.origin - var_14;
                var_2.origin = var_2.origin + var_15 + _id_915F();
                var_14 = level.player _meth_808F();
                wait 0.1;
            }

            if ( _id_731A() )
            {
                var_11 = gettime() + 1500 + _func_0A3( 4000 );

                while ( _id_731A() && isdefined( level._id_724A.target ) && gettime() < var_11 )
                {
                    var_16 = getentarray( level._id_724A.target, "targetname" );
                    var_16 = var_16[randomint( var_16.size )];
                    var_2.origin = var_16.origin + ( _func_0A3( 30 ) - 15, _func_0A3( 30 ) - 15, _func_0A3( 40 ) - 60 );
                    wait 0.1;
                }
            }

            self notify( "next_target" );

            while ( _id_731A() )
            {
                var_7 = var_2.origin;

                if ( distance( var_7, var_5[self._id_48DD].origin ) > var_8 )
                {
                    var_12 = vectornormalize( var_5[self._id_48DD].origin - var_7 );
                    var_12 = var_12 * var_8;
                    var_7 = var_7 + var_12;
                }
                else
                    self notify( "next_target" );

                var_2.origin = var_7;
                wait 0.1;
            }
        }
    }
    else
    {
        for (;;)
        {
            _id_6498( var_0 );

            while ( !isdefined( level._id_724A ) )
            {
                if ( !var_0._id_737B )
                {
                    var_0 _meth_80FD( level.player );
                    var_0._id_737B = 1;
                    var_3._id_97FF = level.player;
                }

                wait 0.2;
            }

            var_0 _meth_806C( "manual_ai" );
            _id_6498( var_0 );
            var_0 notify( "startfiring" );
            var_11 = gettime() + 1500 + _func_0A3( 4000 );

            while ( var_11 > gettime() )
            {
                if ( isdefined( level._id_724A ) )
                {
                    var_16 = getentarray( level._id_724A.target, "targetname" );
                    var_16 = var_16[randomint( var_16.size )];
                    var_2.origin = var_16.origin + ( _func_0A3( 30 ) - 15, _func_0A3( 30 ) - 15, _func_0A3( 40 ) - 60 );
                    var_0 _meth_80FD( var_2 );
                    var_3._id_97FF = var_2;
                    wait( _func_0A3( 1 ) );
                    continue;
                }

                break;
            }

            var_0 notify( "stopfiring" );
            _id_6498( var_0 );

            if ( var_0._id_737B )
            {
                var_0 _meth_806C( "auto_ai" );
                var_0 _meth_80FE();
                var_0._id_737B = 0;
                var_3._id_97FF = var_3;
                var_3.origin = ( 0, 0, 0 );
            }

            while ( isdefined( level._id_724A ) )
                wait 0.2;

            wait( 0.75 + _func_0A3( 0.2 ) );
        }
    }
}

_id_8B15( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = [];

        for ( var_2 = 0; var_2 < var_0.size; var_2++ )
            var_1[var_2] = 0;

        for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        {
            self._id_48DD = randomint( var_0.size );
            self waittill( "next_target" );

            while ( var_1[self._id_48DD] )
            {
                self._id_48DD++;

                if ( self._id_48DD >= var_0.size )
                    self._id_48DD = 0;
            }

            var_1[self._id_48DD] = 1;
        }
    }
}

_id_6498( var_0, var_1, var_2 )
{
    self _meth_81A2( var_0._id_6C2C );
    self._id_00AE = level._id_5F70;
    self waittill( "goal" );

    if ( isdefined( var_1 ) && var_1 == "auto_ai" )
    {
        var_0 _meth_806C( "auto_ai" );

        if ( isdefined( var_2 ) )
            var_0 _meth_80FD( var_2 );
        else
            var_0 _meth_80FE();
    }

    self _meth_8189( var_0 );
}

_id_98D9( var_0, var_1 )
{
    if ( getdvar( "mg42" ) == "off" )
        return;

    self._id_97FF = self;

    for (;;)
    {
        self.origin = var_1.origin;
        wait 0.1;
    }
}

_id_9F64( var_0 )
{
    var_1 = _func_18E( var_0._id_1380, "targetname" );
    var_2 = 0.5;

    if ( isdefined( var_1._id_82C5 ) )
        var_2 = var_1._id_82C5;

    var_3 = 2;

    if ( isdefined( var_1._id_82C4 ) )
        var_2 = var_1._id_82C4;

    for (;;)
    {
        var_1 waittill( "turret_deactivate" );
        wait( var_2 + _func_0A3( var_3 - var_2 ) );

        while ( !_func_08A( var_1 ) )
        {
            _id_9F11( var_0, var_1 );
            wait 1.0;
        }
    }
}

_id_9F11( var_0, var_1 )
{
    var_2 = _func_0CB();

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        if ( var_2[var_3] _meth_815B( var_0.origin ) && var_2[var_3] _meth_818B( var_1 ) )
        {
            var_4 = var_2[var_3]._id_00DF;
            var_2[var_3]._id_00DF = 0;

            if ( !var_2[var_3] _meth_81F0( var_0 ) )
                var_2[var_3]._id_00DF = var_4;
        }
    }
}

_id_8664()
{
    var_0 = getentarray( "misc_turret", "code_classname" );
    var_1 = _id_0321::_id_448F();

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( isdefined( var_0[var_2]._id_8285 ) )
        {
            switch ( var_0[var_2]._id_8285 )
            {
                case "easy":
                    var_1 = "easy";
                    break;
                case "medium":
                    var_1 = "medium";
                    break;
                case "hard":
                    var_1 = "hard";
                    break;
                case "fu":
                    var_1 = "fu";
                    break;
                default:
                    continue;
            }
        }

        thread _id_614F( var_0[var_2], var_1 );
    }
}

_id_614F( var_0, var_1 )
{
    waittillframeend;
    waittillframeend;

    if ( !isalive( var_0 ) )
        return;

    var_0._id_005A = level._id_615F[var_1]["convergenceTime"];
    var_0._id_94FB = level._id_615F[var_1]["suppressionTime"];
    var_0._id_0006 = level._id_615F[var_1]["accuracy"];
    var_0._id_7466 = level._id_615F[var_1]["playerSpread"];
}

_id_6151( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 0.88;

    self endon( "death" );
    self notify( "stop_mg42_target_drones" );
    self endon( "stop_mg42_target_drones" );
    self._id_3439 = 0;

    if ( !isdefined( self._id_8198 ) )
        self._id_8198 = 0;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    self _meth_806C( "manual_ai" );
    var_3 = _id_0321::_id_448F();

    if ( !isdefined( level._id_343C ) )
        var_4 = 1;
    else
        var_4 = 0;

    for (;;)
    {
        if ( var_4 )
        {
            if ( isdefined( self._id_343E ) )
                self _meth_806C( self._id_2BD0 );
            else if ( var_0 )
                self _meth_806C( "auto_nonai" );
            else
                self _meth_806C( "auto_ai" );

            level waittill( "new_drone" );
        }

        if ( !isdefined( self._id_6A56 ) )
            self._id_6A56 = self._id_005A;

        self._id_005A = 2;

        if ( !var_0 )
        {
            var_5 = self _meth_80E2();

            if ( !isalive( var_5 ) || isplayer( var_5 ) )
            {
                waitframe();
                continue;
            }
            else
                var_1 = var_5.team;
        }
        else
            var_5 = undefined;

        if ( var_1 == "allies" )
            var_6 = "axis";
        else
            var_6 = "allies";

        while ( level._id_343C[var_6]._id_5BAD )
        {
            common_scripts\utility::_id_5E61( "mg42_drones" );

            if ( !level._id_343C[var_6]._id_5BAD )
            {
                common_scripts\utility::_id_A038( "mg42_drones" );
                break;
            }

            var_7 = _id_40D4( var_6, var_2 );
            common_scripts\utility::_id_A038( "mg42_drones" );

            if ( !isdefined( self._id_8198 ) || !self._id_8198 )
            {
                waitframe();
                break;
            }

            if ( !isdefined( var_7 ) )
            {
                waitframe();
                break;
            }

            if ( isdefined( self._id_0E90 ) )
                [[ self._id_0E90 ]]();

            if ( var_0 )
                self _meth_806C( "manual" );
            else
                self _meth_806C( "manual_ai" );

            self _meth_80FD( var_7, ( 0, 0, 32 ) );
            _id_3432( var_7, 1, var_2 );
            self _meth_80FE();
            self _meth_80D6();

            if ( !var_0 && !( isdefined( self _meth_80E2() ) && self _meth_80E2() == var_5 ) )
                break;
        }

        self._id_005A = self._id_6A56;
        self._id_6A56 = undefined;
        self _meth_80FE();
        self _meth_80D6();

        if ( level._id_343C[var_6]._id_5BAD )
        {
            var_4 = 0;
            continue;
        }

        var_4 = 1;
    }
}

_id_3432( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_3 = gettime() + var_1 * 1000;
    var_4 = 0;

    while ( var_3 > gettime() || var_4 )
    {
        common_scripts\utility::_id_5E61( "mg42_drones_target_trace" );
        var_5 = self _meth_8101( 1 );

        if ( !_func_07E( self gettagorigin( "tag_flash" ), var_0.origin + ( 0, 0, 40 ), 0, var_0 ) )
        {
            common_scripts\utility::_id_A038( "mg42_drones_target_trace" );
            break;
        }
        else if ( isdefined( var_5 ) && distance( var_5.origin, self.origin ) < distance( self.origin, var_0.origin ) )
        {
            common_scripts\utility::_id_A038( "mg42_drones_target_trace" );
            break;
        }

        if ( !var_4 )
        {
            self _meth_80D5();
            var_4 = 1;
        }

        common_scripts\utility::_id_A03A( "mg42_drones_target_trace" );
    }

    self _meth_80D6();
    _id_0321::_id_9481( level._id_343C[var_0.team], 1 );
}

_id_40D4( var_0, var_1 )
{
    if ( level._id_343C[var_0]._id_5BAD < 1 )
        return;

    var_2 = undefined;
    var_3 = anglestoforward( self.angles );

    for ( var_4 = 0; var_4 < level._id_343C[var_0]._id_5BAD; var_4++ )
    {
        if ( !isdefined( level._id_343C[var_0]._id_0F6D[var_4] ) )
            continue;

        var_5 = vectortoangles( level._id_343C[var_0]._id_0F6D[var_4].origin - self.origin );
        var_6 = anglestoforward( var_5 );

        if ( vectordot( var_3, var_6 ) < var_1 )
            continue;

        var_2 = level._id_343C[var_0]._id_0F6D[var_4];

        if ( !_func_07E( self gettagorigin( "tag_flash" ), var_2 _meth_8090(), 0, var_2 ) )
        {
            var_2 = undefined;
            continue;
        }

        break;
    }

    var_7 = self _meth_8101( 1 );

    if ( !isdefined( self._id_7675 ) )
    {
        if ( isdefined( var_2 ) && isdefined( var_7 ) && distancesquared( self.origin, var_7.origin ) < distancesquared( self.origin, var_2.origin ) )
            var_2 = undefined;
    }

    return var_2;
}

_id_8072( var_0 )
{
    var_1 = getentarray( "misc_turret", "code_classname" );
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( !isdefined( var_1[var_3].targetname ) || var_1[var_3].targetname != "saw_mgTurretLink" )
            continue;

        if ( isdefined( var_1[var_3]._id_5847 ) )
            continue;

        var_2[var_1[var_3].origin + ""] = var_1[var_3];
    }

    if ( !var_2.size )
        return;

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = var_0[var_4];

        if ( var_5.type == "Path" )
            continue;

        if ( var_5.type == "Begin" )
            continue;

        if ( var_5.type == "End" )
            continue;

        var_6 = anglestoforward( ( 0, var_5.angles[1], 0 ) );

        foreach ( var_11, var_8 in var_2 )
        {
            if ( distance( var_5.origin, var_8.origin ) > 50 )
                continue;

            var_9 = anglestoforward( ( 0, var_8.angles[1], 0 ) );
            var_10 = vectordot( var_6, var_9 );

            if ( var_10 < 0.9 )
                continue;

            var_5._id_9F86 = spawn( "script_origin", var_8.origin );
            var_5._id_9F86.angles = var_8.angles;
            var_5._id_9F86._id_010D = var_5;
            var_5._id_9F86._id_00EB = 45;
            var_5._id_9F86._id_0155 = 45;
            var_5._id_9F86._id_01B3 = 15;
            var_5._id_9F86._id_002C = 15;

            if ( isdefined( var_8._id_00EB ) )
                var_5._id_9F86._id_00EB = _func_0AF( var_8._id_00EB, 45 );

            if ( isdefined( var_8._id_0155 ) )
                var_5._id_9F86._id_0155 = _func_0AF( var_8._id_0155, 45 );

            if ( isdefined( var_8._id_01B3 ) )
                var_5._id_9F86._id_01B3 = _func_0AF( var_8._id_01B3, 15 );

            if ( isdefined( var_8._id_002C ) )
                var_5._id_9F86._id_002C = _func_0AF( var_8._id_002C, 15 );

            var_2[var_11] = undefined;
            var_8 delete();
        }
    }
}

_id_1381( var_0 )
{
    var_1 = getentarray( "misc_turret", "code_classname" );
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( !isdefined( var_1[var_3].targetname ) || _func_117( var_1[var_3].targetname ) != "auto_mgturret" )
            continue;

        if ( !isdefined( var_1[var_3]._id_3975 ) )
            continue;

        if ( !isdefined( var_1[var_3]._id_816E ) )
            var_2[var_1[var_3].origin + ""] = var_1[var_3];
    }

    if ( !var_2.size )
        return;

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = var_0[var_4];

        if ( var_5.type == "Path" )
            continue;

        if ( var_5.type == "Begin" )
            continue;

        if ( var_5.type == "End" )
            continue;

        var_6 = anglestoforward( ( 0, var_5.angles[1], 0 ) );
        var_7 = getarraykeys( var_2 );

        for ( var_3 = 0; var_3 < var_7.size; var_3++ )
        {
            var_8 = var_2[var_7[var_3]];

            if ( distance( var_5.origin, var_8.origin ) > 70 )
                continue;

            var_9 = anglestoforward( ( 0, var_8.angles[1], 0 ) );
            var_10 = vectordot( var_6, var_9 );

            if ( var_10 < 0.9 )
                continue;

            var_5._id_9EDD = var_8;
            var_8._id_010D = var_5;
            var_8._id_57C6 = 1;
            var_2[var_7[var_3]] = undefined;
        }
    }

    var_0 = undefined;
}

_id_5278()
{
    var_0 = getentarray( "misc_turret", "code_classname" );

    if ( !var_0.size )
        return;

    foreach ( var_2 in var_0 )
    {
        var_3 = var_2 _meth_85B0();

        if ( var_3.size > 0 )
            var_2._id_9F3D = var_3[0];
        else if ( isdefined( var_2.targetname ) )
        {
            var_4 = undefined;
            var_5 = _func_0B6( var_2.targetname, "target" );

            if ( var_5.size > 1 )
                var_4 = var_5[0];
            else
                var_4 = _func_0B5( var_2.targetname, "target" );

            if ( isdefined( var_4 ) && var_4.type == "Turret" )
                var_2._id_9F3D = var_4;
        }

        if ( !isdefined( var_2._id_9F3D ) )
            _id_8F7F( var_2 );

        var_2._id_9F3D._id_A571 = 0;
        _id_0F2D( var_2, var_2._id_9F3D );
    }
}

_id_8F7F( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_4 = _func_2C5( "node_turret" );
    var_5 = _id_031A::_id_4348( var_0, 1 );
    var_4 _meth_8568( var_5, var_0.angles[1] );
    var_4.radius = 24;
    _func_022( var_4, var_0 );
    var_0._id_9F3D = var_4;

    if ( var_0 _meth_8445( "TAG_TURRET" ) == -1 )
        var_3 = var_0.origin;
    else
        var_3 = var_0 gettagorigin( "TAG_TURRET" );

    if ( var_1 )
    {
        if ( var_3[2] - var_4.origin[2] < 10 )
            var_4 _meth_8063( 0, "all" );
    }
}

_id_0F2D( var_0, var_1 )
{
    var_2 = !isdefined( var_0._id_81F3 ) || !var_0._id_81F3;

    if ( var_2 )
    {
        var_3 = _id_031C::_id_43A0( var_0.classname );
        var_2 = isdefined( var_3 ) && isdefined( var_3._id_6837 ) && var_3._id_6837 != "";
    }

    if ( !var_2 )
        var_1 _meth_8063( 0, "all" );
    else if ( isdefined( var_0.team ) )
    {
        var_1 _meth_8063( 0, "all" );
        var_1 _meth_8063( 1, var_0.team );
        var_1._id_82B2 = var_0.team;
    }
    else if ( isdefined( var_0._id_82B2 ) )
    {
        var_1 _meth_8063( 0, "all" );
        var_1 _meth_8063( 1, var_0._id_82B2 );
        var_1._id_82B2 = var_0._id_82B2;
    }

    var_1._id_813B = var_0._id_813B;
    var_1._id_813C = var_0._id_813C;
}

_id_805B()
{
    self._id_8AD5 = [];
    self._id_8AD5["connected"] = [];
    self._id_8AD5["ambush"] = [];

    if ( !isdefined( self._id_3975 ) )
        return;

    level._id_8AD4[self._id_3975] = self;

    if ( isdefined( self._id_82C6 ) )
    {
        var_0 = strtok( self._id_82C6, " " );

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            self._id_8AD5["connected"][var_0[var_1]] = 1;
    }

    if ( isdefined( self._id_82C3 ) )
    {
        var_0 = strtok( self._id_82C3, " " );

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            self._id_8AD5["ambush"][var_0[var_1]] = 1;
    }
}

_id_7DF0()
{
    self notify( "gun_placed_again" );
    self endon( "gun_placed_again" );
    self waittill( "restore_default_drop_pitch" );
    wait 1;
    self _meth_85AA();
}

_id_34B3()
{
    thread _id_34B4();
}

_id_34B4()
{
    var_0 = spawn( "script_model", ( 0, 0, 0 ) );
    var_0.origin = self gettagorigin( level._id_7578 );
    var_0.angles = self _meth_8181( level._id_7578 );
    var_0 setmodel( self._id_9F88 );
    var_1 = anglestoforward( self.angles );
    var_1 = var_1 * 100;
    var_0 _meth_82B5( var_1, 0.5 );
    self detach( self._id_9F88, level._id_7578 );
    self._id_9F88 = undefined;
    wait 0.7;
    var_0 delete();
}

_id_9F7F()
{
    self endon( "kill_turret_detach_thread" );
    self endon( "dropped_gun" );
    self waittill( "death" );

    if ( !isdefined( self ) )
        return;

    _id_34B3();
}

_id_9F81()
{
    self endon( "death" );
    self endon( "kill_turret_detach_thread" );
    self waittill( "dropped_gun" );
    self detach( self._id_9F88, level._id_7578 );
}

_id_7DF1()
{
    self._id_7F6A = undefined;
}

_id_7DF3()
{
    self waittill( "turret_deactivate" );
    self _meth_85AA();
}

_id_A0A4( var_0 )
{
    self endon( "death" );
    self endon( "end_mg_behavior" );
    self endon( "stop_updating_enemy_target_pos" );

    for (;;)
    {
        self waittill( "saw_enemy" );
        var_0.origin = self._id_5B22;
    }
}

_id_648F( var_0, var_1 )
{
    self endon( "death" );
    self endon( "end_mg_behavior" );
    self endon( "stop_updating_enemy_target_pos" );
    var_2 = self._id_9EDD.origin + ( 0, 0, 16 );
    var_3 = var_1.origin + ( 0, 0, 16 );

    for (;;)
    {
        waitframe();

        if ( _func_07F( var_0.origin, var_3, 0, undefined ) )
            continue;

        var_4 = vectortoangles( var_2 - var_0.origin );
        var_5 = anglestoforward( var_4 );
        var_5 = var_5 * 8;
        var_0.origin = var_0.origin + var_5;
    }
}

_id_7B2E( var_0 )
{
    self endon( "death" );
    self endon( "end_mg_behavior" );
    self endon( "stop_updating_enemy_target_pos" );
    var_0._id_1B99 = [];

    for (;;)
    {
        var_0._id_1B99[var_0._id_1B99.size] = self.origin + ( 0, 0, 50 );
        wait 0.35;
    }
}

_id_0B6C( var_0, var_1 )
{
    if ( !isalive( self._id_28F4 ) && self _meth_81B9( self._id_28F4 ) )
    {
        var_1.origin = self._id_5B22;
        return;
    }

    var_2 = anglestoforward( var_0.angles );

    for ( var_3 = var_1._id_1B99.size - 3; var_3 >= 0; var_3-- )
    {
        var_4 = var_1._id_1B99[var_3];
        var_5 = vectornormalize( var_4 - var_0.origin );
        var_6 = vectordot( var_2, var_5 );

        if ( var_6 < 0.75 )
            continue;

        var_1.origin = var_4;

        if ( _func_07F( var_0.origin, var_4, 0, undefined ) )
            continue;

        break;
    }
}

_id_3B61( var_0 )
{
    var_1 = _id_42BB( var_0 );
    var_2 = var_1["spot"];
    var_3 = var_1["type"];

    if ( !isdefined( var_2 ) )
        return;

    _id_7D28( var_2 );
    thread _id_A0A4( var_0 );
    thread _id_648F( var_0, var_2 );

    if ( var_3 == "ambush" )
        thread _id_7B2E( var_0 );

    if ( var_2._id_57C6 )
        _id_5C5E( var_2 );
    else
    {
        _id_6FC1( var_2 );
        _id_7F7A( var_2 );
    }

    self notify( "stop_updating_enemy_target_pos" );

    if ( var_3 == "ambush" )
        _id_0B6C( var_2, var_0 );

    var_2 _meth_80FD( var_0 );
}

_id_8CFB( var_0 )
{
    var_0 _meth_806C( "manual" );
    wait 0.5;
    var_0 _meth_806C( "manual_ai" );
}

_id_5C5E( var_0 )
{
    self _meth_818A();
    animscripts\shared::_id_7008( self.primaryweapon, "none" );
    var_1 = _id_43A4( var_0 );
    var_2 = _func_06D( var_0.origin, var_0.angles, var_1 );
    self _meth_815C( var_2 );
    self waittill( "runto_arrived" );
    _id_A1F4( var_0 );
}

_id_6FC1( var_0 )
{
    self _meth_818A();
    self._id_9EDD _id_4CFA();
}

_id_43A4( var_0 )
{
    var_1 = [];
    var_1["saw_bipod_stand"] = level._id_612B["bipod_stand_setup"];
    var_1["saw_bipod_crouch"] = level._id_612B["bipod_crouch_setup"];
    var_1["saw_bipod_prone"] = level._id_612B["bipod_prone_setup"];
    return var_1[var_0._id_01D1];
}

#using_animtree("generic_human");

_id_7F7A( var_0 )
{
    var_1 = self.health;
    var_0 endon( "turret_deactivate" );
    self._id_6149 = var_0;
    self endon( "death" );
    self endon( "dropped_gun" );
    var_2 = _id_43A4( var_0 );
    self._id_9F88 = "weapon_mg42_carry";
    self notify( "kill_get_gun_back_on_killanimscript_thread" );
    animscripts\shared::_id_7008( self._id_01D0, "none" );

    if ( self _meth_8138() )
        self.health = 1;

    self._id_7F6A = %saw_gunner_run_fast;
    self._id_2866 = %saw_gunner_run_fast;
    self attach( self._id_9F88, level._id_7578 );
    thread _id_9F7F();
    var_3 = _func_06D( var_0.origin, var_0.angles, var_2 );
    self _meth_815C( var_3 );
    waitframe();
    common_scripts\utility::_id_23B8( "move" );
    common_scripts\utility::_id_8487( "cover_crouch", ::_id_4DE9 );

    while ( distance( self.origin, var_3 ) > 16 )
    {
        self _meth_815C( var_3 );
        waitframe();
    }

    self notify( "kill_turret_detach_thread" );

    if ( self _meth_8138() )
        self.health = var_1;

    if ( _func_344( "weapon_setup" ) )
        thread common_scripts\utility::_id_71A9( "weapon_setup" );

    self _meth_8139( "setup_done", var_0.origin, var_0.angles, var_2 );
    _id_7DF1();
    self waittillmatch( "setup_done", "end" );
    var_0 notify( "restore_default_drop_pitch" );
    var_0 _id_8BE3();
    animscripts\shared::_id_7008( self.primaryweapon, "right" );
    _id_A1F4( var_0 );
    self detach( self._id_9F88, level._id_7578 );
    self notify( "bcs_portable_turret_setup" );
}

_id_6492()
{
    self _meth_815C( self._id_7FC3 );
}

_id_4DE9()
{
    self endon( "killanimscript" );
    self waittill( "death" );
}

_id_A24D()
{
    if ( !isdefined( self._id_9EDD ) )
        return 0;

    return self._id_9EDD._id_0117 == self;
}

_id_9F6C()
{
    if ( !_id_A24D() )
    {
        common_scripts\utility::_id_23B8( "move" );
        return;
    }

    var_0 = _id_3B6C( "connected" );
    var_1 = var_0["spots"];

    if ( !var_1.size )
    {
        common_scripts\utility::_id_23B8( "move" );
        return;
    }

    var_2 = self._id_010D;

    if ( !isdefined( var_2 ) || !_id_0321::_id_559A( var_1, var_2 ) )
    {
        var_3 = _id_46BE();

        for ( var_4 = 0; var_4 < var_1.size; var_4++ )
        {
            var_2 = common_scripts\utility::random( var_1 );

            if ( isdefined( var_3[var_2.origin + ""] ) )
                return;
        }
    }

    var_5 = var_2._id_9EDD;

    if ( isdefined( var_5._id_7D29 ) )
        return;

    _id_7D28( var_5 );

    if ( var_5._id_57C6 )
        _id_5C5E( var_5 );
    else
        _id_7F7A( var_5 );

    _id_02D6::_id_48EE( var_2._id_9EDD );
}

_id_A1F4( var_0 )
{
    var_1 = self _meth_8189( var_0 );

    if ( var_1 )
    {
        common_scripts\utility::_id_8487( "move", ::_id_9F6C );
        self._id_9EDD = var_0;
        thread _id_614B( var_0 );
        var_0 _meth_806C( "manual_ai" );
        var_0 thread _id_7DF3();
        self._id_9EDD = var_0;
        var_0._id_0117 = self;
        return 1;
    }
    else
    {
        var_0 _meth_85AA();
        return 0;
    }
}

_id_42BB( var_0 )
{
    var_1 = [];
    var_1[var_1.size] = ::_id_3B75;
    var_1[var_1.size] = ::_id_3B77;
    var_1 = common_scripts\utility::array_randomize( var_1 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = [[ var_1[var_2] ]]( var_0 );

        if ( !isdefined( var_3["spots"] ) )
            continue;

        var_3["spot"] = common_scripts\utility::random( var_3["spots"] );
        return var_3;
    }
}

_id_46BE()
{
    var_0 = [];
    var_1 = _func_0CB();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( !isdefined( var_1[var_2]._id_010D ) )
            continue;

        var_0[var_1[var_2]._id_010D.origin + ""] = 1;
    }

    return var_0;
}

_id_3B6C( var_0 )
{
    var_1 = level._id_8AD4;
    var_2 = [];
    var_3 = getarraykeys( var_1 );
    var_4 = _id_46BE();
    var_4[self._id_010D.origin + ""] = undefined;

    for ( var_5 = 0; var_5 < var_3.size; var_5++ )
    {
        var_6 = var_3[var_5];

        if ( var_1[var_6] == self._id_9EDD )
            continue;

        var_7 = getarraykeys( self._id_9EDD._id_8AD5[var_0] );

        for ( var_8 = 0; var_8 < var_7.size; var_8++ )
        {
            if ( var_1[var_6]._id_3975 + "" != var_7[var_8] )
                continue;

            if ( isdefined( var_1[var_6]._id_7D29 ) )
                continue;

            if ( isdefined( var_4[var_1[var_6]._id_010D.origin + ""] ) )
                continue;

            if ( distance( self._id_00AD, var_1[var_6].origin ) > self._id_00AE )
                continue;

            var_2[var_2.size] = var_1[var_6];
        }
    }

    var_9 = [];
    var_9["type"] = var_0;
    var_9["spots"] = var_2;
    return var_9;
}

_id_3B77( var_0 )
{
    return _id_3B6C( "ambush" );
}

_id_3B75( var_0 )
{
    var_1 = _id_3B6C( "connected" );
    var_2 = var_1["spots"];

    if ( !var_2.size )
        return;

    var_3 = [];

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
    {
        if ( !common_scripts\utility::within_fov( var_2[var_4].origin, var_2[var_4].angles, var_0.origin, 0.75 ) )
            continue;

        if ( !_func_07F( var_0.origin, var_2[var_4].origin + ( 0, 0, 16 ), 0, undefined ) )
            continue;

        var_3[var_3.size] = var_2[var_4];
    }

    var_1["spots"] = var_3;
    return var_1;
}

_id_7579()
{
    _id_805B();
    var_0 = 1;
    self._id_57C6 = 1;
    self._id_7D29 = undefined;

    if ( isdefined( self._id_5847 ) )
        return;

    if ( self.spawnflags & var_0 )
        return;

    _id_4CFA();
}

_id_4CFA()
{
    self notify( "stop_checking_for_flanking" );
    self._id_57C6 = 0;
    self _meth_805C();
    self._id_8F0B = 0;
    self _meth_80B3();
    self _meth_85A9( 0 );
    thread _id_7DF0();
}

_id_8BE3()
{
    self _meth_805B();
    self._id_8F0B = 1;
    self makeusable();
    self._id_57C6 = 1;
    thread _id_93DA();
}

_id_93DA()
{
    self endon( "stop_checking_for_flanking" );
    self waittill( "turret_deactivate" );

    if ( isalive( self._id_0117 ) )
        self._id_0117 notify( "end_mg_behavior" );
}

_id_9F30( var_0 )
{
    var_1 = var_0 _meth_80E2();

    if ( !isdefined( var_1 ) )
        return 0;

    return var_1 == self;
}

_id_36AF( var_0 )
{
    _id_A76B( var_0 );
    var_0._id_7D29 = undefined;
}

_id_A76B( var_0 )
{
    var_0 endon( "turret_deactivate" );
    self endon( "death" );
    self waittill( "end_mg_behavior" );
}

_id_7D28( var_0 )
{
    var_0._id_7D29 = self;
    thread _id_36AF( var_0 );
}

_id_43A2( var_0, var_1 )
{
    foreach ( var_4, var_3 in var_0._id_615C )
    {
        if ( var_1 == var_3 )
            return _id_43A3( var_0, var_4 );
    }
}

_id_43A3( var_0, var_1 )
{
    return level._id_A372[var_0.classname][var_1];
}

_id_43A1( var_0, var_1 )
{
    var_2 = level._id_A2CC[var_0.classname][var_1];

    if ( isdefined( var_2 ) && isdefined( var_2._id_615C ) )
        return _id_43A3( var_0, var_2._id_615C );
}

_id_439C( var_0, var_1 )
{
    return var_0._id_615C[var_1];
}

_id_439B( var_0, var_1 )
{
    if ( !isdefined( var_0._id_615C ) )
        return undefined;

    var_2 = level._id_A2CC[var_0.classname][var_1];

    if ( isdefined( var_2 ) && isdefined( var_2._id_615C ) )
        return _id_439C( var_0, var_2._id_615C );

    if ( isdefined( level._id_A384 ) && isdefined( level._id_A384[var_0.classname] ) )
    {
        var_2 = level._id_A384[var_0.classname][var_1];

        if ( isdefined( var_2 ) && isdefined( var_2._id_5410 ) && var_2._id_5410 == "turret" )
            return var_0._id_615C[0];
    }
}

_id_42C5( var_0, var_1 )
{
    if ( isdefined( level._id_A2CC ) && _func_0C0( level._id_A2CC ) )
    {
        var_2 = level._id_A2CC[var_0.classname];

        if ( isdefined( var_2 ) && _func_0C0( var_2 ) )
        {
            foreach ( var_5, var_4 in level._id_A2CC[var_0.classname] )
            {
                if ( isdefined( var_4._id_615C ) && var_4._id_615C == var_1 )
                    return var_5;
            }
        }
    }

    if ( isdefined( level._id_A384 ) && _func_0C0( level._id_A384 ) )
    {
        var_6 = 0;
        var_7 = level._id_A384[var_0.classname];

        if ( isdefined( var_7 ) && _func_0C0( var_7 ) )
        {
            foreach ( var_5, var_4 in level._id_A384[var_0.classname] )
            {
                if ( isdefined( var_4._id_5410 ) && var_4._id_5410 == "turret" )
                {
                    if ( var_6 == var_1 )
                        return var_5;
                    else
                        var_6++;
                }
            }
        }
    }
}

_id_4191( var_0 )
{
    if ( !isdefined( level._id_A2CC ) )
        return undefined;

    if ( !isdefined( level._id_A2CC[var_0] ) )
        return undefined;

    foreach ( var_3, var_2 in level._id_A2CC[var_0] )
    {
        if ( isdefined( var_2._id_615C ) )
            return var_3;
    }
}

_id_408D( var_0 )
{
    var_1 = undefined;
    var_2 = [];

    if ( _func_0C0( var_0 ) )
        var_1 = var_0;
    else
        var_1 = level._id_A2CC[var_0.classname];

    foreach ( var_5, var_4 in var_1 )
    {
        if ( isdefined( var_4._id_615C ) )
            var_2[var_2.size] = var_5;
    }

    return var_2;
}

_id_9F02( var_0 )
{
    if ( isdefined( self ) )
    {
        if ( isdefined( var_0._id_2D32 ) )
            wait( var_0._id_2D32 );
    }

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_80B3();

        if ( !_func_279( self ) && isdefined( var_0._id_2A8A ) )
        {
            var_0 _meth_80D6();
            var_0 notify( "death" );
            var_0 _meth_84EE( 0 );
            var_1 = var_0 _meth_80E2();

            if ( !isdefined( var_1 ) || !isplayer( var_1 ) )
            {
                var_0 setmodel( var_0._id_2A8A );
                return;
            }

            level.player _meth_85E9();

            for (;;)
            {
                var_1 = var_0 _meth_80E2();

                if ( isdefined( var_1 ) && isplayer( var_1 ) )
                {
                    waitframe();
                    continue;
                }

                break;
            }

            if ( !isdefined( var_0.classname ) || !issubstr( var_0.classname, "flak" ) )
            {
                var_0 setmodel( var_0._id_2A8A );
                return;
            }

            return;
        }
        else
            var_0 delete();
    }
}
