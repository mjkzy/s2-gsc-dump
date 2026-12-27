// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_02C8::main();
    _id_506E();
    level.player thread _id_5078();
    level.player._id_4870["incendiary_grenade"] = 45;
    anim._id_4870["AI_incendiary_grenade"] = _func_0A4( 0, 20000 );
    var_0 = _func_0CD();

    if ( var_0.size > 0 )
        _id_0321::_id_0FAA( var_0, ::_id_5078 );
}

_id_506E()
{
    level._effect["molotov_explode_floor_ig_01"] = loadfx( "vfx/explosion/molotov_cocktail_impact" );
    level._effect["molotov_explode_wall_ig_01"] = loadfx( "vfx/explosion/molotov_cocktail_impact" );
    level._effect["molotov_explode_ceiling_ig_01"] = loadfx( "vfx/explosion/molotov_cocktail_impact" );
    level._effect["molotov_fire_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_core" );
    level._effect["molotov_fire_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_core_wall" );
    level._effect["molotov_fire_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_core" );
    level._effect["molotov_fire_sm_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_fire_sm_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_fire_sm_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_splash_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_inner_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_inner_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_inner_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_lrg" );
    level._effect["molotov_splash_outer_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_splash_outer_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_splash_outer_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_med" );
    level._effect["molotov_drip_floor_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_sml" );
    level._effect["molotov_drip_wall_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_wall_linger" );
    level._effect["molotov_drip_ceiling_ig_01"] = loadfx( "vfx/fire/fire_molotov_cocktail_sml" );
    _id_506F( "molotov" );
    level._id_507B["molotov"] = spawnstruct();
    level._id_507B["molotov"]._id_1DAC = 20;
    level._id_507B["molotov"]._id_3BB5 = 10;
    level._id_507B["molotov"]._id_3BB0 = 0;
    level._id_507B["molotov"]._id_686E = 20;
    level._id_507B["molotov"]._id_5DA1 = 0;
    level._id_507B["molotov"]._id_5DA0 = undefined;
    level._id_507B["molotov"]._id_2997["fire"] = [];
    level._id_507B["molotov"]._id_2997["fire"]["floor"] = 70;
    level._id_507B["molotov"]._id_2997["fire"]["wall"] = 15;
    level._id_507B["molotov"]._id_2997["fire"]["ceiling"] = 15;
    level._id_507B["molotov"]._id_2997["fire_sm"] = [];
    level._id_507B["molotov"]._id_2997["fire_sm"]["floor"] = 70;
    level._id_507B["molotov"]._id_2997["fire_sm"]["wall"] = 70;
    level._id_507B["molotov"]._id_2997["fire_sm"]["ceiling"] = 70;
    level._id_507B["molotov"]._id_2997["drip"] = 15;
    level._id_507B["molotov"]._id_2997["splash_emit"] = 0;
    level._id_507B["molotov"]._id_2997["splash"] = 10;
    level._id_507B["molotov"]._id_2997["splash_inner"] = 10;
    level._id_507B["molotov"]._id_2997["splash_outer"] = 10;
    level._id_507B["molotov"]._id_2997["linger"] = 15;
    level._id_507B["molotov"]._id_2996["fire"] = 64;
    level._id_507B["molotov"]._id_2996["fire_sm"] = 64;
    level._id_507B["molotov"]._id_2996["drip"] = 64;
    level._id_507B["molotov"]._id_2996["splash_emit"] = 0;
    level._id_507B["molotov"]._id_2996["splash"] = 64;
    level._id_507B["molotov"]._id_2996["splash_inner"] = 64;
    level._id_507B["molotov"]._id_2996["splash_outer"] = 64;
    level._id_507B["molotov"]._id_2996["linger"] = 64;
    level._id_507B["molotov"]._id_90FE = "SPAWN_VFX_EMITTER_AT_IMPACT_POINT_&_SPAWN_VFX_AT_SCRIPTED_TRAJECTORY_CALCULATION_WITH_DISTANCE_BASED_VFX_SELECTION";
    level._id_507B["molotov"]._id_90FB = 50;
    level._id_507B["molotov"]._id_90FC = 80;
    level._id_507B["molotov"]._id_90FD = undefined;
    level._id_507B["molotov"]._id_5F85 = 0;
    level._id_507B["molotov"]._id_5F86 = [];
    level._id_507B["molotov"]._id_5F86["floor"] = 70;
    level._id_507B["molotov"]._id_5F86["wall"] = 15;
    level._id_507B["molotov"]._id_5F86["ceiling"] = 15;
}

