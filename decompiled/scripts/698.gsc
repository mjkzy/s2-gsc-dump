// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8724( var_0 )
{
    _func_0C8( "988", 5 );

    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    if ( !isdefined( var_0 ) || var_0 == 0 )
    {
        if ( isdefined( level._id_3FD4 ) )
            return;

        if ( !isdefined( level._id_2970 ) )
            level._id_2970 = ::_id_7E23;

        level._id_47D5 = ::_id_35FB;
        level._id_47D4 = ::_id_35FB;
        level._id_47DE = ::_id_35FB;
        _id_0321::_id_843E();

        foreach ( var_2 in level.players )
        {
            var_2 common_scripts\utility::_id_3799( "revive_pending" );
            var_2 common_scripts\utility::_id_3799( "player_has_red_flashing_overlay" );
            var_2 common_scripts\utility::_id_3799( "player_is_invulnerable" );
            var_2 common_scripts\utility::_id_3799( "player_zero_attacker_accuracy" );
            var_2 common_scripts\utility::_id_3799( "player_no_auto_blur" );
            var_2 common_scripts\utility::_id_3799( "near_death_vision_enabled" );
            var_2 common_scripts\utility::_id_379A( "near_death_vision_enabled" );
            var_2._id_489A = spawnstruct();
            var_2 _id_5256();
            var_2._id_0794 = spawnstruct();
            var_2._id_299C = [];
            var_2 _id_02E7::_id_5263();
            var_2 common_scripts\utility::_id_3799( "global_hint_in_use" );
            var_2.pers = [];

            if ( !isdefined( var_2._id_15FE ) )
                var_2._id_15FE = 0;

            var_2._id_2F81 = 0;
            var_2._id_2F82 = 0;
            var_2._id_2F80 = 0;
        }

        level._id_2F09[0] = "easy";
        level._id_2F09[1] = "normal";
        level._id_2F09[2] = "hardened";
        level._id_2F09[3] = "veteran";
        level._id_2F08["easy"] = &"GAMESKILL_EASY";
        level._id_2F08["normal"] = &"GAMESKILL_NORMAL";
        level._id_2F08["hardened"] = &"GAMESKILL_HARDENED";
        level._id_2F08["veteran"] = &"GAMESKILL_VETERAN";
        thread _id_3FD6();
    }

    setdvarifuninitialized( "s2_gameskill", 0 );

    if ( getdvarint( "s2_gameskill", 0 ) > 0 )
        _func_0C8( "5184", 1.75 );

    setdvarifuninitialized( "autodifficulty_playerDeathTimer", 0 );
    anim._id_7F57 = 0.5;
    anim._id_A7B2 = 0.8;
    setdvar( "autodifficulty_frac", 0 );
    level._id_2F07 = [];

    foreach ( var_2 in level.players )
    {
        var_2 _id_5265();
        var_2 thread _id_50F7();
    }

    level._id_6155 = 8;
    level._id_6154 = 16;
    level._id_2F06["playerGrenadeBaseTime"]["easy"] = 40000;
    level._id_2F06["playerGrenadeBaseTime"]["normal"] = 35000;
    level._id_2F06["playerGrenadeBaseTime"]["hardened"] = 25000;
    level._id_2F06["playerGrenadeBaseTime"]["veteran"] = 25000;
    level._id_2F06["playerGrenadeRangeTime"]["easy"] = 20000;
    level._id_2F06["playerGrenadeRangeTime"]["normal"] = 15000;
    level._id_2F06["playerGrenadeRangeTime"]["hardened"] = 10000;
    level._id_2F06["playerGrenadeRangeTime"]["veteran"] = 10000;
    level._id_2F06["playerDoubleGrenadeTime"]["easy"] = 3600000;
    level._id_2F06["playerDoubleGrenadeTime"]["normal"] = 150000;
    level._id_2F06["playerDoubleGrenadeTime"]["hardened"] = 90000;
    level._id_2F06["playerDoubleGrenadeTime"]["veteran"] = 90000;
    level._id_2F06["double_grenades_allowed"]["easy"] = 0;
    level._id_2F06["double_grenades_allowed"]["normal"] = 1;
    level._id_2F06["double_grenades_allowed"]["hardened"] = 1;
    level._id_2F06["double_grenades_allowed"]["veteran"] = 1;
    level._id_2F06["threatbias"]["easy"] = 100;
    level._id_2F06["threatbias"]["normal"] = 150;
    level._id_2F06["threatbias"]["hardened"] = 200;
    level._id_2F06["threatbias"]["veteran"] = 400;
    level._id_2F06["threatbias_mult"]["easy"] = 1;
    level._id_2F06["threatbias_mult"]["normal"] = 1.05;
    level._id_2F06["threatbias_mult"]["hardened"] = 1.1;
    level._id_2F06["threatbias_mult"]["veteran"] = 1.15;

    if ( getdvarint( "s2_gameskill", 0 ) > 0 )
    {
        level._id_2F06["base_enemy_accuracy"]["easy"] = 0.6;
        level._id_2F06["base_enemy_accuracy"]["normal"] = 0.7;
        level._id_2F06["base_enemy_accuracy"]["hardened"] = 0.8;
        level._id_2F06["base_enemy_accuracy"]["veteran"] = 1.0;
    }
    else
    {
        level._id_2F06["base_enemy_accuracy"]["easy"] = 0.65;
        level._id_2F06["base_enemy_accuracy"]["normal"] = 0.8;
        level._id_2F06["base_enemy_accuracy"]["hardened"] = 1.0;
        level._id_2F06["base_enemy_accuracy"]["veteran"] = 1.15;
    }

    level._id_2F06["aim_autoaim_enabled"]["easy"] = 1;
    level._id_2F06["aim_autoaim_enabled"]["normal"] = 1;
    level._id_2F06["aim_autoaim_enabled"]["hardened"] = 1;
    level._id_2F06["aim_autoaim_enabled"]["veteran"] = 0;
    level._id_2F06["accuracyDistScale"]["easy"] = 1.0;
    level._id_2F06["accuracyDistScale"]["normal"] = 1.0;
    level._id_2F06["accuracyDistScale"]["hardened"] = 0.6;
    level._id_2F06["accuracyDistScale"]["veteran"] = 0.8;
    level._id_2F06["accuracyGrowthRate"]["easy"] = 0.0;
    level._id_2F06["accuracyGrowthRate"]["normal"] = 0.1;
    level._id_2F06["accuracyGrowthRate"]["hardened"] = 0.3;
    level._id_2F06["accuracyGrowthRate"]["veteran"] = 0.7;
    level._id_2F06["accuracyGrowthMax"]["easy"] = 1.0;
    level._id_2F06["accuracyGrowthMax"]["normal"] = 1.75;
    level._id_2F06["accuracyGrowthMax"]["hardened"] = 2.5;
    level._id_2F06["accuracyGrowthMax"]["veteran"] = 4.0;
    level._id_2F06["min_sniper_burst_delay_time"]["easy"] = 3.0;
    level._id_2F06["min_sniper_burst_delay_time"]["normal"] = 2.0;
    level._id_2F06["min_sniper_burst_delay_time"]["hardened"] = 1.5;
    level._id_2F06["min_sniper_burst_delay_time"]["veteran"] = 1.1;
    level._id_2F06["max_sniper_burst_delay_time"]["easy"] = 4.0;
    level._id_2F06["max_sniper_burst_delay_time"]["normal"] = 3.0;
    level._id_2F06["max_sniper_burst_delay_time"]["hardened"] = 2.0;
    level._id_2F06["max_sniper_burst_delay_time"]["veteran"] = 1.5;
    level._id_2F06["dog_health"]["easy"] = 0.25;
    level._id_2F06["dog_health"]["normal"] = 0.5;
    level._id_2F06["dog_health"]["hardened"] = 0.5;
    level._id_2F06["dog_health"]["veteran"] = 0.5;
    level._id_2F06["dog_presstime"]["easy"] = 415;
    level._id_2F06["dog_presstime"]["normal"] = 375;
    level._id_2F06["dog_presstime"]["hardened"] = 250;
    level._id_2F06["dog_presstime"]["veteran"] = 225;
    level._id_2F06["dog_hits_before_kill"]["easy"] = 2;
    level._id_2F06["dog_hits_before_kill"]["normal"] = 1;
    level._id_2F06["dog_hits_before_kill"]["hardened"] = 0;
    level._id_2F06["dog_hits_before_kill"]["veteran"] = 0;
    level._id_2F06["dog_bite_damage"]["easy"] = 0.5;
    level._id_2F06["dog_bite_damage"]["normal"] = 1.0;
    level._id_2F06["dog_bite_damage"]["hardened"] = 1.5;
    level._id_2F06["dog_bite_damage"]["veteran"] = 2.0;
    level._id_2F06["pain_test"]["easy"] = ::_id_0CB1;
    level._id_2F06["pain_test"]["normal"] = ::_id_0CB1;
    level._id_2F06["pain_test"]["hardened"] = ::_id_6DE3;
    level._id_2F06["pain_test"]["veteran"] = ::_id_6DE3;
    level._id_2F06["missTimeConstant"]["easy"] = 1.0;
    level._id_2F06["missTimeConstant"]["normal"] = 0.25;
    level._id_2F06["missTimeConstant"]["hardened"] = 0.15;
    level._id_2F06["missTimeConstant"]["veteran"] = 0.05;
    level._id_2F06["missTimeDistanceFactor"]["easy"] = 0.001;
    level._id_2F06["missTimeDistanceFactor"]["normal"] = 0.0005;
    level._id_2F06["missTimeDistanceFactor"]["hardened"] = 0.00015;
    level._id_2F06["missTimeDistanceFactor"]["veteran"] = 0;
    level._id_2F06["flashbangedInvulFactor"]["easy"] = 0.25;
    level._id_2F06["flashbangedInvulFactor"]["normal"] = 0;
    level._id_2F06["flashbangedInvulFactor"]["hardened"] = 0;
    level._id_2F06["flashbangedInvulFactor"]["veteran"] = 0;
    level._id_2F06["player_criticalBulletDamageDist"]["easy"] = 0;
    level._id_2F06["player_criticalBulletDamageDist"]["normal"] = 0;
    level._id_2F06["player_criticalBulletDamageDist"]["hardened"] = 0;
    level._id_2F06["player_criticalBulletDamageDist"]["veteran"] = 0;
    level._id_2F06["player_deathInvulnerableTime"]["easy"] = 3000;
    level._id_2F06["player_deathInvulnerableTime"]["normal"] = 1500;
    level._id_2F06["player_deathInvulnerableTime"]["hardened"] = 600;
    level._id_2F06["player_deathInvulnerableTime"]["veteran"] = 100;
    level._id_2F06["invulTime_preShield"]["easy"] = 0.6;
    level._id_2F06["invulTime_preShield"]["normal"] = 0.5;
    level._id_2F06["invulTime_preShield"]["hardened"] = 0.3;
    level._id_2F06["invulTime_preShield"]["veteran"] = 0.0;
    level._id_2F06["invulTime_onShield"]["easy"] = 1.6;
    level._id_2F06["invulTime_onShield"]["normal"] = 1.0;
    level._id_2F06["invulTime_onShield"]["hardened"] = 0.5;
    level._id_2F06["invulTime_onShield"]["veteran"] = 0.25;
    level._id_2F06["invulTime_postShield"]["easy"] = 0.5;
    level._id_2F06["invulTime_postShield"]["normal"] = 0.4;
    level._id_2F06["invulTime_postShield"]["hardened"] = 0.3;
    level._id_2F06["invulTime_postShield"]["veteran"] = 0.0;
    level._id_2F06["playerHealth_RegularRegenDelay"]["easy"] = 4000;
    level._id_2F06["playerHealth_RegularRegenDelay"]["normal"] = 4000;
    level._id_2F06["playerHealth_RegularRegenDelay"]["hardened"] = 3000;
    level._id_2F06["playerHealth_RegularRegenDelay"]["veteran"] = 1200;
    level._id_2F06["worthyDamageRatio"]["easy"] = 0.0;
    level._id_2F06["worthyDamageRatio"]["normal"] = 0.1;
    level._id_2F06["worthyDamageRatio"]["hardened"] = 0.3;
    level._id_2F06["worthyDamageRatio"]["veteran"] = 0.3;
    level._id_2F06["playerDifficultyHealth"]["easy"] = 475;
    level._id_2F06["playerDifficultyHealth"]["normal"] = 275;
    level._id_2F06["playerDifficultyHealth"]["hardened"] = 165;
    level._id_2F06["playerDifficultyHealth"]["veteran"] = 100;
    level._id_2F06["longRegenTime"]["easy"] = 5000;
    level._id_2F06["longRegenTime"]["normal"] = 5000;
    level._id_2F06["longRegenTime"]["hardened"] = 3200;
    level._id_2F06["longRegenTime"]["veteran"] = 3200;

    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        level._id_2F06["healthOverlayCutoff"]["easy"] = 0.2;
        level._id_2F06["healthOverlayCutoff"]["normal"] = 0.2;
        level._id_2F06["healthOverlayCutoff"]["hardened"] = 0.2;
        level._id_2F06["healthOverlayCutoff"]["veteran"] = 0.2;
    }
    else
    {
        level._id_2F06["healthOverlayCutoff"]["easy"] = 0.02;
        level._id_2F06["healthOverlayCutoff"]["normal"] = 0.02;
        level._id_2F06["healthOverlayCutoff"]["hardened"] = 0.02;
        level._id_2F06["healthOverlayCutoff"]["veteran"] = 0.02;
    }

    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        level._id_2F06["minHealthOnRespawn"]["easy"] = 0.5;
        level._id_2F06["minHealthOnRespawn"]["normal"] = 0.33;
        level._id_2F06["minHealthOnRespawn"]["hardened"] = 0.21;
        level._id_2F06["minHealthOnRespawn"]["veteran"] = 0.21;
    }

    level._id_2F06["health_regenRate"]["easy"] = 0.02;
    level._id_2F06["health_regenRate"]["normal"] = 0.02;
    level._id_2F06["health_regenRate"]["hardened"] = 0.02;
    level._id_2F06["health_regenRate"]["veteran"] = 0.02;
    level._id_2F06["explosivePlantTime"]["easy"] = 10;
    level._id_2F06["explosivePlantTime"]["normal"] = 10;
    level._id_2F06["explosivePlantTime"]["hardened"] = 5;
    level._id_2F06["explosivePlantTime"]["veteran"] = 5;
    level._id_2F06["player_downed_buffer_time"]["normal"] = 2;
    level._id_2F06["player_downed_buffer_time"]["hardened"] = 1.5;
    level._id_2F06["player_downed_buffer_time"]["veteran"] = 0;
    level._id_5BCD = 0;
    _func_0C8( "356", 0.26666668 );

    if ( isdefined( level._id_296A ) )
        [[ level._id_296A ]]();

    if ( _id_265E() )
        _id_5FAF();

    _id_A120();
    _id_A0DD();
    _id_52BD();
    setdvar( "autodifficulty_original_setting", level._id_3FD4 );
    setdvarifuninitialized( "show_get_to_cover_warning", 1 );
}

