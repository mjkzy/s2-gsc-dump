// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_13BF( var_0, var_1 )
{

}

_id_13E0()
{
    if ( isdefined( level._id_05A5._id_A5A1 ) )
        return;

    if ( !isdefined( level._id_05A5._id_A5A1 ) )
        level._id_05A5._id_A5A1 = spawnstruct();

    var_0 = _id_13F0();
    var_0._id_5271 = gettime();
    var_0._id_1E7E = [];
    var_0._id_76AA = [];
    var_0._id_76AC = [];
    var_0._id_7FB9 = 0;
    var_0._id_2B80 = "alias";
    var_0._id_2B88 = 0;
    var_0._id_2B81 = 1.0;
    var_0._id_2B82 = 1.0;
    var_0._id_2B8E = 0;
    var_0._id_2B8D = ( 0, 0, 0 );
    var_0._id_2B8C = 1.0;
    var_0._id_2B8B = 1.0;
    var_0._id_2B84 = "distance";
    var_0._id_2B86 = "volume";
    var_0._id_2B87 = 1.0;
    var_0._id_2B89 = 50;
    _id_0363::_id_8DC7( "snd_register_vehicle", ::_id_8DC8 );
    _id_0363::_id_8DC7( "snd_start_vehicle", ::_id_8DED );
    _id_0363::_id_8DC7( "snd_stop_vehicle", ::_id_8DF0 );
    _id_13E1( "distance2d", ::_id_538D );
    _id_13E1( "distance", ::_id_538C );
    _id_13E1( "throttle", ::_id_53A1 );
    _id_13E1( "max_speed", ::_id_5398 );
    _id_13E1( "speed", ::_id_539F );
    _id_13E1( "relative_speed", ::_id_539E );
    _id_13E1( "doppler", ::_id_538E );
    _id_13E1( "doppler_exaggerated", ::_id_538F );
    _id_13E1( "doppler_subtle", ::_id_5390 );
    _id_13E1( "speed_mph", ::_id_53A0 );
    _id_13E1( "acceleration_g", ::_id_538A );
    _id_13E1( "jerk_gps", ::_id_5393 );
    _id_13E1( "pitch", ::_id_539B );
    _id_13E1( "yaw", ::_id_53A3 );
    _id_13E1( "pitch_roll_max", ::_id_539C );
    _id_13E1( "degrees_from_upright", ::_id_538B );
    _id_13E1( "gear", ::_id_5391, undefined, 0 );
    _id_13E1( "norm_rpm", ::_id_5399 );
    _id_13E1( "norm_rpm_signed", ::_id_539A );
    _id_13E1( "wheel_surface_lf", ::_id_53A2 );
    _id_13E1( "handbreak", ::_id_5392 );
    _id_13E1( "jetbike_thrust", ::_id_5396 );
    _id_13E1( "jetbike_drag", ::_id_5395 );
    _id_13E1( "jetbike_anti_slip", ::_id_5394 );
    _id_13E1( "jetbike_total_repulsor", ::_id_5397 );
    _id_13E1( "jetbike_height", ::_id_539D );
    _id_13E1( "hovertank_anti_slip_magnitude", ::_id_53AA );
    _id_13E1( "hovertank_anti_slip_direction", ::_id_53A9 );
    _id_13E1( "hovertank_auto_yaw_magnitude", ::_id_53AD );
    _id_13E1( "hovertank_auto_yaw_direction", ::_id_53AC );
    _id_13E1( "hovertank_repulsor_front_left", ::_id_53B0 );
    _id_13E1( "hovertank_repulsor_front_right", ::_id_53B1 );
    _id_13E1( "hovertank_repulsor_back_left", ::_id_53AE );
    _id_13E1( "hovertank_repulsor_back_right", ::_id_53AF );
    _id_13E1( "hovertank_throttle_magnitude", ::_id_53B5 );
    _id_13E1( "hovertank_throttle_direction", ::_id_53B4 );
    _id_13E1( "hovertank_uprighting", ::_id_53B8 );
    _id_13E1( "hovertank_turret_yaw", ::_id_53B7 );
    _id_13E1( "hovertank_turret_pitch", ::_id_53B6 );
    _id_13E1( "diveboat_throttle", ::_id_53A6 );
    _id_13E1( "diveboat_drag", ::_id_53A4 );
    _id_13E1( "diveboat_drag_with_mph", ::_id_53A5 );
    _id_13E1( "player_pdrone_look", ::_id_53BC );
    _id_13E1( "jeep_foot_accel", ::_id_5893, undefined, 0 );
    _id_13E1( "jeep_foot_brake", ::_id_5894, undefined, 0 );
    _id_13E1( "jeep_hand_brake", ::_id_5895, undefined, 0 );
    _id_13E1( "jeep_reverse_throttle", ::_id_5896, undefined, 0 );
    _id_13E1( "jeep_turning", ::_id_5897, undefined, 0 );
    _id_13E1( "tank_get_normalized_rpm", ::_id_96D0 );
    _id_13E1( "tank_get_normalized_engine_load", ::_id_96CD );
    _id_13E1( "tank_get_normalized_engine_throttle", ::_id_96CE );
    _id_13E1( "tank_get_normalized_rotational_slip", ::_id_96CF );
    _id_13E1( "tank_get_cannon_rotation", ::_id_96CB );
    _id_13E1( "tank_get_gear", ::_id_96CC, undefined, 0 );
}

_id_8DC8( var_0, var_1 )
{
    var_2 = _id_13F0();
    var_2._id_76AA[var_0] = var_1;
}

