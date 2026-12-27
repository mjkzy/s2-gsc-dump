// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_125B( var_0 )
{
    if ( isdefined( var_0 ) )
        _id_12CB( var_0 );

    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    _id_0363::_id_8D5E();

    if ( !isdefined( level._id_11CB ) )
        level._id_11CB = spawnstruct();

    if ( !isdefined( level._id_05A5 ) )
    {
        level._id_05A5 = spawnstruct();
        _func_307( level.players, "ClientScriptInit", "sp" );
    }

    level._id_05A5._id_A256 = 0;
    level._id_05A5._id_946E = [];
    level._id_05A5._id_611A = [];
    level._id_05A5._id_7763 = [];
    level._id_05A5._id_7760 = [];
    level._id_05A5._id_A5D2 = 0;
    level._id_05A5._id_939F = undefined;
    level._id_05A5._id_7348 = spawnstruct();
    level._id_05A5._id_7348._id_5E45 = "idle";
    level._id_05A5._id_7348._id_5E46 = "idle";
    level._id_0D03 = [];
    level._id_0D13 = [];
    level._id_3F70 = 1;
    level._id_7E44 = "";
    level._id_37EF = 0;
    level._id_37F0 = 1;
    level._id_37F1[level._id_37EF] = "";
    level._id_37F1[level._id_37F0] = "";
    _id_035F::_id_8CC3();
    _id_035A::_id_29E5();
    _id_0362::_id_149B();
    thread _id_035B::_id_6274();
    _id_035E::_id_7FEB();
    _id_0361::_id_AA15();
    _id_0360::_id_13E0();
    _id_035C::_id_6574();
    thread _id_1268();
    common_scripts\utility::flag_init( "flag_explo_deaths_door" );
    _id_2D7E( ::_id_2D6E );
}

_id_12CB( var_0 )
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    level._id_05A5._id_5CB2 = var_0;
}

_id_1268()
{
    if ( !isdefined( level._id_05A5._id_5CB2 ) )
        level._id_05A5._id_5CB2 = 1.0;

    waitframe();

    if ( common_scripts\utility::_id_3C83( "chyron_video_done" ) )
        common_scripts\utility::_id_3C9F( "chyron_video_done" );

    _func_33E( 1, level._id_05A5._id_5CB2 );
}

_id_125F()
{
    return isdefined( level._id_05A5._id_90DE );
}

_id_136E()
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    level._id_05A5._id_90DE = 1;
}

_id_12CF()
{
    thread _id_136E();
}

_id_1324( var_0 )
{
    level notify( var_0 + "_line_emitter_stop" );
}

_id_128B( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 0.1;
    var_7 = 0.1;

    if ( isdefined( var_4 ) )
    {
        var_6 = max( var_4, 0 );
        var_7 = max( var_4, 0 );
    }

    if ( isdefined( var_5 ) )
        var_7 = max( var_5, 0 );

    var_8 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_8._id_0BB4 = var_1;
    var_8.is_playing = 0;
    var_8._id_753D = var_2;
    var_8._id_753E = var_3;
    var_8._id_39B1 = var_6;
    var_8.label = var_0;
    var_8 thread _id_136B();
    level waittill( var_0 + "_line_emitter_stop" );
    var_8 _meth_861B( 0, var_7 );
    wait( var_7 );
    var_8 _id_037C::_id_8DEF();
    waitframe();
    var_8 delete();
}

_id_136B()
{
    level endon( self.label + "_line_emitter_stop" );
    var_0 = self._id_753E - self._id_753D;
    var_1 = vectornormalize( var_0 );
    var_2 = distance( self._id_753D, self._id_753E );
    var_3 = 0.1;

    for (;;)
    {
        var_4 = level.player.origin - self._id_753D;
        var_5 = vectordot( var_4, var_1 );
        var_5 = clamp( var_5, 0, var_2 );
        var_6 = self._id_753D + var_1 * var_5;

        if ( !self.is_playing )
        {
            self.origin = var_6;
            _id_037C::_id_8DA5( self._id_0BB4 );
            self _meth_861B( 0 );
            waitframe();
            self _meth_861B( 1.0, self._id_39B1 );
            self.is_playing = 1;
        }
        else
            self _meth_82B1( var_6, var_3 );

        wait( var_3 );
    }
}

_id_128F( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_1225( 1.0, var_2 );
    var_5 = _id_1225( 1.0, var_3 );
    var_6 = spawn( "script_origin", var_1 );
    _id_2D74( var_6, var_0, var_4, var_5, 1 );
    return var_6;
}

_id_1325( var_0, var_1 )
{
    var_2 = _id_1225( 1.0, var_1 );
    _id_121A( var_0, var_2 );
}

_id_12CE( var_0, var_1, var_2 )
{
    var_1 = clamp( var_1, 0, 1.0 );
    var_3 = _id_1225( 1.0, var_2 );
    var_0 _meth_861B( var_1, var_3 );
}

_id_12CD( var_0, var_1 )
{
    _id_037F::_id_8DD7( var_0, var_1 );
}

_id_1224()
{
    return _id_037F::_id_8D45();
}

_id_12C9( var_0, var_1 )
{
    if ( var_0 == 1.0 )
    {
        _id_035B::_id_6276( "ambi" );
        _id_035B::_id_6270( "ambi", var_1 );
    }
    else
    {
        _id_035B::_id_6278( "ambi", var_0, var_1 );
        _id_035B::_id_6275( "ambi" );
    }

    level._id_05A5._id_28D7 = var_0;
}

_id_1222()
{
    var_0 = 1.0;

    if ( isdefined( level._id_05A5._id_28D7 ) )
        var_0 = level._id_05A5._id_28D7;

    return var_0;
}

