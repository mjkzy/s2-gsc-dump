// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    thread _id_257F();
    _id_5260();
    _id_51D8();
    _id_02F2::_id_524C();
    _id_5C22();
    _id_5C18();
    _id_27A3();
    _id_7649();
    _id_7BD2();
    _id_02F0::_id_8014( "sndentity" );
}

_id_257F()
{

}

_id_5260()
{

}

init_plane_data()
{
    self._id_11CB = spawnstruct();
    self._id_11CB._id_0CAC = 0;
    self._id_11CB._id_0863 = 0;
    self._id_11CB.p47_throttle_pitch = 1.0;
    self._id_11CB.p47_throttle_on = 0;
    self._id_11CB.p47_brake_on = 0;
    self._id_11CB._id_AA3E = 0;
    self._id_11CB.acceleration_vol_boost = 0;
    self._id_11CB.acceleration_start_sounds_on = 1;
}

_id_51D8()
{
    level._id_9B88 = 0;
    level._id_14CB = [ "bulge_b17_death_01", "bulge_b17_death_02", "bulge_b17_death_03", "bulge_b17_death_04", "bulge_b17_death_05" ];
    level._id_14CC = [ "bulge_b17_death_by_01", "bulge_b17_death_by_02", "bulge_b17_death_by_03", "bulge_b17_death_by_04", "bulge_b17_death_by_05" ];
    level._id_7252 = [ "bulge_player_death_spin_close_1", "bulge_player_death_spin_close_2", "bulge_player_death_spin_close_3", "bulge_player_death_spin_close_4" ];
    level._id_72F7 = [ "blg_player_p47_collision1", "blg_player_p47_collision2", "blg_player_p47_collision3", "blg_player_p47_collision4", "blg_player_p47_collision5" ];
}

_id_5C22()
{

}

_id_5C18()
{

}

_id_27A3()
{
    level._id_11CB._id_37EE = [];
    level._id_11CB._id_37EE["example_envelop"] = [ [ 0.0, 0.0 ], [ 0.082, 0.426 ], [ 0.238, 0.736 ], [ 0.408, 0.844 ], [ 0.756, 0.953 ], [ 1.0, 1.0 ] ];
}

_id_7649()
{

}

_id_7BD2()
{

}

_id_65B0( var_0, var_1 )
{
    thread _id_65B2( var_0, var_1 );
}

_id_65B2( var_0, var_1 )
{

}

_id_6DD0()
{

}

_id_6DD1()
{

}

_id_6DBE()
{
    var_0 = self _meth_8251();

    if ( !isdefined( var_0 ) )
        return;

    self endon( "death" );
    var_0 endon( "death" );
    thread _id_62E3();
    var_1 = -80000;
    var_2 = ( 0, 50, 0 );
    var_3 = _id_02F2::_id_8004( "blg_p47_engine_plr_lp", "stop_p47_sounds", 0.5, 0.5, 0, var_2, "prop" );
    var_4 = _id_02F2::_id_8004( "blg_p47_dive_tone_lp", "stop_p47_sounds", 0.5, 0.5, 0, var_2, "prop" );
    var_5 = _id_02F2::_id_8004( "blg_p47_wind_tail_lp", "stop_p47_sounds", 0.5, 0.5, 0, var_2, "prop" );
    var_6 = 1.0;
    var_4 thread _id_31E3( "diving" );
    var_3 thread _id_31E3( "normal" );
    var_5 thread _id_AA26();
    thread _id_31CE();
    thread _id_6DCD();
    thread _id_1585();
    thread _id_AA3E();
    thread _id_31D8();
    self notify( "aud_throttle_start" );
}

_id_AA26()
{
    if ( !isdefined( self ) )
        return;

    var_0 = self _meth_83F2();

    if ( !isdefined( var_0 ) )
        return;

    var_1 = var_0 _meth_8251();

    if ( !isdefined( var_1 ) )
        return;

    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_2 = 0.05;

    while ( isdefined( var_0 ) == 1 )
    {
        var_3 = var_0.angles[0];

        if ( var_3 > 180 )
            var_3 = _func_0AE( var_3 - 360 );

        var_4 = _id_02EF::_id_8086( var_3, 40.0, 70.0, 0.0, 1.0 );

        if ( var_0._id_11CB.p47_throttle_on )
            var_4 = var_4 + 0.5;

        var_4 = clamp( var_4, 0, 1 );
        _id_02EF::_id_8AAF( var_4, var_2, "easeinout" );
        wait( var_2 );
    }
}

