// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_527E( var_0 )
{
    common_scripts\utility::_id_2793( "vehicle_free_path_debug", 0 );
    _id_2340( 1 );
    _id_87C7();
    level._id_372F = [];
    level._id_33E8 = ::_id_A310;
    level._id_A31C = _id_8830( var_0 );
    common_scripts\utility::_id_7F77( "enable_free_path", ::_id_3625 );
}

_id_87C7()
{
    if ( !isdefined( level._id_3E7E ) )
        level._id_3E7E = -4000;

    if ( !isdefined( level._id_3E7C ) )
        level._id_3E7C = -2000;

    if ( !isdefined( level._id_3E7B ) )
        level._id_3E7B = 100;

    if ( !isdefined( level._id_3E82 ) )
        level._id_3E82 = 650;

    if ( !isdefined( level._id_3E81 ) )
        level._id_3E81 = 2000;

    if ( !isdefined( level._id_3E7D ) )
        level._id_3E7D = 4000;

    if ( !isdefined( level._id_3E7F ) )
        level._id_3E7F = 1.0;

    if ( !isdefined( level._id_3E80 ) )
        level._id_3E80 = 0.6;

    if ( !isdefined( level._id_3E7A ) )
        level._id_3E7A = 1.6;

    if ( !isdefined( level._id_3E83 ) )
        level._id_3E83 = 200;

    if ( !isdefined( level._id_3E84 ) )
        level._id_3E84 = 200;

    if ( !isdefined( level._id_3E86 ) )
        level._id_3E86 = 25.0;

    if ( !isdefined( level._id_3E79 ) )
        level._id_3E79 = 200;

    if ( !isdefined( level._id_3E85 ) )
        level._id_3E85 = 0.9;
}

_id_3625()
{
    level endon( "stop_vehicle_free_path" );

    for (;;)
    {
        self waittill( "trigger", var_0 );
        var_0 notify( "enable_free_path" );
    }
}

_id_2340( var_0 )
{
    level notify( "stop_vehicle_free_path" );
    level._id_A31C = undefined;
    level._id_64E5 = undefined;

    if ( var_0 && isdefined( level._id_372F ) )
    {
        foreach ( var_2 in level._id_372F )
        {
            if ( !_func_279( var_2 ) )
                var_2 delete();
        }
    }

    level._id_372F = undefined;

    if ( isdefined( level.player._id_3401 ) && isdefined( level.player._id_3401._id_7761 ) )
        level.player._id_3401._id_7761 = undefined;
}

_id_9017( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( level._id_372F ) )
        level._id_372F = [];

    if ( level._id_372F.size >= 8 )
        return undefined;

    if ( var_2 && var_3 )
    {
        var_4 = getentarray( self.target, "targetname" );
        var_5 = [];

        foreach ( var_7 in var_4 )
        {
            if ( var_7._id_003B == "info_vehicle_node" )
                continue;

            var_5[var_5.size] = var_7;
        }

        var_5 = common_scripts\utility::_id_40B0( self.origin, var_5 );

        foreach ( var_11, var_10 in var_5 )
            var_10 thread _id_0321::_id_0961( ::_id_4927, self, var_11 );

        var_12 = _id_0321::_id_9016();
        var_12 waittill( "guy_entered" );
        wait 3;

        if ( !self._id_7E77.size )
            return undefined;
    }
    else
        var_12 = _id_0321::_id_9016();

    var_12._id_3250 = 1;
    var_12._id_4B3C = var_2;
    var_12 thread _id_032A::_id_A2E0();

    if ( isdefined( var_0 ) )
        var_12 _meth_822B( var_0 );

    if ( var_1 )
    {
        wait 0.15;
        var_12 _id_5C5F( 1, var_0 );
    }
    else
    {
        var_12 thread _id_5C5F( 0, var_0 );
        var_12 thread _id_032A::_id_0645( var_12 );
    }

    return var_12;
}

_id_5C5F( var_0, var_1 )
{
    self endon( "death" );
    self endon( "script_crash_vehicle" );

    if ( !var_0 )
    {
        level endon( "stop_vehicle_free_path" );
        common_scripts\utility::_id_A732( "enable_free_path", "reached_end_node" );
    }

    var_2 = _id_4235( self.origin );

    if ( isdefined( level._id_33E8 ) )
        var_2 thread [[ level._id_33E8 ]]( self, var_1 );

    thread _id_A2E6();
}

_id_4235( var_0 )
{
    var_0 = ( var_0[0], var_0[1], 0 );
    var_1 = common_scripts\utility::_id_40B0( var_0, level._id_A31C, undefined, 3 );
    var_2 = var_1[0];
    var_3 = var_2._id_00D4;

    if ( var_1[1]._id_00D4 < var_3 )
    {
        var_2 = var_1[1];
        var_3 = var_2._id_00D4;
    }

    if ( var_1[2]._id_00D4 < var_3 )
        var_2 = var_1[2];

    return var_2;
}

