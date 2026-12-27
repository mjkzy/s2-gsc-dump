// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_43A0( var_0, var_1 )
{
    var_2 = undefined;

    if ( isdefined( level._id_9F93 ) )
    {
        if ( isdefined( var_1 ) )
        {
            var_2 = var_1 _id_43A5();

            if ( isdefined( var_2 ) )
                var_0 = var_0 + "_" + var_2;
        }

        if ( isdefined( level._id_9F93[var_0] ) )
            level._id_9F93[var_0]._id_915E = var_2;

        return level._id_9F93[var_0];
    }

    return undefined;
}

_id_43A5()
{
    if ( self.classname == "misc_turret_mg42" || self.classname == "misc_turret_m1919" )
    {
        var_0 = undefined;
        var_1 = anglestoforward( ( 0, self.angles[1], 0 ) );
        var_0 = self.origin;
        var_2 = var_0 - var_1 * 20;
        var_3 = var_2 - ( 0, 0, 100 );
        var_4 = _func_080( var_2, var_3, self );
        var_5 = var_2[2] - var_4[2];

        if ( 0 )
        {
            var_6 = ( 0, 0, 1 );

            if ( var_5 < 27 )
                var_6 = ( 1, 0, 0 );
        }

        if ( var_5 < 27 )
        {
            return "crouch";
            return;
        }

        return "stand";
        return;
    }
    else
        return undefined;
}

_id_439F( var_0 )
{
    if ( isdefined( level._id_9F92 ) )
        return level._id_9F92[var_0];

    return undefined;
}

_id_5634( var_0 )
{
    var_1 = var_0.classname;

    if ( isdefined( var_0._id_0165 ) && var_0._id_0165 == "not_movable" )
        return 0;

    if ( isdefined( level._id_9F92 ) && isdefined( level._id_9F92[var_1] ) && isdefined( level._id_9F92[var_1]._id_646B ) )
    {
        if ( isdefined( var_0._id_05F9 ) && isdefined( var_0._id_05F9._id_3DF3 ) && var_0._id_05F9._id_3DF3 )
            return 0;
        else
            return 1;
    }

    return 0;
}

_id_9F51( var_0 )
{
    if ( isdefined( var_0._id_05F9 ) )
        var_0._id_05F9._id_3DF3 = 1;
}

_id_0B21( var_0, var_1, var_2 )
{
    var_3 = self;

    if ( isdefined( var_2 ) && var_2 )
    {
        var_3 endon( "death" );
        var_3._id_00AE = 32;
        var_3._id_00CA = 1;
        var_3 _meth_81A2( var_0.origin );
        var_3 waittill( "goal" );
        var_3._id_00CA = 0;
    }

    if ( isdefined( var_1 ) && var_1 )
    {
        var_3 thread animscripts\turret\_turret_ai::_id_314C( var_0 );
        var_3 waittill( "doEquipAnimAndUseTurret_endScript", var_4 );
        return var_4;
    }
    else
    {
        var_0 _meth_806C( "auto_ai" );
        return var_3 _meth_8189( var_0 );
    }
}

_id_562F( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self;

    if ( isdefined( var_0.classname ) )
        return issubstr( var_0.classname, "misc_turret" );
    else
        return 0;
}

_id_9EF9( var_0, var_1, var_2 )
{
    var_3 = self;

    if ( var_0 )
    {
        var_3._id_1DBF = 1;
        var_3._id_1DC0 = var_1;
        var_3._id_1DC2 = var_2;
    }
    else
    {
        var_3._id_1DBF = 0;
        var_3._id_1DC0 = undefined;
        var_3._id_1DC2 = undefined;
    }
}

_id_9F07()
{
    if ( isdefined( self._id_1DC0 ) )
        self._id_1DBF = 1;
}

_id_9F03()
{
    var_0 = self;
    var_0._id_1DBF = 0;
}

_id_9EF4( var_0, var_1 )
{
    var_2 = self;

    if ( var_0 == -1 )
        var_2._id_1DB7 = undefined;
    else
        var_2._id_1DB7 = var_0;

    if ( var_1 == -1 )
        var_2._id_1DBD = undefined;
    else
        var_2._id_1DBD = var_1;
}

_id_9F57( var_0 )
{
    var_1 = self;
    var_1._id_8C7D = var_0;
}

_id_9F09( var_0, var_1, var_2 )
{
    var_3 = self;

    if ( var_0 )
    {
        var_3 _id_9EF4( var_1, var_2 );
        var_3 _id_9F57( 1 );
    }
    else
    {
        var_3 _id_9EF4( -1, -1 );
        var_3 _id_9F57( 0 );
    }
}

_id_9EFB( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self;
    var_5 endon( "death" );
    var_5 endon( "stop_turret_cycle_through_targets" );
    var_0 = common_scripts\utility::_id_0F97( var_0 );

    for (;;)
    {
        var_0 = common_scripts\utility::_id_0FA0( var_0 );

        if ( var_0.size == 0 )
            break;

        for ( var_6 = undefined; !isdefined( var_6 ) || !var_5 _meth_80FF( var_6.origin + ( 0, 0, 32 ) ); var_6 = common_scripts\utility::random( var_0 ) )
        {
            if ( isdefined( var_6 ) )
                waitframe();
        }

        var_5 _meth_80FD( var_6, ( 0, 0, 0 ), 1, 0 );
        var_7 = _func_0A5( var_1, var_2 );
        wait( var_7 );
        var_5 _meth_80FE();
        var_8 = _func_0A5( var_3, var_4 );
        wait( var_8 );
    }
}

_id_9F1E()
{
    var_0 = "TAG_PITCH";
    var_1 = self.angles;
    var_2 = anglestoforward( self _meth_8181( "TAG_FLASH" ) );
    var_3 = _func_234( var_2, var_1 );
    var_3 = vectornormalize( var_3 );
    var_4 = _func_1E3( var_3[1], var_3[0] );
    var_5 = clamp( var_3[2], -1.0, 1.0 );
    var_6 = _func_0A9( var_5 ) * -1;
    return [ var_6, var_4 ];
}
