// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{

}

#using_animtree("generic_human");

_id_1918()
{
    var_0 = %littlebird_bench_assist_falling_idle_guy1;
    var_1 = %littlebird_bench_assist_landing_8_guy1;
    var_2 = _id_0324::_id_0E2D( self._id_0ED5, self._id_0ED8 );

    if ( isdefined( var_2._id_5AF6 ) )
        var_0 = var_2._id_5AF6;

    if ( isdefined( var_2._id_5AF8 ) )
        var_1 = var_2._id_5AF8;

    _id_30B7( var_0, var_1, 0.0 );
    self._id_0ED5 = undefined;
    self._id_0ED8 = undefined;
}

_id_5AF3()
{
    var_0 = _id_0324::_id_0E2D( self._id_0ED5, self._id_0ED8 );
    self _meth_818D( "nogravity" );
    _id_923D( var_0._id_5AF9, var_0._id_5AF6, var_0._id_5AF8, 0 );

    if ( !isalive( self ) )
        return;

    self._id_0ED5 = undefined;
    self._id_0ED8 = undefined;
}

_id_923D( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_4["traverseAnim"] = var_0;
    var_4["traverseNotetrackFunc"] = animscripts\traverse\boost::_id_4B00;

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    var_4["is_traversal"] = var_3;
    var_5 = 0.0;

    if ( isdefined( var_2 ) )
        var_5 = _func_083( var_2, 0.0, 1.0 )[2];

    if ( isdefined( self ) && self.health < 0 )
    {
        self _meth_8028();
        return;
    }

    _id_30B7( var_1, var_2, var_5, self _meth_8199() );
}

_id_30B7( var_0, var_1, var_2, var_3 )
{
    var_4 = self.origin + ( 0, 0, 32 );

    if ( isdefined( var_3 ) )
        var_5 = ( var_4[0], var_4[1], var_3.origin[2] );
    else
        var_5 = _func_080( var_4, self.origin + ( 0, 0, -5120 ) );

    var_6 = distance( var_4, var_5 );
    var_7 = var_6 - 32 - 0.5 + var_2;

    if ( !isdefined( self ) )
        return;

    _id_7155( var_0, var_7, var_2, var_3 );

    if ( !isdefined( self ) )
        return;

    self _meth_810A( "traverse_align", var_1, %body, 1, 0.0, 1 );
    animscripts\shared::_id_3222( "traverse_align", animscripts\traverse\boost::_id_4B00 );

    if ( isdefined( self ) && self.health < 0 )
    {
        self _meth_8028();
        return;
    }
}

_id_438C( var_0, var_1, var_2, var_3 )
{
    return var_0 + var_1 * var_3 + 0.5 * var_2 * _func_0DA( var_3 );
}

_id_438B( var_0, var_1, var_2, var_3 )
{
    if ( var_3 == 0 )
    {
        if ( var_2 == 0 )
            return 999999;

        return ( var_1 - var_0 ) / var_2;
    }

    var_4 = 0.5 * var_3;
    var_5 = var_2;
    var_6 = var_0 - var_1;
    var_7 = _func_0DA( var_5 ) - 4 * var_4 * var_6;

    if ( var_7 < 0 )
        return 999999;

    var_8 = ( -1 * var_5 - _func_0D9( var_7 ) ) / ( 2 * var_4 );

    if ( var_8 >= 0 )
        return var_8;

    var_8 = ( -1 * var_5 + _func_0D9( var_7 ) ) / ( 2 * var_4 );
    return var_8;
}

_id_7155( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_4 = self.origin[2];
    var_5 = _id_438B( 0.0, var_1, self._id_01C9[2], getdvarfloat( "4233" ) );
    self _meth_810A( "idle", var_0, %body, 1, 0.0, 1 );

    if ( var_1 > 0.0 )
    {
        self _meth_818D( "gravity_noclip" );
        var_6 = -1.0;
        var_7 = 0;

        while ( var_6 <= var_1 )
        {
            var_6 = var_4 - self.origin[2];
            var_7 = var_7 + 0.05;
            var_8 = _id_438C( 0.0, self._id_01C9[2], -1.0 * getdvarfloat( "4233" ), 0.05 );

            if ( var_8 < var_6 - var_1 )
                self _meth_818D( "gravity" );

            if ( isdefined( var_3 ) )
            {
                if ( var_7 > var_5 + 1.0 )
                {
                    self _meth_81C2( var_3.origin + ( 0, 0, var_2 ) );
                    break;
                }
            }

            waitframe();
        }
    }

    self _meth_813D( var_0, 0.2 );
}

_id_42C8( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;

    if ( !isdefined( var_1 ) )
    {
        var_2 = self _meth_8199().origin;
        var_3 = self _meth_819A();
    }
    else
    {
        var_2 = var_1;
        var_4 = _func_1F5( var_2, var_0.origin, 1, undefined, var_0 );
        var_3 = undefined;

        foreach ( var_3 in var_4 )
        {
            if ( var_3.type != "End" && ( isdefined( var_3.radius ) && _func_0E1( var_1, var_3.origin ) > var_3.radius || !isdefined( var_3.radius ) && _func_0E1( var_1, var_3.origin ) > self._id_00AE ) )
                break;
        }
    }

    if ( !isdefined( var_3 ) || !isdefined( var_3 ) )
        return 5;

    var_7 = self.angles[1];
    var_8 = "exposed";
    var_9 = var_2 - var_3.origin;
    var_9 = ( var_9[0], var_9[1], 0.0 );
    var_10 = 9;
    var_11 = -1;
    var_12 = spawnstruct();
    self._id_14F1 = undefined;
    return var_12._id_9C66[1];
}

_id_3B79( var_0 )
{
    var_1 = _func_1F5( self.origin, var_0.origin );
    var_2 = undefined;
    var_3 = undefined;

    foreach ( var_5 in var_1 )
    {
        if ( !isdefined( var_2 ) )
        {
            if ( isdefined( var_5._id_001E ) && var_5._id_001E == "seoul_jump_landassist" )
                var_2 = var_5;

            continue;
        }

        var_3 = var_5;
        break;
    }

    return [ var_2, var_3 ];
}
