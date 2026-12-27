// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

setparent( var_0 )
{
    if ( isdefined( self._id_6E74 ) && self._id_6E74 == var_0 )
        return;

    if ( isdefined( self._id_6E74 ) )
        self._id_6E74 _id_7CD5( self );

    self._id_6E74 = var_0;
    self._id_6E74 _id_09A6( self );

    if ( isdefined( self._id_7538 ) )
        setpoint( self._id_7538, self._id_7C16, self._id_AACD, self._id_AAEB );
    else
        setpoint( "TOPLEFT" );
}

_id_45FC()
{
    return self._id_6E74;
}

_id_7CD7()
{
    if ( isdefined( self._id_21F5 ) && self._id_21F5 == gettime() )
        return;

    self._id_21F5 = gettime();
    var_0 = [];

    foreach ( var_3, var_2 in self._id_21F6 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        var_2._id_00D4 = var_0.size;
        var_0[var_0.size] = var_2;
    }

    self._id_21F6 = var_0;
}

_id_09A6( var_0 )
{
    var_0._id_00D4 = self._id_21F6.size;
    self._id_21F6[self._id_21F6.size] = var_0;
    _id_7CD7();
}

_id_7CD5( var_0 )
{
    var_0._id_6E74 = undefined;

    if ( self._id_21F6[self._id_21F6.size - 1] != var_0 )
    {
        self._id_21F6[var_0._id_00D4] = self._id_21F6[self._id_21F6.size - 1];
        self._id_21F6[var_0._id_00D4]._id_00D4 = var_0._id_00D4;
    }

    self._id_21F6[self._id_21F6.size - 1] = undefined;
    var_0._id_00D4 = undefined;
}

setpoint( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_4 ) )
        var_4 = 0;

    var_5 = _id_45FC();

    if ( var_4 )
        self _meth_8080( var_4 );

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    self._id_AACD = var_2;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    self._id_AAEB = var_3;
    self._id_7538 = var_0;
    self.alignx = "center";
    self.aligny = "middle";

    if ( issubstr( var_0, "TOP" ) )
        self.aligny = "top";

    if ( issubstr( var_0, "BOTTOM" ) )
        self.aligny = "bottom";

    if ( issubstr( var_0, "LEFT" ) )
        self.alignx = "left";

    if ( issubstr( var_0, "RIGHT" ) )
        self.alignx = "right";

    if ( !isdefined( var_1 ) )
        var_1 = var_0;

    self._id_7C16 = var_1;
    var_6 = "center";
    var_7 = "middle";

    if ( issubstr( var_1, "TOP" ) )
        var_7 = "top";

    if ( issubstr( var_1, "BOTTOM" ) )
        var_7 = "bottom";

    if ( issubstr( var_1, "LEFT" ) )
        var_6 = "left";

    if ( issubstr( var_1, "RIGHT" ) )
        var_6 = "right";

    if ( var_5 == level._id_A012 )
    {
        self._id_00C6 = var_6;
        self._id_01CA = var_7;
    }
    else
    {
        self._id_00C6 = var_5._id_00C6;
        self._id_01CA = var_5._id_01CA;
    }

    if ( var_6 == var_5.alignx )
    {
        var_8 = 0;
        var_9 = 0;
    }
    else if ( var_6 == "center" || var_5.alignx == "center" )
    {
        var_8 = int( var_5._id_01D2 / 2 );

        if ( var_6 == "left" || var_5.alignx == "right" )
            var_9 = -1;
        else
            var_9 = 1;
    }
    else
    {
        var_8 = var_5._id_01D2;

        if ( var_6 == "left" )
            var_9 = -1;
        else
            var_9 = 1;
    }

    self.x = var_5.x + var_8 * var_9;

    if ( var_7 == var_5.aligny )
    {
        var_10 = 0;
        var_11 = 0;
    }
    else if ( var_7 == "middle" || var_5.aligny == "middle" )
    {
        var_10 = int( var_5._id_00BD / 2 );

        if ( var_7 == "top" || var_5.aligny == "bottom" )
            var_11 = -1;
        else
            var_11 = 1;
    }
    else
    {
        var_10 = var_5._id_00BD;

        if ( var_7 == "top" )
            var_11 = -1;
        else
            var_11 = 1;
    }

    self.y = var_5.y + var_10 * var_11;
    self.x = self.x + self._id_AACD;
    self.y = self.y + self._id_AAEB;

    switch ( self._id_35B2 )
    {
        case "bar":
            _id_8708( var_0, var_1, var_2, var_3 );
            break;
    }

    _id_A0F5( var_4 );
}

