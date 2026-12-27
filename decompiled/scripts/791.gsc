// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

_id_522B()
{
    level._id_80C5["surrender_guy"]["surrender_start"] = %surrender_start_guy;
    level._id_80C5["surrender_guy"]["surrender_start_v2"] = %surrender_start_guy_v2;
    level._id_80C5["surrender_guy"]["surrender_start_v3"] = %surrender_start_guy_v3;
    level._id_80C5["surrender_guy"]["surrender_idle_generic"][0] = %surrender_idle_guy;
    level._id_80C5["surrender_guy"]["surrender_idle_angry"][0] = %surrender_idle_angry_guy;
    level._id_80C5["surrender_guy"]["surrender_idle_beg"][0] = %surrender_idle_beg_guy;
    level._id_80C5["surrender_guy"]["surrender_idle_crying"][0] = %surrender_idle_crying_guy;
    level._id_80C5["surrender_guy"]["surrender_idle_nervous"][0] = %surrender_idle_nervous_guy;
    level._id_80C5["surrender_guy"]["arrest_start"] = %surrender_arrest_start_guy;
    level._id_80C5["surrender_guy"]["arrest_start_v2"] = %surrender_arrest_start_guy_v2;
    level._id_80C5["surrender_guy"]["arrest_start_v3"] = %surrender_arrest_start_guy_v3;
    level._id_80C5["surrender_guy"]["arrest_idle"][0] = %surrender_arrest_idle_guy;
    level._id_80C5["surrender_guy"]["surrender_runaway"] = %surrender_runaway_8_guy;
    level._id_80C5["surrender_guy"]["surrender_pistol_pullout"] = %surrender_pullout_pistol_guy;
    level._id_80C5["surrender_guy"]["surrender_execute_killer_right"] = %surrender_execute_r_pistol_guy;
    level._id_80C5["surrender_guy"]["surrender_execute_victim_right"] = %surrender_execute_r_victim_guy;
    level._id_80C5["surrender_guy"]["surrender_execute_killer_left"] = %surrender_execute_l_pistol_guy;
    level._id_80C5["surrender_guy"]["surrender_execute_victim_left"] = %surrender_execute_l_victim_guy;
    level._id_80C5["surrender_guy"]["surrender_pullout_photo"] = %surrender_pullout_photo_guy;
    level._id_80CB["surrender_guy"]["surrender_idle_generic"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_idle_angry"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_idle_beg"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_idle_crying"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_idle_nervous"] = 0.5;
    level._id_80CB["surrender_guy"]["arrest_start"] = 0.5;
    level._id_80CB["surrender_guy"]["arrest_start_v2"] = 0.5;
    level._id_80CB["surrender_guy"]["arrest_start_v3"] = 0.5;
    level._id_80CB["surrender_guy"]["arrest_idle"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_execute_killer_left"] = 0.3;
    level._id_80CB["surrender_guy"]["surrender_execute_victim_left"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_execute_killer_right"] = 0.3;
    level._id_80CB["surrender_guy"]["surrender_execute_victim_right"] = 0.5;
    level._id_80CB["surrender_guy"]["surrender_pullout_photo"] = 0.5;
    _id_0293::_id_09CC( "surrender_guy", "give_lag_polaroid_hostage_photo", ::_id_6785, "surrender_pullout_photo" );
    _id_0293::_id_09CC( "surrender_guy", "dropgun", ::_id_6783, "surrender_pullout_photo" );
    _id_0293::_id_09CC( "surrender_guy", "give_primary", ::_id_6786 );
    _id_0293::_id_09CC( "surrender_guy", "start_ragdoll", ::_id_7CC0, "surrender_execute_killer_right" );
    _id_0293::_id_09CC( "surrender_guy", "start_ragdoll", ::_id_7CC0, "surrender_execute_victim_right" );
    _id_0293::_id_09CC( "surrender_guy", "start_ragdoll", ::_id_7CC0, "surrender_execute_killer_left" );
    _id_0293::_id_09CC( "surrender_guy", "start_ragdoll", ::_id_7CC0, "surrender_execute_victim_left" );
    _id_0293::_id_09CC( "surrender_guy", "pistol_fire", ::_id_6FF4, "surrender_execute_killer_right" );
    _id_0293::_id_09CC( "surrender_guy", "pistol_fire", ::_id_6FF4, "surrender_execute_killer_left" );
    _id_0293::_id_09CC( "surrender_guy", "blood_fx", ::_id_17F4, "surrender_execute_killer_right" );
    _id_0293::_id_09CC( "surrender_guy", "blood_fx", ::_id_17F4, "surrender_execute_killer_left" );
    _id_0293::_id_09CC( "surrender_guy", "blood_fx", ::_id_17F5, "surrender_execute_victim_right" );
    _id_0293::_id_09CC( "surrender_guy", "blood_fx", ::_id_17F5, "surrender_execute_victim_left" );
    _id_0293::_id_09CC( "surrender_guy", "helmet_drop", ::_id_4CA1 );
    _id_0293::_id_09CC( "surrender_guy", "drop_weapon", ::_id_3471 );
    _id_0293::_id_09CC( "surrender_guy", "anim_pose = 'stand'", ::_id_9163 );
    _id_0293::_id_09CC( "surrender_guy", "anim_pose = 'crouch'", ::_id_2862 );
    level._id_80CD["surrender_guy"] = "germany_infantry_body";
    level._id_80C8["surrender_guy"] = #animtree;
}

_id_9163( var_0 )
{
    var_0._id_0794._id_7587 = "stand";
}

_id_2862( var_0 )
{
    var_0._id_0794._id_7587 = "crouch";
}

_id_7CC0( var_0 )
{
    if ( isdefined( var_0._id_951C ) )
        _func_327( &"result_qte_button", 2, var_0._id_951C, 0 );

    if ( 1 )
        var_0 _id_02DD::_id_7C9F( 0 );

    var_0 _meth_8028();
}

_id_6FF4( var_0 )
{
    if ( isdefined( var_0._id_8C3C ) )
        _func_147( level._effect["pistol_flash"], var_0, "tag_flash" );
}

_id_17F4( var_0 )
{
    var_0 thread animscripts\shg_asm\soldier\common\shared::_id_4CA5( "head", var_0 );
    playfx( level._effect["pistol_blood"], var_0 gettagorigin( "j_head" ), var_0 gettagorigin( "j_head" ) - var_0 gettagorigin( "tag_flash" ) );
}

_id_17F5( var_0 )
{
    if ( isdefined( var_0._id_9516 ) )
    {
        var_0 thread animscripts\shg_asm\soldier\common\shared::_id_4CA5( "head", var_0._id_9516 );
        playfx( level._effect["pistol_blood"], var_0 gettagorigin( "j_head" ), var_0 gettagorigin( "j_head" ) - var_0._id_9516 gettagorigin( "tag_flash" ) );
        var_0._id_950A = 1;

        if ( 1 )
            var_0 _id_02DD::_id_7C9F( 0 );

        level notify( "surrender_murder_success", var_0._id_9516, var_0 );
    }
}

_id_4CA1( var_0 )
{
    var_0 thread animscripts\shg_asm\soldier\common\shared::_id_4CA1();
}

_id_3471( var_0 )
{
    var_0 animscripts\shg_asm\soldier\common\shared::_id_348F();
}

_id_42E6()
{
    var_0 = [];
    var_1 = [ "ger_photo_surrender_01", "ger_photo_surrender_02", "ger_photo_surrender_03", "ger_photo_surrender_04", "ger_photo_surrender_05", "ger_photo_surrender_06" ];

    foreach ( var_3 in level._id_9510 )
        var_0 = common_scripts\utility::_id_0F93( var_1, var_3 );

    if ( var_0.size == 0 )
    {
        var_0 = var_1;
        level._id_9510 = [];
    }

    var_5 = var_0.size;
    var_6 = randomint( var_5 );
    var_7 = var_0[var_6];
    level._id_9510[var_7] = var_7;
    return var_7;
}

_id_6785( var_0 )
{
    if ( !var_0 _id_5534() )
    {
        var_0._id_77AD = spawn( "script_model", var_0 gettagorigin( "TAG_INHAND" ) );
        var_0._id_77AD setmodel( _id_42E6() );
        var_0._id_77AD _meth_8055( var_0, "TAG_INHAND", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    }
}

_id_6786( var_0 )
{
    var_0._id_77AE = spawn( "script_model", var_0 gettagorigin( "TAG_WEAPON_RIGHT" ) );
    var_0._id_77AE setmodel( "npc_ger_k98_base" );
    var_0._id_77AE _meth_8055( var_0, "TAG_WEAPON_RIGHT", ( 0, 0, 0 ), ( 0, 0, 0 ) );
}

_id_6783( var_0 )
{
    _id_9E95( var_0._id_77AD );
}

_id_9E95( var_0 )
{
    if ( isdefined( var_0 ) && var_0 _meth_806F() )
    {
        var_0 _meth_8057();
        var_0 _meth_82C5( var_0.origin, ( 0, 0, -5 ) );
    }
}

_id_764A()
{
    precachemodel( "npc_usa_m1911_base" );
    precachemodel( "npc_ger_k98_base" );
    level._id_9510 = [];
    precachemodel( "ger_photo_surrender_01" );
    precachemodel( "ger_photo_surrender_02" );
    precachemodel( "ger_photo_surrender_03" );
    precachemodel( "ger_photo_surrender_04" );
    precachemodel( "ger_photo_surrender_05" );
    precachemodel( "ger_photo_surrender_06" );
}

main()
{
    level.player._id_5B35 = 0;
    level._id_951F = 0;
    level._id_951E = 0;
    level._id_950E = 0;
    level._id_950D = gettime();
    level._id_9514 = 0;
    level.player._id_72F9 = 0;
    level._id_215B = 0;
    level._id_2160 = 0;
    level._id_2165 = 0;
    setdvar( "surrender_radius", 1000 );
    setdvar( "surrender_force_radius", 3000 );
    setdvar( "surrender_max_if_only_player", 1 );
    setdvar( "surrender_max_if_allies_near", 3 );
    setdvar( "surrender_time_twitch_check_min", 3.0 );
    setdvar( "surrender_time_twitch_check_max", 6.0 );
    setdvar( "surrender_time_reaction_check_min", 5.0 );
    setdvar( "surrender_time_reaction_check_max", 8.0 );
    setdvar( "surrender_time_repeat_surrender", 14.0 );
    setdvar( "surrender_twitch_chance", 0.25 );
    setdvar( "surrender_audio_chance", 0.5 );
    setdvar( "surrender_force_suicide", 0 );
    level._effect["pistol_flash"] = loadfx( "vfx/muzzleflash/generic_pistol_flash_wv" );
    level._effect["pistol_blood"] = loadfx( "vfx/blood/blood_hit_knife" );
    level._id_950F = [];
    level._id_950F["idle"] = [];
    level._id_950F["start"] = [];
    level._id_950F["arrest_start"] = [];
    level._id_3757 = [ "gbl_gsld1_dontshoot1", "gbl_gsld1_dontshoot2", "gbl_gsld1_dontshoot3", "gbl_gsld1_iwontshootback1", "gbl_gsld1_friend1", "gbl_gsld1_friend2", "gbl_gsld1_iamafriendnotanazi", "gbl_gsld1_shitonthefuhrer" ];
    level._id_3758 = [ "gbl_gsld2_dontshoot1", "gbl_gsld2_dontshoot2", "gbl_gsld2_dontshoot3", "gbl_gsld2_iwontshootback1", "gbl_gsld2_friend1", "gbl_gsld2_friend2", "gbl_gsld2_iamafriendnotanazi", "gbl_gsld2_shitonthefuhrer" ];
    level._id_3759 = [ "gbl_gsld3_dontshoot1", "gbl_gsld3_dontshoot2", "gbl_gsld3_dontshoot3", "gbl_gsld3_iwontshootback1", "gbl_gsld3_friend1", "gbl_gsld3_friend2", "gbl_gsld3_iamafriendnotanazi", "gbl_gsld3_shitonthefuhrer" ];
    level._id_375A = [ "gbl_gsld4_dontshoot1", "gbl_gsld4_dontshoot2", "gbl_gsld4_dontshoot3", "gbl_gsld4_iwontshootback1", "gbl_gsld4_friend1", "gbl_gsld4_friend2", "gbl_gsld4_iamafriendnotanazi", "gbl_gsld4_shitonthefuhrer" ];
    level._id_3755 = 0;
    level._id_3756 = 4;
    _id_764A();
    _id_522B();
    level.player thread _id_A8E1();
    _id_0321::_id_0930( "PLAYER_VEHICLES_TURRETS_ARREST", &"PLAYER_VEHICLES_TURRETS_ARREST", ::_id_4CF2 );
    thread _id_0FC7();
    thread _id_21BF();
}

_id_416C( var_0, var_1 )
{
    var_2 = _func_0CB( "axis" );
    var_3 = [];
    var_4 = undefined;

    if ( !isdefined( var_1 ) )
    {
        var_1 = getdvarint( "surrender_radius", 1000 );

        if ( level._id_951E > 0 )
            var_1 = getdvarint( "surrender_force_radius", 3000 );
    }

    var_5 = var_1 * var_1;

    foreach ( var_7 in var_2 )
    {
        var_8 = 1;

        if ( isdefined( var_7._id_950C ) && var_7._id_950C )
            continue;

        if ( isdefined( var_7._id_55A2 ) && var_7._id_55A2 )
            continue;

        if ( !isdefined( var_0 ) || isdefined( var_0 ) && var_0 == 0 )
            var_8 = _func_07F( var_7 geteye(), level.player geteye(), 0, var_7, level.player, 0 );

        var_9 = distancesquared( var_7.origin, level.player.origin );

        if ( var_8 && _id_490F( var_7 ) && var_9 < var_1 * var_1 )
        {
            if ( !isdefined( var_7._id_951A ) )
                var_7._id_951A = 0;

            if ( var_7._id_951A < 3 )
            {
                if ( var_9 < var_5 )
                {
                    var_5 = var_9;
                    var_4 = var_7;
                }

                var_3[var_3.size] = var_7;
            }
        }
    }

    return [ var_3, var_4 ];
}

_id_490F( var_0 )
{
    if ( !isdefined( var_0 ) || !isalive( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_0088 ) )
        return 1;

    var_1 = var_0 _meth_8193();

    if ( isdefined( var_1 ) )
    {
        var_2 = var_1 _meth_8101( 0 );

        if ( isdefined( var_2 ) )
            return 1;
    }

    return 0;
}

_id_423A( var_0, var_1 )
{
    var_2 = _func_0CB( var_0 );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( isdefined( var_5._id_55A2 ) && var_5._id_55A2 )
            continue;

        if ( isdefined( var_5._id_0088 ) && isdefined( var_5 ) && isalive( var_5 ) && var_5 != self && distancesquared( self.origin, var_5.origin ) < 1000000 )
        {
            if ( !isdefined( var_5._id_951A ) )
                var_5._id_951A = 0;

            if ( var_5._id_951A < 3 )
            {
                if ( isdefined( var_1 ) )
                {
                    foreach ( var_7 in var_1 )
                    {
                        if ( var_5 == var_7 )
                            break;
                    }
                }

                var_3[var_3.size] = var_5;
            }
        }
    }

    return var_3;
}

_id_4093()
{
    var_0 = _func_0CB( "allies" );
    var_1 = [];
    var_2 = getdvarint( "surrender_radius", 1000 );

    foreach ( var_4 in var_0 )
    {
        if ( isdefined( var_4 ) && isalive( var_4 ) && distancesquared( var_4.origin, level.player.origin ) < var_2 * var_2 )
            var_1[var_1.size] = var_4;
    }

    return var_1;
}

_id_437E( var_0 )
{
    if ( isdefined( var_0.team ) )
        return var_0.team;

    if ( isdefined( var_0._id_82B2 ) )
        return var_0._id_82B2;

    return "";
}

_id_21BF()
{
    level.player endon( "death" );
    var_0 = [];

    while ( var_0.size == 0 )
    {
        [var_0, var_2] = _id_416C( 1 );
        wait 1;
    }

    for (;;)
    {
        var_3 = 0;
        var_4 = [];

        if ( level._id_951E > 0 )
        {
            [var_0, var_2] = _id_416C( 1 );
            var_6 = 0;

            if ( var_0.size <= level._id_951E )
            {
                foreach ( var_8 in var_0 )
                {
                    if ( var_6 > level._id_951E )
                        break;

                    if ( var_8._id_951A == 0 )
                    {
                        if ( var_8 _id_2182() )
                        {
                            var_8 thread _id_9511();
                            var_6++;
                        }
                    }
                }
            }
        }
        else if ( level._id_951F != 0 )
        {
            [var_0, var_2] = _id_416C();
            var_11 = _id_4093();

            if ( var_11.size == 0 && var_0.size != 0 )
            {
                if ( isdefined( var_2 ) )
                {
                    var_12 = var_2 _id_423A( "axis", var_0 );
                    var_13 = common_scripts\utility::_id_0F8C( var_0, var_12 );

                    if ( var_13.size <= getdvarint( "surrender_max_if_only_player", 1 ) )
                    {
                        foreach ( var_8 in var_13 )
                        {
                            if ( var_8._id_951A == 0 )
                            {
                                if ( var_8 _id_2182() )
                                    var_8 thread _id_9511();
                            }
                        }
                    }
                }
            }
            else if ( var_0.size >= 1 )
            {
                if ( var_11.size > var_0.size )
                {
                    if ( isdefined( var_2 ) )
                    {
                        var_12 = var_2 _id_423A( "axis", var_0 );
                        var_13 = common_scripts\utility::_id_0F8C( var_0, var_12 );

                        if ( var_13.size < var_11.size && var_13.size <= getdvarint( "surrender_max_if_allies_near", 3 ) )
                        {
                            foreach ( var_8 in var_13 )
                            {
                                if ( var_8._id_951A == 0 )
                                {
                                    if ( var_8 _id_2182() )
                                        var_8 thread _id_9511();
                                }
                            }
                        }
                    }
                }
                else if ( 0 )
                {
                    foreach ( var_8 in var_0 )
                    {
                        if ( var_8._id_951A == 2 )
                            var_8 notify( "stop_surrendering" );
                    }
                }
            }
        }

        wait 1;
    }
}

_id_2182()
{
    if ( ( !isdefined( self._id_2EEA ) || self._id_2EEA == 0 ) && ( !isdefined( self._id_66B2 ) || isdefined( self._id_66B2 ) && gettime() >= self._id_66B2 ) )
    {
        _id_7D42();
        return 1;
    }

    return 0;
}

_id_7D42()
{
    self._id_66B2 = gettime() + getdvarfloat( "surrender_time_repeat_surrender", 14.0 ) * 1000;
}

_id_A8E1()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_fired", var_0 );

        if ( !isdefined( var_0 ) || !_id_0321::_id_5795( var_0 ) )
            continue;

        level._id_9514 = gettime();
    }
}

