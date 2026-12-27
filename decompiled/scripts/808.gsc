// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5648()
{
    var_0 = 1;

    if ( isdefined( self._id_A30F ) )
        var_0 = self._id_A30F;

    if ( !isdefined( self._id_A20A ) )
        return 0;

    for ( var_1 = var_0; var_1 < self._id_A20A.size; var_1++ )
    {
        if ( self._id_A20A[var_1] )
            return 1;
    }

    return 0;
}

_id_5649( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_3 = 1;

    if ( isdefined( self._id_A30F ) )
        var_3 = self._id_A30F;

    if ( var_3 == 0 )
        return 0;

    if ( !isdefined( self._id_A20A ) )
        return 0;

    for ( var_4 = 0; var_4 < var_3; var_4++ )
    {
        if ( isdefined( var_0 ) && var_4 == var_0 )
            continue;

        if ( self._id_A20A[var_4] )
        {
            if ( !var_1 && _id_5586( var_4 ) )
                continue;

            if ( !var_2 && _id_5585( var_4 ) )
                continue;

            return 0;
        }
    }

    return 1;
}

_id_5586( var_0 )
{
    foreach ( var_2 in self._id_A037 )
    {
        if ( isdefined( var_2._id_A390 ) && var_2._id_A390 == var_0 )
            return 1;
    }

    return 0;
}

_id_5585( var_0 )
{
    foreach ( var_2 in self._id_7FBA )
    {
        if ( isdefined( var_2._id_3E14 ) && var_2._id_3E14 == var_0 || isdefined( var_2._id_829B ) && var_2._id_829B == var_0 )
            return 1;
    }

    return 0;
}

_id_5588( var_0 )
{
    var_1 = 1;

    if ( isdefined( self._id_A30F ) )
        var_1 = self._id_A30F;

    if ( var_0._id_A390 < self._id_A30F )
        return 1;
    else
        return 0;
}

_id_55EB( var_0 )
{
    var_1 = 1;

    if ( isdefined( self._id_A30F ) )
        var_1 = self._id_A30F;

    if ( var_0 < var_1 )
        return 1;
    else
        return 0;
}

_id_A336( var_0 )
{
    return _id_418F( var_0 ) != -1;
}

_id_418F( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    var_1 = 1;

    if ( isdefined( self._id_A30F ) )
        var_1 = self._id_A30F;

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        if ( var_0 && _id_5585( var_2 ) )
            continue;

        if ( !self._id_A20A[var_2] )
            return var_2;
    }

    return -1;
}

_id_33FA( var_0 )
{
    var_1 = 0;

    if ( isdefined( var_0._id_33F5["crash"] ) && _func_031( var_0._id_33F5["crash"] ) && var_0._id_33F5["crash"] == "depends_on_speed" )
        var_1 = 1;

    if ( var_1 )
    {
        var_2 = 1.0;

        if ( isdefined( var_0._id_33F5["new_driver"] ) )
        {
            var_3["new_driver"] = var_0._id_33F5["new_driver"];
            var_2 = var_2 - var_0._id_33F5["new_driver"];
        }

        if ( _id_5650() )
            var_3["crash"] = undefined;
        else
        {
            var_4 = var_0 _meth_8283();
            var_5 = max( var_4 / _id_0323::_id_6507( 80 ), 0.1 );
            var_3["crash"] = _func_0AF( var_5, var_2 );
            var_2 = var_2 - var_3["crash"];
        }

        if ( isdefined( var_0._id_33F5["stop"] ) )
            var_3["stop"] = var_0._id_33F5["stop"] * var_2;

        if ( isdefined( var_0._id_33F5["play_anim"] ) )
            var_3["play_anim"] = var_0._id_33F5["play_anim"] * var_2;
    }
    else
    {
        var_3["new_driver"] = var_0._id_33F5["new_driver"];
        var_3["stop"] = var_0._id_33F5["stop"];
        var_3["play_anim"] = var_0._id_33F5["play_anim"];

        if ( _id_5650() )
            var_3["crash"] = undefined;
        else
            var_3["crash"] = var_0._id_33F5["crash"];
    }

    var_6 = getarraykeys( var_3 );
    var_7 = 0;

    foreach ( var_9 in var_6 )
    {
        if ( isdefined( var_3[var_9] ) && var_3[var_9] > 0.0 )
            var_3[var_9] = var_7 + var_3[var_9];
        else if ( isdefined( var_3[var_9] ) )
        {
            var_3[var_9] = undefined;
            continue;
        }
        else
            var_3[var_9] = var_7;

        var_7 = var_3[var_9];
    }

    var_6 = getarraykeys( var_3 );
    var_11 = _func_0A5( 0.0, 1.0 );

    foreach ( var_9 in var_6 )
    {
        if ( var_11 < var_3[var_9] )
            return var_9;
    }

    return "";
}

