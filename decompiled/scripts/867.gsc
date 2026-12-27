// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8D5E()
{
    if ( !isdefined( level._id_071D ) )
    {
        level._id_071D = spawnstruct();
        level._id_071D.guid = 0;
        level._id_071D._id_2BBF = 1.0;
        thread _id_8D61();
        _id_8D23();
        _id_0377::_id_8D59();
        _id_8DDE( level._id_015D );
        _id_0375::_id_8D6B();
        _id_0375::_id_8D3A();
        _id_037E::_id_8DF5();
        _id_0376::_id_8D3C();
        _id_8D75();
        _id_0365::_id_8D1C();
        _id_0364::_id_8D03();
        _id_037D::_id_8D37();
        _id_8D13();
        var_0 = "OmnvarChanged";
        var_0 = "ClientScriptInit";
        var_0 = "OmnvarChanged";
        var_0 = "FxNotify";
        var_0 = "FxBounceNotify";
        var_0 = "FxSparkNotify";
    }
}

_id_8D61()
{
    level._id_071D._id_557D = 1;
    waittillframeend;
    level._id_071D._id_557D = 0;
}

_id_8D66()
{
    return level._id_071D._id_557D;
}

_id_8D75()
{
    level._id_071D._id_611B = [];
}

_id_8D76()
{
    level._id_0677 = [];
}

_id_8D77()
{
    if ( isdefined( level._id_0677 ) )
    {
        foreach ( var_1 in level._id_0677 )
        {
            if ( var_1.size == 1 )
            {
                _id_8D74( var_1[0] );
                continue;
            }

            if ( var_1.size == 2 )
            {
                _id_8D74( var_1[0], var_1[1] );
                continue;
            }

            if ( var_1.size == 3 )
            {
                _id_8D74( var_1[0], var_1[1], var_1[2] );
                continue;
            }

            if ( var_1.size == 4 )
                _id_8D74( var_1[0], var_1[1], var_1[2], var_1[3] );
        }

        level._id_0677 = undefined;
    }
}

_id_8DC7( var_0, var_1 )
{
    level._id_071D._id_611B[var_0] = var_1;
}

_id_8D84( var_0, var_1, var_2 )
{
    level notify( "stop_other_music" );
    level endon( "stop_other_music" );

    if ( isdefined( var_2 ) )
        childthread _id_8D74( "snd_music_handler", var_0, var_1, var_2 );
    else if ( isdefined( var_1 ) )
        childthread _id_8D74( "snd_music_handler", var_0, var_1 );
    else
        childthread _id_8D74( "snd_music_handler", var_0 );
}

_id_8D85( var_0, var_1 )
{
    _id_8DC4( "Setting music state for \"" + var_1 + "\" (" + var_0 + ")" );
    _func_35F( var_0 );
}

_id_8D74( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( level._id_071D._id_611B[var_0] ) )
    {
        if ( isdefined( var_3 ) )
            thread [[ level._id_071D._id_611B[var_0] ]]( var_1, var_2, var_3 );
        else if ( isdefined( var_2 ) )
            thread [[ level._id_071D._id_611B[var_0] ]]( var_1, var_2 );
        else if ( isdefined( var_1 ) )
            thread [[ level._id_071D._id_611B[var_0] ]]( var_1 );
        else
            thread [[ level._id_071D._id_611B[var_0] ]]();
    }
    else if ( isdefined( level._id_0677 ) )
    {
        var_4 = [];
        var_4[0] = var_0;

        if ( isdefined( var_3 ) )
            var_4[3] = var_3;

        if ( isdefined( var_2 ) )
            var_4[2] = var_2;

        if ( isdefined( var_1 ) )
            var_4[1] = var_1;

        level._id_0677[level._id_0677.size] = var_4;
    }
}

_id_5690( var_0 )
{
    var_1 = 0;

    if ( _func_2A2( var_0 ) )
        var_1 = var_0 == 1 || var_0 == 0;

    return var_1;
}

_id_8DC3( var_0 )
{

}

_id_8DC4( var_0 )
{

}

_id_8D4C( var_0, var_1 )
{
    var_2 = undefined;

    if ( _func_0C0( var_1 ) )
        var_2 = var_1[var_0];

    return var_2;
}

_id_8D4A()
{
    return gettime() * 0.001;
}

_id_8D86()
{
    level._id_071D.guid++;
    return level._id_071D.guid;
}

_id_8D72( var_0, var_1 )
{
    return _func_22D( var_0, var_1 );
}

_id_8D73( var_0, var_1, var_2, var_3 )
{
    var_4 = ( var_0 - var_1 ) / ( var_2 - var_1 );
    var_4 = clamp( var_4, 0.0, 1.0 );
    return _func_22D( var_4, var_3 );
}

