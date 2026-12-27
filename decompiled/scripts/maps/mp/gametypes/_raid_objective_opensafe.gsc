// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

safeobjectiveinit( var_0 )
{
    if ( !_id_04FF::_id_694B() )
    {
        level._effect["objective_flag_glow"] = loadfx( "vfx/map/mp_raid_bulge/raid_bulge_fuelcan_glow" );
        level._effect["objective_flag_trail"] = loadfx( "vfx/map/mp_raid_bulge/raid_bulge_fuelcan_trail" );
        level._effect["objective_resupply_death"] = loadfx( "vfx/test/raid/objective_resupply_death" );
        setdvarifuninitialized( "raid_ctf_flag_throw_type", 0 );
    }

    _id_04FF::_id_6934( self );
    self._id_6940 = ::safeobjectivecenter;
    level._id_3CBF["allies"] = _id_0510::_id_46CF( "allies" );
    level._id_2013["allies"] = _id_0510::_id_46CB( "allies" );
    level._id_3CBF["axis"] = _id_0510::_id_46CF( "axis" );
    level._id_2013["axis"] = _id_0510::_id_46CB( "axis" );
    var_1 = [ 0.1, 0.3, 0.5, 1.0, 2.0, 3.0, 5.0, 7.5, 10.0, 12.5, 15.0, 20, 25, 60 ];
    _id_04FF::_id_6963( "droppedFlagPickupTime", _id_0501::_id_4647( "ctf_droppedFlagPickupTime" ), var_1 );
    _id_04FF::_id_6963( "flagCatchPickupTime", 0.25, var_1 );
    _id_04FF::_id_6963( "flagPickupTime", _id_0501::_id_4647( "ctf_flagPickupTime" ), var_1 );
    _id_04FF::_id_6963( "flagCaptureTime", _id_0501::_id_4647( "ctf_flagCaptureTime" ), var_1 );
    _id_04FF::_id_6963( "flagReturnTime", _id_0501::_id_4647( "ctf_flagReturnTime" ), var_1 );
    _id_04FF::_id_6963( "autoReturnTime", _id_0501::_id_4647( "ctf_autoReturnTime" ), var_1 );
    _id_04FF::_id_6965( "pingFlagCarrier", _id_0501::_id_4648( "ctf_pingFlagCarrier" ) );
    _id_04FF::_id_6965( "objectiveScoreGoal", _id_0501::_id_4648( "ctf_objectiveScoreGoal" ), [ 1, 2, 3, 4, 5, 6, 7, 8 ] );
    _id_04FF::_id_6966( "flagPickupWeapon", "m712carry_mp" );
    _id_04FF::_id_6966( "flagGrenadeWeapon", "raid_carryflag_mp" );
    _id_04FF::_id_6965( "flagGrenadeThrowEnabled", 1 );
    _id_04FF::_id_6966( "flagAttachModel", "ger_jerry_can_01_gas_dirty_flag" );
    _id_04FF::_id_6966( "flagAttachModelTag", "tag_weapon_left" );
    _id_04FF::_id_6963( "flagGriefReturnTime", 45.0, var_1 );
    _id_04FF::_id_6963( "flagMaxSettleTime", 5.0, var_1 );
    _id_04FF::_id_6963( "flagCarrierOOBTime", 0.5, var_1 );
    _id_04FF::_id_6963( "flagTriggerRadius", 48.0 );
    _id_04FF::_id_6963( "flagTriggerHeight", 20.0 );
    _id_04FF::_id_6966( "flagDeliverStartSound", "" );
    _id_04FF::_id_6966( "flagDeliverStopSound", "" );
    _id_04FF::_id_6966( "flagDeliverStopSoundFade", 0.1 );
    _id_04FF::_id_6966( "flagPickupStartSound", "" );
    _id_04FF::_id_6966( "flagPickupStopSound", "" );
    _id_04FF::_id_6966( "flagPickupStopSoundFade", 0.1 );
    _id_04FF::_id_6962( "flagTriggerHasUI", 1 );
    _id_04FF::_id_6962( "objModelDissappearsOnPickup", 0 );
    _id_04FF::_id_6962( "highlightDeliverZoneModel", 0 );
    var_2 = [ 0.1, 0.25, 0.5, 0.6, 0.7, 0.85, 1, 1.25, 1.5, 2 ];
    _id_04FF::_id_6963( "flagThrowForce", _id_0501::_id_4647( "ctf_throwDistance" ), var_2 );
    _id_04FF::_id_6963( "flagThrowMovementForce", _id_0501::_id_4647( "ctf_throwDistance" ), var_2 );
    var_3 = [ 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 24 ];
    _id_04FF::_id_6965( "useSourceTextIndex", 24, var_3 );
    _id_04FF::_id_6965( "useDestTextIndex", 24, var_3 );
    level._id_695E[level._id_695E.size] = ::safeobjectiveonplayerkilled;
    self._id_3CC2 = [];
    self._id_3CB8 = [];
    self._id_7C17 = [];
    self.flagcontainers = [];
    self.group_a_containers = [];
    self.group_b_containers = [];
    self.group_a_pickup_triggers = [];
    self.group_b_pickup_triggers = [];
    level.safe_iconuseobjects = [];
    self._id_2933 = 0;
    _func_032( "ui_war_ctf_capture_count", 0 );
    thread safeobjectivethink();
    thread safeobjectiveupdate();
    var_4 = _id_04FF::_id_45D0( "flagPickupWeapon" );
    _id_0502::_id_791A( var_4 );
    _id_0505::_id_09AE( var_4 );
}

safeobjectivecenter()
{
    var_0 = _id_0502::_id_207C( "relayDeliveryZone" );
    return var_0[0];
}

safeobjectiveupdatedeliverzonevisibility()
{
    var_0 = 0;

    foreach ( var_2 in self._id_7C17 )
    {
        if ( !var_2._id_10F5 )
        {
            var_0 = 1;
            break;
        }
    }

    foreach ( var_5 in self._id_3CB8 )
    {
        var_6 = var_5._id_A223;

        if ( var_0 )
        {
            var_6 _id_04FF::_id_8611();
            var_6 _id_04D1::_id_8A60( "any" );
            continue;
        }

        var_6 _id_04FF::_id_860F();
        var_6 _id_04D1::_id_8A60( "none" );
    }
}

safeobjectiveonplayerkilled( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( isdefined( var_1._id_2016 ) )
        var_1 thread _id_047A::_id_5A84( var_4 );
    else if ( isdefined( var_10._id_2016 ) )
        var_1 thread _id_047A::_id_5A46( var_9 );
}

safeobjectivethink()
{
    _id_04FF::_id_6983( self._id_695A );
    thread safeuiupdateonteamswitchlistener();
    safeobjectivepickactivesafes();
    safeobjectiveupdatedeliverzonevisibility();
    thread onsafeobjectivecompleted();

    for (;;)
    {
        self waittill( "flag_captured" );
        var_0 = clamp( self._id_2933 / _id_04FF::_id_45D0( "objectiveScoreGoal" ), 0.0, 1.0 );

        foreach ( var_2 in self._id_3CB8 )
        {
            var_3 = var_2._id_A223._id_A23F;
            var_4 = var_0 * var_3;
            var_2._id_A223 _id_04FF::_id_8615( var_4 );
        }

        if ( self._id_2933 >= _id_04FF::_id_45D0( "objectiveScoreGoal" ) )
        {
            _id_04FF::_id_6935( self._id_695A );
            return;
        }
    }
}

safeobjectivepickactivesafes()
{
    self.activesafes = [];
    self.activesafes[self.activesafes.size] = common_scripts\utility::random( self.group_a_containers );
    self.activesafes[self.activesafes.size] = common_scripts\utility::random( self.group_b_containers );
    self notify( "active_safes_selected" );
}

safeobjectiveupdate()
{
    level endon( "game_ended" );
    level endon( _id_04FF::_id_6937( self._id_695A ) );

    for (;;)
    {
        if ( safeobjectiveactive() )
            _id_04FF::_id_6981( self._id_695A );

        waitframe();
    }
}

