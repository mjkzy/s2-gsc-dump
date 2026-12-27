// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_48EE( var_0 )
{
    self endon( "death" );
    self notify( "end_mg_behavior" );
    self endon( "end_mg_behavior" );
    self._id_1F14 = 1;
    self._id_A7F3 = 0;

    if ( !_id_02D7::_id_A1F4( var_0 ) )
    {
        self notify( "continue_cover_script" );
        return;
    }

    self._id_5B22 = undefined;
    thread _id_7B30();
    var_1 = anglestoforward( var_0.angles );
    var_2 = spawn( "script_origin", ( 0, 0, 0 ) );
    thread _id_9806( var_2 );
    var_2.origin = var_0.origin + var_1 * 500;

    if ( isdefined( self._id_5B22 ) )
        var_2.origin = self._id_5B22;

    var_0 _meth_80FD( var_2 );
    var_3 = undefined;

    for (;;)
    {
        if ( !isalive( self._id_28F4 ) )
        {
            _id_93CA();
            self waittill( "new_enemy" );
        }

        _id_920A();
        _id_8B13( var_2 );

        if ( !isalive( self._id_28F4 ) )
            continue;

        if ( self _meth_81B9( self._id_28F4 ) )
            continue;

        self waittill( "saw_enemy" );
    }
}

_id_9806( var_0 )
{
    common_scripts\utility::_id_A732( "death", "end_mg_behavior" );
    var_0 delete();
}

_id_8B13( var_0 )
{
    self endon( "death" );
    self endon( "new_enemy" );
    self._id_28F4 endon( "death" );
    var_1 = self._id_28F4;

    while ( self _meth_81B9( var_1 ) )
    {
        var_2 = vectortoangles( var_1 geteye() - var_0.origin );
        var_2 = anglestoforward( var_2 );
        var_0 _meth_82B1( var_0.origin + var_2 * 12, 0.1 );
        wait 0.1;
    }

    if ( isplayer( var_1 ) )
    {
        self endon( "saw_enemy" );
        var_3 = var_1 geteye();
        var_2 = vectortoangles( var_3 - var_0.origin );
        var_2 = anglestoforward( var_2 );
        var_4 = 150;
        var_5 = distance( var_0.origin, self._id_5B22 ) / var_4;

        if ( var_5 > 0 )
        {
            var_0 _meth_82B1( self._id_5B22, var_5 );
            wait( var_5 );
        }

        var_6 = var_0.origin + var_2 * 180;
        var_7 = _id_4362( self geteye(), var_0.origin, var_6 );

        if ( !isdefined( var_7 ) )
            var_7 = var_0.origin;

        var_0 _meth_82B1( var_0.origin + var_2 * 80 + ( 0, 0, _func_0A5( 15, 50 ) * -1 ), 3, 1, 1 );
        wait 3.5;
        var_0 _meth_82B1( var_7 + var_2 * -20, 3, 1, 1 );
    }

    wait( _func_0A5( 2.5, 4 ) );
    _id_93CA();
}

_id_848E( var_0 )
{
    if ( var_0 )
    {
        self._id_1F14 = 1;

        if ( self._id_A7F3 )
            self._id_9EDD notify( "startfiring" );
    }
    else
    {
        self._id_1F14 = 0;
        self._id_9EDD notify( "stopfiring" );
    }
}

_id_93CA()
{
    self._id_A7F3 = 0;
    self._id_9EDD notify( "stopfiring" );
}

_id_920A()
{
    self._id_A7F3 = 1;

    if ( self._id_1F14 )
        self._id_9EDD notify( "startfiring" );
}

_id_27AA()
{
    if ( isdefined( level._id_6131 ) )
    {
        level._id_6131[level._id_6131.size] = self;
        return;
    }

    level._id_6131 = [];
    level._id_6131[level._id_6131.size] = self;
    waittillframeend;
    var_0 = spawnstruct();
    common_scripts\utility::_id_0FB2( level._id_6131, ::_id_6130, var_0 );
    var_1 = level._id_6131;
    level._id_6131 = undefined;
    var_0 waittill( "gunner_died" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( !isalive( var_1[var_2] ) )
            continue;

        var_1[var_2] notify( "stop_using_built_in_burst_fire" );
        var_1[var_2] thread _id_8F0C();
    }
}

