// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8DB7( var_0 )
{
    return _id_77E2();
}

_id_8DB4( var_0 )
{
    var_1 = _id_77D8();

    if ( !isdefined( var_1 ) )
    {
        _id_77E2();
        var_1 = _id_77D8();
    }

    return var_1 _id_77D5( var_0 );
}

_id_8DBB( var_0 )
{
    var_1 = _id_77D8();
    return var_1 _id_77EC( var_0 );
}

_id_8DBA( var_0 )
{
    var_1 = _id_77D8();
    return var_1 _id_77E9( var_0 );
}

_id_8DB6( var_0 )
{
    var_1 = _id_77D8();
    return var_1 _id_77D7( var_0 );
}

_id_8DB5( var_0 )
{
    var_1 = _id_77D8();
    return var_1 _id_77D6( var_0 );
}

_id_8DBE( var_0 )
{
    var_1 = _id_0359::_id_1225( 1, var_0 );
    var_2 = _id_0359::_id_1225( 4 );
    var_3 = _id_0359::_id_1225( 70 );
    var_4 = _id_77D8();
    var_4._id_619F = var_1;
    var_4._id_61A0 = var_3 * ( var_1 - 1 ) / var_2;
}

_id_8DBF( var_0 )
{
    var_1 = _id_0359::_id_1225( 1, var_0 );
    var_2 = _id_77D8();
    var_2._id_61B6 = var_1;
}

_id_8DBC( var_0 )
{
    var_1 = _id_0359::_id_1225( 4, var_0 );
    var_2 = _id_77D8();
    var_2._id_6045 = var_1;
}

_id_8DBD( var_0 )
{
    var_1 = _id_0359::_id_1225( 2, var_0 );
    var_2 = _id_77D8();
    var_2._id_6066 = var_1;
}

_id_8DB9( var_0 )
{
    var_1 = _id_0359::_id_1225( "", var_0 );
    var_2 = _id_77D8();
    var_2._id_0BB7 = var_1;

    if ( var_1 == "_anna" )
        var_2._id_61A0 = 27;
    else
        var_2._id_61A0 = 17;
}

_id_8DB8( var_0 )
{
    var_1 = _id_77D8();
    return var_1 _id_77E7( var_0 );
}

_id_77E2()
{
    if ( !isdefined( level._id_071D._id_77C8 ) )
    {
        _id_037A::_id_8DB2();
        var_0 = spawnstruct();
        var_0._id_3655 = 0;
        var_0._id_601D = 0.875;
        var_0._id_1BBB = 0.7;
        var_0._id_945E = 0.7;
        var_0._id_92E5 = 1;
        var_0._id_3919 = 1;
        var_0._id_61A0 = 17;
        var_0._id_619F = 1;
        var_0._id_61B6 = 1;
        var_0._id_6045 = 4;
        var_0._id_6066 = 2;
        var_0._id_0BB7 = "";
        var_0._id_65CE = 0;
        var_0._id_65CF = 0;
        level._id_071D._id_77C8 = var_0;
    }
}

_id_77E3()
{

}

_id_77D2()
{
    _id_77E0( "Master Vol", self._id_601D );
    _id_77E0( "Startles", self._id_92E5 );
    _id_77E0( "Expletives", self._id_3919 );
    _id_77E0( "Mute", self._id_65CE );
    _id_77E0( "Mute RefCount", self._id_65CF );
}

_id_77D5( var_0 )
{
    if ( var_0 && !self._id_3655 )
    {
        _id_037A::_id_8DB0( 1 );
        _id_77EB();
    }
    else if ( !var_0 && self._id_3655 )
        _id_77EA();
}

_id_77EB()
{
    self endon( "disable" );
    self._id_3655 = 1;
    thread _id_77D0();
    thread _id_77E5();
    thread _id_77E4();
    thread _id_77E6();
    thread _id_77D9();
    thread _id_77DB();
    thread _id_77ED();
    thread _id_77D3();
    thread _id_77D4();
    thread _id_77DA();
    thread _id_77E1();
}

