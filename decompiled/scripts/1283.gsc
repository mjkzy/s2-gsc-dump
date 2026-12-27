// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5282()
{
    level._id_79F0 = [];
    level._id_79F9 = [];
    level._id_79F9["ger_apc_sdkfz10_halftrack_mp"] = [];
    level._id_79F9["ger_apc_sdkfz10_halftrack_mp"]["turretWeapon"] = "turretweapon_ger_btry_flak38_mp";
    level._id_79F9["ger_apc_sdkfz10_halftrack_mp"]["model"] = "ger_btry_flak38_turret_gun";
    level._id_79F9["ger_apc_sdkfz10_halftrack_mp"]["tag"] = "tag_turret";
    level._id_79F9["ger_apc_sdkfz10_halftrack_mp"]["AIEnabled"] = 1;
    level._id_79F9["usa_apc_halftrack_mp"] = [];
    level._id_79F9["usa_apc_halftrack_mp"]["turretWeapon"] = "turretweapon_50cal_raid_mp";
    level._id_79F9["usa_apc_halftrack_mp"]["model"] = "turret_npc_usa_browning_50cal_tripod";
    level._id_79F9["usa_apc_halftrack_mp"]["tag"] = "tag_turret";
    level._id_79F9["usa_apc_halftrack_mp"]["AIEnabled"] = 1;
    level._id_79F9["usa_tank_sherman_mp"] = [];
    level._id_79F9["usa_tank_sherman_mp"]["turretWeapon"] = "turretweapon_tank_sherman_mp";
    level._id_79F9["usa_tank_sherman_mp"]["model"] = "usa_tank_sherman_coax_turret";
    level._id_79F9["usa_tank_sherman_mp"]["tag"] = "tag_turret_attach";
    level._id_79F9["usa_tank_sherman_mp"]["AIEnabled"] = 1;
    level._id_79F9["usa_tank_sherman_player"] = [];
    level._id_79F9["usa_tank_sherman_player"]["turretWeapon"] = "turretweapon_tank_sherman_mp";
    level._id_79F9["usa_tank_sherman_player"]["model"] = "usa_tank_sherman_coax_turret";
    level._id_79F9["usa_tank_sherman_player"]["tag"] = "tag_turret_attach";
    level._id_79F9["usa_tank_sherman_player"]["AIEnabled"] = 1;
    level._id_79F9["usa_tank_sherman_player_mp"] = level._id_79F9["usa_tank_sherman_player"];
    level._id_79F9["ger_tank_panzer_4_player_mp"]["turretWeapon"] = "turretweapon_tank_sherman_mp";
    level._id_79F9["ger_tank_panzer_4_player_mp"]["model"] = "ger_tank_panzer_iv_turret_mg";
    level._id_79F9["ger_tank_panzer_4_player_mp"]["tag"] = "TAG_TURRET_2";
    level._id_79F9["ger_tank_panzer_4_player_mp"]["AIEnabled"] = 1;
    level._id_79F9["ger_tank_king_tiger_mp"] = [];
    level._id_79F9["ger_tank_king_tiger_mp"]["turretWeapon"] = undefined;
    level._id_79F9["ger_tank_king_tiger_mp"]["model"] = undefined;
    level._id_79F9["ger_tank_king_tiger_mp"]["tag"] = undefined;
    level._id_79F9["ger_tank_king_tiger_mp"]["AIEnabled"] = 0;
    level._id_79F9["usa_fighter_thunderbolt_mp"] = [];
    level._id_79F9["usa_fighter_thunderbolt_mp"]["turretWeapon"] = undefined;
    level._id_79F9["usa_fighter_thunderbolt_mp"]["model"] = undefined;
    level._id_79F9["usa_fighter_thunderbolt_mp"]["tag"] = undefined;
    level._id_79F9["usa_fighter_thunderbolt_mp"]["AIEnabled"] = 0;
    level._id_79F9["ger_fighter_bf109_mp"] = [];
    level._id_79F9["ger_fighter_bf109_mp"]["turretWeapon"] = undefined;
    level._id_79F9["ger_fighter_bf109_mp"]["model"] = undefined;
    level._id_79F9["ger_fighter_bf109_mp"]["tag"] = undefined;
    level._id_79F9["ger_fighter_bf109_mp"]["AIEnabled"] = 0;
    level._id_79F4 = [];
    level._id_79F4["ger_apc_sdkfz10_halftrack_mp"] = 0;
    level._id_79F4["jeep_player_mp"] = 1;
    level._id_79F4["usa_apc_halftrack_mp"] = 0;
    level._id_79F4["usa_tank_sherman_mp"] = 0;
    level._id_79F4["usa_tank_sherman_player"] = 0;
    level._id_79F4["ger_tank_king_tiger_mp"] = 0;
    level._id_79F4["usa_fighter_thunderbolt_mp"] = 0;
    level._id_79F4["ger_fighter_bf109_mp"] = 0;
}

