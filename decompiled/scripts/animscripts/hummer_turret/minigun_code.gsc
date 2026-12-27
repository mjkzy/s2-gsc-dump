// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main( var_0 )
{
    var_0._id_3BE9 = 0.1;
    var_0._id_2447 = 45;
    var_0._id_3BDD = ::_id_3BDC;
    var_0._id_90CE = ::_id_6202;
    var_0._id_2B96 = 20;
    animscripts\hummer_turret\common::_id_4FA1( var_0, "minigun" );
    waitframe();
    var_0 notify( "turret_ready" );
}

_id_6202( var_0, var_1 )
{
    if ( var_1 _meth_80DE() > 0 )
        var_1 _meth_80DD();
}

_id_3BDC( var_0 )
{
    self endon( "death" );
    self endon( "dismount" );
    var_0 endon( "kill_fireController" );
    var_0 endon( "death" );
    var_0._id_398D = 600;
    var_0._id_398C = 900;
    var_1 = -1;
    var_2 = undefined;
    var_3 = undefined;
    var_0._id_3991 = 250;
    var_0._id_3990 = 2250;
    var_4 = -1;
    var_5 = undefined;
    var_6 = 0;
    var_7 = 0;
    var_0._id_8366 = 15;

    if ( isdefined( var_0._id_8367 ) )
        var_0._id_8366 = var_0._id_8367;

    var_0._id_3C1F = 0;
    animscripts\hummer_turret\common::_id_3103( var_0 );

    for (;;)
    {
        if ( var_0._id_318F && !var_6 && !self._id_56BF )
        {
            var_6 = 1;

            if ( !var_7 )
            {
                var_0 _id_6207();
                var_7 = 1;
            }

            var_0 notify( "startfiring" );
            var_1 = gettime();
            animscripts\hummer_turret\common::_id_32A9( var_0 );
            waitframe();
        }
        else if ( !var_0._id_318F && var_6 )
        {
            if ( !isdefined( var_2 ) )
                var_2 = gettime();

            if ( !isdefined( var_3 ) )
                var_3 = _func_0A5( var_0._id_398D, var_0._id_398C );

            if ( gettime() - var_2 >= var_3 )
            {
                var_6 = 0;
                animscripts\hummer_turret\common::_id_3103( var_0 );
                var_4 = gettime();
                var_2 = undefined;
                var_3 = undefined;
            }
        }
        else if ( !var_0._id_318F && !var_6 && var_7 )
        {
            if ( !isdefined( var_5 ) )
                var_5 = _func_0A5( var_0._id_3991, var_0._id_3990 );

            if ( self._id_56BF || gettime() - var_4 >= var_5 )
            {
                var_0 _meth_80DD();
                var_7 = 0;
                var_5 = undefined;
            }
        }

        if ( var_0._id_9F9F == "fire" )
            var_0._id_3C1F = var_0._id_3C1F + 0.05;

        if ( var_0._id_3C1F > var_0._id_8366 )
        {
            var_0._id_318F = 0;
            var_6 = 0;
            animscripts\hummer_turret\common::_id_3103( var_0 );
            var_4 = -1;
            var_2 = undefined;
            var_3 = undefined;
            thread animscripts\hummer_turret\common::_id_329F( var_0 );
            var_0._id_3C1F = 0;
        }

        waitframe();

        if ( !isdefined( var_0 ) )
            break;
    }
}

_id_6207()
{
    if ( self _meth_80DE() == 1 )
        return;

    self _meth_80DC();

    while ( self _meth_80DE() < 1 )
        waitframe();
}