safeobjectiveactive()
{
    foreach ( var_1 in self._id_7C17 )
    {
        if ( var_1._id_A560 != "none" )
            return 1;
    }

    foreach ( var_4 in self._id_3CC2 )
    {
        if ( isdefined( var_4._id_A223 ) && isdefined( var_4._id_A223._id_230E ) )
            return 1;
    }

    return 0;
}

onsafeobjectivecompleted()
{
    _id_04FF::_id_6982( self._id_695A );
    level._id_695E = common_scripts\utility::_id_0F93( level._id_695E, ::safeobjectiveonplayerkilled );

    foreach ( var_1 in level.players )
    {
        if ( isdefined( var_1._id_2016 ) )
            var_1._id_2016 safe_returnflag();
    }

    foreach ( var_4 in self._id_7C17 )
    {
        if ( !var_4._id_10F5 )
            var_4 _id_04D1::_id_7E30();

        var_4._id_9D65 common_scripts\utility::_id_9D9F();
    }

    foreach ( var_7 in self._id_3CC2 )
        var_7 common_scripts\utility::_id_9D9F();

    foreach ( var_10 in self._id_3CB8 )
        var_10 common_scripts\utility::_id_9D9F();

    _func_032( "ui_war_ctf_capture_count", -1 );
}

safe_add3diconstimerordered( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_0 _id_04FF::_id_0990( var_2, undefined, var_3, var_5, var_4, 0, 1, 0, 1, 1 );
}

safe_init3diconstimerprogressordered( var_0 )
{
    while ( !_id_04FA::_id_50AC() )
        waitframe();

    _id_04FF::_id_8615( var_0 );
}

safedelivertrigger( var_0 )
{
    _id_04FF::_id_6983( self._id_695A );
    self._id_3CB8[self._id_3CB8.size] = var_0;
    var_1 = _id_04FF::_id_45CE( var_0 );
    var_2 = [];
    var_3 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, 0, 1 );
    _id_04FF::_id_6942( var_3 );
    var_0._id_A223 = var_3;
    var_3 _id_04D1::_id_0C30( "friendly" );
    var_3 _id_04D1::_id_8A60( "none" );
    var_3 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_DEST" );
    var_4 = _id_04FF::_id_45D0( "flagCaptureTime" );
    var_3 _id_04D1::_id_8A5A( var_4 );
    var_3 _id_04D1::_id_86B5( self._id_7C17 );
    var_3._id_6BBF = ::onsafeitemdelivered;
    var_3._id_6ABC = ::safe_ondeliverbeginuse;
    var_3._id_6AFA = ::safe_ondeliverenduse;
    var_3._id_6BB8 = ::safe_ondelivertriggerenter;
    var_3._id_6BB9 = ::safe_ondelivertriggerleave;
    var_3._id_6BBE = ::safe_attackersmayalwaysuse;
    var_3._id_1F84 = ::safe_canusedelivertrigger;
    var_3._id_A414 = 1;
    var_3 _id_04D1::_id_6B52( 1 );
    var_5 = _id_04FF::_id_45D0( "objectiveScoreGoal" );
    var_6 = 28;

    if ( _id_04FF::_id_45D0( "highlightDeliverZoneModel" ) )
        var_6 = 118;

    level waittill( "createDeliveryZoneUI" );
    var_3 _id_04FF::_id_0990( var_3._id_28D4 + var_3._id_6A1D, undefined, undefined, var_3._id_A23F, var_6, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, var_5 );
    var_3 _id_04FF::_id_860A( var_6 );
    var_3._id_A23E = _id_04FF::_id_45D0( "useDestTextIndex" );
    safeobjectiveupdatedeliverzonevisibility();
    _id_04FF::_id_6982( self._id_695A );
    var_3 _id_04FF::_id_7CCA();
    var_3 _id_04D1::_id_2F93();
    var_3 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_3 _id_04D1::_id_2D58();
    var_0 delete();
}

safecontainertrigger( var_0 )
{
    self.flagcontainers[self.flagcontainers.size] = var_0;

    if ( isdefined( var_0._id_81E1 ) && var_0._id_81E1 == 1 )
        self.group_a_containers[self.group_a_containers.size] = var_0;
    else
        self.group_b_containers[self.group_b_containers.size] = var_0;

    var_1 = getentarray( "safeDoor", "script_noteworthy" );
    var_2 = common_scripts\utility::_id_4461( var_0.origin, var_1 );
    var_0._id_3255 = var_2;
    _id_04FF::_id_6983( self._id_695A );
    level safe_open_logic( var_0, var_2, "mp_raids_dlc4_gun_locker_open" );
}

safe_open_logic( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    var_1 _meth_8278( "mp_raids_dlc4_gun_locker_closed" );
    var_0 _meth_80CE( &"RAIDS_DLC4_OPEN_SAFE" );
    var_0 thread maps\mp\_utility::_updateteamusable( game["attackers"] );
    var_0 waittill( "trigger" );
    var_0 _meth_80CE( &"RAIDS_TRIPWIRE_BLANK" );
    var_0 _meth_805C();
    var_1 _meth_8278( var_2, "open_safe_anim" );
}

safeuiupdateonteamswitchlistener()
{
    level endon( "game_ended" );
    level endon( _id_04FF::_id_6937( self._id_695A ) );

    for (;;)
    {
        level waittill( "joined_team" );

        foreach ( var_1 in level.safe_iconuseobjects )
        {
            if ( !common_scripts\utility::_id_0F79( self.activesafes, var_1._id_9D65._id_982E ) )
            {
                thread _id_04FF::_id_064D( var_1._id_50A9, game["defenders"] );
                var_1 _id_04D1::_id_8A60( "friendly" );
            }
        }
    }
}

safepickupzonetrigger( var_0 )
{
    var_0 common_scripts\utility::_id_3799( "gameobject_created" );
    _id_04FF::_id_6983( self._id_695A );
    self._id_3CC2[self._id_3CC2.size] = var_0;
    var_0 common_scripts\utility::_id_9D9F();
    thread safeopenlistener( var_0 );
    var_1 = _id_04FF::_id_45CE( var_0 );
    var_2 = [];
    var_3 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, 0, 1 );
    _id_04FF::_id_6942( var_3 );
    var_0._id_A223 = var_3;
    var_0 common_scripts\utility::_id_379A( "gameobject_created" );
    var_4 = _id_04FF::_id_45D0( "flagPickupTime" );
    var_3 _id_04D1::_id_8A5A( var_4 );
    var_3 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_SOURCE_PICKUP" );
    var_3 _id_04D1::_id_8A60( "any" );
    var_3 _id_04D1::_id_0C30( "friendly" );
    var_3._id_1F84 = ::safe_canusepickuptrigger;
    var_3._id_6BBF = ::safe_onpickupzoneuse;
    var_3._id_6ABC = ::safe_onpickupzonebeginuse;
    var_3._id_6AFA = ::safe_onpickupzoneenduse;
    var_3._id_6BBE = ::safe_attackersmayalwaysuse;
    var_3._id_A23E = _id_04FF::_id_45D0( "useSourceTextIndex" );
    var_3._id_A414 = 1;
    var_3 _id_04D1::_id_6B52( 1 );
    var_5 = _id_0502::_id_4518( "search_defend", var_0._id_81E1 );
    self waittill( "active_safes_selected" );

    if ( common_scripts\utility::_id_0F79( self.group_a_containers, var_0._id_982E ) )
        self.group_a_pickup_triggers[self.group_a_pickup_triggers.size] = var_0;
    else
        self.group_b_pickup_triggers[self.group_b_pickup_triggers.size] = var_0;

    if ( _id_04FF::_id_45D0( "flagTriggerHasUI" ) )
    {
        thread safe_add3diconstimerordered( var_3, var_0, var_3._id_28D4 + var_3._id_6A1D, undefined, var_5, var_3._id_A23F );
        var_3 _id_04FF::_id_860A( var_5, var_0._id_81E1 );

        if ( !common_scripts\utility::_id_0F79( self.activesafes, var_0._id_982E ) )
        {
            thread _id_04FF::_id_064D( var_3._id_50A9, game["defenders"] );
            var_3 _id_04D1::_id_8A60( "friendly" );
        }

        level.safe_iconuseobjects = common_scripts\utility::_id_0F6F( level.safe_iconuseobjects, var_3 );
    }

    var_3._id_607D = var_0._id_8140;

    if ( isdefined( var_3._id_607D ) )
        var_3 thread safe_init3diconstimerprogressordered( var_3._id_A23F );

    var_0 waittill( "safe_opened" );

    if ( common_scripts\utility::_id_0F79( self.group_a_pickup_triggers, var_0 ) )
        var_6 = self.group_a_pickup_triggers;
    else
        var_6 = self.group_b_pickup_triggers;

    foreach ( var_8 in var_6 )
    {
        if ( common_scripts\utility::_id_0F79( self.activesafes, var_8._id_982E ) )
        {
            var_5 = _id_0502::_id_4518( "grab_defend", var_8._id_81E1 );
            var_8._id_A223 _id_04FF::_id_860A( var_5, var_8._id_81E1 );
            var_8._id_A223 _id_04FF::_id_8613( var_5 );
            continue;
        }

        var_8._id_A223 _id_04FF::_id_7CCA();
        var_8._id_A223 _id_04D1::_id_2F93();
    }

    waitframe();
    level notify( "createDeliveryZoneUI" );
    _id_04FF::_id_6982( self._id_695A );
    var_3 _id_04FF::_id_7CCA();
    var_3 _id_04D1::_id_2F93();
    var_3 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_3 _id_04D1::_id_2D58();
    var_0 delete();
}