_id_71B1( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait( var_1 );

    var_2 = ( !isdefined( self._id_2A3F ) || !_id_02A8::_id_95FE( self ) ) && ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 );

    if ( isdefined( self ) && isalive( self ) && var_2 )
    {
        self notify( "surrender_vo_started" );
        _id_02A8::_id_859E( self );
        thread _id_A898( var_0 );
        thread _id_0321::_id_2EC5( var_0 );
        _id_02A8::_id_23CE( self, var_0 );
        self notify( "surrender_vo_done" );
        self _meth_813D( %scripted_talking, 0 );
        self _meth_813D( %scripted_talking_no_sgx, 0 );
    }
    else
        var_3 = 0;
}

_id_A898( var_0 )
{
    self endon( "death" );
    self endon( "surrender_vo_done" );
    common_scripts\utility::_id_A70C( level, "dialogue started", self, "surrender_vo_started" );
    self _meth_8613( var_0 );
}

_id_7181()
{
    if ( isdefined( self ) && isalive( self ) )
        _id_0380::_id_288B( "gbl_dan_sur_start", undefined, self );
}

_id_9519()
{
    var_0 = [ level._id_6FDC, level._id_9EA4, level._id_ACD0, level._id_0B48, level._id_93A3 ];
    var_0 = common_scripts\utility::_id_0FA0( var_0 );
    var_0 = common_scripts\utility::array_randomize( var_0 );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( var_1 > 1 )
            break;

        if ( isdefined( level._id_6FDC ) && level._id_6FDC == var_0[var_1] )
        {
            level._id_6FDC thread _id_71B1( "gbl_psn_sur_start", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_9EA4 ) && level._id_9EA4 == var_0[var_1] )
        {
            level._id_9EA4 thread _id_71B1( "gbl_tlr_sur_start", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_ACD0 ) && level._id_ACD0 == var_0[var_1] )
        {
            level._id_ACD0 thread _id_71B1( "gbl_zsn_sur_start", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_0B48 ) && level._id_0B48 == var_0[var_1] )
        {
            level._id_0B48 thread _id_71B1( "gbl_alo_sur_start", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_93A3 ) && level._id_93A3 == var_0[var_1] )
            level._id_93A3 thread _id_71B1( "gbl_sls_sur_start", _func_0A5( 0.2, 0.6 ) );
    }
}