_id_2838( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = var_0.targetname;

    if ( !isdefined( var_6 ) )
        var_6 = "UNDEFINED";

    var_7 = undefined;

    if ( common_scripts\utility::_id_562E( var_0.use_original_classname ) )
        var_7 = var_0 _meth_8225();
    else if ( isdefined( var_5 ) && isplayer( var_5 ) )
        var_7 = _func_1E0( var_0.model, var_6, var_0._id_01C8, var_0.origin, var_0.angles, var_5 );
    else
        var_7 = _func_1E0( var_0.model, var_6, var_0._id_01C8, var_0.origin, var_0.angles );

    var_7._id_01C8 = var_0._id_01C8;
    var_7.maxhealth = 9000;
    var_7.health = 9000;
    var_7._id_006A = 0;
    var_7 _meth_82C3( 0 );

    if ( common_scripts\utility::_id_562E( level._id_79F4[var_0._id_01C8] ) )
        var_7 _id_A300();

    if ( isdefined( var_1 ) )
    {
        var_7 _meth_8253( var_1 );
        var_7.team = var_1;
    }
    else
    {
        var_7 _meth_8253( "axis" );
        var_7.team = "axis";
    }

    var_8 = level._id_79F0[var_0._id_01C8];

    if ( isdefined( var_8 ) )
        var_7._id_3400 = var_7 _id_1D62( var_8["turretWeapon"], var_8["model"], var_8["tag"] );

    var_9 = level._id_79F9[var_0._id_01C8];

    if ( isdefined( var_9 ) )
    {
        var_7._id_835F = var_7 _id_1D62( var_9["turretWeapon"], var_9["model"], var_9["tag"] );
        var_7._id_835F._id_5C04 = 0;
        var_7._id_5C03 = 0;
    }

    var_7 thread _id_A334();
    var_7 thread _id_A333();

    if ( var_2 )
    {
        if ( !isdefined( var_4 ) || !var_4 )
            var_7 makeusable();

        var_10 = var_7 _meth_8564();

        if ( var_10 != "plane" )
            var_7 thread _id_A90D();

        if ( isdefined( var_7._id_835F ) )
            var_7._id_835F thread _id_A914();
    }
    else
    {
        if ( var_7 _meth_85C3() != "none" || isdefined( var_7._id_3400 ) || isdefined( var_7._id_835F ) )
        {
            var_7 thread _id_9F8F();

            if ( var_7 _meth_85C3() != "none" )
                var_7 thread _id_A3FF();

            if ( isdefined( var_7._id_3400 ) && var_8["AIEnabled"] )
                var_7._id_3400 thread _id_9F9C();

            if ( isdefined( var_7._id_835F ) && var_9["AIEnabled"] )
                var_7._id_835F thread _id_9F9C();
        }

        var_7._id_A3F8 = _id_A3EE( var_0.target );

        if ( var_3 == 1 )
            var_7 thread _id_4816( 5, 1 );
        else
            var_7 thread _id_4816( 5, 0 );
    }

    if ( var_7.team == "axis" )
    {
        if ( !isdefined( level._id_148E ) )
            level._id_148E = [];

        level._id_148E = common_scripts\utility::_id_0F6F( level._id_148E, var_7 );
    }

    return var_7;
}