_id_506F( var_0 )
{
    var_1 = [];
    var_2 = [];
    var_3 = [];
    var_4 = [];
    var_5 = [];
    var_6 = [];
    var_7 = [];
    var_8 = [];
    var_9 = [];
    var_10 = var_0 + "_fire_floor_ig";
    var_11 = var_0 + "_fire_wall_ig";
    var_12 = var_0 + "_fire_ceiling_ig";
    var_13 = var_0 + "_fire_sm_floor_ig";
    var_14 = var_0 + "_fire_sm_wall_ig";
    var_15 = var_0 + "_fire_sm_ceiling_ig";
    var_16 = var_0 + "_explode_floor_ig";
    var_17 = var_0 + "_explode_wall_ig";
    var_18 = var_0 + "_explode_ceiling_ig";
    var_19 = var_0 + "_linger_floor_ig";
    var_20 = var_0 + "_linger_wall_ig";
    var_21 = var_0 + "_linger_ceiling_ig";
    var_22 = var_0 + "_splash_emit_floor_ig";
    var_23 = var_0 + "_splash_emit_wall_ig";
    var_24 = var_0 + "_splash_emit_ceiling_ig";
    var_25 = var_0 + "_splash_floor_ig";
    var_26 = var_0 + "_splash_wall_ig";
    var_27 = var_0 + "_splash_ceiling_ig";
    var_28 = var_0 + "_splash_inner_floor_ig";
    var_29 = var_0 + "_splash_inner_wall_ig";
    var_30 = var_0 + "_splash_inner_ceiling_ig";
    var_31 = var_0 + "_splash_outer_floor_ig";
    var_32 = var_0 + "_splash_outer_wall_ig";
    var_33 = var_0 + "_splash_outer_ceiling_ig";
    var_34 = var_0 + "_drip_floor_ig";
    var_35 = var_0 + "_drip_wall_ig";
    var_36 = var_0 + "_drip_ceiling_ig";

    foreach ( var_39, var_38 in level._effect )
    {
        if ( _func_2C6( var_39, var_10 ) )
        {
            var_1 = _id_0F70( var_1, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_11 ) )
        {
            var_1 = _id_0F70( var_1, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_12 ) )
        {
            var_1 = _id_0F70( var_1, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_13 ) )
        {
            var_2 = _id_0F70( var_2, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_14 ) )
        {
            var_2 = _id_0F70( var_2, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_15 ) )
        {
            var_2 = _id_0F70( var_2, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_16 ) )
        {
            var_3 = _id_0F70( var_3, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_17 ) )
        {
            var_3 = _id_0F70( var_3, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_18 ) )
        {
            var_3 = _id_0F70( var_3, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_19 ) )
        {
            var_4 = _id_0F70( var_4, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_20 ) )
        {
            var_4 = _id_0F70( var_4, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_21 ) )
        {
            var_4 = _id_0F70( var_4, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_25 ) )
        {
            var_6 = _id_0F70( var_6, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_26 ) )
        {
            var_6 = _id_0F70( var_6, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_27 ) )
        {
            var_6 = _id_0F70( var_6, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_28 ) )
        {
            var_8 = _id_0F70( var_8, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_29 ) )
        {
            var_8 = _id_0F70( var_8, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_30 ) )
        {
            var_8 = _id_0F70( var_8, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_31 ) )
        {
            var_7 = _id_0F70( var_7, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_32 ) )
        {
            var_7 = _id_0F70( var_7, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_33 ) )
        {
            var_7 = _id_0F70( var_7, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_22 ) )
        {
            var_5 = _id_0F70( var_5, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_23 ) )
        {
            var_5 = _id_0F70( var_5, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_24 ) )
        {
            var_5 = _id_0F70( var_5, "ceiling", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_34 ) )
        {
            var_9 = _id_0F70( var_9, "floor", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_35 ) )
        {
            var_9 = _id_0F70( var_9, "wall", var_39 );
            continue;
        }

        if ( _func_2C6( var_39, var_36 ) )
            var_9 = _id_0F70( var_9, "ceiling", var_39 );
    }

    if ( var_1.size > 0 )
        level._id_506A[var_0] = var_1;

    if ( var_2.size > 0 )
        level._id_506D[var_0] = var_2;

    if ( var_3.size > 0 )
        level._id_5069[var_0] = var_3;

    if ( var_4.size > 0 )
        level._id_5076[var_0] = var_4;

    if ( var_6.size > 0 )
        level._id_5081[var_0] = var_6;

    if ( var_8.size > 0 )
        level._id_5082[var_0] = var_8;

    if ( var_7.size > 0 )
        level._id_5083[var_0] = var_7;

    if ( var_5.size > 0 )
        level._id_507E[var_0] = var_5;

    if ( var_9.size > 0 )
        level._id_5065[var_0] = var_9;
}

