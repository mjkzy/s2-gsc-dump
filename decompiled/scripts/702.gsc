// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_2FE0()
{
    if ( 0 )
    {

    }
    else
    {
        level._effect["dismemberment_physicslimb_axis_right_leg_01"] = loadfx( "vfx/global/dismemberment_leg_vfx_rt" );
        level._effect["dismemberment_physicslimb_axis_left_leg_01"] = loadfx( "vfx/global/dismemberment_leg_vfx_lt" );
        level._effect["dismemberment_physicslimb_axis_right_arm_01"] = loadfx( "vfx/global/dismemberment_vfx_arm" );
        level._effect["dismemberment_physicslimb_axis_left_arm_01"] = loadfx( "vfx/global/dismemberment_vfx_arm" );
        level._effect["dismemberment_physicslimb_axis_head_01"] = loadfx( "vfx/global/dismemberment_head_pop_vfx" );
        level._effect["dismemberment_physicslimb_allies_right_leg_01"] = loadfx( "vfx/global/dismemberment_leg_vfx_rt_allylimb" );
        level._effect["dismemberment_physicslimb_allies_left_leg_01"] = loadfx( "vfx/global/dismemberment_leg_vfx_lt_allylimb" );
        level._effect["dismemberment_physicslimb_allies_right_arm_01"] = loadfx( "vfx/global/dismemberment_vfx_arm_allylimb" );
        level._effect["dismemberment_physicslimb_allies_left_arm_01"] = loadfx( "vfx/global/dismemberment_vfx_arm_allylimb" );
        level._effect["dismemberment_physicslimb_allies_head_01"] = loadfx( "vfx/global/dismemberment_head_pop_vfx" );
    }

    level._id_0605["right_leg"] = "J_Knee_RI";
    level._id_0605["left_leg"] = "J_Knee_LE";
    level._id_0605["right_arm"] = "J_Elbow_RI";
    level._id_0605["left_arm"] = "J_Elbow_LE";
    level._id_0605["head"] = "J_Head";
    level._effect["dismemberment_right_leg_01"] = loadfx( "vfx/global/dismemberment_leg_rt" );
    level._effect["dismemberment_left_leg_01"] = loadfx( "vfx/global/dismemberment_leg_lt" );
    level._effect["dismemberment_right_arm_01"] = loadfx( "vfx/global/dismemberment_arm" );
    level._effect["dismemberment_left_arm_01"] = loadfx( "vfx/global/dismemberment_arm" );
    level._effect["dismemberment_head_01"] = loadfx( "vfx/unique/dismember_head_pop" );
    _id_2FE7();
    level._effect["dismemberment_gritonly_right_leg_01"] = loadfx( "vfx/global/dismemberment_leg_rt_gritonly" );
    level._effect["dismemberment_gritonly_left_leg_01"] = loadfx( "vfx/global/dismemberment_leg_lt_gritonly" );
    level._effect["dismemberment_gritonly_right_arm_01"] = loadfx( "vfx/global/dismemberment_arm_gritonly" );
    level._effect["dismemberment_gritonly_left_arm_01"] = loadfx( "vfx/global/dismemberment_arm_gritonly" );
    level._id_0606["right_leg"] = "J_hip_RI";
    level._id_0606["left_leg"] = "J_hip_LE";
    level._id_0606["right_arm"] = "J_shoulder_RI";
    level._id_0606["left_arm"] = "J_shoulder_LE";
    level._id_0606["head"] = "J_Head";
}

_id_2FE7()
{
    var_0 = "usa_infantryj_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantryj_org1_bm2";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantryl_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantryk_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantryd_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantrya_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
    var_0 = "usa_infantryh_org1_bm2_normandy";
    level._effect[var_0 + "_dismemberment_right_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_rt" );
    level._effect[var_0 + "_dismemberment_left_leg_01"] = loadfx( "vfx/map/normandy/ndy_dismemberment_leg_lt" );
}