safeopenlistener( var_0 )
{
    var_0._id_982E._id_3255 waittillmatch( "open_safe_anim", "gun_pickup_now" );

    if ( common_scripts\utility::_id_0F79( self.activesafes, var_0._id_982E ) )
    {
        var_0 common_scripts\utility::_id_9DA3();

        if ( common_scripts\utility::_id_0F79( self.group_a_containers, var_0._id_982E ) )
        {
            foreach ( var_2 in self.group_a_containers )
                var_2._id_2566 = 1;
        }
        else
        {
            foreach ( var_2 in self.group_b_containers )
                var_2._id_2566 = 1;
        }
    }
    else
        var_0._id_982E._id_2566 = 1;

    waitframe();
    var_0 notify( "safe_opened" );
}

safe_onpickupzonebeginuse( var_0 )
{
    var_1 = _id_0502::_id_4518( "taking_defend", self._id_9D65._id_81E1 );
    _id_04FF::_id_860A( var_1, self._id_9D65._id_81E1 );
    _id_04FF::_id_8613( var_1 );
    var_2 = self._id_79AD _id_04FF::_id_45D0( "flagPickupStartSound" );

    if ( var_2 != "" )
        self._id_A238 = _id_04F3::_id_79CB( var_2, self._id_9D65.origin );

    var_0._id_230C = self;
    _id_04FF::_id_8610( var_0 );
}

safe_onpickupzoneenduse( var_0, var_1, var_2 )
{
    if ( !common_scripts\utility::_id_562E( var_2 ) )
        safepickupzonereseticon();
    else
        _id_04FF::_id_8616();

    if ( isdefined( self._id_A238 ) && var_2 == 0 )
    {
        var_3 = self._id_79AD _id_04FF::_id_45D0( "flagPickupStopSoundFade" );
        _id_04F3::_id_79D0( self._id_A238, var_3 );
    }

    var_4 = self._id_79AD _id_04FF::_id_45D0( "flagPickupStopSound" );

    if ( var_4 != "" && var_2 == 0 )
        self._id_A238 = _id_04F3::_id_79CB( var_4, self._id_9D65.origin );

    if ( isdefined( var_1 ) )
        var_1._id_230C = undefined;

    _id_04FF::_id_8611();
}

safepickupzonereseticon()
{
    var_0 = _id_0502::_id_4518( "grab_defend", self._id_9D65._id_81E1 );
    _id_04FF::_id_860A( var_0, self._id_9D65._id_81E1 );

    if ( isdefined( self._id_607D ) && self._id_607D > 0 && isdefined( self._id_2016 ) )
    {
        var_1 = self._id_2016._id_2D5A / self._id_607D;
        var_2 = self._id_A23F - var_1 * self._id_A23F;
        _id_04FF::_id_8615( var_2, var_0 );
    }
    else
        _id_04FF::_id_8616( var_0 );
}

safe_onpickupzoneuse( var_0 )
{
    var_1 = self._id_2016;

    if ( isdefined( var_1 ) )
    {
        safepickupzonedisable();
        var_1 saferelayitemenable();
        var_1 _id_04D1::_id_86F9( var_0 );
    }
}

safepickupzonedisable()
{
    _id_04D1::_id_2F93();
    self._id_9D65 notify( "flag_pickup", self._id_230E );
}

safepickupzoneenable()
{
    if ( isdefined( self._id_607D ) && self._id_607D > 0 && isdefined( self._id_2016 ) && self._id_2016._id_2D5A >= self._id_607D )
    {
        self._id_9D65._id_2566 = 1;
        _id_04FF::_id_860F( 1 );
        return;
    }

    _id_04D1::_id_365D();
    self._id_9D65 notify( "flag_return" );
    safepickupzonereseticon();

    if ( self._id_79AD _id_04FF::_id_45D0( "flagTriggerHasUI" ) )
        _id_04FF::_id_8618( self._id_9D65, undefined, _id_04FF::_id_45CE( self._id_9D65 ) );
}

saferelayitem( var_0 )
{
    var_0 _meth_805C();
    _id_04FF::_id_6983( self._id_695A );
    var_0 _meth_805B();
    var_1 = _id_04FF::_id_45D0( "flagTriggerRadius" );
    var_2 = _id_04FF::_id_45D0( "flagTriggerHeight" );
    var_3 = spawn( "trigger_radius", var_0.origin, 0, var_1, var_2 );
    var_3 _meth_8070();
    var_3._id_66F0 = 1;
    var_4 = [ var_0 ];
    var_5 = _id_04D1::_id_27D6( game["attackers"], var_3, var_4, ( 0, 0, 0 ), 0, 1 );
    _id_04FF::_id_6942( var_5 );
    var_5._id_695F = 1;
    var_5._id_7D25 = 1;
    var_5._id_10F5 = 1;
    var_5._id_0C2C = 1;
    var_5._id_A414 = 1;
    var_5 _id_04D1::_id_6B52( 1 );
    var_6 = var_0._id_982E;
    var_6 common_scripts\utility::_id_379C( "gameobject_created" );
    var_3._id_81E1 = var_6._id_81E1;
    var_3._id_2016 = var_5;
    self._id_7C17[self._id_7C17.size] = var_5;
    var_5._id_698A = var_6._id_A223._id_698A;
    var_5._id_698B = var_6._id_A223._id_698B;
    var_5._id_698C = var_6._id_A223._id_698C;
    var_6._id_A223._id_2016 = var_5;
    var_5._id_501C = var_6._id_A223;
    var_5 _id_04D1::_id_873F( "friendly", &"RAIDS_RESUPPLY_USING_SOURCE_PICKUP" );
    var_5 _id_04D1::_id_873F( "enemy", &"MP_RETURNING_FLAG" );
    var_5 _id_04D1::_id_0C1D( "friendly" );
    var_7 = _id_04FF::_id_45D0( "flagPickupTime" );
    var_5 _id_04D1::_id_8A5A( var_7 );
    var_5._id_9D65 = var_3;
    var_5._id_6990 = _id_04FF::_id_45D0( "pingFlagCarrier" );
    var_5._id_698F = 0;
    var_5._id_A23E = _id_04FF::_id_45D0( "useSourceTextIndex" );
    var_5._id_6B62 = ::onsafeitempickup;
    var_5._id_6AEF = ::onsafeitemdrop;
    var_5._id_866E = ::onsafesetdropped;
    var_5._id_6B93 = ::onsafeitemreset;
    var_5._id_6ABC = ::onsafeitembeginuse;
    var_5._id_6AFA = ::onsafeitemenduse;
    var_5._id_201C = _id_04FF::_id_45D0( "flagPickupWeapon" );

    if ( var_5._id_201C == "noWeapSwitch" )
        var_5._id_201C = undefined;

    var_5._id_59D9 = ::safeitemshouldplayerkeepcarryweapon;
    var_5._id_201D = ::safe_watchdroporthrowthink;
    var_5._id_6BBE = ::safe_onrelayitemupdateuserate;
    var_5._id_1F84 = ::safe_canuserelayitem;
    var_5._id_1F6A = ::safe_canseerelayitem;
    var_5._id_0C33 = 1;
    var_5._id_2D5A = 0;
    var_5._id_501F = spawn( "script_origin", var_4[0].origin );
    var_5._id_501F setmodel( "tag_origin" );
    var_5._id_4B80 = [];
    var_5._id_501F thread safe_sticktoentnoangles( var_4[0] );
    var_5 thread saferelayitemreenablesourceonreset();
    var_5 saferelayitemdisable();
    _id_04FF::_id_6982( self._id_695A );
    var_5 _id_04FF::_id_7CCA();
    var_5 _id_04D1::_id_2F93();
    waitframe();
    waittillframeend;
    var_5._id_698A = undefined;
    var_5._id_698B = undefined;
    var_5._id_698C = undefined;
    var_5 _id_04D1::_id_2D2F();
}

