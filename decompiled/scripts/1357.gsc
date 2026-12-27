// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    while ( !isdefined( level._id_947C ) )
        waittillframeend;

    while ( !isdefined( level._id_0A41 ) )
        waittillframeend;

    level._id_4752 = 128;
    level._id_4751 = [ "weapon_grenade", "weapon_projectile", "killstreak" ];
    level._id_0A41["zombie"] = level._id_0A41["player"];
    level._id_0A41["zombie"]["onAIConnect"] = _id_0547::_id_6AB7;
    level._id_0A41["zombie"]["on_killed"] = ::_id_6BD4;
    level._id_0A41["zombie"]["on_damaged"] = ::_id_6BD1;
    level._id_0A41["zombie"]["on_damaged_finished"] = ::_id_6BD3;
    level._id_0A41["zombie"]["is_hit_weak_point"] = ::_id_5714;
    level._id_0A41["zombie"]["spawn"] = ::_id_6BD7;
    level._id_0A41["zombie"]["think"] = _id_0547::_id_0A58;
    level._id_0A41["zombie"]["on_mutilate"] = ::_id_AC35;
    level._id_0A41["zombie"]["get_action_params"] = ::_id_AC22;
    level._id_0A41["zombie"]["move_mode"] = ::_id_AC6E;
    level._id_0A41["zombie"]["post_model"] = ::_id_AC1E;
    level._id_0A41["zombie"]["tesla_delayed_dmg"] = ::zombietesladelayeddmg;
    _func_0F8( "zombies" );
    level._id_087D = [ "s2", "t7", "s1" ];
    maps\mp\agents\_scripted_agent_anim_util::_id_5159( "zombie_generic" );
    maps\mp\agents\_scripted_agent_anim_util::_id_5159( "zombie_boss" );
    level._id_2775 = 0;
    level._id_2FDD = [];
    level._id_66BF = 0;
    _id_0566::init();
    _id_0564::init();
    _id_055C::init();
    _id_0563::init();
    _id_0567::init();
    _id_056B::init();

    if ( isdefined( level.initnewzombietypes ) )
        [[ level.initnewzombietypes ]]();

    if ( isdefined( level._id_AC1B ) )
        [[ level._id_AC1B ]]();

    if ( isdefined( level._id_AC27 ) )
        [[ level._id_AC27 ]]();

    if ( isdefined( level._id_AC2F ) )
        [[ level._id_AC2F ]]();

    if ( !isdefined( level._id_AC4F ) )
        level._id_AC4F = [];

    level._id_6F43 = 0;
    level thread _id_6013();
    level thread _id_63C7();
    level thread _id_63C1();
    level thread _id_5DE7();
    level thread _id_055A::_id_6B3F();
    level thread _id_63A6();
    level thread handlebadmeleevolumes();
    animscripts\notetracks_common::_id_7BF0();
    level thread maps\mp\zombies\_zombies_event_mtx7::init();
}

register_grenadier_immune_zombie_equipment( var_0 )
{
    if ( !isdefined( level.zmb_grenadier_immune_weapons ) )
        level.zmb_grenadier_immune_weapons = [];

    level.zmb_grenadier_immune_weapons = common_scripts\utility::_id_0F6F( level.zmb_grenadier_immune_weapons, var_0 );
}

register_persistent_tactical_zombie_equipment( var_0 )
{
    if ( !isdefined( level.persistent_ammo_tacticals ) )
        level.persistent_ammo_tacticals = [];

    level.persistent_ammo_tacticals = common_scripts\utility::_id_0F6F( level.persistent_ammo_tacticals, var_0 );
}

_id_6013()
{
    var_0 = _func_0B7();
    var_1 = 0;

    while ( var_0.size > 0 )
    {
        var_2 = var_0[var_0.size - 1];

        if ( isdefined( level._id_AC80 ) )
        {
            var_3 = _id_055A::_id_4562( var_2.origin );

            if ( isdefined( var_3 ) )
                var_2._id_AC66 = var_3;
        }

        var_0[var_0.size - 1] = undefined;
        var_1++;

        if ( var_1 % 20 == 0 )
            waitframe();
    }

    level._id_2456 = 1;
}

_id_63C7()
{
    level endon( "game_ended" );

    if ( !isdefined( level._id_AC80 ) )
        return;

    var_0 = 0.05;

    for (;;)
    {
        var_1 = 0;

        foreach ( var_3 in level.players )
        {
            if ( !isalive( var_3 ) )
                continue;

            if ( var_3.sessionstate != "spectator" && var_3.sessionstate != "intermission" )
            {
                var_4 = var_3 _id_055A::_id_462D();

                if ( isdefined( var_4 ) && !_id_0547::_id_5565( var_3._id_295A, var_4 ) )
                    var_3 notify( "zone_entered", var_4 );

                var_3._id_295A = var_4;
                wait( var_0 );
                var_1 = var_1 + var_0;
            }
        }

        if ( var_1 == 0 )
            wait( var_0 );
    }
}

_id_63C1()
{
    level endon( "game_ended" );

    if ( !isdefined( level._id_AC80 ) )
        return;

    var_0 = 0.5;
    var_1 = getentarray( "zombie_ledge_exploit", "targetname" );
    var_2 = [];

    foreach ( var_8, var_4 in level._id_AC80._id_ACB3 )
    {
        var_2[var_8] = [];

        foreach ( var_6 in var_1 )
        {
            if ( var_6._id_0165 == var_8 )
                var_2[var_8][var_2[var_8].size] = var_6;
        }
    }

    for (;;)
    {
        var_9 = 0;

        foreach ( var_11 in level.players )
        {
            if ( !isalive( var_11 ) )
                continue;

            var_11._id_571F = 0;
            var_11._id_A27F = 0;

            if ( var_11.sessionstate != "spectator" && var_11.sessionstate != "intermission" )
            {
                if ( isdefined( var_11._id_295A ) && length( var_11 _meth_833D() ) < 5 )
                {
                    var_11._id_A27F = 1;

                    foreach ( var_6 in var_2[var_11._id_295A] )
                    {
                        if ( var_11 istouching( var_6 ) )
                        {
                            var_11._id_571F = 1;
                            break;
                        }
                    }
                }
            }

            if ( isdefined( level._id_AB3B ) )
                var_11 [[ level._id_AB3B ]]( var_11._id_571F, var_11._id_A27F );

            wait( var_0 );
            var_9 = var_9 + var_0;
        }

        if ( var_9 == 0 )
            wait( var_0 );
    }
}

_id_5DE7()
{
    level endon( "game_ended" );
    self._id_AC67 = 0;
    self._id_AC37 = 2;

    for (;;)
    {
        waitframe();
        self._id_AC67 = 0;
    }
}

_id_7B4B()
{
    var_0 = undefined;
    var_1 = 0;

    foreach ( var_3 in maps\mp\agents\_agent_utility::_id_43FD( "all" ) )
    {
        if ( !var_3._id_0C29 )
            continue;

        var_4 = 0;

        foreach ( var_6 in level.players )
        {
            var_7 = var_6.origin - var_3.origin;
            var_8 = anglestoforward( var_6 _meth_8566() );
            var_9 = ( 1 - vectordot( var_8, vectornormalize( var_7 ) ) ) / 2;
            var_10 = common_scripts\utility::_id_5D93( length( var_7 ), 100, 10000, 0, 1 );

            if ( var_3 common_scripts\utility::_id_3794( "zombie_passive" ) )
                var_11 = 1;
            else
                var_11 = 0;

            var_4 = var_4 + ( var_9 + var_10 + var_11 );
        }

        if ( var_4 > var_1 )
        {
            var_0 = var_3;
            var_1 = var_4;
        }
    }

    if ( isdefined( var_0 ) )
    {
        var_14 = maps\mp\agents\_agent_utility::_id_45BB();
        var_0 _id_056D::_id_5A86();
        return 1;
    }
    else
        return 0;
}

_id_1F70( var_0 )
{
    return isdefined( maps\mp\agents\_agent_utility::_id_3B8C( var_0 ) );
}

