// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("player");

_id_8989()
{
    level._id_80C8["player_world_arms_ammotoss"] = #animtree;
    level._id_80CD["player_world_arms_ammotoss"] = "player_generic_view_arms";
    level._id_80C5["player_world_arms_ammotoss"]["ammo_toss01"] = %paired_ammotoss_va;
}

#using_animtree("script_model");

_id_8869()
{
    level._id_80C8["gun"] = #animtree;
    level._id_80C5["gun"]["ammo_toss01"] = %paired_ammotoss_gun;
}

main()
{
    _id_8989();
    _id_8869();
    precachemodel( "npc_throwable_usa_morale_ammo" );
    precachemodel( "npc_throwable_usa_morale_health" );
    precachemodel( "npc_usa_m18_smoke_green" );
    _id_0321::_id_0930( "PLAYER_VEHICLES_TURRETS_AMMO_TOSS_BUTTON_AND_TEXT", &"PLAYER_VEHICLES_TURRETS_AMMO_TOSS_BUTTON_AND_TEXT", ::_id_4CF1 );
    thread _id_0DAB();
    setdvar( "ammo_toss", 1 );
    setdvar( "ammo_toss_debug", 0 );
    setdvarifuninitialized( "ammo_toss_only_when_stopped", 0 );
    setdvarifuninitialized( "ammo_toss_always_headtrack", 0 );
    setdvarifuninitialized( "ammo_toss_weap_pickup_priority", 1 );
    waitframe();
    level._id_1F34 = "none";

    if ( !isdefined( level._id_6452 ) )
        level._id_6452 = 1500.0;

    _id_89D8( "ammo_toss01" );
}

_id_5618()
{
    var_0 = level.player _meth_82F9();

    if ( _func_0AE( var_0[0] ) < 0.2 && _func_0AE( var_0[1] ) < 0.2 )
        return 0;
    else
        return 1;
}