_id_8DED( var_0 )
{
    var_1 = _id_13F0();

    if ( _func_031( var_0 ) )
    {
        var_2 = var_0;
        var_0 = spawnstruct();
        var_0._id_76AB = var_2;
    }

    var_2 = var_0._id_76AB;
    var_3 = _id_0359::_id_1225( var_1._id_2B88, var_0._id_72E9 );
    var_4 = _id_0359::_id_1225( var_1._id_2B81, var_0._id_39C5 );
    var_5 = _id_0359::_id_1225( var_1._id_2B82, var_0._id_39CA );
    var_6 = _id_0359::_id_1225( var_1._id_2B8D, var_0._id_6A15 );
    var_7 = _id_0359::_id_1225( undefined, var_0._id_52D8 );
    self._id_8D63 = thread _id_1422( var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_8DF0( var_0, var_1 )
{
    var_2 = self;
    var_3 = _id_13F0();
    var_4 = var_2._id_8D63;
    var_2._id_8D63 = undefined;
    var_5 = var_4 _id_13FC();
    var_6 = _id_0359::_id_1225( var_4._id_39CA, var_5._id_4BEB._id_39CA );
    var_4._id_39CA = _id_0359::_id_1225( var_6, var_0 );
    var_1 = _id_0359::_id_1225( 0, var_1 );
    var_4 _id_0321::_id_2CED( var_1, ::_id_142B, var_4._id_39CA );
}

_id_13D2()
{
    var_0 = common_scripts\utility::_id_8FFC();
    var_0._id_A5AB = 1;
    return var_0;
}

_id_140D()
{
    return isdefined( self._id_A5AB ) && self._id_A5AB == 1;
}

_id_13CA( var_0, var_1 )
{
    var_2 = _id_13F0();
    _id_1421( var_0 );
    _id_141B( var_1 );
    var_2._id_A3E2 = self;
}

_id_13C5( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_13F0();
    self._id_5EDA = spawnstruct();
    self._id_5EDA._id_5EFC = [];
    self._id_5EDA.defaults = spawnstruct();
    self._id_5EDA.defaults._id_39C5 = _id_0359::_id_1225( var_4._id_2B81, var_0 );
    self._id_5EDA.defaults._id_39CA = _id_0359::_id_1225( var_4._id_2B82, var_1 );
    self._id_5EDA.defaults._id_8CF5 = _id_0359::_id_1225( var_4._id_2B8C, var_2 );
    self._id_5EDA.defaults._id_8CF4 = _id_0359::_id_1225( var_4._id_2B8B, var_3 );
}

_id_13C6( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( _func_0C0( var_0 ) )
        var_7 = var_0;
    else
        var_7 = [ var_0 ];

    var_1 = _id_0359::_id_1225( self._id_5EDA.defaults._id_39C5, var_1 );
    var_2 = _id_0359::_id_1225( self._id_5EDA.defaults._id_39CA, var_2 );
    var_3 = _id_0359::_id_1225( self._id_5EDA.defaults._id_8CF5, var_3 );
    var_4 = _id_0359::_id_1225( self._id_5EDA.defaults._id_8CF4, var_4 );
    var_5 = _id_0359::_id_1225( var_0, var_5 );
    var_6 = _id_0359::_id_1225( "alias", var_6 );
    var_11 = spawnstruct();
    var_11.name = var_5;
    var_11._id_39C5 = var_1;
    var_11._id_39CA = var_2;
    var_11._id_10C5 = var_6;
    var_11._id_10C4 = var_7;
    var_11._id_76AB = _id_1405();
    var_11._id_6E54 = [];
    var_11 _id_1416( var_3, var_4 );
    self._id_5EDA._id_5EFC[var_11.name] = var_11;
    self._id_5EDA._id_5EEA = var_11;
}

_id_1415( var_0 )
{
    var_1 = undefined;

    if ( isdefined( self._id_5EDA ) && isdefined( self._id_5EDA._id_5EEA ) )
    {
        var_1 = self._id_5EDA._id_5EEA;

        if ( isdefined( self._id_171F ) )
        {

        }
    }
    else if ( isdefined( self._id_6B08 ) && isdefined( self._id_6B08._id_6B0E ) )
        var_1 = self._id_6B08._id_6B0E;
    else if ( isdefined( self._id_171F ) && isdefined( self._id_171F._id_1724 ) )
        var_1 = self._id_171F._id_1724;

    return var_1;
}

_id_1414( var_0 )
{
    var_1 = undefined;
    var_2 = _id_1415( var_0 );

    if ( isdefined( var_2 ) )
        var_1 = var_2._id_7510;

    return var_1;
}

_id_1416( var_0, var_1 )
{
    var_2 = _id_13F0();
    self._id_6E53 = spawnstruct();
    var_3 = _id_0359::_id_1225( var_2._id_2B8C, self._id_6E53._id_8CF5 );
    var_4 = _id_0359::_id_1225( var_2._id_2B8B, self._id_6E53._id_8CF4 );
    self._id_6E53._id_8CF5 = _id_0359::_id_1225( var_3, var_0 );
    self._id_6E53._id_8CF4 = _id_0359::_id_1225( var_4, var_1 );
    self._id_6E53._id_53BB = var_2._id_2B84;
    self._id_6E53._id_6C73 = var_2._id_2B86;
    self._id_6E53._id_53BA = [];
}

_id_13C9( var_0, var_1, var_2 )
{
    var_0 = _func_117( var_0 );
    var_3 = var_0;

    if ( !_func_031( var_3 ) )
        var_3 = "";

    var_4 = _id_1415( var_3 );
    var_3 = var_0;
    var_6 = spawnstruct();
    var_6._id_37EE = [];
    var_6._id_53BB = var_0;
    var_6._id_8CF5 = _id_0359::_id_1225( var_4._id_6E53._id_8CF5, var_1 );
    var_6._id_8CF4 = _id_0359::_id_1225( var_4._id_6E53._id_8CF4, _id_0359::_id_1225( var_1, var_2 ) );
    var_6._id_2B86 = var_4._id_6E53._id_6C73;
    var_6._id_8CF5 = _id_13CE( var_6._id_8CF5, 0.1, 0.1 );
    var_6._id_8CF4 = _id_13CE( var_6._id_8CF4, 0.1, 0.1 );
    var_4._id_6E54[var_3] = var_6;
    var_4._id_7510 = var_6;
}

_id_13D1( var_0, var_1 )
{
    return var_1 * ( 1 - var_0 ) / var_0;
}

_id_13CF( var_0, var_1 )
{
    return var_1 / ( var_0 + var_1 );
}

_id_13CE( var_0, var_1, var_2 )
{
    var_3 = _id_13D1( var_0, var_1 );
    var_4 = _id_13CF( var_3, var_2 );
    return var_4;
}

_id_13E4( var_0, var_1, var_2 )
{
    foreach ( var_4 in var_0 )
    {
        _id_13C9( var_4, var_1, var_2 );
        _id_13D9();
    }
}

_id_13C1( var_0, var_1, var_2 )
{
    if ( _func_031( var_1 ) )
        var_2 = _id_0359::_id_1225( var_1, var_2 );

    var_3 = _id_1414( var_2 );
    var_4 = var_1;

    if ( !_func_031( var_4 ) )
        var_4 = "???";

    var_5 = spawnstruct();
    var_5._id_10C3 = var_1;
    var_5._id_6C73 = var_0;
    var_3._id_37EE[var_2] = var_5;
}

_id_13D9()
{
    var_0 = _id_1415( "UNKNOWN param_map being terminated by AVM_end_param_map()" );

    if ( isdefined( var_0 ) )
        var_0._id_7510 = undefined;
}

_id_13D6()
{
    self._id_5EDA._id_5EEA = undefined;
}

_id_13D5()
{

}

_id_13C7( var_0 )
{
    var_1 = _id_13F0();
    self._id_6B08 = spawnstruct();
    self._id_6B08._id_6B13 = [];
    self._id_6B08.defaults = spawnstruct();
    self._id_6B08.defaults._id_39CA = _id_0359::_id_1225( var_1._id_2B82, var_0 );
}

_id_13C8( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = _id_13F0();
    var_1 = _id_0359::_id_1225( undefined, var_1 );
    var_2 = _id_0359::_id_1225( self._id_6B08.defaults._id_39C5, var_2 );
    var_3 = _id_0359::_id_1225( self._id_6B08.defaults._id_39CA, var_3 );
    var_4 = _id_0359::_id_1225( 1, var_4 );
    var_5 = _id_0359::_id_1225( 0, var_5 );
    var_6 = _id_0359::_id_1225( var_0, var_6 );
    var_7 = _id_0359::_id_1225( var_8._id_2B80, var_7 );
    var_9 = var_6;

    if ( _func_031( var_6 ) )
        var_9 = [ var_6 ];

    var_13 = spawnstruct();
    var_13.name = var_0;
    var_13._id_10C4 = var_9;
    var_13._id_10C5 = var_7;
    var_13._id_34C6 = var_1;
    var_13._id_39C5 = var_2;
    var_13._id_39CA = var_3;
    var_13._id_6B0D = var_4;
    var_13._id_6B0F = var_5;
    var_13._id_6E54 = [];
    var_13._id_8D35 = [];
    var_13 _id_1416();
    self._id_6B08._id_6B13[var_13.name] = var_13;
    self._id_6B08._id_6B0E = var_13;
}

_id_1420( var_0 )
{
    var_1 = self._id_6B08._id_6B0E;
    var_1._id_6B0F = var_0;
}

_id_13D8()
{
    self._id_6B08._id_6B0E = undefined;
}

_id_13D7()
{

}

_id_13C3( var_0, var_1 )
{
    self._id_171F = spawnstruct();
    self._id_171F._id_1725 = [];
    self._id_171F.defaults = spawnstruct();
    self._id_171F.defaults._id_8CF5 = var_0;
    self._id_171F.defaults._id_8CF4 = var_1;
}

_id_13C4( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_13F0();
    var_6 = spawnstruct();
    var_6._id_6B13 = [];
    var_6._id_5EFC = [];
    var_6._id_76AB = _id_1405();
    var_6._id_6E54 = [];
    var_6.name = var_0;
    var_6._id_2579 = var_1;
    var_3 = _id_0359::_id_1225( self._id_171F.defaults._id_8CF5, var_3 );
    var_4 = _id_0359::_id_1225( self._id_171F.defaults._id_8CF4, var_4 );
    var_6 _id_1416( var_3, var_4 );
    self._id_171F._id_1725[var_6.name] = var_6;
    self._id_171F._id_1724 = var_6;

    if ( _func_0C0( var_2 ) )
        _id_13E4( var_2, self._id_171F.defaults._id_8CF5, self._id_171F.defaults._id_8CF4 );
}

_id_13BD( var_0 )
{
    self._id_171F._id_1724._id_5261 = var_0;
}

_id_13BC( var_0 )
{
    self._id_171F._id_1724._id_50D3 = var_0;
}

_id_13C0( var_0 )
{
    if ( _func_031( var_0 ) )
        var_0 = [ var_0 ];

    foreach ( var_2 in var_0 )
    {
        var_3 = self._id_171F._id_1724;
        var_3._id_6B13[var_2] = var_2;
    }
}

_id_13BE( var_0 )
{
    var_1 = self._id_171F._id_1724;

    if ( !isdefined( var_0 ) || var_0.size == 0 )
        var_0 = "none";

    if ( _func_031( var_0 ) )
    {
        if ( _func_117( var_0 ) == "all" )
            var_1._id_5EFC[0] = "all";
        else if ( _func_117( var_0 ) == "none" )
            var_1._id_5EFC[0] = "none";
        else
            var_1._id_5EFC[var_0] = var_0;
    }
    else
    {
        var_1._id_5EFC[0] = undefined;

        foreach ( var_3 in var_0 )
        {
            if ( var_3 != "all" && var_3 != "none" )
            {

            }

            var_1._id_5EFC[var_3] = var_3;
        }
    }
}

_id_13D4()
{
    self._id_171F._id_1724 = undefined;
}

_id_13D3()
{

}

_id_13CB( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
        var_0 = var_0 * 1000;

    var_2 = _id_13F0();
    self._id_931B = spawnstruct();
    self._id_931B._id_931D = [];
    self._id_931B.defaults = spawnstruct();
    self._id_931B.defaults.priority = _id_0359::_id_1225( var_2._id_2B89, var_1 );
    self._id_931B.defaults._id_61B3 = _id_0359::_id_1225( var_2._id_2B8E, var_0 );
}

_id_13CD( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( var_4 ) )
        var_4 = var_4 * 1000;

    var_5 = spawnstruct();
    var_5.name = var_0;
    var_5._id_52D7 = [ var_1, var_2 ];
    var_5.priority = _id_0359::_id_1225( self._id_931B.defaults.priority, var_3 );
    var_5._id_61B3 = _id_0359::_id_1225( self._id_931B.defaults._id_61B3, var_4 );
    var_5._id_932D = [];
    self._id_931B._id_931D[var_0] = var_5;
    self._id_931B._id_4894 = var_5;
}

_id_13CC( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        var_1 = var_1 * 1000;

    var_3 = self._id_931B._id_4894;
    var_4 = var_3.name;
    var_5 = spawnstruct();
    var_5.name = var_0;
    var_5._id_9C80 = [];
    var_5.priority = _id_0359::_id_1225( var_3.priority, var_2 );
    var_5._id_61B3 = _id_0359::_id_1225( var_3._id_61B3, var_1 );
    var_5._id_76AB = _id_1405();
    var_3._id_932D[var_0] = var_5;
    self._id_931B._id_4894._id_932B = var_5;
}

_id_13C2( var_0, var_1 )
{
    var_3 = self._id_931B._id_4894._id_932B;
    var_3._id_9C80[var_3._id_9C80.size] = [ var_0, var_1 ];
}

_id_13DC()
{
    self._id_931B._id_4894._id_932B = undefined;
}

_id_13DD()
{
    self._id_931B._id_4894 = undefined;
}

_id_13DB()
{

}

_id_13BB( var_0, var_1 )
{
    if ( _func_031( var_0 ) )
        var_0 = _func_117( var_0 );

    var_4 = _id_13F0();

    if ( !isdefined( self._id_37E8 ) )
        self._id_37E8 = [];

    var_5 = spawnstruct();

    if ( _func_0C0( var_1 ) )
    {
        var_5._id_37E7 = [];

        foreach ( var_7 in var_1 )
            var_5._id_37E7[var_5._id_37E7.size] = ( var_7[0], var_7[1], 0 );
    }
    else
        var_5._id_37EA = var_1;

    self._id_37E8[var_0] = var_5;
}

_id_13DA()
{
    var_0 = _id_13F0();
    self._id_2591 = [];

    foreach ( var_8, var_2 in self._id_5EDA._id_5EFC )
    {
        var_3 = var_8;
        var_4 = var_2;

        foreach ( var_7, var_6 in var_4._id_6E54 )
        {
            self._id_2591[var_7] = _id_13F4( var_7 );
            self._id_2592[var_7] = _id_13F4( var_7 );
        }
    }

    foreach ( var_8, var_2 in self._id_6B08._id_6B13 )
    {
        var_10 = var_8;
        var_11 = var_2;

        foreach ( var_7, var_6 in var_11._id_6E54 )
            self._id_2591[var_7] = _id_13F4( var_7 );
    }

    foreach ( var_8, var_2 in self._id_171F._id_1725 )
    {
        var_14 = var_8;
        var_15 = var_2;

        foreach ( var_7, var_6 in var_15._id_6E54 )
            self._id_2591[var_7] = _id_13F4( var_7 );
    }

    var_0._id_A3E2 = undefined;
}

_id_1401()
{
    return self._id_601E;
}

_id_A5C7()
{
    return self._id_8D63;
}

_id_13E2( var_0, var_1 )
{
    thread _id_141C( var_0, var_1 );
}

_id_141C( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_13FB();
    var_4 = var_2 _id_140A();
    var_0 = clamp( var_0, 0, 1 );
    var_1 = clamp( _id_0359::_id_1225( 1, var_1 ), 0, 60 );
    var_5 = var_3;
    var_2 notify( var_5 );
    var_2 endon( var_5 );
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + var_2 _id_13FB() );
    var_4 endon( "death" );
    var_6 = _id_13DF();
    var_7 = var_0 - var_2._id_601E;
    var_8 = max( 1, var_1 / var_6 );
    var_9 = var_7 / var_8;

    for (;;)
    {
        if ( var_9 < 0 )
        {
            if ( var_2._id_601E > var_0 )
                var_2._id_601E = max( 0, var_2._id_601E + var_9 );
            else
                break;
        }
        else if ( var_9 > 0 )
        {
            if ( var_2._id_601E < var_0 )
                var_2._id_601E = _func_0AF( 1.0, var_2._id_601E + var_9 );
            else
                break;
        }

        wait( var_6 );
    }
}

