// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_533B()
{
    var_0 = _id_0502::_id_2548( "destructionObjective", ::_id_2E32 );
    var_1 = var_0 _id_0502::_id_2548( "destructionTarget", ::_id_2E34 );
    var_2 = var_1 _id_0502::_id_2548( "destructionNode" );
    var_3 = var_1 _id_0502::_id_2548( "ownedByParent", _id_0502::ces_setownedbyparent );
    var_4 = var_0 _id_0502::_id_2548( "destructionOvertimeZone", ::destructionovertimezoneinit );
}

_id_2E32( var_0 )
{
    _id_04FF::_id_6934( var_0 );
    var_0.overtimezone = undefined;
    self._id_6940 = ::destructionobjectivecenter;
    _id_04FF::_id_6965( "objectHealth", 300, [] );
    var_1 = [ 10.0, 8.0, 5.0, 2.5, 1.0 ];
    _id_04FF::_id_6961( "OvertimeDurationArray", var_1 );
    _id_04FF::_id_6983( self.targetname );
    var_0.team = game["attackers"];
    var_2 = _id_04FF::_id_27DE( "A", var_0.team, self.origin );
    var_2 _id_04D1::_id_8A60( "any" );
    var_0._id_2563 = var_2;
    var_0.totalobjects = 0;
    var_0._id_6896 = 0;
    var_0._id_294F = 0;
    var_0.damagedobjects = 0;
    _id_52FB( var_0 );
    var_0 thread _id_7F99();
    thread destructionresetprops();
}

destructionobjectivecenter()
{
    return self;
}

_id_7F99()
{
    waitframe();
    _id_04FF::_id_6983( self.targetname );
    thread runovertimezone( self.overtimezone );
    _id_04FF::_id_6982( self.targetname );
    thread _id_2E30();
}

_id_2E31( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    waitframe();
    var_1 = self._id_6896 * 1000;
    var_0._id_A23F = var_1;
    var_0 _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 0 ), var_1, 110, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, self._id_6896 );
    var_0 _id_04FF::_id_860A( 110 );
    var_2 = self._id_6896;

    for (;;)
    {
        if ( self._id_6896 != var_2 )
        {
            var_3 = ( var_2 - self._id_6896 ) * 1000;
            var_0 _id_04FF::_id_8615( var_3 );
        }

        self waittill( "prop_destroyed" );
    }
}

_id_2E30()
{
    self endon( "death" );
    level endon( "game_ended" );
    self._id_2563 _id_04FF::_id_7CCA();
    self._id_2563 _id_04D1::_id_2D58();
    self notify( "objectiveComplete" );
    destructionshutdownprops();
}

destructionaddobject( var_0 )
{
    self.totalobjects = self.totalobjects + 1;
    self._id_6896 = self._id_6896 + 1;

    if ( isdefined( level.ondestructionaddobject ) )
        self thread [[ level.ondestructionaddobject ]]( var_0 );
}

destructionobjectdestroyed( var_0 )
{
    var_1 = self._id_6896 / self.totalobjects;
    self._id_6896 = self._id_6896 - 1;
    var_2 = self._id_6896 / self.totalobjects;
    self notify( "prop_destroyed" );
    var_3 = "progress";
    var_4 = undefined;

    if ( self._id_6896 == 10 )
        var_3 = "tenleft";
    else if ( self._id_6896 == 5 )
        var_3 = "fiveleft";
    else if ( self._id_6896 == 3 )
        var_3 = "threeleft";
    else if ( self._id_6896 == 1 )
        var_3 = "oneleft";
    else if ( var_1 > 0.5 && var_2 <= 0.5 )
        var_3 = "50p";

    if ( var_3 != "progress" )
        var_4 = "force";

    _id_04FF::_id_6981( self._id_695A, var_3, 0, 1, var_4 );
}