_id_89D8( var_0 )
{
    var_1 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_2 = _id_0321::_id_8F82( "ammo_thrower", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 = _id_0321::_id_8F82( "player_world_arms", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 _meth_805C();
    var_2 _meth_805C();
    var_3 _meth_805C();

    if ( !isdefined( level._id_0DBC ) )
        level._id_0DBC = [];

    level._id_0DBC[var_0] = _id_9420( var_2, var_3, var_1, var_0 );
    var_1 delete();
    var_2 delete();
    var_3 delete();
}

_id_4CF1()
{
    if ( 1 )
        return 1;

    if ( isdefined( level._id_0DAA ) && level._id_0DAA == 0 )
        return 1;
    else
        return 0;
}

_id_0DAB()
{
    level.player endon( "death" );

    if ( isdefined( level._id_0DAA ) )
        return;

    level._id_0DAA = undefined;

    for (;;)
    {
        if ( isdefined( level._id_0DA9 ) )
        {
            if ( level._id_0DA9 && ( !isdefined( level._id_0DAA ) || level._id_0DA9 != level._id_0DAA ) )
            {
                level._id_0DAA = 1;
                thread _id_0321::_id_2FF7( "PLAYER_VEHICLES_TURRETS_AMMO_TOSS_BUTTON_AND_TEXT" );
            }
            else if ( !level._id_0DA9 && isdefined( level._id_0DAA ) && level._id_0DAA )
                level._id_0DAA = 0;
        }

        waitframe();
    }
}

_id_72EF( var_0 )
{
    if ( isdefined( var_0 ) && var_0 != "none" && _func_1A9( var_0 ) == "bullet" && !issubstr( var_0, "unarmed" ) && !issubstr( var_0, "bangalore" ) && isdefined( level.player _meth_84ED() ) && level.player _meth_8346() )
    {
        if ( 1 )
            return 1;
        else if ( 0 )
        {
            if ( level.player getweaponammostock( var_0 ) < _func_1A3( var_0 ) )
                return 1;
        }
        else if ( 0 )
        {
            if ( level.player getweaponammostock( var_0 ) + level.player getweaponammoclip( var_0 ) < 0 )
                return 1;
        }

        return 0;
    }
    else
        return 0;
}

_id_7F65( var_0, var_1 )
{
    var_2 = undefined;
    level.player endon( "death" );
    var_0 _id_0321::_id_2F51();
    level.player._id_0DAC = 1;
    level._id_1F34 = "none";
    _id_7694( var_0 );
    var_3 = var_0._id_0794._id_7587;
    var_4 = distancesquared( level.player.origin, var_0._id_6A45 );
    level.player._id_6A45 = level.player.origin;
    var_5 = var_4 / 62500.0;
    var_6 = 0.45 * var_5;
    var_6 = max( 0.3, var_6 );
    var_0._id_9AAA = spawnstruct();
    var_0._id_9AAA.type = var_1;

    if ( isdefined( var_0 _meth_85E3() ) || !_id_70D0( var_0 ) )
    {
        if ( isdefined( var_0 ) && isalive( var_0 ) )
            var_0 _id_0290::_id_0AD2( 0 );

        var_7 = var_0._id_9AAA._id_777D;

        if ( isdefined( var_7 ) )
            var_7 delete();

        if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
        {
            if ( isdefined( level.player._id_3651 ) && level.player._id_3651 )
            {
                level.player._id_3651 = undefined;
                level.player _meth_82CE();
            }
        }

        _id_476B( var_1 );
        level.player _meth_850D( 1 );
        level.player._id_0DAC = undefined;
        return;
    }

    var_0 animscripts\shg_asm\asm_interface::_id_107B( "item_throw", "killanimscript" );
    var_0 _id_0363::_id_8D74( "aud_morale_item_toss" );
    var_8 = level.player _meth_82CF();
    level.player _meth_82CD();
    level.player _meth_8304( 0 );
    var_0 thread _id_59ED( var_1 );
    var_6 = 0.45 * var_5;
    var_6 = max( 0.45, var_6 );
    var_9 = _id_0321::_id_8F82( "player_world_arms_ammotoss", level.player.origin, level.player.angles );
    var_9 _meth_809A( level.player, "tag_eye", ( 0, 0, 0 ), ( 0, 0, 0 ), 1 );
    var_9 _meth_805C();
    var_9.angles = level.player _meth_8566();
    var_9 thread _id_0293::_id_0E6E( [ var_9 ], "ammo_toss01" );

    if ( var_6 < 0.4 )
    {
        var_10 = 0.4 / var_6;
        var_9 _meth_83CC( level._id_80C5["player_world_arms_ammotoss"]["ammo_toss01"], 0 );
    }

    var_7 = spawn( "script_model", var_0._id_9AAA._id_777D.origin );
    var_7.angles = var_0._id_9AAA._id_777D.angles;
    var_7 setmodel( var_0._id_9AAA._id_777D.model );
    var_0._id_9AAA._id_777D _meth_805C();
    var_11 = var_7.origin;
    var_12 = var_7.angles;
    var_13 = var_9 gettagorigin( "TAG_ACCESSORY_LEFT" );
    var_14 = var_13;
    var_15 = var_13 - var_0.origin;
    var_15 = ( var_15[0], var_15[1], 0 );
    var_15 = vectornormalize( var_15 );
    var_16 = _func_10F( level.player _meth_803F(), vectortoangles( var_0.origin - level.player.origin ) );
    var_17 = var_16 / 180 * 16;
    var_14 = var_14 + var_15 * var_17;
    var_6 = var_6 + var_16 / 180 * 0.1;
    var_18 = var_9 _meth_8181( "TAG_ACCESSORY_LEFT" );

    if ( var_12[0] - var_18[0] > 180 )
        var_12 = ( _func_0DD( var_12[0] - 360 ), var_12[1], var_12[2] );
    else if ( var_18[0] - var_12[0] > 180 )
        var_18 = ( _func_0DD( var_18[0] - 360 ), var_18[1], var_18[2] );

    if ( var_12[1] - var_18[1] > 180 )
        var_12 = ( var_12[0], _func_0DD( var_12[1] - 360 ), var_12[2] );
    else if ( var_18[1] - var_12[1] > 180 )
        var_18 = ( var_18[0], _func_0DD( var_18[1] - 360 ), var_18[2] );

    if ( var_12[2] - var_18[2] > 180 )
        var_12 = ( var_12[0], var_12[1], _func_0DD( var_12[2] - 360 ) );
    else if ( var_18[2] - var_12[2] > 180 )
        var_18 = ( var_18[0], var_18[1], _func_0DD( var_18[2] - 360 ) );

    var_19 = var_14 - var_11;
    var_20 = var_19[0];
    var_21 = var_19[1];
    var_22 = var_19[2];
    var_23 = 120.0;
    var_24 = var_20 / var_6;
    var_25 = var_21 / var_6;
    var_26 = ( var_14[2] + -4.905 * var_6 * var_6 * var_23 - var_11[2] ) / var_6;
    var_27 = 0.0;
    var_28 = 0.05;
    var_27 = var_27 + var_28;
    var_29 = 0;
    var_30 = 0;
    var_31 = 0;
    var_32 = level.player.origin;
    level.player thread mantle_listener( var_7 );

    while ( var_27 <= var_6 )
    {
        if ( _id_55CF( var_0 ) || isdefined( level.player _meth_83F2() ) )
        {
            level._id_1F34 = "interrupted_by_another_scripted_animation_part_2";

            if ( isdefined( level.player _meth_85C2() ) )
                level.player _meth_84C3( 1.0 );

            break;
        }

        if ( level.player _meth_83B2() || level.player _meth_83B4() || level.player _meth_83B3() || level.player _meth_8126() )
        {
            var_7 _meth_805C();

            if ( isdefined( level.player _meth_85C2() ) )
                level.player _meth_84C3( 1.0 );

            break;
        }

        if ( level._id_1F34 == "none" )
        {
            var_13 = var_9 gettagorigin( "TAG_ACCESSORY_LEFT" );
            var_14 = var_13 + level.player _meth_833D() * 0.15;
            var_15 = var_13 - var_0.origin;
            var_15 = ( var_15[0], var_15[1], 0 );
            var_15 = vectornormalize( var_15 );
            var_16 = _func_10F( level.player _meth_803F(), vectortoangles( var_0.origin - level.player.origin ) );
            var_17 = var_16 / 180 * 16;
            var_14 = var_14 + var_15 * var_17;
            var_19 = var_14 - var_11;
            var_20 = var_19[0];
            var_21 = var_19[1];
            var_22 = var_19[2];
            var_24 = var_20 / var_6;
            var_25 = var_21 / var_6;
            var_26 = ( var_14[2] + -4.905 * var_6 * var_6 * var_23 - var_11[2] ) / var_6;
        }

        var_33 = var_24 * var_27 + var_11[0];
        var_34 = var_25 * var_27 + var_11[1];
        var_35 = 4.905 * var_27 * var_27 * var_23 + var_26 * var_27 + var_11[2];
        var_36 = ( var_33, var_34, var_35 );
        var_37 = var_11 + var_19 * ( var_27 / var_6 );
        var_38 = distance( var_36, var_37 );
        var_36 = ( var_36[0], var_36[1], var_36[2] + 2.0 * var_38 );
        var_7.origin = var_36;
        var_7.angles = _func_10A( var_12, var_18, _func_0AF( 1.0, var_27 / var_6 + 0.05 ) );

        if ( var_6 < 0.4 )
        {
            if ( !var_29 )
            {
                var_29 = 1;

                if ( level._id_1F34 == "none" )
                {
                    var_10 = 0.4 / var_6;
                    _id_0363::_id_8D74( "plr_ammotoss_catch", var_1 );

                    if ( var_1 != "mortar_strike" )
                        level.player _meth_84C2( "paired_ammotoss_va", 0.2, 0.3, var_10 );
                    else
                        level.player _meth_84C2( "paired_smoketoss_va", 0.2, 0.3, var_10 );
                }
            }
        }
        else if ( var_6 - var_27 <= 0.4 && !var_29 )
        {
            var_29 = 1;

            if ( level._id_1F34 == "none" )
            {
                _id_0363::_id_8D74( "plr_ammotoss_catch", var_1 );

                if ( var_1 != "mortar_strike" )
                    level.player _meth_84C2( "paired_ammotoss_va", 0.2, 0.3 );
                else
                    level.player _meth_84C2( "paired_smoketoss_va", 0.2, 0.3 );
            }
        }

        var_27 = var_27 + var_28;

        if ( var_31 )
            break;

        if ( var_27 > var_6 )
        {
            var_31 = 1;
            var_27 = var_6 - var_28 / 2.0;
        }

        waitframe();
    }

    if ( level._id_1F34 != "interrupted_by_another_scripted_animation_part_2" )
    {
        if ( isdefined( var_7 ) && level._id_1F34 == "none" )
        {
            var_7 _meth_809A( level.player, "TAG_ACCESSORY_LEFT", ( 0, 0, 0 ), ( 0, 0, 0 ), 1 );
            wait( _func_0AF( 0.8, 0.8 * ( var_6 / 0.4 ) ) );
            var_7 _meth_809B( level.player );
        }
    }

    if ( isdefined( var_0 ) && isalive( var_0 ) )
        var_0 _id_0290::_id_0AD2( 0 );

    if ( isdefined( var_9 ) )
    {
        var_9 _meth_809B( level.player );
        var_9 delete();
    }

    if ( isdefined( var_7 ) )
        var_7 delete();

    _id_7DDF( var_0 );

    if ( level._id_1F34 == "none" || level._id_1F34 == "interrupted_by_another_scripted_animation_part_2" )
        _id_476B( var_1 );

    if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
    {
        if ( isdefined( level.player._id_3651 ) && level.player._id_3651 )
        {
            level.player._id_3651 = undefined;
            level.player _meth_82CE();
        }
    }

    var_0 _id_0321::_id_3636();

    if ( var_8 )
        level.player _meth_82CE();

    level.player _meth_8304( 1 );
    level.player _meth_850D( 1 );
    level.player._id_0DAC = undefined;
}

mantle_listener( var_0 )
{
    level.player endon( "death" );

    while ( isdefined( level.player._id_0DAC ) )
    {
        if ( level.player _meth_82E4() )
        {
            var_0 _meth_805C();

            if ( isdefined( level.player _meth_85C2() ) )
                level.player _meth_84C3( 1.0 );

            break;
        }

        waitframe();
    }
}

_id_55CF( var_0 )
{
    if ( !isdefined( var_0._id_059B ) )
        return 0;

    if ( var_0._id_059B == 0 )
        return 0;

    return 1;
}

_id_42C3( var_0, var_1 )
{
    var_2 = _func_112( self.origin - var_1, var_0 );
    return var_2;
}

_id_409D( var_0 )
{
    var_1 = _func_110( self.angles, var_0 );
    return var_1;
}

_id_438D( var_0, var_1, var_2 )
{
    var_3 = _func_112( var_2, var_0 ) + var_1;
    return var_3;
}

_id_4307( var_0, var_1 )
{
    var_2 = _func_110( var_0, var_1 );
    return var_2;
}

_id_9420( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_5 = [];

    if ( var_0 _id_0321::_id_4B52( var_3 ) )
        var_5[1] = var_0;

    if ( var_1 _id_0321::_id_4B52( var_3 ) )
        var_5[0] = var_1;

    if ( !isdefined( var_2 ) )
        var_2 = spawn( "script_origin", ( 0, 0, 0 ) );

    var_2 thread _id_0293::_id_0E04( var_5, var_3 );
    var_5[2] = var_2;
    waitframe();

    if ( common_scripts\utility::_id_9467( var_3, "qte" ) || var_3 == "two_hand_pickup" || var_3 == "two_hand_letdown" || var_3 == "two_hand_success" || var_3 == "drag_guy_success_idle" || var_3 == "drag_guy_fail_idle" )
    {
        var_4._id_7B7A = var_0.angles;
        var_4._id_7B7B = _func_233( var_4._id_7B7A );
        var_4._id_7B7C = var_0.origin;
    }
    else if ( var_3 == "ammo_toss01" )
    {
        var_6 = var_0.origin - var_1.origin;
        var_7 = vectornormalize( var_6 );
        var_8 = vectortoangles( var_6 );
        var_4._id_7B7A = var_8;
        var_4._id_7B7B = _func_233( var_4._id_7B7A );
        var_4._id_7B7C = var_1.origin;
    }
    else
    {

    }

    foreach ( var_13, var_10 in var_5 )
    {
        var_11 = undefined;
        var_12 = undefined;
        var_4._id_758B[var_13] = var_10 _id_42C3( var_4._id_7B7B, var_4._id_7B7C );
        var_4._id_0DDA[var_13] = var_10 _id_409D( var_4._id_7B7B );
    }

    return var_4;
}

_id_4317( var_0, var_1 )
{
    return _id_42BE( 2, var_0, var_1.angles, var_1.origin );
}

_id_4095( var_0 )
{
    return _id_42BE( 1, var_0, anglestoforward( level.player.angles ), level.player.origin );
}

_id_4098( var_0 )
{
    return _id_42BE( 2, var_0, anglestoforward( level.player.angles ), level.player.origin );
}

_id_4096( var_0, var_1 )
{
    return _id_42BE( 1, var_0, vectortoangles( var_1.origin - level.player.origin ), level.player.origin );
}

_id_4099( var_0, var_1 )
{
    return _id_42BE( 2, var_0, vectortoangles( var_1.origin - level.player.origin ), level.player.origin );
}

_id_4097( var_0, var_1 )
{
    return _id_42BE( 1, var_0, vectortoangles( var_1 - level.player.origin ), level.player.origin );
}

_id_409A( var_0, var_1 )
{
    return _id_42BE( 2, var_0, vectortoangles( var_1 - level.player.origin ), level.player.origin );
}

_id_42BE( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_0DBC[var_1];
    var_5 = _id_438D( var_2, var_3, var_4._id_758B[var_0] );
    var_6 = _id_4307( var_2, var_4._id_0DDA[var_0] );
    return [ var_5, var_6 ];
}

_id_41B7()
{
    var_0 = spawn( "script_model", ( 0, 0, 0 ) );
    var_0 _meth_810F( #animtree );
    var_0 setmodel( level.player _meth_84ED() );
    var_0._id_0EC4 = "gun";
    return var_0;
}

_id_7694( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = common_scripts\utility::random( level._id_0D98 );

    var_0._id_6A45 = var_0.origin;
    level.player._id_6A45 = level.player.origin;
}

_id_7DDF( var_0 )
{

}

_id_7DE0( var_0 )
{
    var_1 = level.player.origin;
    var_2 = var_1 + ( 0, 0, 60 );
    var_3 = var_1 - ( 0, 0, 200 );
    var_4 = _func_080( var_2, var_3, level.player );
    level.player.origin = ( level.player.origin[0], level.player.origin[1], var_4[2] );
}

_id_7DDE( var_0 )
{
    level.player setorigin( level.player._id_6A45 );
}

_id_41D3( var_0, var_1, var_2, var_3 )
{

}

_id_41D4( var_0, var_1, var_2, var_3 )
{
    [var_5, var_6] = _id_4096( var_1, var_0 );
    var_7 = var_5 + ( 0, 0, 60 );
    var_8 = var_5 - ( 0, 0, 200 );
    var_9 = _func_080( var_7, var_8, var_0 );
    var_10 = ( var_5[0], var_5[1], var_9[2] );
    [var_12, var_13] = _id_409A( var_1, var_10 );
    return [ var_12, var_13 ];
}

_id_70D0( var_0 )
{
    if ( !var_0 _meth_8196() )
    {
        var_0 _meth_8195( ::_id_1CEA, ::_id_1CEB, "ammo_toss" );
        return 1;
    }

    return 0;
}

_id_1CEA()
{
    self endon( "killanimscript" );
    self endon( "stop_melee" );
    var_0 = self._id_00CE;
    self._id_00CE = 1;
    self._id_00DE = 1;
    self._id_00E0 = 1;
    animscripts\shg_asm\asm_interface::_id_106F( 1.2 );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 0 );
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\asm_interface::_id_1077( var_1 );

    if ( var_2 == "prone" )
        var_2 = "exposed_crouch";
    else if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_4142();

    var_3 = var_2;

    if ( var_2 == "exposed" || var_2 == "exposed_crouch" )
        var_3 = var_2 + "_idle";

    if ( var_1 != var_3 )
    {
        animscripts\shg_asm\asm_interface::_id_106A( var_3 );
        animscripts\shg_asm\asm_interface::_id_107D( var_3 );
    }

    animscripts\shg_asm\asm_interface::_id_106E();
    var_4 = animscripts\shg_asm\soldier\common\shared::_id_4062( var_2 )[1];
    var_5 = level.player.origin;
    var_6 = self.origin;
    var_7 = var_5 - var_6;
    var_8 = ( var_7[0], var_7[1], 0 );
    var_8 = vectornormalize( var_8 );
    var_9 = _func_234( var_8, self.angles - ( 0, 45 + var_4, 0 ) );
    var_10 = var_2;

    if ( var_9[0] > 0 )
    {
        if ( var_9[1] > 0 )
            var_10 = var_10 + "_item_toss_8";
        else
            var_10 = var_10 + "_item_toss_6";
    }
    else if ( var_9[1] > 0 )
        var_10 = var_10 + "_item_toss_4";
    else
        var_10 = var_10 + "_item_toss_2";

    animscripts\shg_asm\asm_interface::_id_106A( var_10 );
    animscripts\shg_asm\asm_interface::_id_107D( var_10 );
    self _meth_818D( "none", 0 );
    self _meth_818E( "face angle", self.angles[1] );
    childthread _id_1CEC();
    animscripts\shg_asm\asm_interface::_id_1080( var_10 );
    self notify( "itemtoss_complete" );
    self._id_00CE = var_0;
}

_id_1CEC()
{
    self endon( "itemtoss_complete" );

    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );

        if ( !isdefined( var_0 ) )
            continue;

        if ( var_0 == "headtrack_on" )
        {
            _id_0290::_id_0AD2( 1 );
            continue;
        }

        if ( var_0 == "headtrack_off" )
        {
            _id_0290::_id_0AD2( 0 );
            continue;
        }

        if ( var_0 == "item_left" || var_0 == "item_right" )
        {
            var_1 = "TAG_INHAND";
            var_2 = spawn( "script_model", self gettagorigin( var_1 ) );
            var_3 = "npc_throwable_usa_morale_ammo";

            if ( self._id_9AAA.type == "medkit" )
                var_3 = "npc_throwable_usa_morale_health";
            else if ( self._id_9AAA.type == "mortar_strike" )
                var_3 = "npc_usa_m18_smoke_green";

            var_2 setmodel( var_3 );
            var_2 _meth_8055( self, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );
            self._id_9AAA._id_777D = var_2;
            _id_0363::_id_8D74( "aud_morale_item_unclip" );
        }
    }
}