_id_33FE( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = self _meth_8283();
    var_5 = _func_2CA( 1.0, 8.0, var_4 / 50.0 );

    if ( isdefined( self._id_33F7 ) )
        var_6 = var_4 / ( self._id_33F7 * 20 );
    else
        var_6 = var_4 / ( var_5 * 20 );

    if ( var_0 != "emp" )
    {
        self notify( "driver dead" );
        self._id_2A80 = 1;
    }

    while ( self _meth_8283() > 0 && var_4 > 0 )
    {
        if ( var_2 )
            self _meth_8280( var_4, 10, 10 );
        else
            self _meth_8224( self.origin + anglestoforward( self.angles ) * 200.0, var_4 );

        var_4 = var_4 - var_6;
        waitframe();

        if ( !isdefined( self ) )
            return;
    }

    self _meth_8280( 0.0, 1, 1 );
    _id_0324::_id_4945( 1.0, var_0 );
}

_id_33FC( var_0, var_1 )
{
    var_2 = self.angles;
    var_3 = 0;

    if ( var_3 )
    {
        _id_0331::_id_A2D6( [ self ], [ self._id_33F6 ] );
        self _meth_813D( self._id_33F6, 0.0 );
        self _meth_8279( self.origin, var_2, 0, 0, 1 );
    }
    else
    {
        var_4 = _func_065( self._id_33F6 );
        self _meth_813E( self._id_33F6 );
        wait( var_4 );
        self _meth_813D( self._id_33F6, 0.0 );
    }
}

_id_33FB( var_0, var_1 )
{
    var_2 = self _meth_8283();

    if ( var_2 < 20 )
    {
        self _meth_8280( _id_0323::_id_6507( 25.0 ), 25 );
        waitframe();
    }

    if ( _id_0323::_id_570E() || _id_0323::_id_5669() )
        _id_032B::_id_3F2D( var_1, self._id_271E, var_0 );
    else
        _id_032B::_id_4946( var_1, self._id_271E, var_0 );
}

_id_33FD()
{
    return 0;
}

_id_5647()
{
    if ( _id_0323::_id_570E() || _id_0323::_id_5669() )
    {
        var_0 = "TAG_ORIGIN";

        if ( self _meth_8445( "TAG_GROUND" ) != -1 )
            var_0 = "TAG_GROUND";

        var_1 = self gettagorigin( var_0 );
        var_2 = _func_080( var_1 + ( 0, 0, 20 ), var_1 - ( 0, 0, 20 ), self );

        if ( var_1[2] > var_2[2] + 5 )
        {
            return 0;
            return;
        }

        return 1;
        return;
    }
    else
        return 1;
}

_id_5650()
{
    if ( self _meth_8283() == 0 )
        return _id_5647();

    return 0;
}

_id_55D8()
{
    if ( self _meth_828C() > 0.0 )
        return 1;
    else
        return 0;
}

_id_4A94( var_0 )
{
    self endon( "death" );
    var_0 endon( "cancel_driverdead" );

    if ( _id_0323::_id_5669() )
        return;

    var_1 = undefined;
    var_0 endon( "jumping_out" );
    var_0 endon( "jumpedout" );
    var_2 = var_0._id_A390;
    var_0 waittill( "death", var_1, var_3, var_4 );
    thread _id_30AC( var_0, var_1, var_2 );
}

_id_30AC( var_0, var_1, var_2 )
{
    if ( !_id_5649( var_2 ) )
        return;

    var_3 = "find_result";

    while ( var_3 == "find_result" )
    {
        var_3 = _id_33FA( self );

        if ( isdefined( self._id_A350 ) )
            var_3 = "stop";

        switch ( var_3 )
        {
            case "stop":
                var_4 = !_id_55D8();
                _id_33FE( "driver_death_stop", var_1, var_4 );
                break;
            case "crash":
                _id_33FB( "driver_death_crash", var_1 );
                break;
            case "new_driver":
                var_5 = _id_33FD();

                if ( var_5 )
                    break;
                else
                {
                    var_3 = "find_result";
                    self._id_33F5["new_driver"] = 0.0;
                }

                break;
            case "play_anim":
                _id_33FC( "driver_death_animate", var_1 );
                break;
            default:
                break;
        }
    }
}
