// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8DA2( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = "oneshot";
    var_8 = undefined;
    var_9 = "3d";
    return _id_8E81( var_0, var_7, var_8, var_9, var_1, var_2, var_3, var_4, var_5, undefined, undefined, var_6 );
}

_id_8D97( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = "oneshot";
    var_7 = var_1;
    var_8 = "3d";
    return _id_8E81( var_0, var_6, var_7, var_8, var_2, var_3, var_4, var_5 );
}

_id_8D95( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = "oneshot";
    var_6 = undefined;
    var_7 = "2d";
    return _id_8E81( var_0, var_5, var_6, var_7, var_1, var_2, var_3, var_4 );
}

_id_8DA9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = "loop";
    var_8 = undefined;
    var_9 = "3d";
    return _id_8E81( var_0, var_7, var_8, var_9, var_1, var_2, var_3, var_4, var_5, undefined, undefined, var_6 );
}

_id_8DA7( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = "loop";
    var_7 = var_1;
    var_8 = "3d";
    return _id_8E81( var_0, var_6, var_7, var_8, var_2, var_3, var_4, var_5 );
}

_id_8DA6( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = "loop";
    var_6 = undefined;
    var_7 = "2d";
    return _id_8E81( var_0, var_5, var_6, var_7, var_1, var_2, var_3, var_4 );
}

_id_8D9A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = "oneshot";
    var_9 = undefined;
    var_10 = "3d";
    return _id_8E81( var_0, var_8, var_9, var_10, var_3, var_4, var_5, var_6, var_7, var_1, var_2 );
}

_id_8D99( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = "oneshot";
    var_9 = var_1;
    var_10 = "3d";
    return _id_8E81( var_0, var_8, var_9, var_10, var_4, var_5, var_6, var_7, ( 0, 0, 0 ), var_2, var_3 );
}

_id_8D98( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = "oneshot";
    var_8 = undefined;
    var_9 = "2d";
    return _id_8E81( var_0, var_7, var_8, var_9, var_3, var_4, var_5, var_6, ( 0, 0, 0 ), var_1, var_2 );
}

_id_8D9D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = "loop";
    var_9 = undefined;
    var_10 = "3d";
    return _id_8E81( var_0, var_8, var_9, var_10, var_3, var_4, var_5, var_6, var_7, var_1, var_2 );
}

_id_8D9C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = "loop";
    var_9 = var_3;
    var_10 = "3d";
    return _id_8E81( var_0, var_8, var_9, var_10, var_4, var_5, var_6, var_7, ( 0, 0, 0 ), var_1, var_2 );
}

_id_8D9B( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = "loop";
    var_8 = undefined;
    var_9 = "2d";
    return _id_8E81( var_0, var_7, var_8, var_9, var_3, var_4, var_5, var_6, ( 0, 0, 0 ), var_1, var_2 );
}

_id_8DAD( var_0 )
{

}

_id_8E81( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !_func_344( var_0 ) )
        return;

    var_13 = var_3 == "3d" && !isdefined( var_2 );
    var_14 = self;

    if ( !var_13 )
        var_14 = level.player;

    if ( !isdefined( var_14 ) )
        return;

    var_15 = var_14.origin;

    if ( isdefined( var_2 ) )
        var_15 = var_2;

    var_16 = spawn( "script_origin", var_15 );
    var_14 thread _id_8E86( var_0, var_1, var_13, var_2, var_3, var_16, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
    return var_16;
}