_id_0FC9()
{
    var_0 = [ level._id_6FDC, level._id_9EA4, level._id_ACD0, level._id_0B48, level._id_93A3 ];
    var_0 = common_scripts\utility::_id_0FA0( var_0 );
    var_0 = common_scripts\utility::array_randomize( var_0 );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( var_1 > 1 )
            break;

        if ( isdefined( level._id_6FDC ) && level._id_6FDC == var_0[var_1] )
        {
            level._id_6FDC thread _id_71B1( "gbl_psn_sur_success", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_9EA4 ) && level._id_9EA4 == var_0[var_1] )
        {
            level._id_9EA4 thread _id_71B1( "gbl_tlr_sur_success", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_ACD0 ) && level._id_ACD0 == var_0[var_1] )
        {
            level._id_ACD0 thread _id_71B1( "gbl_zsn_sur_success", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_0B48 ) && level._id_0B48 == var_0[var_1] )
        {
            level._id_0B48 thread _id_71B1( "gbl_alo_sur_success", _func_0A5( 0.2, 0.6 ) );
            continue;
        }

        if ( isdefined( level._id_93A3 ) && level._id_93A3 == var_0[var_1] )
            level._id_93A3 thread _id_71B1( "gbl_sls_sur_success", _func_0A5( 0.2, 0.6 ) );
    }
}

