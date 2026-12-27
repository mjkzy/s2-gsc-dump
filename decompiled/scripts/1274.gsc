// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52FD( var_0 )
{
    level._id_50A7 = [];

    for ( var_1 = 0; var_1 < var_0; var_1++ )
        level._id_50A7[level._id_50A7.size] = _id_05EE( 1 );
}

_id_05EE( var_0 )
{
    var_1 = ( 0, 0, 0 );

    if ( isdefined( level._id_5FEB ) )
        var_1 = level._id_5FEB;

    var_2 = spawn( "script_model", var_1 );
    var_2 setmodel( "tag_origin" );
    var_2.angles = ( 0, 0, 0 );
    var_2 _meth_8511();
    var_2._id_15FF = var_0;
    var_2._id_A203 = 0;
    var_2.targetname = "imageTimerEnt";
    return var_2;
}

_id_06AE()
{
    if ( !isdefined( level._id_50A7 ) )
        _id_52FD( 1 );

    for ( var_0 = 0; var_0 < level._id_50A7.size; var_0++ )
    {
        var_1 = level._id_50A7[var_0];

        if ( !var_1._id_A203 )
        {
            var_1._id_A203 = 1;
            var_1 _meth_805B();
            var_1 _meth_8511();
            return var_1;
        }
    }

    var_1 = _id_05EE( 0 );
    var_1._id_A203 = 1;
    level._id_50A7[level._id_50A7.size] = var_1;
    return var_1;
}

_id_062C( var_0 )
{
    var_0 _meth_8057();
    var_0._id_A203 = 0;
}

_id_0934( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    _id_0594( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, undefined, undefined, undefined, var_11 );
}

_id_0986( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 )
{
    _id_0594( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 );
}

_id_0594( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 0;

    if ( !isdefined( var_6 ) )
        var_6 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    if ( !isdefined( var_7 ) )
        var_7 = 0.0;

    if ( !isdefined( var_8 ) )
        var_8 = 1.0;

    if ( !isdefined( var_9 ) )
        var_9 = 0;

    if ( !isdefined( var_10 ) )
        var_10 = [];

    if ( !isdefined( var_14 ) )
        var_14 = var_10.size;

    self._id_50A9 = _id_0653();
    self._id_50A9._id_500F = _id_06AE();
    self._id_50A9._id_00C8 = self._id_50A9._id_500F getentitynumber();
    self._id_50A9._id_01B4 = int( var_3 );
    self._id_50A9._id_00C9 = var_4;
    self._id_50A9._id_00DB = var_5;
    self._id_50A9._id_00DC = var_6;
    self._id_50A9._id_018D = var_7;
    self._id_50A9._id_018E = 0;
    self._id_50A9._id_0086 = var_8;
    self._id_50A9._id_0087 = 0;
    self._id_50A9._id_00BE = var_9;
    self._id_50A9._id_0061 = gettime();
    self._id_50A9._id_0083 = 0;

    if ( var_10.size > 0 )
    {
        self._id_50A9._id_0030 = var_10[0];
        self._id_50A9._id_0035 = 0;
    }

    if ( var_10.size > 1 )
    {
        self._id_50A9._id_0031 = var_10[1];
        self._id_50A9._id_0036 = 0;
    }

    if ( var_10.size > 2 )
    {
        self._id_50A9._id_0032 = var_10[2];
        self._id_50A9._id_0037 = 0;
    }

    if ( var_10.size > 3 )
    {
        self._id_50A9._id_0033 = var_10[3];
        self._id_50A9._id_0038 = 0;
    }

    if ( var_10.size > 4 )
    {
        self._id_50A9._id_0034 = var_10[4];
        self._id_50A9._id_0039 = 0;
    }

    self._id_50A9._id_0111 = var_14;

    if ( isdefined( var_11 ) )
    {
        self._id_50A9._id_01A4 = var_11 getentitynumber();
        self._id_50A9._id_01A6 = _id_0502::_id_4713( var_12 );
        self._id_50A9._id_01A3 = _id_0502::_id_4713( var_13 );
    }

    if ( !_func_296( var_0 ) )
        _id_5DC1( var_0, var_1, var_2 );
    else
        self._id_50A9._id_500F.origin = var_0 + var_2;
}

