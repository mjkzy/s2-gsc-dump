// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8DB2()
{
    return _id_7518();
}

_id_8DB1( var_0 )
{
    return _id_7516( var_0 );
}

_id_8DB3( var_0, var_1 )
{
    return _id_752A( var_0, var_1 );
}

_id_8DB0( var_0 )
{
    return _id_7514( var_0 );
}

_id_7518()
{
    if ( !isdefined( level._id_071D._id_750A ) )
    {
        var_0 = spawnstruct();
        level._id_071D._id_750A = var_0;
        var_0._id_3655 = 0;
        var_0._id_72AD = [];
        var_0._id_72AD["snd_pm_stress_level"] = 0;
        var_0._id_72AD["snd_pm_base_stress"] = 0;
        var_0._id_72AD["snd_pm_trans_stress"] = 0;
        var_0._id_72AD["snd_pm_fatigue"] = 0;
        var_0._id_72AD["snd_pm_origin"] = "";
        var_0._id_72AD["snd_pm_state"] = "";
        var_0._id_72AD["snd_pm_weapon"] = "";
        var_0._id_72AD["snd_pm_health"] = 0;
        var_0._id_72AD["snd_pm_health_percent"] = 0;
        var_0._id_72AD["snd_pm_damage"] = 0;
        var_0._id_72AD["snd_pm_damage_rate"] = 0;
        var_0._id_72AD["snd_pm_speed"] = 0;
        var_0._id_72AD["snd_pm_grenade_action"] = 0;
        var_0._id_72AD["snd_pm_mantle_action"] = 0;
        var_0._id_72AD["snd_pm_melee_action"] = 0;
        var_0._id_72AD["snd_pm_ads_action"] = 0;
        var_0._id_72AD["snd_pm_grenade_danger_action"] = 0;
        var_0._id_72AD["snd_pm_in_smoke_action"] = 0;
        var_0._id_3728 = [ [ 0.0, 1.0 ], [ 0.0667, 0.81303704 ], [ 0.1333, 0.65096295 ], [ 0.2, 0.512 ], [ 0.2667, 0.39437038 ], [ 0.3333, 0.2962963 ], [ 0.4, 0.216 ], [ 0.4667, 0.1517037 ], [ 0.5333, 0.10162963 ], [ 0.6, 0.064 ], [ 0.6667, 0.037037037 ], [ 0.7333, 0.018962963 ], [ 0.8, 0.008 ], [ 0.8667, 0.0023703703 ], [ 0.9333, 0.0002962963 ], [ 1.0, 0.0 ] ];
        var_0._id_3728 = _id_0359::_id_12C6( var_0._id_3728, 1.0, 0.5 );
        level._id_72C0 = 0;
    }
}

_id_7516( var_0 )
{
    var_1 = _id_7515()._id_72AD[var_0];
    return var_1;
}

_id_752A( var_0, var_1 )
{
    var_2 = _id_7515();

    if ( var_0 == "snd_pm_trans_stress" )
    {
        var_1 = clamp( var_1 + var_2._id_72AD["snd_pm_trans_stress"], 0, 1 );
        var_2._id_4F52 _id_0363::_id_8D57( "snd_pm_trans_stress", 0.25 );
    }

    var_2._id_72AD[var_0] = var_1;
    level notify( var_0, var_1 );
}

_id_7514( var_0 )
{
    var_1 = _id_7515();

    if ( !isdefined( var_1 ) )
    {
        _id_7518();
        var_1 = _id_7515();
    }

    if ( var_0 && !var_1._id_3655 )
        var_1 _id_7529();
    else if ( !var_0 && var_1._id_3655 )
        var_1 _id_7528();
}