_id_8708( var_0, var_1, var_2, var_3 )
{
    self._id_1586._id_00C6 = self._id_00C6;
    self._id_1586._id_01CA = self._id_01CA;
    self._id_1586.alignx = "left";
    self._id_1586.aligny = self.aligny;
    self._id_1586.y = self.y;

    if ( self.alignx == "left" )
        self._id_1586.x = self.x + self._id_AACF;
    else if ( self.alignx == "right" )
        self._id_1586.x = self.x - ( self._id_01D2 - self._id_AACF );
    else
        self._id_1586.x = self.x - int( ( self._id_01D2 - self._id_AACF * 2 ) / 2 );

    _id_A0E3( self._id_1586._id_3E6E );
}

_id_A0E3( var_0 )
{
    var_1 = int( ( self._id_01D2 - self._id_AACF * 2 ) * var_0 );

    if ( !var_1 )
        var_1 = 1;

    self._id_1586._id_3E6E = var_0;
    self._id_1586 setshader( self._id_1586._id_8AC7, var_1, self._id_00BD - self._id_AAEC * 2 );
}

_id_00BE( var_0 )
{
    var_0 = common_scripts\utility::_id_98E7( isdefined( var_0 ), var_0, 1 );

    if ( var_0 || !isdefined( self._id_6C3B ) || !isdefined( self._id_1586._id_6C3B ) )
    {
        self._id_6C3B = self.alpha;
        self._id_1586._id_6C3B = self._id_1586.alpha;
    }

    self.alpha = common_scripts\utility::_id_98E7( var_0, 0, self._id_6C3B );
    self._id_1586.alpha = common_scripts\utility::_id_98E7( var_0, 0, self._id_1586._id_6C3B );
}

createfontstring( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2._id_35B2 = "font";
    var_2._id_009A = var_0;
    var_2._id_017A = 1;
    var_2.fontscale = var_1;
    var_2.x = 0;
    var_2.y = 0;
    var_2._id_01D2 = 0;
    var_2._id_00BD = int( level._id_3DD8 * var_1 );
    var_2._id_AACD = 0;
    var_2._id_AAEB = 0;
    var_2._id_21F6 = [];
    var_2 setparent( level._id_A012 );
    return var_2;
}

_id_27D8( var_0, var_1 )
{
    var_2 = _func_19B( self );
    var_2._id_35B2 = "font";
    var_2._id_009A = var_0;
    var_2._id_017A = 1;
    var_2.fontscale = var_1;
    var_2.x = 0;
    var_2.y = 0;
    var_2._id_01D2 = 0;
    var_2._id_00BD = int( level._id_3DD8 * var_1 );
    var_2._id_AACD = 0;
    var_2._id_AAEB = 0;
    var_2._id_21F6 = [];
    var_2 setparent( level._id_A012 );
    return var_2;
}

_id_27DC( var_0, var_1 )
{
    var_2 = _func_19B( self );
    var_2._id_35B2 = "timer";
    var_2._id_009A = var_0;
    var_2._id_017A = 1;
    var_2.fontscale = var_1;
    var_2.x = 0;
    var_2.y = 0;
    var_2._id_01D2 = 0;
    var_2._id_00BD = int( level._id_3DD8 * var_1 );
    var_2._id_AACD = 0;
    var_2._id_AAEB = 0;
    var_2._id_21F6 = [];
    var_2 setparent( level._id_A012 );
    return var_2;
}