_id_0F70( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        var_0 = [];

    if ( !isdefined( var_0[var_1] ) )
        var_0[var_1] = [];

    var_3 = var_0[var_1].size;
    var_0[var_1][var_3] = var_2;
    return var_0;
}

_id_5078()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( issubstr( var_1, "molotov" ) )
            var_0 thread _id_5085( self, var_1 );
    }
}

_id_5085( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = self.origin;
    var_4 = ( 0, 0, 0 );
    var_5 = 0.05;

    while ( isdefined( self ) )
    {
        var_6 = self.origin - var_3;

        if ( _func_0E5( var_6 ) > 0 )
        {
            var_4 = var_6 / var_5;
            var_2 = bullettrace( var_3, self.origin + ( self.origin - var_3 ), 1, self );

            if ( isdefined( var_0 ) && isdefined( var_2["entity"] ) && var_2["entity"] == var_0 )
                var_2 = bullettrace( var_3, self.origin + ( self.origin - var_3 ), 0, self );

            if ( var_2["fraction"] < 1 )
                break;
        }

        var_3 = self.origin;
        wait( var_5 );
    }

    if ( isdefined( self ) )
    {
        self _meth_81D6();

        if ( isdefined( var_2 ) && var_2["fraction"] < 1 )
            _id_5084( "molotov", var_0, var_1, var_2["position"], var_4, var_2["normal"], var_2["entity"] );
    }
}

_id_5084( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = _id_5067( var_3, var_4, var_5 );

    if ( !isdefined( var_7 ) || !var_7 )
    {
        var_9 = _id_5071( "explode", var_0, var_5 );

        if ( isdefined( var_9 ) )
        {
            if ( isdefined( var_8._id_3E3E ) )
                playfx( level._effect[var_9], var_8.origin, var_8._id_3E3E, var_8._id_A08C );
            else
                playfx( level._effect[var_9], var_8.origin );
        }

        var_10 = "fire";

        if ( level._id_507B[var_0]._id_5F85 )
        {
            if ( _id_5074( var_0, var_3, var_5 ) )
                var_10 = "fire_sm";
        }

        _id_5062( var_0, var_10, var_8.origin, var_5, var_6, var_1, var_2, var_8 );
    }
    else
        _id_507D( var_0, var_8.origin, var_1, var_2, var_8 );
}

_id_5063( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "tag_origin";

    _id_0321::_id_A652( "kill_fx_early", var_0 );

    if ( isdefined( self ) )
    {
        _func_148( var_1, self, var_2 );
        self delete();
    }
}