_id_7ED5()
{

}

_id_6FFF()
{

}

_id_1585()
{
    var_0 = self _meth_8251();

    if ( !isdefined( var_0 ) )
        return;

    if ( _func_1EF( var_0 ) )
        return;

    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_1 = 0.05;
    var_2 = 0;
    var_3 = 0;
    var_4 = 5;
    var_5 = 20;
    var_6 = 4;
    var_7 = 19;
    var_8 = 45;
    var_9 = 40;
    var_10 = 40;
    var_11 = 100;
    var_12 = 100;
    var_13 = 0;
    var_14 = 0;
    var_15 = 0;
    var_16 = undefined;
    var_17 = [ "blg_p47_banking1", "blg_p47_banking2", "blg_p47_banking3", "blg_p47_banking4" ];
    var_18 = [ "blg_p47_banking_end1", "blg_p47_banking_end2", "blg_p47_banking_end3", "blg_p47_banking_end4", "blg_p47_banking_end5" ];

    while ( isdefined( self ) == 1 )
    {
        var_19 = _func_0AE( self.angles[2] );
        var_20 = _func_0AE( self.angles[0] );
        var_21 = var_0 _meth_82F9()[0];

        if ( var_20 > 180 )
            var_20 = _func_0AE( var_20 - 360 );

        var_22 = _id_02EF::_id_8086( var_19, var_4, var_9, 0.0, 1 );
        var_23 = _id_02EF::_id_8086( var_20, var_5, var_10, 0.0, 1 );
        var_24 = max( var_22, var_23 );
        var_25 = _id_02EF::_id_8086( var_24, 0.0, 1.0, 1.0, 1.25992 );

        if ( var_19 >= var_4 && var_2 == 0 && self._id_11CB._id_0863 == 0 )
        {
            var_26 = _id_02EF::_id_42DD( var_17, "rolling_aliases", 2 );
            self._id_11CB._id_05C4 = _id_02F2::_id_8001( var_26, "stop_rolling_sound", 0, 1 );
            thread _id_7ED5();
            var_2 = 1;
            var_12 = 0;
        }
        else if ( var_19 < var_6 && var_2 == 1 )
        {
            var_2 = 0;
            self notify( "stop_rolling_sound" );
        }

        if ( var_19 > var_8 && var_21 <= -0.9 )
        {
            var_15 = 1;
            var_13 = 0;
            var_0 _id_02F2::_id_8A9D( "bulge_dogfight_hard_bank" );
        }
        else if ( var_19 <= var_8 && var_15 == 1 )
        {
            var_27 = _id_02EF::_id_42DD( var_18, "rolling_end_aliases", 3 );
            var_16 = _id_02F2::_id_8001( var_27, "stop_rolling_end_sound" );
            var_15 = 0;
            var_0 _id_02F2::_id_8A9F( "bulge_dogfight_hard_bank" );
        }

        var_13++;
        var_12++;

        if ( var_12 > 90 )
        {

        }

        if ( var_20 >= var_5 && var_3 == 0 && self._id_11CB._id_0863 == 0 )
        {
            var_28 = _id_02EF::_id_42DD( var_17, "pitching_aliases", 2 );
            self._id_11CB._id_05C3 = _id_02F2::_id_8001( var_28, "stop_pitching_sound", 0, 1 );
            thread _id_6FFF();
            self notify( "stop_accelerate_sound" );
            var_3 = 1;
            var_11 = 0;
            var_0 _id_02F2::_id_8A9D( "bulge_dogfight_pitching", 0.6 );
        }
        else if ( var_20 < var_7 && var_3 == 1 )
        {
            var_3 = 0;
            self notify( "stop_pitching_sound" );
            var_0 _id_02F2::_id_8A9F( "bulge_dogfight_pitching", 0.6 );
        }

        var_11++;

        if ( var_11 > 90 )
        {

        }

        if ( isdefined( self._id_11CB._id_05C4 ) )
        {
            self._id_11CB._id_05C4 _id_02EF::_id_8AAF( var_22, var_1, "easein" );
            self._id_11CB._id_05C4 _id_02EF::_id_8AAC( var_25, var_1, "easein" );

            if ( var_22 == 0 )
            {
                self notify( "stop_rolling_sound" );
                var_2 = 0;
            }
        }

        if ( isdefined( self._id_11CB._id_05C3 ) )
        {
            self._id_11CB._id_05C3 _id_02EF::_id_8AAF( var_23, var_1, "easein" );
            self._id_11CB._id_05C3 _id_02EF::_id_8AAC( var_25, var_1, "easein" );

            if ( var_23 == 0 )
            {
                self notify( "stop_pitching_sound" );
                var_0 _id_02F2::_id_8A9F( "bulge_dogfight_pitching", 0.6 );
                var_3 = 0;
            }
        }

        if ( self._id_11CB._id_0863 == 1 )
        {
            self notify( "stop_pitching_sound" );
            self notify( "stop_rolling_sound" );
        }

        wait( var_1 );
    }
}

