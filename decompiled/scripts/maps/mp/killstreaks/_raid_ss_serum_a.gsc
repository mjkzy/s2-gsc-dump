// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_5A61["raid_ss_serum_a"] = ::truuseseruma;
    level._id_5A7D["raid_ss_serum_a"] = "raid_ss_serum_a";
}

truuseseruma( var_0 )
{
    var_1 = truuseserumainternal();
    return var_1;
}

truuseserumainternal()
{
    if ( maps\mp\_utility::isreallyalive( self ) )
    {
        if ( !isdefined( self.raidserumactive ) || !self.raidserumactive )
        {
            _id_0485::_id_5E9A( "raid_ss_serum_a", self.origin );
            thread startawareness();
            _id_0378::_id_8D74( "aud_serum_syringe_foley" );
            _id_0378::_id_8D74( "aud_serum_buff_start" );
            return 1;
        }
        else
        {
            self iprintlnbold( &"KILLSTREAKS_DLC4_ONE_SERUM_AT_A_TIME" );
            return 0;
        }
    }
    else
        return 0;
}

startawareness()
{
    thread awarenessdeathlistener();
    self.raidserumactive = 1;
    self.raidpreserumperkslist = self._id_6F65;

    if ( !maps\mp\_utility::_hasperk( "specialty_perception" ) )
        maps\mp\_utility::giveperk( "specialty_perception" );

    if ( getdvarint( "mp_raid_dlc4_test_serums", 0 ) == 1 )
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 5, "green" );
    else
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 30, "green" );

    thread highlightenemyplayers();
}

highlightenemyplayers()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    thread stopserumtimer();
    self.awarenessserumactive = 1;

    foreach ( var_1 in level.players )
    {
        if ( var_1.team != self.team )
            thread awarenessserumhighlightplayer( var_1 );
    }
}

awarenessserumhighlightplayer( var_0 )
{
    var_0 endon( "disconnect" );

    while ( self.awarenessserumactive )
    {
        if ( isdefined( var_0._id_6DEC ) && var_0._id_6DEC )
        {
            while ( self.awarenessserumactive && var_0._id_6DEC )
                waitframe();
        }

        var_0 _meth_8427( self, 1, 0 );

        while ( self.awarenessserumactive && ( !isdefined( var_0._id_6DEC ) || !var_0._id_6DEC ) )
            waitframe();
    }

    var_0 _meth_8428( self );
}

stopserumtimer()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( getdvarint( "mp_raid_dlc4_test_serums", 0 ) == 1 )
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 5 );
    else
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 30 );

    self waittill( "serum_finished" );

    if ( !maps\mp\killstreaks\_raid_ss_serum_util::serumhadperk( "specialty_perception" ) )
        maps\mp\_utility::_id_0735( "specialty_perception" );

    self.raidserumactive = undefined;
    self.awarenessserumactive = 0;
}

awarenessdeathlistener()
{
    self endon( "disconnect" );
    self endon( "serum_finished" );
    level endon( "game_ended" );
    self waittill( "death" );
    self.raidserumactive = undefined;
    self.awarenessserumactive = 0;
}