_id_52FB( var_0 )
{
    level._effect["destructionExplode"] = loadfx( "vfx/explosion/flashbang_no_model" );
    level._effect["destructionExplode_sm"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_expl_sm" );
    level._effect["destructionExplode_med"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_expl_med" );
    level._effect["destructionExplode_lrg"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_expl_lrg" );
    level._effect["sparks_burst"] = loadfx( "vfx/explosion/sparks_burst_lrg_b" );
    level._effect["damage_fire_small"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_dmg_sm" );
    level._effect["damage_fire_medium"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_dmg_med" );
    level._effect["damage_fire_large"] = loadfx( "vfx/map/mp_raid_aachen/raid_aachen_radio_dmg_lrg" );
    level._effect["engine_fire"] = loadfx( "vfx/map/mp_raid_d_day/r_dday_equipment_damaged_state_1" );
    var_0.sfxtable = [];
    var_0.sfxtable["damage_fire_small"] = "ob2_comm_fire_sml";
    var_0.sfxtable["damage_fire_medium"] = "ob2_comm_fire_med";
    var_0.sfxtable["damage_fire_large"] = "ob2_comm_fire_lrg";
    var_0.sfxoffsets = [];
    var_0.sfxoffsets["damage_fire_small"] = ( 0, 0, 8 );
    var_0.sfxoffsets["damage_fire_medium"] = ( 0, 0, 48 );
    var_0.sfxoffsets["damage_fire_large"] = ( 0, 0, 64 );
}

destructionresetprops()
{
    level endon( "game_ended" );
    self endon( "objectiveComplete" );

    for (;;)
    {
        level waittill( "resetDestructibles" );

        foreach ( var_1 in self._id_982D["destructionTarget"] )
        {
            var_1.repairenabled = 0;

            if ( var_1._id_006A > 0 )
            {
                if ( isdefined( var_1.mycontents ) )
                {
                    var_1 _meth_80B0( var_1.mycontents );
                    var_1.mycontents = undefined;
                }

                var_1.outlinecolor = 1;
                var_1.killed = 0;
                var_1 _id_0502::_id_79C6();
                var_1 _id_2E26( undefined, undefined, 1 );
                var_1 _meth_849F( 1 );
                var_1 _meth_82C3( 1 );

                if ( isdefined( var_1._id_3F6E ) )
                    var_1._id_3F6E delete();

                var_1 notify( "reset" );
            }
        }

        self._id_6896 = self.totalobjects;
        self notify( "prop_destroyed" );
    }
}

destructionshutdownprops()
{
    var_0 = common_scripts\utility::_id_0FA0( self._id_982D["destructionTarget"] );

    foreach ( var_2 in var_0 )
    {
        if ( var_2._id_006A > 0 )
            var_2 _id_2E26( undefined, undefined, 1 );

        var_2.repairenabled = 0;
        var_2 _meth_849F( 0 );
        var_2 _meth_82C3( 0 );
        var_2 endallfx();
        killdestructibleoutlinethread( var_2 );
    }
}

runovertimemonitor()
{

}

destructionovertimezoneinit( var_0 )
{
    self.overtimezone = var_0;
}

runovertimezone( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    level endon( "game_ended" );
    var_1 = _id_04FF::_id_45CE( self );
    var_2 = game["attackers"];
    var_3 = [];
    var_4 = self._id_6896 * 1000;
    var_5 = _id_04D1::_id_2837( var_2, var_0, var_3, var_1, 0, 1 );
    var_5._id_6BBF = undefined;
    var_5 _id_04D1::_id_365D();
    var_5.snapicon = 1;
    var_5._id_681A = 1;
    var_5._id_A23F = var_4;
    var_5 _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 0 ), var_4, 110, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, self._id_6896 );
    var_5 _id_04FF::_id_860A( 110 );
    _id_04FF::_id_6942( var_5 );
    thread destructionobjectiveupdate( var_5 );
    var_5 thread destructionzoneoccupied( self );
    _id_04FF::_id_6982( self.targetname );
    _id_04F7::_id_5A4F( var_0.origin, 750.0 );
    _id_04F7::_id_2F99( var_0.origin, 750.0 );
    var_5 _id_04FF::_id_7CCA();
    var_5 _id_04D1::_id_2F93();
    var_5 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_5 _id_04D1::_id_2D58();
}

destructionobjectiveupdate( var_0 )
{
    var_1 = 5000;
    level endon( "game_ended" );
    var_2 = -1 * var_1;
    var_3 = self._id_6896;
    childthread _id_A90E( var_0 );

    for (;;)
    {
        if ( self._id_6896 != var_3 )
        {
            if ( !isdefined( level._id_0774 ) && self._id_6896 > 0 )
            {
                if ( gettime() > var_2 + var_1 )
                    _id_04F3::raidmusiconteam( "attackers", "stinger_pos", "stinger_neg" );
                else
                    _id_04F3::raidmusiconteam( "attackers", "stinger_pos", "stinger_neg" );
            }

            var_2 = gettime();
            var_4 = ( var_3 - self._id_6896 ) * 1000;
            var_0 _id_04FF::_id_8615( var_4 );
        }

        if ( self._id_6896 == 0 )
        {
            _id_04FF::_id_6935( self.targetname );
            return;
        }

        self waittill( "prop_destroyed" );
    }
}

_id_A90E( var_0 )
{
    level endon( "game_ended" );
    var_1 = 0;
    var_2 = self._id_6896;

    for (;;)
    {
        if ( isdefined( level.hostmigrationtimer ) )
            var_1 = 1;
        else if ( var_1 )
        {
            var_1 = 0;
            var_3 = ( var_2 - self._id_6896 ) * 1000;
            var_0 _id_04FF::_id_8615( var_3 );
        }

        wait 1;
    }
}

destructionzoneoccupied( var_0 )
{
    self endon( "death" );
    self._id_50A9 endon( "death" );
    var_0 endon( "objectiveComplete" );

    for (;;)
    {
        var_1 = 0;
        var_2 = self._id_9AC3[game["attackers"]];

        if ( var_2.size > 0 )
        {
            var_3 = 1;

            if ( var_3 )
                var_1 = 1;
        }

        if ( var_1 )
            var_0._id_5024 = "contested";
        else
            var_0._id_5024 = "none";

        var_7 = _id_0502::_id_4518( "destroy_objects", var_1 );
        _id_04FF::_id_860A( var_7 );
        self._id_50A9._id_00C9 = var_7;
        waitframe();
    }
}

_id_2E34( var_0 )
{
    var_0._id_65EA = self;
    fixobjectorigin( var_0 );
    var_1 = _id_04FF::_id_45D0( "objectHealth" );
    var_0.health = 999999;
    var_0.maxhealth = var_1;
    var_0._id_006A = 0;
    var_0.team = game["defenders"];
    var_0 _meth_86B7();
    var_0 _meth_80B0( 8576 );
    _id_04FF::_id_6983( var_0._id_65EA.targetname );
    waittillframeend;
    var_0 _meth_849F( 1 );
    var_0.damagecallback = ::_id_2E2C;
    var_0 _meth_82C3( 1 );
    var_0.healthmultiple = 1.0;
    var_0.canrepair = 0;
    var_0._id_29D7 = 1;
    var_0._id_29DD = [];
    var_0._id_3F7C = -1;
    var_0._id_3F6E = undefined;
    var_0.basemodel = var_0.model;
    var_0.stagemodel = var_0.basemodel;
    var_0.killed = 0;
    var_0.suppressmodelchangesound = 1;
    destructionpropapplyparamaters( var_0 );
    var_0.repairdamageto = int( max( 0, var_0.maxhealth - var_0.maxhealth * 1.0 ) );
    var_0 thread setdestructibleoutlinethread( var_0, 2 );
    var_0 initfxnodes( var_0 );
    var_0 initdamageportions();
    thread _id_2E2D( var_0 );
    destructionaddobject( var_0 );
}

fixobjectorigin( var_0 )
{
    if ( var_0.model == "ger_radio_equip_07" || var_0.model == "ger_radio_equip_05" )
        var_0.origin = var_0.origin + ( 0, 0, 1 );
}

destructionpropapplyparamaters( var_0 )
{
    var_0._id_6E56 = _id_0502::_id_4679( var_0 );
    var_1 = var_0._id_6E56;

    if ( _id_0502::_id_A273( var_1, [], [ "size", "brokenModel", "repair", "sndcluster" ] ) == 0 )
        return;

    if ( isdefined( var_1["size"] ) )
    {
        var_2 = var_1["size"];

        switch ( var_2 )
        {
            case "large":
                var_0.healthmultiple = 2.5;
                break;
            case "small":
                var_0.healthmultiple = 0.4;
                break;
            default:
                var_0.healthmultiple = 1.0;
        }

        var_0.maxhealth = int( var_0.maxhealth * var_0.healthmultiple );
        var_3 = _id_0501::_id_4647( "destroy_objectHealthPercent" );
        var_0.maxhealth = int( int( var_3 ) / 100 * var_0.maxhealth );
        var_0.repairdamageto = int( var_0.maxhealth * 1.0 );
    }
    else
        var_0._id_6E56["size"] = "not specified";

    if ( isdefined( var_1["brokenModel"] ) )
        var_0.destroyed_model = var_1["brokenModel"];

    if ( isdefined( var_1["repair"] ) && var_1["repair"] == "true" )
        thread destructsetuprepair( var_0 );
}

initfxnodes( var_0 )
{
    foreach ( var_6, var_2 in var_0._id_982D )
    {
        foreach ( var_4 in var_2 )
        {
            if ( var_4._id_0165 == "fxSource" )
                fxstructinit( var_4, var_0.stagemodel );
        }
    }
}

initdamageportions()
{
    var_0 = 0;
    var_1 = int( self.maxhealth / self._id_29D7 );

    foreach ( var_3 in self._id_29DD )
    {
        var_0 = var_0 + var_3._id_6E56["portions"];
        var_3.healththreashold = var_0 * var_1;
    }
}

_id_2E2D( var_0 )
{
    var_0 endon( "death" );
    _id_04FF::_id_6982( self.targetname );
    killdestructibleoutlinethread( var_0 );
    var_0 _meth_849F( 0 );
}

_id_2E2E()
{
    self _meth_849F( 0 );
    self _meth_82C3( 0 );

    if ( self.canrepair )
        self _meth_80B3();

    self.killed = 1;
    waitframe();
    self._id_65EA destructionobjectdestroyed( self );
    endallfx();
    self._id_3F6E = playfx( destructiongetdeathfx( self ), self.origin );
    _id_04F3::_id_79CB( "mp_war_small_explo", self.origin );
    killdestructibleoutlinethread( self );

    if ( isdefined( self.destroyed_model ) )
        setdestructionpropmodel( self.destroyed_model );
    else
    {
        self.mycontents = self _meth_80B1( self );
        self _meth_8511();
    }
}

destructiongetdeathfx( var_0 )
{
    var_1 = var_0._id_6E56["size"];

    switch ( var_1 )
    {
        case "large":
            return common_scripts\utility::_id_44F5( "destructionExplode_lrg" );
        case "small":
            return common_scripts\utility::_id_44F5( "destructionExplode_sm" );
        default:
            return common_scripts\utility::_id_44F5( "destructionExplode_med" );
    }
}

_id_2E2C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_1 ) || var_1.classname == "worldspawn" || !isplayer( var_1 ) )
        return;

    if ( isdefined( var_1.team ) )
    {
        if ( self.team == var_1.team )
            return;
    }
    else if ( isdefined( var_1._id_0117 ) && isdefined( var_1._id_0117.team ) )
    {
        if ( self.team == var_1._id_0117.team )
            return;
    }

    var_12 = "standard_nosound";

    if ( var_4 == "MOD_EXPLOSIVE" || var_4 == "MOD_GRENADE_SPLASH" || var_4 == "MOD_PROJECTILE_SPLASH" || var_4 == "MOD_PROJECTILE" )
        var_12 = "raid_buildable";

    var_13 = modifydamagefordestructibles( var_4, var_2, self, var_5 );

    if ( var_13 < 1 )
        return;

    self._id_006A = self._id_006A + var_13;
    var_14 = var_13;

    if ( isdefined( level.ondestructiondamagecallback ) )
        self._id_65EA thread [[ level.ondestructiondamagecallback ]]( self, var_13, self.maxhealth, var_6, var_0, var_1 );

    if ( self._id_006A >= self.maxhealth )
    {
        var_12 = "raid_buildable_kill";
        _id_0502::raidawarddestructionpropevent( var_1 );
        var_15 = self._id_006A - self.maxhealth;
        var_14 = var_14 - var_15;
        _id_2E2E();
    }
    else
    {
        thread setdestructibleoutlinethread( self, 1 );
        var_16 = _id_469D( self );

        if ( self._id_006A > self.repairdamageto && self.canrepair )
            destructenablerepair( self );

        if ( var_16 != self._id_3F7C )
            _id_0A15( var_16 );
    }

    var_1 _id_04C7::_id_A102( var_12 );
    self._id_65EA thread damageovertimesingleton( self._id_65EA.targetname );
}