safe_sticktoentnoangles( var_0 )
{
    var_0 endon( "death" );
    wait 1;

    for (;;)
    {
        if ( isdefined( var_0 ) )
            self.origin = var_0.origin;
        else
            return;

        waitframe();
    }
}

safe_canseerelayitem( var_0, var_1 )
{
    var_2 = var_1[0];
    var_3 = self._id_A582[0];
    var_4 = [];
    var_5 = [ -1, 0, 1 ];

    foreach ( var_7 in var_5 )
        var_4[var_4.size] = var_3 _meth_8549( 0, 0, var_7 );

    var_9 = var_0.origin - self._id_9D65.origin;
    var_10 = common_scripts\utility::_id_3D5D( var_9 );
    var_11 = vectornormalize( var_10 );
    var_12 = var_11 * 5;

    foreach ( var_14 in var_4 )
    {
        var_15 = var_0.origin + ( 0, 0, 10 );
        var_16 = var_14 + var_12;
        var_17 = bullettrace( var_15, var_16, 0, var_2, 0, 0, 0, 0, 1, 0, 0 );

        if ( var_17["fraction"] == 1 )
            return 1;
    }

    return 0;
}

saferelayitemenable()
{
    _id_04D1::_id_365D();
    self._id_9D65.origin = self._id_A582[0].origin;
    self._id_9D65 _meth_8055( self._id_A582[0] );
    _id_04D1::_id_8A60( "any" );
    thread safeitemovertimereturntimer();
}

saferelayitemdisable()
{
    if ( self._id_9D65 _meth_806F() )
        self._id_9D65 _meth_8057();

    _id_04D1::_id_2F93();
    _id_04D1::_id_8A60( "none" );
}

saferelayitemreenablesourceonreset()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "reset" );
        waittillframeend;
        saferelayitemdisable();

        if ( !_id_04FF::_id_5761( self._id_695A ) )
        {
            self._id_501C safepickupzoneenable();
            self._id_79AD safeobjectiveupdatedeliverzonevisibility();
        }
    }
}

safe_canusepickuptrigger( var_0 )
{
    var_1 = self._id_2016;

    if ( !isdefined( var_1 ) || isdefined( var_1._id_2006 ) )
        return 0;

    if ( !var_1._id_10F5 )
        return 0;

    return safe_canuserelayitem( var_0 );
}

safe_canuserelayitem( var_0 )
{
    if ( var_0 _meth_806F() )
        return 0;

    if ( var_0 _meth_8347() )
        return 0;

    if ( isdefined( var_0.throwinggrenade ) )
        return 0;

    if ( isdefined( var_0._id_2016 ) )
        return 0;

    if ( isdefined( var_0._id_2310 ) )
        return 0;

    if ( isdefined( var_0._id_230C ) && var_0._id_230C != self )
        return 0;

    if ( isdefined( var_0._id_6735 ) && var_0._id_6735 > gettime() )
        return 0;

    return 1;
}

safe_onrelayitemupdateuserate()
{
    self._id_A22B = 0;

    if ( self._id_230F != "none" )
    {
        var_0 = self._id_689F[self._id_230F];
        var_1 = self._id_689F[maps\mp\_utility::getotherteam( self._id_230F )];
        var_2 = var_0 && var_1;

        if ( var_0 && !var_1 )
            self._id_A22B = 1;
    }
    else
        var_2 = 0;

    self._id_915C = var_2;
    safeitemupdateicon();
}

safeitemshouldplayerkeepcarryweapon( var_0 )
{
    return var_0.pers["team"] == _id_04D1::_id_45F7();
}

safe_watchdroporthrowthink()
{
    thread safe_manualdropthink();
    thread safe_manualthrowthink();
}

safe_manualthrowthink()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( !safe_isvalidflaggrenade( var_1 ) )
            continue;

        self._id_6735 = gettime() + 500;
        self._id_A871 = 1;

        switch ( getdvarint( "raid_ctf_flag_throw_type", 0 ) )
        {
            case 0:
                thread safe_throwphysicsflag( self, var_0 );
                var_0 _meth_81D6();
                break;
            case 1:
                level thread safe_deletegrenadeonstick( var_0 );
                level thread safe_launchflagonstick( self._id_2016, var_0 );
                break;
        }

        break;
    }
}

safe_throwphysicsflag( var_0, var_1 )
{
    var_2 = var_0._id_2016;
    var_3 = -8;
    var_4 = var_2._id_79AD _id_04FF::_id_45D0( "flagThrowForce" );
    var_5 = 37000.0 * var_4;
    var_6 = var_0 getplayerangles();
    var_6 = var_6 + ( var_3, 0, 0 );
    var_6 = ( clamp( var_6[0], -85, 85 ), var_6[1], var_6[2] );
    var_7 = anglestoforward( var_6 );
    var_8 = var_0 _meth_833D();
    var_9 = vectornormalize( ( var_7[0], var_7[1], 0 ) );
    var_10 = vectornormalize( ( var_8[0], var_8[1], 0 ) );
    var_11 = 0;
    var_2._id_A879 = 1;
    var_2 thread onsafesetdropped( 1 );
    var_2._id_A582[0].origin = var_1.origin;
    var_2 safe_flagphysicslaunch( var_7 * ( var_5 + var_11 ), var_0 );
}

safe_deletegrenadeonstick( var_0 )
{
    level endon( "game_ended" );
    var_0 waittill( "missile_stuck", var_1 );
    waittillframeend;

    if ( isdefined( var_0 ) )
        var_0 _meth_81D6();
}

