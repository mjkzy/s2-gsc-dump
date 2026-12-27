// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_89EA()
{
    self endon( "death" );

    if ( !isdefined( self._id_615C ) )
        return;

    var_0 = self.classname;

    if ( isdefined( level._id_A3D8 ) && isdefined( level._id_A3D8[var_0] ) )
        return;

    level._id_A3D8[self.classname] = 1;

    foreach ( var_8, var_2 in self._id_615C )
    {
        var_3 = _id_02D7::_id_42C5( self, var_8 );

        if ( isdefined( var_3 ) )
        {
            var_4 = _id_0324::_id_0E2D( self, var_3 );

            if ( isdefined( var_4 ) && isdefined( var_4._id_451A ) )
            {
                if ( _func_0C0( var_4._id_45DF ) )
                {
                    foreach ( var_7, var_6 in var_4._id_451A )
                        thread _id_942D( var_6, var_0, self, var_2, var_3, var_7, var_4._id_8C6E, var_4._id_560B );
                }
                else
                    thread _id_942D( var_4._id_45DF, var_0, self, var_2, var_3, "single", var_4._id_8C6E, var_4._id_560B );
            }
        }
    }
}

_id_9F41( var_0, var_1 )
{
    if ( var_0 == self )
        var_2 = 1;
    else
        var_2 = 0;

    self endon( "death" );
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = self.origin[2] - 10.0;
    var_7 = self.angles[1];

    for (;;)
    {
        waittillframeend;

        if ( var_2 )
        {
            var_4 = 0;
            var_5 = isdefined( var_0 _meth_80E2() );

            if ( !isdefined( self._id_81FA ) )
            {
                waitframe();
                continue;
            }
        }
        else
        {
            var_4 = _id_032A::_id_646A( var_6, var_7 );
            var_5 = _id_5654( var_0, var_1 );

            if ( issubstr( self.classname, "halftrack" ) && !var_5 )
            {
                for ( var_8 = 2; var_8 < 7; var_8++ )
                {
                    var_9 = _id_0324::_id_42FF( var_8 );

                    if ( isdefined( var_9 ) )
                    {
                        var_5 = 1;
                        thread _id_0324::_id_48F8( var_9, self, 7, 1 );
                        break;
                    }
                }
            }
        }

        var_10 = var_0 _id_031A::_id_9F0D();

        if ( _id_9F56( var_0 ) )
        {
            if ( var_2 && !var_10 )
                _id_8C6A( var_0 );
            else if ( !var_2 && ( var_5 || var_4 ) )
                _id_8C68( var_0 );

            var_6 = self.origin[2];
            var_7 = self.angles[1];
            wait 0.5;
            continue;
        }

        if ( !var_4 && !var_5 && var_10 )
        {
            if ( var_2 )
                _id_8C67( var_0 );
            else
                _id_8C66( var_0, var_1 );
        }

        var_6 = self.origin[2];
        var_7 = self.angles[1];
        waitframe();
    }
}

_id_5654( var_0, var_1 )
{
    var_2 = var_0 _meth_80E2();

    if ( isdefined( var_2 ) )
        return 1;

    if ( self._id_A20A[var_1] )
        return 1;

    if ( _id_0324::_id_55EC( var_1 ) )
        return 1;

    return 0;
}