_id_13DE( var_0 )
{
    return _id_13F0()._id_7FB9;
}

_id_13DF()
{
    return 0.1;
}

_id_A5C6( var_0 )
{
    var_1 = 0;
    var_2 = _id_13F0();

    if ( _func_031( var_0 ) )
    {
        var_3 = var_2._id_76AC[var_0];

        if ( isdefined( var_3 ) & _func_0C0( var_3._id_53E1 ) )
            var_1 = var_3._id_53E1.size;
    }
    else
    {
        foreach ( var_3 in var_2._id_76AC )
        {
            if ( _func_0C0( var_3._id_53E1 ) )
                var_1 = var_1 + var_3._id_53E1.size;
        }
    }

    return var_1;
}

_id_13EC( var_0 )
{
    var_1 = _id_13F0();
    var_2 = var_1._id_76AA[var_0];
    var_3 = spawnstruct();
    var_3._id_47D6 = spawnstruct();
    var_3._id_A229 = spawnstruct();
    var_3._id_4BEB = spawnstruct();
    var_3._id_53E1 = [];
    var_3._id_4BEB._id_76AB = _id_0359::_id_1225( undefined, var_0 );
    var_3._id_4BEB._id_39C5 = var_1._id_2B81;
    var_3._id_4BEB._id_39CA = var_1._id_2B82;
    var_3._id_4BEB._id_8F37 = var_1._id_2B8D;
    var_3 [[ var_2 ]]();
    var_3 _id_13E7();
    return var_3;
}

_id_13E7()
{
    var_0 = _id_13F0();
    var_0._id_76AC[self._id_4BEB._id_76AB] = self;
}

_id_A5CC()
{
    var_0 = _id_13F0();
    var_0._id_76AC[self._id_4BEB._id_76AB] = undefined;
}

_id_13E5()
{
    var_0 = _id_13F0();
    var_0._id_76AC[self._id_76AB]._id_53E1[self._id_53E0] = self;
    var_0._id_7FB9++;
}

_id_1417()
{
    var_0 = _id_13F0();
    var_0._id_76AC[self._id_76AB]._id_53E1[self._id_53E0] = undefined;
}

