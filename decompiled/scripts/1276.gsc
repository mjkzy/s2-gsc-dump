// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_3213( var_0 )
{
    _id_04FF::_id_6934( var_0 );
    _id_04FF::_id_6965( "objectiveScoreGoal", 24 );
    _id_04FF::_id_6965( "secondsBetweenPoints", 5 );
    _id_04FF::_id_6965( "pointsPerSiteOwned", 1 );
    _id_04FF::_id_6963( "captureTime", 3.0, [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );
    self._id_321D = [];
    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    var_2 = getentarray( self.target, "targetname" );
    self._id_321D = common_scripts\utility::_id_0F73( var_1, var_2 );

    foreach ( var_4 in self._id_321D )
        var_4 thread _id_3215( self );

    thread _id_3214();
}

_id_3214()
{
    self endon( "end_think" );
    _id_04FF::_id_6983( self._id_695A );

    foreach ( var_1 in self._id_321D )
        var_1 notify( "objStart" );

    var_3 = _id_04FF::_id_6939();
    var_3.label = &"RAIDS_RESUPPLY_BAR_FUEL_A";
    var_4 = _id_04FF::_id_6938();
    _id_04FF::_id_A177( var_3, 0.0 );
    var_5 = 0;

    for (;;)
    {
        var_6 = 0;

        foreach ( var_1 in self._id_321D )
        {
            if ( isdefined( var_1._id_695D ) && var_1._id_695D._id_6DB2 == game["attackers"] )
                var_6 = var_6 + _id_04FF::_id_45D0( "pointsPerSiteOwned" );
        }

        var_5 = var_5 + var_6;
        var_9 = clamp( var_5 / _id_04FF::_id_45D0( "objectiveScoreGoal" ), 0.0, 1.0 );
        _id_04FF::_id_A177( var_3, var_9 );
        _id_04FF::_id_A0E4( var_4, var_9 );

        if ( var_5 >= _id_04FF::_id_45D0( "objectiveScoreGoal" ) )
        {
            _id_04FF::_id_6935( self._id_695A );
            wait 1;
            var_3 maps\mp\gametypes\_hud_util::destroyelem();
            var_4 maps\mp\gametypes\_hud_util::destroyelem();
            return;
        }

        wait( _id_04FF::_id_45D0( "secondsBetweenPoints" ) );
    }
}

_id_3215( var_0 )
{
    self._id_2459 = var_0;
    _id_04FF::_id_6983( self._id_2459._id_695A );
    var_1 = _id_04FF::_id_45CE( self );
    var_2 = _id_04D1::_id_2837( game["defenders"], self, [], var_1, 0, 1 );
    var_2 _id_04D1::_id_0C30( "enemy" );
    var_2 _id_04D1::_id_8A5A( self._id_2459 _id_04FF::_id_45D0( "captureTime" ) );
    var_2 _id_04D1::_id_8A59( &"MP_SECURING_POSITION" );
    var_3 = var_2 _id_04D1::_id_454C();
    var_2.label = var_3;
    var_2._id_230F = game["defenders"];
    var_2 _id_04D1::_id_860A( "friendly", "waypoint_defend" );
    var_2 _id_04D1::_id_860E( "friendly", "waypoint_defend" );
    var_2 _id_04D1::_id_860A( "enemy", "waypoint_captureneutral" );
    var_2 _id_04D1::_id_860E( "enemy", "waypoint_captureneutral" );
    var_2 _id_04D1::_id_8A60( "any" );
    var_2._id_6BBF = ::_id_6BBF;
    var_2._id_6ABC = ::_id_6ABC;
    var_2._id_6BCB = ::_id_6BCB;
    var_2._id_6AFA = ::_id_6AFA;
    var_2._id_681A = 0;
    var_2._id_502A = "domFlag";
    var_2._id_4B25 = 0;
    var_2._id_3C66 = 1;
    self._id_695D = var_2;
    _id_04FF::_id_6982( self._id_2459._id_695A );
    self notify( "end_think" );
    self notify( "end_hud" );
    var_2 _id_04D1::_id_2F93();
    var_2 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_2 _id_04D1::_id_2D58();
}

_id_6BBF( var_0 )
{
    var_1 = gettime();
    var_2 = var_0.team;
    var_3 = _id_04D1::_id_45F7();
    self._id_1FC1 = gettime();
    self._id_4B25 = 1;

    if ( isdefined( self._id_6DA8 ) )
        self._id_6DA9 = 0;
    else
        self._id_6DA9 = 1;

    _id_04D1::_id_86EC( var_2 );
    _id_04D1::_id_860A( "enemy", "waypoint_capture" + self.label );
    _id_04D1::_id_860E( "enemy", "waypoint_capture" + self.label );
    _id_04D1::_id_860A( "friendly", "waypoint_defend" + self.label );
    _id_04D1::_id_860E( "friendly", "waypoint_defend" + self.label );
}

_id_6ABC( var_0 )
{
    var_1 = _id_04D1::_id_45F7();
    self._id_2EE9 = 0;
    self._id_2950 = 0;
}

_id_6BCB( var_0, var_1, var_2 )
{
    var_3 = _id_04D1::_id_45F7();

    if ( isdefined( self._id_915C ) )
    {
        if ( self._id_2950 != self._id_915C )
        {
            self._id_2950 = self._id_915C;

            if ( var_3 == "neutral" )
                _id_1FB9();
            else
                _id_1FC0();
        }
    }

    if ( var_1 > 0.05 && var_2 && !self._id_2EE9 )
    {
        if ( var_3 == "neutral" )
        {
            if ( var_0 == "allies" )
            {

            }
            else
            {

            }

            _id_1FB9();
        }
        else
        {
            if ( var_3 == "allies" )
            {

            }
            else
            {

            }

            _id_1FC0();
        }

        self._id_2EE9 = 1;
    }
}

_id_6AFA( var_0, var_1, var_2 )
{
    if ( isplayer( var_1 ) )
    {
        var_1 _meth_82FF( "ui_capture_icon", 0 );
        var_1 _meth_82FF( "ui_capture_status_index", 0 );
    }

    var_3 = _id_04D1::_id_45F7();

    if ( var_3 != "neutral" )
    {
        _id_04D1::_id_860A( "enemy", "waypoint_capture" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_capture" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_defend" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_defend" + self.label );
    }
    else
    {
        _id_04D1::_id_860A( "enemy", "waypoint_capture" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_capture" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_capture" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_capture" + self.label );
    }
}

_id_1FB9()
{
    if ( isdefined( self._id_915C ) && self._id_915C )
    {
        _id_04D1::_id_860A( "enemy", "waypoint_contested" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_contested" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_contested" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_contested" + self.label );
    }
    else
    {
        _id_04D1::_id_860A( "enemy", "waypoint_taking" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_taking" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_losing" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_losing" + self.label );
    }
}

_id_1FC0()
{
    if ( isdefined( self._id_915C ) && self._id_915C )
    {
        _id_04D1::_id_860A( "enemy", "waypoint_contested" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_contested" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_contested" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_contested" + self.label );
    }
    else
    {
        _id_04D1::_id_860A( "enemy", "waypoint_taking" + self.label );
        _id_04D1::_id_860E( "enemy", "waypoint_taking" + self.label );
        _id_04D1::_id_860A( "friendly", "waypoint_losing" + self.label );
        _id_04D1::_id_860E( "friendly", "waypoint_losing" + self.label );
    }
}

_id_933E( var_0, var_1, var_2 )
{
    var_3 = gettime();

    if ( gettime() < level._id_5BFF[var_1] + 5000 && ( !isdefined( var_2 ) || !var_2 ) )
        return;

    thread _id_2CDB( var_0, var_1 );
    level._id_5BFF[var_1] = gettime();
}

_id_2CDB( var_0, var_1 )
{
    level endon( "game_ended" );
    wait 0.1;
    maps\mp\_utility::waittillslowprocessallowed();
    maps\mp\_utility::leaderdialog( var_0, var_1 );
}
