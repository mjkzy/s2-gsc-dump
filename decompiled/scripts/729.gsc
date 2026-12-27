// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("player");

_id_7BCA( var_0 )
{
    level._id_80C5["player_world_arms"]["roof_kill"] = %mil_humvee_vrap_turret_kill_vm;
}

_id_8FE6()
{
    if ( isdefined( level._id_7318 ) )
        return [[ level._id_7318 ]]();
    else
        return level.player _id_0321::_id_8F82( "player_world_arms", ( 0, 0, 0 ), ( 0, 0, 0 ) );
}

#using_animtree("generic_human");

_id_7B98( var_0 )
{
    var_1 = "ai";

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    level._id_80C8[var_1 + "_guy"] = #animtree;
    level._id_80C5[var_1 + "_guy"]["roof_kill"] = %mil_humvee_vrap_turret_kill_npc;
    level._id_80CB[var_1 + "_guy"]["roof_kill"] = 0.0;
}

#using_animtree("vehicles");

_id_7BDA( var_0 )
{
    var_1 = "vehicle";

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    level._id_80C8[var_1 + "_vehicle"] = #animtree;
}

_id_7BD8( var_0 )
{
    if ( isdefined( var_0 ) )
        var_1 = var_0;

    level._id_80C8["turret"] = #animtree;
}

_id_7387( var_0 )
{
    var_0._id_6289 = var_0.model;
    var_0._id_3486 = var_0 _meth_85E7();
    self endon( "death" );

    if ( _id_564E( var_0 ) )
    {
        if ( !_id_1F1C( self, var_0 ) )
        {
            var_0 _meth_80B3();
            return;
        }
    }
    else
    {
        while ( getdvarint( "turret_interact_new", 0 ) <= 0 )
            waitframe();

        level notify( "defense_turret_shutdown" );
    }

    waittillframeend;
    var_1 = var_0 common_scripts\utility::_id_8FFC();
    var_1.origin = var_0.origin + 5 * anglestoup( var_0.angles );
    var_1.angles = var_0.angles;
    var_1 _meth_8055( var_0 );
    thread _id_A0D4( var_0 );
    thread _id_A0D5( var_0 );

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            return;

        var_2 = _id_41B8( var_0 );

        if ( isdefined( var_2 ) )
        {
            if ( _func_100( "allies", var_2.team ) )
            {
                var_1 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_GUNNER_TAKEDOWN" );
                _id_6337( var_0, var_2, var_1 );
            }
            else
            {
                var_1 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_FRIENDLY_GETOUT" );
                _id_6334( var_0, var_2, var_1 );
            }

            var_1 _meth_80B3();
        }
        else
        {
            var_3 = _id_6356( var_0 );

            if ( isdefined( var_3 ) && var_3 )
                return;
        }

        waitframe();
    }
}

_id_1F1C( var_0, var_1 )
{
    if ( isdefined( var_1._id_7594 ) )
    {
        var_2 = var_0 _id_0331::_id_42AB( var_1._id_7594 );

        if ( isdefined( var_2 ) )
            return 1;
    }

    return 0;
}

_id_A0D5( var_0 )
{
    self endon( "death" );
    var_1 = 0;
    var_2 = 0;
    waittillframeend;
    waittillframeend;

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            return;

        var_1 = 0;
        var_3 = _id_41B8( var_0 );

        if ( isdefined( var_3 ) )
            var_1 = 1;

        if ( var_1 != var_2 )
        {
            if ( var_1 )
                var_0 notify( "turret_use_start" );
            else if ( !isdefined( level.player._id_9F2D ) || !level.player._id_9F2D )
                var_0 notify( "turret_use_stop" );
        }

        var_2 = var_1;
        waitframe();
    }
}

_id_41B8( var_0 )
{
    var_1 = var_0._id_6DB3;

    if ( !isdefined( var_0 ) )
        return undefined;

    var_2 = var_0 _meth_80E2();

    if ( isdefined( var_2 ) )
    {
        if ( _func_0C1( var_2 ) )
            return var_2;
    }
    else
    {

    }

    return undefined;
}

_id_6334( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "turret_use_stop" );
    var_2 waittill( "trigger", var_3 );
    var_1 _meth_818A();
    wait 0.5;
}