_id_62E3()
{
    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_0 = self.origin[2];

    while ( isdefined( self ) == 1 )
    {
        var_1 = self.origin[2];
        self._id_11CB._id_0CAC = var_1 - var_0;
        var_0 = var_1;
        waitframe();
    }
}

getnormalizedcameramovement_hack()
{
    if ( !isdefined( self.eyeangles_prev_timestamp ) || gettime() == self.eyeangles_prev_timestamp )
    {
        self.eyeangles_prev_timestamp = gettime();
        self.eyeangles_prev = self _meth_8566();
    }

    var_0 = self _meth_8566() - self.eyeangles_prev;
    return var_0;
}

_id_31E3( var_0 )
{
    if ( !isdefined( self ) )
        return;

    var_1 = self _meth_83F2();

    if ( !isdefined( var_1 ) )
        return;

    var_2 = var_1 _meth_8251();

    if ( !isdefined( var_2 ) )
        return;

    if ( _func_1EF( var_2 ) )
        return;

    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_3 = 0.05;
    var_4 = 1.0;
    var_5 = [ 0, 0, 0, 0 ];
    var_6 = [ 0.01, 0.08, 0.03, 0.08 ];
    var_7 = 0.0;
    var_8 = 1.0;
    var_9 = 0.01;
    var_10 = 0;

    while ( isdefined( var_1 ) == 1 )
    {
        var_11 = var_2 getnormalizedcameramovement_hack()[0];
        var_12 = var_2 getnormalizedcameramovement_hack()[1];

        for ( var_13 = 0; var_13 < 2; var_13++ )
        {
            if ( var_5[var_13] < var_11 )
            {
                var_5[var_13] = var_5[var_13] + var_6[var_13];
                continue;
            }

            if ( var_5[var_13] > var_11 )
                var_5[var_13] = var_5[var_13] - var_6[var_13];
        }

        var_14 = _func_0AE( _func_0AE( var_5[0] ) - _func_0AE( var_5[1] ) );

        if ( var_14 < var_9 )
            var_14 = 0.0;

        for ( var_13 = 2; var_13 < 4; var_13++ )
        {
            if ( var_5[var_13] < var_12 )
            {
                var_5[var_13] = var_5[var_13] + var_6[var_13];
                continue;
            }

            if ( var_5[var_13] > var_12 )
                var_5[var_13] = var_5[var_13] - var_6[var_13];
        }

        var_15 = _func_0AE( _func_0AE( var_5[2] ) - _func_0AE( var_5[3] ) );

        if ( var_15 < var_9 )
            var_15 = 0.0;

        var_7 = clamp( var_14 + var_15, 0.0, 1.0 );
        var_7 = _id_02EF::_id_8086( var_7, 0.0, 1.0, 0.4, 0.6 );
        var_16 = _id_02EF::_id_8086( _func_0AE( var_1.angles[2] ), 0.0, 100.0, 0.0, 1.0 );
        var_16 = clamp( var_16, 0, 1 );

        if ( var_0 == "diving" )
        {
            var_10 = _id_02EF::_id_8086( var_1._id_11CB._id_0CAC, -120, 0, 1.0, -0.5 );
            var_16 = 0;
        }

        var_17 = _id_02EF::_id_8086( var_7 + var_10 + var_16, 0, 1, 0.2, 1.0 );
        var_8 = _id_02EF::_id_8086( var_7, 0.3, 1, 0.0, -0.1 );
        var_18 = _id_02EF::_id_8086( var_1._id_11CB._id_0CAC, -300, 300, 1.3, -0.2 ) + var_8 + var_1._id_11CB.p47_throttle_pitch;
        var_17 = clamp( var_17, 0, 1 );
        var_18 = clamp( var_18, 0.5, 2.0 );
        _id_02EF::_id_8AAF( var_17, var_3 );
        _id_02EF::_id_8AAC( var_18, var_3 );
        wait( var_3 );
    }
}

