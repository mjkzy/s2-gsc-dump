// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    level.player _meth_8663( var_0 );
    level.player._id_3652 = 1;

    if ( var_0 >= 0 )
        level.player _id_094D( var_0 );

    level.player thread _id_4A50();
    _id_23BD();
}

main()
{
    precachemodel( "usa_health_med_01" );
    precachemodel( "usa_health_med_01_obj" );
    precachemodel( "ger_health_med_01" );
    precachemodel( "ger_health_med_01_obj" );
    precachemodel( "usa_health_large_01" );
    precachemodel( "usa_health_large_01_obj" );
    precachemodel( "ger_health_large_01" );
    precachemodel( "ger_health_large_01_obj" );
    level.player common_scripts\utility::_id_3799( "medkit_remove_red_overlay_on_use" );
    level._id_ACCD = [ "heydanielsigotanaidkit", "firstaidkitoverhere", "gotanaidkitforya", "firstaidkitreadytogo", "gotyouraidkitbuddy" ];
    level._id_7C60 = level._id_ACCD;
    level._id_ACCC = 0;
    level.player _id_0321::_id_85BD( "medkit_sp", 1 );
    level.player _id_0321::_id_85BD( "medkit_quick_sp", 1 );
    level._id_60C9 = [];
    precachemodel( "usa_health_med_01" );
    precachemodel( "ger_health_med_01" );

    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        _func_0C8( "5184", 1.0 );
        setdvarifuninitialized( "medkit_debug", 0 );
        level.player thread _id_A8A0();
        level.player thread _id_A8BA();
        thread _id_60C3();
        thread _id_60C7();
    }
}

_id_4389()
{
    if ( !isdefined( level.player._id_9AC6 ) )
    {
        var_0 = 1.0;

        if ( level.player _meth_82AA( "specialty_toughness3", 1 ) )
            var_0 = getdvarfloat( "4973", 1.0 );
        else if ( level.player _meth_82AA( "specialty_toughness2", 1 ) )
            var_0 = getdvarfloat( "1192", 1.0 );
        else if ( level.player _meth_82AA( "specialty_toughness1", 1 ) )
            var_0 = getdvarfloat( "1309", 1.0 );

        level.player._id_9AC6 = var_0;
    }

    return level.player._id_9AC6;
}

_id_85A7( var_0 )
{
    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        var_1 = 1.0;

        if ( var_0 == "specialty_toughness3" )
            var_1 = getdvarfloat( "4973", 1.0 );
        else if ( var_0 == "specialty_toughness2" )
            var_1 = getdvarfloat( "1192", 1.0 );
        else if ( var_0 == "specialty_toughness1" )
            var_1 = getdvarfloat( "1309", 1.0 );

        level.player._id_9AC6 = var_1;
        var_2 = level.player.health / level.player.maxhealth;
        level.player.maxhealth = int( 100 * var_1 );
        level.player _meth_8058( var_2 );
        _func_327( &"update_health_perk", 1, var_1 );
    }
}

_id_A04F()
{
    var_0 = level.player.health / level.player.maxhealth;
    level.player.maxhealth = 100;
    level.player _meth_8058( var_0 );
}

_id_60C7()
{
    for (;;)
    {
        level.player common_scripts\utility::_id_A70A( "medkit_used", "medkit_received" );
        level._id_60C9 = common_scripts\utility::_id_0FA0( level._id_60C9 );

        foreach ( var_1 in level._id_60C9 )
        {
            if ( level.player _id_60CA() )
            {
                var_2 = var_1 _id_4211( 0 );

                if ( var_1.model != var_2 )
                    var_1 setmodel( var_2 );

                continue;
            }

            var_2 = var_1 _id_4211( 1 );

            if ( var_1.model != var_2 )
                var_1 setmodel( var_2 );
        }
    }
}