_id_4927( var_0, var_1 )
{
    _id_032A::_id_067F( var_0, var_1 );
}

_id_8830( var_0 )
{
    var_1 = _id_27B0( var_0 );
    _id_090E( var_1 );
    return var_1;
}

_id_27B0( var_0 )
{
    var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );
    var_2 = [];
    var_3 = 0;
    var_4 = var_1;

    for (;;)
    {
        var_5 = var_1;

        if ( isdefined( var_1.target ) )
            var_5 = common_scripts\utility::_id_46B5( var_1.target, "targetname" );

        var_1.origin = _id_3488( var_1.origin );
        var_2[var_2.size] = var_1;
        var_1._id_66AB = var_5;
        var_1._id_76C3 = var_4;
        var_1._id_24A8 = [];
        var_1._id_24AB = [];
        var_1._id_24A9 = [];
        var_1._id_6C5A = [];
        var_1._id_6C5A["left"] = var_1.origin;
        var_6 = common_scripts\utility::_id_46B5( var_1.script_exploder, "script_linkname" );
        var_6.origin = _id_3488( var_6.origin );
        var_1._id_6C5A["right"] = var_6.origin;
        var_1._id_7EB2 = distance( var_1._id_6C5A["right"], var_1._id_6C5A["left"] );
        var_1._id_6162 = ( var_1._id_6C5A["left"] + var_1._id_6C5A["right"] ) * 0.5;
        var_1._id_00D4 = var_3;
        var_3++;

        if ( var_1 == var_5 )
            break;

        var_4 = var_1;
        var_1 = var_5;
    }

    foreach ( var_8 in var_2 )
    {
        if ( var_8._id_66AB == var_8 )
            continue;

        var_9 = var_8._id_6162;
        var_10 = var_8._id_66AB._id_6162;
        var_11 = vectortoangles( var_9 - var_10 );
        var_12 = anglestoright( var_11 );
        var_13 = var_8._id_7EB2 * 0.5;
        var_8._id_6C5A["left"] = var_8._id_6162 + var_12 * var_13;
        var_8._id_6C5A["left_warning"] = var_8._id_6162 + var_12 * var_13 * level._id_3E85;
        var_8._id_6C5A["right"] = var_8._id_6162 + var_12 * var_13 * -1;
        var_8._id_6C5A["right_warning"] = var_8._id_6162 + var_12 * var_13 * -1 * level._id_3E85;
    }

    foreach ( var_8 in var_2 )
        var_8._id_3022 = distance( var_8._id_6162, var_8._id_66AB._id_6162 );

    return var_2;
}

_id_090E( var_0 )
{
    var_1 = common_scripts\utility::_id_46B7( "road_path_col", "targetname" );

    foreach ( var_3 in var_1 )
    {
        var_4 = common_scripts\utility::_id_46B5( var_3.target, "targetname" );
        var_3.origin = _id_3488( var_3.origin );
        var_4.origin = _id_3488( var_4.origin );
        var_3._id_6C60 = var_4;
        var_4._id_6C60 = var_3;
    }

    foreach ( var_7 in var_0 )
    {
        foreach ( var_3 in var_1 )
        {
            if ( !isdefined( var_3._id_5D86 ) )
                _id_0910( var_7, var_3 );
        }
    }
}

_id_0910( var_0, var_1 )
{
    if ( var_0 == var_0._id_66AB )
        return;

    if ( !_id_990C( var_0, var_1 ) )
        return;

    var_2 = var_1._id_6C60;
    var_3 = _id_42D0( var_1.origin, var_0._id_6162, var_0._id_66AB._id_6162 );
    var_4 = _id_42D0( var_2.origin, var_0._id_6162, var_0._id_66AB._id_6162 );
    var_1._id_775E = var_3["progress"];
    var_1._id_6A15 = var_3["offset"];
    var_2._id_775E = var_4["progress"];
    var_2._id_6A15 = var_4["offset"];

    if ( var_3["progress"] < var_4["progress"] )
    {
        _id_090D( var_0, var_1, var_2 );
        var_0._id_24A8[var_0._id_24A8.size] = var_1;
        var_1._id_5D86 = 1;
    }
    else
    {
        _id_090D( var_0, var_2, var_1 );
        var_0._id_24A8[var_0._id_24A8.size] = var_2;
        var_1._id_5D86 = 1;
    }
}

_id_990C( var_0, var_1 )
{
    var_2[0] = var_0._id_6C5A["left"];
    var_2[1] = var_0._id_6C5A["right"];
    var_2[2] = var_0._id_66AB._id_6C5A["right"];
    var_2[3] = var_0._id_66AB._id_6C5A["left"];
    var_3[0] = var_1.origin;
    var_3[1] = var_1._id_6C60.origin;

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        var_5 = 0;
        var_6 = 0;

        for ( var_7 = var_2.size - 1; var_6 < var_2.size; var_6++ )
        {
            if ( var_2[var_6][1] > var_3[var_4][1] != var_2[var_7][1] > var_3[var_4][1] && var_3[var_4][0] < ( var_2[var_7][0] - var_2[var_6][0] ) * ( var_3[var_4][1] - var_2[var_6][1] ) / ( var_2[var_7][1] - var_2[var_6][1] ) + var_2[var_6][0] )
                var_5 = !var_5;

            var_7 = var_6;
        }

        if ( var_5 )
            return 1;
    }

    return 0;
}

