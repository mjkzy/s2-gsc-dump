// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_528C()
{
    var_0 = getentarray( "generic_flickering", "targetname" );
    var_1 = getentarray( "generic_pulsing", "targetname" );
    var_2 = getentarray( "generic_double_strobe", "targetname" );
    var_3 = getentarray( "burning_trash_fire", "targetname" );
    var_4 = getentarray( "scripted_light", "targetname" );
    common_scripts\utility::_id_0FB2( var_0, ::_id_4025 );
    common_scripts\utility::_id_0FB2( var_1, ::_id_402D );
    common_scripts\utility::_id_0FB2( var_2, ::_id_4021 );
    common_scripts\utility::_id_0FB2( var_3, ::_id_1DB0 );
    common_scripts\utility::_id_0FB2( var_4, ::_id_525A );
}

_id_55B1( var_0 )
{
    return var_0.classname == "light_spot" || var_0.classname == "light_omni" || var_0.classname == "light";
}

_id_3D65( var_0, var_1, var_2, var_3 )
{
    self endon( "kill_flicker" );
    var_4 = var_0;
    var_5 = 0.0;
    common_scripts\utility::_id_3799( "stop_flicker" );

    for (;;)
    {
        if ( common_scripts\utility::_id_3794( "stop_flicker" ) )
            waitframe();
        else
        {
            var_6 = var_4;
            var_4 = var_0 + ( var_1 - var_0 ) * _func_0A3( 1.0 );

            if ( var_2 != var_3 )
                var_5 = var_5 + _func_0A5( var_2, var_3 );
            else
                var_5 = var_5 + var_2;

            if ( var_5 == 0 )
                var_5 = var_5 + 0.0000001;

            for ( var_7 = ( var_6 - var_4 ) * ( 1 / var_5 ); var_5 > 0 && !common_scripts\utility::_id_3794( "stop_flicker" ); var_5 = var_5 - 0.05 )
            {
                self _meth_804C( var_4 + var_7 * var_5 );
                waitframe();
            }
        }
    }
}

_id_5A04( var_0 )
{
    var_1 = getentarray( var_0, "script_noteworthy" );
    var_2 = undefined;
    var_3 = 100000000.0;

    foreach ( var_5 in var_1 )
    {
        var_6 = distance( self.origin, var_5.origin );

        if ( var_6 < var_3 )
        {
            var_2 = var_5;
            var_3 = var_6;
        }
    }

    if ( isdefined( var_2 ) )
    {
        var_2 waittill( "damage", var_8, var_9, var_10, var_11, var_12, var_13, var_14 );
        self notify( "kill_flicker" );
        waitframe();
        self _meth_804C( ( 0, 0, 0 ) );
    }
}

_id_402D()
{
    if ( getdvar( "233" ) == "1" )
    {
        self _meth_81DF( 0 );
        return;
    }

    var_0 = self _meth_81DE();
    var_1 = 0.05;
    var_2 = var_0;
    var_3 = 0.3;
    var_4 = 0.6;
    var_5 = ( var_0 - var_1 ) / ( var_3 / 0.05 );
    var_6 = ( var_0 - var_1 ) / ( var_4 / 0.05 );

    for (;;)
    {
        var_7 = 0;

        while ( var_7 < var_4 )
        {
            var_2 = var_2 - var_6;
            var_2 = clamp( var_2, 0, 100 );
            self _meth_81DF( var_2 );
            var_7 = var_7 + 0.05;
            waitframe();
        }

        wait 1;
        var_7 = 0;

        while ( var_7 < var_3 )
        {
            var_2 = var_2 + var_5;
            var_2 = clamp( var_2, 0, 100 );
            self _meth_81DF( var_2 );
            var_7 = var_7 + 0.05;
            waitframe();
        }

        wait 0.5;
    }
}

