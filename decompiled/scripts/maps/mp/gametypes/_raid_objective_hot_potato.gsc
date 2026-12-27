// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

hotpotatoobjectiveinit( var_0 )
{
    if ( !_id_04FF::_id_694B() )
    {
        level._effect["hill_thermite_grenade_exp"] = loadfx( "vfx/map/hill/hill_thermite_grenade_exp" );
        level._effect["hill_thermite_grenade_burn"] = loadfx( "vfx/map/hill/hill_thermite_grenade_burn" );
        level._effect["hill_thermite_grenade_ignite"] = loadfx( "vfx/map/hill/hill_thermite_grenade_ignite" );
    }

    _id_04FF::_id_6934( self );
    self._id_6940 = ::hotpotatoobjectivecenter;
    var_1 = [ 0.1, 0.3, 0.5, 1.0, 2.0, 3.0, 5.0, 7.5, 10.0, 12.5, 15.0, 20, 25, 60 ];
    _id_04FF::_id_6965( "objectiveScoreGoal", 10 );
    _id_04FF::_id_6965( "objectiveCaptureScore", 2 );
    _id_04FF::_id_6965( "objectiveCatchScore", 1 );
    _id_04FF::_id_6963( "bombPickupTime", 0.25 );
    _id_04FF::_id_6966( "bombGrenadeWeapon", "raid_hot_potato_mp" );
    _id_04FF::_id_6963( "bombThrowForce", 42000.0 );
    _id_04FF::_id_6963( "bombThrowMovementForce", 6000.0 );
    var_2 = [ 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17 ];
    _id_04FF::_id_6965( "useSourceTextIndex", 14, var_2 );
    _id_04FF::_id_6965( "useDestTextIndex", 15, var_2 );
    level._id_695E[level._id_695E.size] = ::hotpotatoobjectiveonplayerkilled;
    self.potatocatchpoints = [];
    self.potatodeliverypoints = [];
    self.potatopickuppoints = [];
    self.objectivehelth = 0;
    thread hotpotatoobjectivethink();
    thread hotpotatoobjectiveupdate();
    var_3 = _id_04FF::_id_45D0( "bombGrenadeWeapon" );
    _id_0502::_id_791A( var_3 );
    _id_0505::_id_09AE( var_3 );
}

hotpotatoobjectivethink()
{
    _id_04FF::_id_6983( self._id_695A );
    self.objectivehelth = 0;
    thread onhotpotatoobjectivecompleted();

    for (;;)
    {
        self waittill( "objectiveHit" );
        var_0 = self.objectivehelth / _id_04FF::_id_45D0( "objectiveScoreGoal" );
        self.potatocatchpoints[0] _id_04FF::_id_8615( 10000 - 10000 * var_0 );

        if ( self.objectivehelth >= _id_04FF::_id_45D0( "objectiveScoreGoal" ) )
        {
            _id_04FF::_id_6935( self._id_695A );
            return;
        }
    }
}

hotpotatoobjectiveupdate()
{
    level endon( "game_ended" );
    level endon( _id_04FF::_id_6937( self._id_695A ) );

    for (;;)
    {
        _id_04FF::_id_6981( self._id_695A );
        waitframe();
    }
}

onhotpotatoobjectivecompleted()
{
    _id_04FF::_id_6982( self._id_695A );
    level._id_695E = common_scripts\utility::_id_0F93( level._id_695E, ::onhotpotatoobjectivecompleted );

    foreach ( var_1 in level.players )
        var_1 takehotpotato( self._id_79AD );

    foreach ( var_4 in self.potatocatchpoints )
        var_4 common_scripts\utility::_id_9D9F();

    foreach ( var_4 in self.potatodeliverypoints )
        var_4 common_scripts\utility::_id_9D9F();

    foreach ( var_4 in self.potatopickuppoints )
        var_4 common_scripts\utility::_id_9D9F();
}

hotpotatodelivertrigger( var_0 )
{
    _id_04FF::_id_6983( self._id_695A );
    self.potatodeliverypoints[self.potatodeliverypoints.size] = var_0;
    var_1 = _id_04FF::_id_45CE( var_0 );
    var_2 = [];
    var_3 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, 0, 1 );
    _id_04FF::_id_6942( var_3 );
    var_0._id_A223 = var_3;
    var_3 _id_04D1::_id_0C30( "friendly" );
    var_3 _id_04D1::_id_8A60( "none" );
    var_3 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_DEST" );
    var_3 _id_04D1::_id_8A5A( _id_04FF::_id_45D0( "bombPickupTime" ) );
    var_3._id_6BBF = ::onhotpotatodelivered;
    var_3._id_1F84 = ::canusepotatodelivertrigger;
    var_3._id_A23E = 8;
    var_3 _id_04D1::_id_6B52( 1 );
    _id_04FF::_id_6982( self._id_695A );
    var_3 _id_04FF::_id_7CCA();
    var_3 _id_04D1::_id_2F93();
    var_3 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_3 _id_04D1::_id_2D58();
    var_0 delete();
}

