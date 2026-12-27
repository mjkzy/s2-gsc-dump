// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

flagsobjectiveinit( var_0 )
{
    var_1 = [ 0.1, 0.5, 1.0, 2.0, 3.0, 5.0, 7.5, 10.0, 12.5, 15.0 ];
    _id_04FF::_id_6934( var_0 );
    _id_04FF::_id_6963( "pauseDuringTransitionDelay", 0 );
    _id_04FF::_id_6963( "pointTransitionDelay", 0.0, var_1 );
    _id_04FF::_id_6963( "captureTime", 10.0, var_1 );
    _id_04FF::_id_6964( "flagsCapFunc", undefined );
    _id_1D4D();
    thread flagsobjectivethink();
    level._id_695E[level._id_695E.size] = ::flagobjectiveonplayerkilled;
}

flagobjectiveonplayerkilled( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( isdefined( var_10.raisingflag ) && var_10.raisingflag )
        _id_0502::raidawardflagraiserkillevent( var_1 );
}

flagsobjectivethink()
{
    self endon( "end_think" );
    self._id_62C7 = self;
    _id_04FF::_id_6983( self._id_695A );
    self._id_292D = 0;
    self._id_2929 = 0;
    self._id_21DC = [];
    _func_032( "ui_assault_objective_update", self._id_292D );
    _func_032( "ui_assault_objective_complete", 1 );
    thread momentumwatchgameend();

    foreach ( var_1 in self._id_62CF )
    {
        if ( common_scripts\utility::_id_562E( var_1._id_5758 ) )
            self._id_21DC[self._id_21DC.size] = clamp( var_1._id_62C6 / self._id_62CF.size, 0.0, 1.0 );
    }

    wait 0.1;
    self._id_62CF[self._id_292D] thread _id_08B1();

    for (;;)
    {
        self waittill( "momentumCapture", var_3 );

        if ( var_3 == game["attackers"] )
        {
            level notify( "momentum_point_" + self._id_292D + "_attackers" );
            self._id_62CF[self._id_292D] thread _id_2A78();
            self._id_292D++;

            if ( self._id_292D >= self._id_62CF.size )
            {
                _id_04FF::_id_6935( self._id_695A );
                wait 1;
                return;
            }

            if ( self._id_62CF[self._id_292D]._id_5758 )
                self._id_2929++;

            self._id_62CF[self._id_292D] thread _id_08B1();
        }
        else if ( var_3 == game["defenders"] )
        {
            level notify( "momentum_point_" + self._id_292D + "_defenders" );

            if ( self._id_292D <= 0 )
            {

            }

            self._id_62CF[self._id_292D] thread _id_2A78();
            self._id_292D--;
            self._id_62CF[self._id_292D] thread _id_08B1();
        }
        else
        {

        }

        _func_032( "ui_assault_objective_update", self._id_292D );
    }
}

momentumwatchgameend()
{
    level waittill( "game_ended" );
    _func_032( "ui_assault_objective_complete", 0 );
}

_id_86CE( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 = 0.0;
    var_3 = 1.0;

    if ( isdefined( self._id_62C7._id_21DC[self._id_62C7._id_2929] ) )
        var_3 = self._id_62C7._id_21DC[self._id_62C7._id_2929];

    if ( self._id_62C7._id_2929 >= 1 )
        var_2 = self._id_62C7._id_21DC[self._id_62C7._id_2929 - 1];

    var_4 = clamp( self._id_62C7._id_292D / self._id_62C7._id_62CF.size, 0.0, 1.0 );
    var_5 = clamp( ( var_4 - var_2 ) / ( var_3 - var_2 ), 0.0, 1.0 );
    var_6 = int( var_5 * 10000 );
    self._id_62C7._id_62CF[self._id_62C7._id_292D]._id_695D _id_04FF::_id_860D( var_0 );

    if ( var_1 )
        self._id_62C7._id_62CF[self._id_62C7._id_292D]._id_695D _id_04FF::_id_8615( var_6, var_0, var_2, var_3 );
    else
        self._id_62C7._id_62CF[self._id_62C7._id_292D]._id_695D _id_04FF::_id_8617( "taking", var_0 );
}

_id_1D4D()
{
    self._id_62CF = [];
    var_0 = undefined;

    for ( var_0 = _id_45A7(); isdefined( var_0 ); var_0 = var_0 _id_45A7() )
    {
        var_0 thread _id_62D0( self, self._id_62CF.size );
        self._id_62CF[self._id_62CF.size] = var_0;
    }

    if ( self._id_62CF.size == 0 )
    {

    }
}