_id_5DC1( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "tag_origin";

    if ( var_0 _meth_8445( var_1 ) != -1 )
        self._id_50A9._id_500F linktosynchronizedparent( var_0, var_1, var_2, ( 0, 0, 0 ) );
    else
    {
        self._id_50A9._id_500F.origin = var_0.origin + var_2;
        self._id_50A9._id_500F.angles = var_0.angles;
        self._id_50A9._id_500F linktosynchronizedparent( var_0 );
    }
}

_id_6F1A( var_0, var_1 )
{
    if ( !_id_50AC() )
        return;

    var_2 = !self._id_50A9._id_00DC;

    if ( isdefined( var_0 ) && self._id_50A9._id_00C9 != var_0 )
    {
        self._id_50A9._id_00C9 = var_0;
        var_2 = 1;
    }

    if ( !isdefined( var_1 ) )
        var_1 = self;

    if ( var_2 )
    {
        var_3 = var_1._id_A23F - var_1._id_28D5;
        var_4 = var_1._id_A23F - var_3;
        self._id_50A9._id_01B4 = int( var_1._id_A23F );
        self._id_50A9._id_0061 = gettime();
        self._id_50A9._id_0083 = int( var_4 );
        self._id_50A9._id_00DB = 0;
        self._id_50A9._id_00DC = 1;
    }
}

_id_6F1C( var_0, var_1, var_2, var_3 )
{
    if ( !_id_50AC() )
        return;

    if ( isdefined( var_1 ) && self._id_50A9._id_00C9 != var_1 )
        self._id_50A9._id_00C9 = var_1;

    if ( isdefined( var_2 ) )
        self._id_50A9._id_018D = var_2;

    if ( isdefined( var_3 ) )
        self._id_50A9._id_0086 = var_3;

    self._id_50A9._id_01B4 = int( self._id_A23F );
    self._id_50A9._id_0061 = gettime();
    self._id_50A9._id_0083 = int( var_0 );
    self._id_50A9._id_00DB = 0;
    self._id_50A9._id_00DC = 1;
}

_id_7DFB( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !_id_50AC() )
        return;

    var_7 = common_scripts\utility::_id_562E( self._id_50A9._id_00DC );
    var_8 = var_7;

    if ( isdefined( var_1 ) && self._id_50A9._id_00C9 != var_1 )
    {
        self._id_50A9._id_00C9 = var_1;
        var_8 = 1;
    }

    if ( isdefined( var_2 ) && self._id_50A9._id_018D != var_2 || isdefined( var_3 ) && self._id_50A9._id_0086 != var_3 )
    {
        self._id_50A9._id_018D = var_2;
        self._id_50A9._id_0086 = var_3;
        var_8 = 1;
    }

    var_9 = -1;

    if ( isdefined( var_4 ) )
    {
        var_10 = _id_0502::_id_4713( var_4 );

        if ( self._id_50A9._id_01A3 != var_10 )
        {
            self._id_50A9._id_01A3 = var_10;
            var_9 = var_10;
            var_8 = 1;
        }
    }

    if ( !isdefined( var_6 ) )
        var_6 = self;

    if ( var_0 == "taking" || var_0 == "losing" )
    {
        self._id_50A9._id_01B4 = int( var_6._id_A23F / _func_0AE( var_6._id_A22B ) );
        var_11 = ( var_6._id_A23F - var_6._id_28D5 ) / _func_0AE( var_6._id_A22B );
        var_12 = self._id_50A9._id_01B4 - var_11;
        self._id_50A9._id_0083 = int( var_12 );

        if ( var_0 == "taking" )
        {
            self._id_50A9._id_00DB = 0;
            self._id_50A9._id_0083 = int( var_12 );
        }
        else
        {
            self._id_50A9._id_00DB = 1;
            self._id_50A9._id_0083 = int( var_11 );
        }

        var_8 = 1;
    }
    else if ( var_0 == "ctf" )
    {
        if ( isdefined( var_5 ) )
            self._id_50A9._id_01B4 = int( var_5 );
        else
            self._id_50A9._id_01B4 = int( var_6._id_A23F );

        var_11 = self._id_50A9._id_01B4 - var_6._id_28D5;
        var_12 = self._id_50A9._id_01B4 - var_11;
        self._id_50A9._id_0083 = int( var_12 );
        self._id_50A9._id_00DB = 0;
        var_8 = 1;
    }
    else if ( var_0 == "build" )
    {
        var_13 = _id_04D1::_id_45D4( var_6 );
        self._id_50A9._id_01B4 = int( var_6._id_A23F / var_13 );
        var_11 = ( var_6._id_A23F - var_6._id_28D5 ) / var_13;
        var_12 = self._id_50A9._id_01B4 - var_11;
        self._id_50A9._id_0083 = int( var_12 );
        var_8 = 1;
    }
    else if ( var_0 == "none" )
        var_8 = 1;

    if ( var_8 )
    {
        self._id_50A9._id_0061 = gettime();
        self._id_50A9._id_00DC = 0;
    }
}