damageovertimesingleton( var_0 )
{
    if ( !isdefined( self.extraluaovertimeframes ) )
        self.extraluaovertimeframes = 0;

    if ( self.extraluaovertimeframes > 0 )
    {
        self.extraluaovertimeframes = 3;
        return;
    }

    self.extraluaovertimeframes = 3;

    while ( self.extraluaovertimeframes > 0 )
    {
        _id_04FF::_id_6981( var_0 );
        self.extraluaovertimeframes--;
        waitframe();
    }
}

modifydamagefordestructibles( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.2;
    var_5 = 0.2;
    var_6 = 0.1;
    var_7 = 0.05;
    var_8 = 1.6;
    var_9 = 2.5;

    if ( var_0 == "MOD_RIFLE_BULLET" )
        return var_1;

    if ( maps\mp\_utility::_id_5755( var_0 ) )
        return _func_0AF( int( max( ( var_2.maxhealth - var_2._id_006A ) * var_4, var_2.maxhealth * var_5 ) * ( 1 / var_2.healthmultiple ) ), var_1 );

    if ( var_0 == "MOD_GRENADE_SPLASH" )
    {
        if ( var_1 <= 10 )
            return 0;

        return _func_0AF( int( max( ( var_2.maxhealth - var_2._id_006A ) * var_6, var_2.maxhealth * var_7 ) * ( 1 / var_2.healthmultiple ) ), var_1 );
    }

    if ( _func_17B( var_0 ) )
    {
        var_10 = _func_0AF( int( var_2.maxhealth * var_8 * ( 1 / var_2.healthmultiple ) ), var_1 );

        if ( var_0 == "MOD_PROJECTILE_SPLASH" )
            var_10 = var_10 / 2;

        return var_10;
    }

    if ( _id_0502::isshotgun( var_3 ) )
        return int( var_1 * var_9 );

    return var_1;
}