safe_launchflagonstick( var_0, var_1 )
{
    var_0 endon( "picked_up" );
    var_0 endon( "reset" );
    var_0 endon( "death" );
    var_1 endon( "death" );
    var_0._id_A879 = 1;
    var_0._id_5DB5 = var_1;
    var_0 thread onsafesetdropped( 1 );
    var_0._id_A582[0] _meth_8055( var_1, "tag_origin", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_2 = var_0._id_A582[0] _meth_80B1();
    var_1 waittill( "missile_stuck", var_3 );
    var_0._id_A582[0] _meth_8057();
    var_0._id_A582[0] _meth_80B0( var_2 );
    var_0._id_A582[0].origin = var_0._id_A582[0].origin + ( 0, 0, 10 );
    var_0 safe_flagphysicslaunch( ( 0, 0, 8000 ) );
}

safe_manualdropthink()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    for (;;)
    {
        wait 1;
        self waittill( "weapon_change", var_0 );

        if ( isdefined( var_0 ) && ( safe_isvalidflaggrenade( var_0 ) || var_0 == self._id_2016._id_79AD _id_04FF::_id_45D0( "flagPickupWeapon" ) ) )
            continue;

        if ( isdefined( self._id_2016 ) )
        {
            self._id_6735 = gettime() + 2000;
            self._id_2016 thread onsafesetdropped( 0 );
            return;
        }
    }
}

safe_returnflag( var_0 )
{
    if ( isdefined( var_0 ) )
        _id_04FF::_id_6981( self._id_695A, "returned", 0, 1, var_0 );

    var_1 = self._id_2006;

    if ( isdefined( var_1 ) )
    {
        var_1 thread safe_restore_players_grenades( self._id_79AD );
        var_1 safe_detachflag();
    }

    var_2 = self._id_A582[0];

    if ( var_2 _meth_806F() )
    {
        var_2 _meth_8057();

        if ( isdefined( self._id_5DB5 ) )
            self._id_5DB5 _meth_81D6();
    }

    if ( var_2 _meth_8524() )
        var_2 _meth_84E0();

    _id_04D1::_id_7E30();
}

safe_attachflag( var_0, var_1 )
{
    self endon( "detachFlag" );
    self endon( "disconnect" );
    self _meth_85EF( &"ctf_is_holding_flag", 1, 1 );
    wait 0.2;
    self._id_2013 = var_1;
    self.carryflagtag = undefined;

    if ( !isdefined( self.carryflagtag ) )
        self.carryflagtag = "tag_weapon_left";

    if ( self._id_2013 != "hus_intel_case_01" )
        self attach( self._id_2013, self.carryflagtag, 1 );
    else
        self attach( "tag_origin", self.carryflagtag, 1 );

    _id_04F4::_id_8BEA( self );
}

safe_detachflag()
{
    self notify( "detachFlag" );
    var_0 = 0;

    if ( common_scripts\utility::_id_562E( self._id_A871 ) )
        var_0 = 1;

    self _meth_85EF( &"ctf_is_holding_flag", 2, 0, var_0 );

    if ( isdefined( self._id_2013 ) )
    {
        if ( self._id_2013 != "hus_intel_case_01" )
            var_1 = self detach( self._id_2013, self.carryflagtag, !_func_2BD() );
        else
            var_1 = self detach( "tag_origin", self.carryflagtag, !_func_2BD() );
    }

    self._id_A871 = 0;
    self._id_2013 = undefined;
    _id_0502::replacehintstringclient( &"RAIDS_USE_CONSTRUCT", undefined );
    _id_04F4::_id_7D4F( self );
}