_id_A3F3()
{

}

_id_1D62( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_016( "misc_turret", self gettagorigin( var_2 ), var_0, 0 );
    var_4._id_01D1 = var_0;
    var_4 setmodel( var_1 );

    if ( !isdefined( var_3 ) || !var_3 )
    {
        var_4.angles = self _meth_8181( var_2 );
        var_4 _meth_8055( self, var_2, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_4 _id_9F53();
        var_4 _meth_806C( "auto_nonai" );
        var_4 _meth_80F9( undefined );
        var_4 _meth_8131();
        var_4 _meth_85A9( 0.0 );
    }
    else
    {
        var_4 linktosynchronizedparent( self, var_2, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_4 _meth_82C3( 0 );
        var_4 _meth_82C4( 0 );
        var_4 _meth_806C( "manual" );
        var_4 _meth_85A9( -45, 0 );
    }

    var_4.team = self.team;
    var_4.pers["team"] = self.team;
    var_4.isbucket = var_3;

    if ( level.teambased )
        var_4 _meth_8130( self.team );

    var_4 _meth_80FB( 0 );
    var_4._id_6E7A = self;
    var_4._id_5DBC = 1;
    var_4._id_A2C8 = self;
    var_4 _meth_80B3();
    return var_4;
}

_id_1D2F( var_0, var_1 )
{
    if ( !isdefined( level._id_A37A ) )
        level._id_A37A = [];

    if ( !isdefined( level._id_A37A[self._id_01C8] ) )
        level._id_A37A[self._id_01C8] = [];

    level._id_A37A[self._id_01C8][var_0] = var_1;
}

_id_A300()
{
    _id_1D2F( "tag_windshield_glass", 2 );
    _id_1D2F( "tag_windshield_area", 2 );
    _id_1D2F( "tag_lt_wiper", 1 );
    _id_1D2F( "tag_rt_wiper", 1 );
    _id_1D2F( "tag_grill", 2 );
    _id_1D2F( "tag_hood", 2 );
    _id_1D2F( "tag_bumper_f", 2 );
    _id_1D2F( "tag_subframe", 1 );
    _id_1D2F( "tag_lt_wheel_f", 1 );
    _id_1D2F( "tag_rt_wheel_f", 1 );
    _id_1D2F( "tag_lt_wheel_k", 1 );
    _id_1D2F( "tag_rt_wheel_k", 1 );
    _id_1D2F( "tag_lt_headlight", 1 );
    _id_1D2F( "tag_rt_headlight", 1 );
    _id_1D2F( "tag_signal_light", 2 );
    _id_1D2F( "tag_side_mirror", 2 );
    _id_1D2F( "tag_lt_fender_f", 2 );
    _id_1D2F( "tag_rt_fender_f", 2 );
    _id_1D2F( "tag_lt_fender_k", 2 );
    _id_1D2F( "tag_rt_fender_k", 2 );

    if ( !isdefined( level._id_A37A ) || !isdefined( level._id_A37A[self._id_01C8] ) )
        return;

    if ( !isdefined( self._id_29AC ) )
        self._id_29AC = [];

    foreach ( var_4, var_1 in level._id_A37A[self._id_01C8] )
    {
        if ( !isdefined( self._id_29AC[var_4] ) )
            self._id_29AC[var_4] = [];

        self._id_29AC[var_4] = 0;

        for ( var_2 = 1; var_2 <= var_1; var_2++ )
        {
            var_3 = var_4 + var_2;
            self _meth_8050( var_3 );
        }
    }
}

_id_4466()
{
    var_0 = ( 0, 0, 72 );
    var_1 = ( 0, 0, 60 );
    var_2 = ( 0, 0, 40 );

    if ( level.players.size == 0 )
        return undefined;

    var_3 = [];
    var_4 = [];

    foreach ( var_6 in level.players )
    {
        if ( !var_6._id_00CE && var_6.sessionstate != "spectator" )
            var_4[var_4.size] = var_6;

        if ( isdefined( var_6._id_9EDD ) && !var_6._id_56A3 && isdefined( var_6._id_9EDD._id_006A ) && var_6._id_9EDD._id_006A < var_6._id_9EDD.maxhealth )
            var_3[var_3.size] = var_6._id_9EDD;

        if ( isdefined( var_6._id_0A2E ) )
            var_3[var_3.size] = var_6._id_0A2E;
    }

    var_8 = 500000000;
    var_9 = undefined;

    foreach ( var_6 in var_4 )
    {
        var_11 = distancesquared( var_6.origin, self.origin );

        if ( var_11 < var_8 )
        {
            if ( _func_07F( var_6.origin + var_0, self.origin + var_1, 0, self ) )
            {
                var_8 = var_11;
                var_9 = var_6;
            }
        }
    }

    if ( isdefined( var_9 ) )
        return var_9;

    var_8 = 500000000;

    foreach ( var_14 in var_3 )
    {
        var_11 = distancesquared( var_14.origin, self.origin );

        if ( var_11 < var_8 )
        {
            var_15 = var_14.origin;

            if ( isdefined( var_14.issentry ) && var_14.issentry )
                var_15 = var_15 + var_2;

            if ( _func_07F( var_15, self.origin + var_2, 0, self, var_14 ) )
            {
                var_8 = var_11;
                var_9 = var_14;
            }
        }
    }

    return var_9;
}

_id_9F8F()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        var_0 = _id_4466();

        if ( !isdefined( self._id_A6EE ) && isdefined( var_0 ) )
        {
            if ( self _meth_85C3() != "none" )
                self _meth_825C( var_0, ( 0, 0, 0 ) );

            self._id_9828 = var_0;
        }
        else
        {
            if ( self _meth_85C3() != "none" )
                self _meth_825D();

            self._id_9828 = undefined;
        }

        wait 0.1;
    }
}