setdestructibleoutlinethread( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 notify( "killOutline" );
    var_0 _meth_83FF();
    var_0 endon( "killOutline" );

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    for (;;)
    {
        var_0 _meth_83FF();
        var_0 _meth_83FE( var_1, var_2 );
        var_0.outlinecolor = var_1;
        level waittill( "joined_team" );
    }
}

killdestructibleoutlinethread( var_0 )
{
    var_0 notify( "killOutline" );
    var_0 _meth_83FF();
}

_id_469D( var_0 )
{
    if ( var_0._id_29DD.size == 0 )
        return -1;

    var_1 = var_0._id_006A;
    var_2 = -1;

    for ( var_3 = 0; var_3 < var_0._id_29DD.size; var_3++ )
    {
        var_4 = var_0._id_29DD[var_3];

        if ( var_1 < var_4.healththreashold )
            break;

        var_2 = var_3;
    }

    return var_2;
}

_id_0A15( var_0 )
{
    if ( isdefined( self._id_29DD[self._id_3F7C] ) )
    {
        var_1 = self._id_29DD[self._id_3F7C];

        if ( var_1._id_6F75 == 0 )
            var_1 _id_36EB();
    }

    if ( var_0 >= self._id_29DD.size )
        return;

    for ( var_2 = 0; var_2 <= var_0; var_2++ )
    {
        if ( var_2 > self._id_3F7C )
            self._id_29DD[var_2] thread _id_74E0();
    }

    self._id_3F7C = var_0;
    setdestructionpropmodel( self._id_29DD[var_0].stagemodel );
}