_id_877D()
{
    level._id_80CD["dismemberment_right_leg_01"] = "ger_inf_limb_r_leg_org1";
    level._id_80CD["dismemberment_left_leg_01"] = "ger_inf_limb_l_leg_org1";
    level._id_80CD["dismemberment_right_arm_01"] = "ger_inf_limb_r_arm_org1";
    level._id_80CD["dismemberment_left_arm_01"] = "ger_inf_limb_l_arm_org1";
    level._id_80CD["dismemberment_head_01"] = "ger_inf_head_gib_org1";
    level._id_80CD["dismemberment_head_02"] = "ger_inf_limb_headc_org1";
    level._id_80CD["dismemberment_head_03"] = "ger_inf_limb_headb_org1";
    level._id_0604["right_leg"] = "J_Knee_RI";
    level._id_0604["left_leg"] = "J_Knee_LE";
    level._id_0604["right_arm"] = "J_Elbow_LE";
    level._id_0604["left_arm"] = "J_Elbow_RE";
    level._id_0604["head"] = "J_Head";

    if ( 0 )
    {
        level._id_80CD["dismemberment_physics_limb_model_axis_left_leg_01"] = "ger_limb_leg_org1";
        level._id_80CD["dismemberment_physics_limb_model_axis_right_leg_01"] = "ger_limb_leg_org1";
        level._id_80CD["dismemberment_physics_limb_model_axis_left_arm_01"] = "ger_limb_arm_org1";
        level._id_80CD["dismemberment_physics_limb_model_axis_right_arm_01"] = "ger_limb_arm_org1";
        level._id_80CD["dismemberment_physics_limb_model_allies_left_leg_01"] = "usa_limb_leg_org1";
        level._id_80CD["dismemberment_physics_limb_model_allies_right_leg_01"] = "usa_limb_leg_org1";
        level._id_80CD["dismemberment_physics_limb_model_allies_left_arm_01"] = "usa_limb_arm_org1";
        level._id_80CD["dismemberment_physics_limb_model_allies_right_arm_01"] = "usa_limb_arm_org1";
    }

    _id_941C();
}

main()
{
    setdvarifuninitialized( "dismemberment", "1" );
    setdvarifuninitialized( "dismemberment_any_shot", "0" );
    setdvarifuninitialized( "1976", "1" );
    setdvar( "dismemberment_optim_enabled", 0 );
    setdvarifuninitialized( "dismemberment_optim_debug", 0 );
    level._id_6EA1["j_head"] = "head";
    level._id_6EA1["j_neck"] = "head";
    level._id_6EA1["j_helmet"] = "head";
    level._id_6EA1["j_elbow_ri"] = "right_arm";
    level._id_6EA1["j_shoulder_ri"] = "right_arm";
    level._id_6EA1["j_wrist_ri"] = "right_arm";
    level._id_6EA1["j_elbow_le"] = "left_arm";
    level._id_6EA1["j_shoulder_le"] = "left_arm";
    level._id_6EA1["j_wrist_le"] = "left_arm";
    level._id_6EA1["j_knee_ri"] = "right_leg";
    level._id_6EA1["j_hip_ri"] = "right_leg";
    level._id_6EA1["j_ankle_ri"] = "right_leg";
    level._id_6EA1["j_knee_le"] = "left_leg";
    level._id_6EA1["j_hip_le"] = "left_leg";
    level._id_6EA1["j_ankle_le"] = "left_leg";
    level._id_2FE8["kar98_sp_sniper"] = 0.05;
    level._id_2FE8["default"] = 0.15;
    _id_2FE0();
    _id_877D();
}

