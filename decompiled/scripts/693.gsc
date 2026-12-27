// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_506E()
{
    level._effect["mar_flamethrower_explosion_rnr"] = loadfx( "vfx/map/marigny/mar_flamethrower_explosion_rnr" );
    level._effect["mar_flamethrower_explosion"] = loadfx( "vfx/map/marigny/mar_flamethrower_explosion" );
    level._effect["mar_flamethrower_explosion_main_explosion"] = loadfx( "vfx/map/marigny/mar_flamethrower_explosion_main_explosion" );
    level._effect["man_on_fire_loop_j_head"] = loadfx( "vfx/fire/man_on_fire_loop_j_head" );
    level._effect["man_on_fire_loop_j_spine4"] = loadfx( "vfx/fire/man_on_fire_loop_j_spine4" );
    level._effect["flamethrower_explode_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_initial_impact_ground_1" );
    level._effect["flamethrower_explode_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_initial_impact_wall_small_1" );
    level._effect["flamethrower_explode_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_initial_impact_ground_1" );
    level._effect["flamethrower_fire_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_small_ground_1" );
    level._effect["flamethrower_fire_floor_ig_04"] = loadfx( "vfx/weaponimpact/flamethrower_impact_small_ground_2" );
    level._effect["flamethrower_fire_floor_ig_02"] = loadfx( "vfx/weaponimpact/flamethrower_impact_small_ground_blcksmk_1" );
    level._effect["flamethrower_fire_floor_ig_03"] = loadfx( "vfx/weaponimpact/flamethrower_impact_small_ground_whtesmk_1" );
    level._effect["flamethrower_fire_sm_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_radiuscheck_ground_1" );
    level._effect["flamethrower_fire_sm_floor_ig_02"] = loadfx( "vfx/weaponimpact/flamethrower_impact_radiuscheck_ground_2" );
    level._effect["flamethrower_fire_sm_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_radiuscheck_wall_1" );
    level._effect["flamethrower_fire_sm_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_radiuscheck_ceiling_1" );
    level._effect["flamethrower_fire_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_wall_small_1" );
    level._effect["flamethrower_fire_wall_ig_02"] = loadfx( "vfx/weaponimpact/flamethrower_impact_wall_small_2" );
    level._effect["flamethrower_fire_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_ceiling_small_1" );
    level._effect["flamethrower_splash_emit_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_wall_splash_01" );
    level._effect["flamethrower_splash_emit_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_wall_splash_01" );
    level._effect["flamethrower_splash_emit_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_wall_splash_01" );
    level._effect["flamethrower_drip_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_drips_small_ground_1" );
    level._effect["flamethrower_drip_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_drips_small_wall_1" );
    level._effect["flamethrower_drip_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_drips_small_ceiling_1" );
    level._effect["flamethrower_linger_floor_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_linger_1" );
    level._effect["flamethrower_linger_wall_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_wall_linger_1" );
    level._effect["flamethrower_linger_ceiling_ig_01"] = loadfx( "vfx/weaponimpact/flamethrower_impact_ceiling_linger_1" );
    _id_02C9::_id_506F( "flamethrower" );
    level._id_507B["flamethrower"] = spawnstruct();
    level._id_507B["flamethrower"]._id_1DAC = 5;
    level._id_507B["flamethrower"]._id_3BB5 = 10;
    level._id_507B["flamethrower"]._id_3BB0 = 1;
    level._id_507B["flamethrower"]._id_686E = 3;
    level._id_507B["flamethrower"]._id_5DA1 = 0;
    level._id_507B["flamethrower"]._id_5DA0 = 60;
    level._id_507B["flamethrower"]._id_2997["fire"] = [];
    level._id_507B["flamethrower"]._id_2997["fire"]["floor"] = 40;
    level._id_507B["flamethrower"]._id_2997["fire"]["wall"] = 25;
    level._id_507B["flamethrower"]._id_2997["fire"]["ceiling"] = 40;
    level._id_507B["flamethrower"]._id_2997["fire_sm"] = [];
    level._id_507B["flamethrower"]._id_2997["fire_sm"]["floor"] = 20;
    level._id_507B["flamethrower"]._id_2997["fire_sm"]["wall"] = 20;
    level._id_507B["flamethrower"]._id_2997["fire_sm"]["ceiling"] = 20;
    level._id_507B["flamethrower"]._id_2997["drip"] = 17;
    level._id_507B["flamethrower"]._id_2997["splash"] = 30;
    level._id_507B["flamethrower"]._id_2997["splash_emit"] = 0;
    level._id_507B["flamethrower"]._id_2997["splash_inner"] = 60;
    level._id_507B["flamethrower"]._id_2997["splash_outer"] = 60;
    level._id_507B["flamethrower"]._id_2997["linger"] = 20;
    level._id_507B["flamethrower"]._id_2996["fire"] = 128;
    level._id_507B["flamethrower"]._id_2996["fire_sm"] = 128;
    level._id_507B["flamethrower"]._id_2996["drip"] = 128;
    level._id_507B["flamethrower"]._id_2996["splash_emit"] = 0;
    level._id_507B["flamethrower"]._id_2996["splash"] = 128;
    level._id_507B["flamethrower"]._id_2996["splash_inner"] = 128;
    level._id_507B["flamethrower"]._id_2996["splash_outer"] = 128;
    level._id_507B["flamethrower"]._id_2996["linger"] = 50;
    level._id_507B["flamethrower"]._id_90FE = "SPAWN_VFX_EMITTER_AT_IMPACT_POINT";
    level._id_507B["flamethrower"]._id_90FB = 50;
    level._id_507B["flamethrower"]._id_90FC = 80;
    level._id_507B["flamethrower"]._id_90FD = undefined;
    level._id_507B["flamethrower"]._id_5F85 = 1;
    level._id_507B["flamethrower"]._id_5F86 = [];
    level._id_507B["flamethrower"]._id_5F86["floor"] = 40;
    level._id_507B["flamethrower"]._id_5F86["wall"] = 20;
    level._id_507B["flamethrower"]._id_5F86["ceiling"] = 40;
}