setdestructionpropmodel( var_0 )
{
    if ( var_0 == self.stagemodel )
        return;

    self setmodel( var_0 );
    self.stagemodel = var_0;

    if ( var_0 != self.basemodel )
    {
        if ( self.suppressmodelchangesound )
            self.suppressmodelchangesound = 0;
        else
            _id_04F3::_id_79CC( "ob2_comm_damage_lrg", self );
    }
}

deleteatobjectivecomplete( var_0 )
{
    self endon( "death" );
    self endon( "reset" );
    waitframe();
    waitframe();
    _id_04FF::_id_6982( var_0 );
    self delete();
}

fxstructinit( var_0, var_1 )
{
    var_0._id_65EB = self;
    var_0._id_3F78 = 0;
    var_0._id_6F75 = 0;
    var_0.stagemodel = var_1;
    fxstructapplyparamaters( var_0 );
    initfxnodes( var_0 );
}

fxstructapplyparamaters( var_0 )
{
    var_0._id_6E56 = _id_0502::_id_4679( var_0 );

    if ( _id_0502::_id_A273( var_0._id_6E56, [], [ "effect", "portions", "persist", "model" ] ) == 0 )
        return;

    if ( !isdefined( var_0._id_6E56["effect"] ) || !isdefined( level._effect[var_0._id_6E56["effect"]] ) )
        var_0._id_6E56["effect"] = "";

    if ( isdefined( var_0._id_6E56["portions"] ) )
        var_0._id_6E56["portions"] = int( var_0._id_6E56["portions"] );
    else
        var_0._id_6E56["portions"] = 1;

    if ( isdefined( var_0._id_6E56["persist"] ) )
        var_0._id_6F75 = var_0._id_6E56["persist"] == "true";

    if ( isdefined( var_0._id_6E56["model"] ) )
        var_0.stagemodel = var_0._id_6E56["model"];

    self._id_29DD[self._id_29DD.size] = var_0;
    self._id_29D7 = self._id_29D7 + var_0._id_6E56["portions"];
    self._id_3F7D = int( self.maxhealth / self._id_29D7 );
}