_id_9D9B( var_0 )
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    if ( !isdefined( level._id_05A5._id_9D83 ) )
        level._id_05A5._id_9D83 = [];

    var_1 = undefined;

    if ( isdefined( var_0 ) && var_0 )
    {
        if ( isdefined( self._id_0019 ) )
            var_1 = strtok( self._id_0019, " " );
    }
    else if ( isdefined( self._id_811C ) )
        var_1 = strtok( self._id_811C, " " );
    else if ( isdefined( self._id_1367 ) )
        var_1 = strtok( self._id_1367, " " );

    if ( isdefined( var_1 ) && var_1.size == 2 )
    {

    }
    else if ( isdefined( var_1 ) && var_1.size == 1 )
    {
        for (;;)
        {
            self waittill( "trigger", var_2 );
            _id_0362::_id_14AF( var_1[0], self._id_817A );
        }
    }

    if ( isdefined( self._id_8119 ) )
    {
        if ( !isdefined( level._id_05A5._id_7760[self._id_8119] ) )
        {
            _id_12A6( "Trying to set a progress_map_function without defining the envelope in the level.aud.envs array." );
            self._id_8119 = undefined;
        }
    }

    if ( !isdefined( level._id_05A5._id_9D82 ) )
        level._id_05A5._id_9D82 = [];

    if ( isdefined( self._id_8113 ) )
        level._id_05A5._id_9D82[level._id_05A5._id_9D82.size] = self._id_8113;

    if ( isdefined( self._id_8115 ) )
        level._id_05A5._id_9D82[level._id_05A5._id_9D82.size] = self._id_8115;

    if ( isdefined( self._id_8118 ) )
        level._id_05A5._id_9D82[level._id_05A5._id_9D82.size] = self._id_8118;

    if ( isdefined( self._id_8117 ) )
        level._id_05A5._id_9D82[level._id_05A5._id_9D82.size] = self._id_8117;

    if ( !isdefined( self._id_8112 ) )
        self._id_8112 = "blend";

    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;

    if ( isdefined( self.target ) )
    {
        if ( !isdefined( common_scripts\utility::_id_4375() ) )
        {
            _id_12A6( "Audo Zone Trigger at " + self.origin + " has defined a target, " + self.target + ", but that target doesn't exist." );
            return;
        }

        if ( isdefined( _id_9D93() ) )
        {
            var_3 = _id_9D92();

            if ( !isdefined( _id_9D94() ) )
            {
                _id_12A6( "Audo Zone Trigger at " + self.origin + " has defined a target, " + _id_9D93() + ", but that target doesn't exist." );
                return;
            }

            var_4 = _id_9D95();
        }
        else
        {
            var_6 = common_scripts\utility::_id_4375();
            var_7 = 2 * ( self.origin - var_6.origin );
            var_8 = vectortoangles( var_7 );
            var_3 = _id_9D92();
            var_4 = var_3 + var_7;

            if ( _func_0DD( var_8[0] ) < 45 )
            {
                var_3 = ( var_3[0], var_3[1], 0 );
                var_4 = ( var_4[0], var_4[1], 0 );
            }
        }

        var_5 = distance( var_3, var_4 );
    }

    var_9 = 0;

    for (;;)
    {
        self waittill( "trigger", var_2 );

        if ( _id_125F() && var_2 != level.player )
            continue;

        if ( isdefined( var_3 ) && isdefined( var_4 ) )
        {
            if ( isdefined( var_1 ) && isdefined( var_1[0] ) && isdefined( var_1[1] ) )
            {
                var_10 = _id_0362::_id_1490();

                if ( var_10 == var_1[0] )
                    var_9 = 0;
                else if ( var_10 == var_1[1] )
                    var_9 = 1;
                else if ( var_10 != "" )
                {
                    var_11 = _id_9D98( var_3, var_4, var_5, var_2.origin );

                    if ( var_11 < 0.5 )
                    {
                        _id_0362::_id_14AF( var_1[0] );
                        var_9 = 0;
                    }
                    else
                    {
                        _id_0362::_id_14AF( var_1[1] );
                        var_9 = 1;
                    }
                }
                else
                {

                }
            }
            else
            {
                var_11 = _id_9D98( var_3, var_4, var_5, var_2.origin );

                if ( var_11 < 0.5 )
                    var_9 = 0;
                else
                    var_9 = 1;
            }

            if ( !var_9 )
            {
                if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
                {
                    if ( isdefined( level._id_071D ) && isdefined( var_1[1] ) )
                    {
                        var_12 = "enter_" + var_1[1];
                        _id_0363::_id_8D74( "snd_zone_handler", var_12, var_1[0] );
                    }
                    else if ( isdefined( self._id_8114 ) )
                        _id_2D7F( self._id_8114, var_1[0] );
                }
                else if ( isdefined( self._id_8114 ) )
                    _id_2D7F( self._id_8114, "front" );

                if ( isdefined( self._id_8113 ) )
                {
                    if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
                    {
                        if ( isdefined( level._id_05A5._id_9D83[self._id_8113] ) )
                            [[ level._id_05A5._id_9D83[self._id_8113] ]]( var_1[0] );
                    }
                    else if ( isdefined( level._id_05A5._id_9D83[self._id_8113] ) )
                        [[ level._id_05A5._id_9D83[self._id_8113] ]]( "front" );
                }
            }
            else
            {
                if ( isdefined( var_1 ) && isdefined( var_1[1] ) )
                {
                    if ( isdefined( level._id_071D ) )
                    {
                        var_12 = "enter_" + var_1[1];
                        _id_0363::_id_8D74( "snd_zone_handler", var_12, var_1[1] );
                    }
                    else if ( isdefined( self._id_8114 ) )
                        _id_2D7F( self._id_8114, var_1[1] );
                }
                else if ( isdefined( self._id_8114 ) )
                    _id_2D7F( self._id_8114, "back" );

                if ( isdefined( self._id_8113 ) )
                {
                    if ( isdefined( var_1 ) && isdefined( var_1[1] ) )
                    {
                        if ( isdefined( level._id_05A5._id_9D83[self._id_8113] ) )
                            [[ level._id_05A5._id_9D83[self._id_8113] ]]( var_1[1] );
                    }
                    else if ( isdefined( level._id_05A5._id_9D83[self._id_8113] ) )
                        [[ level._id_05A5._id_9D83[self._id_8113] ]]( "back" );
                }
            }
        }
        else
        {
            if ( isdefined( self._id_8114 ) )
                _id_2D7F( self._id_8114 );

            if ( isdefined( self._id_8113 ) )
            {
                if ( isdefined( level._id_05A5._id_9D83[self._id_8113] ) )
                    [[ level._id_05A5._id_9D83[self._id_8113] ]]();
            }
        }

        var_13 = undefined;

        if ( isdefined( _id_9D96( var_1, var_9 ) ) && isdefined( _id_9D97( var_1, var_9 ) ) )
        {
            var_13 = _id_0362::_id_14B4( _id_9D96( var_1, var_9 ), _id_9D97( var_1, var_9 ) );

            if ( isdefined( var_13 ) )
                var_13._id_627E = self._id_8112;
        }

        if ( isdefined( var_13 ) )
        {
            if ( isdefined( var_13._id_3AC8 ) || isdefined( var_13._id_3AC9 ) )
            {
                if ( !level._id_05A5._id_AC89._id_6CC7._id_3AC6 )
                {
                    _id_0375::_id_8D17( 0 );
                    _id_0375::_id_8D17( 1 );
                }
            }
        }

        var_14 = -1;
        var_11 = -1;

        while ( var_2 istouching( self ) )
        {
            if ( isdefined( self._id_8117 ) )
            {
                var_15 = _id_9D99( var_3, var_4, var_2.origin );

                if ( isdefined( level._id_05A5._id_9D83[self._id_8117] ) )
                    [[ level._id_05A5._id_9D83[self._id_8117] ]]( var_15 );
            }

            if ( isdefined( var_3 ) && isdefined( var_4 ) )
            {
                var_11 = _id_9D98( var_3, var_4, var_5, var_2.origin );

                if ( isdefined( self._id_8119 ) )
                    var_11 = _id_2D76( var_11, level._id_05A5._id_7760[self._id_8119] );

                if ( var_11 != var_14 )
                {
                    if ( isdefined( _id_9D96( var_1, var_9 ) ) && isdefined( _id_9D97( var_1, var_9 ) ) )
                        _id_0362::_id_149C( _id_9D96( var_1, var_9 ), _id_9D97( var_1, var_9 ), var_11 );

                    if ( isdefined( self._id_811A ) )
                        _id_2D7F( self._id_811A, var_11 );

                    if ( isdefined( self._id_8118 ) )
                    {
                        if ( isdefined( level._id_05A5._id_9D83[self._id_8118] ) )
                            [[ level._id_05A5._id_9D83[self._id_8118] ]]( var_11 );
                    }

                    if ( isdefined( var_13 ) )
                        _id_9D91( var_11, var_13, var_9 );

                    var_14 = var_11;
                    _id_0362::_id_149E( var_11 );
                }
            }

            if ( isdefined( self._id_811B ) )
            {
                wait( self._id_811B );
                continue;
            }

            wait 0.1;
        }

        if ( isdefined( var_3 ) && isdefined( var_4 ) )
        {
            if ( var_11 > 0.5 )
            {
                if ( isdefined( var_1 ) && isdefined( var_1[1] ) )
                    _id_0362::_id_149F( var_1[1] );

                if ( isdefined( var_1 ) && isdefined( var_1[1] ) )
                {
                    if ( isdefined( level._id_071D ) )
                    {
                        var_16 = "exit_" + var_1[1];
                        _id_0363::_id_8D74( "snd_zone_handler", var_16, var_1[1] );
                    }
                    else if ( isdefined( self._id_8116 ) )
                        _id_2D7F( self._id_8116, var_1[1] );
                }
                else if ( isdefined( self._id_8116 ) )
                    _id_2D7F( self._id_8116, "back" );

                if ( isdefined( self._id_8115 ) )
                {
                    if ( isdefined( var_1 ) && isdefined( var_1[1] ) )
                    {
                        if ( isdefined( level._id_05A5._id_9D83[self._id_8115] ) )
                            [[ level._id_05A5._id_9D83[self._id_8115] ]]( var_1[1] );
                    }
                    else if ( isdefined( level._id_05A5._id_9D83[self._id_8115] ) )
                        [[ level._id_05A5._id_9D83[self._id_8115] ]]( "back" );
                }

                var_11 = 1;
            }
            else
            {
                if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
                    _id_0362::_id_149F( var_1[0] );

                if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
                {
                    if ( isdefined( level._id_071D ) )
                    {
                        var_16 = "exit_" + var_1[1];
                        _id_0363::_id_8D74( "snd_zone_handler", var_16, var_1[0] );
                    }
                    else if ( isdefined( self._id_8116 ) )
                        _id_2D7F( self._id_8116, var_1[0] );
                }
                else if ( isdefined( self._id_8116 ) )
                    _id_2D7F( self._id_8116, "front" );

                if ( isdefined( self._id_8115 ) )
                {
                    if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
                    {
                        if ( isdefined( level._id_05A5._id_9D83[self._id_8115] ) )
                            [[ level._id_05A5._id_9D83[self._id_8115] ]]( var_1[0] );
                    }
                    else if ( isdefined( level._id_05A5._id_9D83[self._id_8115] ) )
                        [[ level._id_05A5._id_9D83[self._id_8115] ]]( "front" );
                }

                var_11 = 0;
            }

            if ( isdefined( var_13 ) )
                _id_9D91( var_11, var_13, var_9 );

            continue;
        }

        if ( isdefined( self._id_8116 ) )
            _id_2D7F( self._id_8116 );

        if ( isdefined( self._id_8115 ) )
        {
            if ( isdefined( level._id_05A5._id_9D83[self._id_8115] ) )
                [[ level._id_05A5._id_9D83[self._id_8115] ]]();
        }
    }
}