_id_3480( var_0, var_1 )
{
    var_2 = spawn( "script_model", ( 0, 0, 0 ) );

    if ( !_func_296( var_0 ) )
    {
        var_3 = var_0.origin;
        var_2 setmodel( var_0.model );
    }
    else
        var_3 = common_scripts\utility::_id_348B( var_0, 32 );

    var_4 = spawn( "trigger_radius", var_3, 0, 32, 32 );
    var_2.origin = var_3;

    if ( !isdefined( var_1 ) )
    {
        if ( isdefined( self.model ) )
        {
            if ( issubstr( self.model, "ger_" ) )
                var_1 = "axis";
            else if ( issubstr( self.model, "usa_" ) )
                var_1 = "allies";
        }

        if ( !isdefined( var_1 ) )
        {

        }
    }

    var_2 setmodel( var_2 _id_4211( 0, var_1 ) );
    var_2.targetname = "_dyn_dropped_medkit";

    if ( !_func_296( var_0 ) )
    {
        if ( getdvarint( "medkit_debug", 0 ) == 1 )
            var_2 common_scripts\utility::_id_7716( "asdf", ( 0, 0, 0 ), "*", ( 1, 0, 0 ) );

        var_5 = var_0.angles;
        var_0 delete();
    }
    else
    {
        if ( getdvarint( "medkit_debug", 0 ) == 1 )
            var_2 common_scripts\utility::_id_7716( "asdf", ( 0, 0, 0 ), "*", ( 0, 0, 1 ) );

        var_6 = bullettrace( var_3 + ( 0, 0, 10 ), var_3 - ( 0, 0, 1000 ), 0, var_2, 0 );
        var_7 = vectornormalize( var_6["normal"] );
        var_5 = vectortoangles( var_7 );
        var_5 = _func_110( ( 0, 0, 0 ), var_5 );
        var_5 = var_5 + ( 90, 0, 0 );
    }

    var_2.angles = var_5;
    var_2 _meth_805C();
    wait 0.5;

    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        var_2 _meth_805B();

        if ( getdvarint( "disable_medkit_outline" ) == 0 )
            var_2 setmodel( var_2 _id_4211( 1 ) );

        level.player thread _id_A89F( var_2, var_4 );
    }
}

