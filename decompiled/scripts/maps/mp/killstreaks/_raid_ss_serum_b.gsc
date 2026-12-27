// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_5A61["raid_ss_serum_b"] = ::truuseserumb;
    level._id_5A7D["raid_ss_serum_b"] = "raid_ss_serum_b";
    level.raidcombatbuffmovespeedscale = 1.15;
    level.raidserumbperks = [ "specialty_crouchmovement", "specialty_falldamage", "specialty_fastreload", "specialty_sprintreload", "specialty_stalker", "specialty_reducedsway", "specialty_quickswap", "specialty_sharp_focus", "specialty_fastermelee", "specialty_eagleeyes", "specialty_spygame", "specialty_quickdraw_new", "specialty_bulletaccuracy", "specialty_extendedmelee", "specialty_sprintfire", "specialty_divefire" ];
}

truuseserumb( var_0 )
{
    var_1 = truuseserumbinternal();
    return var_1;
}

truuseserumbinternal()
{
    if ( maps\mp\_utility::isreallyalive( self ) )
    {
        if ( !isdefined( self.raidserumactive ) || !self.raidserumactive )
        {
            _id_0485::_id_5E9A( "raid_ss_serum_b", self.origin );
            thread startcombatbuff();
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

startcombatbuff()
{
    thread combatbuffdeathlistener();
    self.raidpreserumperkslist = self._id_6F65;
    self.raidcombatbuff = 1;
    self.raidserumactive = 1;
    _id_0513::_id_A13B();

    foreach ( var_1 in level.raidserumbperks )
    {
        if ( !maps\mp\_utility::_hasperk( var_1 ) )
            maps\mp\_utility::giveperk( var_1 );
    }

    if ( getdvarint( "mp_raid_dlc4_test_serums", 0 ) == 1 )
    {
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 5, "purple" );
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 5 );
    }
    else
    {
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 30, "purple" );
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 30 );
    }

    self waittill( "serum_finished" );

    foreach ( var_1 in level.raidserumbperks )
    {
        if ( !maps\mp\killstreaks\_raid_ss_serum_util::serumhadperk( var_1 ) )
            maps\mp\_utility::_id_0735( var_1 );
    }

    self.raidcombatbuff = undefined;
    self.raidserumactive = undefined;
    _id_0513::_id_A13B();
}

combatbuffdeathlistener()
{
    self endon( "disconnect" );
    self endon( "serum_finished" );
    level endon( "game_ended" );
    self waittill( "death" );
    self.raidserumactive = undefined;
    self.raidcombatbuff = 0;
    _id_0513::_id_A13B();
}