_id_5079( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = undefined;
    var_12 = _id_5071( var_1, var_0, var_4 );
    var_13 = level._effect[var_12];
    var_14 = _id_5070( var_0, var_1, var_4 );
    var_15 = level._id_507B[var_0]._id_2996[var_1];

    if ( isdefined( var_13 ) && var_13 > 0 )
    {
        var_11 = common_scripts\utility::_id_8FFC();
        var_11.origin = var_3;

        if ( issubstr( var_12, "wall" ) && issubstr( var_12, "flamethrower" ) )
            var_11.angles = _func_110( vectortoangles( var_4 ), ( -90, -90, 0 ) );
        else
            var_11.angles = ( -90, 0, 0 );

        _func_147( var_13, var_11, "tag_origin" );
        var_11 thread _id_5063( var_7, var_13, "tag_origin" );
    }

    var_16 = spawn( "trigger_radius", var_3, 0, var_14, var_15 );
    var_16._id_3F36 = var_1;
    var_16._id_3F6E = var_11;
    var_16._id_3F74 = var_12;
    var_16.radius = var_14;
    var_16._id_00BD = var_15;
    var_16 thread _id_507A( var_0, var_5, var_6, var_7, var_8, var_9, var_10 );
    level._id_506C[level._id_506B] = var_16;
    var_16._id_502A = level._id_506B;
    level._id_506B++;

    if ( _id_5075( var_1 ) )
        var_16._id_7626 = var_2;

    if ( var_1 == "fire" && level._id_507B[var_0]._id_5DA1 )
    {
        wait( var_7 );
        var_17 = level._id_507B[var_0]._id_5DA0 * _func_0A5( 0.75, 1.25 );
        thread _id_5079( var_0, "linger", var_2, var_3, var_4, var_5, var_6, var_17, 0, var_9, var_10 );
    }
}

_id_507A( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 0.25;

    self endon( "death" );
    _func_384( self.origin, self.radius, var_3, "allies", "axis" );

    for ( var_7 = var_3; var_3 > 0; var_4 = var_4 - var_5 )
    {
        if ( !isdefined( var_1 ) )
            var_1 = self;

        var_8 = "axis";

        if ( isdefined( var_1 ) && isdefined( var_1.team ) && var_1.team == "axis" )
            var_8 = "allies";

        var_9 = common_scripts\utility::_id_0F73( [ level.player ], _func_0CB( var_8 ) );
        var_10 = self _meth_809E( var_9 );
        var_11 = var_3 / var_7;

        foreach ( var_13 in var_10 )
            var_13 thread _id_5061( self, var_0, var_1, var_2 * var_11, var_5, var_6, var_4 > 0 );

        wait( var_5 );
        var_3 = var_3 - var_5;
    }

    self delete();
}

_id_5061( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self notify( "ig_damage" );
    self endon( "ig_damage" );
    self endon( "death" );
    var_7 = !isdefined( self._id_0656 ) || gettime() >= self._id_0656;
    var_8 = common_scripts\utility::_id_562E( var_6 ) && !isdefined( self._id_0658 );

    if ( ( var_7 || var_8 ) && var_0 _id_5060( var_1, self ) )
    {
        var_9 = "MOD_BURNED";

        if ( _func_38A( self ) && self _meth_8196() && !self._id_0013 )
            return;

        if ( _func_38A( self ) && !common_scripts\utility::_id_562E( var_6 ) )
        {
            if ( !isdefined( self._id_065A ) )
                self._id_065A = self._id_0016;

            if ( !isdefined( self._id_065B ) )
                self._id_065B = _id_0290::_id_0AA6();

            if ( !isdefined( self._id_065C ) )
                self._id_065C = self._id_9130;

            var_9 = "MOD_UNKNOWN";
            _id_0290::_id_0AD4( "run" );
            self._id_9130 = 1;
            self._id_0016 = 0;
            var_10 = var_0.radius + 200;
            var_11 = _id_0321::_id_41B0();

            if ( !isdefined( var_11 ) || distancesquared( var_11, var_0.origin ) < _func_0DA( var_10 ) )
            {
                var_12 = anglestoforward( self.angles );

                if ( isdefined( var_11 ) )
                    var_12 = vectornormalize( var_11 - self.origin );

                var_13 = var_0.origin + var_12 * var_10;
                var_13 = _func_2E1( var_13, self );
                var_14 = _id_0321::_id_41AF();

                if ( isdefined( var_14 ) && isdefined( var_14._id_6EFA ) )
                    var_14._id_6EFA = undefined;

                _id_0321::_id_84C2( var_13 );
            }
        }

        if ( var_9 == "MOD_BURNED" || var_9 == "MOD_BURNED_OVER_TIME" )
        {
            self._id_0658 = 1;

            if ( var_1 == "molotov" )
                self._id_0657 = 1;

            self _meth_8682( var_3, 2, 2, "none", 1 );
        }

        self _meth_8059( var_3, var_0.origin, var_2, self, var_9, var_5 );
        self._id_0656 = gettime() + var_4 * 1000;

        if ( _func_38A( self ) )
        {
            if ( isdefined( self._id_065A ) )
            {
                waitframe();
                self._id_0016 = self._id_065A;
                self._id_065A = undefined;
            }

            if ( isdefined( self._id_065B ) )
            {
                wait 2;
                _id_0290::_id_0AD4( self._id_065B );
                self._id_065B = undefined;

                if ( isdefined( self._id_065C ) )
                    self._id_9130 = self._id_065C;

                self._id_065C = undefined;
            }
        }
    }
}