canusepotatodelivertrigger( var_0 )
{
    return common_scripts\utility::_id_562E( var_0.hotpotato );
}

onhotpotatodelivered( var_0 )
{
    self._id_79AD.objectivehelth = clamp( self._id_79AD.objectivehelth + self._id_79AD _id_04FF::_id_45D0( "objectiveCaptureScore" ), 0, self._id_79AD _id_04FF::_id_45D0( "objectiveScoreGoal" ) );
    self._id_79AD notify( "objectiveHit" );
    var_0 takehotpotato( self._id_79AD );
    var_1 = var_0.pers["team"];
    var_2 = maps\mp\_utility::getotherteam( var_1 );

    if ( self._id_79AD.objectivehelth < self._id_79AD _id_04FF::_id_45D0( "objectiveScoreGoal" ) )
    {
        maps\mp\_utility::playsoundonplayers( "mp_war_stinger_pos", var_1 );
        maps\mp\_utility::playsoundonplayers( "mp_war_stinger_neg", var_2 );
    }
}

hotpotatocatchtrigger( var_0 )
{
    _id_04FF::_id_6983( self._id_695A );
    self.potatocatchpoints[self.potatocatchpoints.size] = var_0;
    var_1 = _id_04FF::_id_45D0( "objectiveScoreGoal" );
    var_0._id_A23F = 10000;
    var_0 _id_04FF::_id_0990( var_0.origin, undefined, undefined, 10000, 4, 0, 1, 0, 1 );
    var_0 _id_04FF::_id_8615( 10000 );
    _id_04FF::_id_6982( self._id_695A );
    var_0 common_scripts\utility::_id_9D9F();
}

hotpotatoobjectiveimagetimer( var_0 )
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

hotpotatopickupzonetrigger( var_0 )
{
    var_0 common_scripts\utility::_id_9D9F();
    _id_04FF::_id_6983( self._id_695A );
    var_0 common_scripts\utility::_id_9DA3();
    self.potatopickuppoints[self.potatopickuppoints.size] = var_0;
    var_1 = _id_04FF::_id_45CE( var_0 );
    var_2 = [];
    var_3 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, 0, 1 );
    _id_04FF::_id_6942( var_3 );
    var_0._id_A223 = var_3;
    var_3 _id_04D1::_id_8A60( "friendly" );
    var_3 _id_04D1::_id_0C30( "friendly" );
    var_3 _id_04D1::_id_8A57( &"RAIDS_USE_PLACE_EXPLOSIVE" );
    var_3 _id_04D1::_id_8A59( &"RAIDS_USING_PLACE_EXPLOSIVE" );
    var_3 _id_04D1::_id_8A5A( _id_04FF::_id_45D0( "bombPickupTime" ) );
    var_3._id_1F84 = ::canusepotatopickuptrigger;
    var_3._id_6BBF = ::onpotatopickupzoneuse;
    var_3._id_A414 = 1;
    var_3._id_A23E = 9;
    var_4 = _id_0502::_id_4518( "grab_defend", var_0._id_81E1 );
    var_3 thread _id_04FF::_id_0990( var_0.origin, undefined, var_1, _id_04FF::_id_45D0( "bombPickupTime" ) * 1000, var_4, 0, 1 );
    var_3 _id_04FF::_id_860A( var_4, var_0._id_81E1 );
    _id_04FF::_id_6982( self._id_695A );
    var_3 common_scripts\utility::_id_9D9F();
    waittillframeend;
    var_0 delete();
}

canusepotatopickuptrigger( var_0 )
{
    return !common_scripts\utility::_id_562E( var_0.hotpotato );
}

onpotatopickupzoneuse( var_0 )
{
    var_0 givehotpotato( self._id_79AD );
}