_id_77EA()
{
    self._id_3655 = 0;
    self notify( "disable" );
}

_id_77EC( var_0 )
{
    var_1 = _id_0359::_id_1225( 0.875, var_0 );
    self._id_601D = var_1;
}

_id_77E9( var_0 )
{
    var_1 = _id_0359::_id_1225( 0.7, var_0 );
    var_2 = _id_0359::_id_1225( 0.7, var_0 );
    self._id_1BBB = var_1;
    self._id_945E = var_2;
}

_id_77D7( var_0 )
{
    self._id_92E5 = var_0;
}

_id_77D6( var_0 )
{
    self._id_3919 = var_0;
}

_id_77E7( var_0 )
{
    if ( var_0 )
    {
        if ( self._id_65CF == 0 )
        {
            _id_035B::_id_626C( "mute_plr_vox" );
            self._id_65CE = 1;
        }

        self._id_65CF = self._id_65CF + 1;
    }
    else
    {
        self._id_65CF = self._id_65CF - 1;

        if ( self._id_65CF == 0 )
        {
            _id_035B::_id_6270( "mute_plr_vox" );
            self._id_65CE = 0;
        }
    }
}

_id_77D0()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = 4;
    var_1 = 17;
    var_2 = 70;
    var_3 = 0.1;
    var_4 = 0.01;
    var_5 = 0.9;
    var_6 = 0.5;
    var_7 = 1.0;
    var_8 = 0.8;
    var_9 = 0.05;
    var_10 = var_1;
    var_11 = var_2 - var_1;
    var_12 = 60 / var_2 * 1000;
    var_13 = 60 / var_1 * 1000;
    var_14 = var_13 - var_12;
    var_15 = var_13;
    var_16 = 0;
    var_17 = 50;
    var_18 = gettime();
    var_19 = var_18;
    level._id_7507 = 0;
    level._id_7505 = 0;
    var_20 = 100;
    var_21 = 0;
    var_22 = 0;
    var_23 = "";
    level._id_7503 = 1;
    level._id_7508 = undefined;
    level._id_7504 = 0;
    level._id_7506 = 0;
    var_24 = "pvx_vox_breath_notify";
    level._id_7509 = var_24 + _id_0363::_id_8D86();
    var_25 = var_10;
    var_26 = 0;
    var_27 = 0.5;
    var_28 = [ [ 0, 0.7 ], [ 15, 0.5 ], [ 33, 0.2 ], [ 100, 0.0 ] ];

    for (;;)
    {
        var_29 = _id_77D8();
        var_30 = var_29._id_0BB7;
        var_1 = var_29._id_61A0;
        var_31 = _id_037A::_id_8DB1( "snd_pm_health_percent" );
        var_32 = _id_037A::_id_8DB1( "snd_pm_stress_level" );
        var_20 = _id_0363::_id_8DE9( var_20, var_31, var_3, var_4 );

        if ( var_30 == "_anna" )
        {
            level._id_7505 = _id_0363::_id_8DE9( level._id_7505, var_32, var_5, var_7 );
            var_22 = level._id_7505;
        }
        else
        {
            level._id_7505 = _id_0363::_id_8DE9( level._id_7505, var_32, var_5, var_6 );
            var_22 = _id_037A::_id_8DB1( "snd_pm_fatigue" );
        }

        if ( var_20 != var_31 || level._id_7505 != var_32 || var_22 != var_21 )
        {
            var_10 = _id_77D1( var_1, var_11, var_20, level._id_7505, var_22 );
            var_15 = _id_77E8( var_10 );
            var_16 = ( var_10 - var_1 ) / var_11;
            var_21 = var_22;
        }

        var_33 = gettime();

        if ( level._id_7504 <= 0 && var_33 >= var_19 + level._id_7506 )
        {
            var_34 = var_33 - var_19;
            level._id_7506 = 0;
            level._id_7503 = !level._id_7503;
            self._id_5CAB = clamp( _func_0D5( var_0 * var_16 ), self._id_619F, self._id_6045 );
            var_35 = "_lev" + self._id_5CAB;

            if ( _id_0363::_id_8D1B( var_27 ) )
                var_23 = "plr_cough" + var_35;
            else
            {
                var_23 = "plr_breath" + var_35;

                if ( level._id_7503 )
                    var_36 = "_out";
                else
                    var_36 = "_in";

                var_23 = var_23 + var_36;
                var_23 = var_23 + "_stress";
                var_26 = self._id_945E;
            }

            var_26 = self._id_1BBB;

            if ( var_30 == "_anna" )
                var_37 = var_8;
            else
                var_37 = _id_0363::_id_8D72( var_20, var_28 );

            if ( level._id_7503 && _id_0363::_id_8D1B( var_37 + level._id_2687 ) && _func_344( var_23 ) )
            {
                level._id_7504 = 1;
                level._id_7506 = var_17;
            }
            else
            {
                var_35 = "_lev" + self._id_5CAB;
                var_23 = "plr_breath" + var_35;

                if ( level._id_7503 )
                    var_36 = "_out";
                else
                    var_36 = "_in";

                var_23 = var_23 + var_36;
                var_38 = _id_037A::_id_8DB1( "snd_pm_speed" );

                if ( var_10 >= var_25 && var_38 > 4.0 && _id_0363::_id_8D1B( level._id_7505 ) && _func_344( var_23 + "_stress" ) )
                {
                    var_23 = var_23 + "_stress";
                    var_26 = self._id_945E;
                }
            }

            var_25 = var_10;
            var_23 = var_23 + var_30;
            var_39 = var_15 / 2;
            var_40 = _func_0A5( -0.05, 0.05 ) * var_39;
            level notify( level._id_7509 );
            level._id_7509 = var_24 + _id_0363::_id_8D86();

            if ( _func_344( var_23 ) )
                level._id_7508 = _id_037C::_id_8D95( var_23, level._id_7509, 0.05, 0.1, var_26 * self._id_601D );

            if ( isdefined( level._id_7508._id_74D7 ) )
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );

            var_19 = max( var_33 - var_34 + var_39 + var_40, var_33 + 300 );
        }

        wait( var_9 );
    }
}