_id_6337( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "turret_use_stop" );
    var_2 waittill( "trigger", var_3 );
    level.player _meth_84A7( "pull_enemy", "+melee" );
    level.player _meth_84A7( "pull_enemy", "+melee_zoom" );
    level.player _meth_84A7( "pull_enemy", "+melee_breath" );
    _id_7304( var_0, var_1 );
}

_id_7304( var_0, var_1 )
{
    if ( !isalive( var_1 ) )
        return;

    level.player _meth_812A( 0 );
    level._id_4D00 = 0;

    if ( isdefined( var_1 ) )
    {
        level.player._id_9F2D = 1;

        while ( level.player _id_032E::_id_55B4() )
            waitframe();

        self notify( "player_roof_kill" );
        var_2 = common_scripts\utility::_id_8FFC();
        var_2 _meth_808C();
        var_2.origin = var_0.origin + anglestoforward( ( 0, var_0.angles[1], 0 ) ) * 9999999;
        var_0 _meth_806C( "manual" );
        var_0 _meth_80FE();
        var_0 _meth_80D6();
        var_0 _meth_80FD( var_2 );
        var_0._id_0EC4 = self.classname;
        var_3 = level.player _meth_8178();

        if ( var_3 != "stand" )
        {
            level.player _meth_8179( "stand" );

            if ( var_3 == "prone" )
                wait 0.5;
            else if ( var_3 == "crouch" )
                wait 0.25;
        }

        var_4 = 0;
        var_5 = undefined;

        if ( isdefined( self._id_37B7 ) )
        {
            var_4 = 1;
            self._id_37B7 waittillmatch( "single anim", "end" );
            var_5 = self._id_37B7;
        }

        var_6 = 1;

        if ( level.player _meth_8563() )
            var_6 = 0;
        else
            level.player _meth_80E6();

        level.player _id_02FA::_id_898C();

        if ( !isdefined( var_5 ) )
        {
            var_5 = level.player _id_8FE6();
            var_5 _meth_805C();
            var_5.origin = level.player.origin;
            var_5.angles = level.player.angles;
            var_5 _meth_808C();
            var_5 _meth_8055( var_0 );
        }

        _id_0293::_id_09D3( var_5._id_0EC4, "dof_on", "turret_grapple_dof_on", "roof_kill" );
        _id_0293::_id_09D3( var_5._id_0EC4, "dof_off", "turret_grapple_dof_off", "roof_kill" );
        var_7 = undefined;

        if ( isdefined( var_1._id_814E ) )
        {
            var_7 = var_1._id_814E;
            var_1._id_814E = undefined;
        }

        var_1 notify( "roof_kill" );

        if ( !_func_0C1( var_1 ) )
        {
            var_1.angles = var_5.angles;
            var_1 = _id_0321::_id_9532( var_1 );
        }

        var_1 _id_0321::_id_5F6E( 1 );
        var_1._id_0EC4 = "ai_guy";
        var_1 _meth_8055( var_0 );
        var_1 _meth_805C();
        var_1 _meth_808C();
        var_1._id_814E = var_7;
        var_8 = "TAG_YAW";
        var_9 = [ var_1, var_5 ];
        var_0 thread _id_0293::_id_0E04( var_9, "roof_kill", var_8 );

        if ( !var_4 )
        {
            level.player _meth_807B( var_5, "TAG_PLAYER", 0.2 );
            wait 0.2;
        }

        var_5 _meth_805B();
        level.player _meth_807A( var_5, "TAG_PLAYER" );

        if ( var_4 )
            waitframe();

        var_1 notify( "killanimscript" );
        var_1 _meth_805B();
        var_10 = _func_065( var_1 _id_0321::_id_4417( "roof_kill" ) );
        var_1._id_6737 = undefined;
        var_0 _id_0293::_id_0E6E( var_9, "roof_kill", var_8 );

        if ( isdefined( var_7 ) )
            common_scripts\utility::flag_set( var_7 );

        level.player _meth_8057();
        level.player _id_02FA::_id_898A();
        var_5 _meth_8057();
        var_5 delete();

        if ( var_6 )
            level.player _meth_80E7();

        level.player _meth_80E3( 0 );
        level.player _meth_8307( 1 );

        if ( isdefined( self._id_37B5 ) )
        {
            foreach ( var_12 in self._id_37B5 )
                var_12 makeusable();
        }

        var_1 _meth_8057();

        if ( !isdefined( var_1._id_5AB5 ) )
        {
            var_1._id_2A9B = undefined;
            var_1._id_9F7D = undefined;
            var_1 _id_0321::_id_93D8();
            var_1 _meth_805A();
            var_14 = var_1.origin;
            var_15 = distance( var_1.origin, var_14 );
            var_1 _meth_8028();
        }
    }

    level.player _meth_812A( 1 );
    level.player _id_0331::_id_4877();
    level._id_4D00 = 1;
    level.player._id_9F2D = undefined;
}