main()
{
    setdvar( "flamethrower_aod", 1 );
    setdvar( "flamethrower_obstacles", 0 );
    setdvar( "flamethrower_obstacles_debug", 0 );
    _func_0C8( "4762", 1 );
    _id_02C8::main();
    _id_506E();
    level.player thread _id_5077();
    var_0 = _func_0CD();

    if ( var_0.size > 0 )
        _id_0321::_id_0FAA( var_0, ::_id_5077 );
}

_id_3D08( var_0, var_1 )
{
    if ( isdefined( var_1 ) && var_1 > 0 )
        wait( var_1 );

    _func_147( common_scripts\utility::_id_44F5( "mar_flamethrower_explosion_rnr" ), var_0, "J_Spine4" );
    _func_147( common_scripts\utility::_id_44F5( "man_on_fire_loop_j_spine4" ), var_0, "J_Spine4" );
}

_id_3D1A( var_0 )
{
    var_1 = common_scripts\utility::_id_44F5( "mar_flamethrower_explosion_main_explosion" );
    var_2 = "J_Spine4";
    _func_147( var_1, var_0, var_2 );
    var_3 = var_0 gettagorigin( var_2 ) - ( 0, 0, 1 );
    var_4 = 100;
    var_5 = 15;
    _func_175( var_3, var_4, var_5, 2 );
    var_0 _meth_81D5( var_3, var_4, 100, 30, var_0, "MOD_EXPLOSIVE" );
}

_id_3CFE( var_0 )
{
    _id_0363::_id_8D74( "aud_flamethrower_tank_leak", self );
    childthread _id_3D08( self, 0.2 );
    self waittillmatch( "anim_notetrack", "start_ragdoll" );
    self _meth_8682( 15, 2, 2, "none", 1 );
    _id_3D1A( self );
    wait 0.5;
    _func_148( common_scripts\utility::_id_44F5( "man_on_fire_loop_j_spine4" ), self, "j_spine4" );
}

_id_4196()
{
    if ( !isdefined( self ) )
        return 0.0;

    if ( _func_0C1( self ) )
        return 425;
    else
        return 425;
}

