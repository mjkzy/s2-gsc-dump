// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_A346( var_0 )
{
    var_1 = var_0.classname;
    var_0._id_299C = [];

    if ( !isdefined( level._id_A3F5[var_0._id_01C8][var_0.classname] ) )
    {

    }

    var_0 thread [[ level._id_A3F5[var_0._id_01C8][var_0.classname] ]]();

    if ( isdefined( var_0._id_82D2 ) )
        var_0 thread _id_5D77( var_0._id_82D2 );

    var_0 thread _id_3EC8();
    var_0 thread _id_A351();

    if ( isdefined( level._id_A2EC ) && isdefined( level._id_A2EC[var_0.classname] ) )
        var_0._id_299C[var_0._id_299C.size] = ::_id_29C9;
}

_id_A353( var_0, var_1 )
{
    var_2 = self._id_01C8;
    var_3 = self.classname;
    var_4 = self.model;
    var_5 = self.targetname;
    thread _id_5A12( var_3 );

    if ( isdefined( level._id_A2F8[var_3] ) )
        thread _id_8458( level._id_A2F8[var_3], level._id_A2F9[var_3] );
    else if ( isdefined( level._id_A2F8[var_4] ) )
        thread _id_8458( level._id_A2F8[var_4], level._id_A2F9[var_4] );

    var_6 = 0;
    thread _id_066A( var_4, var_6 );
    return var_6;
}

_id_A351()
{
    self endon( "nodeath_thread" );
    var_0 = self._id_01C8;
    var_1 = self.classname;
    var_2 = self.model;
    var_3 = self.targetname;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = 0;

    if ( isdefined( self ) )
    {
        self waittill( "death", var_4, var_5, var_6 );

        if ( !isdefined( var_5 ) )
            var_5 = "none";
    }

    var_8 = undefined;

    if ( isdefined( self._id_A3A3 ) )
        var_8 = self._id_A3A3;
    else if ( isdefined( level._id_A3A2 ) && isdefined( level._id_A3A2[var_1] ) )
        var_8 = level._id_A3A2;
    else if ( isdefined( level._id_A3A1[var_1] ) )
        var_8 = level._id_A3A1[var_1];

    var_9 = _id_A353( var_4, var_5 );

    if ( isdefined( level._id_A2F0[var_1] ) )
        _func_17F( level._id_A2F0[var_1]._id_807E, level._id_A2F0[var_1].duration, self.origin, level._id_A2F0[var_1].radius );

    wait 0.5;
}

_id_8458( var_0, var_1 )
{
    if ( isdefined( self._id_8C88 ) && self._id_8C88 )
        return;

    if ( isdefined( var_1 ) && var_1 > 0 )
        wait( var_1 );

    if ( !isdefined( self ) )
        return;

    var_2 = _id_0630();

    if ( 0 )
    {

    }

    if ( isdefined( self ) )
        var_2 setmodel( var_0 );
}

_id_5D77( var_0, var_1 )
{
    var_2 = strtok( var_0, " " );
    common_scripts\utility::_id_0F8A( var_2, ::_id_5D78, var_1 );
}

_id_4890( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_A363 ) )
        level._id_A363 = [];

    if ( !isdefined( level._id_A363[var_0] ) )
        level._id_A363[var_0] = [];

    if ( !isdefined( level._id_A363[var_0][var_2] ) )
        level._id_A363[var_0][var_2] = [];

    foreach ( var_4 in level._id_A363[var_0][var_2] )
    {
        if ( var_1 == var_4 )
            return;
    }

    level._id_A363[var_0][var_2][level._id_A363[var_0][var_2].size] = var_1;
}

_id_5D74()
{
    level notify( "new_lights_delayfxforframe" );
    level endon( "new_lights_delayfxforframe" );

    if ( !isdefined( level._id_3F6C ) )
        level._id_3F6C = 0;

    level._id_3F6C = level._id_3F6C + _func_0A5( 0.2, 0.4 );

    if ( level._id_3F6C > 2 )
        level._id_3F6C = 0;

    waitframe();
    level._id_3F6C = undefined;
}