onsafeitempickup( var_0 )
{
    if ( _id_04FF::_id_5761( self._id_695A ) )
        return;

    self notify( "picked_up" );
    safe_flagfxstop();
    self._id_A879 = 0;
    var_1 = var_0.pers["team"];
    var_2 = maps\mp\_utility::getotherteam( var_1 );

    if ( var_1 != _id_04D1::_id_45F7() )
    {
        thread safe_returnflag( self._id_9D65._id_81E1 );
        _id_04F3::_id_79CE( game["music"]["flag_returned_pos"], var_1 );
        _id_04F3::_id_79CE( game["music"]["flag_returned_neg"], var_2 );
        var_0 thread _id_047A::_id_3CC3();
    }
    else
    {
        self._id_10F5 = 0;
        self._id_79AD safeobjectiveupdatedeliverzonevisibility();
        var_3 = self._id_A582[0] _meth_83F2();

        if ( isdefined( var_3 ) )
            self._id_A582[0] _meth_8057();

        self._id_A582[0] _meth_84E0();
        self._id_A582[0] _id_0488::_id_67F9();
        self._id_A582[0] _meth_805B();
        self._id_A582[0] _meth_8511();
        self._id_A582[0].origin = self._id_A582[0].origin + ( 0, 0, -10000 );
        self._id_9D65 _id_0488::_id_93CE();
        var_0 thread safe_attachflag( self, self._id_A582[0].model );

        if ( self._id_79AD _id_04FF::_id_45D0( "flagPickupWeapon" ) != "noWeapSwitch" )
            var_0 common_scripts\utility::_id_0601();

        var_0 _id_0502::replacehintstringclient( &"RAIDS_USE_CONSTRUCT", &"RAIDS_TRIPWIRE_BLANK" );
        _id_04D1::_id_8A60( "any" );
        _id_04D1::_id_8740( "friendly", self._id_79AD _id_04FF::_id_45D0( "flagPickupTime" ) );
        _id_04D1::_id_8740( "enemy", self._id_79AD _id_04FF::_id_45D0( "flagPickupTime" ) );
        safeitemupdateicon();
        _id_04FF::_id_6981( self._id_695A, "progress", 0, 1, self._id_9D65._id_81E1 );

        if ( var_0 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
            self._id_6993 = 7.5;
        else
            self._id_6993 = 5.0;

        if ( isdefined( self._id_201C ) )
            var_0 givemaxammo( self._id_201C );

        var_0 thread safe_store_players_grenades( self._id_79AD, self._id_A582[0].model );
        thread safeitemsupplycarrierwithammo();
        thread safeitemcarrieroobwatch();
        _id_04F3::_id_79CD( "mp_ctf_flag_pickup", var_0 );
        _id_04F3::_id_79CE( game["music"]["flag_pickedup_pos"], var_1 );
        _id_04F3::_id_79CE( game["music"]["flag_pickedup_neg"], var_2 );
        var_0 thread safe_delayenableweaponswitch();
        var_0 thread safe_tossableflagpickupevent( self );

        if ( self._id_79AD _id_04FF::_id_45D0( "highlightDeliverZoneModel" ) )
        {
            var_4 = getentarray( "deliveryZoneModel", "targetname" );

            foreach ( var_6 in var_4 )
                var_6 thread safe_updatehudoutlineforcarrier( var_0 );
        }
    }
}

safe_tossableflagpickupevent( var_0 )
{
    if ( common_scripts\utility::_id_0F79( var_0._id_4B80, self ) )
        thread maps\mp\_utility::teamplayercardsplash( "callout_flagpickup", self );
    else
    {
        var_0._id_4B80[var_0._id_4B80.size] = self;
        thread _id_047A::_id_3CC1();
    }
}

safe_delayenableweaponswitch()
{
    wait 1;
    self _meth_8327();
}

safeitemupdateicon()
{
    if ( self._id_A560 == "none" )
        return;

    if ( common_scripts\utility::_id_562E( self._id_915C ) )
        safeitemseticon( "contested_contested" );
    else if ( isdefined( self._id_2006 ) )
        safeitemseticon( "escort_kill", self._id_2006 );
    else if ( self._id_230F != "none" && isdefined( self._id_230E ) )
    {
        var_0 = self._id_230E.pers["team"];
        var_1 = _id_04D1::_id_45F7();
        var_2 = common_scripts\utility::_id_98E7( var_0 == var_1, "taking_return", "grab_taking" );
        safeitemseticon( var_2 );
    }
    else
        safeitemseticon( "grab_return" );
}

safeitemseticon( var_0, var_1 )
{
    thread _delayedsafeitemseticon( var_0, var_1 );
}

_delayedsafeitemseticon( var_0, var_1 )
{
    level endon( "game_ended" );
    var_2 = _id_04FF::_id_6937( self._id_695A );
    level endon( var_2 );
    self notify( "ctfItemIconUpdate" );
    self endon( "ctfItemIconUpdate" );
    waittillframeend;

    if ( isdefined( self._id_5BAB ) && var_0 == self._id_5BAB )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = self._id_501F;

    if ( isplayer( var_1 ) )
        var_3 = ( 0, 0, 80 );
    else
        var_3 = ( 0, 0, 40 );

    var_4 = self._id_9D65._id_81E1;
    var_5 = _id_0502::_id_4518( var_0, var_4 );
    _id_04FF::_id_860A( var_5, var_4 );

    if ( self._id_79AD _id_04FF::_id_45D0( "flagTriggerHasUI" ) )
    {
        self._id_501C _id_04FF::_id_8616( var_5 );
        self._id_501C _id_04FF::_id_8618( var_1, undefined, var_3 );
    }

    self._id_5BAB = var_0;
    safeitemupdateiconsnap();
}

safeitemupdateiconsnap()
{
    if ( common_scripts\utility::_id_562E( self._id_915C ) && isdefined( self._id_230E ) )
        self._id_501C _id_04FF::_id_8CFD( self._id_230E );
    else if ( isdefined( self._id_5B81 ) )
        self._id_501C _id_04FF::_id_A088( self._id_5B81 );
}

onsafeitemdrop( var_0 )
{
    _id_04D1::_id_0C1D( "any" );
    _id_04D1::_id_8740( "enemy", self._id_79AD _id_04FF::_id_45D0( "flagReturnTime" ) );
    _id_04D1::_id_8740( "friendly", self._id_79AD _id_04FF::_id_45D0( "droppedFlagPickupTime" ) );
    _id_04D1::_id_8A60( "any" );
    var_1 = "dropped";

    if ( common_scripts\utility::_id_562E( self._id_A879 ) )
        var_1 = "thrown";

    _id_04FF::_id_6981( self._id_695A, var_1, 0, 1, self._id_9D65._id_81E1 );
    safe_flagfxstart();

    if ( isdefined( var_0 ) )
    {
        var_2 = undefined;

        if ( common_scripts\utility::_id_562E( self._id_A879 ) )
            var_2 = 0.5;

        var_0 thread safe_restore_players_grenades( self._id_79AD, var_2 );
        var_0 safe_detachflag();
        var_0 _id_0502::replacehintstringclient( &"RAIDS_USE_CONSTRUCT", undefined );

        if ( self._id_79AD _id_04FF::_id_45D0( "highlightDeliverZoneModel" ) )
        {
            self._id_79AD notify( "flag_dropped" );
            var_0 thread safe_disablehudoutlineforcarrier();
        }
    }

    var_3 = _id_04D1::_id_45F7();
    var_4 = maps\mp\_utility::getotherteam( var_3 );
    _id_04F3::_id_79CE( game["music"]["flag_dropped_neg"], var_3 );
    _id_04F3::_id_79CE( game["music"]["flag_dropped_pos"], var_4 );
    thread safeitemreturnaftertime();
}

onsafeitemreset()
{
    _id_04D1::_id_0C1D( "enemy" );
    _id_04D1::_id_8740( "friendly", self._id_79AD _id_04FF::_id_45D0( "flagPickupTime" ) );
    _id_04D1::_id_8740( "enemy", self._id_79AD _id_04FF::_id_45D0( "flagPickupTime" ) );
    _id_04D1::_id_8A60( "none" );
    self._id_8748 = undefined;
    self._id_200A = undefined;
    self._id_5BAB = undefined;
    self._id_10F5 = 1;
    self._id_4B80 = [];
    safe_flag_carrier_cleanup();
}

onsafeitembeginuse( var_0 )
{
    safeitemupdateicon();
    var_0._id_230C = self;
}

onsafeitemenduse( var_0, var_1, var_2 )
{
    if ( !common_scripts\utility::_id_562E( var_2 ) )
        safeitemupdateicon();

    if ( isdefined( var_1 ) )
    {
        var_1._id_230C = undefined;
        var_1 _meth_8332();
    }
}

safeitemsupplycarrierwithammo()
{
    level endon( "game_ended" );
    self endon( "reset" );
    self endon( "dropped" );
    var_0 = self._id_2006;

    if ( !isdefined( var_0 ) )
        return;

    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    while ( maps\mp\_utility::isreallyalive( var_0 ) )
    {
        var_0 waittill( "reload" );
        var_1 = var_0 _meth_8317();
        var_2 = var_0 getweaponammostock( var_1 );
        var_3 = _func_1A3( var_1, var_0 );

        if ( var_2 < var_3 )
            var_0 setweaponammostock( var_1, var_3 );
    }
}

safeitemreturnaftertime()
{
    level endon( "game_ended" );
    self notify( "restartDropTimer" );
    self endon( "restartDropTimer" );
    self endon( "picked_up" );
    self endon( "reset" );
    self endon( "death" );
    var_0 = undefined;
    var_1 = self._id_79AD _id_04FF::_id_45D0( "autoReturnTime" ) * 1000;
    var_2 = _id_04D1::_id_45F7();
    var_3 = maps\mp\_utility::getotherteam( var_2 );

    for (;;)
    {
        if ( !isdefined( var_0 ) || self._id_9AC3[var_2].size > 0 )
            var_0 = gettime() + var_1;

        if ( self._id_9AC3[var_3].size == 0 && gettime() >= var_0 )
            break;

        waitframe();
    }

    _id_04F3::_id_79CE( game["music"]["flag_returned_neg"], var_2 );
    _id_04F3::_id_79CE( game["music"]["flag_returned_pos"], var_3 );
    _id_04F3::_id_79CB( "mp_war_bomb_explo", self._id_A582[0].origin );
    playfx( common_scripts\utility::_id_44F5( "objective_resupply_death" ), self._id_A582[0].origin );
    _func_175( self._id_A582[0].origin, 300, 50, 2.0 );
    thread safe_returnflag( self._id_9D65._id_81E1 );
}

safeitemovertimereturntimer()
{
    level endon( "game_ended" );
    var_0 = _id_04FF::_id_6937( self._id_695A );
    level endon( var_0 );
    self endon( "reset" );
    self endon( "death" );

    if ( !common_scripts\utility::_id_562E( level._id_99F5 ) )
        level waittill( "start_overtime" );

    var_1 = self._id_79AD _id_04FF::_id_45D0( "flagGriefReturnTime" );
    wait( var_1 );
    thread safe_returnflag( self._id_9D65._id_81E1 );
}

safeitemistouchingbadtrigger()
{
    var_0 = getentarray( "trigger_hurt", "classname" );
    var_1 = getentarray( "out_of_bounds", "targetname" );

    foreach ( var_3 in var_1 )
        var_0[var_0.size] = var_3;

    var_5 = self._id_A582[0];

    foreach ( var_3 in var_0 )
    {
        if ( var_5 istouching( var_3 ) )
            return 1;
    }

    return safeitematrestoutofbounds();
}

safeitematrestoutofbounds()
{
    var_0 = self._id_A582[0];
    var_1 = !var_0 _meth_806F() && !var_0 _meth_8524();
    var_2 = 0;
    var_3 = getentarray( "out_of_bounds_at_rest", "targetname" );

    foreach ( var_5 in var_3 )
    {
        if ( var_0 istouching( var_5 ) )
        {
            if ( var_1 )
                return 1;

            var_2 = 1;

            if ( !isdefined( self._id_8748 ) )
            {
                var_6 = self._id_79AD _id_04FF::_id_45D0( "flagMaxSettleTime" );
                self._id_8748 = gettime() + var_6 * 1000;
            }

            break;
        }
    }

    if ( isdefined( self._id_8748 ) )
    {
        if ( !var_2 )
            self._id_8748 = undefined;
        else if ( gettime() >= self._id_8748 )
            return 1;
    }

    return 0;
}

safeitembadtriggerwatch()
{
    level endon( "game_ended" );
    self endon( "reset" );
    self endon( "picked_up" );
    self endon( "death" );

    for (;;)
    {
        if ( safeitemistouchingbadtrigger() )
        {
            waittillframeend;
            safe_logoutofbounds( self._id_A582[0], "Flag" );
            playfx( common_scripts\utility::_id_44F5( "objective_resupply_death" ), self._id_A582[0].origin );
            _func_175( self._id_A582[0].origin, 300, 50, 2.0 );
            playsoundatpos( self._id_A582[0].origin, "mp_war_bomb_explo" );
            safe_flagfxstop();
            thread safe_returnflag( self._id_9D65._id_81E1 );
            return;
        }

        waitframe();
    }
}

safe_carrierisoutofbounds( var_0 )
{
    var_1 = getentarray( "out_of_bounds", "targetname" );
    var_2 = 0;

    foreach ( var_4 in var_1 )
    {
        if ( var_0 istouching( var_4 ) )
        {
            var_2 = 1;

            if ( !isdefined( self._id_200A ) )
            {
                var_5 = self._id_79AD _id_04FF::_id_45D0( "flagCarrierOOBTime" );
                self._id_200A = gettime() + var_5 * 1000;
            }

            break;
        }
    }

    if ( isdefined( self._id_200A ) )
    {
        if ( !var_2 )
            self._id_200A = undefined;
        else if ( gettime() >= self._id_200A )
            return 1;
    }

    return 0;
}

safe_printvector( var_0 )
{
    return "(" + var_0[0] + "," + var_0[1] + "," + var_0[2] + ")";
}

safe_logoutofbounds( var_0, var_1 )
{
    var_2 = _id_0502::_id_799F();

    if ( !var_2 )
        return;

    var_3 = var_1 + " out-of-bounds at " + safe_printvector( var_0.origin );
    _func_18C( var_3 );
}

safeitemcarrieroobwatch()
{
    level endon( "game_ended" );
    self endon( "reset" );
    self endon( "dropped" );
    var_0 = self._id_2006;

    if ( !isdefined( var_0 ) )
        return;

    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    for (;;)
    {
        if ( safe_carrierisoutofbounds( var_0 ) )
        {
            waittillframeend;
            safe_logoutofbounds( var_0, "Flag carrier" );
            thread safe_returnflag( self._id_9D65._id_81E1 );
            return;
        }

        waitframe();
    }
}

safe_attackersmayalwaysuse()
{
    self._id_A22B = 0;

    if ( self._id_689F[game["attackers"]] > 0 )
        self._id_A22B = 1;
}

safe_ondeliverbeginuse( var_0 )
{
    var_0._id_230C = self;
    var_0._id_2016._id_501C _id_04FF::_id_8617( "ctf", undefined, undefined, undefined, undefined, self._id_A23F, self );
    var_1 = self._id_79AD _id_04FF::_id_45D0( "flagDeliverStartSound" );

    if ( var_1 != "" )
        self._id_A238 = _id_04F3::_id_79CB( var_1, self._id_9D65.origin );

    _id_04FF::_id_8610( var_0 );
}

safe_ondeliverenduse( var_0, var_1, var_2 )
{
    if ( !common_scripts\utility::_id_562E( var_2 ) )
    {
        if ( isdefined( var_1._id_2016 ) )
            var_1._id_2016._id_501C _id_04FF::_id_8616();
    }

    if ( isdefined( var_1 ) )
        var_1._id_230C = undefined;

    _id_04FF::_id_8611();

    if ( isdefined( self._id_A238 ) )
    {
        var_3 = self._id_79AD _id_04FF::_id_45D0( "flagDeliverStopSoundFade" );
        _id_04F3::_id_79D0( self._id_A238, var_3 );
    }

    var_4 = self._id_79AD _id_04FF::_id_45D0( "flagDeliverStopSound" );

    if ( var_4 != "" )
        _id_04F3::_id_79CB( var_4, self._id_9D65.origin );
}

safe_ondelivertriggerenter( var_0 )
{
    if ( _id_04D1::_id_21CA( var_0 ) && var_0 != self._id_230E )
    {
        if ( !common_scripts\utility::_id_562E( var_0._id_A855 ) )
        {
            if ( issubstr( maps\mp\_utility::_id_4571(), "dlc2" ) )
                var_0 iprintlnbold( &"RAIDS_INTEL_DEST_BUSY" );
            else
                var_0 iprintlnbold( &"RAIDS_RESUPPLY_DEST_BUSY" );

            var_0._id_A855 = 1;
        }
    }
}

safe_ondelivertriggerleave( var_0 )
{
    var_0._id_A855 = undefined;
}

safe_canusedelivertrigger( var_0 )
{
    return isdefined( var_0._id_2016 );
}

onsafeitemdelivered( var_0 )
{
    self._id_79AD._id_2933++;
    _func_032( "ui_war_ctf_capture_count", self._id_79AD._id_2933 );
    var_1 = var_0._id_2016;
    var_0 thread safe_restore_players_grenades( self._id_79AD );

    if ( self._id_79AD _id_04FF::_id_45D0( "highlightDeliverZoneModel" ) )
        var_0 thread safe_disablehudoutlineforcarrier();

    _id_04FF::_id_6981( self._id_695A, "delivery", 0, 1, var_1._id_9D65._id_81E1 );
    var_1 thread safe_returnflag();
    var_1._id_2D5A++;
    var_0 thread _id_047A::_id_3CB7();
    var_2 = var_0.pers["team"];
    var_3 = maps\mp\_utility::getotherteam( var_2 );

    if ( self._id_79AD._id_2933 < self._id_79AD _id_04FF::_id_45D0( "objectiveScoreGoal" ) )
    {
        _id_04F3::_id_79CE( "mp_war_stinger_pos", var_2 );
        _id_04F3::_id_79CE( "mp_war_stinger_neg", var_3 );
    }

    self._id_79AD notify( "flag_captured" );
}

onsafesetdropped( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    self._id_57A6 = 1;
    self notify( "dropped" );
    var_1 = self._id_2006;

    if ( isdefined( var_1 ) && isdefined( var_1._id_230C ) )
        var_1._id_230C._id_28D5 = 0;

    if ( isdefined( var_1 ) && var_1.pers["team"] != "spectator" )
        var_2 = var_1.origin;
    else
        var_2 = self._id_802F;

    var_2 = var_2 + ( 0, 0, 40 );
    var_3 = ( 0, 0, 0 );

    for ( var_4 = 0; var_4 < self._id_A582.size; var_4++ )
    {
        self._id_A582[var_4].origin = var_2;
        self._id_A582[var_4].angles = var_3;
        self._id_A582[var_4] _meth_805B();
    }

    self._id_9D65.origin = var_2;
    self._id_A582[0] _meth_808C();
    self._id_28D4 = self._id_9D65.origin;
    safe_flag_carrier_cleanup();

    if ( isdefined( self._id_6AEF ) )
        self [[ self._id_6AEF ]]( self._id_2006 );

    _id_04D1::_id_23DA();
    _id_04D1::_id_A0FE();
    _id_04D1::_id_A19B();
    safeitemupdateicon();
    self._id_57A6 = 0;
    thread safeitembadtriggerwatch();

    if ( !var_0 )
        safe_flagphysicslaunch( ( 0, 0, 80 ) );
    else
        _id_04D1::_id_8740( "friendly", self._id_79AD _id_04FF::_id_45D0( "flagCatchPickupTime" ) );

    return 1;
}

safe_flagphysicslaunch( var_0, var_1 )
{
    var_2 = self._id_A582[0];
    var_2._id_6C43 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_3 = var_1.angles;
        var_2.angles = ( 0, var_3[1] + 250, 120 );
    }

    var_2 _meth_8272( var_2.origin, var_0 );
}