_id_2829( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2._id_35B2 = "font";
    var_2._id_009A = var_0;
    var_2._id_017A = 1;
    var_2.fontscale = var_1;
    var_2.x = 0;
    var_2.y = 0;
    var_2._id_01D2 = 0;
    var_2._id_00BD = int( level._id_3DD8 * var_1 );
    var_2._id_AACD = 0;
    var_2._id_AAEB = 0;
    var_2._id_21F6 = [];
    var_2 setparent( level._id_A012 );
    return var_2;
}

_id_282B( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2._id_35B2 = "timer";
    var_2._id_009A = var_0;
    var_2._id_017A = 1;
    var_2.fontscale = var_1;
    var_2.x = 0;
    var_2.y = 0;
    var_2._id_01D2 = 0;
    var_2._id_00BD = int( level._id_3DD8 * var_1 );
    var_2._id_AACD = 0;
    var_2._id_AAEB = 0;
    var_2._id_21F6 = [];
    var_2 setparent( level._id_A012 );
    return var_2;
}

createicon( var_0, var_1, var_2 )
{
    var_3 = newhudelem();
    return _id_280C( var_3, var_0, var_1, var_2 );
}

_id_27DA( var_0, var_1, var_2 )
{
    var_3 = _func_19B( self );
    return _id_280C( var_3, var_0, var_1, var_2 );
}

_id_280C( var_0, var_1, var_2, var_3 )
{
    var_0._id_35B2 = "icon";
    var_0.x = 0;
    var_0.y = 0;
    var_0._id_01D2 = var_2;
    var_0._id_00BD = var_3;
    var_0._id_AACD = 0;
    var_0._id_AAEB = 0;
    var_0._id_21F6 = [];
    var_0 setparent( level._id_A012 );

    if ( isdefined( var_1 ) )
        var_0 setshader( var_1, var_2, var_3 );

    return var_0;
}

_id_27CF( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "white";

    if ( !isdefined( var_1 ) )
        var_1 = "black";

    if ( !isdefined( var_2 ) )
        var_2 = 100;

    if ( !isdefined( var_3 ) )
        var_3 = 9;

    var_5 = newhudelem();
    var_5.x = 2;
    var_5.y = 2;
    var_5._id_3E6E = 0.25;
    var_5._id_8AC7 = var_0;
    var_5.sort = -1;
    var_5 setshader( var_0, var_2 - 2, var_3 - 2 );

    if ( isdefined( var_4 ) )
    {
        var_5._id_3D49 = var_4;
        var_5 thread _id_3D59();
    }

    var_6 = newhudelem();
    var_6._id_35B2 = "bar";
    var_6.x = 0;
    var_6.y = 0;
    var_6._id_01D2 = var_2;
    var_6._id_00BD = var_3;
    var_6._id_AACD = 0;
    var_6._id_AAEB = 0;
    var_6._id_1586 = var_5;
    var_6._id_21F6 = [];
    var_6._id_6DE2 = 2;
    var_6.sort = -2;
    var_6.alpha = 0.5;
    var_6 setparent( level._id_A012 );
    var_6 setshader( var_1, var_2, var_3 );
    return var_6;
}