_id_90BA( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = spawnstruct();
    thread _id_90BB( var_10, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    var_10 waittill( "spawnZombie_return", var_11 );
    return var_11;
}

_id_90BB( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    level._id_6F43 = level._id_6F43 + 1;
    waitframe();
    level._id_6F43 = level._id_6F43 - 1;

    if ( !isdefined( var_8 ) )
        var_8 = 0;

    if ( !isdefined( var_9 ) )
        var_9 = level._id_A980;

    if ( isdefined( level._id_1CC0 ) && !( isdefined( var_2 ) && isdefined( var_2.ignoreforcedzombietype ) ) )
        var_1 = common_scripts\utility::random( level._id_1CC0 );

    var_11 = _id_0547::_id_0A51( var_1 );
    var_6 = var_6 & !common_scripts\utility::_id_562E( var_11._id_2F9B );

    if ( isdefined( level._id_1CBF ) )
        var_2 = common_scripts\utility::random( level._id_1CBF );

    if ( isdefined( var_2 ) )
    {
        var_12 = var_2;

        if ( isdefined( var_12._id_AC8A ) )
            var_13 = var_12._id_AC8A;
        else
            var_13 = _id_055A::_id_4562( var_12.origin );
    }
    else
    {
        var_12 = _id_4696( var_1, isdefined( var_11._id_907C ), var_8 );
        var_13 = var_12._id_AC8A;
    }

    if ( !isdefined( var_12 ) )
        var_0 notify( "spawnZombie_return", undefined );
    else
    {
        if ( isdefined( var_12.requirenavmesh ) )
            var_4 = var_12.requirenavmesh;

        if ( var_4 && !var_12 _id_ABFD( var_12.origin, "not spawning because no navmesh" ) )
        {
            var_0 notify( "spawnZombie_return", undefined );
            return;
        }

        if ( !isdefined( var_11 ) )
        {
            var_0 notify( "spawnZombie_return", undefined );
            return;
        }

        if ( !common_scripts\utility::_id_3C83( "spawn_zombie_lock" ) )
            common_scripts\utility::flag_init( "spawn_zombie_lock" );

        common_scripts\utility::flag_waitopen( "spawn_zombie_lock" );
        common_scripts\utility::flag_set( "spawn_zombie_lock" );

        if ( var_5 && !_id_1F70( var_11._id_0A4B ) )
        {
            if ( _id_7B4B() )
            {
                var_14 = 0;

                while ( !_id_1F70( var_11._id_0A4B ) )
                {
                    waitframe();
                    var_14++;

                    if ( var_14 > 5 )
                        break;
                }
            }
        }

        common_scripts\utility::_id_3C7B( "spawn_zombie_lock" );

        if ( !_id_1F70( var_11._id_0A4B ) )
        {
            var_0 notify( "spawnZombie_return", undefined );
            return;
        }

        var_15 = gettime();

        if ( isdefined( var_11._id_5691 ) && var_11._id_5691 )
            var_16 = _id_0547::_id_902E( var_12, var_11, level._id_3772 );
        else
            var_16 = _id_0547::_id_90A0( var_12, var_11, level._id_3772, var_7, var_8, var_9, var_13 );

        if ( !isdefined( var_16 ) )
        {
            var_0 notify( "spawnZombie_return", undefined );
            return;
        }

        var_16._id_60E2 = var_11._id_60E2;
        var_16.maxhealth = maps\mp\gametypes\zombies::_id_1E59( var_11, var_16._id_901F );

        if ( common_scripts\utility::_id_562E( level.zmb_red_skull_mode_activated ) )
            level.zmb_global_zombie_health_multiplier = 2.7;

        if ( isdefined( level.zmb_global_zombie_health_multiplier ) && isdefined( level.zmb_global_zombie_health_multiplier_wave_start ) && level._id_A980 >= level.zmb_global_zombie_health_multiplier_wave_start )
            var_16.maxhealth = int( var_16.maxhealth * level.zmb_global_zombie_health_multiplier );

        if ( isdefined( level.zmb_temp_zombie_health_buff ) )
            var_16.maxhealth = int( var_16.maxhealth * level.zmb_temp_zombie_health_buff );

        if ( common_scripts\utility::_id_562E( level.zmb_disable_all_hitreacts ) )
            var_16._id_66EC = 1;

        var_16.health = int( var_16.maxhealth );

        if ( isdefined( var_10 ) )
        {
            if ( isdefined( var_10._id_6A37 ) )
                var_16.health = int( clamp( var_10._id_6A37, 0, var_16.maxhealth ) );

            if ( var_16._id_0A4B == "zombie_generic" )
            {
                if ( isdefined( var_10._id_3C70 ) )
                    var_16._id_3C70 = var_10._id_3C70;

                if ( isdefined( var_10._id_6A3C ) )
                    var_16._id_6A3C = var_10._id_6A3C;

                if ( isdefined( var_10._id_6A3D ) )
                    var_16._id_6A3D = var_10._id_6A3D;

                if ( isdefined( var_10._id_6A3F ) )
                    var_16._id_6A3F = var_10._id_6A3F;

                if ( isdefined( var_10._id_6A2C ) )
                {
                    foreach ( var_18 in var_10._id_6A2C )
                        var_16._id_1CF1 = var_10._id_6A2C;
                }
            }
        }

        var_16._id_6250 = 0;
        var_16._id_2FDA = 0;
        var_16._id_0186 = var_12;

        if ( isdefined( var_12 ) )
        {
            var_12 _id_A0DA();
            var_12._id_AC3D[var_12._id_AC3D.size] = var_16;

            if ( common_scripts\utility::_id_562E( var_12.traversalvalidationfailed ) || !common_scripts\utility::_id_562E( var_12.validitytestresult ) )
                var_16 thread handlebrokenspawnervstraversalplacement();
        }

        var_16._id_2B61 = var_3;
        var_16._id_0C29 = var_6;
        var_16._id_5B89 = [];
        var_16 _id_A135();

        if ( _func_2BF( var_16 ) && common_scripts\utility::_id_562E( level._id_AC31 ) )
        {
            setdvar( "spawnZombiesWithEyes", 1 );
            var_16 thread _id_0547::_id_ABF1( "zmb_eye_glow" );
        }

        var_16 _meth_8173( "zombies" );
        var_16 thread _id_3219();

        if ( _func_2BF( var_16 ) )
        {
            var_20 = common_scripts\utility::_id_98E7( isdefined( var_11._id_AC6D ), var_11._id_AC6D, var_1 );
            var_16 _meth_8550( var_20 );
        }

        level notify( "zombie_spawned", var_16 );

        if ( isdefined( var_12._id_8C95 ) )
        {
            var_21 = undefined;
            var_22 = _id_0547::_id_4282( var_12 );
            var_23 = var_22["height"];

            if ( isdefined( var_23 ) )
                var_21 = int( var_23 );

            var_16 thread _id_0540::_id_ABA4( var_12.origin, var_12.angles, var_21, undefined, var_12 );
        }

        var_16 thread _id_054E::_id_3102( "spawn", var_16._id_0A4B );
        var_0 notify( "spawnZombie_return", var_16 );
    }
}

_id_A0DA()
{
    if ( !isdefined( self._id_AC3D ) )
        self._id_AC3D = [];

    var_0 = [];

    foreach ( var_2 in self._id_AC3D )
    {
        if ( !isalive( var_2 ) )
            continue;

        if ( var_2 _id_0547::_id_4B2C() )
            continue;

        var_0[var_0.size] = var_2;
    }

    self._id_AC3D = var_0;
}

_id_A135()
{
    var_0 = 1;

    if ( maps\mp\agents\humanoid\_humanoid_util::_id_56BC() )
        var_0 = 0;

    self _meth_8544( 1 );
    _id_0542::set_invalid_melee_pairing_reason( "crawler", !var_0 );
}

_id_4696( var_0, var_1, var_2 )
{
    var_3 = _id_055A::_id_4696( var_0, var_1, var_2 );

    if ( isdefined( var_3 ) )
        return var_3;

    return _id_4650( var_0 );
}

_id_4650( var_0 )
{
    var_1 = [];

    foreach ( var_3 in level._id_AC4F )
    {
        if ( level._id_AC80._id_ACB3[var_3._id_AC8A]._id_556E && var_3 _id_055A::_id_905C( var_0, 0 ) )
            var_1[var_1.size] = var_3;
    }

    return common_scripts\utility::random( var_1 );
}

_id_2AA5()
{
    self waittill( "death", var_0, var_1, var_2 );

    if ( !isplayer( var_0 ) )
        return;

    var_3 = var_0 getcurrentweapon();
    var_4 = maps\mp\_utility::getweaponclass( var_3 );
    var_5 = distance( var_0.origin, self.origin );

    if ( var_5 < level._id_4752 && var_4 == "weapon_shotgun" )
        _id_2AA6( var_0 );
    else if ( common_scripts\utility::_id_0F79( level._id_4751, var_4 ) )
        _id_2AAA();
}

_id_2AA6( var_0 )
{
    var_1 = self.origin + ( 0, 0, 32 );
    playfx( common_scripts\utility::_id_44F5( "mutant_gib_death" ), var_1 );
    _func_17F( 0.45, 0.35, var_1, 350 );

    if ( !isdefined( var_0 ) )
        return;

    var_0 _meth_82DD( 3.25, 0.1 );
    wait 0.1;
    var_0 _meth_82DD( 0, 0.1 );
}

_id_2AAA()
{
    var_0 = self.origin + ( 0, 0, 8 );
    self._id_18A8 _meth_8028();
    wait 0.1;
    _func_175( var_0, 128, 0, 5, 0 );
}

_id_2A9E()
{
    self waittill( "death" );

    if ( common_scripts\utility::_id_24A6() )
        playfx( common_scripts\utility::_id_44F5( "mutant_blood_pool" ), self.origin );
}

_id_AC15()
{
    thread _id_ABCF();
    thread _id_AB51();
    thread _id_ABA5();
    thread _id_ABEB();
    thread monitorstuckfortraversal();
    thread _id_AC04();
}

_id_ABCF()
{
    if ( _id_56E1() )
        return;

    var_0 = 55;
    self endon( "death" );
    level endon( "game_ended" );
    var_1 = self.origin;
    var_2 = gettime();

    for (;;)
    {
        wait 5;

        if ( _id_56E1() )
            continue;

        var_3 = distancesquared( self.origin, var_1 );
        var_4 = ( gettime() - var_2 ) / 1000;
        var_5 = var_3 > 16384;
        var_6 = _func_2BF( self ) && self._id_0BA4 == "melee" && isdefined( self._id_28D2 ) && distancesquared( self._id_28D2.origin, self.origin ) < 6400;
        var_7 = _id_0547::_id_4B24();
        var_8 = 0;

        if ( var_5 || var_6 || var_7 || _id_0547::_id_585E() || var_8 || common_scripts\utility::_id_3794( "zombie_passive" ) || _id_0547::_id_5565( self._id_0A4B, "zombie_fireman" ) || isdefined( self._id_08E1 ) || common_scripts\utility::_id_562E( self._id_509A ) )
        {
            var_1 = self.origin;
            var_2 = gettime();
        }

        if ( _id_0547::_id_5565( self._id_0A4B, "zombie_heavy" ) )
        {
            if ( !maps\mp\_utility::iszombiegameshattermode() || maps\mp\_utility::iszombiegameshattermode() && common_scripts\utility::_id_562E( self._id_6816 ) )
            {
                var_1 = self.origin;
                var_2 = gettime();
            }
        }

        if ( var_4 > var_0 )
            break;
    }

    _id_056D::_id_5A86();
}

_id_ABEB()
{
    var_0 = 2;
    var_1 = 10;
    var_2 = 10;
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_1 );
    wait( _func_0A3( var_0 ) );
    var_3 = 0;

    for (;;)
    {
        var_4 = common_scripts\utility::_id_562E( self._id_0C29 ) && !_id_0F0A( self );

        if ( var_4 )
            var_3 = var_3 + var_0;
        else
            var_3 = 0;

        if ( var_3 >= var_2 )
            _id_056D::_id_5A86();

        wait( var_0 );
    }
}

