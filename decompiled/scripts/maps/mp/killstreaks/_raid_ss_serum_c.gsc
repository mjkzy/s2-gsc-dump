// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_5A61["raid_ss_serum_c"] = ::truuseserumc;
    level._id_5A7D["raid_ss_serum_c"] = "raid_ss_serum_c";
    level._id_5A7D["war_sword_mp"] = "raid_ss_serum_c";
    level.raidmaniacmovespeedscale = 1.15;
}

truuseserumc( var_0 )
{
    var_1 = truuseserumcinternal();
    return var_1;
}

truuseserumcinternal()
{
    if ( maps\mp\_utility::isreallyalive( self ) )
    {
        if ( !isdefined( self.raidserumactive ) || !self.raidserumactive )
        {
            _id_0485::_id_5E9A( "raid_ss_serum_c", self.origin );
            thread startmaniac();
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

startmaniac()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    waitframe();
    thread maniacdeathlistener();
    self.raidserumactive = 1;
    self.raidmaniac = 1;
    _id_0513::_id_A13B();
    self.health = 100;
    thread maniacoverlay();
    thread maniacweapon();

    if ( getdvarint( "mp_raid_dlc4_test_serums", 0 ) == 1 )
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 5 );
    else
        thread maps\mp\killstreaks\_raid_ss_serum_util::serumtimerupdate( 30 );

    self waittill( "serum_finished" );
    onmaniacend();
    self notify( "stop_maniac" );
    _id_0513::_id_A13B();
}

maniacweapon()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "altered_state_start" );
    var_0 = self _meth_8317();
    var_1 = self _meth_8319( "war_sword_mp" );

    if ( !var_1 )
        maps\mp\_utility::_giveweapon( "war_sword_mp" );

    self switchtoweapon( "war_sword_mp" );
    common_scripts\utility::_id_0603();
    common_scripts\utility::_disableoffhandweapons();
    self waittill( "altered_state_end" );
    common_scripts\utility::_id_0614();
    common_scripts\utility::_id_0617();
    self switchtoweapon( var_0 );
    self waittill( "weapon_switch_started" );

    if ( !var_1 )
        self takeweapon( "war_sword_mp" );
}

maniacoverlay()
{
    self endon( "stop_maniac" );

    if ( getdvarint( "mp_raid_dlc4_test_serums", 0 ) == 1 )
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 5, "blue" );
    else
        thread maps\mp\killstreaks\_raid_ss_serum_util::altered_state_apply( 0, 30, "blue" );

    self waittill( "death" );
    self notify( "force_stop_serum" );
    onmaniacend();
}

onmaniacend()
{
    self.raidmaniac = undefined;
    self.raidserumactive = undefined;
    self _meth_82FF( "serum_active_percent", 0 );
}

maniacdeathlistener()
{
    self endon( "disconnect" );
    self endon( "serum_finished" );
    level endon( "game_ended" );
    self waittill( "death" );
    onmaniacend();
    _id_0513::_id_A13B();
}