_id_27DB( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_0 = common_scripts\utility::_id_98E7( isdefined( var_0 ), var_0, level.player );
    var_1 = common_scripts\utility::_id_98E7( isdefined( var_1 ), var_1, 90 );
    var_2 = common_scripts\utility::_id_98E7( isdefined( var_2 ), var_2, "white" );
    var_3 = common_scripts\utility::_id_98E7( isdefined( var_3 ), var_3, "black" );
    var_4 = common_scripts\utility::_id_98E7( isdefined( var_4 ), var_4, 100 );
    var_5 = common_scripts\utility::_id_98E7( isdefined( var_5 ), var_5, 9 );
    var_6 = common_scripts\utility::_id_98E7( isdefined( var_6 ), var_6, 2 );
    var_7 = common_scripts\utility::_id_98E7( isdefined( var_7 ), var_7, 2 );
    var_8 = var_0 _id_27D7( var_2, var_3, var_4, var_5, undefined, var_6, var_7 );
    var_8 setpoint( "CENTER", undefined, 0, var_1 );
    return var_8;
}

_id_27D7( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 2;

    if ( !isdefined( var_6 ) )
        var_6 = 2;

    var_7 = _func_19B( self );
    var_7.x = 0 - var_5;
    var_7.y = 0 - var_6;
    var_7._id_3E6E = 0.25;
    var_7._id_8AC7 = var_0;
    var_7.sort = -1;
    var_7 setshader( var_0, var_2 - var_5 * 2, var_3 - var_6 * 2 );

    if ( isdefined( var_4 ) )
    {
        var_7._id_3D49 = var_4;
        var_7 thread _id_3D59();
    }

    var_8 = _func_19B( self );
    var_8._id_35B2 = "bar";
    var_8.x = 0;
    var_8.y = 0;
    var_8._id_01D2 = var_2;
    var_8._id_00BD = var_3;
    var_8._id_AACD = -1 * var_5;
    var_8._id_AAEB = 0;
    var_8._id_1586 = var_7;
    var_8._id_21F6 = [];
    var_8._id_AACF = var_5;
    var_8._id_AAEC = var_6;
    var_8.sort = -2;
    var_8.alpha = 0.5;
    var_8 setparent( level._id_A012 );
    var_8 setshader( var_1, var_2, var_3 );
    return var_8;
}

_id_8685( var_0 )
{
    self._id_1586._id_3D49 = var_0;
}

_id_39BD( var_0, var_1 )
{
    if ( isdefined( var_1 ) && var_1 > 0 )
        self fadeovertime( var_1 );

    self.alpha = var_0;

    if ( isdefined( var_1 ) && var_1 > 0 )
        wait( var_1 );
}

_id_3D59()
{
    self endon( "death" );
    self.alpha = 1;

    for (;;)
    {
        if ( self._id_3E6E >= self._id_3D49 )
        {
            self fadeovertime( 0.3 );
            self.alpha = 0.2;
            wait 0.35;
            self fadeovertime( 0.3 );
            self.alpha = 1;
            wait 0.7;
            continue;
        }

        self.alpha = 1;
        waitframe();
    }
}

destroyelem()
{
    if ( isdefined( self._id_21F6 ) && self._id_21F6.size )
    {
        var_0 = [];

        for ( var_1 = 0; var_1 < self._id_21F6.size; var_1++ )
            var_0[var_1] = self._id_21F6[var_1];

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            var_0[var_1] setparent( _id_45FC() );
    }

    if ( isdefined( self._id_35B2 ) && self._id_35B2 == "bar" )
        self._id_1586 destroy();

    self destroy();
}

_id_86AA( var_0 )
{
    self setshader( var_0, self._id_01D2, self._id_00BD );
}

_id_8A69( var_0 )
{
    self._id_01D2 = var_0;
}

_id_86A1( var_0 )
{
    self._id_00BD = var_0;
}

_id_8723( var_0, var_1 )
{
    self._id_01D2 = var_0;
    self._id_00BD = var_1;
}

_id_A0F5( var_0 )
{
    for ( var_1 = 0; var_1 < self._id_21F6.size; var_1++ )
    {
        var_2 = self._id_21F6[var_1];
        var_2 setpoint( var_2._id_7538, var_2._id_7C16, var_2._id_AACD, var_2._id_AAEB, var_0 );
    }
}