_id_6356( var_0 )
{
    var_1 = undefined;
    var_2 = 0;
    self endon( "death" );
    var_0 endon( "turret_use_start" );
    var_3 = _id_031C::_id_5634( var_0 );
    var_4 = _id_43A6();

    if ( isdefined( var_4 ) )
    {
        var_5 = _id_0331::_id_42AB( var_4 );

        if ( isdefined( var_5._id_5414 ) )
            var_2 = var_5._id_5414;
    }

    while ( isdefined( var_0 ) )
    {
        if ( !isdefined( var_0 ) )
            return;

        if ( var_2 )
        {
            var_1 = var_0 common_scripts\utility::_id_A715( "input_button_hold_custom", "input_button_hold_custom_button_y", "force_animated_mount", "turretownerchange" );

            if ( var_1 == "turretownerchange" )
            {
                if ( isdefined( var_0._id_50D1 ) && var_0._id_50D1 )
                    continue;

                var_6 = var_0 _meth_80E2();

                if ( !isdefined( var_6 ) || !isplayer( var_6 ) || isdefined( level.player._id_3401 ) )
                    continue;

                level.player _meth_85E9();
            }
        }
        else
            var_1 = var_0 common_scripts\utility::_id_A715( "input_button_hold_custom", "input_button_hold_custom_button_y", "force_animated_mount" );

        var_0 makeusable();

        if ( !isdefined( var_0 ) )
            return 0;

        if ( var_3 && var_1 == "input_button_hold_custom_button_y" )
            level.player waittill( "done_do_turret_ripoff" );

        if ( var_1 == "input_button_hold_custom" || var_1 == "turretownerchange" )
        {
            if ( var_0 _meth_8445( "TAG_PLAYER" ) == -1 )
            {

            }
            else
            {
                _id_031B::_id_30FB( var_0 );
                var_0 thread _id_031B::_id_2FA5();
            }
        }

        if ( var_1 == "force_animated_mount" )
        {
            _id_031B::_id_30FB( var_0 );
            var_0 thread _id_031B::_id_2FA5();
        }

        if ( !isdefined( var_0 ) )
            return 0;
    }
}

_id_4757( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = var_1 _id_564E( var_0 );
    level.player._id_9F2D = 1;
    var_4 = _id_031B::_id_43AB( var_0 );

    if ( getdvarint( "turret_mp_weapon_plant" ) == 0 )
    {
        if ( var_2 )
            var_8 = _id_031B::_id_43AC( var_0 );
    }

    var_7 = var_0._id_01D1;
    var_5 = var_0.model;

    if ( var_9 )
    {
        var_10 = _id_02D7::_id_43A2( var_1, var_0 );

        if ( !isdefined( var_7 ) )
            var_7 = "misc_turret";
    }

    var_11 = var_0 _id_031A::_id_46F1();
    var_12 = var_0 _id_031A::_id_46F2();

    if ( isdefined( var_0._id_A9AF ) )
        var_11 = var_0._id_A9AF;

    if ( isdefined( var_0._id_A9B0 ) )
        var_12 = var_0._id_A9B0;

    var_6 = var_0.classname;
    [var_14, var_15, var_16, var_17] = var_0 _id_43A7();
    var_0 _meth_85A9( 0 );
    var_18 = var_0 gettagorigin( "TAG_PLAYER" );
    var_19 = var_0 _meth_8181( "TAG_PLAYER" );
    var_18 = ( var_18[0], var_18[1], var_0.origin[2] );
    var_20 = _func_0E1( var_18, var_0.origin );
    var_21 = var_0.origin;

    if ( getdvarint( "turret_mp_weapon_plant" ) )
        var_21 = var_0 gettagorigin( "TAG_TURRET" );

    level.player _id_476C( var_6, var_4, var_7, var_5, var_12, var_11, var_8, var_2, var_16, var_17, var_14, var_15, var_21, var_0.angles, var_19, var_20 );
}

