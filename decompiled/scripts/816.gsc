// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_2BC0()
{
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = _id_0331::_id_42A9();
    var_11 = _id_0331::_id_43C6();

    if ( !isdefined( var_10._id_A5B5 ) && !isdefined( var_10._id_A387 ) )
        return;

    thread _id_A647( var_10 );
    self endon( "death" );
    self endon( "player_dismount" );

    if ( self _meth_8564() == "helicopter" )
    {
        var_12 = 1;
        var_13 = 1;
        var_14 = 1;
    }
    else if ( self _meth_8564() == "4 wheel" )
    {
        var_12 = 2;
        var_13 = 3;
        var_14 = 1;
    }
    else
    {
        var_12 = 1;
        var_13 = 1;
        var_14 = 1;
    }

    if ( isdefined( var_10._id_A5B5 ) )
    {
        var_0 = var_10._id_A5B5["forward"];
        var_1 = var_10._id_A5B5["backward"];
        var_2 = var_10._id_A5B5["turn"];
        var_3 = var_10._id_A5B5["forward_leftarm"];
        var_4 = var_10._id_A5B5["backward_leftarm"];
        var_5 = var_10._id_A5B5["turn_leftarm"];
        var_6 = var_10._id_A5BA;
    }

    if ( isdefined( var_10._id_A387 ) )
    {
        var_7 = var_10._id_A387["forward"];
        var_8 = var_10._id_A387["backward"];
        var_9 = var_10._id_A387["turn"];
    }

    var_15 = level.player._id_AA7F;

    if ( isdefined( var_6 ) )
    {
        var_16 = undefined;
        var_17 = 0;

        if ( isdefined( level._id_73DC ) )
        {
            var_17 = level._id_73DC;
            var_16 = 0;
        }

        var_15 common_scripts\utility::_id_2CBE( var_17, ::_meth_805B );
        thread _id_0331::_id_A2D6( [ var_15 ], [ var_6 ], var_11._id_2961, var_16 );
    }

    var_18 = 0;
    var_19 = 0.5;
    var_20 = 0.07;

    for (;;)
    {
        var_21 = clamp( self _meth_8283() / ( self _meth_84BA() / 2 ), 0, 1 );
        var_15 _meth_83CC( var_6, var_21 );
        var_22 = 0.0;

        if ( var_12 == 1 )
        {
            var_23 = level.player _meth_82F9()[0];

            if ( var_23 < 0 )
                var_22 = var_23 * -1.0;
        }
        else if ( var_12 == 2 )
        {
            if ( level.player _meth_8342() )
                var_22 = 1.0;
        }
        else
        {

        }

        var_24 = 0.0;

        if ( var_13 == 1 )
        {
            var_23 = level.player _meth_82F9()[0];

            if ( var_23 > 0 )
                var_24 = var_23;
        }
        else if ( var_13 == 3 )
        {
            var_23 = level.player _meth_82F9()[0];

            if ( level.player _meth_84F1() )
                var_23 = 1.0;
        }
        else
        {

        }

        var_25 = _func_0F3( gettime() / 350, 0, 2, 2, 0.3 ) * 0.15;
        var_26 = self _meth_8283();
        var_27 = 40;
        var_28 = _func_2CA( 0, 1, var_26 / var_27 );
        var_28 = clamp( var_28, 0, 1 );

        if ( var_14 == 1 )
        {
            var_29 = var_19;
            var_23 = -2.5 * self _meth_828B();
            var_19 = ( var_23 + 1 ) / 2.0;
            var_19 = clamp( var_19 + var_25 * var_28, 0, 1 );
            var_30 = var_29 - var_19;

            if ( common_scripts\utility::_id_562E( level._id_8CA8 ) )
            {
                if ( var_30 < var_20 * -1 )
                    var_19 = var_29 + var_20;
                else if ( var_30 > var_20 )
                    var_19 = var_29 - var_20;
            }
        }
        else
        {

        }

        var_18 = _id_58CB( var_10, var_18, var_15 );
        var_31 = 0;

        if ( isdefined( var_15._id_74B1 ) || isdefined( var_15._id_74B0 ) )
            var_31 = 1;

        _id_A094( var_15, var_31, self, var_0, var_3, var_7, var_22, 0.05 );
        _id_A094( var_15, var_31, self, var_1, var_4, var_8, var_24, 0.05 );
        _id_A094( var_15, var_31, self, var_2, var_5, var_9, var_19, 0.05 );
        waitframe();
    }
}