_id_5062( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_3 = vectornormalize( var_3 );
    var_8 = level._id_507B[var_0]._id_3BB5;
    var_9 = level._id_507B[var_0]._id_1DAC * _func_0A5( 0.75, 1.25 );
    [var_11, var_12] = _id_5068( var_4, var_2, var_3 );
    var_13 = var_9;
    var_14 = !isdefined( var_7._id_9040 ) || var_7._id_9040.size < 2;

    if ( var_0 == "flamethrower" && common_scripts\utility::_id_24A6() )
        _id_507C( var_9, var_11 );
    else if ( var_0 != "flamethrower" )
    {
        if ( var_14 )
            var_13 = 1.0;
        else
            var_13 = 0.0;
    }

    thread _id_5079( var_0, var_1, var_2, var_11, var_12, var_5, var_8, var_9, var_13, 0.5, var_6 );
    _id_507D( var_0, var_2, var_5, var_6, var_7 );
}

_id_507D( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = level._id_507B[var_0]._id_686E;
    var_7 = level._id_507B[var_0]._id_90FD;

    if ( !common_scripts\utility::_id_562E( var_4._id_90FF ) )
    {
        var_4._id_90FF = 1;

        if ( isdefined( var_7 ) )
            var_5 = var_7 * 1000 + gettime();

        for ( var_8 = 0; var_8 < var_6; var_8++ )
        {
            if ( isdefined( var_5 ) && gettime() > var_5 )
                return;

            thread _id_507F( var_0, var_2, var_3, var_4, var_1 );
            thread _id_5064( var_0, var_2, var_3, var_4, var_1, var_8 );
            wait 0.15;
        }
    }
}

_id_5067( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3.origin = var_0;
    var_3._id_90FF = undefined;
    var_3._id_9040 = [];
    var_3._id_9040[var_3._id_9040.size] = var_0;
    var_3._id_9109 = var_1;
    var_3._id_9101 = var_2;
    var_4 = vectordot( var_2, ( 0, 0, 1 ) );

    if ( var_4 < 0.7 && var_4 > -0.7 )
    {
        var_3._id_3E3E = var_2;
        var_3._id_A08C = ( 0, 0, 1 );
        var_3._id_7E83 = _func_0E9( var_3._id_3E3E, var_3._id_A08C );
        var_3._id_A08C = _func_0E9( var_3._id_7E83, var_3._id_3E3E );
    }

    return var_3;
}