_id_699C( var_0 )
{
    if ( getdvarint( "flamethrower_obstacles" ) == 0 )
        return;

    var_1 = _id_4196();
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;

    if ( isdefined( self._id_3BD9 ) )
        return;
    else
    {
        self._id_3BDA = gettime() + 1000;

        if ( _func_0C1( self ) )
        {
            var_2 = self _meth_81B4();
            var_3 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4327();
            var_4 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4326();

            if ( isdefined( var_4 ) )
            {
                if ( distancesquared( var_3, var_4 ) > var_1 * var_1 )
                {
                    var_6 = vectornormalize( var_4 - var_3 );
                    var_4 = var_3 + var_6 * var_1;
                }
            }
            else
            {
                var_6 = anglestoforward( var_2 );
                var_4 = var_3 + var_6 * var_1;
            }
        }
        else
        {
            var_2 = self _meth_8566();
            var_3 = self geteye();
            var_6 = anglestoforward( var_2 );
            var_4 = var_3 + var_6 * var_1;
        }

        var_7 = common_scripts\utility::_id_3D5C( var_2 );
        var_8 = anglestoforward( var_7 );
        var_9 = bullettrace( var_3, var_4, 0, self, 1 );
        var_10 = _func_0E1( var_9["position"], self.origin ) - -16;
        var_11 = max( 100, var_10 );
        var_11 = _func_0AF( var_11, var_1 );
        var_12 = ( 0, 0, 35 );
        var_13 = self.origin + var_12 + var_8 * -16;

        if ( 0 )
            self._id_3BD9 = _id_27AC( var_13, var_11, 90.0, 110.0, var_7 );
        else if ( 1 )
            self._id_3BD9 = _id_27AE( var_13, var_11, 90.0, 110.0, var_7 );
        else if ( 0 )
        {
            var_13 = var_13 - ( 0, 0, 55 );
            self._id_3BD9[0] = _func_39C( var_13, var_11, 90.0, 110.0, var_7, "flamethrower" );
        }

        while ( gettime() < self._id_3BDA )
            waitframe();

        foreach ( var_16, var_15 in self._id_3BD9 )
            _func_2E4( var_15 );

        self._id_3BD9 = undefined;
    }
}

_id_27AC( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_27AD( "boxes", var_0, var_1, var_2, var_3, var_4 );
}

_id_27AE( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_27AD( "triangles", var_0, var_1, var_2, var_3, var_4 );
}

_id_27AD( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = undefined;
    var_7 = [];
    var_8 = 0;
    var_9 = anglestoforward( var_5 );

    if ( var_0 == "boxes" )
    {
        var_10 = 75.0 / var_2;

        if ( var_10 > 1.0 )
            var_10 = 1.0;

        var_6 = _func_0A9( var_10 ) * 2;
    }
    else if ( var_0 == "triangles" )
        var_6 = 32.7103;

    var_8 = var_3 / var_6;
    var_11 = var_5[1] - var_3 * 0.5;
    var_12 = var_5[1] + var_3 * 0.5;

    if ( 1 )
        var_11 = var_11 + var_6 * 0.5;

    if ( var_8 == 1 )
        var_11 = var_5[1];

    var_13 = var_11;

    for ( var_14 = 0; var_14 < var_8; var_14++ )
    {
        if ( var_8 <= 1 )
            var_13 = var_5[1];
        else if ( var_14 >= var_8 - 1 )
        {
            if ( 1 )
                var_13 = var_12 - var_6 * 0.5;
        }

        var_15 = ( 0, var_13, 0 );

        if ( var_0 == "boxes" )
        {
            var_16 = anglestoforward( var_15 );
            var_17 = var_1 + var_16 * var_2 * 0.5;
            var_18 = ( var_2, 150.0, var_4 );
            var_7[var_14] = _func_2E2( var_17, var_18 * 0.5, var_15, "flamethrower" );
        }
        else if ( var_0 == "triangles" )
            var_7[var_14] = _func_39C( var_1 - ( 0, 0, var_4 / 2 ), var_2, var_6, var_4, var_15, "flamethrower" );

        var_13 = var_13 + var_6;
    }

    return var_7;
}