_id_45A7()
{
    if ( !isdefined( self.target ) )
        return undefined;

    var_0 = [];
    var_1 = getentarray( self.target, "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3._id_0165 ) )
            var_3._id_0165 = "trigger";

        if ( var_3._id_0165 == "trigger" )
            var_0[var_0.size] = var_3;
    }

    if ( var_0.size <= 0 )
        return undefined;

    if ( var_0.size != 1 )
        return undefined;

    return var_0[0];
}

_id_4592()
{
    var_0 = [];

    if ( isdefined( self.target ) )
    {
        var_1 = getentarray( self.target, "targetname" );

        foreach ( var_3 in var_1 )
        {
            if ( !isdefined( var_3._id_0165 ) )
                continue;

            if ( var_3._id_0165 == "visuals" )
                var_0[var_0.size] = var_3;
        }
    }

    return var_0;
}

handleflagoutline( var_0 )
{
    level endon( "game_ended" );
    self endon( "disableFlag" );
    self notify( "teamFlagOutline" );
    self endon( "teamFlagOutline" );
    var_1 = game["defenders"];
    var_2 = self.flagpole;
    var_3 = 0;
    var_4 = 1;
    var_5 = 2;

    for (;;)
    {
        if ( var_0 )
        {
            var_6 = [];
            var_7 = [];

            foreach ( var_9 in level.players )
            {
                if ( var_9.team == var_1 || var_9.team == "spectator" )
                {
                    var_7[var_7.size] = var_9;
                    continue;
                }

                var_6[var_6.size] = var_9;
            }

            if ( var_7.size > 0 )
                var_2 _meth_8429( var_7, var_4, 1 );

            if ( var_6.size > 0 )
                var_2 _meth_8429( var_6, var_5, 1 );
        }
        else if ( level.players.size > 0 )
            var_2 _meth_8429( level.players, var_3, 1 );

        level waittill( "joined_team" );
    }
}

handleflaguse()
{
    level endon( "game_ended" );
    self endon( "disableFlag" );
    var_0 = game["defenders"];
    var_1 = self._id_9D65;

    foreach ( var_3 in level.players )
    {
        if ( var_3.team == var_0 || var_3.team == "spectator" )
        {
            var_1 disableplayeruse( var_3 );
            continue;
        }

        if ( var_3.team != var_0 )
            var_1 enableplayeruse( var_3 );
    }

    for (;;)
    {
        level waittill( "joined_team", var_3 );

        if ( var_3.team == var_0 || var_3.team == "spectator" )
        {
            var_1 disableplayeruse( var_3 );
            continue;
        }

        if ( var_3.team != var_0 )
            var_1 enableplayeruse( var_3 );
    }
}

disableflaguse()
{
    level endon( "game_ended" );
    self endon( "activateFlag" );
    var_0 = self._id_9D65;

    foreach ( var_2 in level.players )
        var_0 disableplayeruse( var_2 );

    var_4 = self.flagpole;
    var_4 handleobjsheen( 0 );

    for (;;)
    {
        level waittill( "joined_team", var_2 );
        var_0 disableplayeruse( var_2 );
    }
}

_id_62D0( var_0, var_1 )
{
    _id_04FF::_id_6942( self );
    self._id_62C7 = var_0;
    self._id_62C6 = var_1;
    self._id_5758 = isdefined( self._id_8260 ) && self._id_8260 == "isCheckpoint";
    var_2 = _id_4592();

    foreach ( var_4 in var_2 )
        var_4 _id_0502::_id_7997();

    var_6 = _func_18E( self.script_exploder, "script_linkname" );
    var_7 = _func_18E( var_6.script_exploder, "script_linkname" );
    var_8 = _func_18E( var_7.script_exploder, "script_linkname" );
    var_6 _meth_805C();
    _id_04FF::_id_6983( self._id_62C7._id_695A );
    var_9 = _id_04FF::_id_45CE( self );
    var_10 = "flags_raiseTime_" + var_1;
    var_11 = _id_04D1::_id_2837( game["attackers"], self, var_2, var_9, 0, 1 );
    var_11 _id_04D1::_id_0C30( "friendly" );
    var_11 _id_04D1::_id_8740( "friendly", self._id_62C7 _id_04FF::_id_45D0( "captureTime" ) );
    var_11 _id_04D1::_id_8740( "enemy", self._id_62C7 _id_04FF::_id_45D0( "captureTime" ) );
    var_11 _id_04D1::_id_8A59( &"MP_SECURING_POSITION" );
    var_11 _id_04D1::_id_8A57( &"RAIDS_RAISE_FLAG" );
    var_11 _id_04D1::_id_8A5A( _id_0501::_id_4647( var_10 ) );
    var_11.alliedflag = var_6;
    var_11.axisflag = var_7;
    var_11.flagpole = var_8;
    var_11 thread disableflaguse();
    var_11._id_681A = 0;
    var_12 = var_11 _id_04D1::_id_454C();
    var_11.label = var_12;
    var_11 _id_04D1::_id_8A60( "friendly" );
    var_11._id_6ABC = ::_id_62CA;
    var_11._id_6AFA = ::_id_62CB;
    var_11._id_6BBF = ::_id_62CC;
    var_11._id_A23E = 21;
    var_11._id_5F95 = 1;
    var_11._id_502A = "raidZoneCaptureTwar";
    var_11._id_59DD = 1;
    var_11._id_A248 = "war_hammer_assemble_mp";
    var_11._id_113F = 0;
    var_11._id_4B25 = 0;
    var_11._id_62C7 = var_0;
    var_11._id_A22B = 1;
    var_11._id_76EB = 0;
    var_11._id_76E3 = 0;
    var_11._id_76E4 = 0;
    self._id_695D = var_11;
    var_11 thread updateflagprogress();
    _id_04FF::_id_6982( self._id_62C7._id_695A );
    self notify( "end_think" );
    self notify( "end_hud" );
    var_11 _id_04D1::_id_2F93();
    var_11 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_11 _id_04D1::_id_2D58();
}