_id_13EF( var_0 )
{
    var_1 = self._id_4BEB._id_76AB + "_" + _id_13DE();

    if ( isdefined( var_0 ) && var_0 == 1 )
        var_1 = var_1 + "_player";

    return var_1;
}

_id_13E1( var_0, var_1, var_2, var_3 )
{
    var_3 = _id_0359::_id_1225( 1, var_3 );
    _id_13F0()._id_1E7E[var_0] = [ var_1, var_2, var_3 ];
}

_id_1400( var_0 )
{
    var_1 = self;
    var_2 = undefined;

    foreach ( var_4 in var_1._id_931C )
    {
        var_2 = var_4[var_0];

        if ( isdefined( var_2 ) )
            break;
    }

    return var_2;
}

_id_13F1( var_0 )
{
    var_1 = self;
    return var_1._id_1721[var_0];
}

_id_1409( var_0 )
{
    var_1 = self;
    var_2 = undefined;

    foreach ( var_4 in var_1._id_931B._id_931D )
    {
        var_2 = var_4._id_932D[var_0];

        if ( isdefined( var_2 ) )
            break;
    }

    return var_2;
}

_id_13F2( var_0 )
{
    var_1 = self;
    return var_1._id_171F._id_1725[var_0];
}

_id_13EA( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self;
    var_6 = spawnstruct();
    var_6._id_A229 = spawnstruct();
    var_6._id_76AB = var_5 _id_1405();
    var_6._id_53E0 = var_5 _id_13EF( var_4 );
    var_6._id_A2C3 = var_0;
    var_6._id_39C5 = var_1;
    var_6._id_39CA = var_2;
    var_6._id_8F37 = var_3;
    var_6._id_72E9 = var_4;
    var_6._id_5EDB = 1.0;
    var_6._id_6B09 = [];
    var_6._id_601E = 1.0;
    var_6._id_5EE4 = [];

    foreach ( var_8 in var_5._id_5EDA._id_5EFC )
    {
        var_9 = spawnstruct();
        var_9._id_77A4 = var_8;
        var_9._id_715D = 0;
        var_9._id_28DF = var_6 _id_13EB( var_8 );
        var_9._id_8D35 = [];
        var_9._id_A60D = 1.0;
        var_6._id_5EE4[var_8.name] = var_9;
    }

    var_6._id_6B0B = [];

    foreach ( var_8 in var_5._id_6B08._id_6B13 )
    {
        var_9 = spawnstruct();
        var_9._id_77A4 = var_8;
        var_9._id_28DF = var_6 _id_13EB( var_8 );
        var_9._id_8D35 = [];
        var_6._id_6B0B[var_8.name] = var_9;
    }

    var_6._id_1721 = [];

    foreach ( var_8 in var_5._id_171F._id_1725 )
    {
        var_9 = spawnstruct();
        var_9._id_77A4 = var_8;
        var_9._id_28DF = var_6 _id_13EB( var_8 );
        var_6._id_1721[var_8.name] = var_9;
    }

    var_6._id_931C = [];

    foreach ( var_21, var_16 in var_5._id_931B._id_931D )
    {
        var_6._id_931C[var_21] = [];

        foreach ( var_20, var_18 in var_16._id_932D )
        {
            var_19 = spawnstruct();
            var_19._id_77A4 = var_18;
            var_19._id_9297 = 0;
            var_6._id_931C[var_21][var_20] = var_19;
        }
    }

    if ( isdefined( var_5._id_47D6._id_53DF ) )
        var_6 [[ var_5._id_47D6._id_53DF ]]( var_6._id_A229 );

    return var_6;
}

_id_1422( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = self;

    if ( var_6 _id_140D() == 0 )
        var_6 _meth_828D();

    var_7 = _id_1404( var_0 );

    if ( !isdefined( var_7 ) )
        var_7 = _id_13EC( var_0 );

    var_8 = var_7 _id_13EA( var_6, var_2, var_3, var_4, var_1 );
    var_8 _id_13E5();
    var_8 thread _id_1430();
    var_8 thread _id_140E( var_5 );
    var_6 thread _id_1411( var_8 );
    return var_8;
}

_id_142B( var_0 )
{
    if ( !isdefined( self._id_5619 ) )
    {
        self._id_5619 = 1;
        var_1 = self;
        var_2 = var_1 _id_13FC();
        var_3 = var_1 _id_13FB();
        var_0 = max( 0.01, _id_0359::_id_1225( var_1._id_39CA, var_0 ) );
        level notify( "msg_snd_vehicle_stop_" + var_3 );

        foreach ( var_5 in var_1._id_5EE4 )
        {
            var_6 = _id_0359::_id_1225( var_5._id_77A4._id_39CA, var_0 );
            var_5 thread _id_13ED( var_6 );
        }

        foreach ( var_9 in var_1._id_6B0B )
        {
            var_6 = _id_0359::_id_1225( var_9._id_77A4._id_39CA, var_0 );
            var_9 thread _id_13ED( var_6 );
        }

        wait( var_0 + 0.05 );
        var_1 _id_1417();
    }
}

_id_1411( var_0 )
{
    var_1 = var_0 _id_13FB();
    level endon( "msg_snd_vehicle_stop_" + var_1 );
    self waittill( "death" );
    var_0 thread _id_142B();
}

_id_13EB( var_0 )
{
    var_1 = self;
    var_2 = spawnstruct();
    var_2._id_8CF6 = [];
    var_2._id_6F9E = [];

    foreach ( var_4 in var_0._id_6E54 )
    {
        var_2._id_8CF6[var_4._id_53BB] = 0;

        foreach ( var_6 in var_4._id_37EE )
        {
            if ( !isdefined( var_2._id_6F9E[var_6._id_6C73] ) )
                var_2._id_6F9E[var_6._id_6C73] = 1.0;
        }
    }

    if ( !isdefined( var_2._id_6F9E["volume"] ) )
        var_2._id_6F9E["volume"] = 1.0;

    if ( !isdefined( var_2._id_6F9E["pitch"] ) )
        var_2._id_6F9E["pitch"] = 1.0;

    return var_2;
}

_id_A5CB( var_0 )
{
    var_1 = self;

    foreach ( var_4, var_3 in var_0._id_8CF6 )
        var_0._id_8CF6[var_4] = 0;

    foreach ( var_4, var_3 in var_0._id_6F9E )
        var_0._id_6F9E[var_4] = 1.0;
}

_id_13F6()
{
    return self._id_28DF._id_8CF6;
}

_id_13FE()
{
    return self._id_28DF._id_6F9E;
}

_id_13FF()
{
    var_0 = _id_13FE();
    var_1 = var_0["volume"];

    if ( !isdefined( var_1 ) )
        var_1 = 1.0;

    return var_1;
}

_id_1430()
{
    var_0 = self;
    var_1 = _id_13FC();
    var_2 = _id_140A();
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + _id_13FB() );
    var_2 endon( "death" );
    var_3 = undefined;

    for (;;)
    {
        var_0 _id_142F();

        foreach ( var_5 in var_0._id_5EE4 )
        {
            if ( var_5._id_715D == 1 )
            {
                var_6 = var_5._id_77A4.name;
                var_0 _id_1410( var_5, var_3 );
                var_0 _id_142E( var_5 );
            }
        }

        var_3 = gettime();
        var_8 = _func_0E1( var_0._id_A2C3.origin, level.player.origin );

        if ( var_8 < 400 )
            var_9 = 1.0;
        else if ( var_8 > 1500 )
            var_9 = 10.0;
        else
            var_9 = 1.0 + 9.0 * ( ( var_8 - 400 ) / 1100 );

        wait( 0.1 * var_9 );
    }
}

_id_141D( var_0, var_1 )
{
    var_2 = self;

    switch ( var_0._id_77A4._id_10C5 )
    {
        case "alias":
            if ( var_1 == 1 && var_0._id_715D != 1 )
            {
                var_2 _id_1423( var_0 );
                var_0._id_715D = 1;
            }
            else if ( var_1 == 0 && var_0._id_715D != 0 )
            {
                var_2 _id_142C( var_0 );
                var_0._id_715D = 0;
            }
            else
            {

            }

            break;
        case "soundevent":
            break;
        case "damb":
            break;
        default:
            break;
    }
}