_id_5A12( var_0 )
{
    _id_5D76( "all", var_0 );
}

_id_5D76( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
        var_1 = var_2;
    else if ( !isdefined( var_1 ) )
        var_1 = self.classname;

    if ( !isdefined( var_0 ) )
        var_0 = "all";

    if ( !isdefined( self._id_5D72 ) )
        return;

    if ( !isdefined( level._id_A363[var_1][var_0] ) )
        return;

    var_3 = level._id_A363[var_1][var_0];
    var_4 = 0;
    var_5 = 2;

    if ( isdefined( self._id_608A ) )
        var_5 = self._id_608A;

    foreach ( var_7 in var_3 )
    {
        var_8 = level._id_A362[var_1][var_7];

        if ( self _meth_8445( var_8._id_95A6 ) > -1 )
            _func_148( var_8._id_359B, self, var_8._id_95A6 );

        var_4++;

        if ( var_4 >= var_5 )
        {
            var_4 = 0;
            waitframe();
        }

        if ( !isdefined( self ) )
            return;

        self._id_5D72[var_7] = undefined;
    }
}

_id_5D78( var_0, var_1 )
{
    level._id_5BB9 = gettime();

    if ( !isdefined( var_0 ) )
        var_0 = "all";

    if ( !isdefined( var_1 ) )
        var_1 = self.classname;

    if ( !isdefined( level._id_A363 ) )
        return;

    if ( !isdefined( level._id_A363[var_1] ) || !isdefined( level._id_A363[var_1][var_0] ) )
        return;

    thread _id_5D74();

    if ( !isdefined( self._id_5D72 ) )
        self._id_5D72 = [];

    var_2 = level._id_A363[var_1][var_0];
    var_3 = 0;
    var_4 = [];

    foreach ( var_6 in var_2 )
    {
        if ( isdefined( self._id_5D72[var_6] ) )
            continue;

        var_7 = level._id_A362[var_1][var_6];

        if ( isdefined( var_7._id_2CAC ) )
            var_8 = var_7._id_2CAC;
        else
            var_8 = 0;

        for ( var_8 = var_8 + level._id_3F6C; isdefined( var_4["" + var_8] ); var_8 = var_8 + 0.05 )
        {

        }

        var_4["" + var_8] = 1;
        self endon( "death" );
        childthread common_scripts\utility::_id_6755( ::_func_147, var_8, var_7._id_359B, self, var_7._id_95A6 );
        self._id_5D72[var_6] = 1;

        if ( !isdefined( self ) )
            break;
    }

    level._id_3F6C = 0;
}

_id_0630()
{
    if ( isdefined( self._id_6297 ) && self._id_6297 )
        var_0 = self._id_6296;
    else
        var_0 = self;

    return var_0;
}

_id_066A( var_0, var_1 )
{
    if ( common_scripts\utility::_id_56C3() || isdefined( self._id_5531 ) && self._id_5531 )
        return;

    level notify( "vehicle_explosion", self.origin );
    self notify( "explode", self.origin );

    if ( isdefined( self._id_508C ) && self._id_508C )
        return;

    var_2 = self._id_01C8;
    var_3 = self.classname;

    if ( var_1 )
        var_3 = "rocket_death" + var_3;

    foreach ( var_5 in level._id_A2F1[var_3] )
        thread _id_5A0A( var_0, var_5, var_2 );
}