_id_094D( var_0 )
{
    var_1 = 4;

    if ( self _meth_82AA( "specialty_medic1", 1 ) )
        var_1 = var_1 + getdvarint( "2491", 0 );

    var_2 = level.player _meth_844A( "ui_player_medkits" );
    var_3 = var_2 + var_0;

    if ( var_3 > var_1 )
        var_3 = var_1;

    level.player _meth_82FF( "ui_player_medkits", var_3 );
    level.player _meth_8663( var_3 );

    if ( !isdefined( level._id_7B0D ) )
        level._id_7B0D = 0;

    level._id_7B0D++;
    _func_0F6( self.origin, "script_player_medkit_picked_up: player_num_medkits %d, player_num_medkits_acquired %d", self _meth_8662(), level._id_7B0D );
    level.player notify( "medkit_received" );

    if ( var_2 <= 0 && common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
        _id_02BA::_id_95C7();
}

_id_853D( var_0 )
{
    var_1 = 4;

    if ( self _meth_82AA( "specialty_medic1", 1 ) )
        var_1 = var_1 + getdvarint( "2491", 0 );

    var_2 = var_0;

    if ( var_2 > var_1 )
        var_2 = var_1;

    level.player _meth_82FF( "ui_player_medkits", var_2 );
    level.player _meth_8663( var_2 );
}

_id_84CE( var_0 )
{
    var_1 = "ui_player_medkit_delay";
    _func_032( var_1, var_0 );
}

_id_84CF()
{
    var_0 = 2;

    if ( level.player _meth_82AA( "specialty_medic2", 1 ) )
        var_0 = 2;

    _id_84CE( var_0 * 1000 );
    var_1 = "ui_heal_prediction_amount";

    if ( getdvarint( "e3_medkit_heal_full", 0 ) == 1 )
        _func_032( var_1, 1.0 );
    else
    {
        var_2 = 1.0;

        if ( level.player _meth_82AA( "specialty_medic3", 1 ) )
            var_2 = getdvarfloat( "1858", 1.0 );

        var_3 = 50 * var_2;
        _func_032( var_1, _func_0AF( 1.0, var_3 / level.player.maxhealth ) );
    }
}

_id_23BD( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    _id_84CE( var_0 );
    level.player _meth_82FF( "ui_prevwep_reserve_ammo", -1 );
}

_id_25A1()
{
    level.player endon( "medkit_interrupt" );
    var_0 = self _meth_844A( "ui_player_medkits" );

    if ( var_0 > 0 )
    {
        level.player _meth_8304( 0 );
        level.player _meth_8308( 0 );
        level.player _meth_8307( 0 );
        level.player _meth_812B( 0 );
        level.player _meth_8331();
        var_1 = level.player getcurrentweapon();

        if ( var_1 == "none" )
        {
            foreach ( var_3 in level.player getweaponlistprimaries() )
            {
                if ( level.player getammocount( var_3 ) != 0 )
                {
                    var_1 = var_3;
                    break;
                }
            }
        }

        if ( var_1 == "none" )
            var_1 = level.player getweaponlistprimaries()[0];

        if ( _id_02AA::_id_4212() == "PLAYER_DISMOUNTS_TURRET" && _id_028D::_id_5855() )
        {
            if ( isdefined( level.player._id_A99F ) )
                var_1 = level.player._id_A99F;
        }

        level.player._id_A99E = var_1;

        if ( !isdefined( var_1 ) )
            var_1 = "none";

        if ( var_1 == "s2_usa_pole_charge" || issubstr( var_1, "mg42" ) || issubstr( var_1, "m1919" ) )
            thread _id_4C05( var_1, 1 );
        else
            thread _id_4C05( var_1 );

        if ( isdefined( var_1 ) && var_1 != "none" )
            thread _id_A9F5( var_1 );

        _id_0363::_id_8D74( "plr_health_pack_use" );
        var_5 = "medkit_sp";
        var_6 = 2;

        if ( level.player _meth_82AA( "specialty_medic2", 1 ) )
        {
            var_5 = "medkit_quick_sp";
            var_6 = 2;
        }

        level.player giveweapon( var_5 );
        level.player switchtoweapon( var_5 );
        level.player notify( "medkit_heal_start" );
        _id_84CF();
        wait( var_6 );

        while ( isdefined( level.player _meth_85C2() ) )
            waitframe();

        _id_23BD( 1 );
        thread _id_7139();

        if ( isdefined( var_1 ) && var_1 != "none" )
            level.player switchtoweapon( var_1 );

        if ( isdefined( var_1 ) && ( var_1 == "grenade_smoke_marker_usa" || var_1 == "grenade_smoke_marker_usa_marigny" ) )
        {
            var_7 = level.player _meth_82D4( "primary" );

            if ( isdefined( var_7 ) && isdefined( var_7[0] ) )
                level.player switchtoweapon( var_7[0] );
        }

        level.player takeweapon( var_5 );
        level.player notify( "medkit_heal_complete" );
        level.player _meth_8304( 1 );
        level.player _meth_8308( 1 );
        level.player _meth_8307( 1 );
        level.player _meth_812B( 1 );
        level.player _meth_8332();

        if ( level.player._id_3652 && ( !isdefined( level.player._id_3633 ) || level.player._id_3633 ) )
            level.player _meth_8323();

        level.player common_scripts\utility::_id_379A( "medkit_remove_red_overlay_on_use" );
        var_8 = 1.0;

        if ( getdvarint( "e3_medkit_heal_full", 0 ) == 0 )
        {
            var_9 = 1.0;

            if ( level.player _meth_82AA( "specialty_medic3", 1 ) )
                var_9 = getdvarfloat( "1858", 1.0 );

            var_10 = var_9 * 50;
            var_11 = var_10 + level.player.health;
            var_8 = _func_0AF( 1.0, var_11 / level.player.maxhealth );
        }

        level.player _meth_8058( var_8 );
        var_0 = self _meth_844A( "ui_player_medkits" );
        var_0 = var_0 - 1;
        self _meth_82FF( "ui_player_medkits", var_0 );
        level.player _meth_8663( var_0 );
        _id_031D::_id_7430( "MEDKIT_USED" );

        if ( !isdefined( level._id_7B0E ) )
            level._id_7B0E = 0;

        level._id_7B0E++;
        _func_0F6( self.origin, "script_player_medkit_used_position: player_num_medkits %d, player_num_medkits_used %d", self _meth_8662(), level._id_7B0E );
        level.player notify( "medkit_used" );
        level.player._id_A99E = undefined;
    }
}

_id_7139()
{
    var_0 = 1;
    var_1 = newhudelem();
    var_1.x = 0;
    var_1.y = 0;
    var_1._id_00C6 = "fullscreen";
    var_1._id_01CA = "fullscreen";
    var_1 setshader( "combathigh_overlay", 640, 480 );
    var_1.alpha = 1;
    var_1 fadeovertime( var_0 );
    var_1.alpha = 0;
    wait( var_0 );
    var_1 destroy();
}

_id_215C( var_0 )
{
    level.player notify( "end_check_for_button_release" );
    level.player endon( "end_check_for_button_release" );
    level.player waittill( var_0 );
    level.player._id_60C4 = 1;
}

_id_723C()
{
    if ( isdefined( level.player._id_3633 ) && !level.player._id_3633 )
        return 0;

    return 1;
}

_id_3EFC()
{
    if ( level.player _meth_8076() >= 1.0 )
    {
        _id_83D5();
        return 1;
    }

    return 0;
}

_id_A8A0()
{
    level.player endon( "death" );

    if ( 0 )
    {
        level.player _meth_82E1( "medkit_use_y_start", "+weapnext" );
        level.player _meth_82E1( "medkit_stop_use_y_start", "-weapnext" );
        var_0 = 0.0;

        for (;;)
        {
            level.player waittill( "medkit_use_y_start" );
            level.player._id_60C4 = 0;
            thread _id_215C( "medkit_stop_use_y_start" );

            while ( !level.player._id_60C4 && var_0 < 0.5 )
            {
                var_0 = var_0 + 0.05;
                waitframe();
            }

            if ( var_0 >= 0.5 )
            {
                if ( _id_4251() > 0 )
                {
                    if ( !level.player _id_723C() )
                    {
                        var_0 = 0.0;
                        continue;
                    }

                    var_1 = 0;
                    var_0 = 0.0;
                    level.player _id_25A1();
                }
                else if ( !isdefined( level.player._id_3633 ) || isdefined( level.player._id_3633 ) && level.player._id_3633 )
                    _id_83D6();

                while ( !level.player._id_60C4 )
                    waitframe();
            }

            level.player notify( "medkit_stop_use_y_start" );
            level.player._id_60C4 = undefined;
        }
    }
    else
    {
        level.player _meth_82E1( "medkit_use_dpad_right", "+actionslot 4" );
        level.player _meth_82E1( "medkit_stop_use_dpad_right", "-actionslot 4" );

        for (;;)
        {
            level.player waittill( "medkit_use_dpad_right" );
            level.player._id_60C4 = 0;
            thread _id_215C( "medkit_stop_use_dpad_right" );

            if ( _id_4251() > 0 )
            {
                if ( !level.player _id_723C() || _id_3EFC() )
                    continue;

                if ( level.player _meth_83B2() )
                    continue;

                var_1 = 0;
                level.player _id_25A1();
            }
            else if ( !isdefined( level.player._id_3633 ) || isdefined( level.player._id_3633 ) && level.player._id_3633 )
                _id_83D6();

            while ( !level.player._id_60C4 )
                waitframe();

            level.player._id_60C4 = undefined;
            wait 0.5;
        }
    }
}

_id_83D6()
{
    _func_226( &"player_no_medkits_flash" );
}

_id_83D5()
{
    _func_226( &"player_full_health_medkit_attempt" );
}

_id_A89F( var_0, var_1 )
{
    if ( getdvarint( "2357", 1 ) == 0 )
        return;

    var_2 = 0;

    while ( isdefined( var_1 ) )
    {
        level._id_60C9[level._id_60C9.size] = var_0;
        var_1 waittill( "trigger" );

        if ( !_id_60CA() )
        {
            _id_094D( 1 );
            _id_0363::_id_8D74( "plr_health_pack_pickedup" );
            _id_031D::_id_7430( "MEDKIT_PICKED_UP" );
            level._id_60C9 = common_scripts\utility::_id_0F93( level._id_60C9, var_0 );
            var_0 delete();
            var_1 delete();
        }
    }
}

_id_4211( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
    {
        if ( issubstr( self.model, "usa" ) )
            var_1 = "usa";
        else
            var_1 = "ger";
    }
    else if ( var_1 == "axis" )
        var_1 = "ger";
    else
        var_1 = "usa";

    if ( !var_0 )
    {
        if ( var_1 == "usa" )
        {
            if ( issubstr( self.model, "large" ) )
                return "usa_health_large_01";
            else
                return "usa_health_med_01";
        }
        else if ( issubstr( self.model, "large" ) )
            return "ger_health_large_01";
        else
            return "ger_health_med_01";
    }
    else if ( var_1 == "usa" )
    {
        if ( issubstr( self.model, "large" ) )
            return "usa_health_large_01_obj";
        else
            return "usa_health_med_01_obj";
    }
    else if ( issubstr( self.model, "large" ) )
        return "ger_health_large_01_obj";
    else
        return "ger_health_med_01_obj";
}

_id_4251()
{
    return self _meth_844A( "ui_player_medkits" );
}

_id_8B40()
{
    if ( isdefined( self._id_81FC ) && int( self._id_81FC ) == 0 || isdefined( self._id_7E7F ) )
        return 0;

    var_0 = getentarray( "_dyn_dropped_medkit", "targetname" );
    var_1 = _id_0321::_id_43E3( level.player.origin, var_0, 512 );
    var_2 = _id_0321::_id_43E3( self.origin, var_1, 64 );

    if ( var_2.size > 0 )
        return 0;

    var_3 = 1.0;

    if ( level.player _meth_82AA( "specialty_medic3", 1 ) )
        var_3 = getdvarfloat( "1858", 1.0 );

    var_4 = 4;

    if ( level.player _meth_82AA( "specialty_medic1", 1 ) )
        var_4 = var_4 + getdvarint( "2491", 0 );

    var_5 = ( 1 - level.player _meth_8076() ) / _func_0AF( 1.0, var_3 * 50 / level.player.maxhealth ) + ( var_4 - level.player _id_4251() );
    var_6 = 10;

    if ( var_5 > 0 )
        var_6 = _func_2CA( 50, 10, level.player _id_4251() / var_5 );

    if ( var_1.size > 0 && var_5 > 0 )
        var_6 = var_6 - 50 * ( var_1.size / var_5 );

    var_7 = distance( self.origin, level.player.origin );

    if ( var_7 > 512 )
        var_6 = var_6 - 50 * ( var_7 - 512 ) / 1536;

    if ( randomint( 100 ) <= var_6 )
        return 1;
    else
        return 0;
}

_id_60CA()
{
    var_0 = 4;

    if ( self _meth_844A( "ui_player_medkits" ) == var_0 )
        return 1;
    else
        return 0;
}

_id_4C05( var_0, var_1 )
{
    level.player endon( "death" );
    level.player endon( "medkit_heal_complete" );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    level.player _meth_82E1( "smoke_interrupt", "+smoke" );
    level.player _meth_82E1( "frag_interrupt", "+frag" );
    level.player _meth_82E1( "weap_switch_interrupt", "+weapnext" );
    level.player _meth_82E1( "melee_interrupt", "+melee_zoom" );
    var_2 = [ "smoke_interrupt", "frag_interrupt", "weap_switch_interrupt", "melee_interrupt", "throwback_interrupt", "morale_tier_1_used", "morale_tier_2_used", "dog_attack", "nextmission_interrupt" ];
    var_3 = level.player common_scripts\utility::_id_A712( var_2 );

    if ( isdefined( var_0 ) && var_0 != "none" )
    {
        switch ( var_3 )
        {
            case "throwback_interrupt":
            case "frag_interrupt":
            case "smoke_interrupt":
                level.player _meth_831B( var_0 );
                break;
            case "nextmission_interrupt":
                level.player _meth_831B( var_0 );
                break;
            case "melee_interrupt":
                level.player _meth_831B( var_0 );
                break;
            case "morale_tier_2_used":
            case "morale_tier_1_used":
                level.player _meth_831B( var_0 );
                break;
            case "dog_attack":
                wait 0.4;
                level.player _meth_831B( var_0 );
            case "weap_switch_interrupt":
                if ( level.player _meth_8126() || var_1 )
                    level.player _meth_831B( var_0 );
            default:
                break;
        }
    }

    level.player notify( "medkit_interrupt" );
    level notify( "aud_stop_medkit_sfx" );
    level.player _meth_8304( 1 );
    level.player _meth_8308( 1 );
    level.player _meth_8307( 1 );
    level.player _meth_812B( 1 );
    level.player _meth_8332();
    _id_23BD( -1 );
}

_id_844F( var_0 )
{
    var_1 = undefined;

    if ( isdefined( level.player._id_60C5 ) )
        var_1 = level.player._id_60C5;
    else
        var_1 = 1.0;

    var_2 = getdvarfloat( "5184" );
    var_3 = 1.0 * var_0 * var_1;

    if ( var_2 != var_3 )
        _func_0C8( "5184", var_3 );
}

_id_8450( var_0 )
{
    level.player._id_60C5 = var_0;
}

_id_92E7()
{
    level.player endon( "death" );
    var_0 = _id_02DC::_id_443E( _id_02DC::_id_4221() );

    while ( isdefined( var_0 ) && _id_02DC::_id_4BAE() && !_id_60CA() )
    {
        while ( level._id_ACCC )
            wait 1;

        if ( isdefined( var_0 ) )
        {
            var_1 = common_scripts\utility::random( level._id_7C60 );
            level._id_7C60 = common_scripts\utility::_id_0F93( level._id_7C60, var_1 );
            var_0 _id_02A8::_id_2A56( var_1, self.team == "allies" );

            if ( level._id_7C60.size == 0 )
                level._id_7C60 = level._id_ACCD;
        }

        wait( _id_4481() );
    }
}

_id_A8BA()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "start_overlay_pulse" );

        if ( _id_02DC::_id_4BAE() && !_id_60CA() )
        {
            level._id_ACCC = 1;
            var_0 = _id_02DC::_id_443E( _id_02DC::_id_4221() );

            if ( isdefined( var_0 ) )
            {
                var_1 = common_scripts\utility::random( level._id_7C60 );
                level._id_7C60 = common_scripts\utility::_id_0F93( level._id_7C60, var_1 );
                var_0 _id_02A8::_id_2A56( var_1, self.team == "allies" );

                if ( level._id_7C60.size == 0 )
                    level._id_7C60 = level._id_ACCD;
            }

            wait 5;
            level._id_ACCC = 0;
        }
    }
}