_id_74E0()
{
    self._id_65EB endon( "death" );
    level endon( "game_ended" );

    if ( self._id_3F78 )
        return;

    if ( self._id_6E56["effect"] == "" )
        return;

    var_0 = spawn( "script_model", self.origin );
    var_0 setmodel( "tag_origin" );
    var_0.angles = self.angles;
    var_1 = self._id_6E56["effect"];
    self._id_3F6E = var_0;
    self._id_3F73 = common_scripts\utility::_id_44F5( var_1 );
    _func_147( self._id_3F73, self._id_3F6E, "tag_origin" );
    self._id_3F78 = 1;
    var_2 = self._id_65EB.origin;
    var_3 = self._id_65EB._id_65EA.sfxtable[var_1];
    var_4 = self._id_65EB._id_65EA.sfxoffsets[var_1];

    if ( isdefined( var_3 ) && !isdefined( self._id_65EB._id_A238 ) )
    {
        if ( _func_296( var_4 ) )
            var_2 = var_2 + var_4;

        self._id_65EB._id_A238 = _id_04F3::_id_79CB( var_3, var_2 );
    }

    if ( isdefined( self._id_6E56["duration"] ) )
    {
        wait( int( self._id_6E56["duration"] ) );
        self._id_3F6E delete();
        self._id_3F78 = 0;
    }
}

endallfx()
{
    foreach ( var_1 in self._id_29DD )
        var_1 _id_36EB();

    self._id_3F7C = -1;
    _id_04F3::_id_79D0( self._id_A238, 0.1 );
}

_id_36EB()
{
    if ( self._id_3F78 == 0 )
        return;

    _func_149( self._id_3F73, self._id_3F6E, "tag_origin" );
    self._id_3F6E delete();
    self._id_3F78 = 0;
}

destructsetuprepair( var_0 )
{
    var_0.canrepair = 1;
    var_0.killed = 0;
    var_0.repairenabled = 0;
    var_0.repairinuse = 0;
    var_0 _meth_80CD( "HINT_ACTIVATE" );
    var_0 _meth_80CE( &"RAIDS_REPAIR_HINT" );
    var_0._id_A23E = 23;
    var_0._id_5022 = "";
    level._id_79BF[level._id_79BF.size] = var_0;
}

destructenablerepair( var_0 )
{
    if ( var_0.repairenabled )
        return;

    var_0.repairenabled = 1;
    enableactivate( var_0 );
    var_0._id_65EA.damagedobjects = var_0._id_65EA.damagedobjects + 1;
    _id_0502::_id_2D53( "dropped_weapon", var_0.origin, 128 );
    var_0 maps\mp\_utility::maketeamusable( game["defenders"] );
    var_0 thread repairablethink();
}

repairablethink()
{
    self endon( "death" );
    level endon( "game_ended" );
    self endon( "repaired" );

    while ( isdefined( self ) )
    {
        self waittill( "trigger", var_0 );
        thread attempttorepairobject( var_0 );
    }
}

attempttorepairobject( var_0 )
{
    if ( var_0 _meth_83B8() )
        return;

    if ( self.repairinuse )
        return;

    lockoutactivate( self );
    var_1 = _id_A213( var_0, 800, self );
    enableactivate( self );

    if ( !var_1 )
        return;

    level thread maps\mp\_utility::teamplayercardsplash( "raids_subobjective_repaired", var_0 );
    var_0 thread maps\mp\gametypes\_hud_message::playercardsplashnotify( "raids_subobjective_repaired", var_0 );
    _id_2E26( undefined, undefined, var_1 );
    self._id_65EA.damagedobjects = self._id_65EA.damagedobjects - 1;
    self notify( "repaired", var_0 );
    _id_04FF::_id_6981( self._id_65EA._id_695A, "repair", 0, 1 );
}