_id_5A0A( var_0, var_1, var_2 )
{
    if ( isdefined( var_1._id_A68B ) )
    {
        if ( var_1._id_A68B >= 0 )
            wait( var_1._id_A68B );
        else
            self waittill( "death_finished" );
    }

    if ( !isdefined( self ) )
        return;

    if ( isdefined( var_1.notifystring ) )
        self notify( var_1.notifystring );

    var_3 = _id_0630();

    if ( isdefined( var_1._id_83C2 ) )
        common_scripts\utility::_id_2CBE( var_1._id_83C2, ::delete );

    var_4 = level._id_A2EC[self.classname];

    if ( var_4._id_2F3D )
        _id_233C( var_3 );

    if ( isdefined( var_1._id_359B ) )
    {
        if ( var_1._id_16FE && !isdefined( self._id_2D18 ) )
        {
            if ( isdefined( var_1._id_95A6 ) )
            {
                if ( isdefined( var_1._id_9340 ) && var_1._id_9340 == 1 )
                    thread _id_5EDE( var_1._id_359B, var_1._id_2CAC, var_1._id_95A6 );
                else
                    thread _id_74C1( var_1._id_359B, var_1._id_2CAC, var_1._id_95A6 );
            }
            else
            {
                var_5 = var_3.origin + ( 0, 0, 100 ) - var_3.origin;
                playfx( var_1._id_359B, var_3.origin, var_5 );
            }
        }
        else if ( isdefined( var_1._id_95A6 ) )
        {
            if ( 0 )
            {

            }

            _func_147( var_1._id_359B, _id_2AA4(), var_1._id_95A6 );

            if ( isdefined( var_1._id_7C80 ) )
                _id_2AA4() common_scripts\utility::_id_2CBE( var_1._id_7C80, ::delete );
        }
        else
        {
            var_5 = var_3.origin + ( 0, 0, 100 ) - var_3.origin;
            playfx( var_1._id_359B, var_3.origin, var_5 );
        }
    }
}

_id_5EDE( var_0, var_1, var_2 )
{
    self endon( "stop_looping_death_fx" );

    while ( isdefined( self ) )
    {
        _func_147( var_0, _id_2AA4(), var_2 );
        wait( var_1 );
    }
}

_id_2AA4()
{
    if ( isdefined( self._id_2A88 ) && self._id_2A88 )
        return self;

    if ( !isdefined( self._id_2AA4 ) )
    {
        var_0 = spawn( "script_model", ( 0, 0, 0 ) );
        var_1 = _id_0630();
        var_0 setmodel( self.model );
        var_0.origin = var_1.origin;
        var_0.angles = var_1.angles;
        var_0 _meth_82C2();
        var_0 _meth_805C();
        var_0 _meth_8055( var_1 );
        self._id_2AA4 = var_0;
    }
    else
        self._id_2AA4 setmodel( self.model );

    return self._id_2AA4;
}

_id_74C1( var_0, var_1, var_2 )
{
    var_3 = _id_0630();
    var_4 = spawn( "script_origin", var_3.origin );
    self endon( "fire_extinguish" );
    thread _id_74C2( var_2, var_4 );

    for (;;)
    {
        playfx( var_0, var_4.origin, var_4._id_A1C8 );
        wait( var_1 );
    }
}

_id_74C2( var_0, var_1 )
{
    var_1.angles = self _meth_8181( var_0 );
    var_1.origin = self gettagorigin( var_0 );
    var_1._id_3E40 = anglestoforward( var_1.angles );
    var_1._id_A1C8 = anglestoup( var_1.angles );

    while ( isdefined( self ) && self._id_003B == "script_vehicle" && self _meth_8283() > 0 )
    {
        var_2 = _id_0630();
        var_1.angles = var_2 _meth_8181( var_0 );
        var_1.origin = var_2 gettagorigin( var_0 );
        var_1._id_3E40 = anglestoforward( var_1.angles );
        var_1._id_A1C8 = anglestoup( var_1.angles );
        waitframe();
    }
}

_id_5D75( var_0, var_1, var_2 )
{
    var_3 = strtok( var_0, " ", var_1 );
    common_scripts\utility::_id_0F8A( var_3, ::_id_5D76, var_1, var_2 );
}

_id_3EC8()
{
    var_0 = self.classname;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = "damage";

    if ( isdefined( self.damagecallback ) )
        var_4 = "damage_postcallback";

    while ( self.health > 0 )
    {
        self waittill( var_4, var_5, var_1, var_6, var_7, var_2, var_8, var_9, var_10, var_11, var_3 );

        if ( !isdefined( self ) )
            return;

        foreach ( var_13 in self._id_299C )
            thread [[ var_13 ]]( var_5, var_1, var_6, var_7, var_2, var_8, var_9 );

        var_5 = undefined;
        var_1 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_2 = undefined;
        var_8 = undefined;
        var_9 = undefined;
        var_10 = undefined;
        var_11 = undefined;
        var_3 = undefined;
    }
}