_id_1410( var_0, var_1 )
{
    if ( var_0._id_77A4._id_6E54.size == 0 )
        return;

    var_2 = self;
    var_3 = _id_13FC();
    var_4 = var_0._id_77A4;
    var_5 = var_0._id_28DF;
    var_6 = gettime();
    var_1 = _id_0359::_id_1225( var_6 - 100, var_1 );
    var_5._id_6F9E = [];
    var_7 = [];

    foreach ( var_10, var_9 in var_3._id_2591 )
        var_7[var_10] = var_2 [[ var_9 ]]();

    foreach ( var_12 in var_4._id_6E54 )
    {
        var_13 = var_12._id_53BB;
        var_14 = var_7[var_13];
        var_15 = _id_13F5( var_13 );

        if ( _func_2A2( var_14 ) && var_15 )
        {
            var_16 = var_5._id_8CF6[var_13];

            if ( var_14 > var_16 )
                var_17 = var_12._id_8CF5;
            else
                var_17 = var_12._id_8CF4;

            var_18 = ( var_6 - var_1 ) / 100.0;
            var_17 = 1.0 - _func_1E2( 1 - var_17, var_18 );
            var_19 = var_16 + var_17 * ( var_14 - var_16 );
        }
        else
            var_19 = var_14;

        foreach ( var_24, var_21 in var_12._id_37EE )
        {
            if ( isdefined( var_3._id_37E8 ) )
            {
                var_22 = var_3._id_37E8[var_24];
                var_23 = _func_22D( var_19, var_22._id_37E7 );
            }
            else
                var_23 = var_19;

            if ( isdefined( var_5._id_6F9E[var_21._id_6C73] ) )
            {
                var_5._id_6F9E[var_21._id_6C73] = var_5._id_6F9E[var_21._id_6C73] * var_23;
                continue;
            }

            var_5._id_6F9E[var_21._id_6C73] = var_23;
        }

        var_5._id_8CF6[var_13] = var_19;
    }
}

_id_142F()
{
    self._id_5EDB = 1.0;

    foreach ( var_1 in self._id_6B09 )
        self._id_5EDB = self._id_5EDB * var_1;
}

_id_142E( var_0 )
{
    var_1 = self;

    foreach ( var_7, var_3 in var_0._id_28DF._id_6F9E )
    {
        if ( var_7 == "volume" )
        {
            var_3 = var_3 * ( var_1._id_5EDB * var_0._id_A60D );

            if ( isdefined( var_0._id_39B6 ) )
            {
                var_0._id_39B6 = _func_0AF( var_0._id_39B6 + var_0._id_39B3, 1.0 );
                var_3 = var_3 * var_0._id_39B6;

                if ( var_0._id_39B6 >= 1.0 )
                    var_0._id_39B6 = undefined;
            }
        }

        foreach ( var_5 in var_0._id_8D35 )
            var_5 _id_1432( var_7, var_3 );
    }
}

_id_13E3( var_0, var_1, var_2 )
{
    var_3 = self;
    var_4 = var_3._id_5EE4[var_0];
    var_5 = 1.0;

    if ( var_1 == 1 )
        var_5 = 0;

    var_2 = _id_0359::_id_1225( 0.05, var_2 );
    var_6 = var_5 - var_4._id_A60D;
    var_7 = max( 1, var_2 / _id_13DF() );
    var_8 = var_6 / var_7;
    var_3 thread _id_141E( var_4, var_5, var_8, _id_13DF() );
}

_id_141E( var_0, var_1, var_2, var_3 )
{
    var_4 = self;
    var_5 = var_4 _id_140A();
    var_6 = var_0._id_77A4.name;
    var_4 notify( var_6 );
    var_4 endon( var_6 );
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + var_4 _id_13FB() );
    var_5 endon( "death" );

    for (;;)
    {
        if ( var_2 < 0 )
        {
            if ( var_0._id_A60D > var_1 )
                var_0._id_A60D = max( 0, var_0._id_A60D + var_2 );
            else
                break;
        }
        else if ( var_2 > 0 )
        {
            if ( var_0._id_A60D < var_1 )
                var_0._id_A60D = _func_0AF( 1.0, var_0._id_A60D + var_2 );
            else
                break;
        }

        wait( var_3 );
    }
}

_id_140E( var_0 )
{
    var_1 = self;
    var_2 = _id_13FC();

    foreach ( var_10, var_4 in var_2._id_931B._id_931D )
    {
        var_5 = var_4._id_52D7;

        if ( _func_0C0( var_0 ) )
            var_5 = var_0[var_10];

        var_6 = var_5[0];
        var_7 = var_5[1];
        var_8 = var_1._id_931C[var_10][var_6];
        var_9 = var_1._id_1721[var_7];
        var_1 _id_1410( var_9 );
        var_1 thread _id_1426( var_8, var_9 );
    }
}

_id_1426( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_13FC();
    var_4 = var_0._id_77A4;
    var_5 = var_2 _id_140A();
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + _id_13FB() );
    var_5 endon( "death" );
    var_0._id_9297 = gettime();
    var_2 _id_1427( var_0, var_1 );
    var_2 _id_1429( var_0, var_1 );
    var_2 _id_1428( var_0, var_1 );

    if ( isdefined( var_1._id_77A4._id_5261 ) )
        var_2 [[ var_1._id_77A4._id_5261 ]]( var_2._id_A229 );

    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = undefined;

    for (;;)
    {
        if ( isdefined( var_1._id_77A4._id_50D3 ) )
        {
            var_2 _id_1410( var_1 );
            var_2 [[ var_1._id_77A4._id_50D3 ]]( var_1._id_28DF._id_8CF6, var_2._id_A229 );
        }

        foreach ( var_14 in var_4._id_9C80 )
        {
            var_15 = var_14[0];
            var_16 = var_14[1];
            var_17 = var_14[2];
            var_18 = var_2 _id_1400( var_15 );
            var_19 = var_2 _id_13F1( var_16 );
            var_20 = var_18._id_77A4;
            var_21 = var_19._id_77A4;

            if ( gettime() - var_18._id_9297 < var_20._id_61B3 )
                continue;

            var_2 _id_1410( var_19, var_12 );
            var_22 = var_2 _id_1425( var_18, var_19 );

            if ( _func_0C0( var_22 ) )
            {
                var_11 = var_22;
                var_22 = 1;
            }

            if ( var_22 )
            {
                if ( !isdefined( var_6 ) || var_20.priority > var_6._id_77A4.priority )
                {
                    var_6 = var_18;
                    var_7 = var_19;
                    var_8 = var_11;
                    var_11 = undefined;

                    if ( _func_0C0( var_8 ) )
                    {
                        if ( var_8.size > 0 && _func_0C0( var_8[0] ) )
                        {
                            var_9 = var_8["oneshots"];
                            var_10 = var_8["loops"];
                            continue;
                        }

                        var_9 = var_8;
                    }
                }
            }
        }

        if ( isdefined( var_6 ) )
            break;

        var_12 = gettime();
        var_24 = _func_0E1( var_2._id_A2C3.origin, level.player.origin );

        if ( var_24 < 400 )
            var_25 = 1.0;
        else if ( var_24 > 1500 )
            var_25 = 10.0;
        else
            var_25 = 1.0 + 9.0 * ( ( var_24 - 400 ) / 1100 );

        wait( 0.1 * var_25 );
    }

    var_2 _id_141A( var_7, var_9 );
    var_9 = undefined;
    var_26 = var_2 _id_13F3( var_7 );
    var_27 = var_26.size > 0;
    var_2 _id_1419( var_7, var_10 );
    var_10 = undefined;
    var_2 thread _id_142A( var_1, var_27 );
    var_2 thread _id_1426( var_6, var_7 );
}

_id_1427( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_1._id_77A4;

    if ( isdefined( var_3._id_5EFC[0] ) )
    {
        if ( var_3._id_5EFC[0] == "all" )
        {
            foreach ( var_5 in var_2._id_5EE4 )
                var_5._id_A60D = 1.0;
        }
    }
    else
    {
        foreach ( var_8 in var_3._id_5EFC )
        {
            var_5 = var_2._id_5EE4[var_8];
            var_5._id_A60D = 1.0;
        }
    }
}