_id_1CEB()
{
    if ( isdefined( self._id_9AAA._id_777D ) )
        self._id_9AAA._id_777D delete();

    self._id_9AAA = undefined;
    self._id_00DE = 0;
    self._id_00E0 = 0;
    animscripts\shg_asm\asm_interface::_id_106E();
}

_id_7F66()
{
    self endon( "death" );
    self._id_644E = spawnstruct();
    self _meth_8326();
    _id_644F( 1 );
    childthread _id_6451();
    childthread _id_6453();
    [var_1, self._id_644E.grenade] = common_scripts\utility::_id_A717( "grenade_fire", "mortar_strike_interrupt" );
    _id_644F( 0 );
    level.player._id_3633 = 1;

    if ( isdefined( self._id_644E._id_76ED ) )
        self _meth_831B( self._id_644E._id_76ED );
    else
        self _meth_831B( self getweaponlistprimaries()[0] );

    if ( var_1 == "grenade_fire" && isdefined( self._id_644E.grenade._id_A9E0 ) )
    {
        if ( isdefined( self._id_644E.grenade ) )
        {
            level._id_645D = 1;
            self._id_644E.grenade thread _id_1E60();
            _id_0363::_id_8D74( "moral_mortar_signal_throw", self._id_644E.grenade );
            var_2 = level.player _meth_820E( "ach_whoNeedsAPendant" );

            if ( var_2 < 10 )
            {
                level.player _meth_820F( "ach_whoNeedsAPendant", var_2 + 1 );

                if ( var_2 + 1 >= 10 )
                    _id_0321::_id_476F( "SMOKE_TOSS" );
            }
        }
    }
    else
        _id_7B91();
}