_id_4481()
{
    var_0 = 0;

    switch ( level.player _meth_8662() )
    {
        case 0:
            var_0 = _func_0A5( 15, 20 );
            break;
        case 1:
            var_0 = _func_0A5( 25, 35 );
            break;
        case 2:
            var_0 = _func_0A5( 45, 55 );
            break;
        case 3:
            var_0 = _func_0A5( 65, 75 );
            break;
        default:
            var_0 = 1;
    }

    return var_0;
}

_id_60C3()
{
    var_0 = 0;

    if ( common_scripts\utility::_id_3C83( "flag_medkit_and_min_health_respawn_watcher" ) )
        common_scripts\utility::_id_3C9F( "flag_medkit_and_min_health_respawn_watcher" );

    for (;;)
    {
        if ( _func_078() )
        {
            if ( !var_0 && _id_55B6() )
            {
                var_1 = _id_4389();
                _func_327( &"update_health_perk", 1, var_1 );
                var_0 = 1;

                if ( level.player _meth_8076() < 0.5 && level.player _meth_8662() == 0 )
                    level.player _id_094D( 1 );

                if ( level.player _meth_8076() < level.player._id_489A._id_6200 )
                {
                    level.player _meth_8058( level.player._id_489A._id_6200 );
                    level.player common_scripts\utility::_id_379A( "medkit_remove_red_overlay_on_use" );
                }
            }
        }
        else if ( var_0 )
            var_0 = 0;

        waitframe();
    }
}

_id_A9F5( var_0 )
{
    level.player endon( "death" );
    level.player endon( "medkit_heal_complete" );
    level.player endon( "medkit_interrupt" );

    for (;;)
    {
        var_1 = level.player getweaponammostock( var_0 );
        level.player _meth_82FF( "ui_prevwep_reserve_ammo", var_1 );
        waitframe();
    }
}

_id_4A50()
{
    for (;;)
    {
        if ( _func_078() )
        {
            _id_23BD();
            wait 2;
            continue;
        }

        waitframe();
    }
}

_id_2F4C()
{
    level.player _id_853D( 0 );
    level._id_60C8 = 0;
}

_id_3632()
{
    level._id_60C8 = 1;
}

_id_55B6()
{
    if ( isdefined( level._id_60C8 ) && !level._id_60C8 )
        return 0;

    return 1;
}