_id_4021()
{
    if ( getdvar( "233" ) == "1" )
    {
        self _meth_81DF( 0 );
        return;
    }

    var_0 = self _meth_81DE();
    var_1 = 0.05;
    var_2 = 0;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = 0;
    var_6 = [];

    if ( isdefined( self._id_0165 ) )
    {
        var_7 = getentarray( self._id_0165, "targetname" );

        for ( var_8 = 0; var_8 < var_7.size; var_8++ )
        {
            if ( _id_55B1( var_7[var_8] ) )
            {
                var_5 = 1;
                var_6[var_6.size] = var_7[var_8];
            }

            if ( var_7[var_8].classname == "script_model" )
            {
                var_3 = var_7[var_8];
                var_4 = _func_18E( var_3.target, "targetname" );
                var_2 = 1;
            }
        }
    }

    for (;;)
    {
        self _meth_81DF( var_1 );

        if ( var_2 )
        {
            var_3 _meth_805C();
            var_4 _meth_805B();
        }

        wait 0.8;
        self _meth_81DF( var_0 );

        if ( var_2 )
        {
            var_3 _meth_805B();
            var_4 _meth_805C();
        }

        wait 0.1;
        self _meth_81DF( var_1 );

        if ( var_2 )
        {
            var_3 _meth_805C();
            var_4 _meth_805B();
        }

        wait 0.12;
        self _meth_81DF( var_0 );

        if ( var_2 )
        {
            var_3 _meth_805B();
            var_4 _meth_805C();
        }

        wait 0.1;
    }
}

_id_4468( var_0 )
{
    var_1 = getentarray( "light_flicker_model", "targetname" );
    var_2 = [];
    var_3 = common_scripts\utility::_id_4461( var_0, var_1 );

    if ( isdefined( var_3 ) )
        var_2[0] = var_3;

    return var_2;
}

_id_4025()
{
    if ( getdvar( "233" ) == "1" )
    {
        self _meth_81DF( 0 );
        return;
    }

    self endon( "stop_dynamic_light_behavior" );
    self endon( "death" );
    self._id_5DB0 = 0;
    self._id_5DD3 = undefined;
    self._id_A028 = undefined;
    self._id_5DAF = 0;
    self._id_5DAE = [];
    self._id_5DB2 = undefined;
    self._id_5DB3 = [];

    if ( isdefined( self.script_exploder ) )
    {
        self._id_5DB2 = common_scripts\utility::_id_41ED();

        foreach ( var_1 in self._id_5DB2 )
        {
            if ( isdefined( var_1._id_0165 ) && var_1._id_0165 == "on" )
            {
                if ( !isdefined( self._id_5DD3 ) )
                    self._id_5DD3[0] = var_1;
                else
                    self._id_5DD3[self._id_5DD3.size] = var_1;

                continue;
            }

            if ( isdefined( var_1._id_0165 ) && var_1._id_0165 == "off" )
            {
                if ( !isdefined( self._id_A028 ) )
                    self._id_A028[0] = var_1;
                else
                    self._id_A028[self._id_A028.size] = var_1;

                self._id_A027 = var_1;
                continue;
            }

            if ( _id_55B1( var_1 ) )
            {
                self._id_5DAF = 1;
                self._id_5DAE[self._id_5DAE.size] = var_1;
            }
        }

        self._id_5DB0 = 1;
    }

    if ( isdefined( self._id_0165 ) )
        self._id_5DB3 = getentarray( self._id_0165, "targetname" );

    if ( !self._id_5DB3.size && !isdefined( self._id_5DB2 ) )
        self._id_5DB3 = _id_4468( self.origin );

    for ( var_3 = 0; var_3 < self._id_5DB3.size; var_3++ )
    {
        if ( _id_55B1( self._id_5DB3[var_3] ) )
        {
            self._id_5DAF = 1;
            self._id_5DAE[self._id_5DAE.size] = self._id_5DB3[var_3];
        }

        if ( self._id_5DB3[var_3].classname == "script_model" )
        {
            var_4 = self._id_5DB3[var_3];

            if ( !isdefined( self._id_5DD3 ) )
                self._id_5DD3[0] = var_4;
            else
                self._id_5DD3[self._id_5DD3.size] = var_4;

            if ( !isdefined( self._id_A028 ) )
                self._id_A028[0] = _func_18E( var_4.target, "targetname" );
            else
                self._id_A028[self._id_A028.size] = _func_18E( var_4.target, "targetname" );

            self._id_5DB0 = 1;
        }
    }

    if ( isdefined( self._id_5DD3 ) )
    {
        foreach ( var_4 in self._id_5DD3 )
        {
            if ( isdefined( var_4 ) && isdefined( var_4._id_81BB ) )
            {
                var_4._id_359B = common_scripts\utility::_id_281B( var_4._id_81BB );
                var_6 = ( 0, 0, 0 );
                var_7 = ( 0, 0, 0 );

                if ( isdefined( var_4._id_8260 ) )
                {
                    var_8 = strtok( var_4._id_8260, ", " );

                    if ( var_8.size < 3 )
                    {

                    }
                    else if ( var_8.size == 6 )
                    {
                        var_9 = _func_0AD( var_8[0] );
                        var_10 = _func_0AD( var_8[1] );
                        var_11 = _func_0AD( var_8[2] );
                        var_6 = ( var_9, var_10, var_11 );
                        var_9 = _func_0AD( var_8[3] );
                        var_10 = _func_0AD( var_8[4] );
                        var_11 = _func_0AD( var_8[5] );
                        var_7 = ( var_9, var_10, var_11 );
                    }
                    else
                    {
                        var_9 = _func_0AD( var_8[0] );
                        var_10 = _func_0AD( var_8[1] );
                        var_11 = _func_0AD( var_8[2] );
                        var_6 = ( var_9, var_10, var_11 );
                    }
                }

                var_4._id_359B.v["origin"] = var_4.origin + var_6;
                var_4._id_359B.v["angles"] = var_4.angles + var_7;
            }
        }
    }

    thread _id_4023();
    thread _id_4022();
}