_id_9511()
{
    self endon( "death" );
    wait( _func_0A5( 0.1, 1.0 ) );

    if ( isdefined( self._id_55A2 ) && self._id_55A2 )
        return;

    self notify( "surrendered" );
    self._id_480B = self._id_00AE;

    if ( !0 )
        self._id_2EEA = 1;

    self _meth_8195( ::_id_41DE, ::_id_41DF, "surrender" );
    self waittill( "done_getting_into_cover" );
    self._id_951A = 1;
    _id_8757();
    level._id_215B = 0;
    level._id_9514 = 0;
    level._id_2160 = 0;
    level._id_2165 = 0;

    if ( !isalive( self ) || _id_0321::_id_3201() )
        return;

    _id_0321::_id_0AAA();
    self._id_0EC4 = "surrender_guy";
    var_0 = vectornormalize( level.player.origin - self.origin );
    var_1 = vectornormalize( _func_234( var_0, self.angles ) );
    var_2 = _func_1E3( var_1[1], var_1[0] );
    var_3 = _func_110( self.angles, ( 0.0, var_2, 0.0 ) );
    self _meth_81C1( self.origin, var_3, 1000 );
    self._id_830E = spawn( "script_origin", self.origin );
    self._id_830E.angles = self.angles;
    self _meth_8055( self._id_830E );
    _id_0290::_id_0AD2( 1 );
    thread _id_A8B9();

    if ( _func_0A5( 0.0, 1.0 ) <= getdvarfloat( "surrender_audio_chance", 0.5 ) )
    {
        var_4 = undefined;

        if ( level._id_3755 == 0 )
            var_4 = common_scripts\utility::random( level._id_3757 );
        else if ( level._id_3755 == 1 )
            var_4 = common_scripts\utility::random( level._id_3758 );
        else if ( level._id_3755 == 2 )
            var_4 = common_scripts\utility::random( level._id_3759 );
        else if ( level._id_3755 == 3 )
            var_4 = common_scripts\utility::random( level._id_375A );

        if ( !isdefined( var_4 ) )
            var_4 = common_scripts\utility::random( level._id_3757 );

        level._id_3755++;

        if ( level._id_3755 >= level._id_3756 )
            level._id_3755 = 0;

        thread _id_71B1( var_4 );
    }

    var_5 = _id_42DC( "surrender_start", "surrender_start_v2", "surrender_start_v3" );
    _id_0E6F( var_5, self._id_830E );
    self._id_951A = 2;
    self notify( "surrender_start" );
    thread _id_713D();
}