_id_507F( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = var_3._id_9109 - _func_0A5( 1, 2.5 ) * vectordot( var_3._id_9109, var_3._id_9101 ) * var_3._id_9101;
    var_6 = var_6 + common_scripts\utility::_id_7A5F( length( var_6 ) * 0.6 );
    var_7 = _func_0A3( 0.15 );
    var_8 = 0.15;
    var_9 = 772;
    var_10 = 0.0085;
    var_11 = ( 0, 0, var_9 * -1 );

    if ( var_0 == "molotov" )
    {
        var_5 = var_9 * var_3._id_9101 + ( 0, 0, 100 );
        var_6 = var_6 * _func_0A3( 0.3 );
    }
    else
        var_5 = vectornormalize( var_6 );

    var_12 = 0.05;
    var_13 = var_4;
    var_14 = var_6;
    var_15 = undefined;
    var_16 = level._id_507B[var_0]._id_90FD;

    for ( var_17 = 0; var_17 < var_8; var_17 = var_17 + var_12 )
    {
        var_14 = var_14 + var_11 * var_12;

        if ( var_17 < var_7 )
            var_14 = var_14 + var_5 * var_12;

        var_18 = _func_0AF( var_10 * _func_0E5( var_14 ) * var_12, length( var_14 ) );
        var_14 = var_14 - vectornormalize( var_14 ) * var_18;
        var_19 = var_13 + var_14 * var_12;

        if ( var_17 == 0 )
        {
            if ( level._id_507B[var_0]._id_90FE == "SPAWN_VFX_EMITTER_AT_IMPACT_POINT" || level._id_507B[var_0]._id_90FE == "SPAWN_VFX_EMITTER_AT_IMPACT_POINT_&_SPAWN_VFX_AT_SCRIPTED_TRAJECTORY_CALCULATION" || level._id_507B[var_0]._id_90FE == "SPAWN_VFX_EMITTER_AT_IMPACT_POINT_&_SPAWN_VFX_AT_SCRIPTED_TRAJECTORY_CALCULATION_WITH_DISTANCE_BASED_VFX_SELECTION" )
            {
                var_20 = vectornormalize( var_19 - var_13 );
                _id_5080( var_0, "splash_emit", var_19, var_20, var_3._id_9101 );

                if ( level._id_507B[var_0]._id_90FE == "SPAWN_VFX_EMITTER_AT_IMPACT_POINT" )
                    return;
            }
        }

        var_21 = 3 * var_3._id_9101;
        var_15 = bullettrace( var_13 + var_21, var_19, 1, undefined, 0 );

        if ( var_15["fraction"] >= 1 )
        {
            var_13 = var_19;
            var_8 = var_8 + var_12;
        }
        else
            break;

        waitframe();

        if ( isdefined( var_16 ) && var_8 > var_16 )
            return;
    }

    if ( _id_5066( var_3, var_15["position"] ) > _func_0DA( 5 ) )
    {
        var_22 = "splash";

        if ( level._id_507B["molotov"]._id_90FE == "SPAWN_VFX_AT_SCRIPTED_TRAJECTORY_CALCULATION_WITH_DISTANCE_BASED_VFX_SELECTION" || level._id_507B["molotov"]._id_90FE == "SPAWN_VFX_EMITTER_AT_IMPACT_POINT_&_SPAWN_VFX_AT_SCRIPTED_TRAJECTORY_CALCULATION_WITH_DISTANCE_BASED_VFX_SELECTION" )
            var_22 = _id_4346( var_0, var_15["position"], var_3.origin );

        var_3._id_9040[var_3._id_9040.size] = var_15["position"];
        _id_5062( var_0, var_22, var_15["position"], var_15["normal"], var_15["entity"], var_1, var_2, var_3 );
    }
}

_id_5064( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( isdefined( var_3._id_3E3E ) )
    {
        var_6 = var_4 + var_3._id_3E3E * 10;
        var_7 = var_4 + var_3._id_3E3E * 50;
        var_7 = var_7 + var_3._id_A08C * -20 * ( var_5 + 1 );
        var_7 = var_7 + ( var_3._id_7E83 * _func_0A5( -30, 30 ) + var_3._id_7E83 * vectordot( vectornormalize( var_3._id_9109 ), var_3._id_7E83 ) * 30 );
        var_8 = bullettrace( var_6, var_7, 1, undefined, 0 );
        var_7 = var_8["position"];
        waitframe();
        var_9 = _func_0E1( var_7, var_4 ) + 15.0;
        var_10 = var_7 + var_3._id_3E3E * -1 * var_9;
        var_8 = bullettrace( var_7, var_10, 1, undefined, 0 );

        if ( var_8["fraction"] < 1 && _id_5066( var_3, var_8["position"] ) > _func_0DA( 30 ) )
        {
            var_3._id_9040[var_3._id_9040.size] = var_8["position"];
            _id_5062( var_0, "drip", var_8["position"] + var_8["normal"] * 1, var_8["normal"], var_8["entity"], var_1, var_2, var_3 );
        }
        else
        {

        }
    }
}