_id_A213( var_0, var_1, var_2 )
{
    if ( isplayer( var_0 ) )
        var_0 _meth_8077( self );
    else
        var_0 _meth_8055( self );

    if ( var_0 getcurrentweapon() != "flamethrower_german_mp" )
        var_0 common_scripts\utility::_id_0602();
    else
        var_0 common_scripts\utility::_id_0603();

    thread _id_A215( var_0 );
    self._id_28D5 = 0;
    self._id_54F5 = 1;
    self.buttonpressed = 0;
    var_0 thread _id_6F82( self, var_1, var_2 );
    var_3 = _id_A214( var_0, var_1 );

    if ( !isdefined( self ) )
        return 0;

    self notify( "useHoldThinkLoopDone" );
    self._id_54F5 = 0;
    self._id_28D5 = 0;
    return var_3;
}

_id_A215( var_0 )
{
    common_scripts\utility::_id_A70A( "death", "repaired", "useHoldThinkLoopDone" );

    if ( isalive( var_0 ) )
    {
        if ( var_0 getcurrentweapon() != "flamethrower_german_mp" )
            var_0 common_scripts\utility::_id_0616();
        else
            var_0 common_scripts\utility::_id_0617();

        if ( var_0 _meth_806F() )
            var_0 _meth_8057();
    }
}

lockoutactivate( var_0 )
{
    var_0.repairinuse = 1;
    var_0 _meth_80CE( "" );
}

enableactivate( var_0 )
{
    var_0.repairinuse = 0;
    var_0 _meth_80CE( &"RAIDS_REPAIR_HINT" );
    var_0 _meth_80CD( "HINT_NOICON" );
}

_id_6F82( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self _meth_82FF( "ui_use_bar_text", var_2._id_A23E );
    self _meth_82FF( "ui_use_bar_start_time", int( gettime() ) );
    var_3 = -1;
    var_4 = gettime() + var_1;

    while ( maps\mp\_utility::isreallyalive( self ) && isdefined( var_0 ) && var_0._id_54F5 && !level.gameended && var_0.killed == 0 )
    {
        if ( var_3 != var_0.buttonpressed )
        {
            if ( var_0._id_28D5 > var_1 )
                var_0._id_28D5 = var_1;

            if ( var_0.buttonpressed > 0 )
            {
                var_5 = int( var_2.origin[0] );
                var_6 = int( var_2.origin[1] );
                var_7 = int( var_2.origin[2] + 25 );
                self _meth_85EF( &"carepackage_icon_world_position", 3, var_5, var_6, var_7 );
                self _meth_82FF( "ui_use_bar_end_time", int( var_4 ) );
            }

            var_3 = var_0.buttonpressed;
        }

        waitframe();
    }

    self _meth_82FF( "ui_use_bar_end_time", 0 );
}

_id_A214( var_0, var_1 )
{
    while ( !level.gameended && isdefined( self ) && maps\mp\_utility::isreallyalive( var_0 ) && var_0 _meth_8341() && self._id_28D5 < var_1 )
    {
        self._id_28D5 = self._id_28D5 + self.buttonpressed * 50;

        if ( !self.buttonpressed )
            self.buttonpressed = 1;

        if ( self.killed )
            return 0;

        if ( self._id_28D5 >= var_1 )
            return maps\mp\_utility::isreallyalive( var_0 );

        waitframe();
    }

    return 0;
}

_id_2E26( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        return;

    if ( self.killed )
        return;

    self.repairenabled = 0;
    self._id_006A = self.repairdamageto;
    self.repairdamageto = int( self.repairdamageto * 1.0 );
    endallfx();
    self.suppressmodelchangesound = 1;
    setdestructionpropmodel( self.basemodel );
    _id_04F3::_id_79CC( "ob2_comm_repaired", self );
    thread setdestructibleoutlinethread( self, 2 );
    maps\mp\_utility::_id_871D();

    if ( isdefined( level.ondestructiblerepairuse ) )
        self thread [[ level.ondestructiblerepairuse ]]( var_2 );
}