_id_5256()
{
    self._id_489A._id_80F0 = [];
    var_0 = [ "bottom", "left", "right" ];
    var_1 = [ "bloodsplat", "dirt" ];

    foreach ( var_3 in var_1 )
    {
        foreach ( var_5 in var_0 )
        {
            self._id_489A._id_80F0[var_3][var_5] = 0;
            self._id_489A._id_80F0[var_3 + "_count"][var_5] = 0;
        }
    }

    if ( _id_505C() )
        thread _id_727C();
}

_id_265C()
{
    _func_0C8( "356", 0.26 );
}

_id_8F0F()
{
    if ( !_id_0321::_id_5621() )
    {
        _func_0C8( "3667", "1" );
        _func_0C8( "4578", "0.6" );
    }

    level._id_2F06["playerHealth_RegularRegenDelay"]["normal"] = 2000;
    level._id_2F06["playerHealth_RegularRegenDelay"]["hardened"] = 2000;
    level._id_2F06["playerHealth_RegularRegenDelay"]["veteran"] = 900;

    if ( !_id_0321::_id_5621() )
        level._id_2F06["invulTime_onShield"]["normal"] = 2.5;
    else
        level._id_2F06["invulTime_onShield"]["normal"] = 1.5;

    level._id_2F06["player_deathInvulnerableTime"]["normal"] = 3000;
    level._id_2F06["player_deathInvulnerableTime"]["hardened"] = 1300;
    level._id_2F06["player_deathInvulnerableTime"]["veteran"] = 800;
    level._id_2F06["longRegenTime"]["normal"] = 4500;
    level._id_2F06["longRegenTime"]["hardened"] = 4500;
    level._id_2F06["longRegenTime"]["veteran"] = 4500;
    level._id_2F06["playerDifficultyHealth"]["normal"] = 350;
    level._id_2F06["playerDifficultyHealth"]["hardened"] = 205;
    level._id_2F06["playerDifficultyHealth"]["veteran"] = 205;

    if ( !_id_0321::_id_5621() )
        _func_0C8( "356", 0.5 );
    else
        _func_0C8( "356", 0.26 );
}

_id_8F0E()
{
    level._id_2F06["player_deathInvulnerableTime"]["normal"] = 2500;
    level._id_2F06["player_deathInvulnerableTime"]["hardened"] = 1200;
    level._id_2F06["player_deathInvulnerableTime"]["veteran"] = 200;
    var_0 = 1.35;
    level._id_2F06["playerDifficultyHealth"]["normal"] = int( 275 * var_0 );
    level._id_2F06["playerDifficultyHealth"]["hardened"] = int( 165 * var_0 );
    level._id_2F06["playerDifficultyHealth"]["veteran"] = int( 138.0 );
}

_id_5FAF()
{
    level._id_2F06["player_deathInvulnerableTime"]["normal"] = 2500;
    level._id_2F06["player_deathInvulnerableTime"]["hardened"] = 1000;
    var_0 = 1.25;
    level._id_2F06["playerDifficultyHealth"]["normal"] = int( 275 * var_0 );
    level._id_2F06["playerDifficultyHealth"]["hardened"] = int( 165 * var_0 );
}

_id_A0DD()
{
    _id_8694();

    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
        level.players[var_0] _id_8664();
}

_id_8664()
{
    _id_846E();
}

_id_8694()
{
    var_0 = ::_id_4203;
    var_1 = _id_4332( level._id_3FD4 );
    var_2 = _id_0321::_id_448F();
    level notify( "set_difficulty", var_2, var_1 );
    anim._id_31A3 = [[ var_0 ]]( "dog_health", level._id_3FD4 );
    anim._id_6DE7 = level._id_2F06["pain_test"][var_1];
    level._id_3965 = level._id_2F06["explosivePlantTime"][var_1];
    anim._id_61B4 = [[ var_0 ]]( "min_sniper_burst_delay_time", level._id_3FD4 );
    anim._id_6063 = [[ var_0 ]]( "max_sniper_burst_delay_time", level._id_3FD4 );
    _func_0C8( "1573", [[ var_0 ]]( "accuracyDistScale", level._id_3FD4 ) );

    if ( _id_0321::_id_5BE4() )
        level._id_7263 = level._id_2F06["player_downed_buffer_time"][var_1];

    _id_02D7::_id_8664();
}

_id_A120()
{
    foreach ( var_1 in level.players )
    {
        if ( _id_0321::_id_5621() )
        {
            var_1._id_3FD4 = 1;
            continue;
        }

        var_1._id_3FD4 = var_1 _id_0321::_id_429B();
    }

    level._id_3FD4 = level.player._id_3FD4;

    if ( _id_0321::_id_554E() && level._id_73AB._id_3FD4 > level._id_3FD4 )
        level._id_3FD4 = level._id_73AB._id_3FD4;

    level._id_90DF = level.player._id_3FD4;

    if ( _id_0321::_id_554E() && level._id_73AB._id_3FD4 < level._id_90DF )
        level._id_90DF = level._id_73AB._id_3FD4;

    if ( isdefined( level._id_3E17 ) )
        level._id_3FD4 = level._id_3E17;

    return level._id_3FD4;
}

_id_3FD6()
{
    var_0 = level._id_3FD4;

    for (;;)
    {
        if ( !isdefined( var_0 ) )
        {
            wait 1;
            var_0 = level._id_3FD4;
            continue;
        }

        if ( var_0 != _id_A120() )
        {
            var_0 = level._id_3FD4;
            _id_A0DD();
        }

        wait 1;
    }
}