_id_7529()
{
    self endon( "disable" );
    self._id_3655 = 1;
    _id_752E();
    thread _id_7523();
    thread _id_7525();
    thread _id_7527();
    thread _id_751F();
    thread _id_751B();
    thread _id_7524();
    thread _id_751D();
    thread _id_7521();
    thread _id_7522();
    thread _id_751A();
    thread _id_751E();
    thread _id_7526();
    thread _id_7530();
    thread _id_751C();
    thread _id_7520();
}

_id_7528()
{
    self._id_3655 = 0;
    self notify( "disable" );
}

_id_7523()
{
    self endon( "disable" );
}

_id_7525()
{
    self endon( "disable" );
    var_0 = "";
    var_1 = "";

    for (;;)
    {
        var_1 = _id_7517( var_0 );

        if ( var_1 != var_0 )
        {
            var_0 = var_1;
            self._id_72AD["snd_pm_state"] = var_1;
            level notify( "snd_pm_state", var_1 );
        }

        _id_7531();
    }
}

_id_751B()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        level.player waittill( "damage", var_0, var_1, var_2, var_3, var_4 );
        _id_752D( var_0 );
        level notify( "snd_pm_damage", var_0 );
    }
}

_id_751F()
{
    self endon( "disable" );
    var_0 = 0;
    var_1 = -1;

    for (;;)
    {
        _id_752E();
        var_2 = _id_7516( "snd_pm_health" );
        var_0 = _id_7516( "snd_pm_health_percent" );

        if ( var_0 != var_1 )
        {
            self._id_72AD["snd_pm_health"] = var_2;
            self._id_72AD["snd_pm_health_percent"] = var_0;
            level notify( "snd_pm_health", var_2 );
            level notify( "snd_pm_health_percent", var_0 );
            var_1 = var_0;
        }

        _id_7531();
    }
}

_id_7526()
{
    self endon( "disable" );
    var_0 = 0;
    var_1 = 0;

    for (;;)
    {
        _id_752F();
        var_0 = _id_7516( "snd_pm_stress_level" );
        var_2 = _id_7516( "snd_pm_base_stress" );
        var_3 = _id_7516( "snd_pm_trans_stress" );

        if ( var_0 != var_1 )
        {
            level notify( "snd_pm_stress_level", var_0 );
            var_1 = var_0;
        }

        _id_7531();
    }
}

_id_752F()
{
    self._id_72AD["snd_pm_stress_level"] = clamp( self._id_72AD["snd_pm_base_stress"] + self._id_72AD["snd_pm_trans_stress"] + _id_7512(), 0, 1 );
}

_id_7512()
{
    var_0 = 0;
    var_1 = _func_0CB( "bad_guys" );
    var_2 = level.player.origin;
    var_3 = 1800;
    var_4 = 0;
    var_5 = gettime();
    var_6 = 0;

    foreach ( var_8 in var_1 )
    {
        var_9 = _func_0E1( var_2, var_8.origin );

        if ( var_9 < var_3 )
        {
            var_4 = var_4 + 1;
            var_10 = _id_0363::_id_8D73( var_9, 0, var_3, self._id_3728 );
            var_11 = !isdefined( var_8._id_8DC0 ) || var_5 > var_8._id_8DC0 + var_6;

            if ( level.player common_scripts\utility::_id_7237( var_8 ) && var_11 )
                var_8._id_8DC0 = var_5;
            else
                var_10 = var_10 * 0.1;

            var_0 = var_0 + var_10;
        }
    }

    return clamp( var_0, 0, 1 );
}

_id_7530()
{
    var_0 = 0.95;
    var_1 = 0.1;
    var_2 = 0;
    var_3 = 0;

    for (;;)
    {
        var_2 = self._id_72AD["snd_pm_trans_stress"];

        if ( var_2 != var_3 )
        {
            var_2 = _id_0363::_id_8DE9( var_2, var_3, var_0, var_1 );
            self._id_72AD["snd_pm_trans_stress"] = var_2;
        }

        wait 0.2;
    }
}