_id_58CB( var_0, var_1, var_2 )
{
    if ( isdefined( var_0._id_A5B6 ) && isdefined( var_0._id_A5B7 ) )
    {
        if ( self _meth_8564() == "offroad" )
        {
            var_3 = self _meth_848A();

            if ( var_3 && !isdefined( var_2._id_74B1 ) )
                thread _id_7136( var_2, var_0._id_A5B6, var_0._id_A388, var_0._id_A5B7, var_0._id_A389 );
        }
    }

    if ( isdefined( var_0._id_A5BD ) )
    {
        if ( self _meth_8564() == "offroad" )
        {
            var_4 = self _meth_8285();

            if ( var_4 != var_1 )
            {
                if ( var_4 > var_1 && var_4 >= 0 && var_4 <= 3 )
                {
                    if ( isdefined( var_0._id_A5BD[var_4] ) )
                        var_2 thread _id_7129( var_0._id_A5BD[var_4] );

                    if ( isdefined( var_0._id_A38E[var_4] ) )
                        thread _id_712A( var_0._id_A38E[var_4] );
                }
                else if ( var_4 >= -1 && var_4 <= 2 )
                {
                    if ( isdefined( var_0._id_A5BC[var_4] ) )
                        var_2 thread _id_7129( var_0._id_A5BC[var_4] );

                    if ( isdefined( var_0._id_A38D[var_4] ) )
                        thread _id_712A( var_0._id_A38D[var_4] );
                }
            }

            var_1 = var_4;
        }
    }

    return var_1;
}

_id_70B2( var_0 )
{
    self endon( "death" );
    var_1 = _func_065( var_0 );
    self _meth_8146( var_0 );
    wait( var_1 );
    self _meth_813D( var_0, 0.05 );
}

_id_712A( var_0 )
{
    if ( isdefined( self._id_76CB ) )
    {
        self _meth_813D( self._id_76CB, 0.0 );
        self _meth_813D( _func_2C3( self._id_76CB ), 0.0 );
    }

    self _meth_8148( var_0, 1.0, 0.0 );
    self._id_76CB = var_0;
}

_id_7136( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 endon( "death" );
    var_0._id_74B1 = 1;
    var_0 _meth_8146( var_1 );
    self _meth_8146( var_2 );

    while ( self _meth_848A() )
        waitframe();

    var_0 _meth_813D( var_1, 0.0 );
    self _meth_813D( var_2, 0.0 );
    var_5 = _func_065( var_3 );
    var_0 _meth_8146( var_3 );
    self _meth_8146( var_4 );
    wait( var_5 );
    var_0 _meth_813D( var_3, 0.05 );
    self _meth_813D( var_4, 0.05 );
    var_0._id_74B1 = undefined;
}

_id_7129( var_0 )
{
    self endon( "death" );
    var_1 = 0;
    var_2 = 0;

    if ( isdefined( self._id_76C4 ) )
    {
        self _meth_813D( self._id_76C4, 0.0 );
        self _meth_813D( _func_2C3( self._id_76C4 ), 0.0 );
    }

    self._id_76C4 = var_0;

    if ( isdefined( self._id_74B0 ) )
    {
        self._id_74B0++;
        var_1 = 0.5;
        var_2 = var_1 / _func_065( var_0 );
    }
    else
        self._id_74B0 = 1;

    var_3 = _func_065( var_0 );
    var_4 = 0.5;
    self _meth_8146( var_0, 1, var_4 );
    self _meth_8111( var_0, var_2 );
    wait( var_3 - var_4 - var_1 );
    self _meth_813D( var_0, var_4 );
    self._id_74B0--;

    if ( self._id_74B0 <= 0 )
        self._id_74B0 = undefined;
}