_id_090D( var_0, var_1, var_2 )
{
    var_3 = var_2._id_775E + 200;
    var_4 = var_1._id_775E - level._id_3E79;
    var_5 = undefined;
    var_6 = undefined;

    if ( var_2._id_6A15 > var_1._id_6A15 )
    {
        var_5 = var_2._id_6A15;
        var_6 = var_1._id_6A15;
    }
    else
    {
        var_5 = var_1._id_6A15;
        var_6 = var_2._id_6A15;
    }

    var_7 = var_0;
    var_8 = var_3;
    var_9 = var_4;
    var_10 = var_5;
    var_11 = var_6;

    for (;;)
    {
        var_12 = _id_431B( var_0, var_5 );
        var_13 = _id_431B( var_0, var_6 );
        var_14 = max( var_12, var_13 );
        var_15 = _func_0AF( var_3, var_14 );
        _id_0989( var_0, var_15, var_4, var_5, var_6 );

        if ( !isdefined( var_0._id_66AB ) || var_0 == var_0._id_66AB )
            break;

        var_3 = var_3 - var_14;
        var_4 = 0;

        if ( var_3 <= 0 )
            break;

        var_16 = _id_42C1( var_0, var_12, var_5 );
        var_17 = _id_42C1( var_0, var_13, var_6 );
        var_0 = var_0._id_66AB;
        var_18 = _id_42D0( var_16, var_0._id_6162, var_0._id_66AB._id_6162 );
        var_5 = var_18["offset"];
        var_19 = _id_42D0( var_17, var_0._id_6162, var_0._id_66AB._id_6162 );
        var_6 = var_19["offset"];
    }

    var_0 = var_7;
    var_3 = var_8;
    var_4 = var_9;
    var_5 = var_10;
    var_6 = var_11;

    for (;;)
    {
        if ( !isdefined( var_0._id_76C3 ) || var_0 == var_0._id_76C3 )
            break;

        if ( var_4 > 0 )
            break;

        var_16 = _id_42C1( var_0, 0, var_5 );
        var_17 = _id_42C1( var_0, 0, var_6 );
        var_0 = var_0._id_76C3;
        var_18 = _id_42D0( var_16, var_0._id_6162, var_0._id_66AB._id_6162 );
        var_5 = var_18["offset"];
        var_19 = _id_42D0( var_17, var_0._id_6162, var_0._id_66AB._id_6162 );
        var_6 = var_19["offset"];
        var_3 = max( var_18["progress"], var_19["progress"] );
        var_4 = var_4 + var_3;
        _id_0989( var_0, var_3, var_4, var_5, var_6 );
    }
}

_id_0989( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5._id_250D = [];
    var_5._id_250D["max"] = var_1;
    var_5._id_250D["min"] = var_2;

    if ( var_5._id_250D["min"] < 0 )
        var_5._id_250D["min"] = 0;

    if ( isdefined( var_0._id_66AB ) && var_0 != var_0._id_66AB )
    {

    }

    var_5._id_250D["left_offset"] = var_4;
    var_5._id_250D["right_offset"] = var_3;
    var_5._id_250D["mid_offset"] = ( var_3 + var_4 ) * 0.5;
    var_0._id_24AB[var_0._id_24AB.size] = var_5;
}

_id_0944( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2._id_378F = self;
    var_2._id_1B6E = var_0;

    if ( isdefined( var_1 ) && var_1 == 1 )
        var_2 thread _id_7CA3();

    var_2 thread _id_A0B7();
}

_id_7CA3()
{
    level endon( "stop_vehicle_free_path" );
    self._id_378F endon( "moving_obstacle_removed" );
    self._id_378F waittill( "death" );
    _id_7CA2();
}

_id_7CA2()
{
    _id_A040();
    self._id_378F notify( "moving_obstacle_removed" );
}