_id_27A9()
{
    if ( level._id_258F )
    {
        var_0 = createfontstring( "default", 1.8 );
        var_0 setpoint( "CENTER", undefined, -23, 115 );
        var_0 settext( level._id_946D["mantle"] );
        var_1 = createicon( "hint_mantle", 40, 40 );
        var_1 setpoint( "CENTER", undefined, 73, 0 );
        var_1 setparent( var_0 );
    }
    else
    {
        var_0 = createfontstring( "default", 1.6 );
        var_0 setpoint( "CENTER", undefined, 0, 115 );
        var_0 settext( level._id_946D["mantle"] );
        var_1 = createicon( "hint_mantle", 40, 40 );
        var_1 setpoint( "CENTER", undefined, 0, 30 );
        var_1 setparent( var_0 );
    }

    var_1.alpha = 0;
    var_0.alpha = 0;
    level._id_4F64 = [];
    level._id_4F64["text"] = var_0;
    level._id_4F64["icon"] = var_1;
}

_id_4122( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_4 = undefined;

    if ( !level._id_258F )
        var_4 = -250;
    else if ( !isdefined( var_0 ) )
        var_4 = -225;
    else
        var_4 = var_0;

    if ( var_3 )
        var_4 = var_0;

    if ( !isdefined( var_1 ) )
        var_5 = 100;
    else
        var_5 = var_1;

    if ( isdefined( var_2 ) )
        var_6 = _func_19B( var_2 );
    else
        var_6 = newhudelem();

    var_6.alignx = "left";
    var_6.aligny = "middle";
    var_6._id_00C6 = "right";
    var_6._id_01CA = "top";
    var_6.x = var_4;
    var_6.y = var_5;
    var_6.fontscale = 1.6;
    var_6.color = ( 0.8, 1, 0.8 );
    var_6._id_009A = "objective";
    var_6._id_017A = 1;
    var_6.glowcolor = ( 0.3, 0.6, 0.3 );
    var_6.glowalpha = 1;
    var_6.foreground = 1;
    var_6.hidewheninmenu = 1;
    var_6._id_00C0 = 1;
    return var_6;
}

_id_4160( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_4 = undefined;

    if ( !level._id_258F )
        var_4 = -250;
    else if ( !isdefined( var_0 ) )
        var_4 = -170;
    else
        var_4 = var_0;

    if ( var_3 )
        var_4 = var_0;

    if ( !isdefined( var_1 ) )
        var_5 = 100;
    else
        var_5 = var_1;

    if ( isdefined( var_2 ) )
        var_6 = _func_19B( var_2 );
    else
        var_6 = newhudelem();

    var_6.alignx = "right";
    var_6.aligny = "middle";
    var_6._id_00C6 = "right";
    var_6._id_01CA = "top";
    var_6.x = var_4;
    var_6.y = var_5;
    var_6.fontscale = 1.6;
    var_6.color = ( 0.8, 1, 0.8 );
    var_6._id_009A = "objective";
    var_6._id_017A = 1;
    var_6.glowcolor = ( 0.3, 0.6, 0.3 );
    var_6.glowalpha = 1;
    var_6.foreground = 1;
    var_6.hidewheninmenu = 1;
    var_6._id_00C0 = 1;
    return var_6;
}

_id_2787( var_0, var_1, var_2, var_3 )
{
    var_4 = 1;

    if ( isdefined( var_3 ) )
        var_4 = var_3;

    if ( isdefined( var_2 ) )
        var_5 = _func_19B( var_2 );
    else
        var_5 = newhudelem();

    var_5.x = 0;
    var_5.y = 0;
    var_5 setshader( var_0, 640, 480 );
    var_5.alignx = "left";
    var_5.aligny = "top";
    var_5.sort = 1;
    var_5._id_00C6 = "fullscreen";
    var_5._id_01CA = "fullscreen";
    var_5.alpha = var_1;
    var_5.foreground = var_4;
    return var_5;
}