_id_9F9C()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( isdefined( self._id_6E7A._id_9828 ) )
        {
            var_0 = self gettagorigin( "TAG_AIM" );
            var_1 = self _meth_8181( "TAG_AIM" );
            var_2 = anglestoforward( var_1 );
            var_3 = vectornormalize( self._id_6E7A._id_9828.origin - var_0 );
            var_4 = vectordot( var_2, var_3 );

            if ( var_4 > 0.9 )
                self _meth_80D5();
            else
                self _meth_80D6();
        }
        else
            self _meth_80D6();

        waitframe();
    }
}

_id_A3FF()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( isdefined( self._id_9828 ) && self _meth_8222() )
        {
            var_0 = self gettagorigin( "TAG_AIM" );
            var_1 = self _meth_8181( "TAG_AIM" );
            var_2 = anglestoforward( var_1 );
            var_3 = vectornormalize( self._id_9828.origin - var_0 );
            var_4 = vectordot( var_2, var_3 );

            if ( var_4 > 0.9 )
                self _meth_8263();
        }

        waitframe();
    }
}

_id_A334()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "vehicle_mount", var_0 );

        if ( isdefined( var_0 ) && isdefined( var_0.team ) )
            common_scripts\utility::_id_5FA9( var_0.team );
    }
}

_id_A333()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "vehicle_dismount", var_0 );

        if ( isdefined( self._id_835F ) )
        {
            var_1 = self._id_835F _meth_80E2();

            if ( isdefined( var_1 ) )
                continue;
        }

        self _meth_8135();
    }
}