updateflagprogress()
{
    var_0 = self.alliedflag;
    var_1 = self.axisflag;
    var_2 = var_1.origin;
    var_3 = var_0.origin;
    var_4 = self._id_A23F;
    var_5 = distance( var_2, var_3 );
    var_6 = vectornormalize( var_2 - var_3 );
    var_7 = var_4 / 2.0;
    var_8 = 1;

    for (;;)
    {
        var_9 = self._id_28D5;

        if ( var_9 < var_7 )
        {
            var_10 = var_9 / var_7;
            var_1.origin = var_2 - var_5 * var_6 * var_10;
        }
        else
        {
            if ( var_8 )
            {
                var_0 _meth_805B();
                var_1 _meth_805C();
                var_8 = 0;
            }

            var_10 = ( var_9 - var_7 ) / var_7;
            var_0.origin = var_3 + var_5 * var_6 * var_10;
        }

        waitframe();
    }
}

handleobjsheen( var_0 )
{
    if ( var_0 == 1 )
    {
        if ( isdefined( self._id_8260 ) )
            self setmodel( self._id_8260 );
    }
    else if ( var_0 == 0 )
    {
        if ( isdefined( self._id_6C4C ) )
            self setmodel( self._id_6C4C );
    }
}

_id_08B1()
{
    self._id_695D notify( "activateFlag" );
    self._id_695D thread handleflaguse();
    self._id_695D.flagpole._id_6C4C = self._id_695D.flagpole.model;
    self._id_695D.flagpole handleobjsheen( 1 );
    self._id_695D _id_04D1::_id_8A60( "any" );

    foreach ( var_1 in self._id_695D._id_A582 )
        var_1 _id_0502::_id_79C6();

    var_3 = 0.0;
    var_4 = 1.0;

    if ( isdefined( self._id_62C7._id_21DC[self._id_62C7._id_2929] ) )
        var_4 = self._id_62C7._id_21DC[self._id_62C7._id_2929];

    if ( self._id_62C7._id_2929 >= 1 )
        var_3 = self._id_62C7._id_21DC[self._id_62C7._id_2929 - 1];

    var_5 = self._id_62C7 _id_04FF::_id_45D0( "captureTime" );
    self._id_695D _id_04FF::_id_0990( self.origin, undefined, undefined, var_5 * 1000, 24, 0, 1 );
    self._id_695D._id_A6E8 = 1;
    _id_04FF::_id_79B2( self._id_695A );

    if ( self._id_62C7 _id_04FF::_id_45D0( "pauseDuringTransitionDelay" ) )
    {
        _func_032( "ui_war_pause_timer", 1 );
        maps\mp\gametypes\_gamelogic::_id_6F27();
    }

    var_6 = self._id_62C7 _id_04FF::_id_45D0( "pointTransitionDelay" );

    if ( var_6 > 0 )
        wait( var_6 );

    self._id_695D._id_A6E8 = 0;

    if ( self._id_62C7 _id_04FF::_id_45D0( "pauseDuringTransitionDelay" ) )
    {
        _func_032( "ui_war_pause_timer", 0 );
        maps\mp\gametypes\_gamelogic::_id_7DFC();
    }

    _id_04FF::_id_79B3( self._id_695A );

    if ( !self._id_695D _id_62C5() )
    {
        self._id_695D _id_04D1::_id_0C30( "any" );
        self._id_695D _id_04FF::_id_860D( 135 );
        self._id_695D _id_04FF::_id_8614( 135 );
    }
    else
    {
        self._id_695D _id_04D1::_id_0C30( "any" );
        self._id_695D _id_04FF::_id_860D( 23 );
        self._id_695D _id_04FF::_id_8614( 23 );
    }

    thread _id_62CE();
}