_id_2788( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 1;

    if ( isdefined( var_5 ) )
        var_6 = var_5;

    var_7 = _id_0321::_id_429A();
    var_8 = _func_19B( var_7 );

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_8.x = var_2;
    var_8.y = var_3;
    var_8 setshader( var_0, int( 640 * var_4 ), int( 480 * var_4 ) );
    var_8.alignx = "center";
    var_8.aligny = "middle";
    var_8.sort = 1;
    var_8._id_00C6 = "center";
    var_8._id_01CA = "middle";
    var_8.alpha = var_1;
    var_8.foreground = var_6;
    return var_8;
}

_id_2789( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 1;

    if ( isdefined( var_5 ) )
        var_6 = var_5;

    var_7 = _id_0321::_id_429A();
    var_8 = _func_19B( var_7 );

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    var_8.x = var_2;
    var_8.y = var_3;
    var_8 setshader( var_0, int( 640 * var_4 ), int( 480 * var_4 ) );
    var_8.alignx = "center";
    var_8.aligny = "middle";
    var_8.sort = 1;
    var_8._id_00C6 = "fullscreen";
    var_8._id_01CA = "fullscreen";
    var_8.alpha = var_1;
    var_8.foreground = var_6;
    return var_8;
}

_id_39B1( var_0, var_1 )
{
    if ( level._id_6256 )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 0.3;

    var_2 = _id_4266( var_1 );
    var_2 fadeovertime( var_0 );
    var_2.alpha = 0;
    wait( var_0 );
}

_id_4266( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "black";

    return _id_4277( var_0 );
}

_id_39B8( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0.3;

    var_2 = _id_4266( var_1 );

    if ( var_0 > 0 )
        var_2 fadeovertime( var_0 );

    var_2.alpha = 1;
    wait( var_0 );
}

_id_925A( var_0 )
{
    var_1 = _id_4266( var_0 );
    var_1.alpha = 1;
}

_id_4277( var_0 )
{
    if ( isplayer( self ) )
        var_1 = self;
    else
        var_1 = level.player;

    if ( !isdefined( var_1._id_6CA4 ) )
        var_1._id_6CA4 = [];

    if ( !isdefined( var_1._id_6CA4[var_0] ) )
        var_1._id_6CA4[var_0] = _id_2787( var_0, 0, var_1 );

    var_1._id_6CA4[var_0].sort = 0;
    var_1._id_6CA4[var_0].foreground = 1;
    return var_1._id_6CA4[var_0];
}

_id_33CE( var_0, var_1, var_2 )
{
    var_3 = 0.1;
    var_4 = 0.2;
    level notify( "kill_duplicate_draw_use_hint_blinking" );
    level endon( "kill_duplicate_draw_use_hint_blinking" );
    level endon( "fade_out_use_hint" );
    thread _id_33CF( var_3 );

    if ( !isdefined( var_2 ) )
        var_2 = 3;

    _id_33D0( var_0, var_1 );
    level._id_A1E2 = 1;
    var_1 = level._id_A1E1["text_blinking"];

    for (;;)
    {
        if ( isdefined( level._id_A1E1["text_blinking"] ) )
            level._id_A1E1["text_blinking"].alpha = 0.95;

        var_1 fadeovertime( 0.1 );
        var_1.alpha = 0.95;
        var_1 _meth_8085( 0.05 );
        var_1.fontscale = var_2;
        wait 0.1;
        var_5 = level._id_A1E1["text_blinking"];
        var_5 fadeovertime( var_3 );
        var_5.alpha = 0.0;
        var_5 _meth_8085( var_3 );
        var_5.fontscale = 0.25;
        wait( var_4 );

        if ( !isdefined( level._id_A1E2 ) || level._id_A1E2 == 0 )
        {
            foreach ( var_7 in level._id_A1E1 )
                var_7.alpha = 0;

            return;
        }
    }
}