_id_8B55( var_0, var_1, var_2 )
{
    if ( getdvarint( "dismemberment" ) == 0 )
        return 0;

    if ( getdvarint( "1976" ) == 0 )
        return 0;

    if ( !isdefined( self ) )
        return 0;

    if ( isdefined( self._id_2FDF ) && self._id_2FDF )
        return 0;

    if ( !isdefined( anim._id_2FE5 ) )
        anim._id_2FE5 = [ "MOD_UNKNOWN", "MOD_MELEE", "MOD_MELEE_DOG", "MOD_CRUSH", "MOD_FALLING", "MOD_SUICIDE", "MOD_TRIGGER_HURT", "MOD_BURNED", "MOD_BURNED_OVER_TIME" ];

    if ( isdefined( self._id_0F48 ) && self._id_0F48 == "dog" )
        return 0;

    if ( getdvarint( "dismemberment_any_shot" ) == 0 && self.health > 0 )
        return 0;

    if ( getdvarint( "dismemberment_any_shot" ) == 0 && isdefined( var_2 ) )
    {
        var_3 = _id_4279( var_2 );

        if ( isdefined( var_3 ) )
        {
            var_4 = _func_0A5( 0.0, 1.0 );

            if ( var_4 > var_3 )
                return 0;
        }
        else
        {
            var_4 = _func_0A5( 0.0, 1.0 );

            if ( var_4 > level._id_2FE8["default"] )
                return 0;

            if ( _id_A9B7( var_0, var_2 ) == 0 )
                return 0;
        }
    }

    if ( 0 && _func_17B( var_1 ) )
        return 0;

    foreach ( var_6 in anim._id_2FE5 )
    {
        if ( var_1 == var_6 )
            return 0;
    }

    if ( var_1 == "MOD_IMPACT" && ( isdefined( var_2 ) && _func_1A9( var_2 ) != "projectile" ) )
        return 0;

    return 1;
}

_id_42C7()
{
    if ( !isdefined( 1.0 ) )
        return 0;
    else
        return 1.0;
}

