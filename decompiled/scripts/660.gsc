// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_0E58( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = _id_0E5A( var_0 );

    if ( isdefined( var_1 ) )
    {
        var_1 notify( "anim_scene_play" );
        var_1 endon( "anim_scene_play" );

        if ( var_1 _id_0E5C( var_0 ) )
            return 0;

        var_1 _id_0E53( self );
        var_1._id_808D._id_7215 = 1;
        var_1._id_808D._id_931A = undefined;
        var_2 = 0;

        if ( !var_1 _id_0E59( "intro" ) )
        {
            waittillframeend;
            var_2 = var_1 _id_0E59();

            if ( !var_2 )
            {
                waittillframeend;
                var_1 _id_0E59( "outro" );
            }
        }

        if ( !var_2 )
            var_1 _id_0E5D();
        else
            var_1 _id_0E5E();

        return 1;
    }

    return 0;
}

_id_0E53( var_0 )
{
    var_1 = 0;

    if ( isdefined( self._id_8260 ) )
    {
        var_2 = strtok( self._id_8260, " \t,;" );

        foreach ( var_4 in var_2 )
        {
            if ( _func_117( var_4 ) == "arrive" )
            {
                var_1 = 1;
                break;
            }
        }
    }

    if ( var_1 && var_0 _id_0290::_id_0AA3( "arrivals" ) )
        var_0 animscripts\shg_asm\soldier\cover_arrival::_id_A642( 5 );
}

_id_0E54( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_1 = _id_0E5A( var_0, 0 );

    if ( isdefined( var_1 ) )
    {
        if ( var_1 _id_0E5C( var_0 ) )
            return;

        if ( !var_1 _id_0E59( "intro", 1 ) )
        {
            if ( !var_1 _id_0E59( undefined, 1 ) )
                var_1 _id_0E59( "outro", 1 );
        }

        var_1 _id_0E5D();
    }
}

_id_0E5C( var_0 )
{
    var_1 = self;

    if ( !isdefined( var_1._id_808D ) )
        return 0;

    if ( common_scripts\utility::_id_562E( var_1._id_808D._id_7215 ) )
    {
        if ( isdefined( var_0._id_8247 ) && var_0._id_8247 == "anim_once" )
            return 1;

        if ( isdefined( var_1._id_8247 ) && var_1._id_8247 == "anim_once" )
            return 1;
    }

    return 0;
}

_id_0E59( var_0, var_1 )
{
    self notify( "anim_scene_play_state" );
    self notify( "stop_loop" );
    self endon( "anim_scene_play_state" );
    var_2 = self;
    var_3 = 0;

    if ( isdefined( var_2._id_808D._id_931A ) && var_2._id_808D._id_931A == "react" )
        return var_3;

    if ( !isdefined( var_2._id_808D._id_4943 ) || var_2._id_808D._id_4943.size == 0 )
        return var_3;

    var_4 = var_2._id_8109;
    var_5 = var_2._id_808D._id_660A[0];

    if ( isdefined( var_0 ) )
        var_4 = var_4 + "_" + var_0;

    if ( !isdefined( level._id_80C5[var_5] ) || !isdefined( level._id_80C5[var_5][var_4] ) )
        return var_3;

    var_2._id_808D._id_931A = var_0;
    var_2 _id_0E62();

    foreach ( var_8, var_7 in var_2._id_808D._id_4943 )
    {
        var_7._id_0EC4 = var_2._id_808D._id_660A[var_8];

        if ( _func_0C1( var_7 ) )
        {
            var_7 _id_0290::_id_0ACD( "arrivals", 0 );
            var_7 _id_0290::_id_0ACD( "exits", 0 );
        }

        if ( isdefined( level._id_80C8[var_7._id_0EC4] ) )
            var_7 _meth_810F( level._id_80C8[var_7._id_0EC4] );

        if ( !common_scripts\utility::_id_562E( var_1 ) )
        {
            var_7 thread _id_0E65( var_2 );
            continue;
        }

        var_7._id_0E57 = undefined;
    }

    if ( common_scripts\utility::_id_562E( var_1 ) )
    {
        if ( var_2._id_808D._id_6986.size > 0 )
        {
            var_2 _id_0293::_id_0E04( var_2._id_808D._id_6986, var_4 );
            var_3 = 1;
        }
    }
    else
    {
        if ( var_2._id_808D._id_08ED.size > 0 )
            var_2 _id_0293::_id_0E36( var_2._id_808D._id_08ED, var_4, undefined, undefined, 1 );

        if ( _func_0C0( level._id_80C5[var_5][var_4] ) )
        {
            var_2 thread _id_0293::_id_0E1F( var_2._id_808D._id_4943, var_4 );
            var_3 = 1;
        }
        else
            var_2 _id_0293::_id_0E6E( var_2._id_808D._id_4943, var_4 );
    }

    var_2 _id_0E61();
    return var_3;
}