_id_33D0( var_0, var_1 )
{
    level._id_A1E1 = [];
    var_2 = 230;
    var_3 = 0;
    var_4 = level.player _id_27D8( "default", 2 );
    var_4.x = var_3 * -1;
    var_4.y = var_2;
    var_4._id_00C6 = "center";
    var_4.alignx = "center";
    var_4.aligny = "middle";
    var_4 settext( var_0 );
    level._id_A1E1["text_no_blink"] = var_4;
    var_3 = 30;
    var_4 = level.player _id_27D8( "default", 2 );
    var_4.x = var_3 * -1;
    var_4.y = var_2;
    var_4._id_00C6 = "center";
    var_4.alignx = "center";
    var_4.aligny = "middle";
    var_4 settext( var_1 );
    level._id_A1E1["text_blinking"] = var_4;
}

_id_33CF( var_0 )
{
    level common_scripts\utility::_id_A70A( "fade_out_use_hint", "kill_duplicate_draw_use_hint_blinking" );
    level._id_A1E2 = 0;
    var_1 = level._id_A1E1["text_blinking"];
    var_1 fadeovertime( var_0 );
    var_1.alpha = 0.0;
    var_1 _meth_8085( var_0 );
    var_1.fontscale = 0.25;

    foreach ( var_3 in level._id_A1E1 )
    {
        var_3.alpha = 0;
        var_3 _meth_8085( var_0 );
    }
}

_id_5F41( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    for ( var_12 = level._id_5F3E; isdefined( var_12 ); var_12 = var_12._id_66A1 )
    {
        if ( var_12._id_38C3 == var_0 && var_12._id_6E86 == var_1 && var_12._id_6E87[0] == var_2 )
        {
            _id_5F42( var_12, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
            return;
        }
    }

    var_13 = spawnstruct();
    var_13._id_38C3 = var_0;
    var_13._id_6E86 = var_1;
    _id_5F42( var_13, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );

    if ( !isdefined( level._id_5F3E ) )
    {
        level._id_5F3E = var_13;
        level._id_5F3F = var_13;
    }
    else
    {
        level._id_5F3F._id_66A1 = var_13;
        level._id_5F3F = var_13;
    }

    level thread _id_5F43();
}

_id_5F42( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_0._id_6E87 = [];
    var_0._id_6E87[0] = var_1;
    var_0._id_6E87[1] = var_2;
    var_0._id_6E87[2] = var_3;
    var_0._id_6E87[3] = var_4;
    var_0._id_6E87[4] = var_5;
    var_0._id_6E87[5] = var_6;
    var_0._id_6E87[6] = var_7;
    var_0._id_6E87[7] = var_8;
    var_0._id_6E87[8] = var_9;
    var_0._id_6E87[9] = var_10;
}

_id_5F43()
{
    if ( common_scripts\utility::_id_562E( level._id_5F40 ) )
        return;

    level notify( "lui_notify_event_extra_queued_thread" );
    level endon( "lui_notify_event_extra_queued_thread" );
    level._id_5F40 = 1;

    for (;;)
    {
        if ( isdefined( level._id_5F3E ) )
        {
            var_0 = level._id_5F3E;
            level._id_5F3E = level._id_5F3E._id_66A1;

            if ( level._id_5F3F == var_0 )
                level._id_5F3F = undefined;

            var_0._id_66A1 = undefined;
            _func_327( var_0._id_38C3, var_0._id_6E86, var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3], var_0._id_6E87[4], var_0._id_6E87[5], var_0._id_6E87[6], var_0._id_6E87[7], var_0._id_6E87[8], var_0._id_6E87[9] );
            waitframe();
        }

        if ( !isdefined( level._id_5F3E ) )
        {
            level._id_5F40 = undefined;
            return;
        }
    }
}