_id_0F0A( var_0 )
{
    foreach ( var_2 in level.players )
    {
        if ( var_2 _id_7230( var_0 ) )
            return 1;
    }

    return 0;
}

_id_7230( var_0 )
{
    if ( isdefined( var_0._id_5B89 ) )
    {
        var_1 = var_0._id_5B89[self getentitynumber()];

        if ( isdefined( var_1 ) && gettime() - var_1 < 5000 )
            return 1;
    }

    if ( _id_053A::_id_AC2B( self ) )
        return 1;

    var_2 = 780;
    var_3 = _func_0A7( 60 );
    var_4 = _func_0A7( 20 );
    var_5 = self geteye();
    var_6 = var_0.origin + ( 0, 0, 48 );
    var_7 = var_6 - var_5;

    if ( length( var_7 ) < var_2 )
        return 1;

    var_8 = anglestoforward( self getplayerangles() );
    var_9 = vectordot( vectornormalize( var_7 ), var_8 );

    if ( var_9 > var_4 )
        return 1;

    if ( var_9 < var_3 )
        return 0;

    var_10 = _func_07F( var_5, var_6, 0, self, var_0 );
    return var_10;
}

_id_ABA5()
{
    self endon( "death" );
    var_0 = -300;

    if ( isdefined( level._id_ABD3 ) )
        var_0 = level._id_ABD3;

    wait 1.0;
    var_1 = self.origin;

    for (;;)
    {
        if ( self _meth_8346() )
            var_1 = self.origin;

        if ( self.origin[2] < var_0 )
        {
            self._id_1DEB = 1;
            _id_056D::_id_5A86();
        }

        wait 1.0;
    }
}

monitorstuckfortraversal()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 30;

    if ( isdefined( self.stuckfortraversalthreshold ) )
        var_1 = self.stuckfortraversalthreshold;
    else
        var_1 = 8;

    var_2 = 1;
    var_3 = self.origin;

    for (;;)
    {
        wait( var_2 );

        if ( self._id_0BA4 != "move" )
            continue;

        var_4 = self _meth_8198();

        if ( !isdefined( var_4 ) )
            continue;

        var_5 = _func_0E1( var_3, self.origin );
        var_3 = self.origin;

        if ( var_5 > var_1 )
            continue;

        if ( common_scripts\utility::_id_562E( var_4._id_54F5 ) )
            continue;

        var_6 = _func_0E1( self.origin, var_4.origin );

        if ( var_6 > var_0 )
            continue;

        if ( isalive( var_4._id_98C3 ) )
            continue;

        var_7 = _func_082( var_4.origin, self.radius );

        if ( !isdefined( var_7 ) )
            var_7 = var_4.origin;

        var_4._id_98C3 = self;
        self setorigin( var_7, 0 );
        wait( var_2 );

        if ( _id_0547::_id_5565( var_4._id_98C3, self ) )
            var_4._id_98C3 = undefined;
    }
}

_id_6BD4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level notify( "onZombieKilled" );
    _id_0547::tackle_system_handle_zombie_death( self );

    if ( !_id_0547::_id_5767( self ) )
    {
        _id_0547::_id_376A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

        if ( isplayer( var_1 ) )
        {
            if ( isdefined( var_1._id_AC5D[self._id_0A4B] ) )
                var_1._id_AC5D[self._id_0A4B]++;
        }

        if ( isdefined( level._id_6BD5 ) )
            self [[ level._id_6BD5 ]]( var_1 );

        if ( var_4 == "drag_explosive_zombie_zm" )
            _id_4779( var_1, var_0 );
    }
    else if ( _func_1EF( self ) && _id_0547::_id_5767( self ) )
        _id_0547::check_allykilledfuncs( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

    var_9 = _id_0547::_id_AC4B( self.origin, "killed" );
    var_9 _id_0547::_id_AC48( "agent_type", self._id_0A4B );
    var_9 _id_0547::_id_AC48( "sWeapon", var_4 );
    var_9 _id_0547::_id_AC44( "iDamage", var_2 );
    var_9 _id_0547::_id_AC48( "sMeansOfDeath", var_3 );
    var_9 _id_0547::_id_AC42( "recycled", common_scripts\utility::_id_562E( self._id_AC10 ) );
    var_9 _id_0547::_id_AC4D();
    thread _id_0541::_id_6B4A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    thread _id_053C::_id_6AA4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    self _meth_83FF();
    _id_0547::_id_6B9E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

    if ( _id_0547::should_play_zombie_fx() )
        _id_90BC( self._id_08D9, var_3, var_4 );

    if ( isdefined( var_1 ) && _id_0547::_id_5767( var_1 ) && isplayer( var_1 ) )
    {
        var_10 = spawnstruct();
        var_10.player = var_1;
        var_10._id_ABE6 = level._id_5B95;
        var_10._id_4DCF = var_6;
        var_10._id_60B8 = var_3;
        var_10._id_01D0 = var_4;
        _id_0378::_id_8D74( "onZombieKilled", var_10 );
    }

    if ( isdefined( var_3 ) )
    {
        if ( var_3 == "MOD_MELEE" )
        {
            if ( isdefined( var_1._id_7F09 ) )
                var_1._id_7F09++;
        }
        else if ( _func_17B( var_3 ) )
        {
            if ( isdefined( var_1._id_394C ) )
                var_1._id_394C++;

            if ( var_3 == "MOD_GRENADE" || var_3 == "MOD_GRENADE_SPLASH" )
            {
                if ( isdefined( var_1._id_4868 ) )
                    var_1._id_4868++;
            }
        }
    }

    if ( isdefined( var_1.equipmentkills ) && isdefined( var_4 ) && _id_0547::_id_585C( var_4 ) )
        var_1.equipmentkills++;
}