_id_5077()
{
    self endon( "death" );

    if ( _func_0C1( self ) )
        return;

    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = -1;

    for (;;)
    {
        if ( _func_0C1( self ) )
        {
            self waittill( "shooting" );
            var_0 = self._id_01D0;
        }
        else
            self waittill( "weapon_fired", var_0 );

        if ( !_func_2C6( var_0, "flamethrower" ) )
            continue;

        if ( !getdvarint( "flamethrower_aod" ) )
            continue;

        var_5 = gettime() + 250.0;

        for (;;)
        {
            thread _id_699C( var_4 );
            waittillframeend;
            var_6 = self _meth_8664();

            if ( !isdefined( var_6 ) )
            {
                var_5 = undefined;
                break;
            }

            if ( gettime() > var_5 )
            {
                var_7 = self;

                if ( _func_0C1( self ) )
                    var_1 = anglestoforward( self _meth_8181( "TAG_FLASH" ) );
                else
                    var_1 = anglestoforward( level.player _meth_8566() );

                var_3 = self geteye();
                var_8 = 100;
                var_9 = 300;
                var_10 = var_6["position"];

                if ( isdefined( var_6["normal"] ) )
                {
                    var_2 = var_6["normal"];

                    if ( _func_0E5( var_2 ) < 0.001 )
                        var_11 = 1;
                    else
                        var_11 = 0;
                }
                else
                {
                    if ( 1 )
                        break;

                    if ( distancesquared( var_10, var_3 ) > var_9 * var_9 )
                        var_10 = var_10 - var_1 * var_8;

                    var_2 = var_1;
                    var_11 = 1;
                }

                if ( !_id_7589( var_10, var_2 ) )
                {
                    var_12 = 400.0 * var_1;

                    if ( getdvarint( "flamethrower_aod_debug" ) )
                    {

                    }

                    thread _id_02C9::_id_5084( "flamethrower", var_7, var_0, var_10, var_12, var_2, var_6["entity"], var_11 );

                    if ( var_11 )
                    {
                        var_13 = common_scripts\utility::_id_8FFC();
                        var_13.origin = var_10;
                        level._id_506C[level._id_506B] = var_13;
                        var_13._id_502A = level._id_506B;
                        level._id_506B++;
                        var_13 thread _id_59F2( level._id_507B["flamethrower"]._id_1DAC );
                    }
                }
            }

            waitframe();
        }

        waitframe();
    }
}

_id_59F2( var_0 )
{
    wait( var_0 );
    self delete();
}

_id_3D0B( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_557F() )
        return;

    thread _id_3D16( var_0 );
}

_id_3D0A()
{
    self notify( "kill_flamethrower" );
}

_id_3D16( var_0 )
{
    self notify( "kill_flamethrower" );
    self endon( "kill_flamethrower" );
    self endon( "death" );
    var_1 = self.origin;

    for (;;)
    {
        var_2 = 1;

        if ( var_0 && _func_211( var_1, self.origin ) > 9.0 )
            var_2 = 0;

        if ( var_2 )
        {
            self _meth_81E7();
            self notify( "shooting" );
        }

        waitframe();
    }
}

_id_7589( var_0, var_1 )
{
    if ( !isdefined( level._id_506C ) )
        return 0;

    var_2 = undefined;
    var_3 = undefined;
    var_1 = vectornormalize( var_1 );

    if ( _id_02C9::_id_5074( "flamethrower", var_0, var_1 ) )
        var_2 = "fire_sm";
    else
        var_2 = "fire";

    var_4 = _id_02C9::_id_5070( "flamethrower", var_2, var_1 );

    foreach ( var_8, var_6 in level._id_506C )
    {
        if ( !isdefined( var_6 ) )
        {
            level._id_506C[var_8] = undefined;
            continue;
        }

        var_7 = 0;

        if ( isdefined( var_6.radius ) )
            var_7 = var_6.radius;

        var_3 = max( var_4, var_7 );
        var_3 = var_3 - 5.0;

        if ( isdefined( var_6._id_7626 ) && distancesquared( var_0, var_6._id_7626 ) < var_3 * var_3 )
        {
            if ( _id_5A13( var_6 ) == 0 )
                return 1;
        }

        if ( distancesquared( var_0, var_6.origin ) < var_3 * var_3 && _func_0AE( var_0[2] - var_6.origin[2] ) < 128 )
        {
            if ( _id_5A13( var_6 ) == 0 )
                return 1;
        }
    }

    return 0;
}

_id_5A13( var_0 )
{
    if ( isdefined( var_0._id_3F36 ) && var_0._id_3F36 == "linger" )
    {
        if ( isdefined( var_0._id_3F6E ) )
            var_0._id_3F6E notify( "kill_fx_early" );

        var_0 delete();
        return 1;
    }

    return 0;
}