_id_4332( var_0 )
{
    return level._id_2F09[var_0];
}

_id_07EF()
{
    return level._id_3FD4 == getdvarint( "autodifficulty_original_setting" );
}

_id_0F25( var_0, var_1 )
{
    self._id_489A._id_5524 = [[ var_0 ]]( "invulTime_preShield", var_1 );
    self._id_489A._id_5522 = [[ var_0 ]]( "invulTime_onShield", var_1 );
    self._id_489A._id_5523 = [[ var_0 ]]( "invulTime_postShield", var_1 );
    self._id_489A._id_73FA = [[ var_0 ]]( "playerHealth_RegularRegenDelay", var_1 );
    self._id_489A._id_AA8E = [[ var_0 ]]( "worthyDamageRatio", var_1 );
    self._id_01AA = int( [[ var_0 ]]( "threatbias", var_1 ) );
    var_2 = _func_0AD( [[ var_0 ]]( "threatbias_mult", var_1 ) );
    _func_0C8( "1340", var_2 );
    self._id_489A._id_5EB2 = [[ var_0 ]]( "longRegenTime", var_1 );
    self._id_489A._id_4C1D = [[ var_0 ]]( "healthOverlayCutoff", var_1 );

    if ( getdvarint( "disable_player_regen" ) == 1 )
        self._id_489A._id_6200 = [[ var_0 ]]( "minHealthOnRespawn", var_1 );

    self._id_489A._id_7B95 = [[ var_0 ]]( "health_regenRate", var_1 );
    self._id_489A._id_0858 = [[ var_0 ]]( "accuracyGrowthRate", var_1 );
    self._id_489A._id_0856 = [[ var_0 ]]( "accuracyGrowthMax", var_1 );
    self._id_489A._id_722F = [[ var_0 ]]( "base_enemy_accuracy", var_1 );
    _id_A0C1();
    var_3 = int( [[ var_0 ]]( "aim_autoaim_enabled", var_1 ) );
    _func_0C8( "1922", var_3 );
    self._id_489A._id_73EE = int( [[ var_0 ]]( "playerGrenadeBaseTime", var_1 ) );
    self._id_489A._id_73EF = int( [[ var_0 ]]( "playerGrenadeRangeTime", var_1 ) );
    self._id_489A._id_73DB = int( [[ var_0 ]]( "playerDoubleGrenadeTime", var_1 ) );
    self._id_489A._id_61B4 = [[ var_0 ]]( "min_sniper_burst_delay_time", var_1 );
    self._id_489A._id_6063 = [[ var_0 ]]( "max_sniper_burst_delay_time", var_1 );
    self._id_489A._id_31AA = [[ var_0 ]]( "dog_presstime", var_1 );

    if ( getdvarint( "disable_player_regen" ) == 1 )
        self._id_006F = 0;
    else
        self._id_006F = int( [[ var_0 ]]( "player_deathInvulnerableTime", var_1 ) );

    self._id_005F = int( [[ var_0 ]]( "player_criticalBulletDamageDist", var_1 ) );
    self._id_0067 = 100 / [[ var_0 ]]( "playerDifficultyHealth", var_1 );
}

_id_A0C1()
{
    if ( common_scripts\utility::_id_3794( "player_zero_attacker_accuracy" ) )
        return;

    self._id_00D1 = self._id_15FE;
    self._id_0022 = self._id_489A._id_722F;
}

_id_0F26( var_0, var_1 )
{
    self._id_489A._id_625A = [[ var_0 ]]( "missTimeConstant", var_1 );
    self._id_489A._id_625C = [[ var_0 ]]( "missTimeDistanceFactor", var_1 );
    self._id_489A._id_31A4 = [[ var_0 ]]( "dog_hits_before_kill", var_1 );
    self._id_489A._id_319B = [[ var_0 ]]( "dog_bite_damage", var_1 );
    self._id_489A._id_32C4 = [[ var_0 ]]( "double_grenades_allowed", var_1 );
}

_id_846E()
{
    _id_0F25( ::_id_4204, 1 );
    _id_0F26( ::_id_4202, 1 );
}

_id_4202( var_0, var_1 )
{
    return level._id_2F06[var_0][_id_4332( self._id_3FD4 )];
}

_id_4201( var_0, var_1 )
{
    return level._id_2F06[var_0][_id_4332( level._id_3FD4 )];
}

_id_40D9( var_0, var_1 )
{
    var_2 = level._id_2F07[var_0];

    for ( var_3 = 1; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3]["frac"];
        var_5 = var_2[var_3]["val"];

        if ( var_1 <= var_4 )
        {
            var_6 = var_2[var_3 - 1]["frac"];
            var_7 = var_2[var_3 - 1]["val"];
            var_8 = var_4 - var_6;
            var_9 = var_5 - var_7;
            var_10 = var_1 - var_6;
            var_11 = var_10 / var_8;
            return var_7 + var_11 * var_9;
        }
    }

    return var_2[var_2.size - 1]["val"];
}

_id_447C( var_0 )
{
    return level._id_2F06[var_0][_id_4332( self._id_3FD4 )];
}

_id_465E( var_0, var_1, var_2 )
{
    return ( level._id_2F06[var_0][level._id_2F09[var_1]] * ( 100 - getdvarint( "autodifficulty_frac" ) ) + level._id_2F06[var_0][level._id_2F09[var_2]] * getdvarint( "autodifficulty_frac" ) ) * 0.01;
}

_id_4204( var_0, var_1 )
{
    return level._id_2F06[var_0][_id_4332( self._id_3FD4 )];
}

_id_4203( var_0, var_1 )
{
    return level._id_2F06[var_0][_id_4332( level._id_3FD4 )];
}

_id_0CB1()
{
    return 0;
}

_id_6DE3()
{
    if ( !_id_6DE4() )
        return 0;

    return randomint( 100 ) > 25;
}

_id_6DE4()
{
    if ( !isalive( self._id_0088 ) )
        return 0;

    if ( !isplayer( self._id_0088 ) )
        return 0;

    if ( !isalive( level._id_6DE8 ) || level._id_6DE8._id_015D != "pain" )
        level._id_6DE8 = self;

    if ( self == level._id_6DE8 )
        return 0;

    if ( self._id_006C != "none" && _func_1A6( self._id_006C ) )
        return 0;

    return 1;
}

_id_8726()
{
    if ( !isdefined( self._id_8ECA ) )
    {
        self._id_8ECA = 0;
        self._id_8EC9 = 0;
    }

    self._id_8ECA++;
    var_0 = level._id_3FD4;

    if ( isplayer( self._id_0088 ) )
        var_0 = self._id_0088._id_3FD4;

    if ( _id_8B94() )
    {
        self._id_0006 = 0;

        if ( var_0 > 0 || self._id_8ECA > 1 )
            self._id_5BC2 = self._id_0088;

        return;
    }

    self._id_0006 = ( 1 + 1 * self._id_8EC9 ) * self._id_15F2;
    self._id_8EC9++;

    if ( var_0 < 1 && self._id_8EC9 == 1 )
        self._id_5BC2 = undefined;
}

_id_8B94()
{
    if ( isdefined( self._id_6683 ) && self._id_6683 )
        return 0;

    if ( self.team == "allies" )
        return 0;

    if ( isdefined( self._id_5BC2 ) && self._id_0088 == self._id_5BC2 )
        return 0;

    if ( distancesquared( self.origin, self._id_0088.origin ) > 250000 )
        return 0;

    return 1;
}

_id_8B38()
{
    return 1 + _func_0A3( 4 );
}

_id_2EE8()
{
    self._id_0794._id_625B = 0;
}

_id_7D4D()
{
    _id_7D62();
}

_id_A797()
{
    var_0 = 0;
    waittillframeend;

    if ( !isalive( self._id_0088 ) )
        return var_0;

    if ( !isplayer( self._id_0088 ) )
        return var_0;

    if ( self._id_0088 common_scripts\utility::_id_3794( "player_is_invulnerable" ) )
        var_0 = 0.3 + _func_0A3( 0.4 );

    return var_0;
}

_id_7718( var_0, var_1, var_2, var_3 )
{
    var_3 = var_3 * 20;

    for ( var_4 = 0; var_4 < var_3; var_4++ )
        waitframe();
}

_id_7D62()
{
    if ( !self _meth_8138() )
        return;

    if ( self._id_01D0 == "none" )
        return;

    if ( !isalive( self._id_0088 ) )
        return;

    if ( !isplayer( self._id_0088 ) )
    {
        self._id_0006 = self._id_15F2;
        return;
    }

    var_0 = distance( self._id_0088.origin, self.origin );
    _id_86CB( self._id_0088._id_489A._id_625A + var_0 * self._id_0088._id_489A._id_625C );
}

_id_7D61()
{
    self._id_0794._id_625B = gettime() + 3000;
}

_id_86CB( var_0 )
{
    if ( self._id_0794._id_625B > gettime() )
        return;

    if ( var_0 > 0 )
        self._id_0006 = 0;

    var_0 = var_0 * 1000;
    self._id_0794._id_6259 = gettime() + var_0;
    self._id_0794._id_0857 = 1;
}

_id_7223()
{
    self endon( "death" );
    self notify( "playeraim" );
    self endon( "playeraim" );

    for (;;)
    {
        var_0 = ( 0, 1, 0 );

        if ( self._id_0794._id_6259 > gettime() )
            var_0 = ( 1, 0, 0 );

        waitframe();
    }
}

_id_80E6( var_0, var_1, var_2 )
{
    var_3 = _func_0A5( -15, 15 );
    var_4 = _func_0A5( -15, 15 );
    self scaleovertime( 0.1, int( 2048 * var_1 ), int( 1152 * var_1 ) );
    self.y = 100 + var_4;
    self _meth_8080( 0.08 );
    self.y = 0 + var_4;
    self.x = self.x + var_3;

    if ( isdefined( var_2 ) )
        return;

    _id_80E5();
}

_id_80E7( var_0, var_1, var_2 )
{
    var_3 = 1;

    if ( var_2 )
        var_3 = -1;

    var_4 = _func_0A5( -15, 15 );
    var_5 = _func_0A5( -15, 15 );
    self scaleovertime( 0.1, int( 2048 * var_1 ), int( 1152 * var_1 ) );
    self.x = 1000 * var_3 + var_4;
    self _meth_8080( 0.1 );
    self.x = 0 + var_4;
    self.y = self.y + var_5;
    _id_80E5();
}