_id_56E3( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "mod_explosive":
        case "mod_projectile_splash":
        case "mod_projectile":
        case "mod_grenade_splash":
        case "mod_grenade":
        case "splash":
            return 1;
        default:
            return 0;
    }
}

_id_4779( var_0, var_1 )
{
    var_2 = undefined;

    if ( isplayer( var_0 ) )
        var_2 = var_0;

    if ( isplayer( var_1 ) )
        var_2 = var_1;

    if ( !isplayer( var_2 ) )
        return;

    if ( !isdefined( var_2._id_18F2 ) )
        var_2._id_18F2 = 0;

    var_3 = gettime();
    var_4 = gettime();

    if ( isdefined( var_2._id_5B77 ) )
        var_4 = var_2._id_5B77;

    var_2._id_18F2++;
    var_2._id_5B77 = var_3;

    if ( var_3 - var_4 > 1000 )
    {
        var_2._id_18F2 = 1;
        return;
    }

    if ( var_2._id_18F2 >= 10 && maps\mp\_utility::_id_4571() == "mp_zombie_nest_01" )
        var_2 maps\mp\gametypes\zombies::_id_47C8( "ZM_BOMBER_10" );
}

_id_4788( var_0, var_1 )
{
    if ( !isplayer( var_1 ) || !isdefined( var_0 ) || !_id_0547::_id_5565( var_0._id_0A4B, "zombie_heavy" ) )
        return;

    if ( isdefined( var_0._id_0A4B ) && var_0._id_0A4B == "zombie_heavy" )
    {
        if ( !isdefined( var_0._id_20ED ) )
            var_0._id_20ED = 0;

        var_0._id_20ED++;

        if ( var_0._id_20ED >= 10 && maps\mp\_utility::_id_4571() == "mp_zombie_nest_01" )
            var_1 maps\mp\gametypes\zombies::_id_47C8( "ZM_CHARGE_10" );
    }
}

_id_90BC( var_0, var_1, var_2 )
{
    if ( !isdefined( self._id_18A8 ) )
        return;

    if ( isdefined( level._id_90BD ) )
    {
        var_3 = self [[ level._id_90BD ]]( var_1, var_2 );

        if ( var_3 )
            return;
    }

    var_4 = self._id_7AD3;

    if ( !isdefined( var_4 ) )
        return;

    if ( _id_0547::_id_2696( var_4 ) >= 3 )
    {
        thread _id_9038( var_0 );
        return;
    }

    _id_90B0( self._id_18A8, var_4, var_0 );
}

_id_90B0( var_0, var_1, var_2 )
{
    while ( var_1 > 0 )
    {
        var_3 = var_1 & 0 - var_1;
        thread _id_90AF( var_0, var_3, var_2 );
        var_1 = var_1 - var_3;
    }
}

_id_90AF( var_0, var_1, var_2 )
{
    if ( common_scripts\utility::_id_562E( var_0 _id_0541::_id_4559( var_1, undefined, "noFx" ) ) )
        return;

    var_3 = var_0 _id_0541::_id_4559( var_1, undefined, "torsoFX" );
    var_4 = var_0 _id_0541::_id_4559( var_1, undefined, "fxTagName" );
    _func_147( common_scripts\utility::_id_44F5( var_3 ), var_0, var_4 );
}

_id_9038( var_0 )
{
    var_1 = 3;

    if ( isdefined( level.splitscreen ) && level.splitscreen )
        var_1 = 1;

    var_2 = level._id_3EFD < var_1;

    if ( var_2 )
    {
        level._id_3EFD++;
        var_3 = common_scripts\utility::_id_44F5( "gib_full_body" );
    }
    else
        var_3 = common_scripts\utility::_id_44F5( "gib_full_body_cheap" );

    var_4 = level._id_2FDE["full"]["fxTagName"];
    _func_147( var_3, self._id_18A8, var_4 );
    var_5 = _id_0547::_id_4495();
    _func_351( level._id_2FDE["full"][var_5], undefined, self._id_18A8.origin );
    wait 3;

    if ( isdefined( self._id_18A8 ) )
        _func_148( var_3, self._id_18A8, var_4 );

    if ( var_2 )
        level._id_3EFD--;
}

_id_AC35( var_0 )
{
    _id_053C::_id_4F94( var_0 );
}

_id_5714( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( isdefined( var_8 ) && ( var_8 == "head" || var_8 == "helmet" ) )
        return 1;

    return 0;
}

_id_4136( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( isdefined( var_0.origin ) )
        return var_0.origin;

    if ( isdefined( var_0._id_0117.origin ) )
        return var_0._id_0117.origin;
}