_id_142A( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_0._id_77A4._id_6B13;

    foreach ( var_5 in var_3 )
    {
        var_6 = var_2._id_6B0B[var_5];
        var_7 = var_6._id_77A4._id_6B0D;

        if ( var_7 == 2 || var_7 == 1 && var_1 )
        {
            var_8 = var_6._id_8D35;
            var_6._id_8D35 = [];
            var_9 = var_6._id_77A4._id_39CA;

            foreach ( var_12, var_11 in var_8 )
                var_11 thread _id_142D( var_9 );
        }
    }
}

_id_A5C9( var_0 )
{
    var_1 = self;
    var_0 = max( 0.01, _id_0359::_id_1225( 0.05, var_0 ) );

    switch ( var_1._id_77A4._id_10C5 )
    {
        case "alias":
            foreach ( var_4, var_3 in var_1._id_8D35 )
            {
                if ( isdefined( var_3 ) )
                {
                    var_3 _meth_861B( 0, var_0 );
                    wait( var_0 );

                    if ( isdefined( var_3 ) )
                        var_3 _meth_8614();
                }
            }

            break;
        case "soundevent":
            break;
        case "damb":
            break;
        default:
            break;
    }
}

_id_1425( var_0, var_1 )
{
    var_2 = 0;
    var_3 = self;
    var_2 = var_3 [[ var_1._id_77A4._id_2579 ]]( var_1._id_28DF._id_8CF6, var_3._id_A229 );
    return var_2;
}

_id_1429( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_13FC();
    var_4 = var_0._id_77A4;
    var_5 = var_1._id_77A4;
    var_6 = var_1._id_6B0C;

    if ( !isdefined( var_6 ) )
        var_6 = var_5._id_6B13;

    foreach ( var_8 in var_6 )
    {
        var_9 = var_2._id_6B0B[var_8];
        var_10 = var_9._id_77A4;
        var_11 = var_2 _id_1402( var_8 );
        var_12 = var_2 _id_1403( var_8 );

        if ( var_10._id_10C5 == "alias" )
        {
            var_2 _id_1410( var_9 );

            for ( var_13 = 0; var_13 < var_10._id_10C4.size; var_13++ )
            {
                var_14 = var_2 _id_1424( var_9, var_13 );

                foreach ( var_17, var_16 in var_9._id_28DF._id_6F9E )
                    var_14 _id_1432( var_17, var_16 );

                if ( var_12 )
                    var_2 thread _id_13E9( var_9, var_14 );

                if ( var_11 == 1 || var_11 == 2 )
                    var_9._id_8D35[var_13] = var_14;
            }

            var_2 thread _id_140B( var_9 );
        }
    }
}

_id_13E9( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_140A();
    var_4 = _id_13DF();
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + var_2 _id_13FB() );
    var_3 endon( "death" );
    wait( var_4 );

    while ( isdefined( var_1 ) )
    {
        var_2 _id_1410( var_0 );

        if ( isdefined( var_1 ) )
        {
            foreach ( var_7, var_6 in var_0._id_28DF._id_6F9E )
                var_1 _id_1432( var_7, var_6 );
        }

        wait( var_4 );
    }
}

_id_1428( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_13FC();
    var_4 = var_0._id_77A4;
    var_5 = var_1._id_77A4;
    var_6 = var_5._id_5EFC;

    if ( isdefined( var_1._id_5EE6 ) )
        var_6 = var_1._id_5EE6;

    if ( isdefined( var_6[0] ) )
    {
        if ( var_6[0] == "all" )
        {
            foreach ( var_9, var_8 in var_2._id_5EE4 )
                _id_141D( var_8, 1 );
        }
        else if ( var_6[0] == "none" )
        {
            foreach ( var_9, var_8 in var_2._id_5EE4 )
                _id_141D( var_8, 0 );
        }
        else
        {

        }
    }
    else if ( var_6.size > 0 )
    {
        var_11 = [];
        var_12 = [];

        foreach ( var_9, var_8 in var_2._id_5EE4 )
        {
            if ( isdefined( var_6[var_9] ) )
            {
                var_11[var_9] = var_8;
                continue;
            }

            var_12[var_9] = var_8;
        }

        foreach ( var_9, var_8 in var_11 )
            _id_141D( var_8, 1 );

        foreach ( var_9, var_8 in var_12 )
            _id_141D( var_8, 0 );
    }
}

_id_538D()
{
    var_0 = _id_140A();
    return _func_0E1( var_0.origin, level.player.origin );
}

_id_538C()
{
    var_0 = _id_140A();
    return distance( var_0.origin, level.player.origin );
}

_id_53A1()
{
    var_0 = _id_140A();
    return var_0 _meth_828C();
}

_id_5398()
{
    var_0 = _id_140A();
    return var_0 _meth_84BA();
}

_id_539F()
{
    var_0 = _id_140A();
    var_1 = length( var_0 _meth_8289() * 0.05681818 );
    return var_1;
}

_id_539E()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8289();
    var_2 = level.player _meth_833D();
    var_3 = var_1 - var_2;
    var_4 = length( var_3 ) * 0.05681818;
    return var_4;
}

_id_53A0()
{
    var_0 = _id_140A();

    if ( isdefined( var_0._id_3A0C ) )
        return var_0._id_3A0C;

    return var_0 _id_02FA::_id_414F() * 0.05681818;
}

_id_538A()
{
    var_0 = _id_140A();
    return length( var_0 _id_02FA::_id_414D() ) * 0.00125;
}

_id_5393()
{
    var_0 = _id_140A();
    return length( var_0 _id_02FA::_id_414E() ) * 0.00125;
}

_id_538E()
{
    var_0 = _id_140A();
    return _func_22C( var_0.origin, var_0 _meth_8289(), level.player.origin, level.player _meth_833D() );
}

_id_538F()
{
    var_0 = _id_140A();
    return _func_22C( var_0.origin, var_0 _meth_8289(), level.player.origin, level.player _meth_833D(), 2, 5 );
}

_id_5390()
{
    var_0 = _id_140A();
    return _func_22C( var_0.origin, var_0 _meth_8289(), level.player.origin, level.player _meth_833D(), 1, 0.5 );
}

_id_5392()
{
    var_0 = _id_140A();
    return var_0 _meth_848A();
}

_id_13D0( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( !isdefined( var_5 ) )
        var_5 = 1;

    if ( !isdefined( var_6 ) )
        var_6 = 13397;

    if ( var_4 != 1 )
    {
        var_7 = var_1 - var_3;
        var_8 = vectornormalize( var_7 );
        var_9 = var_2 - var_0;
        var_10 = var_8 * vectordot( var_8, var_9 );
        var_11 = var_9 - var_10;
        var_2 = var_0 + var_10 + var_11 / var_4;
    }

    var_12 = vectornormalize( var_0 - var_2 );
    var_13 = vectordot( var_1, var_12 );
    var_14 = vectordot( var_3, var_12 );
    var_15 = ( var_6 + var_14 ) / ( var_6 + var_13 );
    var_15 = _func_1E2( var_15, var_5 );
    var_15 = clamp( var_15, 0.1, 1.99 );
    return var_15;
}

_id_539B()
{
    var_0 = _id_140A();
    var_1 = var_0.angles[0];
    return var_1;
}

_id_53A3()
{
    var_0 = _id_140A();
    var_1 = var_0.angles[1];
    return var_1;
}

_id_539C()
{
    var_0 = _id_140A();
    return max( _func_0AE( _func_0DD( var_0.angles[0] ) ), _func_0AE( _func_0DD( var_0.angles[2] ) ) );
}

_id_538B()
{
    var_0 = _id_140A();
    return _func_0AA( anglestoup( var_0.angles )[2] );
}

_id_5391()
{
    var_0 = _id_140A();
    return var_0 _meth_8285();
}

_id_5399()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8286();

    if ( 0 )
        var_1 = _func_0AE( var_1 );

    return var_1;
}

_id_539A()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8285();
    var_2 = var_0 _meth_8286();

    if ( var_1 == -1 )
        var_2 = var_2 * -1;

    if ( 0 )
        var_2 = var_2 * -1;

    return var_2;
}

_id_53A2()
{
    var_0 = _id_140A();
    return var_0 _meth_824F( 0 );
}