_id_644F( var_0 )
{
    if ( var_0 )
    {
        self._id_644E._id_76ED = self getcurrentweapon();
        self._id_644E._id_76E8 = self getoffhandsecondaryclass();
        self._id_644E._id_76DF = self _meth_834A();
        self._id_644E._id_76E9 = self getweaponammostock( self._id_644E._id_76E8 );
        self._id_644E._id_76E0 = self getweaponammostock( self._id_644E._id_76DF );

        while ( level.player _meth_83B2() || level.player _meth_83B4() || level.player _meth_83B3() || level.player _meth_8126() )
            waitframe();

        self takeweapon( self._id_644E._id_76E8 );
        self takeweapon( self._id_644E._id_76DF );
        self giveweapon( "grenade_smoke_mortar_strike_sp" );
        self setoffhandsecondaryclass( "grenade_smoke_mortar_strike_lb" );
        self _meth_8349( "grenade_smoke_mortar_strike_rb" );
        self giveweapon( "grenade_smoke_mortar_strike_lb" );
        self giveweapon( "grenade_smoke_mortar_strike_rb" );
        self setweaponammostock( "grenade_smoke_mortar_strike_lb", 1 );
        self setweaponammostock( "grenade_smoke_mortar_strike_rb", 1 );
        self setweaponammostock( "grenade_smoke_mortar_strike_sp", 1 );
        self switchtoweapon( "grenade_smoke_mortar_strike_sp" );
    }
    else
    {
        self takeweapon( "grenade_smoke_mortar_strike_sp" );
        self takeweapon( "grenade_smoke_mortar_strike_lb" );
        self takeweapon( "grenade_smoke_mortar_strike_rb" );

        if ( isdefined( self._id_644E._id_76E8 ) && self._id_644E._id_76E8 != "none" )
        {
            self setoffhandsecondaryclass( self._id_644E._id_76E8 );
            self giveweapon( self._id_644E._id_76E8 );
            self setweaponammostock( self._id_644E._id_76E8, self._id_644E._id_76E9 );
        }

        if ( isdefined( self._id_644E._id_76DF ) && self._id_644E._id_76DF != "none" )
        {
            self _meth_8349( self._id_644E._id_76DF );
            self giveweapon( self._id_644E._id_76DF );
            self setweaponammostock( self._id_644E._id_76DF, self._id_644E._id_76E0 );
        }
    }
}