_id_9F53()
{
    self.damagecallback = ::_id_9F28;
    self _meth_82C3( 1 );
    self _meth_849F( 1 );
}

_id_9F28( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    self._id_6E7A notify( "damage", var_2, var_1, var_7, var_6, var_4, undefined, undefined, var_11, var_3, var_5 );
}

_id_A3EE( var_0 )
{
    var_0 = _func_18E( var_0, "targetname" );
    var_1 = [ var_0 ];
    var_2 = var_0;

    for (;;)
    {
        if ( isdefined( var_2.target ) )
        {
            var_3 = _func_18E( var_2.target, "targetname" );
            var_1[var_1.size] = var_3;
            var_2 = var_3;
            continue;
        }

        break;
    }

    return var_1;
}

_id_4816( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "stop_path" );
    self endon( "death" );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    for ( var_2 = 0; var_2 < self._id_A3F8.size; var_2++ )
    {
        self._id_66CA = self._id_A3F8[var_2];
        self _meth_8224( self._id_66CA.origin, var_0 );

        while ( _func_0E1( self.origin, self._id_66CA.origin ) > 64 )
            waitframe();
    }

    if ( var_1 )
        thread _id_4816( var_0, 1 );
    else
        self _meth_8280( 0, 10, 10 );
}

_id_A90D()
{
    level endon( "game_ended" );
    var_0 = "";

    while ( var_0 != "death" )
    {
        var_1 = undefined;

        if ( !isdefined( self _meth_8251() ) )
        {
            var_2 = common_scripts\utility::_id_A717( "vehicle_mount", "turret_mount_from_ground", "death" );
            var_0 = var_2[0];

            if ( var_0 == "death" )
                return;

            var_1 = var_2[1];
        }
        else
        {
            var_0 = "vehicle_mount_from_gunner";
            var_1 = self _meth_8251();
        }

        if ( var_0 == "vehicle_mount" )
        {
            if ( self _meth_85C3() != "none" )
            {
                if ( isdefined( level.vehicleweapon_fire_mode ) && level.vehicleweapon_fire_mode == "SCRIPT" )
                    thread _id_A915();
            }

            if ( isdefined( self._id_3400 ) )
            {
                self._id_3400._id_0117 = var_1;
                self._id_3400 _meth_8093( var_1 );
            }

            if ( isdefined( self._id_835F ) )
            {
                if ( common_scripts\utility::_id_562E( self._id_835F.isbucket ) )
                    var_1 _id_0502::replacehintstringclient( &"RAIDS_USE_TANK_MG_FROM_GROUND", &"RAIDS_USE_TANK_MG_FROM_DRIVER" );
                else
                    self._id_835F makeusable();

                var_1 _meth_82E1( "switch_seats_driver", "-actionslot 2" );
                var_1 thread _id_A912( self );
            }

            if ( !_func_1EF( var_1 ) )
                var_1 _meth_8003();

            var_1 _meth_833E( ( 15, self.angles[1], 0 ) );

            if ( isdefined( self.mountcallback ) )
                self [[ self.mountcallback ]]( var_1 );

            var_0 = common_scripts\utility::_id_A715( "vehicle_dismount", "death" );

            if ( !isdefined( var_1 ) && !isdefined( self ) )
                return;

            if ( isdefined( self.dismountcallback ) )
                self [[ self.dismountcallback ]]( var_1 );
        }

        if ( !isdefined( self._id_9567 ) )
        {
            if ( isdefined( self._id_3400 ) && !common_scripts\utility::_id_562E( self._id_835F.isbucket ) )
            {
                self._id_3400._id_0117 = undefined;
                var_1 _meth_80E0( self._id_3400 );
            }

            if ( !_func_1EF( var_1 ) )
                var_1 _meth_8004();

            if ( isdefined( self._id_835F ) )
                self notify( "kill_switch_seats_driver" );
        }
        else
        {
            self._id_9567 = undefined;

            if ( common_scripts\utility::_id_562E( self._id_835F.isbucket ) )
                var_1 _meth_8004();
        }

        if ( isdefined( self._id_835F ) )
        {
            if ( common_scripts\utility::_id_562E( self._id_835F.isbucket ) )
                var_1 _id_0502::replacehintstringclient( &"RAIDS_USE_TANK_MG_FROM_GROUND", undefined );
            else
                self._id_835F _meth_80B3();

            var_1 _meth_84A7( "switch_seats_driver", "-actionslot 2" );
        }
    }
}