_id_41DE()
{
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 1 );
}

_id_41DF()
{
    self notify( "done_getting_into_cover" );
}

_id_5C96()
{
    var_0 = self._id_830E.origin;
    var_1 = anglestoforward( self._id_010D.angles );
    var_1 = var_1 * -1;
    var_2 = self._id_830E.origin + var_1 * 30;
    var_2 = common_scripts\utility::_id_348B( var_2 + ( 0, 0, 60 ) );
    var_3 = 0;
    var_4 = 1.0;

    while ( var_3 < var_4 )
    {
        var_5 = _func_10A( var_0, var_2, var_3 / var_4 );
        self._id_830E.origin = var_5;
        var_3 = var_3 + 0.05;
        waitframe();
    }
}

_id_713D()
{
    self endon( "death" );
    self endon( "stop_surrendering" );
    self._id_830E.origin = self.origin;
    self._id_830E.angles = self.angles;
    thread _id_A8AD();
    thread _id_A895();
    self._id_830E notify( "stop_loop" );
    var_0 = _id_42DB( "surrender_idle_generic", "surrender_idle_nervous", "surrender_idle_beg", "surrender_idle_crying", "surrender_idle_nervous" );
    thread _id_0E75( var_0, self._id_830E, [ "arrested", "stop_surrendering", "stop_scripted_anim" ] );
    thread _id_A88E();
    thread _id_A8A5();

    if ( 0 )
        thread _id_A8A7();
}

_id_A895()
{
    self endon( "arrested" );
    self endon( "stop_surrendering" );
    self waittill( "damage", var_0 );
    level._id_2160 = 1;
}

_id_0E70( var_0, var_1, var_2 )
{
    self endon( "stop_surrendering" );
    var_0 endon( "stop_surrendering" );
    thread _id_0E6F( var_1, var_2, 0, "chosen_victim_death_anim_finished" );
    [var_4, var_5] = common_scripts\utility::_id_A70E( self, "chosen_victim_death_anim_finished", var_0, "death" );

    if ( isdefined( var_4 ) && var_4 == "death" && !isdefined( self._id_950A ) )
    {
        self._id_950A = undefined;
        self._id_951A = 4;
        thread _id_30DB();
    }
    else
    {
        self _meth_813C();
        self _meth_805A();
    }
}

_id_A8A5()
{
    level.player endon( "death" );
    self endon( "death" );
    self endon( "stop_surrendering" );

    if ( !level._id_215B && 1 )
    {
        var_0 = 12;
        var_1 = _id_02DC::_id_422A();
        thread _id_02DD::_id_0942( var_1, self, "ads", "j_spine4", 0, 512, 600, 1.5, var_0, 1, 0.9, 1.0, 0 );
        thread _id_A8AF();
    }

    var_2 = 0.0;
    var_3 = gettime();
    var_4 = gettime();
    var_5 = 0;
    var_6 = 12000;
    var_7 = 0;
    var_8 = 0;
    var_9 = 1500.0;

    while ( !level._id_2165 && !level._id_2160 && !level._id_215B && ( var_5 < var_6 || !1 ) )
    {
        var_4 = var_3;
        var_3 = gettime();
        var_10 = var_3 - var_4;
        level._id_0FC5 = 0;
        var_11 = 0;

        if ( self._id_951A == 2 )
        {
            var_12 = vectornormalize( self gettagorigin( "j_spine4" ) - level.player geteye() );
            var_13 = _func_0AA( clamp( vectordot( var_12, anglestoforward( level.player _meth_8566() ) ), -1.0, 1.0 ) );
            var_14 = 0;

            if ( 1 )
            {
                if ( isdefined( level.player._id_9513 ) && gettime() <= level.player._id_9513 + 100 && isdefined( level.player._id_9512 ) && _func_0E1( level.player._id_9512.origin, self.origin ) < 9000000 )
                {
                    var_14 = 1;
                    level._id_950E = 1;
                }
                else
                {
                    var_14 = 0;
                    level._id_950E = 0;
                }
            }

            if ( var_13 < 20.0 && distancesquared( self.origin, level.player.origin ) <= 262144 && self _meth_81B9( level.player ) )
            {
                var_15 = level.player _meth_8343() && level.player _meth_8345() >= 1.0;
                var_16 = gettime() - level._id_9514 <= 100;
                var_17 = var_15 || var_16;

                if ( var_17 )
                {
                    var_14 = 1;

                    if ( var_16 )
                        level.player._id_72F9 = 1;

                    if ( 1 )
                    {
                        level.player._id_9513 = gettime();
                        level.player._id_9512 = self;
                    }
                }
            }

            if ( var_14 )
            {
                var_11 = 1;
                var_18 = 0;

                if ( !var_8 && 1 )
                {
                    var_8 = 1;
                    var_19 = self == level.player._id_9512;
                    _id_02DD::_id_364A( var_19 );
                }

                if ( 1 )
                {
                    if ( !level._id_950E && gettime() - level._id_950D > _func_0A5( 1500, 3000 ) )
                    {
                        level._id_950E = 1;
                        level._id_950D = gettime();
                        level.player thread _id_7181();
                        thread _id_9519();
                    }

                    var_2 = var_2 + var_10;

                    if ( 0 )
                    {
                        if ( 0 || var_2 >= var_9 )
                            var_18 = 1;
                    }
                    else if ( var_2 >= var_9 || level.player._id_72F9 )
                        var_18 = 1;
                }
                else
                    var_18 = level.player _meth_8341();

                if ( var_18 )
                {
                    var_7 = 1;
                    break;
                }
            }
            else
            {
                var_2 = 0.0;
                level._id_950E = 0;

                if ( var_8 && 1 )
                {
                    var_8 = 0;
                    _id_02DD::_id_2F62( var_6 - var_5 );
                }
            }

            var_5 = var_5 + var_10;
        }

        waitframe();
    }

    if ( !level._id_2165 && !level._id_2160 && ( var_7 || level._id_215B ) )
        _id_52DC( 1 );
    else
        _id_99E7();
}