init()
{
    level._id_3D23 = "flame_stream_normalized_spline0";
    level._id_3D24 = "flame_stream_normalized_spline1";

    if ( level._id_015D == "taken" )
    {
        level._id_3D23 = "flame_stream_normalized_spline0_tkn";
        level._id_3D24 = "flame_stream_normalized_spline1_tkn";
    }

    precachemodel( level._id_3D23 );
    precachemodel( level._id_3D24 );
    precachemodel( "npc_usa_flamethrower_barrel_base" );
    level._id_3D32 = loadfx( "vfx/fire/flamethrower_tip" );
    level._id_3D2F = loadfx( "vfx/fire/flamethrower_heat" );
    level._id_3D2E = loadfx( "vfx/fire/flamethrower_end_sml" );
    level._id_3D2D = loadfx( "vfx/fire/flamethrower_end_med" );
    level._id_3D2C = loadfx( "vfx/fire/flamethrower_end_lrg" );
    level._id_3D30 = loadfx( "vfx/muzzleflash/flamethrower_wv" );
}

_id_8731( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    self _meth_847B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    var_11 = ( _func_0A3( 1 ), _func_0A3( 1 ), _func_0A3( 1 ) );
    var_12 = 10;
    var_13 = undefined;
    var_14 = undefined;

    for ( var_15 = 0; var_15 <= var_12; var_15++ )
    {
        var_16 = var_15 / var_12;
        var_13 = var_14;
        var_14 = self _meth_81AB( _func_2F7( var_1, var_2, var_3, var_4, var_16 ) );

        if ( isdefined( var_13 ) )
        {

        }
    }
}

_id_2AD6( var_0 )
{
    foreach ( var_2 in var_0 )
    {

    }
}

_id_42BF()
{
    var_0 = [];
    var_0["origin"] = self.origin;
    var_0["angles"] = self.angles;
    return var_0;
}

_id_941F( var_0 )
{
    self endon( "death" );
    var_1 = int( var_0 * 20 );

    if ( isdefined( self._id_758E ) )
        return;

    self._id_758E = var_1;
    self._id_758F = [];
    self._id_758D = [];

    for ( var_2 = 0; var_2 < var_1; var_2++ )
        self._id_758C[var_2] = _id_42BF();

    for (;;)
    {
        waittillframeend;
        waittillframeend;
        waittillframeend;
        var_3 = int( gettime() / 50 );
        self._id_758C[var_3 % var_1] = _id_42BF();
        waitframe();
    }
}

_id_4262( var_0 )
{
    var_1 = int( var_0 * 20 );

    if ( var_1 >= self._id_758E )
        var_1 = self._id_758E - 1;

    if ( var_1 == 0 )
        return _id_42BF();

    var_2 = int( gettime() / 50 );
    return self._id_758C[( var_2 - var_1 + self._id_758E ) % self._id_758E];
}

_id_4261( var_0 )
{
    return _id_4262( var_0 )["origin"];
}

_id_4260( var_0 )
{
    return _id_4262( var_0 )["angles"];
}

_id_4330( var_0, var_1 )
{
    var_2 = 731.25;
    var_3 = var_2 * 0.7;
    var_4 = 0.001;
    var_5 = ( 0, 0, -77.200005 );
    var_6 = var_0 * self._id_3CF2;
    var_7 = _id_4261( var_6 );
    var_8 = anglestoforward( _id_4260( var_6 ) );
    var_9 = common_scripts\utility::_id_5D93( var_1, 0, 1, var_4, 1 );
    var_10 = var_2 * var_9;
    var_11 = var_3 * var_9;
    var_12 = var_8 * var_10;
    var_13 = ( var_11 - var_10 ) / self._id_3CF2;
    var_14 = var_5 * var_9 + var_8 * var_13;
    return 0.5 * var_14 * _func_0DA( var_6 ) + var_12 * var_6 + var_7;
}

_id_43E6( var_0, var_1 )
{
    var_2 = int( var_0 * var_1._id_629F.size );
    var_3 = var_1._id_629F[var_2];
    var_4 = ( var_0 - var_2 / var_1._id_629F.size ) * var_1._id_629F.size;
    var_5 = _func_2F7( var_3._id_172E["start"], var_3._id_172E["end"], var_3._id_172E["start_tangent"], var_3._id_172E["end_tangent"], var_4 );
    var_6 = _func_2F8( var_3._id_172E["start"], var_3._id_172E["end"], var_3._id_172E["start_tangent"], var_3._id_172E["end_tangent"], var_4 );
    var_7 = vectortoangles( var_6 );
    return _func_111( var_3.origin, var_3.angles, ( 0, 0, 0 ), ( 0, 0, 0 ), var_5, var_7 );
}