_id_233C( var_0 )
{
    self notify( "clean_up_damagefx" );
    var_1 = self;
    var_2 = level._id_A2EC[var_1.classname];

    foreach ( var_6, var_4 in var_1._id_29C6 )
    {
        var_5 = var_2._id_ACB6[var_6];

        if ( var_4 >= 0 )
        {
            waitframe();

            if ( !isdefined( var_0 ) )
                return;

            if ( 0 )
            {

            }

            _func_148( var_5[var_4], var_0, var_2._id_ACB7[var_6][0] );
            var_1._id_29C6[var_6] = undefined;
        }
    }
}

_id_29C9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "clean_up_damagefx" );
    waitframe();

    if ( !isdefined( self ) )
        return;

    var_7 = self;
    var_8 = level._id_A2EC[var_7.classname];
    var_9 = _id_0630();
    var_10 = var_7 maps\mp\gametypes\_vehicle::_id_A320() / var_7 maps\mp\gametypes\_vehicle::_id_A321();

    if ( isdefined( var_7._id_0F1C ) )
        var_10 = var_10 * var_7._id_0F1C;

    if ( var_8._id_2F3D && var_10 <= 0 )
        return;

    var_10 = clamp( var_10, 0, 1 );

    if ( !isdefined( var_7._id_29C6 ) )
        var_7._id_29C6 = [];

    var_11 = -1;

    if ( var_0 < var_8._id_29AE )
    {

    }
    else if ( var_0 >= var_8._id_29AF )
        var_11 = var_8._id_ACB7.size - 1;
    else
    {
        var_12 = var_3;
        var_13 = 0;

        for ( var_14 = 0; var_14 < var_8._id_ACB7.size; var_14++ )
        {
            if ( !isdefined( var_8._id_ACB5[var_14] ) )
            {
                var_13 = 1;
                break;
            }

            var_15 = var_8._id_ACB5[var_14];
            var_15 = var_15 * var_15;
            var_16 = var_8._id_ACB7[var_14];

            for ( var_17 = 0; var_17 < var_16.size; var_17++ )
            {
                if ( var_17 == 0 )
                    continue;

                var_18 = var_16[var_17];
                var_19 = var_7 gettagorigin( var_18 );
                var_20 = var_12 - var_19;
                var_21 = _func_0E5( var_20 );

                if ( var_21 < var_15 )
                {
                    var_13 = 1;
                    break;
                }
            }

            if ( var_13 )
                break;
        }

        if ( var_13 )
            var_11 = var_14;
    }

    if ( var_11 >= 0 )
    {
        if ( !isdefined( var_7._id_29C6[var_11] ) )
        {
            if ( var_10 <= var_8._id_ACB4[var_11][0] )
                var_7._id_29C6[var_11] = -1;
        }
    }

    foreach ( var_27, var_23 in var_7._id_29C6 )
    {
        var_24 = var_8._id_ACB6[var_27];
        var_25 = var_8._id_ACB4[var_27];

        for ( var_26 = var_24.size - 1; var_26 >= 0; var_26-- )
        {
            if ( var_10 <= var_25[var_26] )
                break;
        }

        if ( var_26 >= 0 && var_26 != var_23 )
        {
            if ( var_23 >= 0 )
            {
                if ( 0 )
                {

                }

                _func_148( var_24[var_23], var_9, var_8._id_ACB7[var_27][0] );
                waitframe();

                if ( !isdefined( self ) )
                    return;
            }

            if ( 0 )
            {

            }

            _func_147( var_24[var_26], var_9, var_8._id_ACB7[var_27][0] );
            var_7._id_29C6[var_27] = var_26;
        }
    }
}