_id_84E6( var_0 )
{
    if ( !_id_50AC() )
        return;

    self._id_50A9._id_00C9 = var_0;
}

set_image_timer_num_sections( var_0 )
{
    if ( !_id_50AC() )
        return;

    self._id_50A9._id_0061 = gettime();
    self._id_50A9._id_0111 = var_0;
}

_id_7D38( var_0 )
{
    if ( !_id_50AC() )
        return;

    self._id_50A9._id_0061 = gettime();
    self._id_50A9._id_0083 = 0;
    self._id_50A9._id_00DC = 1;

    if ( isdefined( var_0 ) )
        self._id_50A9._id_00C9 = var_0;
}

_id_7C95()
{
    if ( !_id_50AC() )
        return;

    self notify( "image_timer_removed" );
    _id_0654( self._id_50A9._id_59E1 );

    if ( isdefined( self ) && isdefined( self._id_50A9._id_500F ) )
    {
        _id_062C( self._id_50A9._id_500F );
        self._id_50A9._id_500F = undefined;
    }

    self._id_50A9 _meth_869E();
    self._id_50A9 = undefined;
}

_id_0654( var_0 )
{
    if ( isdefined( level._id_50AB ) && isdefined( level._id_50AB[var_0] ) )
    {
        var_1 = level._id_50AB[var_0]._id_00D4 - 1;
        level.image_timer_indices[level.image_timer_indices.size] = var_1;
        level._id_50AB[var_0] = undefined;
    }
}

_id_50AD( var_0 )
{
    if ( !_id_50AC() )
        return;

    self._id_50A9._id_01A3 = _id_0502::_id_4713( var_0 );
    self._id_50A9._id_0061 = gettime();
}

_id_0653()
{
    var_0 = 255;

    if ( !isdefined( level._id_50AB ) )
    {
        level._id_50AB = [];
        level.image_timer_indices = [];

        for ( var_1 = 0; var_1 < var_0; var_1++ )
            level.image_timer_indices[level.image_timer_indices.size] = var_1;

        thread _id_0652();
    }

    if ( level.image_timer_indices.size <= 0 )
    {
        _func_18C( "Maxed out image timer index - this means we have used over " + var_0 + " icons in one game; Increase the number of icons if needed" );
        return undefined;
    }

    var_2 = common_scripts\utility::_id_0F82( level.image_timer_indices );
    level.image_timer_indices = common_scripts\utility::_id_0F93( level.image_timer_indices, var_2 );
    var_3 = "t" + var_2;
    level._id_50AB[var_3] = _func_3A6();
    level._id_50AB[var_3]._id_00D4 = var_2 + 1;
    level._id_50AB[var_3]._id_59E1 = var_3;
    return level._id_50AB[var_3];
}

_id_0652()
{
    level waittill( "game_ended" );

    foreach ( var_1 in level._id_50AB )
    {
        if ( isdefined( var_1._id_500F ) )
        {
            _id_062C( var_1._id_500F );
            var_1._id_500F = undefined;
        }

        var_1 _meth_869E();
    }

    level.image_timer_indices = undefined;
    level._id_50AB = undefined;
}

_id_50AC()
{
    if ( !isdefined( level._id_50AB ) )
        return 0;

    if ( !isdefined( self._id_50A9 ) )
        return 0;

    if ( !isdefined( level._id_50AB[self._id_50A9._id_59E1] ) )
        return 0;

    return 1;
}

_id_1130( var_0, var_1 )
{
    if ( !_id_50AC() )
        return;

    self._id_50A9 _meth_869F( var_0, var_1 );
}