_id_9D98( var_0, var_1, var_2, var_3 )
{
    var_4 = vectornormalize( var_1 - var_0 );
    var_5 = var_3 - var_0;
    var_6 = vectordot( var_5, var_4 );
    var_6 = var_6 / var_2;
    return clamp( var_6, 0, 1.0 );
}

_id_9D99( var_0, var_1, var_2 )
{
    var_3 = vectornormalize( var_1 - var_0 );
    var_4 = var_2 - var_0;
    var_5 = vectordot( var_4, var_3 );
    return var_3 * var_5 + var_0;
}

_id_9D91( var_0, var_1, var_2 )
{
    var_0 = clamp( var_0, 0, 1.0 );

    if ( var_2 )
        var_0 = 1.0 - var_0;

    var_3 = var_1._id_627E;

    if ( var_3 == "blend" )
    {
        var_4 = 1.0 - var_0;
        var_5 = var_0;
        _id_0362::_id_14B3( var_4, var_5, var_1 );
    }
    else if ( var_0 < 0.33 )
        _id_0362::_id_14AF( var_1._id_AC84 );
    else if ( var_0 > 0.66 )
        _id_0362::_id_14AF( var_1._id_AC8F );
}

_id_9D9A( var_0 )
{
    if ( !isdefined( level._id_05A5._id_9D83 ) )
        level._id_05A5._id_9D83 = [];

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = var_0[var_1];
        var_3 = var_2[0];
        var_4 = var_2[1];
        level._id_05A5._id_9D83[var_3] = var_4;
    }

    if ( isdefined( level._id_05A5._id_9D82 ) )
    {
        foreach ( var_3 in level._id_05A5._id_9D82 )
        {

        }

        level._id_05A5._id_9D82 = undefined;
    }
}