_id_31CE()
{
    var_0 = self _meth_8251();

    if ( !isdefined( var_0 ) )
        return;

    if ( _func_1EF( var_0 ) )
        return;

    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_1 = [ "blg_p47_accelerate_start1", "blg_p47_accelerate_start2", "blg_p47_accelerate_start3", "blg_p47_accelerate_start4", "blg_p47_accelerate_start5", "blg_p47_accelerate_start6", "blg_p47_accelerate_start7", "blg_p47_accelerate_start8" ];
    var_2 = [ "blg_p47_accelerate1", "blg_p47_accelerate2", "blg_p47_accelerate3" ];
    var_3 = [ "blg_p47_banking_end1", "blg_p47_banking_end2", "blg_p47_banking_end3", "blg_p47_banking_end4", "blg_p47_banking_end5" ];
    var_4 = 0.05;
    var_5 = 0;

    for ( var_6 = 0; isdefined( self ) == 1; var_5++ )
    {
        var_7 = var_0 _meth_82F9()[0];
        var_8 = self _meth_8283();
        var_8 = _id_02EF::_id_8086( var_8, 130, 260, 0, 1 );

        if ( self._id_11CB.p47_brake_on == 0 && var_7 <= -0.5 )
        {
            self._id_11CB.p47_brake_on = 1;
            self._id_11CB.acceleration_vol_boost = 0;
            self notify( "stop_accelerate_sound" );
            var_9 = _id_02EF::_id_42DD( var_3, "brake_aliases", 3 );
            var_10 = _id_02F2::_id_8001( var_9, "stop_brake_sound", 0, 0.5 );
        }
        else if ( var_7 < 0.5 && var_7 >= 0 && ( self._id_11CB.p47_throttle_on == 1 || self._id_11CB.p47_brake_on == 1 ) )
        {
            self._id_11CB.p47_throttle_on = 0;
            self._id_11CB.p47_brake_on = 0;
            var_0 _id_02F2::_id_8A9F( "bulge_dogfight_accelerate_hold", 0.5 );
            self notify( "stop_accelerate_sound" );
        }
        else if ( self._id_11CB.p47_throttle_on == 0 && var_7 >= 0.5 )
        {
            self._id_11CB.p47_throttle_on = 1;
            thread _id_02F2::_id_6262( "bulge_dogfight_accelerate_start", 1, 1.2, 2.5 );
            thread _id_02F2::_id_6262( "bulge_dogfight_accelerate_start_wind", 1, 2, 2, 0.5 );
            var_0 _id_02F2::_id_8A9D( "bulge_dogfight_accelerate_hold", 0.6 );

            if ( self._id_11CB.acceleration_start_sounds_on )
            {
                var_11 = _id_02EF::_id_8086( var_5, 0, 40, 0, 1 );
                var_12 = _id_02EF::_id_42DD( var_1, "accelerate_start_aliases", 4 );
                var_13 = _id_02F2::_id_8001( var_12, "stop_accelerate_sound", 0, 0.5, var_11 );
                var_5 = 0;
                var_14 = _id_02EF::_id_42DD( var_2, "accelerate_aliases", 2 );
                var_15 = _id_02F2::_id_8001( var_14, "stop_accelerate_sound", 0.05, 0.5 );
                var_15 _id_02EF::_id_8AAC( 1.6, 6 );
            }
        }

        wait( var_4 );
    }
}