safe_flag_carrier_cleanup()
{
    if ( isdefined( self._id_2006 ) )
        self._id_2006 common_scripts\utility::_id_0615();
}

safe_store_players_grenades( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "drop_object" );

    while ( self _meth_8126() )
        waitframe();

    var_2 = var_0 _id_04FF::_id_45D0( "flagGrenadeWeapon" );

    if ( var_1 == "swf_tesla_gun_prop_01_war" )
        var_2 = "raid_carryflag_build_mp";
    else
        var_2 = "raid_carryflag_physics_mp";

    if ( var_0 _id_04FF::_id_45D0( "flagGrenadeThrowEnabled" ) )
    {
        if ( !isdefined( self._id_9426 ) )
            self._id_9426 = [];

        var_3 = spawnstruct();
        var_3.name = self _meth_834A();
        var_3._id_2420 = self getweaponammoclip( var_3.name, "right" );
        var_3._id_93AF = self getweaponammostock( var_3.name );
        self._id_9426["lethal_offhand"] = var_3;
        var_4 = spawnstruct();
        var_4.name = self getoffhandsecondaryclass();
        var_4._id_2420 = self getweaponammoclip( var_4.name, "right" );
        var_4._id_93AF = self getweaponammostock( var_4.name );
        self._id_9426["tactical_offhand"] = var_4;

        if ( var_3.name != "none" )
            self takeweapon( var_3.name );

        if ( var_4.name != "none" )
            self takeweapon( var_4.name );

        self _meth_8349( var_2 );
        self giveweapon( var_2 );
        self setweaponammoclip( var_2, 1, "right" );
        self setweaponammostock( var_2, 1 );
    }
    else
        self giveweapon( var_2 );
}