_id_A914()
{
    self endon( "end_watchForSecondPlayerUsage" );
    level endon( "game_ended" );
    var_0 = "";

    for ( var_1 = undefined; var_0 != "death"; self._id_9568 = undefined )
    {
        var_0 = common_scripts\utility::_id_A715( "turretownerchange", "death" );

        if ( isalive( self ) )
            var_2 = self _meth_80E2();
        else
            var_2 = undefined;

        if ( isdefined( var_1 ) )
        {
            if ( !isdefined( self._id_9568 ) )
            {
                var_1 _meth_8004();
                self notify( "kill_switch_seats_gunner" );
            }

            var_1 _meth_84A7( "switch_seats_gunner", "-actionslot 2" );
        }

        if ( isdefined( var_2 ) )
        {
            if ( !common_scripts\utility::_id_562E( self.isbucket ) )
                var_2 _meth_8003();

            var_2 _meth_82E1( "switch_seats_gunner", "-actionslot 2" );
            var_2 thread _id_A913( self );

            if ( isdefined( self._id_6E7A ) )
                self._id_6E7A common_scripts\utility::_id_5FA9( var_2.team );
        }
        else if ( isdefined( self._id_6E7A ) )
        {
            var_3 = self._id_6E7A _meth_8251();

            if ( !isdefined( var_3 ) )
                self._id_6E7A _meth_8135();
        }

        var_1 = var_2;
    }
}

_id_A912( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "kill_switch_seats_driver" );
    self waittill( "switch_seats_driver" );

    if ( !0 && isdefined( var_0._id_835F _meth_80E2() ) )
        thread _id_A912( var_0 );
    else
    {
        while ( isdefined( var_0._id_835F _meth_80E2() ) && var_0._id_835F._id_5C04 < gettime() - 5000 )
        {
            var_0._id_5C03 = gettime();
            self waittill( "switch_seats_driver" );
        }

        if ( isdefined( var_0._id_835F _meth_80E2() ) )
        {
            var_1 = var_0._id_835F _meth_80E2();
            var_0 _id_9538( self, var_0._id_835F _meth_80E2() );
            var_0._id_835F notify( "kill_switch_seats_gunner" );
            return;
        }

        var_0._id_9567 = 1;
        self _meth_80F4();

        if ( isdefined( var_0._id_3400 ) )
            self _meth_80E0( var_0._id_3400 );

        var_0._id_835F _meth_8093( self );
        var_0._id_5C03 = 0;
        var_0._id_835F._id_5C04 = 0;
        waittillframeend;

        if ( isdefined( var_0._id_835F.mountcallback ) )
            var_0._id_835F [[ var_0._id_835F.mountcallback ]]( self );

        var_0._id_835F notify( "turret_mount_from_driver", self );
    }
}

_id_A913( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "kill_switch_seats_gunner" );
    self waittill( "switch_seats_gunner" );

    if ( !0 && isdefined( var_0._id_6E7A _meth_8251() ) )
        thread _id_A913( var_0 );
    else
    {
        while ( isdefined( var_0._id_6E7A _meth_8251() ) && var_0._id_6E7A._id_5C03 < gettime() - 5000 )
        {
            var_0._id_5C04 = gettime();
            self waittill( "switch_seats_gunner" );
        }

        if ( isdefined( var_0._id_6E7A _meth_8251() ) )
        {
            var_0._id_6E7A _id_9538( var_0._id_6E7A _meth_8251(), self );
            var_0._id_6E7A notify( "kill_switch_seats_driver" );
            return;
        }

        var_0._id_9568 = 1;
        self _meth_80E0( var_0 );
        waittillframeend;
        self _meth_80F3( var_0._id_6E7A );
        self _meth_808C();
        var_0._id_5C04 = 0;
        var_0._id_6E7A._id_5C03 = 0;
        _id_0502::replacehintstringclient( &"RAIDS_USE_TANK_MG_FROM_GROUND", undefined );
    }
}