_id_80E5()
{
    self endon( "death" );
    var_0 = gettime();
    var_1 = 1;
    var_2 = 0.05;
    self.alpha = 0;
    self fadeovertime( var_2 );
    self.alpha = 1;
    wait( var_2 );
    _id_0321::_id_A643( var_0, 2 );
    self fadeovertime( var_1 );
    self.alpha = 0;
    wait( var_1 );
    self destroy();
}

_id_80E3()
{
    var_0 = 0.2;
    self.alpha = 0.7;
    self fadeovertime( var_0 );
    self.alpha = 0;
    wait( var_0 );
    self destroy();
}

_id_485A( var_0 )
{

}

_id_17FB( var_0 )
{

}

_id_2FFF( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isalive( self ) )
        return;

    if ( isdefined( self._id_554D ) )
        return;

    var_5 = gettime();

    if ( self._id_489A._id_80F0[var_0][var_1] == var_5 )
        return;

    if ( self._id_489A._id_80F0[var_0 + "_count"][var_1] == 1 )
        return;

    self._id_489A._id_80F0[var_0 + "_count"][var_1]++;
    self._id_489A._id_80F0[var_0][var_1] = var_5;
    self endon( "death" );

    switch ( var_1 )
    {
        case "bottom":
            var_6 = int( 640 );
            var_7 = int( 480 );

            if ( var_0 == "dirt" )
            {
                var_8 = _id_02C6::_id_2788( var_2, 1 );
                var_8 thread _id_80E6( var_0, var_4, 1 );
                var_8 _id_80E3();
            }
            else
            {
                var_8 = _id_02C6::_id_2788( var_2, 0 );
                var_8 _id_80E6( var_0, var_4 );
            }

            if ( isdefined( var_3 ) )
            {
                var_9 = _id_02C6::_id_2788( var_3, 0 );
                var_9 _id_80E6( var_0, var_4 );
            }

            break;
        case "left":
            var_8 = _id_02C6::_id_2788( var_2, 0, 1, 1 );
            var_8 _id_80E7( var_0, var_4, 1 );
            break;
        case "right":
            var_8 = _id_02C6::_id_2788( var_2, 0, 1, 1 );
            var_8 _id_80E7( var_0, var_4, 0 );
            break;
        default:
    }

    self._id_489A._id_80F0[var_0 + "_count"][var_1]--;
}

_id_73FF( var_0 )
{
    var_1 = _id_0321::_id_2F11;
    var_2 = _id_0321::_id_1800;
    var_3 = [];
    var_3["MOD_GRENADE"] = var_1;
    var_3["MOD_GRENADE_SPLASH"] = var_1;
    var_3["MOD_PROJECTILE"] = var_1;
    var_3["MOD_PROJECTILE_SPLASH"] = var_1;
    var_3["MOD_EXPLOSIVE"] = var_1;
    var_3["MOD_PISTOL_BULLET"] = var_2;
    var_3["MOD_RIFLE_BULLET"] = var_2;
    var_3["MOD_EXPLOSIVE_BULLET"] = var_2;
    self._id_4FEF = 0;

    for (;;)
    {
        self waittill( "damage", var_4, var_5, var_6, var_7, var_8 );
        var_0._id_29B2 = var_8;
        var_0._id_29B0 = gettime();
        self._id_4FEF = 1;
        self._id_29D6 = var_7;
        self._id_0063 = var_5;
        var_9 = undefined;

        if ( isdefined( self._id_62B6 ) )
            var_9 = self._id_62B6[var_8];

        if ( !isdefined( var_9 ) && isdefined( var_3[var_8] ) )
            var_9 = var_3[var_8];

        if ( getdvarint( "player_knockdown_mode" ) == 1 && _func_17B( var_8 ) )
            self notify( "player_do_knockdown", var_7 );

        if ( isdefined( var_9 ) )
        {
            waittillframeend;
            [[ var_9 ]]( var_7 );
        }
    }
}

_id_729D()
{
    self._id_729D = 3;
}

_id_73FD()
{
    _id_02F4::_id_7225();
    _id_02F4::_id_681E();

    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
    {
        var_1 = level.players[var_0];

        if ( getdvarint( "disable_player_regen" ) == 1 )
        {
            var_1 thread _id_66F8();
            var_1 thread _id_66FA();
            var_1 thread _id_925C();
        }
        else
            var_1 thread _id_4C19();

        var_1 thread _id_73B7( var_1.maxhealth * 0.35 );
        var_1 thread _id_299A();
    }

    setdvarifuninitialized( "player_death_world_body", 0 );
    waitframe();
    level._id_946D["take_cover"] = spawnstruct();
    level._id_946D["take_cover"].text = &"GAME_GET_TO_COVER";
    level._id_946D["take_cover"]._id_992C = 1;
    level._id_946D["use_medkit"] = spawnstruct();
    level._id_946D["use_medkit"].text = &"GAME_USE_A_MEDKIT";
    level._id_946D["use_medkit"]._id_992C = 2;
    level._id_946D["get_back_up"] = spawnstruct();
    level._id_946D["get_back_up"].text = &"GAME_LAST_STAND_GET_BACK_UP";
    level._id_946D["get_back_up"]._id_992C = 3;
}

_id_505C()
{
    if ( getdvarint( "4965", -999 ) == -999 || getdvarint( "988" ) == 5 )
        return 0;
    else
        return 1;
}

_id_299A()
{
    var_0 = -1;

    if ( !_id_505C() )
        return;

    _func_0C8( "4965", 30 );
    _func_0C8( "4513", 10 );
    _func_0C8( "5865", 15 );

    for (;;)
    {
        var_1 = getdvarint( "988", 1 );

        if ( var_1 != var_0 )
        {
            if ( var_1 > 1 && var_1 < 5 )
            {
                common_scripts\utility::_id_379A( "player_no_auto_blur" );
                _func_0C8( "3091", "0.0 -1.0 -1.0" );
            }
            else
            {
                common_scripts\utility::_id_3796( "player_no_auto_blur" );
                _func_0C8( "3091", "-1.0 -1.0 -1.0" );

                if ( isdefined( self._id_6DE6 ) )
                    self._id_6DE6 notify( "kill_active_flinch_fx" );
            }
        }

        var_0 = var_1;
        waitframe();
    }
}