_id_9D93()
{
    var_0 = common_scripts\utility::_id_4375();
    return var_0.target;
}

_id_9D92()
{
    var_0 = common_scripts\utility::_id_4375();
    return var_0.origin;
}

_id_9D94()
{
    var_0 = common_scripts\utility::_id_4375();
    return var_0 common_scripts\utility::_id_4375();
}

_id_9D95()
{
    var_0 = _id_9D94();
    return var_0.origin;
}

_id_9D96( var_0, var_1 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return undefined;

    if ( var_1 )
        return var_0[1];
    else
        return var_0[0];
}

_id_9D97( var_0, var_1 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return undefined;

    if ( var_1 )
        return var_0[0];
    else
        return var_0[1];
}

_id_1289( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = spawn( "script_origin", level.player.origin );
    var_7 = spawn( "script_origin", var_0 );

    if ( !isdefined( var_3 ) )
        var_3 = distance( var_7.origin, var_6.origin );

    if ( !isdefined( var_4 ) )
    {
        var_8 = 30;
        var_4 = 36 * var_8;
    }

    var_9 = _id_1369( var_7.origin, var_6.origin, var_3, var_4 );
    var_9[0] = ( var_9[0][0], var_9[0][1], var_6.origin[2] );
    var_9[1] = ( var_9[1][0], var_9[1][1], var_6.origin[2] );
    var_10 = distance( var_7.origin, var_9[0] );

    if ( !isdefined( var_5 ) )
        var_5 = 1800;

    var_11 = var_10 / var_5;

    if ( isdefined( var_9 ) && var_9.size == 2 )
    {
        var_12 = spawn( "script_origin", var_7.origin );
        var_13 = spawn( "script_origin", var_7.origin );
        var_12 _id_037C::_id_8D94( var_1 );
        var_13 _id_037C::_id_8D94( var_2 );
        var_12 _meth_82B1( var_9[0], var_11, 0, 0 );
        var_13 _meth_82B1( var_9[1], var_11, 0, 0 );
    }
}

_id_1369( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1 - var_0;
    var_5 = _id_1200( var_4 );
    var_6 = _id_1200( var_4 );
    var_7 = _id_134B( var_5 );
    var_8 = 0.5 * var_2 / var_7;
    var_5 = _id_12C8( var_5, var_8 );
    var_6 = _id_12C8( var_6, var_8 );
    var_5 = _id_12C0( var_5, 90 );
    var_6 = _id_12C0( var_6, -90 );
    var_9 = _id_134B( var_4 );
    var_10 = var_3 / var_9;
    var_11 = _id_12C8( var_4, var_10 );
    var_11 = var_11 + var_4;
    var_11 = var_11 + var_4;
    var_5 = var_5 + var_11;
    var_6 = var_6 + var_11;
    var_12 = [];
    var_12[0] = var_5;
    var_12[1] = var_6;
    return var_12;
}

_id_1225( var_0, var_1 )
{
    var_2 = var_0;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    return var_2;
}

_id_12C8( var_0, var_1 )
{
    return ( var_0[0] * var_1, var_0[1] * var_1, var_0[2] );
}

_id_12C7( var_0, var_1 )
{
    return ( var_0[0] * var_1, var_0[1] * var_1, var_0[2] * var_1 );
}

_id_12C0( var_0, var_1 )
{
    var_2 = var_0[0] * _func_0A7( var_1 ) - var_0[1] * _func_0A6( var_1 );
    var_3 = var_0[0] * _func_0A6( var_1 ) + var_0[1] * _func_0A7( var_1 );
    return ( var_2, var_3, var_0[2] );
}

_id_1200( var_0 )
{
    var_1 = ( 0, 0, 0 );
    var_1 = var_1 + var_0;
    return var_1;
}

_id_134B( var_0 )
{
    return _func_0D9( var_0[0] * var_0[0] + var_0[1] * var_0[1] );
}

_id_12A7( var_0 )
{
    _id_12A3( var_0, "synch_frame" );
}

_id_12A3( var_0, var_1 )
{

}

_id_12A8( var_0 )
{
    _id_12A3( var_0, "warning" );
}

_id_12A6( var_0 )
{
    _id_12A3( var_0, "error" );
}

_id_12A5( var_0 )
{
    _id_12A3( var_0 );
}

_id_12A9( var_0 )
{
    _id_12A3( var_0, "zone" );
}

_id_12AA( var_0 )
{
    _id_12A3( var_0, "zone_small" );
}

_id_37F2( var_0, var_1 )
{
    if ( isdefined( var_0 ) && isdefined( var_1 ) )
        return var_0 == var_1;
    else
        return !isdefined( var_0 ) && !isdefined( var_1 );
}

_id_5815( var_0 )
{
    return !isdefined( var_0 );
}

_id_121A( var_0, var_1 )
{
    var_0 _meth_861B( 0.0, var_1 );
    var_0 common_scripts\utility::_id_2CBE( var_1 + 0.05, ::_meth_8614 );
    var_0 common_scripts\utility::_id_2CBE( var_1 + 0.1, ::delete );
}

_id_1218( var_0, var_1 )
{
    var_0 _meth_861B( 0.0, var_1 );
    wait( var_1 + 0.05 );
    var_0 _meth_8612();
    waitframe();
    var_0 delete();
}

_id_1275( var_0, var_1 )
{
    if ( var_0 <= var_1 )
        return var_0;
    else
        return var_1;
}

_id_126E( var_0, var_1 )
{
    if ( var_0 >= var_1 )
        return var_0;
    else
        return var_1;
}

_id_11F5( var_0, var_1, var_2 )
{
    if ( var_0 < var_1 )
        var_0 = var_1;
    else if ( var_0 > var_2 )
        var_0 = var_2;

    return var_0;
}