_id_6451()
{
    self notify( "mortar_strike_interrupt_listener" );
    self endon( "mortar_strike_interrupt_listener" );
    self endon( "death" );
    level.player _meth_82E1( "weap_switch_interrupt", "+weapnext" );

    while ( self getcurrentweapon() == self._id_644E._id_76ED )
        waitframe();

    wait 0.5;
    self _meth_8327();

    for (;;)
    {
        common_scripts\utility::_id_A70A( "weapon_change", "weap_switch_interrupt" );

        if ( self getcurrentweapon() == "medkit_sp" || self getcurrentweapon() == "medkit_quick_sp" )
        {
            wait 2;
            continue;
        }

        wait 0.25;
        self notify( "mortar_strike_interrupt" );
    }
}

_id_6453()
{
    self notify( "mortar_strike_right_trigger_listener" );
    self endon( "mortar_strike_right_trigger_listener" );
    self endon( "death" );
    level.player _meth_82E1( "rt_grenade_press", "+attack" );
    level.player _meth_82E1( "rt_grenade_release", "-attack" );
    level.player waittill( "rt_grenade_press" );
    level.player._id_3633 = 0;
    level.player waittill( "rt_grenade_release" );
    level.player._id_3633 = 1;
}

_id_1E60()
{
    level.player endon( "remove_mortar_strike" );
    self waittill( "explode" );
    wait 2;

    if ( !isdefined( level._id_7AFD ) )
        level._id_7AFD = 0;

    if ( !isdefined( level._id_7AFC ) )
        level._id_7AFC = gettime();

    level._id_7AFD++;
    _func_0F6( self.origin, "script_morale_mortar_toss_used: mortar_toss_used %d, mortar_toss_time_available %d", level._id_7AFD, int( ( gettime() - level._id_7AFC ) / 1000 ) );
    level.player._id_644E._id_645A = [];
    var_0 = _id_0321::_id_44C6( "morale_mortar_strike_origin" );

    for ( var_1 = 0; var_1 < 3; var_1++ )
    {
        switch ( var_1 )
        {
            case 0:
                var_2 = "mortar_strike_projectile_sp";
                break;
            case 1:
                var_2 = "mortar_strike_projectile_2nd_sp";
                break;
            case 2:
                var_2 = "mortar_strike_projectile_3rd_sp";
                break;
            default:
                var_2 = "";
        }

        if ( isdefined( var_0 ) )
        {
            level.player._id_644E._id_645A[level.player._id_644E._id_645A.size] = _func_1B6( var_2, var_0.origin, ( self.origin[0] + _func_0A5( -126, 126 ), self.origin[1] + _func_0A5( -126, 126 ), self.origin[2] ), 3, 4000, level.player );
            _id_0363::_id_8D74( "moral_mortar_incoming" );
        }
        else
            level.player._id_644E._id_645A[level.player._id_644E._id_645A.size] = _func_1B6( var_2, ( self.origin[0], self.origin[1], 4000 ), ( self.origin[0] + _func_0A5( -126, 126 ), self.origin[1] + _func_0A5( -126, 126 ), self.origin[2] ), 3, 4000, level.player );

        wait 0.5;
    }
}