_id_5066( var_0, var_1 )
{
    var_2 = -1;

    foreach ( var_4 in var_0._id_9040 )
    {
        var_5 = distancesquared( var_4, var_1 );

        if ( var_2 < 0 || var_5 < var_2 )
            var_2 = var_5;
    }

    if ( var_2 < 0 )
        return 9999999;

    return var_2;
}

_id_507C( var_0, var_1 )
{
    if ( !isdefined( level._id_505E ) )
    {
        level._id_505E = [];
        level._id_505F = 300000;
        thread _id_499B();
    }

    var_2 = level._id_505F;

    if ( level._id_505E.size < 50 )
    {
        _func_01E( var_2, var_0, var_1, 60, 60, "axis", "allies" );
        level._id_505E[var_2] = gettime() + var_0 * 1000;
        level._id_505F++;
    }
    else
        _func_18B( "ig_spawn_bad_place() - you have exceeded '50' max of bad places in the incendiary grenade system" );
}

_id_499B()
{
    for (;;)
    {
        foreach ( var_2, var_1 in level._id_505E )
        {
            if ( gettime() > var_1 )
                level._id_505E[var_2] = undefined;
        }

        wait 0.1;
    }
}

_id_5073( var_0 )
{
    var_1 = var_0[2];

    if ( var_1 >= -0.7071 && var_1 < 0.7071 )
        return "wall";

    if ( var_1 >= -1 && var_1 < -0.7071 )
        return "ceiling";

    return "floor";
}

_id_5071( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = _id_5073( var_2 );

    if ( var_0 == "explode" )
        var_3 = level._id_5069;
    else if ( var_0 == "fire" )
        var_3 = level._id_506A;
    else if ( var_0 == "fire_sm" )
        var_3 = level._id_506D;
    else if ( var_0 == "splash" )
    {
        var_3 = level._id_5081;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_506A;
    }
    else if ( var_0 == "splash_inner" )
    {
        var_3 = level._id_5082;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_5081;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_506A;
    }
    else if ( var_0 == "splash_outer" )
    {
        var_3 = level._id_5083;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_5081;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_506A;
    }
    else if ( var_0 == "splash_emit" )
        var_3 = level._id_507E;
    else if ( var_0 == "drip" )
    {
        var_3 = level._id_5065;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_506A;
    }
    else if ( var_0 == "linger" )
    {
        var_3 = level._id_5076;

        if ( !isdefined( var_3 ) || !isdefined( var_3[var_1] ) || var_3[var_1].size == 0 )
            var_3 = level._id_506A;
    }

    if ( isdefined( var_3 ) && isdefined( var_3[var_1] ) )
    {
        if ( isdefined( var_3[var_1][var_5] ) && var_3[var_1][var_5].size > 0 )
            var_4 = var_3[var_1][var_5];
        else
            var_4 = var_3[var_1]["floor"];
    }

    if ( isdefined( var_4 ) )
    {
        if ( var_4.size > 1 )
        {
            var_6 = randomint( var_4.size );
            var_7 = var_4[var_6];
            return var_7;
        }
        else
            return var_4[0];
    }

    return undefined;
}

_id_5068( var_0, var_1, var_2 )
{
    if ( 1 && ( isplayer( var_0 ) || _func_0C1( var_0 ) ) )
    {
        var_3 = ( var_1[0], var_1[1], var_1[2] - 100 );
        var_4 = bullettrace( var_1, var_3, 0, undefined, 0 );

        if ( var_4["fraction"] < 1.0 )
        {
            return [ var_4["position"], var_4["normal"] ];
            return;
        }

        var_6 = var_0.origin;
        var_7 = ( 0, 0, 1 );
        return [ var_6, var_7 ];
        return;
    }
    else
        return [ var_1, var_2 ];
}

