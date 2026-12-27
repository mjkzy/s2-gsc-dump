// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main( var_0 )
{
    _id_0359::_id_2D7E( ::_id_8ED6 );
    thread _id_123B( var_0 );
    _id_0359::_id_8597( "mw3" );
}

_id_123B( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    switch ( var_0 )
    {
        case "so_nyse_ny_manhattan":
            _id_1303();
            break;
    }
}

_id_8ED6( var_0, var_1 )
{
    var_2 = 1;

    switch ( var_0 )
    {
        case "so_berlin_intro_littlebird_spawn":
            var_3 = var_1;
            var_3 thread common_scripts\utility::_id_7153( "so_littlebird_move" );
            break;
        case "so_ied_littlebird":
            var_3 = var_1;
            var_3 thread common_scripts\utility::_id_7153( "so_littlebird_move" );
            var_3 thread _id_123E();
            break;
        case "so_ied_wave4_littlebird":
            var_4 = var_1;
            var_4 thread common_scripts\utility::_id_7153( "so_littlebird_move_distant" );
            var_4 thread _id_123E();
            break;
        case "so_ied_wave3_tank":
            var_5 = var_1;
            var_5 thread _id_12C1();
            break;
        case "so_nyse_littlebird_spawn":
            var_3 = var_1;
            var_3 common_scripts\utility::_id_7153( "so_nymn_littlebird_move" );
            break;
        case "so_start_harbor_player_hind":
            var_6 = var_1;
            var_6 common_scripts\utility::_id_7153( "so_hind_player" );
            break;
        case "so_harbor_ally_helis":
            var_7 = var_1;

            foreach ( var_3 in var_7 )
                var_3 thread common_scripts\utility::_id_7153( "so_hind_allies" );

            break;
        case "so_harbor_kill_helis":
            var_7 = var_1;

            foreach ( var_3 in var_7 )
                var_3 common_scripts\utility::_id_93D5( "so_hind_allies" );

            break;
        case "so_start_harbor_exit_hind":
            var_12 = var_1;
            var_12 common_scripts\utility::_id_7153( "so_exit_hind_player" );
            break;
        case "so_harbor_enemy_chopper_flyover":
            var_13 = var_1;
            var_13 _id_0321::_id_71AB( "so_sub_hind_flyover" );
            break;
        case "so_sub_missile_launch":
            var_14 = var_1;
            _id_123C( var_14 );
            break;
        default:
            var_2 = 0;
    }

    return var_2;
}

_id_1303()
{
    _id_035A::_id_29EF( "fire_wood_med", ( -945, -2847, 262 ), "steff_01", 1000, 1.0 );
    _id_035A::_id_29EF( "fire_wood_med", ( -1181, -2926, 55 ), "steff_02", 1000, 1.0 );
    _id_035A::_id_29EF( "fire_wood_med_tight", ( -1004, -2927, 42 ), "steff_03", 1000, 1.0 );
    _id_035A::_id_29EF( "fire_crackle_med_tight", ( -902, -2716, 66 ), "steff_04", 1000, 1.0 );
    _id_035A::_id_29EF( "fire_wood_med_tight", ( -909, -2636, 36 ), "steff_05", 1000, 1.0 );
    _id_035A::_id_29EF( "fire_wood_med", ( -686, -2120, 91 ), "steff_car", 1000, 1.0 );
    common_scripts\utility::_id_7157( "road_flare_lp_tight", ( -141, 271, 2 ) );
    common_scripts\utility::_id_7157( "road_flare_lp_tight", ( -259, 579, 2 ) );
    common_scripts\utility::_id_7157( "road_flare_lp_tight", ( -475, 980, 10 ) );
    common_scripts\utility::_id_7157( "road_flare_lp_tight", ( -704, 311, -7 ) );
    _id_035A::_id_29EF( "fire_crackle_med_tight", ( -471, 1856, -22 ), "pre_stock_01", 1000, 1.0 );
}

_id_123C( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    waitframe();
    var_0 playsound( "russian_sub_missile_launch" );
    wait 1.25;
    var_0 playsound( "russian_sub_missile_launch_boom" );
}

_id_123E()
{
    level._id_11CB._id_272E = ( 0, 0, 0 );
    self waittill( "deathspin" );
    thread _id_123D();
    thread common_scripts\utility::_id_7153( "so_littlebird_helicopter_dying_loop" );
    common_scripts\utility::_id_A732( "death", "crash_done" );
    thread common_scripts\utility::_id_71A9( "so_littlebird_helicopter_crash", level._id_11CB._id_272E );
}

_id_123D()
{
    self endon( "death" );

    for (;;)
    {
        if ( isdefined( self ) )
        {
            self.origin = level._id_11CB._id_272E;
            waitframe();
        }
    }
}