_id_942D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = undefined;
    var_9 = getentarray( "actor_ally_usa_smg", "classname" );

    if ( !isdefined( var_9 ) )
        var_8 = var_9[0].model;

    if ( !isdefined( var_8 ) )
        var_8 = "usa_infantrya_org1";

    var_10 = spawn( "script_model", ( 0, 0, 100 ) );
    var_10.angles = ( 0, 0, 0 );

    if ( isdefined( var_7 ) && var_7 )
        var_10 setmodel( var_3.model );
    else
        var_10 setmodel( var_2.model );

    var_10 _id_0331::_id_10CC();
    var_10 _meth_805C();
    var_11 = spawn( "script_model", ( 0, 0, 0 ) );
    var_11.angles = ( 0, 0, 0 );
    var_11 setmodel( var_8 );
    var_11 _id_0331::_id_10CB();
    var_11 _meth_805C();
    var_10 _id_0331::_id_A2D4( [ var_11 ], [ var_0 ], var_6 );
    waitframe();
    var_12 = var_11.origin - var_10.origin;
    var_13 = _func_110( var_11.angles, ( 0, 0, 0 ) );
    var_13 = _func_110( var_13, _func_233( var_10.angles ) );
    level._id_A2CC[var_1][var_4]._id_451E[var_5] = var_12;
    level._id_A2CC[var_1][var_4]._id_451D[var_5] = var_13;
    var_10 delete();
    var_11 delete();
    return [ var_12, var_13 ];
}

_id_0BD4()
{
    if ( !isdefined( self._id_615C ) )
        return;

    foreach ( var_1 in self._id_615C )
        _id_8C68( var_1 );
}

_id_8C68( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    foreach ( var_3, var_2 in var_0._id_9F89 )
    {
        _func_023( var_2 );
        var_2 _meth_8567();
    }

    var_0._id_9F89 = [];
}

_id_8C6A( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_1 = var_0 _meth_85B0();

    if ( !isdefined( var_0._id_A04E ) )
        var_0._id_A04E = [];

    foreach ( var_4, var_3 in var_1 )
    {
        _func_023( var_3 );
        var_0._id_A04E[var_0._id_A04E.size] = var_3;
    }
}

_id_8C67( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_0._id_A04E ) )
        return;

    foreach ( var_3, var_2 in var_0._id_A04E )
    {
        if ( isdefined( var_2 ) )
            _func_022( var_2, var_0 );
    }

    var_0._id_A04E = [];
}

_id_0BD3()
{
    if ( !isdefined( self._id_615C ) )
        return;

    foreach ( var_3, var_1 in self._id_615C )
    {
        var_2 = _id_02D7::_id_42C5( self, var_3 );

        if ( isdefined( var_2 ) )
            _id_8C66( var_1, var_2 );
    }
}

_id_8C66( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_2 = _id_0324::_id_0E2D( self, var_1 );
    var_0._id_9F89 = [];

    if ( isdefined( var_2._id_451E ) )
    {
        foreach ( var_9, var_4 in var_2._id_451E )
        {
            var_5 = var_2._id_451D[var_9];
            var_6 = _func_2C5( "node_turret" );
            var_6._id_A3D5 = var_0;

            if ( isdefined( self._id_82B2 ) )
            {
                var_6 _meth_8063( 0, "all" );
                var_6 _meth_8063( 1, self._id_82B2 );
            }

            if ( !isdefined( var_6 ) )
                return;

            var_7 = var_0.origin + _func_112( var_4, var_0.angles );

            if ( 0 )
            {
                var_8 = _func_110( var_0.angles, var_5 );
                var_6 _meth_8568( var_7, var_8[1] );
            }
            else if ( 1 )
                var_6 _meth_8568( var_7, var_0.angles[1] );

            var_0._id_9F89[var_0._id_9F89.size] = var_6;

            if ( isdefined( var_0._id_4D3B ) && var_0._id_4D3B )
                _func_025( var_6, 1 );

            _func_022( var_6, var_0 );
        }
    }
}

_id_9F56( var_0 )
{
    var_1 = var_0 _meth_85B0();

    if ( isdefined( var_1 ) && var_1.size > 0 )
        return 1;
    else
        return 0;
}

_id_42C4( var_0, var_1 )
{
    var_2 = -1;

    if ( isdefined( level._id_A2CC ) && _func_0C0( level._id_A2CC ) )
    {
        for ( var_2 = 0; var_2 < var_0._id_615C.size; var_2++ )
        {
            if ( var_1 == var_0._id_615C[var_2] )
                break;
        }

        return _id_02D7::_id_42C5( var_0, var_2 );
    }
}