_id_6130( var_0 )
{
    self waittill( "death" );
    var_0 notify( "gunner_died" );
}

_id_615B( var_0 )
{
    wait 1;
    level notify( "new_mg_firing_team" + var_0[0]._id_0165 );
    level endon( "new_mg_firing_team" + var_0[0]._id_0165 );

    for (;;)
    {
        _id_34C2( var_0 );
        _id_8F0D( var_0 );
    }
}

_id_8F0D( var_0 )
{
    var_1 = undefined;

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( !isalive( var_0[var_2] ) )
            continue;

        var_1 = var_0[var_2];
        break;
    }

    if ( !isdefined( var_1 ) )
        return;
}

_id_8F0C()
{
    self endon( "death" );

    for (;;)
    {
        self._id_9EDD _meth_80D5();
        wait( _func_0A5( 0.3, 0.7 ) );
        self._id_9EDD _meth_80D6();
        wait( _func_0A5( 0.1, 1.1 ) );
    }
}

_id_34C2( var_0 )
{
    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] endon( "death" );

    var_2 = 0;
    var_3 = 1;

    for (;;)
    {
        if ( isalive( var_0[var_2] ) )
            var_0[var_2] _id_848E( 1 );

        if ( isalive( var_0[var_3] ) )
            var_0[var_3] _id_848E( 0 );

        var_4 = var_2;
        var_2 = var_3;
        var_3 = var_4;
        wait( _func_0A5( 2.3, 3.5 ) );
    }
}

_id_9122( var_0, var_1 )
{
    _id_920A();
    self endon( "death" );
    self endon( "new_enemy" );
    var_1 endon( "death" );

    while ( self _meth_81B9( var_1 ) )
    {
        var_2 = vectortoangles( var_1 geteye() - var_0.origin );
        var_2 = anglestoforward( var_2 );
        var_0 _meth_82B1( var_0.origin + var_2 * 10, 0.2 );
        wait 0.2;
    }

    var_2 = vectortoangles( var_1 geteye() - var_0.origin );
    var_2 = anglestoforward( var_2 );
    var_3 = 150;
    var_4 = distance( var_0.origin, self._id_5B22 ) / var_3;
    var_0 _meth_82B1( self._id_5B22, var_4 );
    wait( var_4 );
    var_5 = var_0.origin;
    var_0 _meth_82B1( var_0.origin + var_2 * 80 + ( 0, 0, -25 ), 3, 1, 1 );
    wait 3.5;
    var_0 _meth_82B1( var_5 + var_2 * -20, 3, 1, 1 );
    wait 1;
    _id_93CA();
}

_id_4362( var_0, var_1, var_2 )
{
    var_3 = distance( var_1, var_2 ) * 0.05;

    if ( var_3 < 5 )
        var_3 = 5;

    if ( var_3 > 20 )
        var_3 = 20;

    var_4 = var_2 - var_1;
    var_4 = ( var_4[0] / var_3, var_4[1] / var_3, var_4[2] / var_3 );
    var_5 = ( 0, 0, 0 );
    var_6 = undefined;

    for ( var_7 = 0; var_7 < var_3 + 2; var_7++ )
    {
        var_8 = bullettrace( var_0, var_1 + var_5, 0, undefined );

        if ( var_8["fraction"] < 1 )
        {
            var_6 = var_8["position"];
            break;
        }

        var_5 = var_5 + var_4;
    }

    return var_6;
}

_id_7B30()
{
    self endon( "death" );
    self endon( "end_mg_behavior" );
    self._id_28F4 = undefined;

    for (;;)
    {
        _id_7B31();
        waitframe();
    }
}

_id_7B31()
{
    if ( !isalive( self._id_0088 ) )
        return;

    if ( !self _meth_81B9( self._id_0088 ) )
        return;

    self._id_5B22 = self._id_0088 geteye();
    self notify( "saw_enemy" );

    if ( !isalive( self._id_28F4 ) || self._id_28F4 != self._id_0088 )
    {
        self._id_28F4 = self._id_0088;
        self notify( "new_enemy" );
    }
}