_id_A88E()
{
    self endon( "death" );
    self endon( "arrested" );
    self endon( "stop_surrendering" );
    wait( _func_0A5( getdvarfloat( "surrender_time_twitch_check_min", 3.0 ), getdvarfloat( "surrender_time_twitch_check_max", 6.0 ) ) );

    if ( self._id_951A != 4 && _func_0A5( 0.0, 1.0 ) <= getdvarfloat( "surrender_twitch_chance", 0.25 ) )
    {
        self notify( "stop_scripted_anim" );
        self._id_830E notify( "stop_loop" );
        _id_0E6F( "surrender_pullout_photo", self._id_830E );
        var_0 = _id_42DB( "surrender_idle_beg", "surrender_idle_crying" );
        thread _id_0E75( var_0, self._id_830E, [ "arrested", "stop_surrendering", "stop_scripted_anim" ] );
    }
}

_id_99E7()
{
    self endon( "death" );
    level._id_2165 = 1;
    wait( _func_0A5( 0, 1.5 ) );
    self notify( "stop_surrender_morale_death_watcher" );

    if ( self._id_951A != 4 )
    {
        _id_7D3E();
        _id_7D42();
        var_0 = _func_0A5( 0.0, 1.0 );

        if ( getdvarint( "surrender_force_suicide", 0 ) == 1 )
            var_0 = 1.0;

        if ( var_0 <= 0.9 )
        {
            self._id_951A = 4;
            thread _id_30DB();
        }
        else
        {
            var_1 = _func_0CB( "axis" );
            var_2 = undefined;
            var_3 = 100000000000000.0;

            if ( isdefined( self._id_951A ) && self._id_951A == 2 )
            {
                foreach ( var_5 in var_1 )
                {
                    var_6 = vectornormalize( _func_234( vectornormalize( var_5.origin - self.origin ), vectortoangles( anglestoforward( self.angles ) ) ) );
                    var_7 = _func_07F( self geteye(), var_5 geteye(), 0, self, var_5, 0, undefined );
                    var_8 = distancesquared( self.origin, var_5.origin );

                    if ( var_5 != self && ( var_8 <= 360000.0 && var_8 >= 3600.0 ) && var_7 && var_8 < var_3 && var_5._id_951A == 2 && ( !isdefined( var_5._id_950C ) || !var_5._id_950C ) )
                    {
                        var_3 = var_8;
                        var_2 = var_5;
                    }
                }
            }

            if ( isdefined( var_2 ) )
            {
                _id_02DD::_id_7C9F( 0 );
                self notify( "stop_scripted_anim" );
                var_2 notify( "stop_scripted_anim" );
                self._id_951A = 4;
                var_2._id_951A = 4;
                var_10 = vectornormalize( var_2._id_830E.origin - self._id_830E.origin );
                var_11 = vectornormalize( _func_234( var_10, self._id_830E.angles ) );
                var_12 = _func_1E3( var_11[1], var_11[0] );
                var_13 = _func_110( self._id_830E.angles, ( 0.0, var_12, 0.0 ) );
                var_14 = vectornormalize( self._id_830E.origin - var_2._id_830E.origin );
                var_15 = vectornormalize( _func_234( var_14, var_2._id_830E.angles ) );
                var_16 = _func_1E3( var_15[1], var_15[0] );
                var_17 = _func_110( var_2._id_830E.angles, ( 0.0, var_16, 0.0 ) );

                if ( var_12 < 0.0 )
                    var_17 = _func_110( var_17, ( 0, -90, 0 ) );
                else
                    var_17 = _func_110( var_17, ( 0, 90, 0 ) );

                var_2._id_830E _meth_82B8( var_17, 0.5 );
                var_18 = undefined;

                if ( isdefined( self._id_8C3C ) )
                    thread _id_1134( 0.3, "right" );
                else
                {
                    var_18 = spawn( "script_model", self gettagorigin( "TAG_INHAND" ) );
                    var_18 _meth_805C();
                    var_18 setmodel( "npc_usa_m1911_base" );
                    var_18 _meth_8055( self, "TAG_INHAND", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                    var_18 _meth_805B();
                }

                var_2._id_9516 = self;
                _id_9E95( var_2._id_77AD );
                _id_9E95( self._id_77AD );

                if ( var_12 < 0.0 )
                {
                    var_13 = _func_110( var_13, ( 0, 90, 0 ) );
                    self._id_830E _meth_82B8( var_13, 0.75 );
                    thread _id_0E6F( "surrender_execute_killer_right", self._id_830E );
                    var_2 thread _id_0E70( self, "surrender_execute_victim_right", var_2._id_830E );
                    var_2 common_scripts\utility::_id_A71A( _func_065( level._id_80C5["surrender_guy"]["surrender_execute_victim_right"] ) );
                }
                else
                {
                    var_13 = _func_110( var_13, ( 0, -90, 0 ) );
                    self._id_830E _meth_82B8( var_13, 0.75 );
                    thread _id_0E6F( "surrender_execute_killer_left", self._id_830E );
                    var_2 thread _id_0E70( self, "surrender_execute_victim_left", var_2._id_830E );
                    var_2 common_scripts\utility::_id_A71A( _func_065( level._id_80C5["surrender_guy"]["surrender_execute_victim_left"] ) );
                }

                if ( isdefined( var_18 ) )
                {
                    var_18 _meth_8057();
                    var_18 delete();
                }

                if ( isalive( self ) && !isalive( var_2 ) )
                {
                    thread _id_30DB( 1 );
                    return;
                }

                self _meth_813C();
                self _meth_805A();
                return;
            }
            else
                thread _id_30DB();
        }
    }
}

_id_5534()
{
    return isdefined( self._id_951A ) && self._id_951A == 3;
}

_id_5620()
{
    return _id_5534();
}

_id_30DB( var_0 )
{
    _id_9E95( self._id_77AD );
    var_1 = animscripts\shg_asm\blackboard::_id_1772( "force_use_sidearm" );
    animscripts\shg_asm\blackboard::_id_177C( "force_use_sidearm", 1 );
    thread _id_1134( 0.3, "right" );
    self._id_2531 = self._id_0057;
    self._id_0057 = "no_cover";
    self._id_00AE = 0;
    _id_0321::_id_0B20();
    self _meth_8161( level.player );

    if ( !isdefined( var_0 ) || !var_0 )
        _id_0E6F( "surrender_pistol_pullout", self._id_830E );

    if ( animscripts\shg_asm\asm_interface::_id_104B() != "exposed" )
        animscripts\shg_asm\asm_interface::_id_1043( "exposed" );

    self._id_00AE = 0;
    self _meth_81A2( self.origin );
    self notify( "stop_surrendering" );
    thread _id_6FF6( var_1 );
}

_id_1134( var_0, var_1 )
{
    self endon( "death" );
    wait( var_0 );
    animscripts\shg_asm\blackboard::_id_177C( "did_drop_gun", 0 );

    if ( !animscripts\shared::_id_A25E() && isdefined( self._id_8C3C ) )
        animscripts\shared::_id_7008( self._id_8C3C, var_1 );
}

_id_6FF6( var_0 )
{
    self endon( "death" );
    wait( _func_0A5( 1.5, 6.0 ) );
    self._id_00AE = self._id_480B;
    self._id_0057 = self._id_2531;
    animscripts\shg_asm\blackboard::_id_177C( "force_use_sidearm", var_0 );
}

_id_2181()
{
    if ( !isdefined( self._id_951B ) )
    {
        _id_7D47();
        return 0;
    }
    else if ( isdefined( self._id_951B ) && gettime() >= self._id_951B )
    {
        _id_7D47();
        return 1;
    }

    return 0;
}

_id_7D47()
{
    var_0 = _func_0A5( getdvarfloat( "surrender_time_twitch_check_min", 3.0 ), getdvarfloat( "surrender_time_twitch_check_max", 3.0 ) );
    self._id_951B = gettime() + var_0 * 1000;
}

_id_2180()
{
    if ( !isdefined( self._id_7AA8 ) )
    {
        _id_7D3E();
        return 0;
    }
    else if ( isdefined( self._id_7AA8 ) && gettime() >= self._id_7AA8 )
    {
        _id_7D3E();
        return 1;
    }

    return 0;
}

_id_7D3E()
{
    var_0 = _func_0A5( getdvarfloat( "surrender_time_reaction_check_min", 5.0 ), getdvarfloat( "surrender_time_reaction_check_max", 8.0 ) );
    self._id_7AA8 = gettime() + var_0 * 1000;
}

_id_52DC( var_0 )
{
    level._id_215B = 1;
    _id_9E95( self._id_77AD );
    thread _id_02DD::_id_7C9F( var_0 );

    if ( var_0 && _func_0AE( gettime() - level.player._id_5B35 ) > 50 )
    {
        level.player._id_5B35 = gettime();
        level.player _id_02DC::_id_7B9C( level._id_951D );
        _id_031D::_id_7430( "HEROIC_SURRENDER_PERFORMED" );
        thread _id_0FC9();
    }

    thread _id_0FC8( var_0 );
}

_id_0FC8( var_0 )
{
    self endon( "death" );
    self._id_951A = 3;
    self notify( "arrested", var_0 );
    level._id_0FC5 = 0;
    self.team = "neutral";
    _id_7C6D();
    var_1 = _func_0A5( 0.05, 1.0 );
    wait( var_1 );
    var_2 = _id_42DA( "arrest_start", "arrest_start_v2", "arrest_start_v3" );
    self._id_830E notify( "stop_loop" );
    _id_0E6F( var_2, self._id_830E );
    _id_0E75( "arrest_idle", self._id_830E );
}

_id_0E6F( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );

    if ( isdefined( var_3 ) )
        self endon( var_3 );

    self notify( "kill_existing_anim_single_looping" );
    var_1 _id_0293::_id_0E79( self, var_0 );
}