_id_5080( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_5071( var_1, var_0, var_4 );
    var_6 = level._id_507B[var_0]._id_1DAC * _func_0A5( 0.75, 1.25 );

    if ( isdefined( var_5 ) )
    {
        var_7 = level._effect[var_5];

        if ( isdefined( var_7 ) && var_7 > 0 )
        {
            var_8 = common_scripts\utility::_id_8FFC();
            var_8.origin = var_2;
            var_9 = vectortoangles( var_3 );
            var_8.angles = var_9;
            _func_147( var_7, var_8, "tag_origin" );
            var_8 thread _id_5063( var_6, var_7, "tag_origin" );
        }
    }
}

_id_4346( var_0, var_1, var_2 )
{
    var_3 = _func_0E1( var_1, var_2 );

    if ( var_3 < level._id_507B[var_0]._id_90FB )
        return "splash_inner";

    if ( var_3 < level._id_507B[var_0]._id_90FC )
        return "splash";
    else
        return "splash_outer";
}

_id_5074( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = _id_5072( var_0, var_2 );
    var_5 = vectortoangles( var_2 );
    var_6 = [];
    var_7 = [];
    var_8 = [];
    var_9 = 360;
    var_10 = var_1;
    var_11 = var_9 / 9;
    var_12 = 0;

    for ( var_13 = 0; var_13 < 10; var_13++ )
    {
        if ( var_13 == 9 )
            var_12 = var_9;
        else
            var_12 = var_13 * var_11;

        var_14 = anglestoright( _func_110( var_5, ( 0, 0, var_12 ) ) ) * var_4;
        var_8[var_13] = var_14 + var_10;

        if ( 0 )
        {
            var_7[var_13] = var_8[var_13] + var_2 * 5;
            var_6[var_13] = var_8[var_13] - var_2 * 5;
        }
        else
        {
            var_7[var_13] = var_10 + var_2 * 5;
            var_15 = var_8[var_13];
            var_16 = vectornormalize( var_15 - var_7[var_13] );
            var_6[var_13] = var_8[var_13] + var_16 * 5;
        }
    }

    foreach ( var_13, var_18 in var_6 )
    {
        var_19 = var_7[var_13];
        var_20 = bullettrace( var_19, var_18, 0, undefined, 0 );

        if ( var_20["fraction"] >= 0.999 )
        {
            var_3 = 1;

            if ( !getdvarint( "debug_incendiary_sm" ) )
                return var_3;
        }
    }

    return var_3;
}

_id_5075( var_0 )
{
    return var_0 == "fire" || var_0 == "fire_sm";
}

_id_5070( var_0, var_1, var_2 )
{
    var_3 = _id_5073( var_2 );

    if ( _func_0C0( level._id_507B[var_0]._id_2997[var_1] ) )
        return level._id_507B[var_0]._id_2997[var_1][var_3];
    else
        return level._id_507B[var_0]._id_2997[var_1];
}

_id_5072( var_0, var_1 )
{
    var_2 = _id_5073( var_1 );

    if ( _func_0C0( level._id_507B[var_0]._id_5F86 ) )
        return level._id_507B[var_0]._id_5F86[var_2];
    else
        return level._id_507B[var_0]._id_5F86;
}

_id_5060( var_0, var_1 )
{
    var_2 = int( 10.0 );

    if ( level._id_507B[var_0]._id_3BB0 == 0 )
        return 1;

    var_3 = undefined;
    var_4 = undefined;
    var_3 = 1;

    if ( !_func_0C1( var_1 ) && !isplayer( var_1 ) )
        return 1;

    for ( var_5 = 0; var_5 < 2; var_5++ )
    {
        if ( var_5 == 0 )
        {
            var_6 = max( self.origin[2], var_1.origin[2] + 7 );
            var_4 = ( var_1.origin[0], var_1.origin[1], var_6 );
        }
        else if ( var_5 == 1 )
        {
            var_7 = var_1 geteye();
            var_8 = _func_0AF( self.origin[2] + self._id_00BD, var_7[2] );
            var_4 = ( var_7[0], var_7[1], var_8 );
        }

        var_9 = ( self.origin[0], self.origin[1], var_4[2] );
        var_10 = bullettrace( var_4, var_9, 0, self );

        if ( var_10["fraction"] < 1.0 )
        {
            if ( _func_0E1( var_10["position"], self.origin ) < self.radius * self.radius )
                var_3 = 0;
        }
    }

    return var_3;
}