_id_2FE1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( getdvarint( "dismemberment_optim_enabled" ) )
    {
        var_10 = _id_6C0D( level.player.origin, level.player.angles, 0.0 );

        if ( !var_10 )
            return;
    }

    _id_9E09( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    var_11 = _id_42C7();

    if ( var_11 > 0 && ( isdefined( self ) && self.health <= 0 ) )
    {
        if ( 0 && _id_4157() >= -1 )
            return;

        var_12 = gettime() + var_11 * 1000;
        thread _id_75E1( var_12, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    }
}

_id_9E09( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = 0;
    var_11 = 0;

    if ( _id_8B55( var_1, var_4, var_9 ) )
    {
        if ( !isdefined( var_7 ) || var_7 == "" )
            var_7 = _id_40FE( var_3 );

        var_12 = level._id_6EA1[_func_117( var_7 )];

        if ( !isdefined( var_12 ) || !isdefined( level._id_0604[var_12] ) )
            var_12 = _id_3B7D( var_1, var_2, var_3 );

        var_10 = _id_30A8( var_12, var_2 );

        if ( _func_17B( var_4 ) )
        {
            if ( 1 )
            {
                if ( _id_5595( "head" ) )
                    var_11 = _id_2FD9( 1, var_3, var_2 );
                else if ( _id_2EE0( 0.1 ) )
                    var_11 = _id_30A8( "head", var_2 );
            }
            else if ( 0 )
                var_11 = _id_2FD9( -2, var_3, var_2 );
        }
    }

    return var_10 || var_11;
}

_id_3B7D( var_0, var_1, var_2 )
{
    var_3 = 100;
    var_4 = undefined;
    var_5 = var_2 - var_1 * 60;
    var_6 = var_2 - var_1 * 3.0;

    if ( _func_07E( var_5, var_6, 1, var_0, 0, 0, 0, 1, 0, 0, 0 ) )
    {

    }
    else
    {
        var_7 = bullettrace( var_5, var_6, 1, var_0, 0, 1, 0, 1, 0, 0, 0 );

        if ( isdefined( var_7["entity"] ) && var_7["entity"] == self )
            var_4 = level._id_6EA1[_func_117( var_7["tag"] )];
    }

    return var_4;
}

_id_30A8( var_0, var_1, var_2 )
{
    if ( getdvarint( "1976" ) == 0 )
        return 0;

    if ( isdefined( var_0 ) )
    {
        if ( _id_5595( var_0 ) )
            return 0;

        if ( !isdefined( var_1 ) )
            var_1 = ( 0, 0, 1 );
        else
            var_1 = vectornormalize( var_1 );

        if ( !isdefined( var_2 ) )
            var_2 = 1;

        [var_4, var_5] = _id_42E2( var_0, var_2 );

        if ( isdefined( var_4 ) && isdefined( level._effect[var_4] ) )
        {
            if ( isdefined( level._effect[var_4] ) )
                _func_147( level._effect[var_4], self, var_5 );
        }

        if ( var_2 )
        {
            [var_7, var_8] = _id_42E8( var_0, self.team );

            if ( isdefined( var_7 ) && isdefined( level._effect[var_7] ) )
            {
                var_9 = common_scripts\utility::_id_8FFC();
                var_10 = self gettagorigin( var_8 );
                var_9.origin = var_10;
                var_11 = vectortoangles( var_1 );
                var_9.angles = var_11;
                _func_147( level._effect[var_7], var_9, "TAG_ORIGIN" );
                var_9 _meth_8055( self, var_8 );
                var_9 common_scripts\utility::_id_2CBE( 10.0, ::delete );
            }

            if ( 0 )
            {
                var_12 = _id_42E7( self.team, var_0 );

                if ( isdefined( var_12 ) && isdefined( var_8 ) )
                {
                    var_10 = self gettagorigin( var_8 );
                    animscripts\shg_asm\soldier\common\shared::_id_402B( var_12, var_1, 0, var_8, 10000 );
                }
            }
        }

        [var_14, var_15] = _id_42DE( var_0 );

        if ( isdefined( var_14 ) )
        {
            var_16 = 0;
            var_17 = self getattachsize();

            for ( var_18 = 0; var_18 < var_17; var_18++ )
            {
                if ( self getattachmodelname( var_18 ) == var_14 )
                    var_16 = 1;
            }

            if ( var_16 == 0 )
            {
                if ( !isdefined( self._id_2FDC ) )
                    self._id_2FDC = [];

                self._id_2FDC[var_0] = var_0;

                if ( var_0 == "head" )
                {
                    if ( _func_0C1( self ) )
                        self _meth_81D3();

                    if ( isdefined( self.hatmodel ) )
                    {
                        self detach( self.hatmodel );

                        if ( var_2 )
                            thread animscripts\shg_asm\soldier\common\shared::_id_4CA6( "helmet", self._id_0063, var_1, 2000, 4000, 30000, 60000, 0, "J_Head" );
                    }

                    codescripts\character::_id_86A0( var_14 );
                }
                else
                    self attach( var_14 );

                if ( var_2 )
                    _id_0363::_id_8D74( "aud_dismemberment", var_0, self );

                return 1;
            }
        }
    }

    return 0;
}

_id_42E8( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "axis";

    var_2 = "dismemberment_physicslimb_" + var_1 + "_" + var_0 + "_01";
    var_3 = level._id_0605[var_0];
    return [ var_2, var_3 ];
}

_id_42E2( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = level._id_0606[var_0];

    if ( !isdefined( var_1 ) || var_1 )
        var_2 = self.model + "_dismemberment_" + var_0 + "_01";
    else
        var_2 = self.model + "_dismemberment_gritonly_" + var_0 + "_01";

    if ( !isdefined( level._effect[var_2] ) )
    {
        if ( !isdefined( var_1 ) || var_1 )
            var_2 = "dismemberment_" + var_0 + "_01";
        else
            var_2 = "dismemberment_gritonly_" + var_0 + "_01";
    }

    return [ var_2, var_3 ];
}

_id_42DE( var_0 )
{
    var_1 = 0;
    var_2 = undefined;
    var_3 = level._id_2FE2[var_0].size;

    if ( var_3 > 1 )
        var_1 = randomint( var_3 );

    var_4 = level._id_2FE2[var_0][var_1];
    var_2 = level._id_0604[var_0];
    return [ var_4, var_2 ];
}

_id_40FE( var_0 )
{
    var_1 = "";
    var_2 = undefined;

    foreach ( var_7, var_4 in level._id_6EA1 )
    {
        if ( self _meth_8445( var_7 ) == -1 )
            continue;

        var_5 = self gettagorigin( var_7 );
        var_6 = distancesquared( var_5, var_0 );

        if ( !isdefined( var_2 ) || var_6 < var_2 )
        {
            var_2 = var_6;
            var_1 = var_7;
        }
    }

    return var_1;
}

_id_42E7( var_0, var_1 )
{
    if ( 0 )
    {
        if ( !isdefined( level._id_2FE4[var_0] ) )
            var_0 = "allies";

        var_2 = 0;
        return level._id_2FE4[var_0][var_1][var_2];
    }
}

_id_2FD9( var_0, var_1, var_2 )
{
    var_3 = 0;

    if ( var_0 == 0 )
        return;

    var_4 = _id_433C( var_1 );
    var_5 = [];
    var_6 = 0;

    for ( var_7 = 0; var_7 < var_4.size; var_7++ )
    {
        var_8 = var_4[var_7];
        var_9 = level._id_6EA1[_func_117( var_8 )];

        if ( _id_5595( var_9 ) || common_scripts\utility::_id_0F79( var_5, var_9 ) )
            continue;
        else
        {
            if ( _id_2EE0( 0.1 ) )
            {
                if ( _id_30A8( var_9, var_2 ) )
                {
                    var_3 = 1;
                    var_6++;
                }
            }
            else
            {
                var_5[var_5.size] = var_9;
                var_6++;
            }

            if ( var_6 >= var_0 )
                break;
        }
    }

    return var_3;
}

_id_433C( var_0 )
{
    var_1 = [];
    var_2 = [];
    var_3 = 0;

    foreach ( var_8, var_5 in level._id_6EA1 )
    {
        if ( self _meth_8445( var_8 ) == -1 )
            continue;

        var_6 = self gettagorigin( var_8 );
        var_7 = distancesquared( var_6, var_0 );
        var_2[var_3] = var_7;
        var_1[var_3] = var_8;
        var_3++;
    }

    for ( var_3 = 0; var_3 < var_2.size - 1; var_3++ )
    {
        for ( var_9 = var_3 + 1; var_9 < var_2.size; var_9++ )
        {
            if ( var_2[var_9] < var_2[var_3] )
            {
                var_10 = var_2[var_9];
                var_2[var_9] = var_2[var_3];
                var_2[var_3] = var_10;
                var_10 = var_1[var_9];
                var_1[var_9] = var_1[var_3];
                var_1[var_3] = var_10;
            }
        }
    }

    return var_1;
}

_id_4279( var_0 )
{
    var_1 = level._id_2FE8[var_0];

    if ( isdefined( var_1 ) )
        return var_1;

    foreach ( var_3, var_1 in level._id_2FE8 )
    {
        if ( _func_2C6( var_0, var_3 ) )
            return var_1;
    }

    return undefined;
}

_id_A9B7( var_0, var_1 )
{
    if ( !_id_031C::_id_562F( var_0 ) && _func_1A9( var_1 ) == "bullet" && ( weaponclass( var_1 ) != "mg" && weaponclass( var_1 ) != "spread" ) )
    {
        var_2 = var_0 _meth_8193();

        if ( !isdefined( var_2 ) )
            return 0;
    }

    if ( var_1 == "grenade_smoke_usa" || var_1 == "grenade_smoke_ger" || var_1 == "molotov_cocktail" )
        return 0;

    return 1;
}

_id_75E1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !_id_55EE( var_2 ) )
        return;

    var_11 = 0;
    var_12 = 0;
    var_13 = self;
    var_14 = self.origin;
    var_15 = self.angles;
    var_16 = var_13._id_2FDC;
    var_17 = self.headmodel;
    var_18 = self.hatmodel;

    if ( !isdefined( var_2._id_2FE6 ) )
    {
        var_2._id_2FE6 = spawnstruct();
        var_2._id_2FE6._id_5B25 = 0;
    }

    var_2 endon( "death" );
    level thread _id_75E0( var_2 );
    var_19 = -1;

    if ( 1 )
        var_19 = 2;

    for (;;)
    {
        if ( isdefined( var_0 ) && gettime() > var_0 )
            break;

        if ( !var_11 )
        {
            if ( isdefined( var_13 ) )
            {
                var_14 = self.origin;
                var_15 = self.angles;
                var_16 = var_13._id_2FDC;
            }
            else
            {
                var_20 = _func_0CE();

                foreach ( var_22 in var_20 )
                {
                    if ( var_14 == var_22.origin )
                    {
                        var_11 = 1;
                        var_13 = var_22;
                        var_13._id_2FDC = var_16;
                        var_13.headmodel = var_17;
                        var_13.hatmodel = var_18;
                        break;
                    }
                }

                if ( !var_11 )
                    return;
            }
        }
        else if ( !isdefined( var_13 ) )
            return;

        waittillframeend;

        if ( var_2._id_2FE6._id_5B25 == gettime() )
        {
            var_24 = var_2._id_2FE6;

            if ( isdefined( var_24._id_9B7C["entity"] ) && var_24._id_9B7C["entity"] == var_13 )
            {
                var_25 = level._id_6EA1[_func_117( var_24._id_9B7C["tag"] )];

                if ( isdefined( var_25 ) )
                {
                    var_26 = 1;

                    if ( 1 )
                    {
                        if ( var_13 _id_5595( "head" ) )
                        {
                            if ( var_25 == "head" )
                                var_26 = 0;
                        }
                        else if ( var_13 _id_4157() == 1 && var_25 != "head" )
                            var_26 = 0;
                    }

                    if ( var_26 )
                    {
                        if ( var_13 _id_2EE0( 1.0 * level._id_2FE8["default"] ) )
                            var_13 _id_9E09( 12345, var_24._id_1180, var_24._id_2F10, var_24._id_9B7C["position"], var_24._id_29B2, "", "", var_24._id_9B7C["tag"], 0, var_24._id_01D0 );
                    }

                    if ( var_13 _id_4157() >= var_19 )
                        return;
                }
            }
        }

        waitframe();
    }
}