_id_A0B7()
{
    level endon( "stop_vehicle_free_path" );
    self._id_378F endon( "moving_obstacle_removed" );
    self._id_378F endon( "death" );
    self._id_010D = self._id_378F _id_4235( self._id_378F.origin );
    var_0 = self._id_378F _id_42D0( self._id_378F.origin, self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
    var_1 = self._id_378F _id_6490( self._id_010D, var_0["progress"], var_0["offset"] );
    self._id_010D = var_1._id_010D;

    for (;;)
    {
        var_0 = self._id_378F _id_42D0( self._id_378F.origin, self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
        var_1 = self._id_378F _id_6490( self._id_010D, var_0["progress"], var_0["offset"] );

        if ( self._id_010D != var_1._id_010D )
            self._id_010D = var_1._id_010D;

        _id_A0B6();
        wait 0.1;
    }
}

_id_A0B6()
{
    var_0 = anglestoforward( self._id_378F.angles );
    var_1 = anglestoright( self._id_378F.angles );
    self._id_266D = [];
    self._id_266D[0] = _id_3488( self._id_378F.origin + -1 * self._id_1B6E["width"] / 2 * var_1 + self._id_1B6E["length"] / 2 * var_0 );
    self._id_266D[1] = _id_3488( self._id_378F.origin + self._id_1B6E["width"] / 2 * var_1 + self._id_1B6E["length"] / 2 * var_0 );
    self._id_266D[2] = _id_3488( self._id_378F.origin + -1 * self._id_1B6E["width"] / 2 * var_1 + -1 * self._id_1B6E["length"] / 2 * var_0 );
    self._id_266D[3] = _id_3488( self._id_378F.origin + self._id_1B6E["width"] / 2 * var_1 + -1 * self._id_1B6E["length"] / 2 * var_0 );
    var_2 = [];
    var_2[0] = _id_42D0( self._id_266D[0], self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
    var_2[1] = _id_42D0( self._id_266D[1], self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
    var_2[2] = _id_42D0( self._id_266D[2], self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
    var_2[3] = _id_42D0( self._id_266D[3], self._id_010D._id_6162, self._id_010D._id_66AB._id_6162 );
    var_3 = var_2[0]["offset"];
    var_4 = var_3;
    var_5 = var_2[0]["progress"];
    var_6 = var_5;

    for ( var_7 = 1; var_7 < var_2.size; var_7++ )
    {
        if ( var_2[var_7]["offset"] < var_3 )
            var_3 = var_2[var_7]["offset"];

        if ( var_2[var_7]["offset"] > var_4 )
            var_4 = var_2[var_7]["offset"];

        if ( var_2[var_7]["progress"] < var_5 )
            var_5 = var_2[var_7]["progress"];

        if ( var_2[var_7]["progress"] > var_6 )
            var_6 = var_2[var_7]["progress"];
    }

    var_6 = var_6 + 200;
    var_5 = var_5 - 200;
    _id_A040();
    _id_7BBD( var_6, var_5, var_4, var_3 );
}

_id_7BBD( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0;
    var_5 = var_1;
    var_6 = var_2;
    var_7 = var_3;
    var_8 = self._id_010D;
    var_9 = var_8;

    for (;;)
    {
        var_10 = _id_431B( var_9, var_2 );
        var_11 = _id_431B( var_9, var_3 );
        var_12 = max( max( var_10, var_11 ), 0 );
        var_13 = _func_0AF( var_0, var_12 );

        if ( var_13 <= 0 )
            break;

        _id_0945( var_9, var_13, var_1, var_2, var_3 );

        if ( !isdefined( var_9._id_66AB ) || var_9 == var_9._id_66AB )
            break;

        var_0 = var_0 - var_12;
        var_1 = 0;

        if ( var_0 <= 0 )
            break;

        var_14 = _id_42C1( var_9, var_10, var_2 );
        var_15 = _id_42C1( var_9, var_11, var_3 );
        var_9 = var_9._id_66AB;
        var_16 = _id_42D0( var_14, var_9._id_6162, var_9._id_66AB._id_6162 );
        var_2 = var_16["offset"];
        var_17 = _id_42D0( var_15, var_9._id_6162, var_9._id_66AB._id_6162 );
        var_3 = var_17["offset"];
    }

    var_9 = var_8;
    var_0 = var_4;
    var_1 = var_5;
    var_2 = var_6;
    var_3 = var_7;

    for (;;)
    {
        if ( !isdefined( var_9._id_76C3 ) || var_9 == var_9._id_76C3 )
            break;

        if ( var_1 > 0 )
            break;

        var_14 = _id_42C1( var_9, 0, var_2 );
        var_15 = _id_42C1( var_9, 0, var_3 );
        var_9 = var_9._id_76C3;
        var_16 = _id_42D0( var_14, var_9._id_6162, var_9._id_66AB._id_6162 );
        var_2 = var_16["offset"];
        var_17 = _id_42D0( var_15, var_9._id_6162, var_9._id_66AB._id_6162 );
        var_3 = var_17["offset"];
        var_0 = max( var_16["progress"], var_17["progress"] );
        var_1 = var_1 + var_0;

        if ( var_0 <= 0 )
            break;

        _id_0945( var_9, var_0, var_1, var_2, var_3 );
    }
}

_id_A040()
{
    foreach ( var_1 in level._id_A31C )
    {
        foreach ( var_3 in var_1._id_24A9 )
        {
            if ( var_3._id_0117 == self )
                var_1._id_24A9 = common_scripts\utility::_id_0F93( var_1._id_24A9, var_3 );
        }
    }
}

_id_0945( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5._id_250D = [];
    var_5._id_0117 = self;
    var_5._id_250D["max"] = var_1;
    var_5._id_250D["min"] = var_2;

    if ( var_5._id_250D["min"] < 0 )
        var_5._id_250D["min"] = 0;

    if ( var_0._id_00D4 != 0 )
    {

    }
    else if ( var_5._id_250D["min"] < var_5._id_250D["max"] )
        return;

    var_5._id_250D["left_offset"] = var_4;
    var_5._id_250D["right_offset"] = var_3;
    var_5._id_250D["mid_offset"] = ( var_3 + var_4 ) * 0.5;
    var_0._id_24A9[var_0._id_24A9.size] = var_5;
}

_id_A310( var_0, var_1 )
{
    level endon( "stop_vehicle_free_path" );
    var_0 endon( "death" );
    var_0 notify( "enable_free_path" );

    if ( var_0._id_4B3C && !var_0._id_7E77.size )
    {
        var_0 _meth_8227();
        return;
    }

    var_2 = self;

    if ( isdefined( var_1 ) )
        var_0._id_92DF = var_1;
    else
        var_0._id_92DF = var_0 _meth_8283();

    var_0._id_AA48 = 0;
    var_0._id_7761 = var_2;
    var_0._id_775E = 0;
    var_0._id_36DF = var_0.origin;
    var_0._id_3983 = 0;
    var_0._id_647D = 0;
    var_0._id_6ED1 = gettime();
    common_scripts\utility::_id_0FB2( var_0._id_7E77, ::_id_7E6D, var_0 );
    var_0 thread _id_A2F6();
    _id_A0D8( var_0 );

    for (;;)
    {
        if ( !isalive( var_0 ) )
            break;

        if ( var_0._id_AA48 )
        {
            var_0 _meth_8227();

            foreach ( var_4 in var_0._id_7E77 )
            {
                if ( isalive( var_4 ) )
                    var_4 _meth_805A();
            }

            var_0 _meth_805A();
            wait 5;

            if ( isdefined( var_0 ) )
                var_0 delete();

            _id_A0D8();
            return;
        }

        if ( !var_0._id_AA48 && var_0 _meth_8283() < 2 )
        {
            var_0._id_647D++;

            if ( var_0._id_647D > 5 )
                var_0 _id_AA48( "move fail!" );
        }
        else
            var_0._id_647D = 0;

        var_0 _id_85EA();
        waitframe();
    }
}

_id_85EA()
{
    var_0 = self;
    var_1 = var_0._id_7761;

    if ( var_1 == var_1._id_66AB )
        return;

    var_2 = _id_42D0( var_0.origin, var_1._id_6162, var_1._id_66AB._id_6162 );
    var_3 = var_2["offset"];
    var_4 = var_1._id_7EB2;
    var_5 = _id_6490( var_1, var_2["progress"], var_3 );
    var_6 = var_5._id_775E;
    var_7 = var_5._id_6A15;
    var_1 = var_5._id_010D;
    var_0._id_7761 = var_1;
    var_0._id_775E = var_6;

    if ( var_1 == var_1._id_66AB )
        return;

    var_8 = _id_6490( var_1, var_6 + var_0._id_3983, var_7 );
    var_9 = var_8._id_775E;
    var_10 = var_8._id_6A15;
    var_11 = var_8._id_010D;
    var_12 = _id_416B( var_11, var_9 );
    var_13 = _id_425B( var_11, var_9, var_10, 1 );
    var_14 = 0;

    if ( isdefined( var_13["dodge1"] ) )
    {
        var_10 = var_13["dodge1"];
        var_14 = 1;

        if ( isdefined( var_12["right"] ) && var_10 > var_12["right"] )
            var_10 = var_13["dodge2"];

        if ( isdefined( var_12["left"] ) && var_10 < var_12["left"] )
            var_10 = var_13["dodge2"];
    }

    if ( isdefined( var_12["right"] ) && var_10 > var_12["right"] )
    {
        var_10 = var_12["right"];
        var_14 = 1;
    }

    if ( isdefined( var_12["left"] ) && var_10 < var_12["left"] )
    {
        var_10 = var_12["left"];
        var_14 = 1;
    }

    var_15 = 0;
    var_0._id_36DF = var_0 _id_43C3( var_11, var_9, var_10, var_15 );
    var_16 = _id_0321::_id_415F( var_0.origin, var_0.angles, var_0._id_36DF );
    var_17 = 1.0;

    if ( var_16 > 0.9659 )
        var_17 = 1.0;
    else if ( var_16 > 0.866 )
        var_17 = 0.85;
    else if ( var_16 > 0.7071 )
        var_17 = 0.65;
    else if ( var_16 > 0.5 )
        var_17 = 0.4;
    else
        var_17 = 0.1;

    var_18 = max( var_0._id_92DF * var_17, level._id_3E86 );
    var_0 _meth_8224( var_0._id_36DF, var_18 );

    if ( isdefined( level.player._id_3401 ) )
        var_0 _id_6023( var_17 );
}

_id_425B( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_3 ) && var_3 == 1 )
    {
        foreach ( var_5 in var_0._id_24AB )
            var_5._id_4B4A = 0;

        foreach ( var_5 in var_0._id_24A9 )
            var_5._id_4B4A = 0;
    }

    var_9 = [];
    var_10 = common_scripts\utility::_id_0F73( var_0._id_24AB, var_0._id_24A9 );

    foreach ( var_5 in var_10 )
    {
        if ( var_5._id_4B4A == 1 )
            continue;

        if ( isdefined( var_5._id_0117 ) && isdefined( var_5._id_0117._id_378F ) && var_5._id_0117._id_378F == self )
            continue;

        if ( var_1 < var_5._id_250D["min"] )
            continue;

        if ( var_1 > var_5._id_250D["max"] )
            continue;

        if ( var_2 < var_5._id_250D["left_offset"] )
            continue;

        if ( var_2 > var_5._id_250D["right_offset"] )
            continue;

        var_12 = var_5._id_250D["right_offset"] + 50;
        var_13 = var_5._id_250D["left_offset"] - 50;
        var_5._id_4B4A = 1;
        var_14 = _id_425B( var_0, var_1, var_12 );
        var_15 = _id_425B( var_0, var_1, var_13 );

        if ( var_14.size > 0 )
        {
            if ( var_14["dodge1"] > var_12 )
                var_12 = var_14["dodge1"];

            if ( var_14["dodge2"] > var_12 )
                var_12 = var_14["dodge2"];

            if ( var_14["dodge1"] < var_13 )
                var_13 = var_14["dodge1"];

            if ( var_14["dodge2"] < var_13 )
                var_13 = var_14["dodge2"];
        }

        if ( var_15.size > 0 )
        {
            if ( var_15["dodge1"] > var_12 )
                var_12 = var_15["dodge1"];

            if ( var_15["dodge2"] > var_12 )
                var_12 = var_15["dodge2"];

            if ( var_15["dodge1"] < var_13 )
                var_13 = var_15["dodge1"];

            if ( var_15["dodge2"] < var_13 )
                var_13 = var_15["dodge2"];
        }

        var_16 = ( var_12 + var_13 ) * 0.5;

        if ( var_2 > var_16 )
        {
            var_9["dodge1"] = var_12;
            var_9["dodge2"] = var_13;
        }
        else
        {
            var_9["dodge1"] = var_13;
            var_9["dodge2"] = var_12;
        }

        break;
    }

    return var_9;
}

_id_A0D8( var_0 )
{
    var_1 = [];

    foreach ( var_3 in level._id_372F )
    {
        if ( !isalive( var_3 ) )
            continue;

        if ( var_3._id_AA48 )
            continue;

        var_1[var_1.size] = var_3;
    }

    level._id_372F = var_1;

    if ( isalive( var_0 ) && !var_0._id_AA48 )
    {
        if ( !common_scripts\utility::_id_0F79( level._id_372F, var_0 ) )
        {
            level._id_372F[level._id_372F.size] = var_0;

            if ( 1 )
                level._id_372F = common_scripts\utility::_id_0FA4( level._id_372F, ::_id_4388 );
        }
    }

    var_5 = level._id_3E83;
    var_6 = 200;

    foreach ( var_3 in level._id_372F )
    {
        var_3._id_7240 = var_5;
        var_5 = var_5 + level._id_3E84;
        var_3._id_3983 = var_6;
        var_6 = var_6 + 100;
    }
}

_id_4388()
{
    var_0 = 0;
    var_1 = 0;
    var_2 = self._id_7761;

    if ( !isdefined( var_2 ) || !isdefined( self._id_775E ) )
        return 0;

    var_3 = common_scripts\utility::_id_44BD( var_2.target, "targetname" );
    var_0 = self._id_775E;

    for (;;)
    {
        if ( !isdefined( var_2.targetname ) )
            break;

        var_3 = var_2;
        var_2 = common_scripts\utility::_id_44BD( var_2.targetname, "target" );

        if ( !isdefined( var_2 ) )
            break;

        var_1++;
        var_0 = var_0 + _func_0E1( var_3.origin, var_2.origin );
    }

    return var_0;
}

_id_302E()
{
    return _func_211( self.origin, level.player.origin );
}

_id_A2F6()
{
    self waittill( "death" );
    waitframe();
    _id_A0D8();
}

_id_7E6D( var_0 )
{
    self waittill( "death" );

    if ( isdefined( var_0 ) )
        var_0 _id_AA48( "driver died!" );
}

_id_A2E6()
{
    level endon( "stop_vehicle_free_path" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "veh_contact", var_0, var_1, var_2, var_3, var_4 );

        if ( isdefined( var_3 ) )
        {
            var_5 = length( var_3 ) / 63360.0 * 60.0 * 60.0;

            if ( var_5 > 20.0 )
                _id_AA48( "crash" );
        }
    }
}

_id_AA48( var_0 )
{
    self._id_AA48 = 1;
}

_id_6023( var_0 )
{
    if ( !isdefined( level.player._id_3401._id_7761 ) )
        level.player._id_3401._id_7761 = _id_4235( level.player._id_3401.origin );

    var_1 = _id_42D0( level.player._id_3401.origin, level.player._id_3401._id_7761._id_6162, level.player._id_3401._id_7761._id_66AB._id_6162 );
    var_2 = _id_6490( level.player._id_3401._id_7761, var_1["progress"], var_1["offset"] );
    var_3 = var_2._id_775E;
    var_4 = var_2._id_6A15;
    level.player._id_3401._id_7761 = var_2._id_010D;
    var_5 = _id_775F( self._id_7761, self._id_775E, var_2._id_010D, var_2._id_775E );
    var_5 = var_5 - self._id_7240;

    if ( var_5 < level._id_3E7E )
    {
        if ( gettime() > self._id_6ED1 + 2000 )
        {
            _id_AA48( "too far behind" );
            return;
        }
    }
    else if ( var_5 > level._id_3E7D )
    {
        if ( gettime() > self._id_6ED1 + 2000 )
        {
            _id_AA48( "too far ahead" );
            return;
        }
    }
    else
        self._id_6ED1 = gettime();

    if ( var_0 < 0.6 )
        return;

    var_6 = _id_4234( var_5 );
    var_7 = max( level.player._id_3401 _meth_8283() * var_6, level._id_3E86 );

    if ( self _meth_8226() )
        self _meth_822B( var_7 );
    else
        self _meth_8280( var_7 );
}

_id_4234( var_0 )
{
    var_1 = level._id_3E7F;

    if ( var_0 < level._id_3E7C )
        var_1 = level._id_3E7A;
    else if ( var_0 > level._id_3E81 )
        var_1 = level._id_3E80;
    else if ( var_0 < level._id_3E7B )
    {
        var_2 = level._id_3E7B - level._id_3E7C;
        var_3 = ( level._id_3E7B - var_0 ) / var_2;
        var_4 = level._id_3E7A - level._id_3E7F;
        var_1 = var_3 * var_4 + level._id_3E7F;
    }
    else if ( var_0 > level._id_3E82 )
    {
        var_2 = level._id_3E81 - level._id_3E82;
        var_3 = ( var_0 - level._id_3E82 ) / var_2;
        var_4 = level._id_3E80 - level._id_3E7F;
        var_1 = var_3 * var_4 + level._id_3E7F;
    }
    else
        var_5 = level._id_3E7F;

    return var_1;
}

_id_775F( var_0, var_1, var_2, var_3 )
{
    while ( var_0._id_00D4 > var_2._id_00D4 )
    {
        var_0 = var_0._id_76C3;
        var_1 = var_1 + var_0._id_3022;
    }

    while ( var_2._id_00D4 > var_0._id_00D4 )
    {
        var_2 = var_2._id_76C3;
        var_3 = var_3 + var_2._id_3022;
    }

    return var_1 - var_3;
}

_id_42D0( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = vectornormalize( var_2 - var_1 );
    var_5 = var_0 - var_1;
    var_6 = vectordot( var_5, var_4 );
    var_7 = var_1 + var_4 * var_6;
    var_3["progress"] = var_6;
    var_3["offset"] = _func_0E1( var_7, var_0 );
    var_8 = anglestoright( vectortoangles( var_4 ) );
    var_9 = vectornormalize( var_7 - var_0 );
    var_10 = vectordot( var_8, var_9 );
    var_3["side"] = "right";

    if ( var_10 > 0 )
    {
        var_3["offset"] = var_3["offset"] * -1;
        var_3["side"] = "left";
    }

    return var_3;
}

_id_431B( var_0, var_1 )
{
    var_2 = var_0._id_3022;
    var_3 = undefined;

    if ( var_1 > 0 )
        var_3 = _id_42D0( var_0._id_66AB._id_6C5A["right"], var_0._id_6162, var_0._id_66AB._id_6162 );
    else
        var_3 = _id_42D0( var_0._id_66AB._id_6C5A["left"], var_0._id_6162, var_0._id_66AB._id_6162 );

    var_4 = var_1 / var_3["offset"];
    var_5 = ( var_3["progress"] - var_2 ) * var_4;
    return var_5 + var_2;
}

_id_416B( var_0, var_1 )
{
    var_2 = [];

    if ( isdefined( var_0._id_66AB._id_6C5A["right_warning"] ) )
    {
        var_3 = _id_42D0( var_0._id_6C5A["right_warning"], var_0._id_6162, var_0._id_66AB._id_6162 );
        var_4 = _id_42D0( var_0._id_66AB._id_6C5A["right_warning"], var_0._id_6162, var_0._id_66AB._id_6162 );
        var_5 = var_1 / ( var_4["progress"] - var_3["progress"] );
        var_2["right"] = var_3["offset"] + var_5 * ( var_4["offset"] - var_3["offset"] );
    }

    if ( isdefined( var_0._id_66AB._id_6C5A["left_warning"] ) )
    {
        var_3 = _id_42D0( var_0._id_6C5A["left_warning"], var_0._id_6162, var_0._id_66AB._id_6162 );
        var_4 = _id_42D0( var_0._id_66AB._id_6C5A["left_warning"], var_0._id_6162, var_0._id_66AB._id_6162 );
        var_5 = var_1 / ( var_4["progress"] - var_3["progress"] );
        var_2["left"] = var_3["offset"] + var_5 * ( var_4["offset"] - var_3["offset"] );
    }

    return var_2;
}

_id_42C1( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_4 = vectortoangles( var_0._id_66AB._id_6162 - var_0._id_6162 );
    var_5 = anglestoforward( var_4 );
    var_6 = anglestoright( var_4 );
    return var_0._id_6162 + var_5 * var_1 + var_6 * var_2;
}

_id_43C3( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_42C1( var_0, var_1, var_2, var_3 );
    return _id_3488( var_4 );
}

_id_3488( var_0 )
{
    var_1 = _func_080( var_0 + ( 0, 0, 100 ), var_0 + ( 0, 0, -100 ) );

    if ( var_1 == var_0 + ( 0, 0, -100 ) )
    {
        var_2 = bullettrace( var_0 + ( 0, 0, 100 ), var_0 + ( 0, 0, -100 ), 0, undefined, 0, 0, 1, 0, 0 );

        if ( var_2["position"] == var_1 )
            return var_0;

        if ( isdefined( var_2["surfacetype"] ) && issubstr( var_2["surfacetype"], "water" ) )
            var_1 = var_2["position"];

        return var_0;
    }

    return var_1;
}

_id_6490( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();

    for (;;)
    {
        var_4 = var_0._id_3022;

        if ( isdefined( var_2 ) )
            var_4 = _id_431B( var_0, var_2 );

        if ( var_1 > var_4 )
        {
            if ( var_0 == var_0._id_66AB )
                break;

            var_5 = _id_42C1( var_0, var_4, var_2 );
            var_1 = var_1 - var_4;
            var_0 = var_0._id_66AB;
            var_6 = _id_42D0( var_5, var_0._id_6162, var_0._id_66AB._id_6162 );
            var_2 = var_6["offset"];
            continue;
        }

        if ( var_1 < 0 )
        {
            if ( var_0 == var_0._id_76C3 )
                break;

            var_5 = _id_42C1( var_0, 0, var_2 );
            var_0 = var_0._id_76C3;
            var_6 = _id_42D0( var_5, var_0._id_6162, var_0._id_66AB._id_6162 );
            var_1 = var_1 + var_6["progress"];
            var_2 = var_6["offset"];
            continue;
        }

        break;
    }

    var_3._id_010D = var_0;
    var_3._id_775E = var_1;
    var_3._id_6A15 = var_2;
    return var_3;
}

_id_2AE7()
{

}

_id_2AD9()
{
    level endon( "stop_free_path_debug" );
    _func_18C( "!!!!DEBUG PATH!!!!" );
    var_0 = undefined;
    var_1 = undefined;

    for (;;)
    {
        if ( !isdefined( level._id_A31C ) )
        {
            waitframe();
            continue;
        }

        var_2 = level._id_A31C;

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        {
            var_4 = var_2[var_3];

            if ( isdefined( var_4._id_66AB._id_6C5A["left_warning"] ) )
            {

            }

            if ( isdefined( var_4._id_66AB._id_6C5A["right_warning"] ) )
            {

            }

            foreach ( var_6 in var_4._id_24AB )
                var_4 _id_33AA( var_6._id_250D, ( 0.5, 0, 1 ) );

            foreach ( var_6 in var_4._id_24A9 )
                var_4 _id_33AA( var_6._id_250D, ( 1, 0, 0.5 ) );

            foreach ( var_11 in var_4._id_24A8 )
            {
                var_12 = var_11.origin;
                var_13 = var_11._id_6C60.origin;
            }
        }

        waitframe();
    }
}

_id_2AC1( var_0 )
{
    var_1 = ( 0.2, 0.2, 1 );

    if ( var_0 )
    {

    }
    else
    {

    }

    {

    }
}

_id_33AA( var_0, var_1 )
{
    var_2 = _id_42C1( self, var_0["min"], var_0["left_offset"] );
    var_3 = _id_42C1( self, var_0["max"], var_0["left_offset"] );
    var_2 = _id_42C1( self, var_0["min"], var_0["right_offset"] );
    var_3 = _id_42C1( self, var_0["max"], var_0["right_offset"] );
    var_2 = _id_42C1( self, var_0["min"], var_0["right_offset"] );
    var_3 = _id_42C1( self, var_0["min"], var_0["left_offset"] );
    var_2 = _id_42C1( self, var_0["max"], var_0["right_offset"] );
    var_3 = _id_42C1( self, var_0["max"], var_0["left_offset"] );
}