_id_1223( var_0 )
{
    if ( _func_0C0( var_0 ) )
        return [ var_0[0][0], var_0[var_0.size - 1][0] ];
    else
        return [ var_0._id_37E7[0][0], var_0._id_37E7[var_0._id_37E7.size - 1][0] ];
}

_id_12C6( var_0, var_1, var_2 )
{
    var_1 = _id_1225( 1, var_1 );
    var_2 = _id_1225( 1, var_2 );

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        var_0[var_3][0] = var_0[var_3][0] * var_1;
        var_0[var_3][1] = var_0[var_3][1] * var_2;
    }

    return var_0;
}

_id_12D2( var_0, var_1, var_2 )
{
    return var_0 + var_2 * ( var_1 - var_0 );
}

_id_125E( var_0 )
{
    return var_0 == int( var_0 / 2 ) * 2;
}

_id_1217( var_0 )
{
    var_1 = 10.0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    _id_035B::_id_626C( "mute_music", 0.1 );
    waitframe();
    _id_035B::_id_6270( "mute_music", var_1 );
}

_id_11F3()
{
    self endon( "cleanup" );

    if ( !isdefined( self._id_8F3F ) )
        self._id_8F3F = 0;

    self waittill( "sounddone" );

    if ( isdefined( self ) )
    {
        self._id_8F3F = 1;
        self notify( "cleanup" );
    }
}

_id_125A( var_0 )
{
    return _id_37F2( _id_0362::_id_1490(), var_0 );
}

_id_121C( var_0 )
{
    if ( isdefined( level._id_2807 ) )
    {
        var_1 = level._id_2807["" + var_0];

        if ( isdefined( var_1 ) )
            return var_1[0];
    }
    else
    {
        for ( var_2 = 0; var_2 < level.createfxent.size; var_2++ )
        {
            var_3 = level.createfxent[var_2];

            if ( !isdefined( var_3 ) )
                continue;

            if ( var_3.v["type"] != "exploder" )
                continue;

            if ( !isdefined( var_3.v["exploder"] ) )
                continue;

            if ( int( var_3.v["exploder"] ) != var_0 )
                continue;

            return var_3;
        }
    }

    return undefined;
}

_id_120F( var_0, var_1, var_2, var_3 )
{
    thread _id_136A( var_0, var_1, var_2, var_3 );
}

_id_136A( var_0, var_1, var_2, var_3 )
{
    var_1 = clamp( var_1, 0, 10 );
    var_4 = 1.0;

    if ( isdefined( var_2 ) )
        var_4 = var_2;

    var_5 = var_4;

    if ( isdefined( var_3 ) )
        var_5 = var_3;

    _id_035B::_id_626C( var_0, var_4 );
    wait( var_1 );
    _id_035B::_id_6270( var_0, var_5 );
}

_id_1285( var_0 )
{
    return _func_0A4( 1, 100 ) <= var_0;
}

_id_1308( var_0, var_1 )
{
    level endon( "aud_stop_slow_mo_gunshot" );
    var_2 = _func_0CB( "axis" );

    foreach ( var_4 in var_2 )
        var_4 thread _id_1257( var_1 );

    var_6 = 0;
    var_7 = level.player getcurrentweapon();

    for (;;)
    {
        if ( level.player _meth_8342() )
        {
            if ( !var_6 )
            {
                var_6 = 1;
                [[ var_0 ]]( var_7 );
            }
        }
        else
            var_6 = 0;

        waitframe();
    }
}

_id_1257( var_0 )
{
    level endon( "aud_stop_slow_mo_gunshot" );
    var_1 = level.player getcurrentweapon();

    for (;;)
    {
        self waittill( "damage", var_2, var_3, var_4, var_5, var_6 );

        if ( isdefined( var_5 ) )
            [[ var_0 ]]( var_1, var_2, var_3, var_5, var_6 );
    }
}

_id_1326()
{
    level notify( "aud_stop_slow_mo_gunshot" );
}

_id_134C( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_2 ) )
    {
        var_4 = 60;

        if ( isdefined( var_3 ) )
            var_4 = var_3;

        var_5 = _func_0D4( var_0 );
        var_6 = ( var_0 - var_5 ) * 100;
        var_0 = var_5 + var_6 * 1 / var_4;
    }

    var_7 = var_0;

    if ( isdefined( var_1 ) && var_1 )
        _id_12D1( var_7 );
    else
        wait( var_7 );
}

_id_12D1( var_0 )
{
    var_1 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_1 thread _id_136F( var_0 );
    var_1 waittill( "slo_mo_wait_done" );
    var_1 delete();
}

_id_136F( var_0 )
{
    var_1 = 0;

    while ( var_1 < var_0 )
    {
        var_2 = getdvarfloat( "5847" );
        var_1 = var_1 + 0.05 / var_2;
        waitframe();
    }

    self notify( "slo_mo_wait_done" );
}

_id_12A4( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( self ) )
    {
        var_5 = ( 1, 1, 1 );
        var_6 = ( 1, 0, 0 );
        var_7 = ( 0, 1, 0 );
        var_8 = ( 0, 1, 1 );
        var_9 = 5;
        var_10 = var_5;

        if ( isdefined( var_1 ) )
            var_9 = var_1;

        if ( isdefined( var_2 ) )
        {
            var_10 = var_2;

            switch ( var_10 )
            {
                case "red":
                    var_10 = var_6;
                    break;
                case "white":
                    var_10 = var_5;
                    break;
                case "blue":
                    var_10 = var_8;
                    break;
                case "green":
                    var_10 = var_7;
                    break;
                default:
                    var_10 = var_5;
            }
        }

        if ( isdefined( var_4 ) )
            thread _id_136D( var_4 );

        self endon( "death" );
        self endon( "aud_stop_3D_print" );

        while ( isdefined( self ) )
        {
            var_11 = var_0;

            if ( isdefined( var_3 ) )
                var_11 = var_11 + self [[ var_3 ]]();

            waitframe();
        }
    }
}

_id_136D( var_0 )
{
    self endon( "death" );
    wait( var_0 );

    if ( isdefined( self ) )
        self notify( "aud_stop_3D_print" );
}

_id_11D6( var_0, var_1 )
{
    level._id_05A5._id_7760[var_0] = var_1;
}

_id_1227( var_0 )
{
    if ( isdefined( level._id_05A5._id_7760[var_0] ) )
        return level._id_05A5._id_7760[var_0];
}