_id_751C()
{
    self endon( "disable" );
    var_0 = 0;
    var_1 = 0;
    var_2 = 0.015;
    var_3 = 0.055;
    var_4 = [ [ 0.0, 0.0 ], [ 5.0, 0.25 ], [ 11.0, 0.5 ], [ 13.0, 0.6 ], [ 15.0, 1.0 ] ];

    for (;;)
    {
        var_1 = _id_7516( "snd_pm_speed" );

        if ( var_0 != var_1 )
        {
            var_0 = _id_0363::_id_8DE9( var_0, var_1, var_2, var_3 );
            var_5 = _id_0363::_id_8D72( var_0, var_4 );
            _id_752A( "snd_pm_fatigue", var_5 );
            level notify( "snd_pm_fatigue", var_5 );
        }

        wait 0.2;
    }
}

_id_7527()
{
    self endon( "disable" );
    var_0 = level.player getcurrentweapon();

    for (;;)
    {
        level.player waittill( "weapon_change" );
        var_0 = level.player getcurrentweapon();
        self._id_72AD["snd_pm_weapon"] = var_0;
        level notify( "snd_pm_weapon", var_0 );
    }
}

_id_7524()
{
    self endon( "disable" );
    var_0 = 0;
    var_1 = 0;
    var_2 = 11;

    for (;;)
    {
        if ( level._id_72C0 )
            var_0 = var_2;
        else
            var_0 = length( level.player _meth_833D() * 0.05681818 );

        if ( var_0 != var_1 )
        {
            self._id_72AD["snd_pm_speed"] = var_0;
            level notify( "snd_pm_speed", var_0 );
            var_1 = var_0;
        }

        _id_7531();
    }
}