givehotpotato( var_0 )
{
    var_1 = self;

    if ( !( var_1.team == game["defenders"] ) && !common_scripts\utility::_id_562E( var_1.hotpotato ) )
    {
        var_1.hotpotato = 1;
        var_2 = var_0 _id_04FF::_id_45D0( "bombGrenadeWeapon" );
        var_1.potatoicon = var_1 maps\mp\gametypes\_hud_util::createicon( "icon_raid_objective_resupply_carry", 50, 50 );
        var_1.potatoicon maps\mp\gametypes\_hud_util::setpoint( "BOTTOM RIGHT", "BOTTOM RIGHT", 0, -90 );
        maps\mp\_utility::_giveweapon( var_2 );
        maps\mp\_utility::_setactionslot( 4, "weapon", var_2 );
        var_1 thread manualthrowthink_potato( var_0 );

        foreach ( var_4 in var_0.potatopickuppoints )
            var_4._id_A223 _id_04FF::_id_8610( var_1 );
    }
}

takehotpotato( var_0, var_1 )
{
    var_2 = self;

    if ( isdefined( var_1 ) )
        wait( var_1 );

    if ( common_scripts\utility::_id_562E( var_2.hotpotato ) )
    {
        var_2.hotpotato = 0;
        var_3 = var_0 _id_04FF::_id_45D0( "bombGrenadeWeapon" );

        if ( var_2 getcurrentweapon() == var_3 )
        {
            var_4 = var_2 _meth_82D4( "primary" );
            var_2 _meth_831B( var_4[0] );
        }

        self takeweapon( var_3 );
        _id_051E::_id_A170();

        if ( isdefined( var_2.potatoicon ) )
            var_2.potatoicon maps\mp\gametypes\_hud_util::destroyelem();

        foreach ( var_6 in var_0.potatopickuppoints )
            var_6._id_A223 _id_04FF::set3diconsshowtoplayer( var_2 );

        var_2 notify( "removePotato" );
    }
}

hotpotatoobjectiveonplayerkilled( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;
}

hotpotatoobjectivecenter()
{
    var_0 = _id_0502::_id_207C( "hotPotatoDeliveryZone" );
    return var_0[0];
}

store_players_grenades_potato( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "drop_object" );

    while ( self _meth_8126() )
        waitframe();

    if ( !isdefined( self._id_9426 ) )
        self._id_9426 = [];

    var_1 = spawnstruct();
    var_1.name = self _meth_834A();
    var_1._id_2420 = self getweaponammoclip( var_1.name, "right" );
    var_1._id_93AF = self getweaponammostock( var_1.name );
    self._id_9426["lethal_offhand"] = var_1;
    var_2 = spawnstruct();
    var_2.name = self getoffhandsecondaryclass();
    var_2._id_2420 = self getweaponammoclip( var_2.name, "right" );
    var_2._id_93AF = self getweaponammostock( var_2.name );
    self._id_9426["tactical_offhand"] = var_2;

    if ( var_1.name != "none" )
        self takeweapon( var_1.name );

    if ( var_2.name != "none" )
        self takeweapon( var_2.name );

    var_3 = var_0 _id_04FF::_id_45D0( "flagGrenadeWeapon" );
    self _meth_8349( var_3 );
    self giveweapon( var_3 );
    self setweaponammoclip( var_3, 1, "right" );
    self setweaponammostock( var_3, 1 );
}

restore_players_grenades_potato( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait( var_1 );

    var_2 = var_0 _id_04FF::_id_45D0( "flagPickupWeapon" );

    if ( self _meth_8319( var_2 ) )
        self takeweapon( var_2 );

    var_3 = var_0 _id_04FF::_id_45D0( "flagGrenadeWeapon" );

    if ( self _meth_8319( var_3 ) )
        self takeweapon( var_3 );

    if ( !isdefined( self._id_9426 ) )
        return;

    var_4 = self._id_9426["lethal_offhand"];

    if ( var_4.name != "none" )
    {
        self _meth_8349( var_4.name );
        self giveweapon( var_4.name );
        self setweaponammoclip( var_4.name, var_4._id_2420, "right" );
        self setweaponammostock( var_4.name, var_4._id_93AF );
    }

    var_5 = self._id_9426["tactical_offhand"];

    if ( var_5.name != "none" )
    {
        self setoffhandsecondaryclass( var_5.name );
        self giveweapon( var_5.name );
        self setweaponammoclip( var_5.name, var_5._id_2420, "right" );
        self setweaponammostock( var_5.name, var_5._id_93AF );
    }
}

manualthrowthink_potato( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "removePotato" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "grenade_fire", var_1, var_2 );

        if ( !isvalidpotato( var_2 ) )
            continue;

        thread throwphysicspotato( self, var_1, var_0 );
        takehotpotato( var_0, 0.5 );
        break;
    }
}