_id_6DCD()
{
    var_0 = self _meth_8251();

    if ( _func_1EF( var_0 ) )
        return;

    self endon( "stop_p47_sounds" );
    self endon( "death" );
    self waittill( "aud_throttle_start" );

    for (;;)
    {
        if ( self._id_11CB.p47_throttle_on && self._id_11CB.p47_throttle_pitch <= 1.5 )
            self._id_11CB.p47_throttle_pitch = self._id_11CB.p47_throttle_pitch * 1.01;
        else if ( self._id_11CB.p47_brake_on && self._id_11CB.p47_throttle_pitch > 0.707 )
            self._id_11CB.p47_throttle_pitch = self._id_11CB.p47_throttle_pitch * 0.99;
        else if ( !self._id_11CB.p47_throttle_on && self._id_11CB.p47_throttle_pitch > 1.0 )
            self._id_11CB.p47_throttle_pitch = self._id_11CB.p47_throttle_pitch * 0.99;
        else if ( !self._id_11CB.p47_brake_on && self._id_11CB.p47_throttle_pitch < 1 )
            self._id_11CB.p47_throttle_pitch = self._id_11CB.p47_throttle_pitch * 1.01;

        waitframe();
    }
}

_id_14D7()
{
    self endon( "death" );
    var_0 = [ "blg_b17_plane_bullet_impact_1", "blg_b17_plane_bullet_impact_2", "blg_b17_plane_bullet_impact_3", "blg_b17_plane_bullet_impact_4", "blg_b17_plane_bullet_impact_5", "blg_b17_plane_bullet_impact_6", "blg_b17_plane_bullet_impact_7", "blg_b17_plane_bullet_impact_8", "blg_b17_plane_bullet_impact_9", "blg_b17_plane_bullet_impact_10", "blg_b17_plane_bullet_impact_11", "blg_b17_plane_bullet_impact_12", "blg_b17_plane_bullet_impact_13", "blg_b17_plane_bullet_impact_14", "blg_b17_plane_bullet_impact_15" ];

    while ( isdefined( self ) )
    {
        self waittill( "damage", var_1, var_2, var_3, var_4, var_5 );

        if ( !isdefined( var_4 ) )
            continue;

        var_6 = 0;

        if ( isdefined( var_2 ) )
        {
            if ( var_2 == self )
            {

            }
            else
            {
                var_7 = _id_02EF::_id_42DD( var_0, "b17_plane_impact_aliases", 7 );
                _id_02F2::_id_7FFA( var_7, self.origin );
                _id_02F2::_id_7FFA( "blg_17_plane_bullet_impact_close", self.origin );
            }
        }
    }
}

_id_14CE()
{
    thread _id_14CF();
    thread _id_14CD();
}

_id_31DA()
{
    var_0 = self _meth_8251();
    var_1 = var_0 getentitynumber();
    var_2 = _id_02EF::_id_42DD( level._id_7252, "player_death_spin_aliases", 2 );
    _id_02F2::_id_7FF9( var_2, "player_death_spin_stop" + var_1, 0, 2, undefined, [ var_0 ] );
    _id_02F2::_id_7FF9( "blg_player_p47_death_propeller", "player_death_spin_stop" + var_1, 0, 0.2, undefined, [ var_0 ] );
    _id_02F2::_id_7FF9( "blg_player_p47_death_fire", "player_death_spin_stop" + var_1, undefined, undefined, undefined, [ var_0 ] );
}

_id_31DB( var_0 )
{
    _id_02F2::_id_7FFA( "bulge_plane_destruct_exp_vclose", self.origin );
    _id_02F2::_id_7FFA( "bulge_plane_destruct_trans", self.origin );
    _id_02F2::_id_7FFA( "bulge_plane_destruct_sub", self.origin );
    _id_02F2::_id_7FFA( "bulge_plane_destruct_metal", self.origin );
    level notify( "player_death_spin_stop" + var_0 );
    level notify( "shut_off_cockpit_alarm" + var_0 );
}