_id_55EE( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( _id_031C::_id_562F( var_0 ) )
        return 1;
    else if ( isplayer( var_0 ) )
        return 1;
    else if ( _func_0C1( var_0 ) )
        return 1;
    else
        return 0;
}

_id_75E0( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    waitframe();
    var_0 endon( "death" );
    var_0 notify( "kill_postdeath_additional_gunfire_watcher" );
    var_0 endon( "kill_postdeath_additional_gunfire_watcher" );
    var_5 = var_0._id_2FE6;
    var_6 = _id_42C7();
    var_7 = undefined;

    for (;;)
    {
        if ( !isdefined( var_6 ) )
            var_6 = -1;

        if ( _id_031C::_id_562F( var_0 ) )
            var_7 = common_scripts\utility::_id_A70F( var_6, var_0, "turret_fire" );
        else if ( isplayer( var_0 ) )
            var_7 = common_scripts\utility::_id_A70F( var_6, var_0, "weapon_fired", var_0 _meth_8193(), "turret_fire" );
        else if ( _func_0C1( var_0 ) )
            var_7 = common_scripts\utility::_id_A70F( var_6, var_0, "shooting", var_0 _meth_8193(), "turret_fire" );
        else
            return;

        var_8 = undefined;

        if ( isdefined( var_7 ) && var_7[1] == "timeout" )
            return;
        else if ( var_7[1] == "weapon_fired" )
            var_4 = var_7[2];
        else if ( var_7[1] == "turret_fire" )
        {
            var_8 = var_7[0];
            var_4 = var_8._id_01D1;
        }
        else if ( var_7[1] == "shooting" )
            var_4 = var_0._id_01D0;

        var_5._id_29B2 = "MOD_RIFLE_BULLET";

        if ( _id_A9B7( var_0, var_4 ) )
        {
            if ( isdefined( var_8 ) )
            {
                var_2 = var_8 gettagorigin( "TAG_FLASH" );
                var_1 = anglestoforward( var_8 _meth_8181( "TAG_FLASH" ) );
            }
            else if ( isplayer( var_0 ) || _func_0C1( var_0 ) )
            {
                var_2 = var_0 geteye();
                var_1 = anglestoforward( var_0 _meth_8566() );
            }

            var_9 = 3000.0;
            var_10 = var_2;
            var_11 = var_10 + var_1 * var_9;
            var_12 = 109111857;
            var_13 = ~0;
            var_14 = _func_335( var_10, var_11, var_12, var_13, var_0, undefined, undefined, 1 );
            var_5._id_5B25 = gettime();
            var_5._id_2F10 = var_1;
            var_5._id_9B7C = var_14;
            var_5._id_1180 = var_0;
            var_5._id_01D0 = var_4;
        }
    }
}