_id_0E65( var_0 )
{
    self notify( "anim_scene_wait_interrupt" );
    self endon( "anim_scene_wait_interrupt" );
    var_0 endon( "anim_scene_root_cleanup" );

    if ( isdefined( self.classname ) && !_func_0C1( self ) )
        childthread _id_0E64();

    var_1 = common_scripts\utility::_id_A715( "death", "stealth_alert_level_changed", "stop_loop" );

    if ( var_1 == "death" )
        var_0 _id_0E63( self );

    foreach ( var_3 in var_0._id_808D._id_4943 )
    {
        if ( !isdefined( var_3 ) )
            continue;

        if ( !_func_0C3( var_3 ) && !isdefined( var_3._id_0E57 ) )
        {
            var_0 _id_0E63( var_3 );
            var_4 = ( 0, 0, 0 );

            if ( isdefined( var_3._id_0E56 ) )
            {
                var_4 = var_3._id_0E56;
                var_3._id_0E55 = undefined;
                var_3._id_0E56 = undefined;
            }

            var_3 _meth_813C();
            var_3 _meth_83C9( var_4 * 0.1 + ( 0, 0, -0.001 ), ( 0, 0, 0 ) );
            var_3._id_0E57 = 1;
        }

        if ( var_3 != self )
            var_3 notify( "anim_scene_interrupt" );
    }

    var_0 _id_0E5F();
    var_0 _id_0E59( "react" );

    if ( !isdefined( var_0._id_808D._id_931A ) || var_0._id_808D._id_931A != "react" )
    {
        var_0 notify( "anim_scene_play" );

        foreach ( var_3 in var_0._id_808D._id_4943 )
        {
            if ( !isdefined( var_3 ) )
                continue;

            if ( var_3 != self )
                var_3 notify( "anim_scene_wait_interrupt" );

            var_3 _meth_813C();
        }
    }

    var_0 _id_0E5D();
}

_id_0E64()
{
    var_0 = 0.05;

    for (;;)
    {
        self._id_0E56 = ( 0, 0, 0 );

        if ( isdefined( self._id_0E55 ) )
        {
            var_1 = self.origin - self._id_0E55;

            if ( _func_0E5( var_1 ) > 0.00001 )
                self._id_0E56 = var_1 / var_0;
        }

        self._id_0E55 = self.origin;
        wait( var_0 );
    }
}

_id_0E60( var_0 )
{
    var_1 = undefined;

    if ( !isdefined( var_0 ) )
        return undefined;

    if ( isdefined( var_0.classname ) && _func_0C3( var_0 ) )
        return undefined;

    if ( isdefined( var_0._id_8109 ) )
        var_1 = var_0;
    else
    {
        var_2 = common_scripts\utility::_id_0F73( var_0 common_scripts\utility::_id_41ED(), var_0 common_scripts\utility::_id_41F0() );
        var_2[var_2.size] = var_0;

        foreach ( var_4 in var_2 )
        {
            if ( isdefined( var_4._id_8109 ) )
            {
                var_1 = var_4;
                break;
            }
        }
    }

    return var_1;
}

_id_0E5A( var_0, var_1 )
{
    var_2 = _id_0E60( var_0 );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_2 ) )
        return undefined;

    if ( !isdefined( var_2._id_808D ) )
        var_2._id_808D = spawnstruct();

    if ( isdefined( self.classname ) )
    {
        var_2._id_808D._id_4943 = [ self ];
        self._id_0E5A = var_2;
        var_2._id_808D._id_660A = [ "generic" ];
    }
    else
    {
        var_2._id_808D._id_4943 = [];
        var_2._id_808D._id_660A = [];
    }

    var_2._id_808D._id_491C = [];
    var_3 = common_scripts\utility::_id_0F73( var_2 common_scripts\utility::_id_41ED(), var_2 common_scripts\utility::_id_41F0() );

    foreach ( var_5 in var_3 )
    {
        if ( isdefined( var_5.classname ) && issubstr( var_5.classname, "volume" ) )
            continue;

        if ( _func_194( var_5 ) )
        {
            if ( isdefined( var_5._id_810A ) && !isdefined( var_2._id_808D._id_491C[var_5._id_810A] ) )
                var_2._id_808D._id_491C[var_5._id_810A] = var_5;

            continue;
        }

        var_2 _id_0E5B( var_5 );
    }

    if ( var_1 )
    {
        foreach ( var_9, var_8 in var_2._id_808D._id_491C )
        {
            if ( _func_194( var_8 ) )
            {
                var_5 = var_8 _id_0321::_id_8F71( 1 );
                var_2 _id_0E5B( var_5 );
            }
        }
    }

    if ( isdefined( self.classname ) && isdefined( var_2._id_810A ) )
        var_2._id_808D._id_660A[0] = var_2._id_810A;
    else if ( isdefined( var_2._id_808D._id_4943 ) && isdefined( var_2._id_808D._id_4943[0] ) && isdefined( var_2._id_808D._id_4943[0]._id_810A ) )
        var_2._id_808D._id_660A[0] = var_2._id_808D._id_4943[0]._id_810A;

    var_2._id_808D._id_491C = undefined;
    var_2 _id_0E5F();
    return var_2;
}