_id_3522( var_0 )
{
    if ( var_0 > 0.8 )
    {
        var_1 = _func_0A5( 0.4, 0.6 );
        var_2 = _id_43E6( var_1, self );
        playfx( level._id_3D32, var_2["origin"], anglestoforward( var_2["angles"] ), anglestoup( var_2["angles"] ) );

        for ( var_3 = 0; var_3 < 2; var_3++ )
        {
            var_1 = _func_0A5( 0, 0.3 );
            var_2 = _id_43E6( var_1, self );
            playfx( level._id_3D2F, var_2["origin"], anglestoforward( var_2["angles"] ), anglestoup( var_2["angles"] ) );
        }
    }
}

_id_3521( var_0 )
{
    var_1 = clamp( ( 1 - var_0 ) * 1.8, 0, 1 );

    if ( var_1 > 0.04 && var_1 < 1 )
    {
        var_2 = var_1;
        var_3 = _id_43E6( var_2, self );

        if ( var_2 <= 0.25 )
            playfx( level._id_3D2E, var_3["origin"], anglestoforward( var_3["angles"] ), anglestoup( var_3["angles"] ) );
        else if ( var_2 > 0.25 && var_2 < 0.5 )
            playfx( level._id_3D2D, var_3["origin"], anglestoforward( var_3["angles"] ), anglestoup( var_3["angles"] ) );
        else
            playfx( level._id_3D2C, var_3["origin"], anglestoforward( var_3["angles"] ), anglestoup( var_3["angles"] ) );
    }
}

_id_3520()
{
    var_0 = spawn( "script_model", ( 0, 0, 0 ) );
    var_0 setmodel( "npc_usa_flamethrower_barrel_base" );

    for ( var_1 = 0; isdefined( self ) && var_1 <= self._id_3CF2; var_1 = var_1 + 0.05 )
    {
        var_2 = _id_4330( var_1 / self._id_3CF2, 1 );
        var_0.origin = var_2;
        waitframe();
    }

    var_0 delete();
}