_id_43A8( var_0, var_1 )
{
    if ( isdefined( var_0._id_615C ) )
    {
        foreach ( var_4, var_3 in var_0._id_615C )
        {
            if ( var_1 == var_3 )
                return var_4;
        }
    }
}

_id_9543( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = level.player _meth_8193();

        if ( isdefined( var_1 ) )
            _id_9544( self, var_1, var_0 );

        wait 0.25;

        if ( self.health < self.maxhealth )
            return;
    }
}

_id_9544( var_0, var_1, var_2 )
{
    var_1 endon( "turretownerchange" );
    var_1 endon( "death" );
    level.player endon( "death" );
    self endon( "death" );

    if ( !isdefined( var_2 ) )
        var_2 = 200;

    for (;;)
    {
        var_1 waittill( "turret_fire" );
        var_3 = getdvarint( "cg_fov" ) * getdvarint( "3078" );

        if ( level.player _meth_8214( var_0.origin, var_3, var_2 ) )
        {
            var_4 = var_0 _meth_8283();
            var_5 = var_0 _meth_84C8();
            var_6 = var_0.angles;

            for ( var_7 = 0; level.player _meth_8342() && var_7 < 1; var_7++ )
                _id_30ED( var_0, var_4, var_6 );

            _id_30EE( var_0, var_4, var_5 );
            wait 2;
        }

        if ( self.health < self.maxhealth )
            break;
    }
}

_id_30ED( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = anglestoup( var_0.angles );
    var_5 = var_0 _meth_8289();
    var_6 = _id_0323::_id_6507( var_1 );

    if ( getdvarint( "plane_debug", 0 ) )
        _func_18C( "swerve" );

    var_7 = _func_0A5( 0.25, 0.6 );
    var_8 = "adjust_destination_using_originalangles";

    if ( var_8 == "adjust_angles" )
    {
        var_9 = _func_0A5( 0.0, 10.0 );
        var_10 = _func_0A5( 0.0, 10.0 );
        var_11 = _func_110( ( var_9, var_10, 0.0 ), self.angles );
        var_3 = anglestoforward( var_11 );
    }
    else if ( var_8 == "adjust_destination" || var_8 == "adjust_destination_using_originalangles" )
    {
        var_12 = undefined;

        if ( var_8 == "adjust_destination" )
            var_12 = anglestoforward( self.angles );

        if ( var_8 == "adjust_destination_using_originalangles" )
            var_12 = anglestoforward( var_2 );

        var_13 = _func_0A5( -0.5, 0.5 );
        var_14 = _func_0A5( -0.5, 0.5 );
        var_15 = ( var_13, var_14, _func_0A5( -0.25, 0.25 ) );
        var_16 = _func_112( var_15, var_2 );
        var_3 = vectornormalize( var_12 + var_16 );
        var_3 = var_3 * ( var_6 * var_7 );
        var_17 = -30.0;

        if ( var_14 < 0 )
            var_17 = 30.0;

        var_4 = anglestoforward( _func_110( self.angles, ( 0, 0, var_17 ) ) );
    }

    var_18 = self.origin + var_3;

    if ( getdvarint( "plane_debug", 0 ) )
        var_12 = anglestoforward( self.angles );

    var_19 = _func_0A5( 1.0, 1.5 );
    var_0 _meth_8224( var_18, var_1 * var_19, var_4 );
    wait( var_7 );
}

_id_30EE( var_0, var_1, var_2 )
{
    var_3 = _func_1DB( var_2.target, "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    if ( getdvarint( "plane_debug", 0 ) )
    {

    }

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8447();
        thread _id_032A::_id_0767( var_2 );
        self _meth_827C( var_2 );
        self _meth_8280( var_1, 60 );
    }
}