_id_43A6( var_0 )
{
    var_1 = _id_0331::_id_42AA();

    if ( !isdefined( var_1 ) )
        return;

    foreach ( var_4, var_3 in var_1 )
    {
        if ( isdefined( var_3._id_5410 ) && var_3._id_5410 == "turret" )
            return var_4;
    }
}

_id_55ED( var_0, var_1 )
{
    var_2 = _id_0331::_id_42AB( var_1 );

    if ( isdefined( var_2 ) && isdefined( var_2._id_5410 ) && var_2._id_5410 == "turret" )
        return 1;
    else
        return 0;
}

_id_476C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15 )
{
    thread _id_47C1( var_1, 0, 1 );
    _id_85F3( var_1, var_4, var_5 );

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        if ( !isdefined( var_7 ) )
            var_7 = 0;

        if ( var_7 )
        {
            level.player _meth_833E( var_13 );
            level.player thread _id_028D::_id_5369( var_1, var_10, var_11, var_8, var_9, 1, var_12 );
        }
        else
            level.player thread _id_028D::_id_5369( var_1, var_10, var_11, var_8, var_9, 0 );

        if ( _id_028D::_id_43DC( var_1 ) == "NATIVE_DPAD_LEFT" )
            self switchtoweapon( "alt+" + var_1 );
    }
    else if ( isdefined( var_6 ) )
    {
        var_16 = var_12 - anglestoforward( var_13 ) * var_15;
        level.player giveweapon( var_6, 0, 1 );
        level.player setorigin( var_16 );
        level.player _meth_833E( var_14 );

        if ( isdefined( var_7 ) && var_7 )
            level.player _id_8986( var_8, var_9, var_10, var_11 );
    }

    var_17 = var_1;

    if ( var_7 )
        var_17 = var_6;
    else
        _id_956D( var_17 );

    _id_200F();
    self waittill( "weapon_change" );
    thread _id_200E( var_1, var_0, var_2, var_3, var_6, var_8, var_9, var_10, var_11, var_15 );
    return var_17;
}

_id_2010()
{
    if ( !isdefined( self._id_A9E4 ) || !self._id_A9E4 )
        level.player _meth_82CE();

    if ( level.player._id_4B32 )
        level.player giveweapon( "combatknife_sp" );

    if ( getdvarint( "turret_mantle_plant" ) || getdvarint( "turret_prone_plant" ) || getdvarint( "turret_clip_plant" ) )
    {
        if ( isdefined( level.player._id_5FD0 ) )
            level.player._id_5FD0 _id_02FA::_id_4D82();
    }

    if ( 0 )
    {
        level.player _meth_8325();
        level.player _meth_84CC();
    }

    thread _id_2CD1();
}

_id_2CD1()
{
    level.player endon( "Kill_Delayed_RestoreWeaponSwitch" );
    level.player endon( "death" );

    if ( 1 )
    {
        for (;;)
        {
            if ( !level.player buttonpressed( "BUTTON_Y" ) )
                break;

            waitframe();
        }

        if ( !isdefined( self._id_A9BC ) || !self._id_A9BC )
            level.player _meth_8327();
    }
}

_id_200F()
{
    level.player notify( "Kill_Delayed_RestoreWeaponSwitch" );

    if ( 1 )
        level.player _meth_8699();

    if ( 0 )
        level.player _meth_82CD();

    level.player._id_4B32 = level.player _meth_8319( "combatknife_sp" );

    if ( level.player._id_4B32 )
        level.player takeweapon( "combatknife_sp" );

    if ( 0 )
    {
        level.player _meth_8324();
        level.player _meth_84CB();
    }
}

_id_43D7()
{
    return "ALLOW_PICKUP_BUT_DROP_BOTH_PRIMARY_AND_TURRET";
}

_id_5631()
{
    if ( isdefined( self._id_9F2D ) && self._id_9F2D )
        return 1;
    else
        return 0;
}

_id_A0D4( var_0 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_1 = 0;
    var_2 = -1;
    var_0 _meth_8644( 128 );
    var_3 = _id_031C::_id_5634( var_0 );

    for (;;)
    {
        var_4 = _id_41B8( var_0 );

        if ( isdefined( var_4 ) )
            var_1 = 2;
        else if ( _id_564E( var_0 ) && self _meth_8283() > 1.0 )
            var_1 = 1;
        else if ( var_3 )
            var_1 = 0;
        else
            var_1 = 1;

        if ( var_1 != var_2 )
        {
            if ( var_1 == 2 )
                var_0 _meth_80CE( &"GAME_EMPTY_STRING" );

            if ( var_1 == 1 )
                var_0 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_USE_TURRET" );

            if ( var_1 == 0 )
                var_0 _meth_80CE( &"_DEFENSE_TURRET_PICKUP_OR_USE" );
        }

        var_2 = var_1;
        waitframe();
    }
}