_id_9538( var_0, var_1 )
{
    self._id_9567 = 1;
    self._id_835F._id_9568 = 1;
    var_0 _meth_80F4();
    var_0 _meth_80E0( self._id_3400 );
    var_1 _meth_80E0( self._id_835F );
    var_1 _meth_80F3( self );
    self._id_835F _meth_8093( var_0 );
    self._id_5C03 = 0;
    self._id_835F._id_5C04 = 0;
}

_id_A915()
{
    level endon( "game_ended" );
    self endon( "vehicle_dismount" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "turret_fire" );
        self _meth_8263();
    }
}

initscriptedtanktargeting()
{
    if ( !isdefined( level._id_A3FB ) )
        level._id_A3FB = [];

    level._id_A3FB["aimAtTarget"] = ::_id_9784;
    level._id_A3FB["fireAtTarget"] = ::_id_97B9;
}

_id_9784( var_0, var_1 )
{
    var_2 = var_0;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    if ( !isdefined( self._id_0B70 ) )
    {
        self._id_0B70 = [];
        thread _id_9785();
    }

    if ( self._id_01C7 == "reverse" )
    {
        if ( self._id_0B70.size > 0 && self._id_0B70[self._id_0B70.size - 1] == var_2 )
        {
            self._id_0B70 = common_scripts\utility::_id_0F9A( self._id_0B70, self._id_0B70.size - 1 );
            self notify( "tank_aim_update" );
        }
    }
    else
    {
        self._id_0B70[self._id_0B70.size] = var_2;
        self notify( "tank_aim_update" );
    }
}

_id_9785()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "tank_aim_update" );

        if ( isdefined( self._id_3BD5 ) )
        {
            self._id_9734 = 0;
            continue;
        }

        if ( self._id_0B70.size == 0 )
        {
            self._id_9734 = 0;
            continue;
        }

        var_0 = self._id_0B70[self._id_0B70.size - 1];

        if ( var_0 == "" || var_0 == "none" )
        {
            self._id_9734 = 0;
            continue;
        }

        if ( var_0 == "clear" )
        {
            self._id_9734 = 0;
            self _meth_825D();
            continue;
        }

        var_1 = common_scripts\utility::_id_46B5( var_0, "script_linkname" );

        if ( !isdefined( var_1 ) )
        {
            self._id_9734 = 0;
            continue;
        }

        self._id_9734 = 1;
        self _meth_825B( var_1.origin );
    }
}

_id_97B9( var_0, var_1 )
{
    var_2 = var_1;

    if ( !isdefined( level._id_4B9C ) )
        level._id_4B9C = [];

    if ( isdefined( level._id_4B9C[var_2] ) )
        return;

    level._id_4B9C[var_2] = 1;

    if ( !isdefined( self._id_3C3A ) )
        self._id_3C3A = [];

    self._id_3C3A[self._id_3C3A.size] = var_2;
    thread _id_97C3();
}