_id_751D()
{
    self endon( "disable" );
    var_0 = "";
    var_1 = "";
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 0;

    for (;;)
    {
        var_2 = level.player _meth_83B4();
        var_3 = level.player _meth_8126( 1 );

        if ( level.player _meth_82F5() )
            var_6 = 1;
        else if ( level.player _meth_82F4() )
            var_6 = 0;

        if ( var_2 )
        {
            if ( !var_4 )
                var_1 = "preparing";
            else
                var_1 = "";

            var_4 = 1;
            var_5 = 0;
        }
        else if ( var_3 )
        {
            if ( !var_5 )
            {
                if ( var_6 )
                    var_1 = "throwing_smoke";
                else
                    var_1 = "throwing";
            }
            else
                var_1 = "";

            var_5 = 1;
            var_4 = 0;
        }
        else
        {
            var_1 = "";
            var_4 = 0;
            var_5 = 0;
        }

        if ( var_1 != var_0 )
        {
            if ( var_1 != "" )
            {
                self._id_72AD["snd_pm_grenade_action"] = var_1;
                level notify( "snd_pm_grenade_action", var_1 );
            }

            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_7521()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        var_1 = level.player _meth_82E4();

        if ( var_1 != var_0 )
        {
            self._id_72AD["snd_pm_mantle_action"] = var_1;
            level notify( "snd_pm_mantle_action", var_1 );
            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_7522()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        var_1 = level.player _meth_8128();

        if ( var_1 != var_0 )
        {
            self._id_72AD["snd_pm_melee_action"] = var_1;
            level notify( "snd_pm_melee_action", var_1 );
            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_751A()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        var_1 = level.player _id_0321::_id_5663();

        if ( var_1 != var_0 )
        {
            self._id_72AD["snd_pm_ads_action"] = var_1;
            level notify( "snd_pm_ads_action", var_1 );
            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_751E()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        var_1 = _id_7519();

        if ( var_1 != var_0 )
        {
            self._id_72AD["snd_pm_grenade_danger_action"] = var_1;
            level notify( "snd_pm_grenade_danger_action", var_1 );
            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_7520()
{
    self endon( "disable" );
    var_0 = 0;

    for (;;)
    {
        var_1 = level.player._id_72AB;

        if ( var_1 != var_0 && isdefined( var_1 ) )
        {
            self._id_72AD["snd_pm_in_smoke_action"] = var_1;
            level notify( "snd_pm_in_smoke_action", var_1 );
            var_0 = var_1;
        }

        _id_7531();
    }
}

_id_7517( var_0 )
{
    var_1 = level.player;

    if ( var_1 _meth_8127() && var_1 _meth_8343() )
        var_2 = "ads_firing";
    else if ( level.player _meth_8343() )
        var_2 = "ads_idle";
    else
    {
        var_3 = _func_0E5( var_1 _meth_82F9() ) > 0.1936;

        if ( var_1 _meth_8439() )
            var_2 = "sprint_sliding";
        else if ( level._id_72C0 )
            var_2 = "climbing";
        else if ( var_3 && level.player _meth_8178() == "prone" && _id_752B( 200 ) )
            var_2 = "sprinting_prone";
        else if ( var_3 && var_1 _meth_83DD() && level.player _meth_8178() == "crouch" && _id_752B( 3.0 ) )
            var_2 = "sprinting_crouch";
        else if ( var_3 && level.player _meth_8178() == "prone" && _id_752B( 3.0 ) )
            var_2 = "moving_prone";
        else if ( var_3 && level.player _meth_8178() == "crouch" && _id_752B( 3.0 ) )
            var_2 = "moving_crouch";
        else if ( level.player _meth_8178() == "crouch" )
            var_2 = "idle_crouch";
        else if ( level.player _meth_8178() == "prone" )
            var_2 = "idle_prone";
        else if ( var_1 _meth_83B9() )
            var_2 = "boost_jumping";
        else if ( var_1 _meth_83B8() && ( var_0 == "sprinting" || var_0 == "sprint_jumping" ) )
            var_2 = "sprint_jumping";
        else if ( var_1 _meth_83B8() )
            var_2 = "jumping";
        else if ( var_1 _meth_83DD() && _id_752B( 3.0 ) )
            var_2 = "sprinting";
        else if ( var_1 _meth_82E4() )
            var_2 = "mantling";
        else if ( var_1 _meth_851C() )
            var_2 = "dodging";
        else if ( var_3 && _id_752B( 3.0 ) )
            var_2 = "walking";
        else
            var_2 = "idle_stand";
    }

    return var_2;
}

_id_7515()
{
    return level._id_071D._id_750A;
}

_id_7531()
{
    wait 0.2;
}

_id_752B( var_0 )
{
    var_1 = level.player _meth_833D();
    var_2 = var_1[0] * var_1[0] + var_1[1] * var_1[1];
    return var_2 > var_0 * var_0;
}

_id_752D( var_0 )
{
    var_1 = level.player.health;
    var_2 = level.player.maxhealth;
    _id_752C( var_0 );
    _id_752E();
}

_id_752C( var_0 )
{
    var_1 = self._id_72AD["snd_pm_damage"];
    self._id_72AD["snd_pm_damage"] = var_0;
}

_id_752E()
{
    self._id_72AD["snd_pm_health"] = level.player.health;
    var_0 = level.player.maxhealth;

    if ( !isdefined( var_0 ) || var_0 <= 0 )
        var_0 = 100;

    self._id_72AD["snd_pm_health_percent"] = level.player.health / var_0 * 100;
}

_id_7513( var_0 )
{
    level notify( "stop_display_damage_thread" );
    level endon( "stop_display_damage_thread" );

    if ( var_0 > 0 )
        wait 1.0;
}

_id_7519()
{
    var_0 = getentarray( "grenade", "classname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = var_0[var_1];

        if ( var_2.model == "weapon_claymore" || isplayer( var_2._id_0117 ) )
            continue;

        for ( var_3 = 0; var_3 < level.players.size; var_3++ )
        {
            var_4 = level.players[var_3];

            if ( distancesquared( var_2.origin, var_4.origin ) < 75625 )
                return 1;
        }
    }

    return 0;
}