_id_2EE0( var_0 )
{
    var_1 = undefined;

    if ( _id_4157() == 0 )
        var_1 = 1.0;
    else
        var_1 = var_0;

    var_2 = _func_0A3( 1.0 );

    if ( var_2 <= var_1 )
        return 1;
    else
        return 0;
}

_id_4157()
{
    if ( !isdefined( self._id_2FDC ) )
        return 0;

    return self._id_2FDC.size;
}

_id_5595( var_0 )
{
    if ( isdefined( self._id_2FDC ) && isdefined( self._id_2FDC[var_0] ) )
        return 1;
    else
        return 0;
}

_id_4155( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = self _meth_84F3();
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;

    foreach ( var_9, var_8 in var_3 )
    {
        if ( isdefined( var_1 ) )
        {
            if ( isdefined( var_8["notifyName"] ) && var_8["notifyName"] == var_1 )
            {
                var_6 = var_9;
                break;
            }
        }
    }

    if ( !isdefined( var_6 ) )
    {
        foreach ( var_9, var_8 in var_3 )
        {
            var_5 = var_8["currentAnimTime"];

            if ( isdefined( var_5 ) )
            {
                var_6 = var_9;
                break;
            }
        }
    }

    if ( isdefined( var_6 ) )
    {
        var_4 = var_3[var_6]["animation"];
        var_5 = var_3[var_6]["currentAnimTime"];
    }

    if ( isdefined( var_4 ) )
    {
        if ( var_5 == 0 )
            var_5 = 0.5;

        var_11 = _func_083( var_4, 0.0, var_5 );
        var_12 = _func_112( var_11, self.angles );

        if ( length( var_12 ) < 0 )
        {
            var_13 = spawn( "script_model", self.origin );
            var_13.angles = self.angles;

            if ( isdefined( self ) )
                var_13 setmodel( self.model );

            var_14 = undefined;

            foreach ( var_17, var_16 in level._id_0605 )
            {
                if ( var_17 == var_0 )
                {
                    var_14 = var_16;
                    break;
                }
            }

            var_18 = var_13 gettagorigin( var_14 );
            var_19 = self gettagorigin( var_14 );

            if ( 0 )
            {

            }

            var_2 = vectornormalize( var_19 - var_18 );
            var_13 delete();
        }
        else
            var_2 = vectornormalize( var_12 );
    }

    if ( 0 )
    {
        var_20 = self.origin + ( 0, 0, 60 );
        var_21 = var_20 + var_2 * 100;
    }

    return var_2;
}