_id_73FC()
{
    var_0 = 1;
    var_1 = 0;
    thread _id_729D();
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 0;
    var_7 = 1;
    var_8 = spawnstruct();
    thread _id_73FF( var_8 );
    thread _id_02F4::_id_AA81();
    thread _id_02F4::_id_AA85();
    self._id_18B2 = 0;
    var_9 = 1;

    for (;;)
    {
        waitframe();
        waittillframeend;

        if ( _id_0321::_id_5BE4() )
        {
            if ( isdefined( level._id_5BE6 ) )
                self thread [[ level._id_5BE6 ]]();
        }

        if ( self.health == self.maxhealth || common_scripts\utility::_id_3794( "medkit_remove_red_overlay_on_use" ) )
        {
            common_scripts\utility::_id_3796( "medkit_remove_red_overlay_on_use" );

            if ( common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
            {
                _id_730B();

                if ( getdvarint( "988", 1 ) >= 2 && getdvarint( "988", 1 ) < 5 )
                    _func_0C8( "3091", "0.0 -1.0 -1.0" );
            }

            if ( getdvarint( "disable_player_regen" ) == 1 )
            {
                var_9 = 1;
                _id_02E5::_id_844F( var_9 );
                self notify( "stop_overlay_pulse" );
            }

            var_7 = 1;
            var_3 = 0;
            var_2 = 0;
            continue;
        }

        if ( self.health <= 0 )
            return;

        var_10 = var_2;
        var_11 = self.health / self.maxhealth;

        if ( var_11 <= self._id_489A._id_4C1D && self._id_729D > 1 )
        {
            var_2 = 1;

            if ( !var_10 )
            {
                var_5 = gettime();

                if ( getdvarint( "player_knockdown_mode" ) == 2 )
                    self notify( "player_do_knockdown" );

                if ( getdvarint( "988", 1 ) >= 2 )
                    _func_0C8( "3091", "-1.0 -1.0 -1.0" );

                if ( common_scripts\utility::_id_3794( "near_death_vision_enabled" ) )
                {
                    waittillframeend;
                    waittillframeend;
                    var_12 = 0;

                    if ( isdefined( var_8._id_29B0 ) && var_8._id_29B0 == gettime() && isdefined( var_8._id_29B2 ) && _func_17B( var_8._id_29B2 ) )
                        var_12 = 1;

                    thread _id_1884( 2, 2 );
                    thread _id_0359::_id_845A( var_12 );
                }

                common_scripts\utility::_id_379A( "player_has_red_flashing_overlay" );
                var_3 = 1;

                if ( getdvarint( "disable_player_regen" ) == 1 )
                {
                    var_9 = 0.5;
                    self notify( "start_overlay_pulse" );
                }
            }
        }

        if ( getdvarint( "disable_player_regen" ) == 1 )
            _id_02E5::_id_844F( var_9 );

        if ( self._id_4FEF )
        {
            var_5 = gettime();
            self._id_4FEF = 0;
        }

        if ( self.health / self.maxhealth >= var_0 )
        {
            if ( gettime() - var_5 < self._id_489A._id_73FA )
                continue;

            if ( var_2 )
            {
                var_6 = var_11;

                if ( gettime() > var_5 + self._id_489A._id_5EB2 )
                    var_6 = var_6 + self._id_489A._id_7B95;

                if ( var_6 >= 1 )
                    _id_7B77();
            }
            else
                var_6 = 1;

            if ( var_6 > 1.0 )
                var_6 = 1.0;

            if ( var_6 <= 0 )
                return;

            if ( !( getdvarint( "disable_player_regen" ) == 1 ) )
                self _meth_8058( var_6 );

            var_0 = self.health / self.maxhealth;
            continue;
        }

        var_0 = var_7;
        var_13 = self._id_489A._id_AA8E;

        if ( self._id_0023 == 1 )
            var_13 = var_13 * 3;

        var_14 = var_0 - var_11 >= var_13;

        if ( self.health <= 1 )
            var_14 = 1;

        var_0 = self.health / self.maxhealth;
        self notify( "hit_again" );
        var_1 = 0;
        var_5 = gettime();
        thread _id_1884( 2, 0.8 );

        if ( !var_14 )
            continue;

        if ( common_scripts\utility::_id_3794( "player_is_invulnerable" ) )
            continue;

        common_scripts\utility::_id_379A( "player_is_invulnerable" );
        level notify( "player_becoming_invulnerable" );

        if ( var_3 )
        {
            var_4 = self._id_489A._id_5522;
            var_3 = 0;
        }
        else if ( var_2 )
            var_4 = self._id_489A._id_5523;
        else
            var_4 = self._id_489A._id_5524;

        var_7 = self.health / self.maxhealth;
        thread _id_740C( var_4 );
    }
}

_id_7B77()
{
    if ( !_id_95C9() )
        return;

    if ( isalive( self ) )
    {
        var_0 = self _meth_820E( "takeCoverWarnings" );

        if ( var_0 > 0 )
        {
            var_0--;
            self _meth_820F( "takeCoverWarnings", var_0 );
        }
    }
}

_id_740C( var_0 )
{
    if ( isdefined( self._id_3D48 ) && self._id_3D48 > gettime() )
        var_0 = var_0 * _id_447C( "flashbangedInvulFactor" );

    if ( var_0 > 0 )
    {
        if ( !isdefined( self._id_6736 ) )
            self._id_0022 = 0;

        self._id_00D1 = 1;
        wait( var_0 );
    }

    _id_A0C1();
    common_scripts\utility::_id_3796( "player_is_invulnerable" );
}

_id_2B95()
{
    if ( self.team == "allies" )
        self._id_3289 = 0.6;

    if ( self _meth_8138() )
    {
        if ( level._id_3FD4 >= 2 )
            self._id_3289 = 0.8;
        else
            self._id_3289 = 0.6;
    }
}

_id_00B3()
{
    if ( self.team == "allies" )
    {
        self._id_00B3 = 0.9;
        return;
    }

    if ( self _meth_8138() )
    {
        if ( level._id_3FD4 >= 2 )
        {
            if ( randomint( 100 ) < 33 )
                self._id_00B3 = 0.2;
            else
                self._id_00B3 = 0.5;
        }
        else if ( randomint( 100 ) < 33 )
            self._id_00B3 = 0;
        else
            self._id_00B3 = 0.2;
    }
}

_id_1884( var_0, var_1 )
{
    if ( common_scripts\utility::_id_3794( "player_no_auto_blur" ) )
        return;

    self notify( "blurview_stop" );
    self endon( "blurview_stop" );
    self _meth_82DD( var_0, 0 );
    waitframe();
    self _meth_82DD( 0, var_1 );
}

_id_7118( var_0 )
{
    _func_147( level._effect[var_0], self._id_6DE6, "TAG_ORIGIN" );
}

_id_5706()
{
    return self;
}

_id_727C()
{
    self endon( "death" );

    if ( !isdefined( self._id_6DE6 ) )
    {
        self._id_6DE6 = common_scripts\utility::_id_8FFC();
        self._id_6DE6._id_5EF7 = -1;
        self._id_6DE6._id_5EF9 = -1;
        self._id_6DE6._id_35A3[99] = "player_flinch_vfx_looping_25";
        self._id_6DE6._id_35A3[66] = "player_flinch_vfx_looping_50";
        self._id_6DE6._id_35A3[33] = "player_flinch_vfx_looping_75";
        self._id_6DE6._id_35A3[10] = "player_flinch_vfx_looping_100";
    }

    var_0 = -2;
    var_1 = getarraykeys( self._id_6DE6._id_35A3 );

    for ( var_2 = 0; var_2 < var_1.size - 1; var_2++ )
    {
        for ( var_3 = var_2 + 1; var_3 < var_1.size; var_3++ )
        {
            if ( var_1[var_3] < var_1[var_2] )
            {
                var_4 = var_1[var_3];
                var_1[var_3] = var_1[var_2];
                var_1[var_2] = var_4;
            }
        }
    }

    var_5 = [];

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_5[var_5.size] = var_1[var_2];

    var_6 = "none";
    var_7 = "";

    for (;;)
    {
        waittillframeend;
        waittillframeend;

        if ( var_0 != self.health )
        {
            if ( self.health == 100 )
                var_6 = "none";
            else
            {
                foreach ( var_2, var_9 in var_5 )
                {
                    if ( self.health < var_9 )
                    {
                        var_6 = self._id_6DE6._id_35A3[var_9];
                        break;
                    }
                }
            }
        }

        if ( getdvarint( "988", 1 ) > 1 && getdvarint( "988", 1 ) < 5 )
        {
            if ( var_6 != var_7 )
                thread _id_74A1( var_6 );
        }

        var_7 = var_6;
        var_0 = self.health;
        waitframe();
    }
}

_id_74A1( var_0 )
{
    self._id_6DE6 notify( "kill_active_flinch_fx" );

    if ( var_0 == "none" )
        return;

    _func_147( level._effect[var_0], self._id_6DE6, "TAG_ORIGIN" );
    self._id_6DE6 waittill( "kill_active_flinch_fx" );
    _func_148( level._effect[var_0], self._id_6DE6, "TAG_ORIGIN" );
}

_id_73B7( var_0 )
{
    wait 2;

    for (;;)
    {
        wait 0.2;

        if ( self.health <= 0 )
            return;

        var_1 = self.health / self.maxhealth;

        if ( var_1 > self._id_489A._id_4C1D )
            continue;

        if ( isdefined( self._id_2F21 ) && self._id_2F21 )
            continue;

        if ( isdefined( level._id_3FD5 ) )
            [[ level._id_3FD5 ]]( "breathing_hurt" );
        else
        {
            var_2 = "breathing_hurt";

            if ( _func_344( var_2 ) )
                self playlocalsound( var_2 );
        }

        var_3 = 0.1;

        if ( isdefined( level.player._id_489A._id_2979 ) )
            var_3 = level.player._id_489A._id_2979;

        wait( var_3 + _func_0A3( 0.8 ) );
    }
}

_id_391A( var_0 )
{
    level endon( "noHealthOverlay" );
    level endon( "reset_explicitBloodSplat" );
    var_1 = newhudelem();
    var_1.x = 0;
    var_1.y = 0;
    var_1 setshader( "fullscreen_lit_bloodsplat_01", 640, 480 );
    var_1._id_910A = 1;
    var_1.alignx = "left";
    var_1.aligny = "top";
    var_1.sort = 1;
    var_1.foreground = 0;
    var_1._id_00C6 = "fullscreen";
    var_1._id_01CA = "fullscreen";
    var_1._id_0084 = 1;
    var_1.color = ( var_0, 0, 0 );
    var_1._id_0137 = 1;
    level waittill( "reset_explicitBloodSplat" );
    var_1 destroy();
}

_id_4C19()
{
    self endon( "noHealthOverlay" );
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;

    if ( _func_135() )
    {
        var_0 setshader( "fullscreen_lit_bloodsplat_01", 640, 960 );

        if ( self == level.players[0] )
            var_0.y = var_0.y - 120;
    }
    else
        var_0 setshader( "fullscreen_lit_bloodsplat_01", 640, 480 );

    var_0._id_910A = 1;
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0._id_0084 = 1;
    var_0.color = ( 0, 0, 0 );
    var_0.alpha = 0;
    var_0._id_0137 = 1;
    thread _id_4C1B( var_0 );
    thread _id_95C8();
    var_1 = 0.0;
    var_2 = 0.05;
    var_3 = 0.3;
    var_4 = 0;

    while ( isalive( self ) )
    {
        wait( var_2 );

        if ( self.maxhealth > self.health )
            var_4 = 1.0 - self.health / self.maxhealth * 0.5;
        else
            var_4 = 0;

        var_5 = var_4;
        var_5 = clamp( var_5, 0, 1 );

        if ( var_1 > var_5 )
        {
            if ( isdefined( self._id_3906 ) && self._id_3906 )
                var_1 = 0;
            else
                var_1 = var_1 - var_3 * var_2;
        }

        if ( var_1 < var_5 )
            var_1 = var_5;

        var_0.color = ( var_1, 0, 0 );

        if ( var_1 == 0 )
        {
            var_0.alpha = 0;
            continue;
        }

        if ( getdvarint( "988", 1 ) <= 1 || getdvarint( "988", 1 ) == 5 )
            var_0.alpha = 1;
    }

    thread _id_4C1A( var_0 );
}

_id_66FA()
{
    self endon( "noHealthOverlay" );
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;

    if ( _func_135() )
    {
        var_0 setshader( "combathigh_overlay_dark_edges", 640, 960 );

        if ( self == level.players[0] )
            var_0.y = var_0.y - 120;
    }
    else
        var_0 setshader( "combathigh_overlay_dark_edges", 640, 480 );

    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0._id_0084 = 1;
    var_0.color = ( 0.7, 0, 0 );
    var_0.alpha = 0;
    var_1 = 0.7;
    var_2 = var_1;
    thread _id_4C1B( var_0 );
    thread _id_95C8();
    var_3 = 0.0;
    var_4 = 0.05;
    var_5 = 0.3;
    var_6 = 0.4;
    var_7 = 0;

    while ( isalive( self ) )
    {
        wait( var_4 );

        if ( common_scripts\utility::_id_562E( level._id_4C0A ) )
        {
            var_0.color = ( var_2, 0, 0 );

            if ( var_2 >= 0.1 )
                var_2 = var_2 - 0.1;
            else
                var_2 = 0;
        }
        else
        {
            var_0.color = ( var_2, 0, 0 );

            if ( var_2 < var_1 )
                var_2 = var_2 + 0.1;
            else
                var_2 = var_1;
        }

        if ( self.maxhealth > self.health && self.health <= 0.5 * self.maxhealth )
        {
            var_7 = 1.0 - self.health / self.maxhealth;
            var_8 = _func_22D( var_7, [ [ 0.5, 0 ], [ 0.8, 1.0 ] ] );
        }
        else
            var_8 = 0;

        var_8 = clamp( var_8, 0, var_6 );

        if ( var_3 > var_8 )
        {
            if ( isdefined( self._id_3906 ) && self._id_3906 )
                var_3 = 0;
            else
                var_3 = var_3 - var_5 * var_4;
        }

        if ( var_3 < var_8 )
            var_3 = var_8;

        if ( isdefined( self ) && isdefined( self._id_2F40 ) )
        {
            if ( self._id_2F40 == 1 )
            {
                if ( !isdefined( self._id_4C0B ) )
                    self._id_4C0B = var_8;

                if ( self._id_4C0B > 0 )
                    self._id_4C0B = self._id_4C0B - 0.01;

                if ( self._id_4C0B < 0 )
                    self._id_4C0B = 0;
            }
            else
            {
                if ( !isdefined( self._id_4C0B ) )
                    self._id_4C0B = 0;

                if ( self._id_4C0B < var_8 )
                    self._id_4C0B = self._id_4C0B + 0.01;

                if ( self._id_4C0B > var_8 )
                {
                    self._id_4C0B = var_8;
                    self._id_2F40 = undefined;
                }
            }

            var_8 = self._id_4C0B;
        }

        if ( var_3 == 0 )
        {
            var_0.alpha = 0;
            continue;
        }

        if ( getdvarint( "988", 1 ) <= 1 || getdvarint( "988", 1 ) == 5 )
            var_0.alpha = var_8;
    }
}

_id_66F8()
{
    self endon( "noHealthOverlay" );
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;

    if ( _func_135() )
    {
        var_0 setshader( "fullscreen_lit_bloodsplat_01", 640, 960 );

        if ( self == level.players[0] )
            var_0.y = var_0.y - 120;
    }
    else
        var_0 setshader( "fullscreen_lit_bloodsplat_01", 640, 480 );

    var_0._id_910A = 1;
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 0;
    var_0._id_0084 = 1;
    var_0.color = ( 0, 0, 0 );
    thread _id_4C1B( var_0 );
    var_1 = 0.0;
    var_2 = 0.05;
    var_3 = 0.3;
    var_4 = 0.2;

    while ( isalive( self ) )
    {
        self waittill( "damage" );
        var_1 = var_0.color[0];
        var_1 = var_1 + var_4;
        var_1 = clamp( var_1, 0, 1 );
        var_0.color = ( var_1, 0, 0 );

        if ( var_1 == 0 )
            var_0.alpha = 0;
        else if ( getdvarint( "988", 1 ) <= 1 || getdvarint( "988", 1 ) == 5 )
            var_0.alpha = 1;

        thread _id_66F9( var_0 );
    }

    thread _id_4C1A( var_0 );
}

_id_66F9( var_0 )
{
    self endon( "damage" );
    var_1 = 0;
    var_2 = 2.5;
    var_3 = 0.05;
    var_4 = 1.5;
    wait( var_4 );
    var_5 = var_0.color[0];

    while ( isalive( self ) )
    {
        wait( var_3 );
        var_1 = var_1 + var_3;
        var_0.color = ( _func_2CA( var_5, 0, var_1 / var_2 ), 0, 0 );

        if ( var_0.color[0] == 0 )
            break;
    }
}

_id_925C()
{
    self endon( "noHealthOverlay" );
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;

    if ( _func_135() )
    {
        var_0 setshader( "combathigh_overlay_dark_edges", 640, 960 );

        if ( self == level.players[0] )
            var_0.y = var_0.y - 120;
    }
    else
        var_0 setshader( "combathigh_overlay_dark_edges", 640, 480 );

    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 0;
    var_0._id_0084 = 1;
    var_0.color = ( 1, 0, 0 );
    thread _id_4C1B( var_0 );

    while ( isalive( self ) )
    {
        self waittill( "start_overlay_pulse" );
        thread _id_925B( var_0 );
        self waittill( "stop_overlay_pulse" );
        thread _id_93DD( var_0 );
    }
}

_id_925B( var_0 )
{
    self endon( "stop_overlay_pulse" );
    var_1 = 0.05;
    var_2 = 0.05;
    var_3 = 0.5;
    var_4 = 0.45;
    var_5 = 1;
    var_6 = var_5;
    var_0.alpha = var_4;

    while ( isalive( self ) )
    {
        if ( common_scripts\utility::_id_562E( level._id_4C0A ) )
        {
            var_0.color = ( var_6, 0, 0 );

            if ( var_6 >= 0.1 )
                var_6 = var_6 - 0.1;
            else
                var_6 = 0;
        }
        else
        {
            var_0.color = ( var_6, 0, 0 );

            if ( var_6 <= var_5 )
                var_6 = var_6 + 0.1;
            else
                var_6 = var_5;
        }

        var_0 fadeovertime( var_3 );
        var_0.alpha = 0;
        wait( var_3 );
        var_0 fadeovertime( var_3 );
        var_0.alpha = var_4;
        wait( var_3 );
    }
}

_id_93DD( var_0 )
{
    var_1 = 0.5;
    var_0 fadeovertime( var_1 );
    var_0.alpha = 0;
}

_id_7DCE()
{
    if ( getdvarint( "disable_player_regen" ) == 1 )
    {
        level.player thread _id_66F8();
        level.player thread _id_66FA();
        level.player thread _id_925C();
        var_0 = level.player.health / level.player.maxhealth;

        if ( var_0 <= level.player._id_489A._id_4C1D && level.player._id_729D > 1 )
            self notify( "start_overlay_pulse" );
    }
}

_id_4C1C()
{
    self endon( "noHealthOverlay" );
    var_0 = _func_19B( self );
    var_0.x = 0;
    var_0.y = 0;

    if ( _func_135() )
    {
        var_0 setshader( "vfx_blood_screen_overlay", 640, 960 );

        if ( self == level.players[0] )
            var_0.y = var_0.y - 120;
    }
    else
        var_0 setshader( "vfx_blood_screen_overlay", 640, 480 );

    var_0._id_910A = 1;
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 0;
    var_0._id_0084 = 1;
    thread _id_4C1B( var_0 );
    thread _id_95C8();
    var_1 = 0.0;
    var_2 = 0.05;

    for ( var_3 = 0.3; isalive( self ); var_0.alpha = var_1 )
    {
        wait( var_2 );
        var_4 = 1.0 - self.health / self.maxhealth;
        var_5 = var_4 * var_4 * 1.2;
        var_5 = clamp( var_5, 0, 1 );

        if ( var_1 > var_5 )
            var_1 = var_1 - var_3 * var_2;

        if ( var_1 < var_5 )
            var_1 = var_5;
    }
}

_id_4C1A( var_0 )
{
    self endon( "noHealthOverlay" );
    var_1 = 0;
    var_2 = 0.0;

    for ( var_1 = 0; var_1 < 80; var_1++ )
    {
        var_3 = var_2 / 80.0;
        var_0.color = ( 255.0, var_3, 0 );
        var_2 = var_2 + 1.0;
        waitframe();
    }
}

_id_95C8()
{
    while ( isalive( self ) )
    {
        common_scripts\utility::_id_379C( "player_has_red_flashing_overlay" );
        _id_95C7();
    }
}

_id_0932( var_0 )
{
    if ( level._id_258F )
        self.fontscale = 2;
    else
        self.fontscale = 1.6;

    self.x = 0;
    self.y = -36;
    self.alignx = "center";
    self.aligny = "bottom";
    self._id_00C6 = "center";
    self._id_01CA = "middle";

    if ( !isdefined( self._id_14E6 ) )
        return;

    self._id_14E6.x = 0;
    self._id_14E6.y = -40;
    self._id_14E6.alignx = "center";
    self._id_14E6.aligny = "middle";
    self._id_14E6._id_00C6 = "center";
    self._id_14E6._id_01CA = "middle";

    if ( level._id_258F )
        self._id_14E6 setshader( "popmenu_bg", 650, 52 );
    else
        self._id_14E6 setshader( "popmenu_bg", 650, 42 );

    self._id_14E6.alpha = 0.5;
}

_id_2DBA()
{
    self endon( "being_destroyed" );
    level.player waittill( "medkit_heal_complete" );
    thread _id_2DB8( 1 );
}

_id_27C9()
{
    var_0 = _func_19B( self );
    var_0 _id_0932();
    var_0 thread _id_2DBC();
    var_0 thread _id_2DB9();
    var_1 = undefined;

    if ( _id_0321::_id_55DE( self ) )
        var_1 = level._id_946D["get_back_up"]._id_992C;
    else if ( getdvarint( "disable_player_regen" ) == 0 )
        var_1 = level._id_946D["take_cover"]._id_992C;
    else if ( level.player _meth_844A( "ui_player_medkits" ) > 0 && _id_02E5::_id_55B6() )
    {
        var_1 = level._id_946D["use_medkit"]._id_992C;
        var_0 thread _id_2DBA();
    }
    else
        var_1 = level._id_946D["take_cover"]._id_992C;

    _func_226( &"create_warning_elem", 1, var_1 );
    return var_0;
}

_id_27C8()
{
    var_0 = _func_19B( self );
    var_0 _id_0932();
    thread _id_2DBB( var_0 );
    var_0 thread _id_2DBC();
    var_0 thread _id_2DB9();

    if ( _id_0321::_id_55DE( self ) )
        var_0 settext( level._id_946D["get_back_up"].text );
    else if ( getdvarint( "disable_player_regen" ) == 0 )
        var_0 settext( level._id_946D["take_cover"].text );
    else if ( level.player _meth_844A( "ui_player_medkits" ) > 0 && _id_02E5::_id_55B6() )
        var_0 settext( level._id_946D["use_medkit"].text );

    var_0.fontscale = 2;
    var_0.alpha = 1;
    var_0.color = ( 1, 0.9, 0.9 );
    var_0.sort = 1;
    var_0.foreground = 1;
    return var_0;
}

_id_A789()
{
    self endon( "hit_again" );
    self endon( "player_downed" );
    self waittill( "damage" );
}

_id_2DBB( var_0 )
{
    var_0 endon( "being_destroyed" );
    _id_A789();
    var_1 = !isalive( self );
    var_0 thread _id_2DB8( var_1 );
}

_id_2DBC()
{
    self endon( "being_destroyed" );
    common_scripts\utility::_id_3C9F( "missionfailed" );
    thread _id_2DB8( 1 );
}

_id_2DB9()
{
    self endon( "being_destroyed" );

    while ( !_func_078() )
        waitframe();

    thread _id_2DB8( 0 );
}

_id_2DB8( var_0 )
{
    self notify( "being_destroyed" );
    self._id_172B = 1;

    if ( var_0 )
    {
        self fadeovertime( 0.5 );
        self.alpha = 0;
        wait 0.5;
    }

    self notify( "death" );
    self destroy();
    _func_226( &"destroy_warning_elem", 1, var_0 );
}

_id_60AA( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_172B ) )
        return 0;

    return 1;
}

