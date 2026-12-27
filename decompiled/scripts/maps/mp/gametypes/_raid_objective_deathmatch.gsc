// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

initraiddeathmatchobjectives()
{
    var_0 = _id_0502::_id_2548( "deathmatchObjective", ::deathmatchobjectiveinit );
    var_1 = _id_0502::_id_2548( "deathmatchSubObjective", ::deathmatchsubobjectiveinit );
}

deathmatchobjectiveinit( var_0 )
{
    var_1 = 2;
    _id_04FF::_id_6934( var_0 );
    var_2 = common_scripts\utility::_id_46B7( var_0.script_exploder, "script_linkname" );

    foreach ( var_4 in var_2 )
    {
        if ( var_4._id_82B2 == "attackers" )
        {
            self.attackerobj = var_4;
            continue;
        }

        if ( var_4._id_82B2 == "defenders" )
        {
            self.defenderobj = var_4;
            continue;
        }
    }

    _id_04FF::_id_6983( self.targetname );
    var_0.team = var_0._id_82B2;
    var_0._id_6BB6 = ::deathmatchobjectiveontimelimit;
    var_0 thread rundeathmatchobjective();
}

deathmatchobjectiveontimelimit()
{
    var_0 = self.attackerobj.currentscore == self.defenderobj.currentscore;
    var_1 = level.teamcount[game["attackers"]] > 0;
    var_2 = level.teamcount[game["defenders"]] > 0;

    if ( var_0 && ( !var_1 || !var_2 ) )
    {
        var_3 = 0;

        if ( var_1 )
            var_3 = self._id_82B2 == "attackers";
        else if ( var_2 )
            var_3 = self._id_82B2 == "defenders";
        else
        {

        }

        self notify( "deathmatch_complete", var_3 );
    }
    else
        deathmatchawardwinfromscore();
}

deathmatchawardwinfromscore()
{
    var_0 = undefined;

    if ( self.attackerobj.currentscore < self.defenderobj.currentscore )
        var_0 = self._id_82B2 == "attackers";
    else
        var_0 = self._id_82B2 == "defenders";

    self notify( "deathmatch_complete", var_0 );
}

deathmatchmonitorobjectivecomplete()
{
    level endon( "game_ended" );
    self endon( "deathmatch_complete" );
    _id_04FF::_id_6982( self.targetname );
    deathmatchawardwinfromscore();
}

deathmatchmonitorscorelimit( var_0 )
{
    level endon( "game_ended" );
    self endon( "deathmatch_complete" );
    var_0 waittill( "deathmatch_score_limit_reached" );
    var_1 = var_0._id_82B2 == self._id_82B2;
    self notify( "deathmatch_complete", var_1 );
}

rundeathmatchobjective()
{
    _id_04FF::_id_6972( self.attackerobj.targetname );
    _id_04FF::_id_6972( self.defenderobj.targetname );
    thread deathmatchovertimeupdate( self );
    thread deathmatchmonitorobjectivecomplete();
    thread deathmatchmonitorscorelimit( self.attackerobj );
    thread deathmatchmonitorscorelimit( self.defenderobj );
    var_0 = undefined;
    self waittill( "deathmatch_complete", var_0 );
    self.objectivesuccess = var_0;
    waitframe();

    if ( !var_0 )
        _id_0502::raidobjectivefailure( 1 );
    else
    {
        if ( !_id_04FF::_id_5761( self.targetname ) )
            _id_04FF::_id_6935( self.targetname );

        waitframe();

        if ( !_id_04FF::_id_5761( self.attackerobj.targetname ) )
            _id_04FF::_id_6935( self.attackerobj.targetname );

        if ( !_id_04FF::_id_5761( self.defenderobj.targetname ) )
            _id_04FF::_id_6935( self.defenderobj.targetname );
    }
}

deathmatchobjectupdatescore( var_0, var_1 )
{
    if ( var_0 == "attackers" )
        self.attackerobj deathmatchsubobjectiveupdatescore( var_1 );
    else if ( var_0 == "defenders" )
        self.defenderobj deathmatchsubobjectiveupdatescore( var_1 );
    else
    {

    }
}

deathmatchovertimeupdate( var_0 )
{
    level endon( "game_ended" );
    self endon( "deathmatch_complete" );

    for (;;)
    {
        var_1 = self.attackerobj.currentscore == self.defenderobj.currentscore;
        var_2 = level.teamcount[game["attackers"]] > 0;
        var_3 = level.teamcount[game["defenders"]] > 0;
        var_4 = _id_04FF::_id_79B8() / 1000 < 120;

        if ( var_1 && var_2 && var_3 && var_4 )
            _id_04FF::_id_6981( var_0.targetname );

        waitframe();
    }
}

deathmatchsubobjectiveinit( var_0 )
{
    _id_04FF::_id_6934( var_0 );
    var_0.scoretowin = _id_0501::_id_4648( "deathmatch_scoreLimit" );
    var_0.currentscore = var_0.scoretowin;
    _id_04FF::_id_6983( self.targetname );
    var_0.team = game[var_0._id_82B2];
    self._id_651B = 1;
    var_1 = _id_04FF::_id_27DE( var_0._id_81E8, var_0._id_82B2, self.origin );
    var_1 _id_04D1::_id_8A60( "none" );
    var_0._id_2563 = var_1;
    var_0 thread rundeathmatchsubobjective();
}

rundeathmatchsubobjective()
{
    thread deathmatchsubobjectiveimagetimer( self._id_2563 );
    _id_04FF::_id_6982( self.targetname );
    deathmatchsubobjectivecleanup();

    if ( self.currentscore <= 0 )
        self notify( "deathmatch_score_limit_reached" );
}

deathmatchsubobjectiveimagetimer( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    waitframe();
    var_1 = self.scoretowin * 1000;
    var_0._id_A23F = var_1;
    var_2 = _id_0502::_id_4518( "deathmatch", self._id_81E1 );
    var_0 _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 0 ), var_1, var_2, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, self.scoretowin );
    var_0 _id_04FF::_id_860A( var_2 );

    for (;;)
    {
        if ( self.currentscore != self.scoretowin )
        {
            var_3 = ( self.scoretowin - self.currentscore ) * 1000;
            var_0 _id_04FF::_id_8615( var_3 );
        }

        self waittill( "deathmatch_team_score" );
    }
}

deathmatchsubobjectivecleanup()
{
    self._id_2563 _id_04FF::_id_7CCA();
}

deathmatchsubobjectiveupdatescore( var_0 )
{
    self.currentscore = self.currentscore + var_0;
    self notify( "deathmatch_team_score" );

    if ( self.currentscore == 0 )
        _id_04FF::_id_6935( self.targetname );
}