_id_0E75( var_0, var_1, var_2 )
{
    self endon( "death" );

    if ( isdefined( var_2 ) )
    {
        foreach ( var_4 in var_2 )
            self endon( var_4 );
    }

    self notify( "kill_existing_anim_single_looping" );
    self endon( "kill_existing_anim_single_looping" );
    var_1 _id_0293::_id_0E1F( [ self ], var_0, "stop_loop" );
}

_id_7C6D()
{
    if ( isdefined( self._id_80FC ) && isdefined( level._id_0596[self._id_80FC]._id_0A62 ) )
    {
        var_0 = common_scripts\utility::_id_0F93( level._id_0596[self._id_80FC]._id_0A62, self );
        level._id_0596[self._id_80FC]._id_0A62 = var_0;
        waitframe();
    }
}

_id_A8A7()
{
    self endon( "death" );
    self endon( "stop_surrendering" );
    level.player endon( "death" );
    var_0 = getdvarint( "surrender_radius", 1000 );

    if ( level._id_951E > 0 )
        var_0 = getdvarint( "surrender_force_radius", 3000 );

    for (;;)
    {
        if ( distancesquared( level.player.origin, self.origin ) > var_0 * var_0 )
        {
            self notify( "stop_surrendering" );
            break;
        }
        else if ( distancesquared( level.player.origin, self.origin ) <= 1156.0 )
        {
            var_1 = vectornormalize( self._id_830E.origin - level.player.origin );
            var_1 = vectornormalize( ( var_1[0], var_1[1], 0.0 ) );
            var_2 = self._id_830E.origin + var_1 * 2.0;
            var_3 = var_2 + ( 0, 0, 60 );
            var_4 = var_2 - ( 0, 0, 200 );
            var_5 = _func_080( var_3, var_4, self );
            self._id_830E.origin = ( var_2[0], var_2[1], var_5[2] );
        }

        waitframe();
    }
}