_id_A094( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = 1.0;
    var_9 = 0;

    if ( issubstr( var_2.classname, "script_vehicle_usa_jeep_player" ) || issubstr( var_2.classname, "script_vehicle_ger_kubelwagen_player" ) )
        var_9 = 1;

    if ( var_9 && isdefined( var_3 ) )
    {
        var_10 = _func_065( var_3 );
        var_11 = 0.033333335 / var_10;
        var_6 = _func_2CA( var_11, 1, var_6 );
    }

    if ( isdefined( var_5 ) )
    {
        var_12 = _func_2C3( var_5 );

        if ( !var_9 )
        {
            var_2 _meth_8147( var_12, var_6 * var_8, 0.05 );
            var_2 _meth_8147( var_5, 1.0 * var_8, 0.05, 1 );
            var_2 _meth_8111( var_5, 1.0 );
        }
        else
        {
            var_2 _meth_8147( var_12, 1.0 * var_8, 0.05 );
            var_2 _meth_8147( var_5, 1.0 * var_8, 0.0, 1 );
            var_13 = _func_065( var_5 );
            var_10 = var_2 _meth_814A( var_5 );
            var_14 = var_6 - var_10;
            var_2 _meth_83CC( var_5, var_14 * var_13 / var_7 );
        }
    }

    if ( isdefined( var_3 ) )
    {
        var_15 = _func_2C3( var_3 );

        if ( !var_9 )
        {
            var_0 _meth_8147( var_15, var_6 * var_8, 0.05 );
            var_0 _meth_8147( var_3, 1.0 * var_8, 0.05, 1 );
            var_0 _meth_8111( var_3, 1.0 );
        }
        else
        {
            var_16 = var_6;
            var_0 _meth_8147( var_15, 1, var_7 );

            if ( var_1 )
            {
                var_0 _meth_8147( var_3, 0.01, 0.5 );

                if ( var_6 < 0.5 )
                {
                    var_10 = _func_065( var_3 );
                    var_11 = 0.033333335 / var_10;
                    var_16 = _func_2CA( var_11, 1, 0.5 );
                }
            }
            else
                var_0 _meth_8147( var_3, 1.0 * var_8, 0.0, 1 );

            var_13 = _func_065( var_3 );
            var_10 = var_0 _meth_814A( var_3 );
            var_14 = var_16 - var_10;
            var_0 _meth_83CC( var_3, var_14 * var_13 / var_7 );
        }
    }

    if ( isdefined( var_4 ) )
    {
        var_15 = _func_2C3( var_4 );

        if ( !var_9 )
        {
            var_0 _meth_8147( var_15, var_6 * var_8, 0.05 );
            var_0 _meth_8147( var_4, 1.0 * var_8, 0.05, 1 );
            var_0 _meth_8111( var_4, 1.0 );
        }
        else
        {
            var_0 _meth_8147( var_15, 1.0 * var_8, 0.05 );
            var_0 _meth_8147( var_4, 1.0 * var_8, 0.0, 1 );
            var_13 = _func_065( var_4 );
            var_10 = var_0 _meth_814A( var_4 );
            var_14 = var_6 - var_10;
            var_0 _meth_83CC( var_4, var_14 * var_13 / var_7 );
        }
    }
}

_id_A647( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    self endon( "death" );
    self waittill( "player_dismount" );
    waittillframeend;
    waittillframeend;
    waittillframeend;
    waittillframeend;

    if ( isdefined( var_0._id_A5B5 ) )
    {
        var_1 = var_0._id_A5B5["forward"];
        var_2 = var_0._id_A5B5["backward"];
        var_3 = var_0._id_A5B5["turn"];
        var_4 = var_0._id_A5B5["forward_leftarm"];
        var_5 = var_0._id_A5B5["backward_leftarm"];
        var_6 = var_0._id_A5B5["turn_leftarm"];
        var_7 = var_0._id_A5BA;
    }

    if ( isdefined( var_0._id_A387 ) )
    {
        var_8 = var_0._id_A387["forward"];
        var_9 = var_0._id_A387["backward"];
        var_10 = var_0._id_A387["turn"];
    }

    var_11 = level.player._id_AA7F;
    _id_239B( var_11, var_1 );
    _id_239B( var_11, var_2 );
    _id_239B( var_11, var_3 );
    _id_239B( var_11, var_4 );
    _id_239B( var_11, var_5 );
    _id_239B( var_11, var_6 );
    _id_239B( self, var_8 );
    _id_239B( self, var_9 );
    _id_239B( self, var_10 );
}

_id_239B( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        var_0 _meth_813D( _func_2C3( var_1 ), 0.0 );
        var_0 _meth_813D( var_1, 0.0 );
    }
}

_id_4A98()
{
    self endon( "death" );
    self endon( "player_dismount" );

    for (;;)
    {
        if ( level.player _meth_8342() )
            self _meth_8263();

        waitframe();
    }
}