_id_564E( var_0 )
{
    return self != var_0;
}

_id_200E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( !isdefined( var_4 ) )
        var_4 = "unused";

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {

    }

    level.player endon( "death" );
    var_10 = 0;
    var_11 = var_0;
    var_12 = "";
    var_13 = 1;
    _id_200F();

    for (;;)
    {
        if ( !level.player buttonpressed( "BUTTON_Y" ) )
            break;

        waitframe();
    }

    var_14 = undefined;

    for (;;)
    {
        if ( !level.player _meth_8319( var_0 ) )
            break;

        var_11 = level.player getcurrentweapon();
        level.player._id_7074 = undefined;

        if ( var_11 != var_12 )
            _id_9F45( var_11, var_0, var_4 );

        if ( var_11 == var_0 || var_11 == var_4 )
        {
            if ( !_id_55E1() )
            {
                var_15 = level.player _meth_851D();
                var_16 = 0;

                if ( !isdefined( var_15 ) || var_15.classname == "trigger_use" && !isdefined( var_15._id_35F2 ) )
                {
                    if ( getdvarint( "turret_mp_weapon_plant" ) == 0 )
                    {
                        var_17 = undefined;

                        if ( getdvarint( "turret_prone_plant" ) )
                        {
                            if ( level.player _meth_8178() == "prone" )
                            {
                                if ( level.player _id_02FA::_id_A1FD() )
                                {
                                    level.player notify( "button_x_on_prone" );
                                    break;
                                }
                                else
                                    var_16 = 1;
                            }
                        }

                        if ( getdvarint( "turret_clip_plant" ) || getdvarint( "turret_mantle_plant" ) )
                        {
                            [var_17, var_19, var_20] = _id_028B::_id_9F90( getdvarint( "turret_clip_plant" ), getdvarint( "turret_mantle_plant" ), getdvarfloat( "4485" ), 15.0 );
                            level.player._id_2427 = var_17;
                            level.player._id_2428 = var_19;

                            if ( isdefined( var_17 ) && level.player getcurrentweapon() == var_0 )
                            {
                                if ( level.player _id_02FA::_id_A1FD() )
                                {
                                    level.player notify( "button_x_on_clip_or_mantle" );
                                    break;
                                }
                            }
                        }

                        var_21 = 0;

                        if ( var_16 )
                        {
                            if ( 1 )
                                level.player _meth_80D0( &"_DEFENSE_TURRET_PLACE_PRONE" );
                            else
                            {

                            }
                        }
                        else if ( isdefined( var_17 ) )
                        {
                            if ( 1 )
                                level.player _meth_80D0( &"_DEFENSE_TURRET_PLACE_MANTLE_OR_CLIP" );
                            else if ( !isdefined( level.player._id_5FD0 ) )
                                level.player._id_5FD0 = _id_02FA::_id_4D86( "x", var_17 + ( 0, 0, 0 ), 99999, 99999 );
                            else
                                level.player._id_5FD0._id_68FB.origin = var_17;
                        }
                        else
                        {
                            if ( 1 )
                                level.player _meth_80D1();
                            else if ( isdefined( level.player._id_5FD0 ) )
                                level.player._id_5FD0 _id_02FA::_id_4D82();

                            if ( level.player _id_02FA::_id_7DC8() )
                            {
                                level.player notify( "turret_carry_quick_drop" );
                                break;
                            }
                        }
                    }
                }
                else
                {
                    if ( isdefined( level.player._id_5FD0 ) )
                        level.player._id_5FD0 _id_02FA::_id_4D82();

                    if ( getdvarint( "turret_mp_weapon_plant" ) )
                    {
                        if ( isdefined( var_15._id_35F2 ) )
                            level.player._id_7074 = var_15._id_35F2;
                    }
                }

                if ( level.player _id_02FA::_id_7DC8() )
                {
                    level.player notify( "turret_carry_quick_drop" );
                    break;
                }

                if ( level.player getcurrentweapon() != var_0 )
                    break;
            }
        }

        if ( isdefined( var_14 ) != isdefined( level.player._id_7074 ) || level.player._id_7074 != var_14 )
        {
            if ( isdefined( level.player._id_7074 ) )
            {
                var_22 = level.player._id_7074 gettagorigin( "TAG_TURRET" );
                level.player _id_028D::_id_8551( var_22 );
            }
            else
                level.player _id_028D::_id_8551( undefined );
        }

        var_14 = level.player._id_7074;
        var_12 = var_11;
        waitframe();
    }

    if ( isdefined( level.player._id_7074 ) )
    {
        level.player _id_028D::_id_8551( undefined );
        level.player._id_7074 = undefined;
    }

    level.player _meth_80D1();

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        if ( _id_028D::_id_43DC( var_0 ) == "SCRIPTED_SWAP" )
        {
            var_4 = _id_0334::_id_40D7( var_0 );
            level.player takeweapon( var_4 );
        }
    }

    if ( var_13 )
        _id_2010();
}