_id_A8AF()
{
    self endon( "stop_surrendering" );
    level.player endon( "death" );
    level waittill( "mission failed" );

    if ( isdefined( self._id_951C ) )
        _func_327( &"result_qte_button", 2, self._id_951C, 0 );

    if ( 1 )
        _id_02DD::_id_7C9F( 0 );
}

_id_A8AD()
{
    self endon( "death" );
    level.player endon( "death" );
    self waittill( "stop_surrendering" );

    if ( isdefined( self._id_951C ) )
        _func_327( &"result_qte_button", 2, self._id_951C, 0 );

    self _meth_8057();
    _id_7DDA();
    self._id_951A = 0;
    self._id_7AA8 = undefined;
    _id_0290::_id_0AD2( 0 );
    self _meth_813C();
    _id_0321::_id_0B20();

    if ( 1 )
        _id_02DD::_id_7C9F( 0 );

    if ( isalive( self ) )
        animscripts\shared::_id_7008( self._id_8C3C, "right", 1 );
}

_id_A8B9()
{
    self endon( "death" );
    self endon( "stop_surrendering" );

    while ( self.health > 1 )
        waitframe();

    self _meth_813C();
}

_id_4CF2()
{
    if ( isdefined( level._id_0FC6 ) && level._id_0FC6 == 0 )
        return 1;
    else
        return 0;
}

_id_0FC7()
{
    level.player endon( "death" );

    if ( isdefined( level._id_0FC6 ) )
        return;

    level._id_0FC6 = undefined;

    for (;;)
    {
        if ( isdefined( level._id_0FC5 ) )
        {
            if ( level._id_0FC5 && ( !isdefined( level._id_0FC6 ) || level._id_0FC5 != level._id_0FC6 ) )
            {
                level._id_0FC6 = 1;
                thread _id_0321::_id_2FF7( "PLAYER_VEHICLES_TURRETS_ARREST" );
            }
            else if ( !level._id_0FC5 && isdefined( level._id_0FC6 ) && level._id_0FC6 )
                level._id_0FC6 = 0;
        }

        waitframe();
    }
}

_id_8757()
{
    if ( _id_0290::_id_4347() == "crouch" )
        self _meth_813E( %s2_fran_exposed_crouch_to_exposed_b );
    else if ( _id_0290::_id_4347() == "prone" )
        self _meth_813E( %s2_fran_prone_to_exposed_a );

    self._id_9505 = self _meth_81C9( "crouch" );
    self._id_9506 = self _meth_81C9( "prone" );
    self._id_9507 = self _meth_81C9( "stand" );
    self _meth_81C6( "stand" );
    self._id_9515 = self.health;
    self.health = 2;
}

_id_7DDA()
{
    var_0 = [];

    if ( isdefined( self._id_9507 ) && self._id_9507 == 1 )
        var_0[var_0.size] = "stand";

    if ( isdefined( self._id_9505 ) && self._id_9505 == 1 )
        var_0[var_0.size] = "crouch";

    if ( isdefined( self._id_9506 ) && self._id_9506 == 1 )
        var_0[var_0.size] = "prone";

    if ( var_0.size == 1 )
        self _meth_81C6( var_0[0] );

    if ( var_0.size == 2 )
        self _meth_81C6( var_0[0], var_0[1] );

    if ( var_0.size == 3 )
        self _meth_81C6( var_0[0], var_0[1], var_0[2] );

    if ( isdefined( self._id_9515 ) )
        self.health = self._id_9515;
    else
        self.health = 100;
}

_id_42DB( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    return _id_42D9( "idle", var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_42DC( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    return _id_42D9( "start", var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_42DA( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    return _id_42D9( "arrest_start", var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_42D9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = 0;
    var_8[0] = var_1;
    var_8[1] = var_2;
    var_8[2] = var_3;
    var_8[3] = var_4;
    var_8[4] = var_5;
    var_8[5] = var_6;
    var_9 = var_8;

    foreach ( var_11 in level._id_950F[var_0] )
        var_8 = common_scripts\utility::_id_0F93( var_8, var_11 );

    if ( var_8.size == 0 )
    {
        var_8 = var_9;
        level._id_950F[var_0] = [];
    }

    var_7 = var_8.size;
    var_13 = randomint( var_7 );
    var_14 = var_8[var_13];
    level._id_950F[var_0][var_14] = var_14;
    return var_14;
}