_id_8D3B()
{
    var_0 = newhudelem();
    var_0.x = 0;
    var_0.y = 0;
    var_0 setshader( "white", 640, 480 );
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 1.0;
    var_0.foreground = 1;
    waitframe();
    var_0 destroy();
}

_id_8DE8( var_0 )
{

}

_id_8DF2()
{
    if ( self._id_005C >= self._id_6046 )
        waitframe();
    else
        self._id_005C++;

    if ( !self._id_7D44 )
        thread _id_8DF3();
}

_id_8DF3()
{
    self._id_7D44 = 1;
    waittillframeend;
    self._id_7D44 = 0;
    self._id_005C = 0;
}

_id_8D4D( var_0 )
{
    var_1 = spawnstruct();
    var_1.name = "throttle_waiter";
    var_1._id_005C = 0;
    var_1._id_7D44 = 0;
    var_2 = 10;

    if ( isdefined( var_0 ) )
        var_2 = max( var_0, 1 );

    var_1._id_6046 = var_2;
    return var_1;
}

_id_8DDE( var_0 )
{
    level._id_071D._id_8F4C = var_0;
}

_id_8D4B()
{
    return level._id_071D._id_8F4C;
}

_id_8D8B( var_0, var_1, var_2 )
{
    var_3 = [];

    for ( var_4 = 0; var_4 < var_2; var_4++ )
    {
        var_5 = _func_1AE( var_0, var_1, var_4 );
        var_3[var_5] = var_4;
    }

    return var_3;
}

_id_8D8C( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];

    for ( var_6 = 0; var_6 < var_1.size; var_6++ )
    {
        var_7 = var_1[var_6];
        var_8 = 0;
        var_9 = undefined;
        var_10 = 0;
        var_11 = 0;
        var_12 = undefined;
        var_13 = "";
        var_14 = _func_274( var_7, var_3, var_4 );

        if ( isdefined( var_14 ) )
        {
            while ( var_10 < 10 && var_8 + var_14[0] < var_14[1] )
            {
                var_15 = _func_1AE( var_7, var_8 + var_14[0], var_11 );

                if ( var_15 != "" )
                {
                    var_10 = 0;

                    if ( !isdefined( var_9 ) )
                    {
                        var_9 = _id_8D8B( var_7, var_8 + var_14[0], var_2 );
                        var_11 = var_9[var_3];
                    }
                    else
                    {
                        var_16 = 0;

                        if ( !isdefined( var_12 ) )
                            var_16 = 1;
                        else if ( var_15 != var_13 )
                        {
                            var_5[var_13] = var_12;
                            var_16 = 1;
                        }

                        if ( var_16 )
                        {
                            var_12 = spawnstruct();
                            var_12.name = var_15;
                            var_12._id_8746 = [];
                            var_13 = var_15;
                        }

                        var_17 = [];

                        foreach ( var_21, var_19 in var_9 )
                        {
                            var_20 = _func_1AE( var_7, var_8 + var_14[0], var_19 );

                            if ( var_21 == var_3 )
                            {
                                if ( var_20 != var_13 )
                                    break;
                            }
                            else
                            {
                                if ( _id_0321::_id_561B( var_20 ) )
                                {
                                    var_17[var_21] = _func_0AD( var_20 );
                                    continue;
                                }

                                var_17[var_21] = var_20;
                            }
                        }

                        var_12._id_8746[var_12._id_8746.size] = var_17;
                    }
                }
                else
                {
                    if ( isdefined( var_12 ) )
                    {
                        var_5[var_13] = var_12;
                        var_12 = undefined;
                    }

                    var_10++;
                }

                var_8++;
            }

            if ( isdefined( var_12 ) )
            {
                var_5[var_13] = var_12;
                var_12 = undefined;
            }
        }
    }

    return var_5;
}

_id_8D23()
{

}

_id_8D54( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( level ) && isdefined( level._id_071D ) && isdefined( level._id_071D._id_0E27 ) )
    {
        var_5 = level._id_071D._id_0E27._id_8F39[var_0];

        if ( isdefined( var_5 ) )
            [[ var_5 ]]( var_0, var_1, var_2, var_3, var_4 );
        else
            var_1 _id_037C::_id_8DA2( var_0 );
    }
}

_id_8D53( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( level ) && isdefined( level._id_071D ) && isdefined( level._id_071D._id_0E27 ) )
    {
        var_5 = level._id_071D._id_0E27._id_8F36[var_0];

        if ( isdefined( var_5 ) )
            [[ var_5 ]]( var_0, var_1, var_2, var_3, var_4 );
    }
}