_id_97C3()
{
    var_0 = 1.0;
    var_1 = 0.1;
    var_2 = 1.0;
    self endon( "death" );
    var_3 = self._id_01C8 == "ger_tank_king_tiger_mp_snow";

    if ( self._id_3C3A.size == 0 )
    {
        self._id_3BD5 = undefined;
        self _meth_825D();
        self notify( "tank_aim_update" );
        return;
    }

    if ( isdefined( self._id_3BD5 ) )
        return;

    var_4 = self._id_3C3A[0];
    self._id_3C3A = common_scripts\utility::_id_0F9A( self._id_3C3A, 0 );
    var_5 = common_scripts\utility::_id_46B5( var_4, "script_linkname" );

    if ( !isdefined( var_5 ) )
    {
        thread _id_97C3();
        return;
    }

    self._id_3BD5 = var_4;
    self._id_9734 = 1;
    self _meth_825B( var_5.origin );
    var_6 = undefined;

    if ( var_3 )
        var_6 = _id_04F3::_id_79CC( "tiger_turret_spin_lp", self );

    while ( !_id_57FA( var_5.origin ) )
        waitframe();

    if ( var_3 )
    {
        _id_04F3::_id_79D0( var_6, 0.05 );
        _id_04F3::_id_79CC( "tiger_turret_stop", self );
    }

    wait( var_0 );
    _id_3C22( self );
    wait( var_1 );

    if ( isdefined( level.tanktargethitfunc ) )
        level thread [[ level.tanktargethitfunc ]]( var_4 );

    wait( var_2 );
    self._id_3BD5 = undefined;
    self._id_9734 = 0;

    if ( var_3 )
    {
        var_6 = _id_04F3::_id_79CC( "tiger_turret_spin_lp", self );
        maps\mp\_utility::_id_2CED( 1.8, _id_04F3::_id_79D0, var_6, 0.05 );
        maps\mp\_utility::_id_2CED( 1.8, _id_04F3::_id_79CC, "tiger_turret_stop", self );
    }

    thread _id_97C3();
}

_id_57FA( var_0 )
{
    var_1 = self gettagorigin( "tag_flash" );
    var_2 = var_0 - var_1;
    var_2 = vectornormalize( var_2 );
    var_3 = self _meth_8181( "tag_flash" );
    var_3 = anglestoforward( var_3 );

    if ( vectordot( var_2, var_3 ) > 0.99 )
        return 1;

    return 0;
}

_id_3C22( var_0 )
{
    _func_147( common_scripts\utility::_id_44F5( "us_tank_sherman_muzzle" ), var_0, "tag_flash" );
    var_0 _meth_8263();
}

bomber_healthbar_update( var_0, var_1 )
{
    if ( isplayer( var_0 ) )
    {
        var_2 = var_1 getentitynumber();

        if ( !isdefined( var_0.lasttarget ) || var_2 != var_0.lasttarget )
        {
            var_0 notify( "bomber_target_changed" );
            var_0 _meth_82FF( "ui_raid_vehicle_target_ent_num", var_2 );
            var_0.lasttarget = var_2;
            var_0.lasttargethealth = undefined;
            thread watch_bomber_health( var_0, var_1 );
        }

        var_0 notify( "bomber_damage_dealt" );
        thread watch_player_target_timeout( var_0, var_1 );
    }
}

watch_bomber_health( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "bomber_target_changed" );

    for (;;)
    {
        if ( !isdefined( var_1 ) )
            return;

        var_2 = var_1.health / var_1.maxhealth;

        if ( var_2 < 0 )
            var_2 = 0;

        if ( !isdefined( var_0.lasttargethealth ) || _func_0AE( var_0.lasttargethealth - var_2 ) >= 0.01 )
        {
            var_0.lasttargethealth = var_2;
            var_0 _meth_82FF( "ui_raid_vehicle_target_health_percent", var_2 );
        }

        if ( var_1.health <= 0 )
            return;

        waitframe();
    }
}

watch_player_target_timeout( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "bomber_target_changed" );
    var_0 endon( "bomber_damage_dealt" );
    wait 5.0;
    clear_player_target( var_0 );
}

clear_player_target( var_0 )
{
    var_0.lasttarget = undefined;
    var_0.lasttargethealth = undefined;
    var_0 _meth_82FF( "ui_raid_vehicle_target_ent_num", -1 );
}
