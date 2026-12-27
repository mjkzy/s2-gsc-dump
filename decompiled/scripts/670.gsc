// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_208F( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( var_0 );

    if ( isdefined( var_1 ) )
        _id_2090( var_1 );

    if ( isdefined( var_4 ) )
        _id_208D( var_4 );

    var_5 = _id_02F5::_id_804A();

    if ( isdefined( var_3 ) && var_3 == 1 )
        thread _id_2AD5( var_0 );

    for (;;)
    {
        wait 0.2;
        var_5 _id_02F5::_id_8041();
        var_6 = _func_0CB();

        foreach ( var_8 in var_6 )
        {
            if ( !isdefined( var_8._id_6682 ) && var_8.team == "allies" )
                var_8._id_6682 = 1;

            if ( !isdefined( var_8._id_6682 ) && var_8.team != "allies" )
                var_8._id_6682 = 0;

            if ( isdefined( var_8._id_6682 ) && var_8._id_6682 == 0 )
                var_5 _id_02F5::_id_8047( var_8 );
        }

        var_10 = var_6.size;

        if ( var_10 > var_2 )
        {
            _id_80A1( var_5 );
            var_11 = var_10 - var_2;

            foreach ( var_13 in var_5._id_0F6D )
            {
                if ( var_11 == 0 )
                    break;

                if ( isalive( var_13 ) && isdefined( var_13._id_5F6E ) )
                    var_13 _id_0321::_id_93D8();

                if ( var_13._id_2D3C == 1 )
                    var_13 delete();
                else
                    var_13 _meth_805A();

                var_11--;
                waitframe();
            }
        }
    }
}

_id_2090( var_0 )
{
    foreach ( var_2 in var_0 )
        _id_0321::_id_0FAB( var_2, ::_id_9B9E );
}

_id_208D( var_0 )
{
    foreach ( var_2 in var_0 )
        _id_0321::_id_0FAB( var_2, ::_id_874D );
}

_id_80A1( var_0 )
{
    foreach ( var_2 in var_0._id_0F6D )
    {
        var_2._id_5A4A = 0;

        if ( !isdefined( var_2._id_5CC9 ) )
            var_2._id_5CC9 = 0;

        if ( !isdefined( var_2._id_2D3C ) )
            var_2 thread _id_9BBE();

        var_2._id_5A4A = var_2._id_5A4A + var_2._id_5CC9;

        if ( !_id_21E8( level.player, var_2 ) )
            var_2._id_5A4A = var_2._id_5A4A + 10;

        var_3 = level.player geteye();

        if ( var_2 _meth_81D8( var_3 ) == 0 )
            var_2._id_5A4A = var_2._id_5A4A + 10;
        else
            var_2._id_5A4A = var_2._id_5A4A - var_2._id_5CC9;

        var_4 = distance( var_2.origin, level.player.origin );

        if ( var_4 > 1024 )
            var_2._id_5A4A = var_2._id_5A4A + 10;
    }

    _id_02F5::_id_8049( var_0, _id_02F5::_id_8043( ::_id_2552 ) );
}

_id_9B9E()
{
    self endon( "death" );
    self._id_5CC9 = 0;

    for (;;)
    {
        wait 0.5;
        self._id_5CC9 = self._id_5CC9 + 0.5;
    }
}

_id_9BBE()
{
    self endon( "death" );
    self._id_2D3C = 1;

    for (;;)
    {
        var_0 = level.player geteye();

        if ( self _meth_81D8( var_0 ) == 1 )
        {
            self._id_2D3C = 0;
            return;
        }

        wait 0.2;
    }
}

_id_2557( var_0, var_1 )
{
    if ( !isdefined( var_0._id_5CC9 ) )
        var_0._id_5CC9 = 0;

    if ( !isdefined( var_1._id_5CC9 ) )
        var_1._id_5CC9 = 0;

    return var_0._id_5CC9 > var_1._id_5CC9;
}

_id_2552( var_0, var_1 )
{
    return var_0._id_5A4A > var_1._id_5A4A;
}

_id_21E8( var_0, var_1 )
{
    var_2 = anglestoforward( var_0.angles );
    var_3 = var_1.origin - var_0.origin;
    var_4 = vectordot( var_2, var_3 );
    return var_4 > 0;
}

_id_874D()
{
    self._id_6682 = 1;
}

_id_2AD5( var_0 )
{
    level endon( var_0 );
    var_1 = _id_8A14();
    thread _id_2D31( var_0, var_1 );

    for (;;)
    {
        waitframe();
        var_2 = _func_0CB();
        var_1 settext( "" + var_2.size );

        foreach ( var_4 in var_2 )
        {
            var_5 = ( 0, 1, 0 );

            if ( isdefined( var_4.team ) && var_4.team != "allies" )
                var_5 = ( 1, 0, 0 );
        }
    }
}

_id_2D31( var_0, var_1 )
{
    level waittill( var_0 );
    var_1 destroy();
}

_id_8A14()
{
    var_0 = newhudelem();
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.x = 40;
    var_0.y = 40;
    var_0.alpha = 0.6;
    var_0.fontscale = 1.5;
    var_0.foreground = 1;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    return var_0;
}