isvalidpotato( var_0 )
{
    switch ( var_0 )
    {
        case "raid_hot_potato_mp":
        case "raid_carryflag_physics_mp":
        case "raid_carryflag_mp":
            return 1;
        default:
            return 0;
    }
}

throwphysicspotato( var_0, var_1, var_2 )
{
    var_3 = spawn( "script_model", var_1.origin );
    var_3 setmodel( "ger_jerry_can_01_gas_raid_projectile" );
    var_3.team = var_0.team;
    var_3._id_0117 = var_0;
    var_3 _meth_849F( 1 );
    var_3.damagecallback = ::potatoobjectcallback;
    var_3 _meth_82C3( 1 );
    var_3.health = 999999;
    var_3.maxhealth = 999999;
    var_4 = -8;
    var_5 = 37000.0;
    var_6 = var_0 getplayerangles();
    var_6 = var_6 + ( var_4, 0, 0 );
    var_6 = ( clamp( var_6[0], -85, 85 ), var_6[1], var_6[2] );
    var_7 = anglestoforward( var_6 );
    var_8 = var_0 _meth_833D();
    var_9 = vectornormalize( ( var_7[0], var_7[1], 0 ) );
    var_10 = vectornormalize( ( var_8[0], var_8[1], 0 ) );
    var_11 = 0;

    if ( vectordot( var_9, var_10 ) >= 0.42 && length( var_8 ) > 120 )
        var_11 = 6000.0;

    var_3.origin = var_1.origin;
    var_3 thread detonateatrest();
    var_3 thread potatobadtriggerwatch();
    var_3 thread potatocatchtriggerwatch( var_2 );
    var_3 potatophysicslaunch( var_7 * ( var_5 + var_11 ), var_0 );
}

potatophysicslaunch( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        var_2 = var_1.angles;
        self.angles = ( 0, var_2[1] + 250, 120 );
    }

    self _meth_8272( self.origin, var_0 );
}

potatoobjectcallback( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_1 ) || !isdefined( var_1.team ) || var_1.classname == "worldspawn" || !isplayer( var_1 ) )
        return;

    if ( var_4 == "MOD_EXPLOSIVE" )
        return;

    if ( self.team == var_1.team && var_1 != self._id_0117 )
        return;

    var_1 _id_04C7::_id_A102( "standard" );
    _id_04F3::_id_79CB( "mp_war_bomb_explo", self.origin );
    playfx( common_scripts\utility::_id_44F5( "hill_thermite_grenade_exp" ), self.origin );
    _func_175( self.origin, 300, 50, 2.0 );
    self delete();
    return;
}

detonateatrest()
{
    self endon( "death" );
    self waittill( "physics_finished" );
    playfx( common_scripts\utility::_id_44F5( "hill_thermite_grenade_exp" ), self.origin );
    _func_175( self.origin, 300, 50, 2.0 );
    self delete();
}

potatocatchtriggerwatch( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "physics_impact", var_1, var_2, var_3, var_4 );
        var_5 = getentarray( "out_of_bounds", "targetname" );

        foreach ( var_7 in var_0.potatocatchpoints )
        {
            if ( self istouching( var_7 ) )
            {
                var_0.objectivehelth = clamp( var_0.objectivehelth + var_0 _id_04FF::_id_45D0( "objectiveCatchScore" ), 0, var_0 _id_04FF::_id_45D0( "objectiveScoreGoal" ) );
                var_0 notify( "objectiveHit" );
                playfx( common_scripts\utility::_id_44F5( "hill_thermite_grenade_burn" ), self.origin );
                self delete();
            }
        }
    }
}

potatobadtriggerwatch()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        if ( potatoistouchingbadtrigger() )
        {
            waittillframeend;

            if ( isdefined( self ) )
            {
                _id_04F3::_id_79CB( "mp_war_bomb_explo", self.origin );
                playfx( common_scripts\utility::_id_44F5( "hill_thermite_grenade_exp" ), self.origin );
                _func_175( self.origin, 300, 50, 2.0 );
                self delete();
            }

            return;
        }

        waitframe();
    }
}

potatoistouchingbadtrigger()
{
    var_0 = getentarray( "trigger_hurt", "classname" );
    var_1 = getentarray( "out_of_bounds", "targetname" );

    foreach ( var_3 in var_1 )
        var_0[var_0.size] = var_3;

    foreach ( var_3 in var_0 )
    {
        if ( self istouching( var_3 ) )
            return 1;
    }

    return 0;
}