_id_4023()
{
    common_scripts\utility::_id_3799( "flicker_on" );

    if ( isdefined( self._id_81ED ) && self._id_81ED != "nil" )
    {
        for (;;)
        {
            level waittill( self._id_81ED );
            common_scripts\utility::_id_379A( "flicker_on" );

            if ( isdefined( self._id_81EE ) && self._id_81EE != "nil" )
            {
                level waittill( self._id_81EE );
                common_scripts\utility::_id_3796( "flicker_on" );
            }
        }
    }
    else
        common_scripts\utility::_id_379A( "flicker_on" );
}

_id_4024()
{
    var_0 = self _meth_81DE();

    if ( !common_scripts\utility::_id_3794( "flicker_on" ) )
    {
        if ( self._id_5DB0 )
        {
            if ( isdefined( self._id_5DD3 ) )
            {
                foreach ( var_2 in self._id_5DD3 )
                {
                    var_2 _meth_805C();

                    if ( isdefined( var_2._id_359B ) )
                        var_2._id_359B common_scripts\utility::pauseeffect();
                }
            }

            if ( isdefined( self._id_A028 ) )
            {
                foreach ( var_5 in self._id_A028 )
                    var_5 _meth_805B();
            }
        }

        self _meth_81DF( 0 );

        if ( self._id_5DAF )
        {
            for ( var_7 = 0; var_7 < self._id_5DAE.size; var_7++ )
                self._id_5DAE[var_7] _meth_81DF( 0 );
        }

        common_scripts\utility::_id_379C( "flicker_on" );
        self _meth_81DF( var_0 );

        if ( self._id_5DAF )
        {
            for ( var_7 = 0; var_7 < self._id_5DAE.size; var_7++ )
                self._id_5DAE[var_7] _meth_81DF( var_0 );
        }

        if ( self._id_5DB0 )
        {
            if ( isdefined( self._id_5DD3 ) )
            {
                foreach ( var_2 in self._id_5DD3 )
                {
                    var_2 _meth_805B();

                    if ( isdefined( var_2._id_359B ) )
                        var_2._id_359B _id_0321::_id_7DD3();
                }
            }

            if ( isdefined( self._id_A028 ) )
            {
                foreach ( var_5 in self._id_A028 )
                    var_5 _meth_805C();
            }
        }
    }
}