_id_55E1()
{
    if ( isdefined( level.player _meth_83F2() ) )
        return 1;
    else
        return 0;
}

_id_8986( var_0, var_1, var_2, var_3 )
{

}

_id_85F3( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
    {
        if ( var_1 == -1 )
            self setweaponammostock( var_0, 99999 );
        else
            self setweaponammostock( var_0, int( var_1 ) );
    }

    if ( isdefined( var_2 ) )
        self setweaponammoclip( var_0, int( var_2 ) );
}

_id_9F45( var_0, var_1, var_2 )
{

}

#using_animtree("turret");

_id_10CC()
{
    if ( !self _meth_8525() )
        self _meth_810F( #animtree );
}

_id_4CFF()
{
    if ( !isdefined( level.player._id_9F29 ) || !level.player._id_9F29 )
        return 1;
    else
        return 0;
}

_id_956D( var_0 )
{
    if ( isdefined( level.player._id_A99F ) )
    {
        if ( level.player._id_A99F != "none" )
            level.player takeweapon( level.player._id_A99F );

        level.player switchtoweapon( var_0 );
        thread _id_2CD0( var_0 );
    }
    else
    {

    }
}

_id_2CD0( var_0 )
{
    level.player endon( "death" );

    for (;;)
    {
        var_1 = level.player getcurrentweapon();

        if ( var_1 == var_0 )
            break;

        waitframe();
    }

    level.player thread _id_47C1( level.player._id_A99F, 0, 1 );
    level.player setweaponammoclip( level.player._id_A99F, level.player._id_A9A0 );
    level.player setweaponammostock( level.player._id_A99F, level.player._id_A9A1 );
}

_id_47C1( var_0, var_1, var_2 )
{
    level.player giveweapon( var_0, var_1, var_2 );
    level.player._id_47C1 = var_0;
    waitframe();
    level.player._id_47C1 = undefined;
}

_id_956C( var_0, var_1 )
{
    if ( isdefined( level.player._id_A99F ) )
    {
        if ( level.player._id_A99F != "none" )
        {
            if ( !var_1 && isdefined( var_0 ) )
                level.player takeweapon( var_0 );

            level.player switchtoweapon( level.player._id_A99F );

            for (;;)
            {
                var_2 = level.player getcurrentweapon();

                if ( !isdefined( var_0 ) || var_2 != var_0 )
                    break;

                waitframe();
            }

            if ( var_1 && isdefined( var_0 ) )
                level.player takeweapon( var_0 );
        }

        level.player._id_A99F = undefined;
        level.player._id_A9A0 = undefined;
        level.player._id_A9A1 = undefined;
        return 1;
    }
    else
    {
        var_3 = 0;
        return 0;
    }
}

_id_43A7()
{
    var_0 = self _meth_85A3();
    var_1 = self _meth_85A4();
    var_2 = self _meth_84BB();
    var_3 = self _meth_84BC();

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        if ( _id_02AA::_id_43B2() && _id_02AA::_id_55BD() )
            var_4 = 0;
        else
        {
            var_5 = _id_031C::_id_439F( self.classname );

            if ( isdefined( var_5 ) )
            {
                var_0 = var_0 + var_5._id_721E;
                var_1 = var_1 + var_5._id_721E;
                var_2 = var_2 + var_5._id_721F;
                var_3 = var_3 + var_5._id_721D;
            }
        }
    }

    return [ var_0, var_1, var_2, var_3 ];
}