_id_2A78()
{
    self._id_695D notify( "disableFlag" );
    self._id_695D thread disableflaguse();

    foreach ( var_1 in self._id_695D._id_A582 )
        var_1 _id_0502::_id_7997();

    self._id_695D _id_04D1::_id_8A60( "none" );
    self._id_695D _id_04D1::_id_0C30( "none" );
    self._id_695D._id_A23F = 0;
    self._id_695D._id_76EB = 0;
    self._id_695D._id_28D5 = 0;
    self._id_695D._id_230F = "none";
    self._id_695D._id_230E = undefined;
    self._id_695D._id_5B82 = "none";
    self._id_695D _id_04FF::_id_7CCA();
    self notify( "deactivated" );
    _id_04FF::_id_79B3( self._id_695A );
}

_id_62CA( var_0 )
{
    var_0.raisingflag = 1;
    var_0 thread momentumawardraisingxpevent();
    self._id_A22B = 1;
    _id_04FF::_id_860D( 136 );
    _id_04FF::_id_8617( "taking", 136 );
    var_1 = _id_04D1::_id_45F7();
    self._id_2EE9 = 0;
    self._id_2950 = 0;

    if ( var_0.team == game["attackers"] )
        _id_04FF::_id_6981( self._id_62C7._id_695A, "progress", 0 );
    else
        _id_04FF::_id_6981( self._id_62C7._id_695A, "enemyprogress", 0 );

    level notify( "momentum_point_capture_start_attmept_vo" );
}

momentumawardraisingxpevent()
{
    self notify( "raiseXPEvent" );
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "raiseXPEvent" );
    var_0 = 0;

    while ( common_scripts\utility::_id_562E( self.raisingflag ) )
    {
        wait 0.1;
        var_0++;

        if ( var_0 >= 10 )
        {
            var_0 = 0;
            level thread maps\mp\gametypes\_rank::_id_1457( "raids_flag_raising", self );
        }
    }
}

_id_62C5()
{
    return !self._id_9D65._id_62C6 == 0 && !self._id_9D65._id_5758;
}

_id_62CC( var_0 )
{
    var_1 = gettime();
    var_2 = var_0.team;
    var_3 = _id_04D1::_id_45F7();
    self._id_1FC1 = gettime();
    self._id_4B25 = 1;
    var_4 = self._id_62C7 _id_04FF::_id_45D0( "flagsCapFunc" );

    if ( isdefined( var_4 ) )
        [[ var_4 ]]();

    self._id_9D65._id_62C7 notify( "momentumCapture", var_0.team );
}

_id_62CB( var_0, var_1, var_2 )
{
    var_1.raisingflag = undefined;
    _id_04FF::_id_860D( 135 );
    _id_04FF::_id_8614( 135 );

    if ( isplayer( var_1 ) )
    {
        var_1 _meth_82FF( "ui_capture_icon", 0 );
        var_1 _meth_82FF( "ui_capture_status_index", 0 );
    }

    if ( var_2 )
    {
        if ( var_0 == game["attackers"] )
            _id_04FF::_id_6981( self._id_62C7._id_695A, "advance", 0 );
        else
            _id_04FF::_id_6981( self._id_62C7._id_695A, "retreat", 0 );

        momentumawardflagcaptureobjectiveevent( var_1 );
    }

    if ( !_id_62C5() )
    {
        _id_04D1::_id_0C30( "any" );
        _id_04FF::_id_860D( 135 );
        _id_04FF::_id_8614( 135 );
    }
    else
    {
        _id_04D1::_id_0C30( "any" );
        _id_04FF::_id_860D( 23 );
        _id_04FF::_id_8614( 23 );
    }
}

momentumawardflagcaptureobjectiveevent( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_flag_raise", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_flag_raise", var_0 );
}

_id_62CE()
{
    self notify( "momentumOvertimeUpdate" );
    self endon( "momentumOvertimeUpdate" );
    self endon( "deactivated" );
    var_0 = 10;
    var_1 = 0;

    for (;;)
    {
        var_2 = 0;

        if ( isdefined( self._id_695D._id_54F5 ) && self._id_695D._id_54F5 )
            var_0 = 10;

        if ( var_0 > 0 )
        {
            if ( common_scripts\utility::_id_562E( level._id_99F5 ) )
                var_0 = var_0 - 0.05;

            foreach ( var_4 in level.players )
            {
                if ( var_4.team == game["attackers"] )
                {
                    if ( var_4 istouching( self ) )
                        var_2 = 1;
                }
            }
        }

        if ( var_2 != var_1 )
        {
            if ( var_2 )
                _id_04FF::_id_79B2( self._id_695A );
            else
                _id_04FF::_id_79B3( self._id_695A );

            var_1 = var_2;
        }

        waitframe();
    }
}