_id_4022()
{
    self endon( "stop_dynamic_light_behavior" );
    self endon( "death" );
    var_0 = 0.2;
    var_1 = 1.5;
    var_2 = self _meth_81DE();
    var_3 = 0;
    var_4 = var_2;
    var_5 = 0;

    while ( isdefined( self ) )
    {
        _id_4024();

        for ( var_5 = _func_0A4( 1, 10 ); var_5; var_5-- )
        {
            _id_4024();
            wait( _func_0A5( 0.05, 0.1 ) );

            if ( var_4 > 0.2 )
            {
                var_4 = _func_0A5( 0, 0.3 );

                if ( self._id_5DB0 )
                {
                    foreach ( var_7 in self._id_5DD3 )
                    {
                        var_7 _meth_805C();

                        if ( isdefined( var_7._id_359B ) )
                            var_7._id_359B common_scripts\utility::pauseeffect();
                    }
                }

                if ( isdefined( self._id_A028 ) )
                {
                    foreach ( var_10 in self._id_A028 )
                        var_10 _meth_805B();
                }
            }
            else
            {
                var_4 = var_2;

                if ( self._id_5DB0 )
                {
                    if ( isdefined( self._id_5DD3 ) )
                    {
                        foreach ( var_7 in self._id_5DD3 )
                        {
                            var_7 _meth_805B();

                            if ( isdefined( var_7._id_359B ) )
                                var_7._id_359B _id_0321::_id_7DD3();
                        }
                    }

                    if ( isdefined( self._id_A028 ) )
                    {
                        foreach ( var_10 in self._id_A028 )
                        {
                            var_10 _meth_805C();
                            _id_0359::_id_2D7F( "light_flicker_on", var_10 );
                        }
                    }
                }
            }

            self _meth_81DF( var_4 );

            if ( self._id_5DAF )
            {
                for ( var_16 = 0; var_16 < self._id_5DAE.size; var_16++ )
                    self._id_5DAE[var_16] _meth_81DF( var_4 );
            }
        }

        _id_4024();
        self _meth_81DF( var_2 );

        if ( self._id_5DAF )
        {
            for ( var_16 = 0; var_16 < self._id_5DAE.size; var_16++ )
                self._id_5DAE[var_16] _meth_81DF( var_2 );
        }

        if ( self._id_5DB0 )
        {
            if ( isdefined( self._id_5DD3 ) )
            {
                foreach ( var_7 in self._id_5DD3 )
                {
                    var_7 _meth_805B();

                    if ( isdefined( var_7._id_359B ) )
                        var_7._id_359B _id_0321::_id_7DD3();
                }
            }

            if ( isdefined( self._id_A028 ) )
            {
                foreach ( var_10 in self._id_A028 )
                    var_10 _meth_805C();
            }
        }

        wait( _func_0A5( var_0, var_1 ) );
    }
}

_id_402E()
{
    for (;;)
        waitframe();
}

_id_3D66( var_0, var_1 )
{
    var_2 = self _meth_81DE();
    var_3 = 0;
    var_4 = var_2;
    var_5 = 0;

    for (;;)
    {
        for ( var_5 = _func_0A4( 1, 10 ); var_5; var_5-- )
        {
            wait( _func_0A5( 0.05, 0.1 ) );

            if ( var_4 > 0.2 )
                var_4 = _func_0A5( 0, 0.3 );
            else
                var_4 = var_2;

            self _meth_81DF( var_4 );
        }

        self _meth_81DF( var_2 );
        wait( _func_0A5( var_0, var_1 ) );
    }
}

_id_1DB0()
{
    if ( getdvar( "233" ) == "1" )
    {
        self _meth_81DF( 0 );
        return;
    }

    var_0 = self _meth_81DE();
    var_1 = var_0;

    for (;;)
    {
        var_2 = _func_0A5( var_0 * 0.7, var_0 * 1.2 );
        var_3 = _func_0A5( 0.3, 0.6 );
        var_3 = var_3 * 20;

        for ( var_4 = 0; var_4 < var_3; var_4++ )
        {
            var_5 = var_2 * ( var_4 / var_3 ) + var_1 * ( ( var_3 - var_4 ) / var_3 );
            self _meth_81DF( var_5 );
            waitframe();
        }

        var_1 = var_2;
    }
}

_id_9476( var_0, var_1, var_2, var_3 )
{
    var_4 = 360 / var_2;
    var_5 = 0;

    for (;;)
    {
        var_6 = _func_0A6( var_5 * var_4 ) * 0.5 + 0.5;
        self _meth_81DF( var_0 + ( var_1 - var_0 ) * var_6 );
        waitframe();
        var_5 = var_5 + 0.05;

        if ( var_5 > var_2 )
            var_5 = var_5 - var_2;

        if ( isdefined( var_3 ) )
        {
            if ( common_scripts\utility::_id_3C77( var_3 ) )
                return;
        }
    }
}

_id_20C8( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    thread _id_20C9( var_0, var_1, var_2, var_3 );
}