_id_5562()
{
    if ( !isdefined( level._id_05A5._id_2AB0 ) )
        return 1;
    else
        return level._id_05A5._id_2AB0;
}

_id_1214()
{
    level.player._id_2F21 = 0;
    level._id_05A5._id_2AB0 = 1;
}

_id_120B()
{
    level.player._id_2F21 = 1;
    level._id_05A5._id_2AB0 = 0;
}

_id_7DD7()
{
    if ( _id_5562() || isdefined( level._id_05A5._id_50C9 ) )
    {
        if ( !common_scripts\utility::_id_3C77( "flag_explo_deaths_door" ) )
        {
            level._id_05A5._id_50C9 = undefined;
            _id_037F::_id_8D2C( "deathsdoor" );
            level notify( "kill_deaths_door_audio" );
            level notify( "dsp_bypass_cleanup" );
        }
        else
        {
            level._id_05A5._id_50C9 = undefined;
            _id_037F::_id_8D2C( "deathsdoor" );
            level notify( "kill_deaths_door_audio" );
            level notify( "dsp_bypass_cleanup" );
            waitframe();
            common_scripts\utility::_id_3C7B( "flag_explo_deaths_door" );
        }
    }
}

_id_845A( var_0 )
{
    level._id_05A5._id_50C9 = 1;

    if ( !isdefined( level._id_05A5._id_2AAF ) )
        level._id_05A5._id_2AAF = spawnstruct();

    level._id_05A5._id_2AAF._id_7E40 = undefined;
    level._id_05A5._id_2AAF._id_7E40 = level._id_05A5._id_2912;

    if ( _id_5562() )
    {
        if ( var_0 == 1 )
        {
            common_scripts\utility::flag_set( "flag_explo_deaths_door" );
            _id_037F::_id_8D31( "deathsdoor" );
        }
        else
            _id_037F::_id_8D31( "deathsdoor" );
    }
}

_id_77F6( var_0 )
{
    if ( var_0 == "qte_stealth_attempt" )
    {
        _id_037E::_id_8DDF( "all_off" );
        _id_035B::_id_626C( "qte" );
        _id_037C::_id_8D95( "stealth_kill_grab", "stop_qte_attempt_sound" );
    }
    else if ( var_0 == "qte_stealth_success" )
    {
        level notify( "stop_qte_attempt_sound" );
        _id_037C::_id_8D95( "stealth_kill_stab" );
        wait 1;
        _id_035B::_id_6270( "qte", 2 );
        _id_037E::_id_8DDF( "all_on" );
    }
    else if ( var_0 == "qte_stealth_sfail" )
    {
        level notify( "stop_qte_attempt_sound" );
        level.player._id_77F2._id_681C _id_037C::_id_8DA2( "stealth_kill_break_out" );
        wait 0.5;
        _id_035B::_id_6270( "qte" );
        _id_037E::_id_8DDF( "all_on" );
    }
    else if ( var_0 == "qte_attempt" )
    {
        _id_037E::_id_8DDF( "all_off" );
        _id_035B::_id_626C( "qte" );
        _id_037C::_id_8D95( "melee_qte_attempt", "stop_qte_attempt_sound" );
    }
    else if ( var_0 == "qte_success" )
    {
        level notify( "stop_qte_attempt_sound" );
        _id_037C::_id_8D95( "melee_qte_stab" );
        wait 1;
        _id_035B::_id_6270( "qte", 1 );
        _id_037E::_id_8DDF( "all_on" );
    }
    else if ( var_0 == "qte_sfail" )
    {
        level notify( "stop_qte_attempt_sound" );
        level.player._id_77F2._id_681C _id_037C::_id_8DA2( "stealth_kill_break_out" );
        wait 0.5;
        _id_035B::_id_6270( "qte" );
        _id_037E::_id_8DDF( "all_on" );
    }
}

_id_9509( var_0 )
{
    _id_037C::_id_8DA2( var_0 );
    wait 1;
}

_id_12CC( var_0 )
{
    level._id_05A5._id_39D9 = var_0;
}

_id_134D()
{
    waitframe();

    while ( !common_scripts\utility::_id_3C83( "missionfailed" ) )
        waitframe();

    var_0 = "shg_mission_failed_stinger";
    common_scripts\utility::_id_3C9F( "missionfailed" );

    if ( isdefined( level._id_05A5._id_39D9 ) )
        var_0 = level._id_05A5._id_39D9;

    if ( _func_344( var_0 ) )
        _id_037F::_id_6585( var_0, 2, 4 );
}

_id_1349()
{
    level._id_05A5._id_A256 = 1;
    _id_0362::_id_14B2();
    _id_035E::_id_7FEF();
    _id_035A::_id_29F6();
    _id_0361::_id_AA1B();
    _id_0361::_id_AA17( "default" );
}

_id_8597( var_0 )
{
    _id_0363::_id_8DDE( var_0 );
    _id_1349();
    level._id_05A5._id_946E["map"] = var_0;
}

_id_4358()
{
    return _id_0363::_id_8D4B();
}

_id_8453( var_0 )
{
    level._id_05A5._id_946E["damb"] = var_0;
}

_id_413F()
{
    if ( !isdefined( level._id_05A5._id_946E["damb"] ) )
        return "soundtables/" + level._id_015D + ".csv";
    else
        return "soundtables/" + level._id_05A5._id_946E["damb"];
}

_id_8451( var_0 )
{
    level._id_05A5._id_946E["damb_comp"] = var_0;
}

_id_413D( var_0 )
{
    if ( !isdefined( level._id_05A5._id_946E["damb_comp"] ) )
        return "soundtables/" + level._id_015D + ".csv";
    else
        return "soundtables/" + level._id_05A5._id_946E["damb_comp"];
}

_id_8452( var_0 )
{
    level._id_05A5._id_946E["damb_loops"] = var_0;
}

_id_413E( var_0 )
{
    if ( !isdefined( level._id_05A5._id_946E["damb_loops"] ) )
        return "soundtables/" + level._id_015D + ".csv";
    else
        return "soundtables/" + level._id_05A5._id_946E["damb_loops"];
}

_id_856B( var_0 )
{
    level._id_05A5._id_946E["reverb"] = var_0;
}

_id_42F9()
{
    if ( !isdefined( level._id_05A5._id_946E["reverb"] ) )
        return "soundtables/" + level._id_015D + ".csv";
    else
        return "soundtables/" + level._id_05A5._id_946E["reverb"];
}