_id_6BD1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( isdefined( self.zombie_shielding_func ) )
    {
        self thread [[ self.zombie_shielding_func ]]( var_2 );
        var_2 = 1;
    }

    if ( isplayer( var_1 ) && !_id_0547::_id_5565( var_4, "MOD_MELEE" ) )
        self.has_taken_bullet_damage = 1;

    var_11 = _id_0547::_id_AC4B( self.origin, "damaged" );
    var_11 _id_0547::_id_AC48( "agent_type", self._id_0A4B );
    var_11 _id_0547::_id_AC48( "sWeapon", var_5 );
    var_11 _id_0547::_id_AC44( "iDamage", var_2 );
    var_11 _id_0547::_id_AC48( "sMeansOfDeath", var_4 );
    var_11 _id_0547::_id_AC49( "inflictor_pos", _id_4136( var_0 ) );
    var_11 _id_0547::_id_AC49( "attacker_pos", _id_4136( var_1 ) );
    var_11 _id_0547::_id_AC42( "attacker_is_player", isplayer( var_1 ) || isplayer( var_0 ) );
    var_11 _id_0547::_id_AC4D();
    _id_2183( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    maps\mp\agents\_agents::_id_6A73( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

    if ( isdefined( var_1 ) && isplayer( var_1 ) )
    {
        var_12 = spawnstruct();
        var_12.player = var_1;
        var_12._id_ABE6 = self.origin;
        var_12._id_4DD1 = var_6;
        var_12._id_4DCF = var_8;
        var_12._id_60B8 = var_4;
        var_12._id_01D0 = var_5;
        _id_0378::_id_8D74( "onZombieDamaged", var_12 );
        var_1 thread checkhitzombies( var_5, self );

        if ( maps\mp\_utility::_id_4431( var_5 ) == var_1._id_76D8 )
            var_1._id_A9BA[var_1._id_76D9]._id_4DDE = var_1._id_A9BA[var_1._id_76D9]._id_4DDE + 1;
        else
        {
            var_13 = _id_0547::_id_4837( var_1, var_5 );

            if ( var_13 == -1 )
            {
                var_1._id_76D8 = "";
                var_1._id_76D9 = -1;
            }
            else
            {
                var_1._id_A9BA[var_13]._id_4DDE = var_1._id_A9BA[var_13]._id_4DDE + 1;
                var_1._id_76D8 = maps\mp\_utility::_id_4431( var_5 );
                var_1._id_76D9 = var_13;
            }
        }
    }
}

checkhitzombies( var_0, var_1 )
{
    self endon( "disconnect" );
    waittillframeend;

    if ( !isdefined( var_0 ) )
        return;

    if ( _id_0547::_id_5864( var_0 ) || issubstr( var_0, "turret" ) || _id_0547::_id_5865( var_0 ) || _id_0547::_id_585B( var_0 ) || _id_0547::_id_585C( var_0 ) || _id_0547::iszombieindirectweapon( var_0 ) )
        return;

    if ( !isdefined( self._id_5BA9[var_0] ) )
        self._id_5BA9[var_0] = 0;

    if ( self._id_5BA9[var_0] == gettime() )
        return;

    self._id_5BA9[var_0] = gettime();
    self._id_8B33++;
}

_id_2183( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( level._id_6BD2 ) )
        return;

    for ( var_11 = 0; var_11 < level._id_6BD2.size; var_11++ )
        self thread [[ level._id_6BD2[var_11] ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
}

_id_7BC6( var_0 )
{
    if ( !isdefined( level._id_6BD2 ) )
        level._id_6BD2 = [];

    level._id_6BD2[level._id_6BD2.size] = var_0;
}

_id_2D8D( var_0 )
{
    if ( isdefined( level._id_6BD2 ) )
        level._id_6BD2 = common_scripts\utility::_id_0F93( level._id_6BD2, var_0 );
}

_id_8BB0( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( common_scripts\utility::_id_562E( self.nomutilate ) && !common_scripts\utility::_id_562E( self.must_gib_head ) )
        return 0;

    var_11 = isdefined( var_1 ) && self _meth_864D( var_1 ) && isdefined( maps\mp\agents\humanoid\_humanoid::_id_45FB( var_5, var_1 ) );

    if ( var_11 )
        return 0;

    if ( _id_0547::_id_AC70() )
        return 0;

    if ( var_4 == "MOD_FALLING" )
        return 0;

    switch ( var_5 )
    {
        case "teslagun_zm_death":
        case "zombie_water_trap_mp":
        case "repulsor_zombie_mp":
        case "zombie_vaporize_mp":
            return 0;
    }

    return 1;
}

int_max( var_0, var_1 )
{
    var_2 = int( var_0 );
    var_3 = int( var_1 );

    if ( var_2 > var_3 )
        return var_2;

    return var_3;
}

_id_6BD3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = self.health;
    var_12 = 0;
    var_13 = _id_8BB0( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

    if ( var_13 )
    {
        if ( self.health > 0 )
            var_14 = clamp( var_2 / self.health, 0, 1 );
        else
            var_14 = 1;

        _id_0541::_id_9E19( var_7, var_8, var_4 );
        var_12 = _id_0541::_id_9E1D( var_8, var_5, var_4, var_14, var_1, var_7 );

        if ( var_12 && isdefined( var_1 ) )
            var_2 = self.health + 1;
    }

    if ( isdefined( var_1 ) && isplayer( var_1 ) && !isdefined( self._id_0094 ) )
    {
        var_15 = self._id_0BA4 != "melee";
        var_16 = isdefined( self._id_28D2 ) && self._id_28D2 == var_1;
        var_17 = isdefined( self._id_28D2 ) && !isplayer( self._id_28D2 );

        if ( var_15 || var_16 || var_17 )
        {
            if ( distancesquared( self.origin, var_1.origin ) <= self._id_29BE )
            {
                maps\mp\agents\humanoid\_humanoid_util::_id_867E( var_1 );
                thread maps\mp\agents\humanoid\_humanoid::_id_A909();
            }
        }
    }

    if ( isdefined( var_1 ) && isplayer( var_1 ) )
    {
        self._id_5B89[var_1 getentitynumber()] = gettime();
        self._id_5B88 = gettime();
        _id_A144( self, var_1, var_0, var_5, var_2, var_6, var_7, var_8, var_9, var_4 );
    }

    if ( maps\mp\_utility::_id_5697( var_4 ) && var_5 == "flamethrower_zm" && !common_scripts\utility::_id_562E( self.is_flamethrower_immune ) )
    {
        if ( common_scripts\utility::_id_562E( self.is_flamethrower_resistent ) )
            self _meth_8682( self.maxhealth * 0.025, 1, 10, "none", 0, var_1, var_5 );
        else
            self _meth_8682( self.maxhealth * 0.35, 1, 100, "none", 0, var_1, var_5 );
    }

    if ( maps\mp\_utility::_id_5755( var_4 ) )
        thread _id_0541::_id_2CD9();

    if ( !isdefined( self._id_6B53 ) || self._id_6B53 )
        self._id_6B53 = maps\mp\_utility::_id_5755( var_4 ) || var_4 == "MOD_IMPACT";

    thread _id_0541::_id_6ADD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    thread _id_0537::_id_6ADC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

    if ( !_id_0547::_id_1F4C() && self.health - var_2 <= 0 )
    {
        thread _id_0547::_id_AC36( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
        var_2 = int_max( 0, self.health - 1 );
    }

    if ( self._id_90DC == "dog" )
        self [[ level._id_AC1C ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else
    {
        _id_6ADE( var_2, var_4, var_5 );
        maps\mp\agents\humanoid\_humanoid::_id_6ADB( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    }

    _id_054E::_id_3102( "pain", self._id_0A4B );
    level notify( "zombie_damaged", self, var_1 );
    maps\mp\agents\_agents::_id_0A40( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

    if ( isalive( self ) )
    {
        if ( isplayer( var_1 ) && common_scripts\utility::_id_562E( var_1._id_5F5C ) && var_1 _id_0547::_id_4BA7( "specialty_class_suppressive_fire_zm" ) && maps\mp\_utility::isbulletdamage( var_4 ) )
            _id_054A::_id_0F38( var_1 );

        if ( var_12 && !_id_0547::_id_5774() )
            self suicide();
        else
            _id_A135();
    }
    else if ( isdefined( var_1 ) && isdefined( var_1._id_5F5C ) && var_1._id_5F5C )
        thread _id_0538::_id_6BD4( var_1, var_4, var_5, var_6, var_8 );
}

_id_5574( var_0, var_1 )
{
    return !( isdefined( var_0 ) != isdefined( var_1 ) || isdefined( var_0 ) && var_0 != var_1 );
}

_id_A144( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = var_0._id_4DE4;

    if ( isdefined( var_0._id_6730 ) )
        return;

    if ( isdefined( var_10 ) )
    {
        if ( !_id_5574( var_1, var_10._id_00E6 ) || !_id_5574( var_2, var_10._id_5BAE ) || gettime() != var_10._id_5C07 || var_8 != var_10._id_5BC6 || var_3 != var_10._id_5C10 )
            var_10._id_005C++;
    }
    else
    {
        var_10 = spawnstruct();
        var_10._id_005C = 1;
        var_0._id_4DE4 = var_10;
    }

    var_10._id_00E6 = var_1;
    var_10._id_5BAE = var_2;
    var_10._id_5C07 = gettime();
    var_10._id_5BC6 = var_8;
    var_10._id_5C10 = var_3;
}

_id_2EF2()
{
    return isdefined( self._id_4DE4 ) && self._id_4DE4._id_005C == 1;
}

_id_314F( var_0, var_1, var_2 )
{
    var_3 = 6;
    var_4 = 20;
    var_5 = _func_0DA( 30 );
    var_6 = self _meth_85D5( var_2._id_0F4B );
    var_7 = self _meth_85D5( var_2._id_0F4B + var_3 ) - var_6;

    if ( var_7 == ( 0, 0, 0 ) )
        return 0;

    var_8 = _func_0AE( _func_0DD( self.angles[1] + var_2._id_AAEA - _func_109( var_7 ) ) );

    if ( var_8 > var_4 )
        return 0;

    var_9 = self _meth_81AB( var_2._id_64A2 );

    if ( _func_211( var_6, var_9 ) > var_5 || !_func_2E6( var_9, self ) )
        return 0;

    return 1;
}

_id_9031( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3._id_5811 = 0;
    var_4 = maps\mp\agents\_scripted_agent_anim_util::_id_087C( var_0, var_1 );

    if ( !isdefined( var_4 ) )
        return var_3;

    var_5 = self _meth_83DB( var_4 );
    var_6 = maps\mp\agents\_scripted_agent_anim_util::_id_4416( var_2, var_5 );
    var_7 = var_6 == int( var_5 * 0.5 );

    if ( var_7 )
        return var_3;

    var_8 = self _meth_83D9( var_4, var_6 );
    var_9 = self _meth_83D8( var_4, var_6 );
    var_10 = 0.0;
    var_11 = 0.0;
    var_12 = 10.0;
    var_13 = 1.0 / var_12;

    for ( var_14 = 0; var_14 < var_12; var_14++ )
    {
        var_15 = _func_0AF( 1.0, var_11 + var_13 );
        var_16 = _func_083( var_9, var_11, var_15 );
        var_10 = var_10 + length( var_16 );
        var_11 = var_15;
    }

    var_17 = 0;

    if ( var_5 > 1 )
    {
        var_18 = var_5 - 1;
        var_19 = 360 / var_18;
        var_17 = -180 + var_6 * var_19;
    }

    var_3._id_5811 = 1;
    var_3._id_0873 = var_0;
    var_3._id_0EE8 = var_4;
    var_3._id_688B = var_5;
    var_3._id_37E2 = var_6;
    var_3._id_37E3 = var_8;
    var_3._id_0F4B = var_10;
    var_3._id_64A2 = _func_083( var_9, 0, 1.0 );
    var_3._id_AAEA = var_17;
    return var_3;
}

_id_6704()
{
    var_0 = 113;

    if ( isdefined( self.cornerlessturnmindegreeoverride ) )
        var_0 = self.cornerlessturnmindegreeoverride;

    var_1 = self _meth_83E6();

    if ( var_1 == ( 0, 0, 0 ) )
        return;

    var_2 = self.angles[1];
    var_3 = _func_109( var_1 );
    var_4 = _func_0DD( var_3 - var_2 );

    if ( _func_0AE( var_4 ) < var_0 )
        return;

    var_5 = self [[ maps\mp\agents\_agent_utility::_id_0A59( "get_action_params" ) ]]();
    var_6 = "turn_" + self._id_0108;
    var_7 = maps\mp\agents\_scripted_agent_anim_util::_id_087C( var_6, var_5 );

    if ( !isdefined( var_7 ) )
        return;

    var_8 = self _meth_83DB( var_7 );
    var_9 = maps\mp\agents\_scripted_agent_anim_util::_id_4416( var_4, var_8 );
    var_10 = var_9 == int( var_8 * 0.5 );

    if ( var_10 )
        return;

    var_12 = self _meth_83D8( var_7, var_9 );
    var_13 = _func_083( var_12 );
    var_14 = var_4 - _func_084( var_12 );
    var_15 = undefined;

    if ( getdvarint( "scr_zombieProjectedTurnLimiting" ) || common_scripts\utility::_id_562E( self.useprojectedturnlimiting ) )
    {
        var_16 = self _meth_8198();

        if ( isdefined( var_16 ) )
        {
            var_17 = 60;
            var_18 = distance( self.origin, var_16.origin );

            if ( var_18 <= var_17 )
                return;
        }

        var_15 = self _meth_81AB( _func_112( var_13, ( 0, var_14, 0 ) ) );
        var_19 = vectordot( var_1, var_15 - self.origin );

        if ( var_19 > 0 )
        {
            var_20 = var_19 - distance( self _meth_85D5( var_19 ), self.origin );
            var_21 = 3;

            if ( var_20 > var_21 )
                return;
        }
    }
    else
    {
        var_22 = length( var_13 );
        var_23 = self _meth_85D5( var_22 );
        var_24 = distance( self.origin, var_23 );
        var_25 = 50;

        if ( var_22 + var_25 > var_24 )
            return;

        var_15 = self _meth_81AB( var_13 );
    }

    var_26 = _func_2E6( var_15, self ) && _func_2DE( self.origin, var_15, self );

    if ( !var_26 )
        return;

    var_28 = spawnstruct();
    var_28._id_0EE8 = var_7;
    var_28._id_0873 = var_6;
    var_28._id_0EC1 = var_9;
    var_28._id_0EC3 = "anim deltas";
    var_28._id_6C37 = "face angle abs";
    var_28._id_6C38 = ( self.angles[0], self.angles[1] + var_14, self.angles[2] );
    return var_28;
}

_id_6BD0()
{
    var_0 = undefined;
    self._id_1E22 = undefined;
    var_1 = 0.1;
    var_2 = int( var_1 * 20 );

    for (;; wait( var_1 ) )
    {
        if ( maps\mp\agents\humanoid\_humanoid_move::_id_5810() )
            self._id_1E22 = undefined;
        else
        {
            var_3 = _id_6704();

            if ( isdefined( var_3 ) )
                return var_3;

            var_4 = self _meth_85D6();

            if ( !isdefined( var_4 ) )
                self._id_1E22 = undefined;
            else
            {
                var_5 = var_4["position"];
                var_6 = var_4["angle"];
                var_7 = _func_211( self.origin, var_5 );

                if ( var_7 > _func_0DA( 150 ) )
                {

                }
                else
                {
                    var_10 = !isdefined( self._id_1E22 ) || self._id_1E22._id_266C != var_5 || _func_0AE( _func_0DD( self._id_1E22._id_266F - var_6 ) ) > 20;

                    if ( var_10 )
                    {
                        if ( level._id_AC67 == level._id_AC37 )
                            continue;
                    }

                    if ( var_10 )
                    {
                        level._id_AC67++;
                        self._id_1E22 = spawnstruct();
                        self._id_1E22._id_266C = var_5;
                        self._id_1E22._id_266F = var_6;
                        var_11 = self [[ maps\mp\agents\_agent_utility::_id_0A59( "get_action_params" ) ]]();
                        var_12 = "turn_" + self._id_0108;
                        self._id_1E22._id_6748 = _id_9031( var_12, var_11, var_6 );
                        var_12 = var_12 + "_quick";
                        self._id_1E22._id_789D = _id_9031( var_12, var_11, var_6 );
                    }

                    var_0 = self._id_1E22._id_6748;

                    if ( var_0._id_5811 )
                    {
                        if ( _id_314F( var_5, var_6, var_0 ) )
                            break;
                    }

                    var_0 = self._id_1E22._id_789D;

                    if ( var_0._id_5811 )
                    {
                        if ( _id_314F( var_5, var_6, var_0 ) )
                            break;
                    }
                }
            }
        }
    }

    var_3 = spawnstruct();
    var_3._id_0EE8 = var_0._id_0EE8;
    var_3._id_0873 = var_0._id_0873;
    var_3._id_0EC1 = var_0._id_37E2;
    var_3._id_0EC3 = "code_move";
    var_3._id_6C37 = "face motion";
    return var_3;
}

_id_AC04()
{
    self endon( "death" );

    if ( !isdefined( level._id_AC58 ) )
    {
        level._id_AC58["walk"] = 100;
        level._id_AC58["run"] = 130;
        level._id_AC58["sprint"] = 130;
    }

    for (;;)
    {
        if ( maps\mp\agents\_scripted_agent_anim_util::_id_57E2() || self._id_0BA4 == "traverse" )
        {
            waitframe();
            continue;
        }

        self._id_64C2 = _id_4440();
        self._id_672D = _id_4440();
        self._id_9D0D = 1;
        self._id_4013 = 1;
        self._id_6481 = undefined;

        if ( isdefined( self._id_297D ) )
            self._id_0108 = [[ self._id_297D ]]();
        else if ( !maps\mp\agents\humanoid\_humanoid_move::is_passive_exempt() && common_scripts\utility::_id_3794( "zombie_passive" ) )
            self._id_0108 = "walk";
        else
            self._id_0108 = [[ maps\mp\agents\_agent_utility::_id_0A59( "move_mode" ) ]]();

        self._id_017D = level._id_AC58[self._id_0108];

        if ( maps\mp\agents\humanoid\_humanoid_util::_id_56BC() )
        {
            self._id_017D = 100;
            self._id_64C2 = self._id_4013;
        }

        common_scripts\utility::_id_A71A( 1.0, "speed_debuffs_changed" );
    }
}

_id_3219()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "move_loop", var_0 );

        switch ( var_0 )
        {
            case "fx_blood":
                _id_2773( "J_MainRoot", "gib_bloodpool" );
                break;
            case "fx_dust":
                _id_2773( "J_MainRoot", "crawl_dust" );
                break;
        }
    }
}

_id_2773( var_0, var_1 )
{
    var_2 = self gettagorigin( var_0 );
    var_3 = self _meth_8181( var_0 );
    playfx( common_scripts\utility::_id_44F5( var_1 ), var_2, anglestoforward( var_3 ), ( 0, 0, 1 ) );
}

_id_099B( var_0, var_1 )
{
    self._id_1CF1[var_0] = var_1;
}

_id_443F( var_0 )
{
    if ( !isdefined( self._id_1CF1 ) || !isdefined( self._id_1CF1[var_0] ) )
        return undefined;

    return self._id_1CF1[var_0];
}

_id_A0EC( var_0 )
{
    if ( !isdefined( var_0._id_1CF2 ) )
        return;

    self [[ var_0._id_1CF2 ]]( var_0 );
}

removebuffbyname( var_0 )
{
    if ( !isdefined( self._id_1CF1 ) || !isdefined( self._id_1CF1[var_0] ) )
        return;

    _id_7CD3( self._id_1CF1[var_0], var_0 );
}

_id_7CD3( var_0, var_1 )
{
    if ( !isdefined( var_0._id_1CF0 ) )
        return;

    self [[ var_0._id_1CF0 ]]( var_0 );
    self._id_1CF1[var_1] = undefined;
}

_id_4441()
{
    return 0.1;
}

_id_A0EE()
{
    self notify( "updateBuffs" );
    self endon( "updateBuffs" );
    self endon( "death" );
    var_0 = _id_4441();
    var_1 = 0;

    for (;;)
    {
        wait( var_0 );

        if ( !isdefined( self._id_1CF1 ) )
            continue;

        foreach ( var_4, var_3 in self._id_1CF1 )
        {
            _id_A0EC( var_3 );

            if ( !isdefined( var_3._id_5CC8 ) )
                continue;

            var_3._id_5CC8 = var_3._id_5CC8 - var_0;

            if ( var_3._id_5CC8 < 0 )
                _id_7CD3( var_3, var_4 );
        }

        self._id_1CF1 = _id_0547::_id_0FBF( self._id_1CF1 );
    }
}

_id_4440()
{
    var_0 = 1;

    if ( !isdefined( self._id_1CF1 ) )
        return var_0;

    foreach ( var_3, var_2 in self._id_1CF1 )
    {
        if ( !isdefined( var_2._id_90F0 ) )
            continue;

        var_0 = var_0 * var_2._id_90F0;
    }

    return var_0;
}

_id_A146()
{
    self notify( "updatePainSensor" );
    self endon( "updatePainSensor" );
    self endon( "death" );
    self._id_6DEA = spawnstruct();
    self._id_6DEA._id_5BC8 = gettime();
    self._id_6DEA._id_2994 = 0.0;
    var_0 = 0.05;
    var_1 = 5 * var_0;

    for (;;)
    {
        wait( var_0 );

        if ( gettime() > self._id_6DEA._id_5BC8 + 2000 )
            self._id_6DEA._id_2994 = self._id_6DEA._id_2994 - var_1;

        self._id_6DEA._id_2994 = max( self._id_6DEA._id_2994, 0 );

        if ( _id_5786() )
            self._id_6DEA._id_2994 = 0;
    }
}

_id_6ADE( var_0, var_1, var_2 )
{
    if ( isdefined( self._id_6ADF ) )
        [[ self._id_6ADF ]]( var_0, var_1, var_2 );

    if ( isdefined( var_2 ) && ( var_2 == "dna_aoe_grenade_zombie_mp" || var_2 == "trap_zm_mp" ) )
        return;

    if ( isdefined( var_2 ) && isdefined( level.nopainweapons[var_2] ) )
        return;

    self._id_6DEA._id_5BC8 = gettime();
    self._id_6DEA._id_2994 = self._id_6DEA._id_2994 + var_0;
}

_id_4510()
{
    var_0 = clamp( level._id_A980 / 15, 0, 1 );
    var_1 = _func_2CA( 0.1, 0.5, 1 - var_0 );
    return var_1 * self.maxhealth;
}

_id_8B9C()
{
    if ( _id_0547::_id_6720() )
        return 0;

    if ( !isdefined( self._id_6DEA ) )
        return 1;

    if ( self._id_6DEA._id_2994 > _id_4510() )
        return 1;

    return 0;
}

_id_5786()
{
    if ( isdefined( self._id_5382 ) && self._id_5382 )
        return 1;

    if ( isdefined( self._id_5381 ) && self._id_5381 )
        return 1;

    return 0;
}

_id_AC22()
{
    var_0 = [];
    var_1 = _id_0547::_id_0A51( self._id_0A4B );
    var_0["action_table"] = var_1._id_0879;
    var_0["dismember_state"] = maps\mp\agents\_scripted_agent_anim_util::_id_4156();
    var_0["zombie_subtype"] = self._id_0A4B;
    var_0["source_project"] = level._id_087D[0];
    var_0["move_style"] = self._id_648E;

    if ( common_scripts\utility::_id_3794( "zombie_passive" ) && !common_scripts\utility::_id_562E( self.ispassiveexempt ) )
        var_0["move_speed"] = "passive";
    else
        var_0["move_speed"] = self._id_0108;

    return var_0;
}

_id_6BD7( var_0, var_1, var_2 )
{
    _id_0547::_id_6BAA( var_0, var_1, var_2 );
    self._id_220D = ::_id_6BD0;
    self._id_648E = common_scripts\utility::random( getarraykeys( level._id_087E["zombie_generic"]["move_style"] ) );
    _id_0378::_id_8D74( "onZombieSpawn" );
    thread _id_0547::_id_4A58();
    var_3 = _id_0547::_id_AC4B( self.origin, "spawn" );
    var_3 _id_0547::_id_AC48( "agent_type", self._id_0A4B );
    var_3 _id_0547::_id_AC4D();

    if ( isdefined( level._id_AC60[self._id_0A4B] ) )
        level._id_AC60[self._id_0A4B]++;

    thread _id_ABE0();
}

_id_ABE0()
{
    var_0 = 0.2;
    self endon( "death" );
    wait( _func_0A3( var_0 ) );

    for (;;)
    {
        _func_0F6( self.origin, "script_zombie_enemy_pos: agent_type %s, angles %v, game_time_ms %d", self._id_0A4B, self.angles, gettime() );
        wait( var_0 );
    }
}

_id_AC1E()
{

}

zombietesladelayeddmg( var_0, var_1, var_2 )
{
    if ( common_scripts\utility::_id_562E( var_1 ) )
        var_0 = self.health;

    return var_0;
}

_id_AC6E()
{
    var_0 = self._id_901F;

    if ( common_scripts\utility::_id_562E( self._id_6941 ) && isdefined( level._id_ABDD ) )
        return level._id_ABDD[level._id_ABDD.size - 1];

    return _id_957E( var_0 );
}

_id_43ED()
{
    return ( gettime() - self._id_90AB ) * 0.001;
}

_id_4268()
{
    if ( isdefined( self._id_3C70 ) )
        return ( gettime() - self._id_3C70 ) * 0.001;
    else
        return ( gettime() - self._id_90AB ) * 0.001;
}

_id_43D2()
{
    var_0 = gettime();

    if ( isdefined( level._id_A98C ) )
        var_0 = var_0 - level._id_A98C;

    return var_0 * 0.001;
}

custom_solo_zombie_sprint_rule()
{
    if ( !isdefined( level.custom_solo_zombie_sprint_rule ) )
        return 1;
    else
        return [[ level.custom_solo_zombie_sprint_rule ]]();
}

_id_957E( var_0 )
{
    if ( !isdefined( level._id_ABDE ) )
    {
        level._id_ABDE = [ 0, 35, 70, 100 ];
        level._id_ABDD = [ "walk", "run", "sprint" ];
    }

    if ( custom_solo_zombie_sprint_rule() && maps\mp\agents\_agent_utility::_id_45BB( "zombie_generic" ) == 1 && _id_43D2() > 80 )
    {
        self._id_A977 = var_0;
        self._id_A975 = "sprint";
        self._id_6481 = 1;
        return "sprint";
    }

    var_1 = 3;

    if ( var_0 > 1 )
        var_2 = var_0 - 1;
    else
        var_2 = var_0;

    var_3 = var_2 * var_1;

    if ( var_0 < 4 )
        var_3 = 1;

    if ( !isdefined( self._id_6480 ) )
        self._id_6480 = 1;

    var_4 = 0;

    if ( self._id_0A4B == "zombie_generic" )
    {
        if ( isdefined( level._id_64B6 ) )
        {
            var_5 = self [[ level._id_64B6 ]]( var_0 );

            if ( isdefined( var_5 ) )
            {
                self._id_6480 = var_5;
                var_4 = 1;
            }
        }

        if ( isdefined( self._id_6A3D ) )
        {
            self._id_A975 = self._id_6A3D;
            self._id_6A3D = undefined;
            self._id_A977 = var_0;
        }

        if ( isdefined( self._id_6A3C ) )
        {
            self._id_6481 = self._id_6A3C;
            self._id_6A3C = undefined;
        }

        if ( isdefined( self._id_6A3F ) )
        {
            self._id_A978 = self._id_6A3F;
            self._id_6A3F = undefined;
        }
    }

    if ( !isdefined( self._id_A975 ) || self._id_A977 != var_0 )
    {
        self._id_A977 = var_0;
        self._id_A978 = _func_0A4( var_3, var_3 + 35 );

        if ( 0 )
        {
            if ( self._id_A978 >= 70 )
                self._id_A978 = 69;
        }

        for ( var_6 = 0; var_6 < level._id_ABDD.size; var_6++ )
        {
            if ( self._id_A978 >= level._id_ABDE[var_6] )
            {
                self._id_A975 = level._id_ABDD[var_6];
                self._id_A976 = common_scripts\utility::_id_5D93( self._id_A978, level._id_ABDE[var_6], level._id_ABDE[var_6 + 1], 0, 1 );
            }
        }
    }

    if ( common_scripts\utility::_id_562E( var_4 ) )
    {
        var_4 = 0;
        self._id_A978 = self._id_A978 + self._id_6480;

        for ( var_6 = 0; var_6 < level._id_ABDD.size; var_6++ )
        {
            if ( self._id_A978 >= level._id_ABDE[var_6] )
            {
                self._id_A975 = level._id_ABDD[var_6];
                self._id_A976 = common_scripts\utility::_id_5D93( self._id_A978, level._id_ABDE[var_6], level._id_ABDE[var_6 + 1], 0, 1 );
            }
        }
    }

    if ( isdefined( self._id_A976 ) && self._id_A976 == 1 )
        self._id_A976 = self._id_A976 - _func_0A5( 0.0, 0.25 );

    self._id_6481 = self._id_A976;
    return self._id_A975;
}

_id_ABFD( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_2E1( var_0 );
    var_5 = ( 0, 1, 1 );

    if ( !_id_0547::_id_2436( var_0, var_4, 8, 64 ) )
        return 0;

    if ( !isdefined( _func_082( var_0, 15, 64, 16, 0 ) ) )
        return 0;

    if ( isdefined( var_2 ) )
    {
        var_7 = level._id_AC80._id_ACB3[var_2];

        if ( !isdefined( var_7._id_74DC ) )
            return 0;

        var_8 = _func_326( var_0, var_7._id_74DC );

        if ( !isdefined( var_8 ) || var_8.size == 0 )
            return 0;

        if ( isdefined( var_3 ) && var_3 == "closet" )
        {
            var_9 = undefined;
            var_10 = [];
            var_11 = _func_32A( var_0, var_7._id_74DC );
            var_12 = isdefined( var_11 ) && var_11.size > 0;

            while ( !isdefined( var_9 ) )
            {
                var_11 = _func_32A( var_0, var_7._id_74DC );
                var_10 = common_scripts\utility::_id_0F73( var_10, var_11 );

                foreach ( var_14 in var_11 )
                    _func_32B( var_14, 0 );

                var_8 = _func_326( var_0, var_7._id_74DC );

                if ( !isdefined( var_8 ) || var_8.size == 0 )
                {
                    var_9 = 1;
                    continue;
                }

                if ( !isdefined( var_11 ) || var_11.size == 0 )
                    var_9 = 0;
            }

            foreach ( var_14 in var_10 )
                _func_32B( var_14, 1 );

            if ( !var_9 )
                self.traversalvalidationfailed = 1;

            if ( !var_12 )
                return 0;

            if ( !isdefined( self._id_3C5B ) )
                self._id_3C5B = var_10[0];
        }
    }

    return 1;
}

_id_5D9E( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2 ) )
        var_2 = ( 1, 1, 1 );

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( !isdefined( var_5 ) )
        var_5 = 0;

    {

    }
}

_id_AB51()
{
    if ( _id_56E1() )
        return;

    var_0 = 1;
    var_1 = 200;
    self endon( "death" );
    var_2 = undefined;
    var_3 = 0;

    for (;;)
    {
        self waittill( "bad_path", var_4 );
        var_5 = gettime() * 0.001;

        if ( !common_scripts\utility::_id_562E( self._id_57C0 ) && isdefined( var_2 ) && var_5 - var_2 < var_0 && !common_scripts\utility::_id_562E( self._id_5748 ) )
            var_3++;
        else
            var_3 = 0;

        var_2 = var_5;

        if ( var_3 > var_1 && !_id_56E1() )
            _id_056D::_id_5A86();
    }
}

_id_56E1()
{
    switch ( self._id_0A4B )
    {
        case "zombie_guardian":
        case "zombie_bob":
        case "zombie_boss_village":
            return 1;
    }

    if ( common_scripts\utility::_id_562E( self._id_56E1 ) )
        return 1;

    var_0 = _id_0547::_id_0A51( self._id_0A4B );

    if ( isdefined( var_0 ) && common_scripts\utility::_id_562E( var_0.exemptfromfailsafekill ) )
        return 1;

    return 0;
}

_id_63A6()
{
    _func_032( "ui_zm_last_alive_prompt", 0 );

    for (;;)
    {
        level common_scripts\utility::_id_A70A( "player_bleedout", "player_disconnected", "player_revived" );
        var_0 = 0;
        var_1 = 0;

        foreach ( var_3 in level.players )
        {
            if ( maps\mp\_utility::isreallyalive( var_3 ) )
                var_0++;

            var_1 = var_1 + ( var_3._id_6881 - var_3._id_178B );
        }

        if ( var_0 == 1 && var_1 > 0 )
        {
            _func_032( "ui_zm_last_alive_prompt", 1 );
            continue;
        }

        _func_032( "ui_zm_last_alive_prompt", 0 );
    }
}

giveplayersexp( var_0, var_1 )
{
    while ( !isdefined( level.players ) || level.players.size == 0 )
        waitframe();

    if ( isdefined( var_1 ) )
        var_2 = [ var_1 ];
    else
        var_2 = level.players;

    foreach ( var_1 in var_2 )
    {
        var_1 _id_054C::_id_AC23( var_0 );
        var_1 _id_0378::_id_8D74( "objective_complete", var_0 );
    }
}

handlebrokenspawnervstraversalplacement()
{
    var_0 = self;
    var_0 endon( "death" );
    wait 10;

    if ( !var_0 _id_0547::_id_4B2C() )
        var_0 _id_0547::_id_84CB();
}

handlebadmeleevolumes()
{
    var_0 = getentarray( "bad_melee_volume", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 thread badmeleevolumethink();
}

badmeleevolumethink()
{
    var_0 = self;

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( _func_2BF( var_1 ) && isalive( var_1 ) )
            var_1 thread enteredbadmeleevolume();
    }
}

enteredbadmeleevolume()
{
    var_0 = self;
    var_0 notify( "badMeleeVolume" );
    var_0 endon( "badMeleeVolume" );
    var_0 endon( "death" );

    if ( !common_scripts\utility::_id_562E( var_0.badmeleevolume ) )
    {
        var_0.badmeleevolume = 1;
        var_0.nopairmelee = 1;
        var_0 _id_0542::set_invalid_melee_pairing_reason( "badMeleeVolume", 1 );
    }

    waitframe();
    waittillframeend;
    var_0.badmeleevolume = undefined;
    var_0.nopairmelee = undefined;
    var_0 _id_0542::set_invalid_melee_pairing_reason( "badMeleeVolume", 0 );
}