_id_3DDB( var_0, var_1 )
{
    self endon( "death" );
    var_0 = var_0 * 2;
    var_2 = var_0 - self.fontscale;
    self _meth_8085( var_1 );
    self.fontscale = self.fontscale + var_2;
}

_id_39C4( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.8;
    var_5 = 0.5;
    var_6 = var_4 * 0.1;
    var_7 = var_4 * ( 0.1 + var_1 * 0.2 );
    var_8 = var_4 * ( 0.1 + var_1 * 0.1 );
    var_9 = var_4 * 0.3;
    var_10 = var_4 - var_6 - var_7 - var_8 - var_9;

    if ( var_10 < 0 )
        var_10 = 0;

    var_11 = 0.8 + var_1 * 0.1;
    var_12 = 0.5 + var_1 * 0.3;

    if ( _id_60AA( var_0 ) )
    {
        if ( !var_3 )
        {
            var_0 fadeovertime( var_6 );
            var_0.alpha = var_2 * 1.0;
        }
    }

    if ( isdefined( var_0 ) )
        var_0 thread _id_3DDB( 1.0, var_6 );

    wait( var_6 + var_7 );

    if ( _id_60AA( var_0 ) )
    {
        if ( !var_3 )
        {
            var_0 fadeovertime( var_8 );
            var_0.alpha = var_2 * var_11;
        }
    }

    wait( var_8 );

    if ( _id_60AA( var_0 ) )
    {
        if ( !var_3 )
        {
            var_0 fadeovertime( var_9 );
            var_0.alpha = var_2 * var_12;
        }
    }

    if ( isdefined( var_0 ) )
        var_0 thread _id_3DDB( 0.9, var_9 );

    wait( var_9 );
    wait( var_10 );
}