_id_8609( var_0 )
{
    level._id_05A5._id_946E["zone"] = var_0;
}

_id_43F7()
{
    if ( !isdefined( level._id_05A5._id_946E["zone"] ) )
        return "soundtables/" + level._id_015D + ".csv";
    else
        return "soundtables/" + level._id_05A5._id_946E["zone"];
}

_id_1226()
{
    return level._id_05A5._id_7348._id_5E45;
}

_id_1229( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = _id_1228();

    if ( isdefined( var_4 ) )
        var_3 = var_4;
    else
    {
        var_5 = 3;
        var_6 = 10;
        var_7 = 100;

        if ( isdefined( var_0 ) )
            var_5 = var_0;

        if ( isdefined( var_2 ) )
            var_7 = var_2;

        if ( isdefined( var_2 ) )
            var_6 = var_1;

        var_8 = 36 * var_7;
        var_9 = 36 * var_6;
        var_10 = _func_0CB( "bad_guys" );
        var_11 = 0;
        var_12 = 0;

        foreach ( var_14 in var_10 )
        {
            if ( isdefined( var_14._id_000F ) && var_14._id_000F >= var_5 )
            {
                var_15 = distance( level.player.origin, var_14.origin );

                if ( var_15 < var_8 )
                {
                    var_11++;

                    if ( var_15 < var_9 )
                        var_16 = 1.0;
                    else
                        var_16 = 1.0 - ( var_15 - var_9 ) / ( var_8 - var_9 );

                    var_12 = var_12 + var_16;
                }
            }
        }

        if ( var_11 > 0 )
            var_3 = var_12 / var_11;
        else
            var_3 = 0;
    }

    return var_3;
}

_id_1228()
{
    return level._id_05A5._id_939F;
}

_id_12D0( var_0 )
{
    level._id_05A5._id_939F = var_0;
}

_id_11F7()
{
    level._id_05A5._id_939F = undefined;
}

_id_127B( var_0 )
{
    var_1 = 0;
    var_2 = 3600;

    if ( isdefined( var_0 ) )
        var_2 = 36 * var_0;

    var_3 = _func_0CB( "bad_guys" );

    foreach ( var_5 in var_3 )
    {
        if ( isalive( var_5 ) )
        {
            var_6 = distance( level.player.origin, var_5.origin );

            if ( var_6 < var_2 )
                var_1++;
        }
    }

    return var_1;
}

_id_2D74( var_0, var_1, var_2, var_3, var_4 )
{
    var_2 = _id_11F5( var_2, 0.0, 1.0 );
    var_3 = _id_126E( 0.05, var_3 );
    var_5 = 0;

    if ( isdefined( var_4 ) )
        var_5 = var_4;

    if ( var_5 )
        var_0 _id_037C::_id_8DA5( var_1 );
    else
        var_0 _id_037C::_id_8D94( var_1 );

    var_0 _meth_861B( 0.0 );
    var_0 common_scripts\utility::_id_2CBE( 0.05, ::_meth_861B, var_2, var_3 );
}

_id_2D78( var_0, var_1 )
{
    return _func_22D( var_0, var_1 );
}

_id_2D76( var_0, var_1 )
{
    return _func_22D( var_0, var_1 );
}

_id_2D77( var_0, var_1, var_2, var_3 )
{
    var_4 = ( var_0 - var_1 ) / ( var_2 - var_1 );
    var_4 = clamp( var_4, 0.0, 1.0 );
    return _func_22D( var_4, var_3 );
}

_id_2D7E( var_0 )
{
    level._id_05A5._id_611A[level._id_05A5._id_611A.size] = var_0;
}

_id_2D82( var_0, var_1, var_2 )
{
    thread _id_2D83( var_0, var_1, var_2 );
}

_id_2D7F( var_0, var_1, var_2 )
{
    _id_2D82( var_0, var_1, var_2 );
}

_id_2D83( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = 0;

    foreach ( var_6 in level._id_05A5._id_611A )
    {
        var_4 = self [[ var_6 ]]( var_0, var_1 );

        if ( !var_3 && isdefined( var_4 ) && var_4 == 1 )
        {
            var_3 = var_4;
            continue;
        }

        if ( !var_3 && !isdefined( var_4 ) )
            var_3 = 1;
    }

    if ( isdefined( var_2 ) )
        self notify( var_2 );

    if ( !var_3 )
        _id_12A8( "\tAUDIO MESSAGE NOT HANDLED: " + var_0 );
}

_id_128E( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = 1;
    var_5 = self;

    if ( isdefined( var_2 ) )
        _id_2D6F( var_0, var_1, var_3, var_4 );
    else
        _id_2D71( var_0, var_5, var_1, var_3, var_4 );
}

_id_2D87( var_0 )
{
    _id_037C::_id_8D94( var_0, "sounddone" );
    self waittill( "sounddone" );
    waitframe();
    self delete();
}

_id_2D70( var_0, var_1, var_2, var_3 )
{
    _id_134C( var_1, var_2, var_3 );
    var_4 = spawn( "script_origin", level.player.origin );
    var_4 thread _id_2D87( var_0 );
    return var_4;
}

_id_2D79( var_0 )
{
    var_1 = spawn( "script_origin", level.player.origin );
    var_1 thread _id_2D87( var_0 );
    return var_1;
}

_id_2D6F( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = thread _id_2D70( var_0, var_1, var_2, var_3 );
    return var_5;
}

_id_2D71( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    thread _id_2D72( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_2D72( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    _id_134C( var_2, var_3, var_4, var_5 );
    thread _id_2D7B( var_0, var_1, var_6, var_7, var_8, var_9 );
}

_id_2D85( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_0 == "loop" )
    {
        level endon( var_2 + "internal" );
        _id_037C::_id_8DA5( var_1 );
        level waittill( var_2 );

        if ( isdefined( self ) )
        {
            if ( isdefined( var_4 ) )
            {
                self _meth_861B( 0, var_4 );
                wait( var_4 );
            }

            _id_037C::_id_8DEF();
            waitframe();
            self delete();
        }
    }
    else if ( var_0 == "oneshot" )
    {
        _id_037C::_id_8D94( var_1, "sounddone" );

        if ( isdefined( var_3 ) )
            self _meth_861B( var_3, 0 );

        self waittill( "sounddone" );

        if ( isdefined( self ) )
            self delete();
    }
}

_id_2D84( var_0, var_1, var_2 )
{
    level endon( var_1 );

    while ( isdefined( self ) )
        wait 0.1;

    level notify( var_1 + "internal" );

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_2 ) )
        {
            var_0 _meth_861B( 0, var_2 );
            wait( var_2 );
        }

        var_0 _id_037C::_id_8DEF();
        waitframe();
        var_0 delete();
    }
}