_id_8D52( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( var_0 == "ps_" )
    {
        var_7 = getsubstr( var_1, 3 );

        if ( isdefined( var_2._id_0E2C ) )
            var_2 thread [[ var_2._id_0E2C ]]( var_7, "j_head", var_6 );
        else
        {
            var_8 = strtok( var_7, " ,;" );
            var_7 = var_8[0];
            var_9 = var_8[1];
            var_2 thread _id_0321::play_sound_on_tag( var_7, var_9, var_6 );
        }

        return 1;
    }

    if ( var_0 == "vo_" )
    {
        var_7 = getsubstr( var_1, 3 );

        if ( isdefined( var_2._id_0E2C ) )
            var_2 thread [[ var_2._id_0E2C ]]( var_7, "j_head", var_6 );
        else
            var_2 thread _id_0321::play_sound_on_tag( var_7, "j_head", var_6 );

        return 1;
    }

    if ( var_0 == "vx_" )
    {
        var_7 = getsubstr( var_1, 3 );
        var_2 thread animscripts\face::_id_7497( "auto", var_7, 1 );
        return 1;
    }

    if ( var_0 == "sp_" )
    {
        var_10 = getsubstr( var_1, 3 );
        _id_8D54( var_10, var_2, var_3, var_4, var_5 );
        return 1;
    }

    if ( var_0 == "sn_" )
    {
        var_10 = getsubstr( var_1, 3 );
        _id_8D53( var_10, var_2, var_3, var_4, var_5 );
        return 1;
    }

    return 0;
}

_id_8D51( var_0, var_1, var_2, var_3 )
{
    var_0 notify( "anim dialogue", var_2 );
    var_0 thread _id_0321::play_sound_on_tag( var_2, "j_head", 1, var_3 );
}

_id_8D13()
{
    level._id_071D._id_0E27 = spawnstruct();
    level._id_071D._id_0E27._id_8F39 = [];
    level._id_071D._id_0E27._id_8F36 = [];
}

_id_8DC6( var_0, var_1 )
{
    level._id_071D._id_0E27._id_8F39[var_0] = var_1;
}

_id_8DC5( var_0, var_1 )
{
    level._id_071D._id_0E27._id_8F36[var_0] = var_1;
}

_id_8DE9( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0359::_id_1225( var_2, var_3 );
    var_5 = 1.0;

    if ( var_1 > var_0 )
        var_5 = var_2;
    else if ( var_1 < var_0 )
        var_5 = var_4;

    return var_0 + var_5 * ( var_1 - var_0 );
}

_id_8DEA( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_1 - var_0;

    if ( _func_2A2( var_3 ) && _func_2A2( var_4 ) )
        var_6 = _id_8D73( _func_0AE( var_5 ), var_3, var_4, var_2 );
    else
        var_6 = _id_8D72( _func_0AE( var_5 ) );

    return var_0 + var_6 * var_5;
}

_id_8D1B( var_0 )
{
    return _func_0A3( 1.0 ) < _id_0359::_id_1225( 0.5, var_0 );
}

_id_8D7C( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3._id_7584 = [];
    var_3._id_7007 = var_0;
    var_3._id_2615 = _id_0359::_id_1225( 0, var_2 );
    var_4 = _id_0359::_id_1225( [ 10, 10 ], var_1 );
    var_5 = 11;
    var_6 = 1;
    var_7 = [];

    foreach ( var_9 in var_3._id_7007 )
        var_7[var_7.size] = var_9["name"];

    var_3._id_4F52 = _id_8D55( var_7, var_4, var_5, var_6 );
    var_3 thread _id_8E90();
    return var_3;
}

_id_8E90()
{
    for (;;)
    {
        foreach ( var_1 in self._id_7007 )
        {
            var_2 = distance( level.player.origin, var_1["origin"] );

            if ( self._id_2615 )
                var_2 = var_2 / 36 + "yds";

            self._id_4F52 _id_8D5B( var_1["name"], var_2 );
        }

        waitframe();
    }
}

_id_8D55( var_0, var_1, var_2, var_3 )
{

}

_id_8D5B( var_0, var_1 )
{

}

_id_8D56( var_0 )
{
    foreach ( var_2 in self._id_5ADF )
        _id_8D5B( var_2, "" );
}

_id_8D5A( var_0, var_1 )
{

}

_id_8D57( var_0, var_1, var_2 )
{

}

_id_8E7A( var_0, var_1, var_2 )
{

}

_id_8E7B( var_0 )
{

}

_id_8D58()
{

}