_id_5396()
{
    var_0 = _id_140A();
    return var_0 _meth_8454();
}

_id_5395()
{
    var_0 = _id_140A();
    return var_0 _meth_8455();
}

_id_5394()
{
    var_0 = _id_140A();
    return var_0 _meth_8456();
}

_id_5397()
{
    var_0 = _id_140A();
    return var_0 _meth_8457();
}

_id_539D()
{
    var_0 = 0;
    var_1 = _id_140A();
    var_2 = 0.1;

    if ( _id_140C() )
    {
        if ( !isdefined( var_1._id_0DCC ) )
            var_1._id_0DCC = 0;

        var_3 = gettime();

        if ( var_3 > var_1._id_0DCC + var_2 )
        {
            var_1._id_0DCC = var_3;
            var_4 = bullettrace( var_1.origin, var_1.origin - ( 0, 0, 360 ), 0 );
            var_1._id_0DCD = var_4["fraction"];

            if ( !isdefined( var_1._id_0DCD ) )
                var_1._id_0DCD = 0;
        }

        var_0 = clamp( var_1._id_0DCD, 0, 1.0 );
    }

    return var_0;
}

_id_53A8()
{
    var_0 = _id_140A();
    return var_0 _meth_847E();
}

_id_53AA()
{
    var_0 = _id_53A8();
    return var_0[0];
}

_id_53A9()
{
    var_0 = _id_53A8();
    return var_0[1];
}

_id_53AB()
{
    var_0 = _id_140A();
    return var_0 _meth_8480();
}

_id_53AD()
{
    var_0 = _id_53AB();
    return var_0[0];
}

_id_53AC()
{
    var_0 = _id_53AB();
    return var_0[1];
}

_id_53B2()
{
    var_0 = _id_140A();
    return var_0 _meth_847D();
}

_id_53B0()
{
    var_0 = _id_53B2();
    return var_0[0];
}

_id_53B1()
{
    var_0 = _id_53B2();
    return var_0[1];
}

_id_53AE()
{
    var_0 = _id_53B2();
    return var_0[2];
}

_id_53AF()
{
    var_0 = _id_53B2();
    return var_0[3];
}

_id_53B3()
{
    var_0 = _id_140A();
    return var_0 _meth_847C();
}

_id_53B5()
{
    var_0 = _id_53B3();
    return var_0[0];
}

_id_53B4()
{
    var_0 = _id_53B3();
    return var_0[1];
}

_id_53B8()
{
    var_0 = _id_140A();
    return var_0 _meth_847F();
}

_id_53B6()
{
    var_0 = _id_140A();
    var_1 = var_0._id_9EDD _meth_8482();
    var_1 = _func_0AE( var_1 );
    var_1 = clamp( var_1, 0, 90 );
    var_1 = _id_1413( var_1, 0, 90 );
    var_2 = level.player _meth_8312();
    var_3 = _func_0AE( var_2[0] );
    return 0;
}

_id_53B7()
{
    var_0 = _id_140A();
    var_1 = var_0._id_9EDD _meth_8481();
    var_1 = _func_0AE( var_1 );
    var_2 = var_0._id_9EDD _meth_8482();
    var_2 = _func_0AE( var_2 );
    var_3 = _func_0E4( ( var_1, var_2, 0 ) );
    var_3 = clamp( var_3, 0, 135 );
    var_4 = _id_1413( var_3, 0, 135 );
    var_5 = level.player _meth_8312();
    var_6 = _func_0E4( var_5 );
    return var_4 * var_6;
}

_id_53A6()
{
    var_0 = _id_140A();

    if ( isdefined( level._id_11CB._id_304B ) && level._id_11CB._id_304B == 1 )
    {
        level._id_11CB._id_304C = level._id_11CB._id_304C * 0.94;
        return level._id_11CB._id_304C;
    }
    else
    {
        var_1 = var_0 _meth_851A();

        if ( var_1 != 0 )
            level._id_11CB._id_304C = var_1;

        return var_1;
    }
}

_id_53A4()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_851B();
    return var_1;
}

_id_53A5()
{
    var_0 = _id_53A4();
    var_1 = _id_53A0();
    var_2 = var_1 + _func_0AE( var_0 ) * 0.1;
    return var_1 + _func_0AE( var_0 ) * 0.1;
}

_id_53BC()
{
    var_0 = level.player _meth_8312();
    var_1 = _func_0AE( var_0[0] );
    var_2 = _func_0AE( var_0[1] );

    if ( var_1 > var_2 )
        return var_1;
    else
        return var_2;
}

_id_5893()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_828C();
    return var_1;
}

_id_5894()
{
    var_0 = _id_140A();
    var_1 = level.player buttonpressed( "BUTTON_RTRIG" );
    var_2 = level.player buttonpressed( "BUTTON_LTRIG" );
    var_3 = var_0 _meth_8285();
    var_4 = !var_1 && var_2 && var_3 > 0;
    return var_4;
}

_id_5895()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_848A();
    return var_1;
}

_id_5896()
{
    var_0 = _id_140A();
    var_1 = level.player buttonpressed( "BUTTON_LTRIG" );
    var_2 = var_0 _meth_8285();
    var_3 = var_2 < 0 && var_1;
    return var_3;
}

_id_5897()
{
    var_0 = _id_140A();
    var_1 = level.player _meth_82F9()[1];
    return var_1;
}

_id_96D0()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8286();

    if ( var_1 < 0.000001 )
        var_1 = 0;

    return var_1;
}

_id_96CD()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8287();

    if ( var_1 < 0.000001 )
        var_1 = 0;

    return var_1;
}

_id_96CE()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8286();
    var_2 = var_0 _meth_8287();

    if ( var_1 > var_2 )
        var_3 = var_1;
    else
        var_3 = var_2;

    var_3 = max( var_1, var_2 );

    if ( var_3 < 0.000001 )
        var_3 = 0;

    return var_3;
}

_id_96CF()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8288();

    if ( var_1 < 0.000001 )
        var_1 = 0;

    return var_1;
}

_id_96CB()
{
    var_0 = level.player _meth_8312();
    var_1 = _func_0AE( var_0[0] );
    var_2 = _func_0AE( var_0[1] );

    if ( var_1 > var_2 )
        return var_1;
    else
        return var_2;
}

_id_96CC()
{
    var_0 = _id_140A();
    var_1 = var_0 _meth_8285();
    return var_1;
}

_id_1424( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_0._id_77A4;
    var_4 = undefined;
    var_5 = var_2 _id_1406( var_3, var_1 );

    if ( _func_031( var_5 ) )
    {
        var_6 = var_2 _id_140A();
        var_4 = spawn( "script_origin", var_6.origin );
        var_4 _meth_8055( var_6, "tag_origin", var_2._id_8F37, ( 0, 0, 0 ) );
        var_4 _meth_861B( 0 );
        var_4 _id_037C::_id_8D94( var_5, "sound_done" );
        _id_13EE( var_4, var_0._id_77A4._id_39C5 );
        var_4 thread _id_1412( "sound_done" );
    }

    return var_4;
}

_id_13EE( var_0, var_1 )
{
    waitframe();

    if ( isdefined( var_0 ) )
        var_0 _meth_861B( 1.0, var_1 );
}

_id_1412( var_0 )
{
    self endon( "death" );
    self waittill( var_0 );

    if ( isdefined( self ) )
        self delete();
}

_id_140C()
{
    return isdefined( self._id_72E9 ) && self._id_72E9;
}

_id_1406( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_0._id_10C4[_id_0359::_id_1225( 0, var_1 )];

    if ( isdefined( var_3 ) && var_2 _id_140C() )
        var_3 = var_3 + "_plr";

    return var_3;
}

_id_1407( var_0 )
{
    return var_0._id_10C4.size;
}

_id_1432( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "volume":
            self _meth_861B( var_1, 0.1 );
            break;
        case "pitch":
            self _meth_861A( var_1, 0.1 );
            break;
        default:
            break;
    }
}

_id_140B( var_0 )
{
    var_1 = self;
    var_2 = var_0._id_77A4;
    var_1 _id_13E6( var_2.name );
    var_1 _id_1431( var_0 );
    var_1 _id_1418( var_2.name );
}