_id_7B91()
{
    if ( isdefined( level._id_0B48 ) )
        level._id_0B48 _id_02DC::_id_4841();
}

_id_0D9E()
{
    var_0 = level.player getweaponlistall();

    foreach ( var_2 in var_0 )
    {
        if ( issubstr( var_2, "grenade" ) || issubstr( var_2, "flamethrower" ) || _id_0321::_id_5670( var_2 ) )
            continue;

        if ( level.player _meth_8655( var_2 ) != 0 )
            return 0;
    }

    return 1;
}

_id_486D()
{
    if ( level.player getcurrentweapon() == "grenade_smoke_mortar_strike_sp" )
    {
        if ( level.player._id_644E._id_76E0 != 4 )
            return 0;

        if ( level.player._id_644E._id_76E9 != 4 )
            return 0;
    }
    else
    {
        foreach ( var_1 in level.player _meth_82D1() )
        {
            if ( var_1 != "medkit_sp" && level.player _meth_8655( var_1 ) != 0 )
                return 0;
        }
    }

    return 1;
}

_id_476B( var_0 )
{
    if ( var_0 == "ammo" )
    {
        if ( !isdefined( level._id_7AF7 ) )
            level._id_7AF7 = 0;

        if ( !isdefined( level._id_7AF6 ) )
            level._id_7AF6 = gettime();

        level._id_7AF7++;
        _func_0F6( self.origin, "script_morale_ammo_toss_used: ammo_toss_used %d, ammo_toss_time_available %d", level._id_7AF7, int( ( gettime() - level._id_7AF6 ) / 1000 ) );

        if ( 1 )
        {
            var_1 = level.player getweaponlistall();

            foreach ( var_3 in var_1 )
            {
                if ( issubstr( var_3, "grenade" ) || issubstr( var_3, "flamethrower" ) || _id_0321::_id_5670( var_3 ) )
                    continue;

                var_4 = _func_1D5( var_3 );
                var_5 = _func_1A3( var_3 );

                if ( issubstr( var_3, "mg42" ) || issubstr( var_3, "m1919" ) )
                    var_6 = 2;
                else
                    var_6 = 6;

                level.player setweaponammostock( var_3, level.player getweaponammostock( var_3 ) + var_5 * var_6 );
            }

            if ( level.player getcurrentweapon() == "grenade_smoke_mortar_strike_sp" )
            {
                var_3 = level.player._id_644E._id_76ED;
                var_5 = _func_1A3( var_3 );

                if ( issubstr( var_3, "mg42" ) || issubstr( var_3, "m1919" ) )
                    var_6 = 2;
                else
                    var_6 = 6;

                level.player setweaponammostock( var_3, level.player getweaponammostock( var_3 ) + var_5 * var_6 );
            }
        }

        var_8 = level.player _meth_820E( "ach_praiseAndPass" );

        if ( var_8 < 20 )
        {
            level.player _meth_820F( "ach_praiseAndPass", var_8 + 1 );

            if ( var_8 + 1 >= 20 )
            {
                _id_0321::_id_476F( "AMMO_TOSS" );
                return;
            }

            return;
        }
    }
    else if ( var_0 == "medkit" )
    {
        if ( !isdefined( level._id_7AFB ) )
            level._id_7AFB = 0;

        if ( !isdefined( level._id_7AFA ) )
            level._id_7AFA = gettime();

        level._id_7AFB++;
        _func_0F6( self.origin, "script_morale_medkit_toss_used: medkit_toss_used %d, medkit_toss_time_available %d", level._id_7AFB, int( ( gettime() - level._id_7AFA ) / 1000 ) );
        var_9 = 1;

        if ( self _meth_82AA( "specialty_moraleveteran", 1 ) )
            var_9 = var_9 * 2;

        _id_02E5::_id_094D( var_9 );
        var_8 = level.player _meth_820E( "ach_friendInNeed" );

        if ( var_8 < 30 )
        {
            level.player _meth_820F( "ach_friendInNeed", var_8 + 1 );

            if ( var_8 + 1 >= 30 )
            {
                _id_0321::_id_476F( "MEDKIT_TOSS" );
                return;
            }

            return;
        }
    }
    else if ( var_0 == "mortar_strike" )
        thread _id_7F66();
    else if ( var_0 == "grenade" )
    {
        if ( !isdefined( level._id_7AF9 ) )
            level._id_7AF9 = 0;

        if ( !isdefined( level._id_7AF8 ) )
            level._id_7AF8 = gettime();

        level._id_7AF9++;
        _func_0F6( self.origin, "script_morale_grenade_toss_used: grenade_toss_used %d, grenade_toss_time_available %d", level._id_7AF9, int( ( gettime() - level._id_7AF8 ) / 1000 ) );

        if ( level.player getcurrentweapon() == "grenade_smoke_mortar_strike_sp" )
        {
            level.player._id_644E._id_76E0 = 4;
            level.player._id_644E._id_76E9 = 4;
        }
        else
        {
            foreach ( var_11 in level.player _meth_82D1() )
            {
                if ( self _meth_82AA( "specialty_moraleveteran", 1 ) )
                {
                    level.player setweaponammostock( var_11, level.player getweaponammostock( var_11 ) + 8 );
                    continue;
                }

                level.player setweaponammostock( var_11, level.player getweaponammostock( var_11 ) + 4 );
            }
        }

        var_8 = level.player _meth_820E( "ach_schoolOfHardKnocks" );

        if ( var_8 < 25 )
        {
            level.player _meth_820F( "ach_schoolOfHardKnocks", var_8 + 1 );

            if ( var_8 + 1 >= 15 )
                _id_0321::_id_476F( "GRENADE_TOSS" );
        }
    }
}

_id_0F4D( var_0 )
{
    var_1 = _func_0CB( "axis" );
    var_2 = common_scripts\utility::_id_40B0( var_0, var_1, undefined, 8, level._id_6452 );

    if ( var_2.size != 0 )
        return 1;

    return 0;
}

_id_59ED( var_0 )
{
    switch ( var_0 )
    {
        case "medkit":
            thread _id_02DC::_id_718E( _id_02DC::_id_4221() );
            break;
        case "ammo":
            thread _id_02DC::_id_718E( _id_02DC::_id_421B() );
            break;
        case "grenade":
            thread _id_02DC::_id_718E( _id_02DC::_id_421E() );
            break;
        case "mortar_strike":
            thread _id_02DC::_id_718E( _id_02DC::_id_4222() );
            break;
        default:
    }
}