_id_20C9( var_0, var_1, var_2, var_3 )
{
    var_4 = self _meth_804B();
    var_5 = 1 / ( var_1 * 2 - ( var_2 + var_3 ) );
    var_6 = 0;

    if ( var_6 < var_2 )
    {
        for ( var_7 = var_5 / var_2; var_6 < var_2; var_6 = var_6 + 0.05 )
        {
            var_8 = var_7 * var_6 * var_6;
            self _meth_804C( _func_10A( var_4, var_0, var_8 ) );
            waitframe();
        }
    }

    while ( var_6 < var_1 - var_3 )
    {
        var_8 = var_5 * ( 2 * var_6 - var_2 );
        self _meth_804C( _func_10A( var_4, var_0, var_8 ) );
        waitframe();
        var_6 = var_6 + 0.05;
    }

    var_6 = var_1 - var_6;

    if ( var_6 > 0 )
    {
        for ( var_7 = var_5 / var_3; var_6 > 0; var_6 = var_6 - 0.05 )
        {
            var_8 = 1 - var_7 * var_6 * var_6;
            self _meth_804C( _func_10A( var_4, var_0, var_8 ) );
            waitframe();
        }
    }

    self _meth_804C( var_0 );
}

_id_98C8()
{
    thread _id_9FB6();
    thread _id_9FB5();
}

_id_9FB6()
{
    self endon( "light_off" );
    var_0 = self _meth_81DE();
    var_1 = var_0;

    for (;;)
    {
        var_2 = _func_0A5( var_0 * 0.7, var_0 * 1.2 );
        var_3 = _func_0A5( 0.3, 1.2 );
        var_3 = var_3 * 20;

        for ( var_4 = 0; var_4 < var_3; var_4++ )
        {
            var_5 = var_2 * ( var_4 / var_3 ) + var_1 * ( ( var_3 - var_4 ) / var_3 );
            self _meth_81DF( var_5 );
            waitframe();
        }

        var_1 = var_2;
    }
}

_id_9FB5()
{
    self endon( "light_off" );
    var_0 = 0.5;
    var_1 = 0.5;
    var_2 = [];
    var_3 = [];

    for ( var_4 = 0; var_4 < 3; var_4++ )
    {
        var_2[var_4] = 0;
        var_3[var_4] = 0;
    }

    for (;;)
    {
        for ( var_4 = 0; var_4 < var_2.size; var_4++ )
        {
            var_3[var_4] = var_2[var_4];
            var_2[var_4] = _func_0A3( var_0 ) + var_1;
        }

        var_5 = _func_0A5( 0.3, 1.2 );
        var_5 = var_5 * 20;

        for ( var_4 = 0; var_4 < var_5; var_4++ )
        {
            var_6 = [];

            for ( var_7 = 0; var_7 < var_2.size; var_7++ )
                var_6[var_7] = var_2[var_7] * ( var_4 / var_5 ) + var_3[var_7] * ( ( var_5 - var_4 ) / var_5 );

            self _meth_804C( ( var_6[0], var_6[1], var_6[2] ) );
            waitframe();
        }
    }
}

_id_94E4( var_0 )
{
    var_1 = 1;

    if ( isdefined( var_0._id_817A ) )
        var_1 = var_0._id_817A;

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );
        var_0 _id_8599( var_1 );

        while ( var_2 istouching( var_0 ) )
            wait 0.25;
    }
}

_id_8599( var_0 )
{
    var_1 = getdvarint( "1084", 1 );
    var_2 = getdvarfloat( "3158", 1.0 );
    var_3 = getdvarint( "sm_spotlimit", 4 );
    var_4 = getdvarfloat( "5699", 0.25 );
    var_5 = getdvarfloat( "sm_qualityspotshadow", 1.0 );

    if ( isdefined( self._id_82A9 ) )
        var_1 = self._id_82A9;

    if ( isdefined( self._id_82AB ) )
        var_2 = self._id_82AB;

    if ( isdefined( self._id_8294 ) )
        var_3 = self._id_8294;

    if ( isdefined( self._id_82AA ) )
        var_4 = self._id_82AA;

    var_4 = _func_0AF( max( 0.016, var_4 ), 32 );

    if ( isdefined( self._id_8275 ) )
        var_5 = self._id_8275;

    var_6 = getdvarint( "1084", 1 );
    var_7 = getdvarfloat( "3158", 1.0 );
    var_8 = getdvarint( "sm_spotlimit", 4 );
    var_9 = getdvarint( "sm_qualityspotshadow", 1.0 );
    _func_0C8( "1084", var_1 );
    _func_0C8( "3158", var_2 );
    _func_0C8( "sm_spotlimit", var_3 );
    _func_0C8( "sm_qualityspotshadow", var_5 );
    _id_5C9B( var_4, var_0 );
}