watch_for_health_restore( var_0 )
{
    level endon( "shut_off_cockpit_alarm" + var_0 );

    for (;;)
    {
        if ( self.health > self.maxhealth * 0.4 )
        {
            level notify( "shut_off_cockpit_alarm" + var_0 );
            return;
        }

        waitframe();
    }
}

_id_31D8()
{
    var_0 = self _meth_8251();
    level endon( "outro_continueVO" );
    self endon( "death" );
    var_1 = var_0 getentitynumber();

    while ( self.health > self.maxhealth * 0.4 )
        wait 0.1;

    _id_0378::_id_8D74( "dogfight_player_collision_burning" );
    childthread watch_for_health_restore( var_1 );
    var_2 = _id_02F2::_id_8002( "blg_player_p47_cockpit_alarm_lp", "shut_off_cockpit_alarm" + var_1, 0, 0.1, undefined, [ var_0 ] );
    wait 1;
    var_2 _id_02EF::_id_8AAF( 0.251, 4 );
}

_id_14CF()
{
    self endon( "b17_remove" );
    self endon( "death" );
    self waittill( "b17_death_sound" );
    var_0 = undefined;
    var_1 = "stop_b17_death_sound_" + _id_0378::_id_8D86();
    var_2 = _id_02EF::_id_42DD( level._id_14CB, "b17_death_aliases", 2 );
    var_3 = _id_02F2::_id_8001( var_2, var_1, 0, 1, 1, var_0, "body_animate_jnt" );
    waitframe();
    self waittill( "stop_b17_death_sound" );
    self notify( var_1 );
}

_id_14CD()
{
    self endon( "b17_remove" );
    self endon( "death" );
    self waittill( "b17_death_sound" );
    wait 0.8;
    var_0 = undefined;
    var_1 = 0;
    var_2 = 50;

    for (;;)
    {
        var_3 = self gettagorigin( "body_animate_jnt" );

        if ( var_2 < 50 )
        {
            if ( var_1 == 0 && var_2 >= 50 )
            {
                var_1 = 1;
                var_2 = 0;
                var_4 = _id_02EF::_id_42DD( level._id_14CC, "b17_death_by_aliases", 2 );
                var_5 = _id_02F2::_id_8001( var_4, var_0, 0, 1, 1, var_0, "body_animate_jnt" );
            }
            else if ( var_2 < 50 )
            {
                var_1 = 0;
                var_2 = var_2 + 1;
            }
        }
        else
            var_1 = 0;

        waitframe();
    }
}

_id_AA3E()
{
    var_0 = self _meth_8251();
    level endon( "death" );
    self endon( "stop_p47_sounds" );
    self endon( "death" );
    var_1 = 35;
    var_2 = 35;
    var_3 = 0;

    while ( isdefined( self ) )
    {
        var_4 = self.angles;
        var_5 = var_4[2];

        if ( var_5 > var_1 && var_5 < 360 - var_1 || var_5 < -1 * var_1 && var_5 > -1 * ( 360 - var_1 ) )
            var_3 = 1;
        else
            var_3 = 0;

        if ( isdefined( self ) && self._id_11CB._id_AA3E == 0 && var_3 == 1 )
        {
            self._id_11CB._id_AA3E = 1;
            var_6 = _id_02F2::_id_8004( "blg_wing_vapor_lp", "aud_stop_wing_vapor", 0.25, 1.5 );
            var_7 = _id_02F2::_id_8004( "blg_wing_vibration_lp", "aud_stop_wing_vibration", 2, 0.5 );
            var_0 _id_02F2::_id_8A9D( "bulge_dogfight_vapor", 2 );
        }
        else if ( self._id_11CB._id_AA3E == 1 && var_3 == 0 )
        {
            self notify( "aud_stop_wing_vapor" );
            self notify( "aud_stop_wing_vibration" );
            self._id_11CB._id_AA3E = 0;
            var_0 _id_02F2::_id_8A9F( "bulge_dogfight_vapor", 0.7 );
        }

        waitframe();
    }
}