_id_12C1()
{
    _id_122D( "ied_tank_01", "us_tank_treads_lp_02", "us_tank_move_low_lp", "us_tank_idle_lp" );
    _id_1330();
}

_id_122D( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( self ) )
    {
        level._id_11CB._id_53E0 = spawn( "script_origin", self.origin );
        var_4 = spawn( "script_origin", self.origin );
        var_5 = spawn( "script_origin", self.origin );
        var_6 = spawn( "script_origin", self.origin );
        level._id_11CB._id_53E0._id_39B1 = 1;
        var_7 = level._id_11CB._id_53E0;
        var_8 = level._id_11CB._id_53E0._id_39B1;
        var_4 _meth_8055( self );
        var_6 _meth_8055( self );
        var_5 _meth_8055( self );

        if ( isdefined( var_4 ) || isdefined( var_1 ) )
            var_4 _meth_861D( var_1 );

        if ( isdefined( var_5 ) || isdefined( var_2 ) )
            var_5 _meth_861D( var_2 );

        if ( isdefined( var_6 ) || isdefined( var_3 ) )
            var_6 _meth_861D( var_3 );

        var_4 _meth_861B( 0.0 );
        var_5 _meth_861B( 0.0 );
        var_6 _meth_861B( 0.0 );
        wait 0.3;
        _id_122E( var_7, var_4, var_5, var_6, 1, 5, var_8 );
    }
}

_id_122E( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_4 = 1;
    var_5 = 5;
    thread _id_122C( var_0, var_1, var_2, var_3 );
    thread _id_1205();
    var_0 endon( "instance_killed" );
    var_7 = 0;

    for (;;)
    {
        if ( isdefined( self ) )
        {
            var_8 = self _meth_8283();
            var_8 = _func_0AF( var_8, var_5 );
            var_8 = _id_0359::_id_12D2( var_7, var_8, 0.1 );
            var_9 = _id_0359::_id_2D77( var_8, var_4, var_5, level._id_11CB._id_37EE["veh_drive_vol"] );
            var_10 = _id_0359::_id_2D77( var_8, var_4, var_5, level._id_11CB._id_37EE["veh_idle_vol"] );
            var_2 _meth_861B( var_9, 0.1 );
            var_1 _meth_861B( var_9, 0.1 );
            var_3 _meth_861B( var_10, 0.1 );
            var_7 = var_8;
            wait 0.1;
        }
    }
}

_id_1205()
{
    level._id_11CB._id_37EE["veh_drive_vol"] = [ [ 0.0, 0.0 ], [ 0.05, 0.1 ], [ 0.1, 0.1 ], [ 0.2, 0.2 ], [ 0.3, 0.3 ], [ 0.4, 0.4 ], [ 0.5, 0.5 ], [ 0.6, 0.6 ], [ 0.8, 0.8 ], [ 1.0, 1.0 ] ];
    level._id_11CB._id_37EE["veh_idle_vol"] = [ [ 0.0, 1.0 ], [ 0.05, 0.85 ], [ 0.1, 0.6 ], [ 0.2, 0.5 ], [ 0.3, 0.4 ], [ 0.4, 0.1 ], [ 0.5, 0.0 ], [ 0.6, 0.0 ], [ 0.8, 0.0 ], [ 1.0, 0.0 ] ];
}

_id_122C( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( self ) )
    {
        self waittill( "death" );
        var_0 notify( "instance_killed" );
        thread _id_1219( var_1, 5 );
        thread _id_1219( var_2, 5 );
        thread _id_1219( var_3, 5 );
    }
}

_id_1330()
{
    self endon( "death" );

    if ( isdefined( self ) )
    {
        for (;;)
        {
            self waittill( "weapon_fired" );
            var_0 = _func_0A5( 0.2, 0.4 );
            thread common_scripts\utility::_id_71A9( "us_tank_big_boom", self.origin );
            thread common_scripts\utility::_id_71A9( "us_tank_fire_dist", self.origin );
            thread common_scripts\utility::_id_71A9( "us_tank_fire_close", self.origin );
            thread common_scripts\utility::_id_71A9( "us_tank_fire_hi_ring", self.origin );
            thread common_scripts\utility::_id_71A9( "us_tank_fire_lfe", self.origin );
            wait 0.2;
            thread common_scripts\utility::_id_71A9( "us_tank_dist_verb", self.origin );
            wait( var_0 );
        }
    }
}

_id_1219( var_0, var_1 )
{
    var_0 _meth_861B( 0.0, var_1 );
    wait( var_1 + 0.05 );
    var_0 _meth_8612();
    waitframe();
    var_0 delete();
}