_id_941C()
{
    level._id_2FE2 = [];
    level._id_2FE2["head"] = [];
    level._id_2FE2["right_leg"] = [];
    level._id_2FE2["left_leg"] = [];
    level._id_2FE2["right_arm"] = [];
    level._id_2FE2["left_arm"] = [];

    foreach ( var_3, var_1 in level._id_80CD )
    {
        if ( _func_2C6( var_3, "dismemberment_head" ) )
        {
            var_2 = level._id_2FE2["head"].size;
            level._id_2FE2["head"][var_2] = var_1;
        }
        else if ( _func_2C6( var_3, "dismemberment_right_leg" ) )
        {
            var_2 = level._id_2FE2["right_leg"].size;
            level._id_2FE2["right_leg"][var_2] = var_1;
        }
        else if ( _func_2C6( var_3, "dismemberment_left_leg" ) )
        {
            var_2 = level._id_2FE2["left_leg"].size;
            level._id_2FE2["left_leg"][var_2] = var_1;
        }
        else if ( _func_2C6( var_3, "dismemberment_right_arm" ) )
        {
            var_2 = level._id_2FE2["right_arm"].size;
            level._id_2FE2["right_arm"][var_2] = var_1;
        }
        else if ( _func_2C6( var_3, "dismemberment_left_arm" ) )
        {
            var_2 = level._id_2FE2["left_arm"].size;
            level._id_2FE2["left_arm"][var_2] = var_1;
        }
    }

    if ( 0 )
    {
        level._id_2FE4 = [];
        level._id_2FE4["axis"] = [];
        level._id_2FE4["allies"] = [];
        level._id_2FE4["axis"]["head"] = [];
        level._id_2FE4["axis"]["right_leg"] = [];
        level._id_2FE4["axis"]["left_leg"] = [];
        level._id_2FE4["axis"]["right_arm"] = [];
        level._id_2FE4["axis"]["left_arm"] = [];
        level._id_2FE4["allies"]["head"] = [];
        level._id_2FE4["allies"]["right_leg"] = [];
        level._id_2FE4["allies"]["left_leg"] = [];
        level._id_2FE4["allies"]["right_arm"] = [];
        level._id_2FE4["allies"]["left_arm"] = [];

        foreach ( var_3, var_1 in level._id_80CD )
        {
            var_5 = "";

            if ( _func_2C6( var_3, "dismemberment_physics_limb_model_axis" ) )
                var_5 = "axis";
            else if ( _func_2C6( var_3, "dismemberment_physics_limb_model_allies" ) )
                var_5 = "allies";
            else
                continue;

            if ( issubstr( var_3, "head" ) )
            {
                var_2 = level._id_2FE4[var_5]["head"].size;
                level._id_2FE4[var_5]["head"][var_2] = var_1;
            }
            else if ( issubstr( var_3, "right_leg" ) )
            {
                var_2 = level._id_2FE4[var_5]["right_leg"].size;
                level._id_2FE4[var_5]["right_leg"][var_2] = var_1;
            }
            else if ( issubstr( var_3, "left_leg" ) )
            {
                var_2 = level._id_2FE4[var_5]["left_leg"].size;
                level._id_2FE4[var_5]["left_leg"][var_2] = var_1;
            }
            else if ( issubstr( var_3, "right_arm" ) )
            {
                var_2 = level._id_2FE4[var_5]["right_arm"].size;
                level._id_2FE4[var_5]["right_arm"][var_2] = var_1;
            }
            else if ( issubstr( var_3, "left_arm" ) )
            {
                var_2 = level._id_2FE4[var_5]["left_arm"].size;
                level._id_2FE4[var_5]["left_arm"][var_2] = var_1;
            }
        }
    }

    var_6 = 0;
}

_id_6C0D( var_0, var_1, var_2 )
{
    var_3 = self.origin - var_0;
    var_4 = length( var_3 );
    var_5 = anglestoforward( var_1 );
    var_6 = vectordot( vectornormalize( var_3 ), vectornormalize( var_5 ) );

    if ( var_6 < 0 || var_4 > 1024.0 )
    {
        var_7 = ( var_4 - 128.0 ) / 128.0;

        if ( var_2 < var_7 && var_4 > 128 )
            return 0;
    }

    return 1;
}