_id_2D7B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = "oneshot";

    if ( isdefined( var_2 ) )
        var_8 = var_2;

    var_9 = var_1.origin;

    if ( isdefined( var_6 ) )
        var_9 = var_6;

    var_10 = spawn( "script_origin", var_9 );

    if ( isdefined( var_4 ) )
        var_10 _meth_8055( var_1, "tag_origin", var_4, ( 0, 0, 0 ) );
    else
        var_10 _meth_8055( var_1 );

    if ( var_8 == "loop" )
        var_1 thread _id_2D84( var_10, var_3, var_7 );

    var_10 thread _id_2D85( var_8, var_0, var_3, var_5, var_7 );
    return var_10;
}

_id_2D7D( var_0, var_1, var_2 )
{
    _id_037C::_id_8D94( var_0, "sounddone" );

    if ( isdefined( var_2 ) )
    {
        wait( var_2 );
        self _meth_8614();
    }
    else
        self waittill( "sounddone" );

    waitframe();
    self delete();
}

_id_2D7C( var_0, var_1, var_2 )
{
    var_3 = spawn( "script_origin", var_1 );
    var_3 thread _id_2D7D( var_0, var_1, var_2 );
    return var_3;
}

_id_2D81( var_0 )
{
    _id_0375::_id_8DD8( var_0 );
}

_id_2D80( var_0, var_1, var_2, var_3 )
{
    _id_0375::_id_8DD4( var_0, var_1, var_3 );
}

_id_2D73()
{
    self waittill( "sounddone" );
    _id_2D86();
}

_id_2D86()
{
    common_scripts\utility::_id_2CBE( 0.05, ::delete );
}

_id_2D6E( var_0, var_1 )
{
    var_2 = 1;

    switch ( var_0 )
    {
        case "level_fade_to_black":
            var_3 = var_1[0];
            var_4 = var_1[1];
            wait( var_3 );
            _id_035B::_id_627A( "mute_all", var_4 );
            break;
        case "generic_building_bomb_shake":
            level.player _id_037C::_id_8D94( "sewer_bombs" );
            break;
        case "start_player_slide_trigger":
            break;
        case "end_player_slide_trigger":
            break;
        case "missile_fired":
            break;
        case "msg_audio_fx_ambientExp":
            break;
        case "DEPRECATED_aud_play_sound_at":
            _id_2D7C( var_1._id_0BB4, var_1._id_7584 );
            break;
        case "aud_play_dynamic_explosion":
            if ( isdefined( var_1._id_912E ) )
                var_5 = var_1._id_912E;
            else
                var_5 = undefined;

            if ( isdefined( var_1._id_7AC6 ) )
                var_6 = var_1._id_7AC6;
            else
                var_6 = undefined;

            if ( isdefined( var_1._id_01C9 ) )
                var_7 = var_1._id_01C9;
            else
                var_7 = undefined;

            _id_1289( var_1._id_3953, var_1._id_5C64, var_1._id_7E84, var_5, var_6, var_7 );
            break;
        case "DEPRECATED_aud_play_conversation":
            _id_2D7A( var_0, var_1 );
            break;
        case "xm25_contact_explode":
            if ( _func_344( "xm25_proj_explo" ) )
            {
                var_8 = var_1;
                thread common_scripts\utility::_id_71A9( "xm25_proj_explo", var_8 );
            }

            break;
        case "light_flicker_on":
            var_9 = var_1;
            _id_2D75( var_9 );
            break;
        default:
            var_2 = 0;
    }

    return var_2;
}

_id_2D75( var_0 )
{
    var_1 = 0;

    switch ( var_0.model )
    {
        case "furniture_lamp_table1":
        case "com_cafe_light_part1_off":
        case "furniture_lamp_floor1_off":
            var_1 = 1;

            if ( _func_344( "paris_lamplight_flicker" ) )
                thread common_scripts\utility::_id_71A9( "paris_lamplight_flicker", var_0.origin );

            break;
        default:
            var_1 = 0;
    }

    return var_1;
}

_id_2D7A( var_0, var_1 )
{
    var_2 = var_1;
    var_3 = [];

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
    {
        var_3[var_4] = var_2[var_4]._id_378F._id_1639;
        var_2[var_4]._id_378F._id_1639 = 0;
    }

    foreach ( var_6 in var_2 )
    {
        if ( isdefined( var_6._id_2CAC ) )
            wait( var_6._id_2CAC );

        var_7 = spawn( "script_origin", ( 0, 0, 0 ) );
        var_7 _meth_8055( var_6._id_378F, "", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_7 _id_037C::_id_8D94( var_6.sound, "sounddone" );
        var_7 waittill( "sounddone" );
        waitframe();
        var_7 delete();
    }

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
        var_2[var_4]._id_378F._id_1639 = var_3[var_4];
}

_id_1207( var_0, var_1 )
{
    if ( !isdefined( level._id_11CB._id_7A31 ) )
    {
        level._id_11CB._id_7A31 = spawnstruct();
        level._id_11CB._id_7A31._id_94D7 = var_0;
        level._id_11CB._id_7A31._id_7A30 = 0;
    }

    var_2 = [ var_0, var_1 ];

    foreach ( var_4 in var_2 )
    {
        if ( var_4 > 100 )
            var_4 = 100;

        if ( var_4 < 1 )
            var_4 = 1;
    }

    var_6 = _func_0A4( 1, 100 );
    var_7 = level._id_11CB._id_7A31._id_94D7 + level._id_11CB._id_7A31._id_7A30;

    if ( var_6 <= var_7 )
    {
        level._id_11CB._id_7A31._id_7A30 = 0;
        return 1;
    }

    if ( var_6 >= var_7 )
    {
        level._id_11CB._id_7A31._id_7A30 = level._id_11CB._id_7A31._id_7A30 + var_1;
        return 0;
    }
}