_id_77ED()
{
    level._id_92E4 = 0;
    var_0 = 0.7;
    var_1 = 0.25;
    var_2 = 0.9;
    var_3 = 0.9;
    var_4 = 0.1;
    var_5 = "";
    var_6 = "pvx_vox_breath_notify";
    var_7 = _id_77D8();

    for (;;)
    {
        if ( self._id_92E5 && level._id_7505 > level._id_7507 + 0.25 )
        {
            var_8 = level._id_7505 - level._id_7507;

            if ( var_7._id_0BB7 == "_anna" )
                level._id_92E4 = var_8;
            else if ( var_8 >= 0.5 || _id_0363::_id_8D1B( var_1 ) )
                level._id_92E4 = var_8;
        }

        level._id_7507 = level._id_7505;

        if ( level._id_92E4 && level._id_7504 < 3 )
        {
            level._id_7503 = 1;
            var_5 = "plr_startle";
            var_0 = var_2;

            if ( self._id_3919 && _id_0363::_id_8D1B( var_4 ) )
            {
                var_5 = "plr_expletive";
                var_0 = var_3;
            }

            var_9 = 3;

            if ( level._id_92E4 >= 0.5 )
                var_9 = 4;

            var_9 = _func_0AF( var_9, self._id_6066 );
            var_5 = var_5 + ( "_lev" + var_9 );
            var_5 = var_5 + var_7._id_0BB7;
            level._id_92E4 = 0;
            level._id_7504 = 3;
            level notify( level._id_7509 );
            level._id_7509 = var_6 + _id_0363::_id_8D86();

            if ( _func_344( var_5 ) )
                level._id_7508 = _id_037C::_id_8D95( var_5, level._id_7509, 0.0, 0.2, var_0 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }

        _id_77EE();
    }
}

_id_77E5()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = undefined;
    var_1 = 1.0;
    var_2 = 0;
    var_3 = "pvx_vox_mantle_notify";
    var_4 = "plr_mantle";
    var_5 = _id_77D8();
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_mantle_action", var_2 );

        if ( var_2 && level._id_7504 < 6 && var_5._id_6045 > 2 )
        {
            level notify( level._id_7509 );
            level._id_7509 = var_3 + _id_0363::_id_8D86();
            var_6 = var_1 * self._id_601D;
            var_7 = var_4;
            var_7 = var_7 + ( "_lev" + self._id_5CAB );
            var_7 = var_7 + var_5._id_0BB7;
            level._id_7503 = 1;
            level._id_7504 = 6;

            if ( _func_344( var_7 ) )
                level._id_7508 = _id_037C::_id_8D95( var_7, level._id_7509, 0.0, 0.2, var_6 );

            if ( level._id_7504 && isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
    }

    _id_77EE();
}

_id_77E4()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = undefined;
    var_1 = 1.0;
    var_2 = 0;
    var_3 = "pvx_vox_interrupt_notify";
    var_4 = "";
    wait 2;

    for (;;)
    {
        level waittill( "snd_pvx_interrupt", var_5 );

        if ( _func_344( var_5 ) && level._id_7504 < 11 )
        {
            level notify( level._id_7509 );
            level._id_7509 = var_3 + _id_0363::_id_8D86();
            var_6 = var_1 * self._id_601D;
            level._id_7503 = 1;
            level._id_7504 = 11;

            if ( _func_344( var_5 ) )
                level._id_7508 = _id_037C::_id_8D95( var_5, level._id_7509, 0.0, 0.2, var_6 );

            if ( level._id_7504 && isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 4 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
    }

    _id_77EE();
}

_id_77E6()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = undefined;
    var_1 = 1.0;
    var_2 = 0;
    var_3 = "pvx_vox_melee_notify";
    var_4 = _id_77D8();
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_melee_action", var_2 );
        var_5 = "plr_melee";

        if ( var_2 && level._id_7504 < 10 )
        {
            level notify( level._id_7509 );
            level._id_7509 = var_3 + _id_0363::_id_8D86();
            var_6 = var_1 * self._id_601D;
            level._id_7503 = 1;
            level._id_7504 = 10;
            var_5 = var_5 + var_4._id_0BB7;

            if ( _func_344( var_5 ) )
                level._id_7508 = _id_037C::_id_8D95( var_5, level._id_7509, 0.0, 0.2, var_6 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
    }

    _id_77EE();
}

_id_77D3()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = 1.0;
    var_1 = "";
    var_2 = "pvx_vox_dive_notify";
    var_3 = 500;
    var_4 = 750;
    var_5 = _id_77D8();
    wait 2;

    for (;;)
    {
        var_6 = "plr_dive";
        level waittill( "snd_pm_state", var_1 );

        if ( var_1 == "sprinting_prone" && level._id_7504 < 7 )
        {
            level notify( level._id_7509 );
            level._id_7509 = var_2 + _id_0363::_id_8D86();
            var_7 = var_0 * self._id_601D;
            level._id_7503 = 1;
            level._id_7504 = 7;
            level._id_7506 = _func_0A4( var_3, var_4 );
            var_6 = var_6 + var_5._id_0BB7;

            if ( _func_344( var_6 ) )
                level._id_7508 = _id_037C::_id_8D95( var_6, level._id_7509, 0.0, 0.2, var_7 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
    }

    _id_77EE();
}

_id_77D4()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = 1.0;
    var_1 = "";
    var_2 = "pvx_vox_dive_land_notify";
    var_3 = 500;
    var_4 = 750;
    var_5 = 0;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = _id_77D8();
    wait 2;

    for (;;)
    {
        var_9 = "plr_dive_land";
        level waittill( "snd_pm_state", var_1 );

        if ( ( var_1 == "moving_prone" || var_1 == "idle_prone" ) && isdefined( var_7 ) && var_7 == "sprinting_prone" )
            var_5 = 1;
        else
            var_5 = 0;

        var_7 = var_1;

        if ( var_5 && level._id_7504 < 8 )
        {
            level notify( level._id_7509 );
            level._id_7509 = var_2 + _id_0363::_id_8D86();
            var_10 = var_0 * self._id_601D;
            level._id_7503 = 1;
            level._id_7504 = 7;
            level._id_7506 = _func_0A4( var_3, var_4 );
            var_9 = var_9 + var_8._id_0BB7;

            if ( _func_344( var_9 ) )
                level._id_7508 = _id_037C::_id_8D95( var_9, level._id_7509, 0.0, 0.2, var_10 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
    }

    _id_77EE();
}

_id_77D9()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = 0.5;
    var_1 = 500;
    var_2 = [ "gbl_dan_grenadeout", "gbl_dan_tossinagrenade", "gbl_dan_throwinagrenade", "gbl_dan_lobbinagrenade", "gbl_dan_tossinoutagrenade", "gbl_dan_grenade" ];
    var_3 = var_2;
    var_4 = [ "gbl_dan_tossinasmokegrenade", "gbl_dan_throwinasmoke", "gbl_dan_smokegrenadeout", "gbl_dan_lobbinasmoke", "gbl_dan_throwinasmokegrenade", "gbl_dan_tossinasmoke", "gbl_dan_smokegrenade", "gbl_dan_lobbinasmokegrenade" ];
    var_5 = var_4;
    wait 2;
    var_6 = 1.0;
    var_7 = "";
    var_8 = "pvx_vox_grenade_notify";
    var_9 = 0;
    var_10 = _id_77D8();
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_grenade_action", var_7 );

        if ( var_7 == "throwing" && level._id_7504 < 9 )
        {
            if ( _id_0363::_id_8D1B( var_0 ) )
            {
                var_11 = common_scripts\utility::random( var_3 );
                var_3 = common_scripts\utility::_id_0F93( var_3, var_11 );

                if ( var_3.size == 0 )
                    var_3 = var_2;
            }
            else
                var_11 = "plr_grenade_toss";

            level notify( level._id_7509 );
            level._id_7509 = var_8 + _id_0363::_id_8D86();
            var_12 = var_6 * self._id_601D;
            level._id_7503 = 1;
            level._id_7506 = var_1;
            level._id_7504 = 9;
            var_11 = var_11 + var_10._id_0BB7;

            if ( _func_344( var_11 ) )
                level._id_7508 = _id_037C::_id_8D95( var_11, level._id_7509, 0.0, 0.2, var_12 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }
        else if ( var_7 == "throwing_smoke" && level._id_7504 < 9 )
        {
            if ( _id_0363::_id_8D1B( var_0 ) )
            {
                var_13 = common_scripts\utility::random( var_5 );
                var_5 = common_scripts\utility::_id_0F93( var_5, var_13 );

                if ( var_5.size == 0 )
                    var_5 = var_4;
            }
            else
                var_13 = "plr_grenade_toss";

            level notify( level._id_7509 );
            level._id_7509 = var_8 + _id_0363::_id_8D86();
            var_12 = var_6 * self._id_601D;
            level._id_7503 = 1;
            level._id_7506 = var_1;
            level._id_7504 = 9;
            var_13 = var_13 + var_10._id_0BB7;

            if ( _func_344( var_13 ) )
                level._id_7508 = _id_037C::_id_8D95( var_13, level._id_7509, 0.0, 0.2, var_12 );

            if ( isdefined( level._id_7508._id_74D7 ) )
            {
                level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                level._id_7504 = 0;
            }
            else
                level._id_7504 = 0;
        }

        _id_77EE();
    }
}

_id_77CF()
{
    self endon( "disable" );
    level.player endon( "death" );
    var_0 = "plr_ads_notify";
    var_1 = "";
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 1500;
    var_7 = 2000;
    var_8 = 3000;
    var_9 = 150;
    var_10 = 250;
    var_11 = _id_77D8();
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_ads_action", var_12 );

        if ( var_12 )
            var_2 = gettime();
        else
            var_4 = gettime();

        if ( level._id_7504 < 2 )
        {
            if ( var_12 && var_2 > var_3 + var_6 )
            {
                var_3 = var_2;
                level notify( level._id_7509 );
                level._id_7509 = var_0 + _id_0363::_id_8D86();
                var_13 = self._id_1BBB * self._id_601D;
                var_1 = "plr_ads_on";
                var_1 = var_1 + var_11._id_0BB7;
                level._id_7503 = 0;
                level._id_7504 = 2;
                level._id_7506 = _func_0A4( var_7, var_8 );

                if ( _func_344( var_1 ) )
                    level._id_7508 = _id_037C::_id_8D95( var_1, level._id_7509, 0.0, 0.2, var_13 );

                if ( isdefined( level._id_7508._id_74D7 ) )
                {
                    level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                    level._id_7504 = 0;
                }
                else
                    level._id_7504 = 0;
            }
            else if ( !level._id_7503 && var_4 > var_5 + var_6 )
            {
                var_5 = var_4;
                level notify( level._id_7509 );
                level._id_7509 = var_0 + _id_0363::_id_8D86();
                var_13 = self._id_1BBB * self._id_601D;
                var_1 = "plr_ads_off";
                var_1 = var_1 + var_11._id_0BB7;
                level._id_7503 = 1;
                level._id_7504 = 2;
                level._id_7506 = _func_0A4( var_9, var_10 );

                if ( _func_344( var_1 ) )
                    level._id_7508 = _id_037C::_id_8D95( var_1, level._id_7509, 0.0, 0.2, var_13 );

                if ( isdefined( level._id_7508._id_74D7 ) )
                {
                    level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                    level._id_7504 = 0;
                }
                else
                    level._id_7504 = 0;
            }

            continue;
        }

        if ( !var_12 && level._id_7504 < 2 )
            level._id_7506 = _func_0A4( var_9, var_10 );
    }

    _id_77EE();
}

_id_77DC()
{
    self endon( "disable" );
    level.player endon( "death" );
    wait 2;
    var_0 = 0.7;
    var_1 = 100;
    var_2 = 0;
    var_3 = 0;
    var_4 = 2000;
    var_5 = "plr_hit_react_lev";
    var_6 = "pvx_vox_hit_react_notify";
    var_7 = _id_77D8();

    for (;;)
    {
        level waittill( "snd_pm_damage", var_8 );
        var_9 = _id_037A::_id_8DB1( "snd_pm_health_percent" );
        var_10 = var_9 - var_1;

        if ( var_10 < 0 && level._id_7504 < 5 )
        {
            var_2 = gettime();

            if ( var_2 > var_3 + var_4 )
            {
                var_3 = var_2;
                var_8 = _func_0AE( var_10 );
                var_11 = var_5;

                if ( var_8 > 40 )
                    var_11 = var_11 + 4;
                else if ( var_8 > 30 )
                    var_11 = var_11 + 3;
                else if ( var_8 > 20 )
                    var_11 = var_11 + 2;
                else
                    var_11 = var_11 + 1;

                level notify( level._id_7509 );
                level._id_7504 = 5;
                level._id_7503 = 1;
                level._id_7509 = var_6 + _id_0363::_id_8D86();
                var_11 = var_11 + var_7._id_0BB7;

                if ( _func_344( var_11 ) )
                    level._id_7508 = _id_037C::_id_8D95( var_11, level._id_7509, 0.0, 0.2, var_0 * self._id_601D );

                if ( isdefined( level._id_7508._id_74D7 ) )
                {
                    level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                    level._id_7504 = 0;
                }
                else
                    level._id_7504 = 0;
            }
        }

        var_1 = var_9;
        _id_77EE();
    }
}

_id_77DB()
{
    self endon( "disable" );
    level.player endon( "death" );
    wait 2;
    var_0 = 1.0;
    var_1 = 100;
    var_2 = 0;
    var_3 = 0;
    var_4 = 5000;
    var_5 = "plr_relax";
    var_6 = "pvx_vox_relax_notify";
    var_7 = 250;
    var_8 = 750;
    var_9 = _id_77D8();

    for (;;)
    {
        level waittill( "snd_pm_health", var_10 );
        var_11 = _id_037A::_id_8DB1( "snd_pm_health_percent" );
        var_12 = var_11 - var_1;

        if ( var_12 > 0 && level._id_7504 < 4 )
        {
            var_2 = gettime();

            if ( var_2 > var_3 + var_4 )
            {
                var_3 = var_2;
                var_13 = var_5;
                var_13 = var_13 + var_9._id_0BB7;
                level notify( level._id_7509 );
                level._id_7504 = 4;
                level._id_7503 = 1;
                level._id_7506 = _func_0A4( var_7, var_8 );
                level._id_7509 = var_6 + _id_0363::_id_8D86();

                if ( _func_344( var_13 ) )
                    level._id_7508 = _id_037C::_id_8D95( var_13, level._id_7509, 0.0, 0.2, var_0 * self._id_601D );

                if ( isdefined( level._id_7508._id_74D7 ) )
                {
                    level._id_7508 common_scripts\utility::waittill_notify_or_timeout( "sounddone", 2 );
                    level._id_7504 = 0;
                }
                else
                    level._id_7504 = 0;
            }
        }

        var_1 = var_11;
        _id_77EE();
    }
}

_id_77DA()
{
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_grenade_danger_action", var_0 );

        if ( var_0 )
            level._id_92E4 = level._id_92E4 + 0.5;

        _id_77EE();
    }
}

_id_77E1()
{
    level._id_2687 = 0.0;
    var_0 = 10000;
    var_1 = 1.0;
    var_2 = 0;
    wait 2;

    for (;;)
    {
        level waittill( "snd_pm_in_smoke_action", var_3 );

        if ( var_3 )
        {
            var_4 = gettime();

            while ( var_2 <= var_0 )
            {
                var_2 = gettime() - var_4;
                var_5 = 1 - var_2 / var_0;
                level._id_2687 = var_5 * var_1;
                _id_77EE();
            }

            level._id_2687 = 0;
        }
        else
        {
            var_2 = 0;
            level._id_2687 = 0;
        }

        _id_77EE();
    }
}

_id_77DD( var_0, var_1, var_2, var_3 )
{

}

_id_77E0( var_0, var_1 )
{
    var_2 = _id_77D8();
}

_id_77DE( var_0 )
{
    var_1 = _id_77D8();
}

_id_77DF( var_0, var_1, var_2 )
{
    var_3 = _id_77D8();
}

_id_77D8()
{
    return level._id_071D._id_77C8;
}

_id_77EE()
{
    wait 0.2;
}

_id_77D1( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_0;
    var_6 = var_2 * 0.01;
    var_7 = 1 - var_6;
    var_5 = var_5 + var_1 * var_7 * 0.5;
    var_5 = var_5 + var_1 * var_3 * 0.5;
    var_5 = var_5 + var_1 * var_4;
    var_5 = clamp( var_5, var_0, var_0 + var_1 );
    return var_5;
}

_id_77E8( var_0 )
{
    return 60 / var_0 * 1000;
}