safe_restore_players_grenades( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait( var_1 );

    var_2 = var_0 _id_04FF::_id_45D0( "flagPickupWeapon" );

    if ( var_2 != "noWeapSwitch" && self _meth_8319( var_2 ) )
        self takeweapon( var_2 );

    var_3 = var_0 _id_04FF::_id_45D0( "flagGrenadeWeapon" );

    if ( self _meth_8319( var_3 ) )
        self takeweapon( var_3 );
    else if ( self _meth_8319( "raid_carryflag_physics_mp" ) )
        self takeweapon( "raid_carryflag_physics_mp" );
    else if ( self _meth_8319( "raid_carryflag_build_mp" ) )
        self takeweapon( "raid_carryflag_build_mp" );

    if ( var_0 _id_04FF::_id_45D0( "flagGrenadeThrowEnabled" ) == 0 )
        return;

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

safe_isvalidflaggrenade( var_0 )
{
    switch ( var_0 )
    {
        case "raid_carryflag_build_mp":
        case "raid_carryflag_physics_mp":
        case "raid_carryflag_mp":
            return 1;
        default:
            return 0;
    }
}

safe_flagfxstart()
{
    if ( !safe_flagtrailfxactive() )
    {
        var_0 = self._id_A582[0];
        var_1 = self._id_501F;
        _func_147( common_scripts\utility::_id_44F5( "objective_flag_trail" ), var_0, "tag_origin" );
        self._id_3C95 = 1;
        thread safe_startglowwhenatrest();
    }
}

safe_startglowwhenatrest()
{
    self endon( "picked_up" );
    self endon( "reset" );
    self endon( "death" );
    var_0 = self._id_A582[0];
    var_0 waittill( "physics_impact", var_1, var_2, var_3, var_4 );

    if ( isdefined( level.ongascanphysics ) )
        var_0 thread [[ level.ongascanphysics ]]();

    if ( safe_flagtrailfxactive() )
    {
        _func_148( common_scripts\utility::_id_44F5( "objective_flag_trail" ), var_0, "tag_origin" );
        self._id_3C95 = 0;
    }

    var_0 waittill( "physics_finished" );
    _id_04D1::_id_8740( "friendly", self._id_79AD _id_04FF::_id_45D0( "droppedFlagPickupTime" ) );
    _func_147( common_scripts\utility::_id_44F5( "objective_flag_glow" ), var_0, "tag_origin" );
    self._id_3C84 = 1;
}

safe_flagfxstop()
{
    var_0 = self._id_A582[0];

    if ( safe_flagtrailfxactive() )
        _func_148( common_scripts\utility::_id_44F5( "objective_flag_trail" ), var_0, "tag_origin" );

    if ( safe_flagglowfxactive() )
    {
        var_1 = self._id_501F;
        _func_149( common_scripts\utility::_id_44F5( "objective_flag_glow" ), var_0, "tag_origin" );
    }

    self._id_3C84 = 0;
    self._id_3C95 = 0;
}

safe_flagglowfxactive()
{
    return isdefined( self._id_3C84 ) && self._id_3C84;
}

safe_flagtrailfxactive()
{
    return isdefined( self._id_3C95 ) && self._id_3C95;
}

safe_updatefueldepotonpickup( var_0, var_1 )
{
    var_0 endon( "death" );
    var_2 = _id_04FF::_id_6937( self._id_695A );
    level endon( var_2 );
    var_3 = var_0._id_982E;

    for (;;)
    {
        var_3 waittill( "flag_pickup", var_4 );

        if ( var_1 )
        {
            var_0 notify( "showToTeam" );
            var_0 _meth_805C();
        }
        else
            var_0 _id_0502::_id_8C20();

        var_3 waittill( "flag_return" );

        if ( var_1 )
        {
            var_0 _id_0502::_id_8C21( game["attackers"] );
            continue;
        }

        var_0 _id_0502::_id_8C21( game["defenders"] );
    }
}

safe_relayobjectivemodel( var_0 )
{
    var_0 _meth_805C();
    _id_04FF::_id_6983( self._id_695A );

    if ( !_id_04FF::_id_45D0( "objModelDissappearsOnPickup" ) )
    {
        var_0 thread _id_0502::_id_8C21( game["attackers"] );
        thread safe_updatefueldepotonpickup( var_0, 1 );
    }
    else
    {
        self waittill( "active_safes_selected" );

        if ( common_scripts\utility::_id_0F79( self.activesafes, var_0._id_982E._id_982E ) )
        {
            var_0 thread _id_0502::_id_8C20();
            var_0 thread safe_updatehudoutline();
            thread safe_updateintelonpickup( var_0, 1 );
        }
    }

    _id_04FF::_id_6982( self._id_695A );
    var_0 delete();
}

safe_relaynonobjectivemodel( var_0 )
{
    _id_04FF::_id_6983( self._id_695A );
    var_0 _meth_805C();
    var_0 thread _id_0502::_id_8C21( game["defenders"] );
    thread safe_updatefueldepotonpickup( var_0, 0 );
    _id_04FF::_id_6982( self._id_695A );
    var_0 _meth_805B();
}

safe_updateintelonpickup( var_0, var_1 )
{
    var_0 endon( "death" );
    var_2 = _id_04FF::_id_6937( self._id_695A );
    level endon( var_2 );
    var_3 = var_0._id_982E;

    for (;;)
    {
        var_3 waittill( "flag_pickup", var_4 );

        if ( var_1 )
        {
            var_0 notify( "showToTeam" );
            var_0 _meth_805C();
        }
        else
            var_0 _id_0502::_id_8C20();

        var_3 waittill( "flag_return" );
        var_0 _id_0502::_id_8C20();
    }
}

safe_setoutline( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = game["attackers"];

    if ( !isdefined( var_0.outlinecolor ) )
        var_0.outlinecolor = 1;

    if ( var_1 == game["attackers"] )
        var_2 = 1;
    else
        var_2 = 2;

    var_0 _meth_8428( self );
    var_0 _meth_8427( self, var_2, 1 );
}

safe_updatehudoutline()
{
    self endon( "death" );
    self endon( "destroyed" );

    for (;;)
    {
        foreach ( var_1 in level.players )
            var_1 safe_setoutline( self, var_1.team );

        wait 3;
    }
}

safe_updatehudoutlineforcarrier( var_0 )
{
    self endon( "death" );
    self endon( "destroyed" );
    var_0 endon( "outline_disabled" );
    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    for (;;)
    {
        if ( var_0.team == game["attackers"] )
            var_0 safe_setoutline( self, var_0.team );

        wait 3;
    }
}

safe_disablehudoutlineforcarrier()
{
    self notify( "outline_disabled" );
    var_0 = getentarray( "deliveryZoneModel", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_8428( self );
}