_id_8E86( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    var_14 = self;
    var_15 = "sndx_play_alias_" + _id_0363::_id_8D86();
    level endon( var_15 );
    var_5 endon( "death" );
    var_6 = _id_0359::_id_1225( undefined, var_6 );
    var_7 = _id_0359::_id_1225( 0.0, var_7 );
    var_8 = _id_0359::_id_1225( 0.1, var_8 );
    var_9 = _id_0359::_id_1225( 1.0, var_9 );
    var_10 = _id_0359::_id_1225( ( 0, 0, 0 ), var_10 );
    var_11 = _id_0359::_id_1225( 0, var_11 );
    var_12 = _id_0359::_id_1225( 0, var_12 );
    var_13 = _id_0359::_id_1225( undefined, var_13 );

    if ( var_2 )
    {
        var_16 = "tag_origin";

        if ( isdefined( var_13 ) )
            var_16 = _func_117( var_13 );

        if ( var_14 _meth_8445( var_16 ) == -1 )
            var_16 = "";

        var_5 _meth_8055( var_14, var_16, var_10, ( 0, 0, 0 ) );
        var_5 thread _id_8E83( var_8, var_15, var_14 );
    }

    if ( var_11 > 0 )
    {
        if ( var_12 )
            _id_0359::_id_12D1( var_11 );
        else
            wait( var_11 );
    }

    if ( var_1 == "oneshot" )
    {
        var_17 = "sounddone";
        var_18 = var_7;

        if ( var_7 > 0 )
            var_5 _id_8D94( var_0, var_17, var_18, 0 );
        else
            var_5 _id_8D94( var_0, var_17, var_18, var_9 );

        var_5 thread _id_8E84( 0.05, var_15, var_17 );

        if ( var_7 > 0 )
        {
            waitframe();
            var_5 _meth_861B( var_9, var_7 );
        }
    }
    else
    {
        var_5 _id_8DA5( var_0 );
        var_5 _meth_861B( var_9, var_7 );
    }

    if ( _func_031( var_6 ) )
        var_5 thread _id_8E85( var_8, var_15, var_6 );
}

_id_8E83( var_0, var_1, var_2 )
{
    level endon( var_1 );
    self endon( "death" );
    var_3 = self;
    var_2 waittill( "death" );
    var_3 thread _id_8E82( var_0, var_1 );
}

_id_8E84( var_0, var_1, var_2 )
{
    level endon( var_1 );
    self endon( "death" );
    var_3 = self;
    var_3 waittill( var_2 );
    var_3 thread _id_8E82( undefined, var_1 );
}

_id_8E85( var_0, var_1, var_2 )
{
    level endon( var_1 );
    self endon( "death" );
    var_3 = self;
    level waittill( var_2 );
    var_3 thread _id_8E82( var_0, var_1 );
}

_id_8E82( var_0, var_1 )
{
    level notify( var_1 );
    var_2 = self;

    if ( isdefined( var_2 ) )
    {
        if ( isdefined( var_0 ) )
        {
            var_2 _meth_861B( 0, var_0 );
            wait( var_0 );
            waittillframeend;
        }

        if ( isdefined( var_2 ) )
            var_2 delete();
    }
}

_id_8D94( var_0, var_1, var_2, var_3 )
{
    if ( _func_344( var_0 ) )
    {
        self.guid = _id_0363::_id_8D86();
        self._id_8D68 = 1;
        var_1 = _id_0359::_id_1225( undefined, var_1 );
        var_2 = _id_0359::_id_1225( 0, var_2 );
        self._id_74D7 = self playsound( var_0, var_1, 0, var_2, undefined, var_3 );
    }
    else
    {

    }
}

_id_8DA5( var_0 )
{
    if ( _func_344( var_0 ) )
    {
        if ( !isdefined( self._id_8D67 ) )
        {
            self _meth_861D( var_0, 0.0 );
            self.guid = _id_0363::_id_8D86();
            self._id_8D67 = 1;
        }
        else
        {

        }
    }
    else
    {

    }
}

_id_8DEF()
{
    if ( isdefined( self._id_8D68 ) )
    {
        self._id_8D68 = undefined;
        self _meth_8614();
    }
    else if ( isdefined( self._id_8D67 ) )
    {
        self._id_8D67 = undefined;
        self _meth_8612();
        self notify( "sounddone" );
    }
}

_id_8D96( var_0, var_1, var_2, var_3 )
{
    if ( _func_344( var_0 ) )
    {
        var_4 = 0.1;
        var_5 = spawn( "script_origin", var_1 );
        var_5 _meth_861D( var_0, 1.0 );
        level waittill( var_2 );

        if ( isdefined( var_3 ) )
            var_4 = var_3;

        if ( isdefined( var_5 ) )
        {
            var_5 _meth_861B( 0, var_4 );
            waitframe();
            var_5 delete();
            return;
        }
    }
    else
    {

    }
}