_id_3523()
{
    self._id_3CF2 = 0.625;
    var_0 = 1.5;
    self._id_3CF1 = 0.5;
    var_1 = 40;
    var_2 = 30;
    var_3 = 100;
    self endon( "death" );
    thread _id_941F( self._id_3CF2 + 0.05 );
    var_4 = 5;
    var_5 = 2;
    var_6 = var_4 * self._id_629F.size - var_5 * ( self._id_629F.size - 1 );
    var_7 = [];

    for ( var_8 = 0; var_8 < var_6; var_8++ )
        var_7[var_7.size] = var_8 / ( var_6 - 1 );

    var_9 = 0;

    for ( var_10 = 0; var_10 < self._id_629F.size; var_10++ )
    {
        var_11 = self._id_629F[var_10];
        var_12 = var_10 / self._id_629F.size;
        var_13 = ( var_10 + 1 ) / self._id_629F.size;

        for ( var_14 = 0; var_14 < var_4; var_14++ )
        {
            var_15 = var_9 / ( var_7.size - 1 );
            var_16 = common_scripts\utility::_id_5D92( var_15, var_12, var_13, 0, 1 );
            var_11._id_99DD[var_14] = var_16;
            var_9++;
        }

        var_9 = var_9 - var_5;
    }

    self._id_3CF5 = gettime();

    for (;;)
    {
        waittillframeend;
        var_17 = ( gettime() - self._id_3CF5 ) * 0.001;
        var_18 = common_scripts\utility::_id_5D93( var_17, 0, self._id_3CF1, 0, 1 );

        if ( isdefined( self._id_3CF6 ) )
            var_19 = ( gettime() - self._id_3CF6 ) * 0.001;
        else
            var_19 = 0;

        var_20 = common_scripts\utility::_id_5D93( var_18, 0, self._id_3CF1 * 0.5, 0.01, 1 );
        var_21 = common_scripts\utility::_id_5D93( var_19, 0, var_0, 1, 0 ) * var_20;
        var_22 = common_scripts\utility::_id_5D93( var_18, 0, 1, var_2, var_3 );
        self.origin = self._id_6E74 gettagorigin( self._id_95A6 );
        self.angles = self._id_6E74 _meth_8181( self._id_95A6 );
        self._id_5ECA.origin = self.origin + ( 1000, 0, 0 );
        var_23 = [];

        for ( var_24 = 0; var_24 < var_7.size; var_24++ )
        {
            var_25 = _id_4330( var_7[var_24], var_18 );
            var_23[var_24] = var_25 - self.origin;
        }

        var_26 = 0;

        foreach ( var_11 in self._id_629F )
        {
            var_11.origin = self.origin;
            var_11.angles = ( 0, 0, 0 );
            var_11 _meth_8055( self._id_6E74, self._id_95A6 );
            var_11._id_8C5A = [];

            for ( var_24 = 0; var_24 < var_4; var_24++ )
            {
                var_11._id_8C5A[var_24] = var_23[var_26];
                var_26++;
            }

            var_11._id_172E = _func_2F6( var_11._id_8C5A, var_11._id_99DD );
            var_26 = var_26 - var_5;
        }

        self._id_629F[0]._id_172E["start"] = ( 0, 0, 0 );
        self._id_629F[0]._id_172E["start_tangent"] = anglestoforward( self.angles ) * length( self._id_629F[0]._id_172E["start_tangent"] );

        for ( var_10 = 0; var_10 < self._id_629F.size - 1; var_10++ )
        {
            var_11 = self._id_629F[var_10];
            var_29 = self._id_629F[var_10 + 1];
            var_30 = vectornormalize( var_11._id_172E["end_tangent"] + var_29._id_172E["start_tangent"] );
            var_11._id_172E["end_tangent"] = var_30 * length( var_11._id_172E["end_tangent"] );
            var_29._id_172E["start_tangent"] = var_30 * length( var_29._id_172E["start_tangent"] );
            var_31 = 0.5 * ( var_11._id_172E["end"] + var_29._id_172E["start"] );
            var_11._id_172E["end"] = var_31;
            var_29._id_172E["start"] = var_31;
        }

        for ( var_10 = 0; var_10 < self._id_629F.size; var_10++ )
        {
            var_11 = self._id_629F[var_10];
            var_32 = common_scripts\utility::_id_5D92( var_10 / self._id_629F.size, 0, 1, var_1, var_22 );
            var_33 = common_scripts\utility::_id_5D92( ( var_10 + 1 ) / self._id_629F.size, 0, 1, var_1, var_22 );
            var_11 _meth_847B( 0.05, var_11._id_172E["start"], var_11._id_172E["end"], var_11._id_172E["start_tangent"], var_11._id_172E["end_tangent"], ( 0, 1, 0 ), var_32, var_33, 0, 0, var_21 );
        }

        if ( var_17 > 0.05 )
            _id_3522( var_21 );

        if ( var_19 > 0 )
            _id_3521( var_21 );

        waitframe();

        if ( var_21 == 0 )
            break;
    }

    self._id_5ECA delete();

    foreach ( var_11 in self._id_629F )
        var_11 delete();

    self delete();
}

_id_0A98( var_0 )
{
    if ( isdefined( self._id_3D06 ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = "tag_flash";

    _func_147( level._id_3D30, self, var_0 );
    wait 0.1;
    self._id_3D06 = common_scripts\utility::_id_8FFC();
    self._id_3D06.origin = self gettagorigin( var_0 );
    self._id_3D06._id_6E74 = self;
    self._id_3D06._id_95A6 = var_0;
    self._id_3D06._id_5ECA = common_scripts\utility::_id_8FFC();
    self._id_3D06._id_629F = [];
    self._id_3D06._id_629F[0] = spawn( "script_model", self._id_3D06.origin );
    self._id_3D06._id_629F[0] setmodel( level._id_3D23 );
    self._id_3D06._id_629F[1] = spawn( "script_model", self._id_3D06.origin );
    self._id_3D06._id_629F[1] setmodel( level._id_3D24 );

    foreach ( var_2 in self._id_3D06._id_629F )
        var_2 _meth_8471( self._id_3D06._id_5ECA );

    self._id_3D06 thread _id_3523();
}

_id_0A99()
{
    if ( !isdefined( self._id_3D06 ) )
        return;

    var_0 = "tag_flash";
    _func_148( level._id_3D30, self, var_0 );
    self._id_3D06._id_3CF6 = gettime();
    self._id_3D06 = undefined;
}