_id_5C9B( var_0, var_1 )
{
    level notify( "changing_sunsamplesizenear" );
    level endon( "changing_sunsamplesizenear" );
    var_2 = getdvarfloat( "5699", 0.25 );

    if ( var_0 == var_2 )
        return;

    var_3 = var_0 - var_2;
    var_4 = var_1 / 0.05;

    if ( var_4 > 0 )
    {
        var_5 = var_3 / var_4;
        var_6 = var_2;

        for ( var_7 = 0; var_7 < var_4; var_7++ )
        {
            var_6 = var_6 + var_5;
            _func_0C8( "5699", var_6 );
            waitframe();
        }
    }

    _func_0C8( "5699", var_0 );
}

_id_525A()
{
    _id_51F8();
    _id_51F7();
}

_id_51F8()
{
    self._id_5DD3 = [];
    self._id_A028 = [];
    self._id_5DAF = [];

    if ( isdefined( self.target ) )
    {
        var_0 = getentarray( self.target, "targetname" );

        if ( var_0.size == 0 )
            return;

        foreach ( var_2 in var_0 )
        {
            if ( _id_55B1( var_2 ) )
            {
                self._id_5DAF[self._id_5DAF.size] = var_2;
                var_2 _id_51F8();
            }
            else
            {
                var_3 = 1;

                if ( isdefined( var_2._id_0165 ) )
                {
                    if ( var_2._id_0165 == "on" )
                    {
                        var_3 = 0;
                        _id_51F9( var_2 );
                    }
                    else if ( var_2._id_0165 == "off" )
                    {
                        var_3 = 0;
                        self._id_A028[self._id_A028.size] = var_2;
                    }
                }

                if ( var_3 )
                {
                    _id_51F9( var_2 );
                    var_4 = getentarray( var_2.target, "targetname" );

                    foreach ( var_6 in var_4 )
                        self._id_A028[self._id_A028.size] = var_6;
                }
            }
        }

        foreach ( var_2 in self._id_5DD3 )
            var_2._id_A55D = 1;

        foreach ( var_2 in self._id_A028 )
        {
            var_2._id_A55D = 0;
            var_2 _meth_805C();
        }
    }
}

_id_51F9( var_0 )
{
    self._id_5DD3[self._id_5DD3.size] = var_0;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;

    if ( isdefined( var_0._id_81BB ) )
    {
        var_1 = self._id_81BB;
        var_2 = var_0.origin;
        var_3 = var_0.angles;
    }
    else if ( isdefined( var_0.target ) )
    {
        var_4 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );

        if ( isdefined( var_4 ) && isdefined( var_4._id_81BB ) )
        {
            var_1 = var_4._id_81BB;
            var_2 = var_4.origin;
            var_3 = ( 0, 0, 0 );

            if ( isdefined( var_4.angles ) )
                var_3 = var_4.angles;
        }
    }

    if ( isdefined( var_1 ) )
    {
        var_0._id_359B = common_scripts\utility::_id_281B( var_1 );
        var_0._id_359B.v["origin"] = var_2;
        var_0._id_359B.v["angles"] = var_3;
    }
}

_id_77B3()
{
    self endon( "stop_scripted_light" );
    self endon( "death" );

    for (;;)
    {
        common_scripts\utility::_id_82E5();
        var_0 = self._id_81E3;
        var_1 = self._id_81E3 + ( self._id_81E2 - self._id_81E3 ) * 0.4;
        var_2 = self._id_81E2 - ( self._id_81E2 - self._id_81E3 ) * 0.4;
        var_3 = self._id_81E2;
        var_4 = _func_0A4( self._id_8142, self._id_8141 );

        for ( var_5 = 0; var_5 < var_4; var_5++ )
        {
            var_6 = _func_0A5( var_0, var_1 );
            _id_5C86( var_6, _id_4147() );
            common_scripts\utility::script_delay();
            var_6 = _func_0A5( var_2, var_3 );
            _id_5C86( var_6, _id_4147() );
        }

        _id_5C86( self._id_81E2, _id_4147() );
    }
}