_id_0E62()
{
    var_0 = self;

    foreach ( var_4, var_2 in var_0._id_808D._id_4943 )
    {
        var_3 = var_0._id_808D._id_492A[var_4];

        if ( !isdefined( var_3 ) )
            continue;

        if ( !isdefined( var_2 ) )
            continue;

        if ( !isdefined( var_3._id_0EC4 ) )
            var_3._id_0EC4 = var_2._id_0EC4;

        if ( !isdefined( var_3._id_0FCC ) && _func_0C1( var_2 ) )
            var_3._id_0FCC = var_2 _id_0290::_id_0AA3( "arrivals" );

        if ( !isdefined( var_3._id_38F3 ) && _func_0C1( var_2 ) )
            var_3._id_38F3 = var_2 _id_0290::_id_0AA3( "exits" );
    }
}

_id_0E61()
{
    var_0 = self;

    if ( !isdefined( var_0._id_808D._id_492A ) )
        return;

    foreach ( var_4, var_2 in var_0._id_808D._id_4943 )
    {
        var_3 = var_0._id_808D._id_492A[var_4];

        if ( !isdefined( var_3 ) )
            continue;

        if ( !isdefined( var_2 ) )
            continue;

        if ( isdefined( var_3._id_0EC4 ) )
            var_2._id_0EC4 = var_3._id_0EC4;

        if ( isdefined( var_3._id_0FCC ) && _func_0C1( var_2 ) )
            var_2 _id_0290::_id_0ACD( "arrivals", var_3._id_0FCC );

        if ( isdefined( var_3._id_38F3 ) && _func_0C1( var_2 ) )
            var_2 _id_0290::_id_0ACD( "exits", var_3._id_38F3 );

        var_3._id_0EC4 = undefined;
        var_3._id_0FCC = undefined;
        var_3._id_38F3 = undefined;
    }
}

_id_0E5F()
{
    var_0 = self;
    var_0 _id_0E61();
    var_0._id_808D._id_492A = [];
    var_0._id_808D._id_08ED = [];
    var_0._id_808D._id_6986 = [];

    foreach ( var_2 in var_0._id_808D._id_4943 )
    {
        if ( _func_0C3( var_2 ) )
            var_0._id_808D._id_08ED[var_0._id_808D._id_08ED.size] = var_2;
        else if ( !_func_194( var_2 ) )
            var_0._id_808D._id_6986[var_0._id_808D._id_6986.size] = var_2;

        var_0._id_808D._id_492A[var_0._id_808D._id_492A.size] = spawnstruct();
    }
}

_id_0E5B( var_0 )
{
    var_1 = self;
    var_1._id_808D._id_4943[var_1._id_808D._id_4943.size] = var_0;

    if ( isdefined( var_0._id_810A ) )
        var_1._id_808D._id_660A[var_1._id_808D._id_660A.size] = var_0._id_810A;
    else
        var_1._id_808D._id_660A[var_1._id_808D._id_660A.size] = "generic";

    var_1._id_808D._id_491C[var_1._id_808D._id_660A[var_1._id_808D._id_660A.size - 1]] = var_0;
    var_0._id_0E5A = self;
}

_id_0E63( var_0 )
{
    var_1 = self;

    if ( !isdefined( var_1._id_808D._id_4943 ) )
        return;

    foreach ( var_4, var_3 in var_1._id_808D._id_4943 )
    {
        if ( var_3 == var_0 )
        {
            var_1._id_808D._id_4943 = common_scripts\utility::_id_0F9A( var_1._id_808D._id_4943, var_4 );
            var_1._id_808D._id_492A = common_scripts\utility::_id_0F9A( var_1._id_808D._id_492A, var_4 );
            var_1._id_808D._id_660A = common_scripts\utility::_id_0F9A( var_1._id_808D._id_660A, var_4 );
            var_3._id_0E5A = undefined;
            break;
        }
    }

    var_0._id_0E5A = undefined;
}

_id_0E5E()
{
    self notify( "anim_scene_root_cleanup_on_interrupt" );
    self endon( "anim_scene_root_cleanup_on_interrupt" );
    self endon( "death" );
    self waittill( "stop_loop" );
    _id_0E5D();
}

_id_0E5D()
{
    var_0 = self;

    foreach ( var_2 in var_0._id_808D._id_4943 )
    {
        if ( isdefined( var_2 ) && isdefined( var_2._id_0E5A ) )
            var_2._id_0E5A = undefined;
    }

    var_4 = var_0._id_808D._id_7215;
    var_0._id_808D = spawnstruct();
    var_0._id_808D._id_7215 = var_4;
    var_0 notify( "anim_scene_root_cleanup" );
}