_id_1431( var_0 )
{
    var_1 = self;
    var_2 = var_1 _id_13FC();
    var_3 = var_0._id_77A4;
    level endon( "msg_snd_vehicle_stop" );
    level endon( "msg_snd_vehicle_stop_" + var_1 _id_13FB() );
    var_1 _id_140A() endon( "death" );

    if ( isdefined( var_3._id_34C6 ) )
    {
        var_4 = var_2 _id_13F7( var_3._id_34C6 );
        var_5 = _id_0359::_id_1223( var_4 );
        var_6 = 0;
        var_7 = var_5[1];

        for ( var_8 = var_3.name; _id_13E8( var_0._id_8D35 ) && var_6 < var_7; var_6 = var_6 + 0.1 )
        {
            var_9 = var_0 _id_13FF();
            var_10 = var_2 _id_140F( var_6, var_3._id_34C6 );
            var_10 = 1.0 - var_9 * ( 1.0 - var_10 );
            var_1 _id_141F( var_8, var_10 );
            wait 0.1;
        }
    }
}

_id_13E8( var_0 )
{
    var_1 = 1;

    foreach ( var_3 in var_0 )
    {
        if ( !isdefined( var_3 ) )
        {
            var_1 = 0;
            break;
        }
    }

    return var_1;
}

_id_13E6( var_0 )
{
    self._id_6B09[var_0] = 1.0;
}

_id_1418( var_0 )
{
    self._id_6B09[var_0] = undefined;
}

_id_141F( var_0, var_1 )
{
    self._id_6B09[var_0] = var_1;
}

_id_1413( var_0, var_1, var_2 )
{
    return ( var_0 - var_1 ) / ( var_2 - var_1 );
}

_id_13F0()
{
    return level._id_05A5._id_A5A1;
}

_id_13F4( var_0 )
{
    return _id_13F0()._id_1E7E[var_0][0];
}

_id_13F5( var_0 )
{
    return _id_13F0()._id_1E7E[var_0][2];
}

_id_1405()
{
    return self._id_4BEB._id_76AB;
}

_id_1421( var_0 )
{
    self._id_4BEB._id_76AB = var_0;
}

_id_141B( var_0 )
{
    self._id_47D6._id_53DF = var_0;
}

_id_13FB()
{
    return self._id_53E0;
}

_id_13FD()
{
    return self._id_76AB;
}

_id_13FC()
{
    return _id_1404( self._id_76AB );
}

_id_1404( var_0 )
{
    var_1 = _id_13F0();
    return var_1._id_76AC[var_0];
}

_id_13FA( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = _id_13F0();

    if ( _func_031( var_1 ) )
    {
        var_4 = _id_1404( var_1 );

        if ( isdefined( var_4 ) )
            var_2 = var_4._id_53E1[var_0];
    }
    else
    {
        foreach ( var_4 in var_3._id_76AC )
        {
            foreach ( var_7 in var_4._id_53E1 )
            {
                if ( var_7._id_53E0 == var_0 )
                {
                    var_2 = var_7;
                    break;
                }
            }
        }
    }

    return var_2;
}

_id_140A()
{
    return self._id_A2C3;
}

_id_1408()
{
    return self._id_8D63;
}

_id_13F8()
{
    return self._id_4BEB._id_39C5;
}

_id_13F9()
{
    return self._id_4BEB._id_39CA;
}

_id_141A( var_0, var_1 )
{
    var_0._id_6B0C = var_1;
}

_id_1419( var_0, var_1 )
{
    var_0._id_5EE6 = var_1;
}

_id_13F3( var_0 )
{
    var_1 = self;
    var_2 = [];
    var_3 = var_0._id_77A4;
    var_4 = _id_1404( var_3._id_76AB );
    var_5 = var_0._id_6B0C;

    if ( !isdefined( var_5 ) )
        var_5 = var_3._id_6B13;

    foreach ( var_7 in var_5 )
    {
        if ( var_1 _id_1402( var_7 ) == 1 )
            var_2[var_7] = var_7;
    }

    return var_2;
}

_id_1402( var_0 )
{
    var_1 = self;
    var_2 = var_1._id_6B0B[var_0]._id_77A4;
    return var_2._id_6B0D;
}

_id_1403( var_0 )
{
    var_1 = self;
    var_2 = 0;

    if ( _func_031( var_0 ) )
        var_3 = var_1._id_6B0B[var_0]._id_77A4;
    else
        var_3 = var_0._id_77A4;

    var_2 = var_3._id_6B0F;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    return var_2;
}

_id_13F7( var_0 )
{
    return self._id_37E8[var_0];
}

_id_140F( var_0, var_1 )
{
    var_2 = self;
    var_3 = var_2 _id_13F7( var_1 );

    if ( isdefined( var_3._id_37EA ) )
        var_4 = [[ var_3._id_37EA ]]( var_0 );
    else
        var_4 = _func_22D( var_0, var_3._id_37E7 );

    return var_4;
}

_id_1423( var_0 )
{
    var_1 = self;
    var_2 = var_1 _id_13FC();
    var_3 = var_1 _id_140A();
    var_4 = var_0._id_77A4;
    var_5 = var_2 _id_1407( var_4 );
    var_6 = var_1._id_8F37;
    var_7 = var_0._id_77A4._id_39C5;
    var_8 = 1.0;
    var_0._id_39B3 = 0.1 / var_7;
    var_0._id_39B6 = 0;

    for ( var_9 = 0; var_9 < var_5; var_9++ )
    {
        var_10 = var_1 _id_1406( var_4, var_9 );
        var_11 = spawn( "script_origin", var_3.origin );
        var_11 _meth_8055( var_3, "tag_origin", var_6, ( 0, 0, 0 ) );
        var_11 _meth_861B( 0 );
        var_11 _id_037C::_id_8DA5( var_10 );
        var_0._id_8D35[var_10] = var_11;
    }
}

_id_142C( var_0 )
{
    var_1 = self;
    var_2 = var_0._id_8D35;
    var_0._id_8D35 = [];

    foreach ( var_4 in var_2 )
        var_4 thread _id_142D( var_0._id_77A4._id_39CA );
}

_id_142D( var_0 )
{
    var_1 = self;
    var_0 = max( 0.05, _id_0359::_id_1225( 0.05, var_0 ) );

    if ( isdefined( var_1 ) )
    {
        var_1 _meth_861B( 0, var_0 );
        wait( var_0 );

        if ( isdefined( var_1 ) )
            var_1 _meth_8614();

        waitframe();

        if ( isdefined( var_1 ) )
            var_1 delete();
    }
}

_id_A5CA( var_0 )
{
    var_1 = self;

    foreach ( var_3 in var_1._id_5EE4 )
        var_3 _id_13ED( var_0 );

    foreach ( var_6 in var_1._id_6B0B )
        var_6 _id_13ED( var_0 );
}

_id_13ED( var_0 )
{
    var_1 = self;

    switch ( var_1._id_77A4._id_10C5 )
    {
        case "alias":
            foreach ( var_4, var_3 in var_1._id_8D35 )
            {
                var_3 _id_142D( var_0 );
                var_1._id_8D35[var_4] = undefined;
            }

            break;
        case "soundevent":
            break;
        case "damb":
            break;
    }
}

_id_A5C8()
{
    var_0 = self;

    foreach ( var_2 in var_0._id_5EE4 )
    {
        switch ( var_2._id_77A4._id_10C5 )
        {
            case "alias":
                var_2._id_8D35 thread _id_142D( 0.05 );
                var_2._id_8D35 = [];
                break;
            case "soundevent":
                break;
            case "damb":
                break;
            default:
                break;
        }
    }

    foreach ( var_5 in var_0._id_6B0B )
    {
        foreach ( var_7 in var_5._id_8D35 )
            var_7 thread _id_142D( 0.05 );

        var_5._id_8D35 = [];
    }
}

_id_A020( var_0 )
{
    return var_0 * 0.027777778;
}

_id_AAE7( var_0 )
{
    return var_0 * 36;
}

_id_302A( var_0 )
{
    return var_0 * 0.027777778;
}

_id_AAE6( var_0 )
{
    return var_0 * 36;
}

_id_1433()
{
    var_0 = 0;

    if ( _id_140D() == 0 )
        var_0 = self _meth_8283();

    return var_0;
}