_id_95C9()
{
    if ( isdefined( level._id_2704 ) )
        return 0;

    if ( isdefined( self._id_A019 ) && self._id_A019 == 1 )
        return 0;

    if ( isdefined( self._id_A2C8 ) )
        return 0;

    return 1;
}

_id_8B75()
{
    if ( !isalive( self ) )
        return 0;

    if ( self _meth_806F() )
        return 0;

    if ( isdefined( self._id_3401 ) )
        return 0;

    if ( self._id_00CE )
        return 0;

    if ( level._id_6256 )
        return 0;

    if ( !_id_95C9() )
        return 0;

    if ( self._id_3FD4 > 0 && !_id_02D2::_id_5FE3() )
        return 0;

    var_0 = self _meth_820E( "takeCoverWarnings" );

    if ( var_0 <= 3 )
        return 0;

    if ( getdvarint( "show_get_to_cover_warning", 1 ) == 0 )
        return 0;

    return 1;
}

_id_95C7()
{
    self endon( "hit_again" );
    self endon( "damage" );
    var_0 = undefined;

    if ( _id_8B75() )
    {
        if ( 1 )
            var_0 = _id_27C9();
        else
            var_0 = _id_27C8();

        var_1 = gettime() + self._id_489A._id_5EB2;
        _id_39C4( var_0, 1, 1, 0 );

        while ( gettime() < var_1 && isalive( self ) && common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
            _id_39C4( var_0, 0.9, 1, 0 );

        if ( isalive( self ) )
            _id_39C4( var_0, 0.65, 0.8, 0 );

        if ( _id_60AA( var_0 ) )
        {
            var_0 fadeovertime( 1.0 );
            var_0.alpha = 0;
        }

        _id_39C4( var_0, 0, 0.6, 1 );
    }

    wait 0.5;
    self notify( "take_cover_done" );
    self notify( "hit_again" );
}

_id_730B()
{
    common_scripts\utility::_id_3796( "player_has_red_flashing_overlay" );

    if ( common_scripts\utility::_id_3794( "near_death_vision_enabled" ) )
    {
        self _meth_8237();
        thread _id_0359::_id_7DD7();
    }

    if ( !isdefined( self._id_2F21 ) || !self._id_2F21 )
    {
        if ( isdefined( level._id_3FD5 ) )
            [[ level._id_3FD5 ]]( "breathing_better" );
        else
        {
            var_0 = "breathing_better";

            if ( _func_344( var_0 ) )
                self playlocalsound( var_0 );
        }
    }

    self notify( "take_cover_done" );
}

_id_4C1B( var_0 )
{
    self waittill( "noHealthOverlay" );
    var_0 destroy();
}

_id_7D6E()
{
    waittillframeend;
    _id_8724( 1 );
}

_id_5265()
{
    var_0 = isdefined( level._id_578F ) && level._id_578F;

    if ( self _meth_820E( "takeCoverWarnings" ) == -1 || var_0 )
        self _meth_820F( "takeCoverWarnings", 9 );
}

_id_50F7()
{
    self notify( "new_cover_on_death_thread" );
    self endon( "new_cover_on_death_thread" );
    self waittill( "death" );

    if ( !common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
        return;

    if ( !_id_95C9() )
        return;

    var_0 = self _meth_820E( "takeCoverWarnings" );

    if ( var_0 < 10 )
        self _meth_820F( "takeCoverWarnings", var_0 + 1 );
}

_id_1371()
{
    var_0 = self.origin;
    wait 5;

    if ( _id_13AA( var_0 ) )
        level._id_1383[level._id_1383.size] = var_0;
}

_id_13AA( var_0 )
{
    return distancesquared( self.origin, var_0 ) < 19600;
}

_id_1370()
{
    level._id_1383 = [];
    level.player._id_64A5 = 1;
    wait 1;

    for (;;)
    {
        level.player thread _id_1371();
        level.player._id_64A5 = 1;
        var_0 = [];
        var_1 = level._id_1383.size - 5;

        if ( var_1 < 0 )
            var_1 = 0;

        for ( var_2 = var_1; var_2 < level._id_1383.size; var_2++ )
        {
            if ( !level.player _id_13AA( level._id_1383[var_2] ) )
                continue;

            var_0[var_0.size] = level._id_1383[var_2];
            level.player._id_64A5 = 0;
        }

        level._id_1383 = var_0;
        wait 1;
    }
}

_id_1372()
{
    level.player waittill( "death" );
    var_0 = getdvarint( "autodifficulty_playerDeathTimer" );
    var_0 = var_0 - 60;
    setdvar( "autodifficulty_playerDeathTimer", var_0 );
}

_id_1373()
{
    var_0 = gettime();

    for (;;)
    {
        if ( level.player _meth_8342() )
            var_0 = gettime();

        level._id_99EC = gettime() - var_0;
        waitframe();
    }
}

_id_4F58( var_0, var_1 )
{
    _id_4F57( var_0, var_1 * 100, 1 );
}

_id_4F56( var_0, var_1 )
{
    _id_4F57( var_0, var_1, 0 );
}

_id_4F5D()
{
    level._id_4F70 = 0;

    if ( isdefined( level._id_4F6A ) )
    {
        for ( var_0 = 0; var_0 < level._id_4F6A.size; var_0++ )
            level._id_4F6A[var_0] destroy();
    }

    level._id_4F6A = [];
}

_id_4F59( var_0 )
{
    if ( !isdefined( level._id_4F6F ) )
        level._id_4F6F = [];

    if ( !isdefined( level._id_4F6F[var_0] ) )
    {
        var_1 = newhudelem();
        var_1.x = level._id_2B56;
        var_1.y = level._id_2B53 + level._id_4F70 * 15;
        var_1.foreground = 1;
        var_1.sort = 100;
        var_1.alpha = 1.0;
        var_1.alignx = "left";
        var_1._id_00C6 = "left";
        var_1.fontscale = 1.0;
        var_1 settext( var_0 );
        level._id_4F6F[var_0] = 1;
    }
}

_id_4F57( var_0, var_1, var_2 )
{
    _id_4F59( var_0 );
    var_1 = int( var_1 );
    var_3 = 0;

    if ( var_1 < 0 )
    {
        var_3 = 1;
        var_1 = var_1 * -1;
    }

    var_4 = 0;
    var_5 = 0;
    var_6 = 0;

    for ( var_7 = 0; var_1 >= 10000; var_1 = var_1 - 10000 )
    {

    }

    while ( var_1 >= 1000 )
    {
        var_1 = var_1 - 1000;
        var_4++;
    }

    while ( var_1 >= 100 )
    {
        var_1 = var_1 - 100;
        var_5++;
    }

    while ( var_1 >= 10 )
    {
        var_1 = var_1 - 10;
        var_6++;
    }

    while ( var_1 >= 1 )
    {
        var_1 = var_1 - 1;
        var_7++;
    }

    var_8 = 0;
    var_9 = 10;

    if ( var_4 > 0 )
    {
        _id_4F5A( var_4, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_5, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_6, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_7, var_8 );
        var_8 = var_8 + var_9;
    }
    else if ( var_5 > 0 || var_2 )
    {
        _id_4F5A( var_5, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_6, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_7, var_8 );
        var_8 = var_8 + var_9;
    }
    else if ( var_6 > 0 )
    {
        _id_4F5A( var_6, var_8 );
        var_8 = var_8 + var_9;
        _id_4F5A( var_7, var_8 );
        var_8 = var_8 + var_9;
    }
    else
    {
        _id_4F5A( var_7, var_8 );
        var_8 = var_8 + var_9;
    }

    if ( var_2 )
    {
        var_10 = newhudelem();
        var_10.x = 204.5;
        var_10.y = level._id_2B53 + level._id_4F70 * 15;
        var_10.foreground = 1;
        var_10.sort = 100;
        var_10.alpha = 1.0;
        var_10.alignx = "left";
        var_10._id_00C6 = "left";
        var_10.fontscale = 1.0;
        var_10 settext( "." );
        level._id_4F6A[level._id_4F6A.size] = var_10;
    }

    if ( var_3 )
    {
        var_11 = newhudelem();
        var_11.x = 195.5;
        var_11.y = level._id_2B53 + level._id_4F70 * 15;
        var_11.foreground = 1;
        var_11.sort = 100;
        var_11.alpha = 1.0;
        var_11.alignx = "left";
        var_11._id_00C6 = "left";
        var_11.fontscale = 1.0;
        var_11 settext( " - " );
        level._id_4F6A[level._id_4F70] = var_11;
    }

    level._id_4F70++;
}

_id_4F5C( var_0, var_1 )
{
    _id_4F59( var_0 );
    _id_4F5B( var_1, 0 );
    level._id_4F70++;
}

_id_4F5A( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2.x = 200 + var_1 * 0.65;
    var_2.y = level._id_2B53 + level._id_4F70 * 15;
    var_2.foreground = 1;
    var_2.sort = 100;
    var_2.alpha = 1.0;
    var_2.alignx = "left";
    var_2._id_00C6 = "left";
    var_2.fontscale = 1.0;
    var_2 settext( var_0 + "" );
    level._id_4F6A[level._id_4F6A.size] = var_2;
}

_id_4F5B( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2.x = 200 + var_1 * 0.65;
    var_2.y = level._id_2B53 + level._id_4F70 * 15;
    var_2.foreground = 1;
    var_2.sort = 100;
    var_2.alpha = 1.0;
    var_2.alignx = "left";
    var_2._id_00C6 = "left";
    var_2.fontscale = 1.0;
    var_2 settext( var_0 );
    level._id_4F6A[level._id_4F6A.size] = var_2;
}

_id_07E1()
{
    level._id_8F64 = ::_id_1377;
    setdvar( "aa_player_kills", "0" );
    setdvar( "aa_enemy_deaths", "0" );
    setdvar( "aa_enemy_damage_taken", "0" );
    setdvar( "aa_player_damage_taken", "0" );
    setdvar( "aa_player_damage_dealt", "0" );
    setdvar( "aa_ads_damage_dealt", "0" );
    setdvar( "aa_time_tracking", "0" );
    setdvar( "aa_deaths", "0" );
    setdvar( "player_cheated", 0 );
    level._id_1378 = [];
    thread _id_07F8();
    thread _id_07EB();
    thread _id_07E9();
    common_scripts\utility::flag_set( "auto_adjust_initialized" );
    common_scripts\utility::flag_init( "aa_main_" + level._id_015D );
    common_scripts\utility::flag_set( "aa_main_" + level._id_015D );
}

_id_07F8()
{
    waittillframeend;

    for (;;)
        wait 0.2;
}

_id_07E9()
{
    level.player endon( "death" );
    level._id_7222 = 0;

    for (;;)
    {
        if ( level.player _id_0321::_id_5663() )
        {
            level._id_7222 = gettime();

            while ( level.player _id_0321::_id_5663() )
                waitframe();

            continue;
        }

        waitframe();
    }
}

_id_07EB()
{
    for (;;)
    {
        level.player waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
        _id_0799( "aa_player_damage_taken", var_0 );

        if ( !isalive( level.player ) )
        {
            _id_0799( "aa_deaths", 1 );
            return;
        }
    }
}

_id_1377( var_0 )
{
    if ( !isdefined( level._id_1376 ) )
        level._id_1376 = [];

    common_scripts\utility::_id_3C9F( "auto_adjust_initialized" );
    level._id_1378[var_0] = [];
    level._id_1376[var_0] = 0;
    common_scripts\utility::_id_3C9F( var_0 );

    if ( getdvar( "aa_zone" + var_0 ) == "" )
    {
        setdvar( "aa_zone" + var_0, "on" );
        level._id_1376[var_0] = 1;
        _id_07F9();
        setdvar( "start_time" + var_0, getdvar( "aa_time_tracking" ) );
        setdvar( "starting_player_kills" + var_0, getdvar( "aa_player_kills" ) );
        setdvar( "starting_deaths" + var_0, getdvar( "aa_deaths" ) );
        setdvar( "starting_ads_damage_dealt" + var_0, getdvar( "aa_ads_damage_dealt" ) );
        setdvar( "starting_player_damage_dealt" + var_0, getdvar( "aa_player_damage_dealt" ) );
        setdvar( "starting_player_damage_taken" + var_0, getdvar( "aa_player_damage_taken" ) );
        setdvar( "starting_enemy_damage_taken" + var_0, getdvar( "aa_enemy_damage_taken" ) );
        setdvar( "starting_enemy_deaths" + var_0, getdvar( "aa_enemy_deaths" ) );
    }
    else if ( getdvar( "aa_zone" + var_0 ) == "done" )
        return;

    common_scripts\utility::flag_waitopen( var_0 );
    _id_1379( var_0 );
}

_id_1379( var_0 )
{
    setdvar( "aa_zone" + var_0, "done" );
    var_1 = getdvarfloat( "start_time" + var_0 );
    var_2 = getdvarint( "starting_player_kills" + var_0 );
    var_3 = getdvarint( "aa_enemy_deaths" + var_0 );
    var_4 = getdvarint( "aa_enemy_damage_taken" + var_0 );
    var_5 = getdvarint( "aa_player_damage_taken" + var_0 );
    var_6 = getdvarint( "aa_player_damage_dealt" + var_0 );
    var_7 = getdvarint( "aa_ads_damage_dealt" + var_0 );
    var_8 = getdvarint( "aa_deaths" + var_0 );
    level._id_1376[var_0] = 0;
    _id_07F9();
    var_9 = getdvarfloat( "aa_time_tracking" ) - var_1;
    var_10 = getdvarint( "aa_player_kills" ) - var_2;
    var_11 = getdvarint( "aa_enemy_deaths" ) - var_3;
    var_12 = 0;

    if ( var_11 > 0 )
    {
        var_12 = var_10 / var_11;
        var_12 = var_12 * 100;
        var_12 = int( var_12 );
    }

    var_13 = getdvarint( "aa_enemy_damage_taken" ) - var_4;
    var_14 = getdvarint( "aa_player_damage_dealt" ) - var_6;
    var_15 = 0;
    var_16 = 0;

    if ( var_13 > 0 && var_9 > 0 )
    {
        var_15 = var_14 / var_13;
        var_15 = var_15 * 100;
        var_15 = int( var_15 );
        var_16 = var_14 / var_9;
        var_16 = var_16 * 60;
        var_16 = int( var_16 );
    }

    var_17 = getdvarint( "aa_ads_damage_dealt" ) - var_7;
    var_18 = 0;

    if ( var_14 > 0 )
    {
        var_18 = var_17 / var_14;
        var_18 = var_18 * 100;
        var_18 = int( var_18 );
    }

    var_19 = getdvarint( "aa_player_damage_taken" ) - var_5;
    var_20 = 0;

    if ( var_9 > 0 )
        var_20 = var_19 / var_9;

    var_21 = var_20 * 60;
    var_21 = int( var_21 );
    var_22 = getdvarint( "aa_deaths" ) - var_8;
    var_23 = [];
    var_23["player_damage_taken_per_minute"] = var_21;
    var_23["player_damage_dealt_per_minute"] = var_16;
    var_23["minutes"] = var_9 / 60;
    var_23["deaths"] = var_22;
    var_23["gameskill"] = level._id_3FD4;
    level._id_1378[var_0] = var_23;
    var_24 = "Completed AA sequence: ";
    var_24 = var_24 + ( level._id_015D + "/" + var_0 );
    var_25 = getarraykeys( var_23 );

    for ( var_26 = 0; var_26 < var_25.size; var_26++ )
        var_24 = var_24 + ", " + var_25[var_26] + ": " + var_23[var_25[var_26]];

    _func_18D( var_24 );
}

_id_07EC( var_0, var_1 )
{
    _func_18D( var_0 + ": " + var_1[var_0] );
}

_id_07F9()
{

}

_id_0799( var_0, var_1 )
{
    var_2 = getdvarint( var_0 );
    setdvar( var_0, var_2 + var_1 );
}

_id_079A( var_0, var_1 )
{
    var_2 = getdvarfloat( var_0 );
    setdvar( var_0, var_2 + var_1 );
}

_id_7E23( var_0 )
{
    return 0;
}

_id_722E( var_0 )
{
    if ( [[ level._id_2970 ]]( var_0 ) )
        return 1;

    if ( isplayer( var_0 ) )
        return 1;

    if ( !isdefined( var_0._id_1FCF ) )
        return 0;

    return var_0 _id_7256();
}

_id_7256()
{
    return self._id_724D * 1.75 > self._id_6727;
}

_id_35FB( var_0, var_1, var_2 )
{

}

_id_1375( var_0, var_1, var_2, var_3 )
{
    _id_0799( "aa_enemy_deaths", 1 );

    if ( !isdefined( var_1 ) )
        return;

    if ( !_id_722E( var_1 ) )
        return;

    [[ level._id_47DE ]]( var_2, self._id_0065, var_3 );
    _id_0799( "aa_player_kills", 1 );
}

_id_1374( var_0, var_1, var_2, var_3, var_4, var_5, var_5 )
{
    if ( !isalive( self ) || self._id_0073 )
    {
        _id_1375( var_0, var_1, var_4, var_3 );
        return;
    }

    if ( !_id_722E( var_1 ) || var_0 <= 0 )
        return;

    _id_07EA( var_0, var_4, var_3 );
}

_id_07EA( var_0, var_1, var_2 )
{
    _id_0799( "aa_player_damage_dealt", var_0 );

    if ( !level.player _id_0321::_id_5663() )
    {
        [[ level._id_47D4 ]]( var_1, self._id_0065, var_2 );
        return 0;
    }

    if ( !_id_1D76( var_1 ) )
    {
        [[ level._id_47D4 ]]( var_1, self._id_0065, var_2 );
        return 0;
    }

    [[ level._id_47D5 ]]( var_1, self._id_0065, var_2 );
    _id_0799( "aa_ads_damage_dealt", var_0 );
    return 1;
}

_id_1D76( var_0 )
{
    if ( var_0 == "MOD_PISTOL_BULLET" )
        return 1;

    return var_0 == "MOD_RIFLE_BULLET";
}

_id_0929( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_2F07[var_0] ) )
        level._id_2F07[var_0] = [];

    var_3 = [];
    var_3["frac"] = var_1;
    var_3["val"] = var_2;
    level._id_2F07[var_0][level._id_2F07[var_0].size] = var_3;
}

_id_265E()
{
    return _id_0321::_id_554E() && _id_0321::_id_42B7().size == 1;
}

_id_52BD()
{
    if ( _id_505C() )
    {

    }
}