_id_5C86( var_0, var_1 )
{
    var_2 = int( var_1 * 20 );
    var_3 = self _meth_81DE();
    var_4 = ( var_0 - var_3 ) / var_2;

    for ( var_5 = 0; var_5 < var_2; var_5++ )
    {
        thread _id_4A1A( var_0 );
        self _meth_81DF( var_3 + var_5 * var_4 );
        waitframe();
    }

    var_6[0] = self;

    if ( isdefined( self._id_5DAF ) )
        var_6 = common_scripts\utility::_id_0F73( var_6, self._id_5DAF );

    foreach ( var_8 in var_6 )
    {
        var_8 thread _id_4A1A( var_0 );
        var_8 _meth_81DF( var_0 );
    }
}

_id_4A1A( var_0 )
{
    var_1 = var_0 > self._id_82B7;

    foreach ( var_3 in self._id_5DD3 )
    {
        if ( var_1 && !var_3._id_A55D )
        {
            var_3._id_A55D = var_1;
            var_3 _meth_805B();

            if ( isdefined( var_3._id_359B ) )
                var_3._id_359B thread _id_0321::_id_7DD3();

            continue;
        }

        if ( !var_1 && var_3._id_A55D )
        {
            var_3._id_A55D = var_1;
            var_3 _meth_805C();

            if ( isdefined( var_3._id_359B ) )
                var_3._id_359B thread common_scripts\utility::pauseeffect();
        }
    }

    foreach ( var_3 in self._id_A028 )
    {
        if ( !var_1 && !var_3._id_A55D )
        {
            var_3._id_A55D = 1;
            var_3 _meth_805B();
            continue;
        }

        if ( var_1 && var_3._id_A55D )
        {
            var_3._id_A55D = 0;
            var_3 _meth_805C();
        }
    }
}

_id_4147()
{
    return _func_0A5( self._id_8154, self._id_8153 );
}

_id_51F7()
{
    var_0["pulse"] = ::_id_2B8A;
    var_0["neon"] = ::_id_2B85;
    var_0["fire"] = ::_id_2B83;
    [[ var_0[self._id_81EC] ]]();
}

_id_2B8A()
{
    _id_8463( 0.1, 0.2 );
    _id_85F1( 1, 4 );
    _id_8447( 3, 6 );
    _id_85A4( 0.5 );
    var_0 = self _meth_81DE();
    _id_84EA( var_0 * 0.25, var_0 );
    thread _id_77B3();
}

_id_2B85()
{
    _id_8463( 0.05, 0.1 );
    _id_85F1( 2, 5 );
    _id_8447( 1, 3 );
    _id_85A4( 0.5 );
    var_0 = self _meth_81DE();
    _id_84EA( var_0 * 0.1, var_0 );
    thread _id_77B3();
}

_id_2B83()
{
    _id_8463( 0.05, 0.1 );
    _id_85F1( 0.05, 0.1 );
    _id_8447( 1, 2 );
    _id_85A4( 0.5 );
    var_0 = self _meth_81DE();
    _id_84EA( var_0 * 0.75, var_0 );
    thread _id_77B3();
}

_id_85A4( var_0 )
{
    if ( !isdefined( self._id_82B7 ) )
        self._id_82B7 = var_0;

    foreach ( var_2 in self._id_5DAF )
    {
        if ( !isdefined( var_2._id_82B7 ) )
            var_2._id_82B7 = self._id_82B7;
    }
}

_id_8463( var_0, var_1 )
{
    if ( !isdefined( self._id_8154 ) )
        self._id_8154 = var_0;

    if ( !isdefined( self._id_8153 ) )
        self._id_8153 = var_1;
}

_id_85F1( var_0, var_1 )
{
    if ( !isdefined( self._id_82E8 ) )
        self._id_82E8 = var_0;

    if ( !isdefined( self._id_82E7 ) )
        self._id_82E7 = var_1;
}

_id_8447( var_0, var_1 )
{
    if ( !isdefined( self._id_8142 ) )
        self._id_8142 = var_0;

    if ( !isdefined( self._id_8141 ) )
        self._id_8141 = var_1;
}

_id_84EA( var_0, var_1 )
{
    if ( !isdefined( self._id_81E3 ) )
        self._id_81E3 = var_0;

    if ( !isdefined( self._id_81E2 ) )
        self._id_81E2 = var_1;
}
