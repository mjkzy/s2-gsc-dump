// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_6092 = max( getintproperty( "scr_maxPerPlayerExplosives", 2 ), 1 );
    setdvarifuninitialized( "scr_minesKillOwner", 0 );
    level.player giveweapon( "combatknife_item_sp" );
    level._id_1B55 = 10;
    _id_8773();
    var_0 = 70;
    level._id_2330 = _func_0A7( var_0 );
    level._id_2332 = 20;
    level._id_2331 = 0.75;
    level._id_2333 = 192;

    if ( !isdefined( level._id_585D ) || !level._id_585D )
    {
        level._id_61E0 = 0.3;
        level._id_61E2 = 64;
        level._id_61E1 = 20;
        level._id_61DE = 200;
        level._id_61DC = 50;
        level._id_61DB = 250;
        level._id_61D9 = 46;
        level._id_61EF = -1;
        level._id_61CC = loadfx( "vfx/weaponimpact/bouncing_betty_launch_dirt" );
        level._id_61CF = loadfx( "vfx/dust/bouncing_betty_swirl" );
        level._id_61C8 = loadfx( "vfx/explosion/bouncing_betty_explosion" );
        level._id_61C2["enemy"] = loadfx( "vfx/lights/light_c4_blink" );
        level._id_61C2["friendly"] = loadfx( "vfx/lights/light_mine_blink_friendly" );
        level._id_61C7 = loadfx( "vfx/weaponimpact/small_mud_1" );
        level._id_2FB9 = 0.3;
        level._id_2FBB = 64;
        level._id_2FBA = 20;
        level._id_2FB8 = 200;
        level._id_2FB7 = 50;
        level._id_2FB6 = 250;
        level._id_2FB5 = 46;
        level._id_2FBD = -1;
        level._id_2FB3 = loadfx( "vfx/explosion/mine_explosion_dirt" );
        level._id_2FB2["enemy"] = loadfx( "vfx/lights/light_c4_blink" );
        level._id_2FB2["friendly"] = loadfx( "vfx/lights/light_mine_blink_friendly" );
    }

    level._id_4852 = [];
    level._id_61ED = [];
    level._id_08C7 = [];
    level._id_08C6 = 0;
    level.players[0] = level.player;
    level.player onplayerspawned();
    level._id_1DF7 = 0;
    level.teambased = 0;
    thread _id_1B54();
    thread _id_1B53();
    thread _id_A8AB();
}

_id_A8AB()
{
    for (;;)
    {
        level.player waittill( "grenade_fire", var_0, var_1 );

        if ( issubstr( var_1, "grenade_smoke" ) )
            var_0 thread _id_095F();
    }
}

_id_095F()
{
    self waittill( "explode" );
    var_0 = level._id_08C6;
    level._id_08C6++;
    level._id_08C7[var_0] = spawnstruct();
    level._id_08C7[var_0]._id_378F = self;
    level._id_08C7[var_0]._id_7573 = gettime();
    level._id_08C7[var_0]._id_23D1 = level._id_08C7[var_0]._id_7573 + animscripts\shg_asm\soldier\common\shared::_id_4337();
    level notify( "smoke_grenade_popped" );
    thread _id_0947( var_0 );
    thread _id_7C6B( var_0, self );
}

_id_0947( var_0 )
{
    wait 1;
    level._id_08C7[var_0]._id_6612 = [];

    if ( isdefined( self ) )
    {
        level._id_08C7[var_0]._id_6612[level._id_08C7[var_0]._id_6612.size] = _func_2E2( self.origin, ( 38, 110, 128 ), ( 0, 0, 0 ), "smoke" );
        level._id_08C7[var_0]._id_6612[level._id_08C7[var_0]._id_6612.size] = _func_2E2( self.origin, ( 38, 110, 128 ), ( 0, 45, 0 ), "smoke" );
        level._id_08C7[var_0]._id_6612[level._id_08C7[var_0]._id_6612.size] = _func_2E2( self.origin, ( 38, 110, 128 ), ( 0, 90, 0 ), "smoke" );
        level._id_08C7[var_0]._id_6612[level._id_08C7[var_0]._id_6612.size] = _func_2E2( self.origin, ( 38, 110, 128 ), ( 0, 135, 0 ), "smoke" );
    }
}

_id_7C6B( var_0, var_1 )
{
    while ( gettime() < level._id_08C7[var_0]._id_23D1 )
        waitframe();

    foreach ( var_3 in level._id_08C7[var_0]._id_6612 )
        _func_2E4( var_3 );

    level._id_08C7[var_0] = undefined;
}

_id_8996()
{
    var_0 = undefined;
    var_1 = getentarray( "preplanted_bouncingbetty_sp", "script_noteworthy" );

    foreach ( var_3 in var_1 )
    {
        var_3._id_A9E0 = "bouncingbetty_sp";

        if ( isdefined( var_3._id_82B2 ) && var_3._id_82B2 == "allies" )
            var_0 = level.player;

        if ( isdefined( var_3._id_8260 ) && var_3._id_8260 == "autoHeightAdjust_0" )
        {
            var_3 thread _id_61FA( var_0, 1, undefined, 1, 1 );
            continue;
        }

        var_3 thread _id_61FA( var_0, 1, 0.0, 1, 1 );
    }
}

_id_4CFD()
{
    if ( !_id_553D() )
        return 1;
    else
        return 0;
}

_id_553D()
{
    if ( level.player getcurrentweapon() != level.player._id_4853 || level.player getammocount( level.player._id_4853 ) == 0 || !level.player _meth_8346() )
        return 0;
    else
        return 1;
}

_id_5568()
{
    if ( level.player getcurrentweapon() != level.player._id_485B || level.player getammocount( level.player._id_485B ) == 0 || !level.player _meth_8346() )
        return 0;
    else
        return 1;
}

_id_4B21( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( self _meth_8319( var_2 ) )
            return 1;
    }

    return 0;
}

_id_9464( var_0, var_1 )
{
    if ( !isdefined( var_0 ) && isdefined( var_1 ) )
        return 0;

    if ( isdefined( var_0 ) && !isdefined( var_1 ) )
        return 0;

    if ( isdefined( var_0 ) && isdefined( var_1 ) )
        return var_0 == var_1;

    return 1;
}

_id_1B53()
{
    level.player endon( "death" );
    var_0 = 2;
    var_1 = undefined;
    var_2 = [ "bouncingbetty_sp", "t43_mine_sp", "m1a1_mine_sp" ];

    for (;;)
    {
        var_3 = undefined;

        if ( level.player _id_4B21( var_2 ) && level.player getcurrentweapon() != "none" )
        {
            foreach ( var_7, var_5 in var_2 )
            {
                var_6 = level.player getammocount( var_5 );

                if ( var_6 > 0 )
                {
                    var_3 = var_5;
                    break;
                }
            }
        }

        if ( !_id_9464( var_1, var_3 ) )
        {
            if ( isdefined( var_1 ) )
                _id_02AD::_id_060E( var_0 );

            var_1 = var_3;

            if ( isdefined( var_1 ) )
                _id_02AD::_id_060C( var_0, var_1 );
        }

        waitframe();
    }
}

_id_1B54()
{
    level.player endon( "death" );
    var_0 = 0;
    var_1 = "DPAD_UP";
    var_2 = level.player getcurrentweapon();
    var_3 = 1;
    var_4 = 1;
    var_5 = "";
    level.player._id_76DC = level.player getcurrentweapon();

    for (;;)
    {
        if ( 0 )
        {
            switch ( var_5 )
            {
                case "":
                    if ( 0 )
                    {
                        if ( !level.player _meth_8319( "s2_weapon_shovel" ) )
                            level.player giveweapon( "s2_weapon_shovel" );

                        level.player setactionslot( 2, "weapon", "s2_weapon_shovel" );
                        var_5 = "s2_weapon_shovel";
                    }
                    else if ( level.player _meth_8319( "bouncingbetty_sp" ) )
                    {
                        level.player giveweapon( "s2_weapon_shovel" );
                        var_5 = "s2_weapon_shovel";
                    }
                    else if ( level.player getammocount( level.player._id_4853 ) > 0 )
                    {
                        level.player giveweapon( "s2_weapon_shovel" );
                        var_5 = "bouncingbetty_sp";
                    }

                    break;
                case "bouncingbetty_sp":
                    if ( level.player getammocount( level.player._id_4853 ) == 0 )
                    {
                        if ( !level.player _meth_8319( "s2_weapon_shovel" ) )
                            level.player giveweapon( "s2_weapon_shovel" );

                        level.player setactionslot( 2, "weapon", "s2_weapon_shovel" );
                        var_5 = "s2_weapon_shovel";

                        if ( 1 && level.player getcurrentweapon() == "bouncingbetty_sp" )
                            level.player _meth_831B( "s2_weapon_shovel" );
                    }

                    break;
                case "s2_weapon_shovel":
                    if ( level.player getammocount( level.player._id_4853 ) > 0 )
                    {
                        level.player setactionslot( 2, "weapon", "bouncingbetty_sp" );
                        var_5 = "bouncingbetty_sp";

                        if ( level.player getcurrentweapon() == "s2_weapon_shovel" )
                        {
                            while ( level.player _meth_8128() )
                                waitframe();

                            if ( level.player getcurrentweapon() == "s2_weapon_shovel" )
                                level.player switchtoweapon( "bouncingbetty_sp" );
                        }

                        level.player takeweapon( "s2_weapon_shovel" );
                    }

                    break;
            }
        }
        else
        {
            var_6 = level.player _meth_8319( "bouncingbetty_sp" );
            var_7 = level.player getammocount( "bouncingbetty_sp" );
            var_8 = level.player _meth_8319( "t43_mine_sp" );
            var_9 = level.player getammocount( "t43_mine_sp" );
            var_10 = level.player _meth_8319( "m1a1_mine_sp" );
            var_11 = level.player getammocount( "m1a1_mine_sp" );

            if ( var_7 > 0 || var_9 > 0 || var_11 > 0 )
            {
                if ( level.player getcurrentweapon() != "bouncingbetty_sp" && level.player getcurrentweapon() != "t43_mine_sp" && level.player getcurrentweapon() != "m1a1_mine_sp" && level.player getcurrentweapon() != "none" )
                    level.player._id_76DC = level.player getcurrentweapon();

                if ( var_7 > 0 )
                    level.player setactionslot( 2, "weapon", "bouncingbetty_sp" );
                else if ( var_9 > 0 )
                    level.player setactionslot( 2, "weapon", "t43_mine_sp" );
                else if ( var_11 > 0 )
                    level.player setactionslot( 2, "weapon", "m1a1_mine_sp" );
            }
            else if ( var_6 || var_8 || var_10 )
            {
                wait 0.2;

                if ( var_6 )
                    level.player takeweapon( "bouncingbetty_sp" );
                else if ( var_8 )
                    level.player takeweapon( "t43_mine_sp" );
                else if ( var_10 )
                    level.player takeweapon( "m1a1_mine_sp" );

                if ( isdefined( level.player._id_76DC ) && level.player._id_76DC != "none" && level.player _meth_8319( level.player._id_76DC ) )
                    level.player switchtoweapon( level.player._id_76DC );
            }
        }

        var_4 = var_3;
        waitframe();
    }
}

_id_A8A4()
{
    for (;;)
    {
        level.player waittill( "try_pickup", var_0 );
        var_1 = level.player getcurrentweapon() == "bouncingbetty_sp" || level.player getcurrentweapon() == "t43_mine_sp" || level.player getcurrentweapon() == "m1a1_mine_sp";

        if ( !isdefined( var_0 ) || _func_279( var_0 ) )
            continue;

        var_2 = _func_280( var_0 );
        var_3 = weaponaltweaponname( var_2 );

        if ( var_1 && isdefined( level.player._id_76DC ) && isdefined( var_2 ) )
        {
            var_4 = level.player _id_02D2::_id_4722( level.player._id_76DC );
            var_5 = level.player getweaponammostock( level.player._id_76DC );
            var_6 = var_0 _meth_85F2();
            var_7 = undefined;
            var_8 = undefined;
            var_9 = weaponaltweaponname( level.player._id_76DC );

            if ( var_9 != "none" )
            {
                var_7 = level.player _id_02D2::_id_4722( var_9 );
                var_8 = level.player getweaponammostock( var_9 );
            }

            level.player giveweapon( var_2 );
            level.player setweaponammoclip( var_2, var_6["clip_ammo"] );
            level.player setweaponammostock( var_2, var_6["stock_ammo"] );

            if ( var_3 != "none" )
            {
                var_10 = var_0 _meth_85F2( 1 );
                var_11 = 0;

                if ( var_2 == "m1garand_sp_rifle_grenade" && var_10["stock_ammo"] > 0 )
                    var_11 = 1;

                level.player setweaponammoclip( var_3, var_10["clip_ammo"] );
                level.player setweaponammostock( var_3, var_10["stock_ammo"] + var_11 );
            }

            level.player switchtoweapon( var_2 );
            var_12 = level.player _meth_8247( level.player._id_76DC );
            var_12.origin = var_0.origin;
            var_12.angles = var_0.angles;
            var_12 _meth_817E( var_4, var_5 );

            if ( isdefined( var_7 ) && isdefined( var_8 ) )
            {
                var_11 = 0;

                if ( level.player._id_76DC == "m1garand_sp_rifle_grenade" )
                    var_11 = -1;

                var_12 _meth_817E( var_7, int( max( 0, var_8 + var_11 ) ), 0, 1 );
            }

            var_0 delete();
            level.player takeweapon( level.player._id_76DC );
            var_13 = level.player _meth_8648();
            level.player _meth_8322();
            wait 0.5;

            if ( var_13 )
                level.player _meth_8323();
        }
    }
}

_id_1717()
{
    var_0 = "vm_ger_smi44_bouncing_betty";
    var_1 = level._id_80C5["player_world_body"]["va_mine_plant"];
    var_2 = "TAG_WEAPON";
    var_3 = ( 0, 90, 0 );
    var_4 = 1;
    _id_1716( "bouncingbetty_sp", var_0, var_1, var_2, var_3, 0.0, var_4 );
}

_id_A890( var_0, var_1 )
{
    level.player endon( "planted" );

    for (;;)
    {
        if ( isdefined( level.player _meth_83F2() ) && level.player _meth_83F2() != var_0 )
        {
            level.player notify( "stop_betty_planting" );

            foreach ( var_3 in var_1 )
            {
                if ( isdefined( level.player _meth_83F2() ) && level.player _meth_83F2() == var_3 )
                    level.player _meth_8057();

                if ( !_func_279( var_3 ) )
                    var_3 delete();
            }

            waitframe();
            break;
        }

        waitframe();
    }
}

_id_1716( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    level.player endon( "stop_betty_planting" );
    var_7 = spawn( "script_origin", level.player.origin );
    var_7.angles = _func_110( level.player.angles, var_4 );
    var_8 = _id_0321::_id_8F82( "player_world_body", var_7.origin, var_7.angles );
    var_8 _meth_805C();
    var_9 = 0.3;
    var_10 = spawn( "script_model", var_8.origin );
    var_10 setmodel( var_1 );
    var_10 _meth_805C();
    thread _id_A890( var_8, [ var_10, var_8, var_7 ] );

    if ( _func_031( var_3 ) )
    {
        var_10 _meth_8055( var_8, var_3, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_3 = undefined;
    }
    else
        var_10 _id_02D9::_id_10CC();

    var_7 _id_0331::_id_A2D4( [ var_8, var_10 ], [ var_2, var_3 ] );
    level.player _id_02FA::_id_898C( 0 );
    level.player _meth_807B( var_8, "tag_player", var_9 );
    var_8 common_scripts\utility::_id_2CBE( var_9, ::_meth_805B );
    var_10 common_scripts\utility::_id_2CBE( var_9, ::_meth_805B );
    _id_0363::_id_8D74( "aud_bouncing_betty_planted" );
    var_7 _id_0331::_id_A2D6( [ var_8, var_10 ], [ var_2, var_3 ] );
    var_10 _meth_805C();
    var_8 delete();
    var_7 delete();
    level.player _id_02FA::_id_898A();
    level.player _meth_8057();
    var_10 thread _id_61EA( var_0, level.player, 1, var_5, var_6 );
}

_id_1B52()
{
    if ( 1 )
        return;

    level.player endon( "death" );
    var_0 = gettime();

    for (;;)
    {
        var_1 = level.player getcurrentweapon();

        if ( var_1 == "bouncingbetty_sp" || var_1 == "s2_weapon_shovel" )
        {
            if ( level.player _meth_8344() && gettime() >= var_0 )
            {
                level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );
                var_2 = undefined;
                var_3 = 9999999.0;

                foreach ( var_5 in level._id_61ED )
                {
                    var_6 = _func_0E1( var_5.origin, level.player.origin );

                    if ( var_6 < 100.0 && var_6 < var_3 && _func_0AA( vectordot( vectornormalize( anglestoforward( level.player _meth_8566() ) ), vectornormalize( var_5.origin - level.player geteye() ) ) ) < 20.0 )
                    {
                        var_2 = var_5;
                        var_3 = var_6;
                    }
                }

                if ( isdefined( var_2 ) )
                {
                    wait 0.2;
                    playfx( level._id_61C7, var_2.origin );
                    wait 0.1;
                    var_2.origin = ( var_2.origin[0], var_2.origin[1], var_2.origin[2] + 1.5 );
                    var_8 = var_2.origin + ( 0, 0, 20 );
                    var_9 = var_2.origin - ( 0, 0, 20 );
                    var_10 = _func_080( var_8, var_9, var_2 );

                    if ( var_2.origin[2] - var_10[2] > 0 )
                        _id_4754( var_2._id_A9E0, var_2 );
                }

                var_0 = gettime() + 850;
            }
        }

        waitframe();
    }
}

_id_215E()
{
    self endon( "finish_pickup" );

    for (;;)
    {
        if ( self _meth_806F() )
        {
            self notify( "entered_scripted_state" );
            break;
        }

        waitframe();
    }
}

_id_4754( var_0, var_1 )
{
    var_2 = level.player _id_02D2::_id_4722( var_0 );
    var_3 = level.player getweaponammostock( var_0 );
    var_4 = level.player _meth_8648();
    level.player _meth_8322();
    level.player thread _id_215E();
    var_5 = _id_7183( var_0 );
    level.player notify( "finish_pickup" );

    if ( isdefined( var_5 ) && var_4 )
        level.player _meth_8323();

    if ( var_0 == "m1a1_mine_sp" )
    {
        _id_0363::_id_8D74( "aud_s2_player_take_m1a1_mine" );

        if ( level.player _meth_8319( "bouncingbetty_sp" ) )
            level.player takeweapon( "bouncingbetty_sp" );

        if ( level.player _meth_8319( "t43_mine_sp" ) )
            level.player takeweapon( "t43_mine_sp" );
    }
    else if ( var_0 == "t43_mine_sp" )
    {
        _id_0363::_id_8D74( "aud_s2_player_take_teller_mine" );

        if ( level.player _meth_8319( "m1a1_mine_sp" ) )
            level.player takeweapon( "m1a1_mine_sp" );

        if ( level.player _meth_8319( "bouncingbetty_sp" ) )
            level.player takeweapon( "bouncingbetty_sp" );
    }
    else if ( var_0 == "bouncingbetty_sp" )
    {
        _id_0363::_id_8D74( "aud_s2_player_take_bouncing_betty" );

        if ( level.player _meth_8319( "m1a1_mine_sp" ) )
            level.player takeweapon( "m1a1_mine_sp" );

        if ( level.player _meth_8319( "t43_mine_sp" ) )
            level.player takeweapon( "t43_mine_sp" );
    }

    level.player setweaponammoclip( var_0, int( _func_0AF( var_2 + 1, _id_02D2::_id_A9C0( var_0 ) ) ) );
    var_1._id_9D65 delete();
    var_1 delete();
    var_1 notify( "death" );
}

_id_4753( var_0 )
{
    var_1 = "none";
    var_2 = level.player getweaponammostock( var_0 );
    var_3 = level.player _id_02D2::_id_4722( var_0 );

    if ( var_3 < _id_02D2::_id_A9C0( var_0 ) )
        var_1 = "clip";
    else if ( var_2 < level.player getweaponammostock( var_0 ) )
        var_1 = "stock";

    if ( var_1 != "none" )
    {
        if ( !level.player _meth_8319( var_0 ) )
        {
            if ( var_0 == "bouncingbetty_sp" )
            {
                if ( level.player _meth_8319( "t43_mine_sp" ) )
                    level.player takeweapon( "t43_mine_sp" );

                if ( level.player _meth_8319( "m1a1_mine_sp" ) )
                    level.player takeweapon( "m1a1_mine_sp" );
            }
            else if ( var_0 == "t43_mine_sp" )
            {
                if ( level.player _meth_8319( "bouncingbetty_sp" ) )
                    level.player takeweapon( "bouncingbetty_sp" );

                if ( level.player _meth_8319( "m1a1_mine_sp" ) )
                    level.player takeweapon( "m1a1_mine_sp" );
            }
            else if ( var_0 == "m1a1_mine_sp" )
            {
                if ( level.player _meth_8319( "bouncingbetty_sp" ) )
                    level.player takeweapon( "bouncingbetty_sp" );

                if ( level.player _meth_8319( "t43_mine_sp" ) )
                    level.player takeweapon( "t43_mine_sp" );
            }

            level.player giveweapon( var_0 );

            if ( _id_02D2::_id_A9C0( var_0 ) > 0 )
                level.player setweaponammoclip( var_0, 0 );

            level.player setweaponammostock( var_0, 0 );

            if ( 1 )
            {
                if ( level.player getcurrentweapon() != var_0 )
                    level.player _meth_831B( var_0 );
            }
        }

        while ( level.player _meth_8128() )
            waitframe();

        if ( var_1 == "clip" )
            level.player setweaponammoclip( var_0, var_3 + 1 );
        else if ( var_1 == "stock" )
            level.player setweaponammostock( var_0, var_2 + 1 );

        level.player playsound( "scavenger_pack_pickup" );
        return 1;
    }

    return 0;
}

_id_7183( var_0 )
{
    level.player endon( "entered_scripted_state" );
    var_1 = 0;

    if ( var_0 == "bouncingbetty_sp" )
    {
        if ( !level.player _meth_8319( "bouncingbetty_sp" ) || level.player _id_02D2::_id_4722( var_0 ) == 0 )
            var_1 = 1;
    }
    else if ( var_0 == "t43_mine_sp" )
    {
        if ( !level.player _meth_8319( "t43_mine_sp" ) || level.player _id_02D2::_id_4722( var_0 ) == 0 )
            var_1 = 1;
    }
    else if ( var_0 == "m1a1_mine_sp" )
    {
        if ( !level.player _meth_8319( "m1a1_mine_sp" ) || level.player _id_02D2::_id_4722( var_0 ) == 0 )
            var_1 = 1;
    }

    if ( var_1 )
        level.player giveweapon( var_0 );

    level.player switchtoweapon( var_0 );
    wait 0.75;
    return 1;
}

#using_animtree("player");

_id_7171()
{
    level.player _meth_848C();
    level.player _meth_84C2( "va_grab", 0.0, 0.2 );
    var_0 = _func_065( %va_grab );
    wait( var_0 );
    level.player _meth_80EA( level.player getcurrentweapon(), "raise" );
    level.player _meth_8323();
}

_id_92BA( var_0, var_1 )
{
    if ( var_1 == "c4_mp" )
        var_0 thread _id_27D0( "weapon_c4_bombsquad", "tag_origin", self );
    else if ( var_1 == "claymore_mp" )
        var_0 thread _id_27D0( "weapon_claymore_bombsquad", "tag_origin", self );
    else if ( var_1 == "frag_grenade_mp" )
        var_0 thread _id_27D0( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
    else if ( var_1 == "frag_grenade_short_mp" )
        var_0 thread _id_27D0( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
    else if ( var_1 == "semtex_mp" )
        var_0 thread _id_27D0( "projectile_semtex_grenade_bombsquad", "tag_weapon", self );
    else if ( var_1 == "thermobaric_grenade_mp" )
        var_0 thread _id_27D0( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
}

_id_27D0( var_0, var_1, var_2 )
{
    var_3 = spawn( "script_model", ( 0, 0, 0 ) );
    var_3 _meth_805C();
    waitframe();

    if ( !isdefined( self ) )
        return;

    var_3 setmodel( var_0 );
    var_3 _meth_8055( self, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 _meth_80B1();
    self waittill( "death" );

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    var_3 delete();
}

onplayerspawned()
{
    thread _id_A918();
    thread _id_A917();
}

_id_1188( var_0, var_1 )
{
    return _id_3ECD( var_1, var_0 );
}

_id_3ECD( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        return 1;

    if ( !level.teambased )
        return 1;

    var_3 = var_1.team;
    var_4 = level._id_3EC4;

    if ( isdefined( var_2 ) )
        var_4 = var_2;

    if ( var_4 != 0 )
        return 1;

    if ( var_1 == var_0 )
        return 1;

    if ( !isdefined( var_3 ) )
        return 1;

    if ( var_3 != var_0.team )
        return 1;

    return 0;
}

_id_A918()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self.throwinggrenade = undefined;
    self._id_4820 = 0;

    if ( !isdefined( self._id_5FDB ) )
        self._id_5FDB = [];

    if ( !isdefined( self._id_232F ) )
        self._id_232F = [];

    if ( !isdefined( self._id_1B56 ) )
        self._id_1B56 = [];

    if ( !isdefined( self._id_2FB4 ) )
        self._id_2FB4 = [];

    thread _id_A916();
    thread _id_A924();
    thread _id_A923();
    thread _id_2D2E();

    for (;;)
    {
        self waittill( "grenade_pullback", var_0 );
        thread _id_A92C();

        if ( var_0 == "claymore_mp" )
            continue;

        self.throwinggrenade = var_0;
        self._id_4820 = 1;

        if ( var_0 == "c4_mp" )
            _id_170C();
        else
            _id_1711();

        self.throwinggrenade = undefined;
    }
}

_id_1711()
{
    self endon( "faux_spawn" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "offhand_end" );
    self endon( "weapon_change" );
    var_0 = gettime();
    self waittill( "grenade_fire", var_1, var_2 );
    var_1._id_5CC6 = self._id_5CC6;

    if ( isdefined( var_1 ) )
    {
        if ( gettime() - var_0 > 1000 && var_2 == "grenade_frag_usa" )
            var_1._id_56B8 = 1;

        self._id_20CC = undefined;
        var_1._id_0117 = self;
        var_1._id_A9E0 = var_2;

        switch ( var_2 )
        {
            case "grenade_frag_usa":
                var_1 thread _id_485C();
                break;
            case "semtex_mp":
                break;
            case "flash_grenade_mp":
                var_1 thread _id_66D9();
                break;
            case "concussion_grenade_mp":
                var_1 thread _id_35F0();
                break;
            case "stun_grenade_mp":
                break;
            case "smoke_grenade_mp":
                var_1 thread _id_A942();
                break;
        }
    }
}

_id_36DC()
{
    self waittill( "death" );
    waittillframeend;
    self notify( "end_explode" );
}

_id_485C()
{
    thread _id_36DC();
    self endon( "make_dud" );
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    _func_1BB( "grenade_rumble", var_0 );
    _func_17F( 0.5, 0.75, var_0, 600 );

    foreach ( var_2 in level.players )
    {
        if ( !isalive( var_2 ) )
            continue;

        if ( distancesquared( var_0, var_2.origin ) > 360000 )
            continue;

        if ( var_2 _meth_81D7( var_0 ) )
        {
            var_2 _meth_8182( "ear_ring_sp", 2.0, 0.0 );
            _id_0363::_id_8D74( "grenade_explode_tinnitus" );
        }
    }
}

_id_A92C()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self endon( "grenade_fire" );
    self waittill( "offhand_end" );

    if ( isdefined( self._id_20CC ) && self._id_20CC != self getcurrentweapon() )
        self._id_20CC = undefined;
}

_id_A942()
{
    level endon( "smokeTimesUp" );
    var_0 = self._id_0117;
    var_0 endon( "disconnect" );
    self waittill( "explode", var_1 );
    var_2 = 128;
    var_3 = 8;
    level thread _id_A6FC( var_3, var_2, var_1 );

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            break;

        foreach ( var_5 in level.players )
        {
            if ( !isdefined( var_5 ) )
                continue;

            if ( level.teambased && var_5.team == var_0.team )
                continue;

            if ( distancesquared( var_5.origin, var_1 ) < var_2 * var_2 )
            {
                var_5._id_5384 = var_0;
                continue;
            }

            var_5._id_5384 = undefined;
        }

        waitframe();
    }
}

_id_A6FC( var_0, var_1, var_2 )
{
    level notify( "smokeTimesUp" );
    waittillframeend;

    foreach ( var_4 in level.players )
    {
        if ( isdefined( var_4 ) )
            var_4._id_5384 = undefined;
    }
}

_id_35F0()
{
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    var_1 = _id_44B3( var_0, 512, 0 );

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3._id_0117 ) && !_id_3ECD( self._id_0117, var_3._id_0117 ) )
            continue;

        var_3 notify( "emp_damage", self._id_0117, 8.0 );
    }
}

_id_66D9()
{
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    level thread _id_3221( var_0, self._id_0117 );
    var_1 = _id_44B3( var_0, 512, 0 );

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3._id_0117 ) && !_id_3ECD( self._id_0117, var_3._id_0117 ) )
            continue;

        var_3 notify( "emp_damage", self._id_0117, 8.0 );
    }
}

_id_3D43( var_0, var_1, var_2 )
{
    var_3 = 640000;
    var_4 = 40000;
    var_5 = 60;
    var_6 = 40;
    var_7 = 11;

    if ( !isreallyalive( var_0 ) || var_0.sessionstate != "playing" )
        return;

    var_8 = distancesquared( var_1, var_0.origin );

    if ( var_8 > var_3 )
        return;

    if ( var_8 <= var_4 )
        var_9 = 1.0;
    else
        var_9 = 1.0 - ( var_8 - var_4 ) / ( var_3 - var_4 );

    var_10 = var_0 _meth_81D8( var_1 );

    if ( var_10 < 0.5 )
        return;

    var_11 = anglestoforward( var_0 getplayerangles() );
    var_12 = var_0.origin;

    switch ( var_0 _meth_8178() )
    {
        case "stand":
            var_12 = ( var_12[0], var_12[1], var_12[2] + var_5 );
            break;
        case "crouch":
            var_12 = ( var_12[0], var_12[1], var_12[2] + var_6 );
            break;
        case "prone":
            var_12 = ( var_12[0], var_12[1], var_12[2] + var_7 );
            break;
    }

    var_13 = var_1 - var_12;
    var_13 = vectornormalize( var_13 );
    var_14 = 0.5 * ( 1.0 + vectordot( var_11, var_13 ) );
    var_0 notify( "flashbang", var_1, var_9, var_14, var_2 );
}

_id_3221( var_0, var_1 )
{
    level endon( "game_ended" );
    var_2 = 1;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        if ( var_3 > 0 )
        {
            foreach ( var_5 in level.players )
                _id_3D43( var_5, var_0, var_1 );
        }

        var_7 = _id_44B3( var_0, 512, 0 );

        foreach ( var_9 in var_7 )
        {
            if ( isdefined( var_9._id_0117 ) && !_id_3ECD( self._id_0117, var_9._id_0117 ) )
                continue;

            var_9 notify( "emp_damage", self._id_0117, 8.0 );
        }

        wait( _func_0A5( 0.25, 0.5 ) );
    }
}

_id_170C()
{
    self endon( "faux_spawn" );
    self endon( "death" );
    self endon( "disconnect" );
    common_scripts\utility::_id_A70A( "grenade_fire", "weapon_change", "offhand_end" );
    self._id_20CC = undefined;
}

_id_21EB( var_0, var_1 )
{
    if ( self._id_4820 )
    {
        self._id_4820 = 0;
        return;
    }

    if ( !issubstr( var_1, "frag_" ) && !issubstr( var_1, "semtex_" ) )
        return;

    var_0._id_999E = 1;
    level.player notify( "throwback_interrupt" );

    if ( level.player.health > 0 )
        level.player _id_02DC::_id_7BAF( var_0 );

    var_0 thread _id_485C();
}

_id_5FDA( var_0 )
{
    var_1 = [];

    foreach ( var_4, var_3 in var_0 )
    {
        if ( !isdefined( var_3[0] ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_A916()
{
    self endon( "spawned_player" );
    self endon( "faux_spawn" );
    self endon( "disconnect" );
    self._id_232F = [];
    _id_5316();

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );
        var_2 = _func_1DA( var_1 );
        var_3 = _func_27E( var_1 );

        if ( var_2 || var_3 )
        {
            if ( !self._id_5FDB.size )
                thread _id_A925();

            if ( self._id_5FDB.size )
            {
                self._id_5FDB = _id_5FDA( self._id_5FDB );

                if ( self._id_5FDB.size >= level._id_6092 )
                    self._id_5FDB[0][0] _meth_81D6();
            }

            var_4 = self._id_5FDB.size;
            self._id_5FDB[var_4] = [];
            self._id_5FDB[var_4][0] = var_0;
            self._id_5FDB[var_4][1] = var_2;
            self._id_5FDB[var_4][2] = var_3;

            if ( isdefined( var_0 ) )
            {
                var_0._id_0117 = self;
                var_0.team = self.team;
                var_0._id_94B9 = 0;
            }
        }

        var_0._id_A9E0 = var_1;

        if ( var_1 == "c4" || var_1 == "c4_mp" )
            _id_3BD7( var_0, var_1 );

        if ( var_1 == "claymore" || var_1 == "claymore_mp" )
            _id_3BD8( var_0, var_1 );

        if ( var_1 == "bouncingbetty" || var_1 == "bouncingbetty_mp" || var_1 == "bouncingbetty_sp" )
            _id_3C15( var_0, var_1 );

        if ( var_1 == "t43_mine_sp" || var_1 == "m1a1_mine_sp" )
            _id_3BE3( var_0, var_1 );

        if ( !issubstr( var_1, "semtex" ) )
            _id_9304( var_0 );

        if ( 0 )
            _id_92BA( var_0, var_1 );

        _id_21EB( var_0, var_1 );
    }
}

_id_3BD7( var_0, var_1 )
{
    level._id_61ED[level._id_61ED.size] = var_0;
    var_0 thread _id_1DF0();
    var_0 thread _id_1DF5();
    var_0 thread _id_1DF6();
    var_0 thread _id_A8F7();
}

_id_A8F7()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    self._id_9D65 = spawn( "script_origin", self.origin );
    self._id_9D65._id_0117 = self;
    thread _id_3800( self._id_0117, 1 );
    _id_5FB8();
}

_id_1DF5()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "emp_damage", var_0, var_1 );
        _func_147( common_scripts\utility::_id_44F5( "sentry_explode_mp" ), self, "tag_origin" );
        self._id_2F74 = 1;
        self notify( "disabled" );
        wait( var_1 );
        self._id_2F74 = undefined;
        self notify( "enabled" );
    }
}

_id_1DF6()
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "emp_update" );

        if ( level.teambased && level.teamemped[self.team] || !level.teambased && isdefined( level.empplayer ) && level.empplayer != self._id_0117 )
        {
            self._id_2F74 = 1;
            self notify( "disabled" );
            continue;
        }

        self._id_2F74 = undefined;
        self notify( "enabled" );
    }
}

_id_3BD8( var_0, var_1 )
{
    self endon( "faux_spawn" );
    self endon( "spawned_player" );
    self endon( "disconnect" );

    if ( !isalive( self ) )
    {
        var_0 delete();
        return;
    }

    var_0 _meth_805C();
    var_0 common_scripts\utility::_id_A71A( 0.05, "missile_stuck" );
    var_2 = 60;
    var_3 = ( 0, 0, 4 );
    var_4 = distancesquared( self.origin, var_0.origin );
    var_5 = distancesquared( self geteye(), var_0.origin );
    var_4 = var_4 + 600;
    var_6 = var_0 _meth_83F2();

    if ( isdefined( var_6 ) )
        var_0 _meth_8057();

    if ( var_4 < var_5 )
    {
        if ( var_2 * var_2 < distancesquared( var_0.origin, self.origin ) )
        {
            var_7 = bullettrace( self.origin, self.origin - ( 0, 0, var_2 ), 0, self );

            if ( var_7["fraction"] == 1 )
            {
                var_0 delete();
                self setweaponammostock( "claymore_mp", self getweaponammostock( "claymore_mp" ) + 1 );
                return;
            }
            else
            {
                var_0.origin = var_7["position"];
                var_6 = var_7["entity"];
            }
        }
        else
        {

        }
    }
    else if ( var_2 * var_2 < distancesquared( var_0.origin, self geteye() ) )
    {
        var_7 = bullettrace( self.origin, self.origin - ( 0, 0, var_2 ), 0, self );

        if ( var_7["fraction"] == 1 )
        {
            var_0 delete();
            self setweaponammostock( "claymore_mp", self getweaponammostock( "claymore_mp" ) + 1 );
            return;
        }
        else
        {
            var_0.origin = var_7["position"];
            var_6 = var_7["entity"];
        }
    }
    else
    {
        var_3 = ( 0, 0, -5 );
        var_0.angles = var_0.angles + ( 0, 180, 0 );
    }

    var_0.angles = var_0.angles * ( 0, 1, 1 );
    var_0.origin = var_0.origin + var_3;

    if ( isdefined( var_6 ) )
        var_0 _meth_8055( var_6 );

    var_0 _meth_805B();
    self._id_232F = common_scripts\utility::_id_0FA0( self._id_232F );

    if ( self._id_232F.size >= level._id_6092 )
        _id_2D37( self._id_232F[0] );

    self._id_232F[self._id_232F.size] = var_0;
    var_0._id_0117 = self;
    var_0.team = self.team;
    var_0._id_A9E0 = var_1;
    var_0._id_9D65 = spawn( "script_origin", var_0.origin );
    var_0._id_9D65._id_0117 = var_0;
    var_0._id_94B9 = 0;
    var_0 _id_5FB8();
    level._id_61ED[level._id_61ED.size] = var_0;
    var_0 thread _id_1DF0();
    var_0 thread _id_1DF5();
    var_0 thread _id_1DF6();
    var_0 thread _id_2334();
    var_0 thread _id_3800( self, 1 );
    self._id_20CC = undefined;
}

_id_37F9( var_0 )
{
    self notify( "equipmentWatchUse" );
    self endon( "spawned_player" );
    self endon( "disconnect" );
    self endon( "equipmentWatchUse" );
    self endon( "change_owner" );

    if ( isdefined( self._id_9D65 ) )
    {
        self._id_9D65 _meth_80CD( "HINT_NOICON" );

        if ( self._id_A9E0 == "c4_mp" )
            self._id_9D65 _meth_80CE( &"MP_PICKUP_C4" );
        else if ( self._id_A9E0 == "claymore_mp" )
            self._id_9D65 _meth_80CE( &"MP_PICKUP_CLAYMORE" );
        else if ( self._id_A9E0 == "bouncingbetty" || self._id_A9E0 == "bouncingbetty_mp" || self._id_A9E0 == "bouncingbetty_sp" )
        {
            if ( 0 )
                self._id_9D65 _meth_80CE( &"WEAPON_BOUNCINGBETTY_GROUND_PICKUP" );
            else
                self._id_9D65 _meth_80CE( &"WEAPON_CACHE_BOUNCINGBETTY_USE_HINT" );
        }
        else if ( self._id_A9E0 == "t43_mine_sp" )
            self._id_9D65 _meth_80CE( &"WEAPON_CACHE_DISCMINE_GER_USE_HINT" );
        else if ( self._id_A9E0 == "m1a1_mine_sp" )
            self._id_9D65 _meth_80CE( &"WEAPON_CACHE_DISCMINE_USA_USE_HINT" );

        self._id_9D65 setselfusable( var_0 );
    }
}

_id_37F7( var_0 )
{
    if ( isdefined( self._id_9D65 ) )
    {
        self._id_9D65 _meth_80CE( "" );
        self._id_9D65 _id_871D();
    }
}

_id_37FF( var_0 )
{
    self endon( "spawned_player" );
    self endon( "disconnect" );
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "death" );
    var_1 = 1;

    for (;;)
    {
        if ( var_0 getweaponammostock( self._id_A9E0 ) < _func_1D6( self._id_A9E0 ) && !level.player _meth_806F() )
        {
            if ( !var_1 )
            {
                _id_37F9( var_0 );
                var_1 = 1;
            }
        }
        else if ( var_1 )
        {
            _id_37F7( var_0 );
            var_1 = 0;
        }

        waitframe();
    }
}

_id_3800( var_0, var_1 )
{
    self endon( "spawned_player" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "change_owner" );
    self._id_9D65 _meth_80CD( "HINT_NOICON" );
    _id_37F9( var_0 );

    if ( isdefined( var_1 ) && var_1 )
        thread _id_A184();

    for (;;)
    {
        thread _id_37FF( var_0 );
        self._id_9D65 waittill( "trigger", var_0 );
        _id_4754( self._id_A9E0, self );
    }
}

_id_A184()
{
    self endon( "death" );

    for (;;)
    {
        if ( isdefined( self ) && isdefined( self._id_9D65 ) )
        {
            self._id_9D65.origin = self.origin;

            if ( isdefined( self._id_1907 ) )
                self._id_1907.origin = self.origin;
        }
        else
            return;

        waitframe();
    }
}

_id_2334()
{
    self endon( "death" );
    self endon( "change_owner" );
    var_0 = spawn( "trigger_radius", self.origin + ( 0, 0, 0 - level._id_2333 ), 0, level._id_2333, level._id_2333 * 2 );
    thread _id_2D40( var_0 );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( self._id_94B9 )
        {
            waitframe();
            continue;
        }

        if ( getdvarint( "scr_claymoredebug" ) != 1 )
        {
            if ( isdefined( self._id_0117 ) )
            {
                if ( var_1 == self._id_0117 )
                    continue;

                if ( isdefined( var_1._id_0117 ) && var_1._id_0117 == self._id_0117 )
                    continue;
            }

            if ( !_id_3ECD( self._id_0117, var_1, 0 ) )
                continue;
        }

        if ( _func_0E5( var_1 _meth_81AD() ) < 10 )
            continue;

        var_2 = _func_0AE( var_1.origin[2] - self.origin[2] );

        if ( var_2 > 128 )
            continue;

        if ( !var_1 _id_8B85( self ) )
            continue;

        if ( var_1 _meth_81D7( self.origin, self ) > 0 )
            break;
    }

    self playsound( "claymore_activated" );
    wait( level._id_2331 );

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    if ( isdefined( self._id_0117 ) && isdefined( level._id_5C44 ) )
        self._id_0117 thread [[ level._id_5C44 ]]( "claymore_destroyed", undefined, undefined, self.origin );

    self _meth_81D6();
}

_id_8B85( var_0 )
{
    if ( isdefined( var_0._id_2F74 ) )
        return 0;

    var_1 = self.origin + ( 0, 0, 32 );
    var_2 = var_1 - var_0.origin;
    var_3 = anglestoforward( var_0.angles );
    var_4 = vectordot( var_2, var_3 );

    if ( var_4 < level._id_2332 )
        return 0;

    var_2 = vectornormalize( var_2 );
    var_5 = vectordot( var_2, var_3 );
    return var_5 > level._id_2330;
}

_id_2D40( var_0 )
{
    self waittill( "death" );
    waitframe();

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_0._id_9D65 ) )
            var_0._id_9D65 delete();

        var_0 delete();
    }
}

_id_2D37( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_0._id_9D65 ) )
            var_0._id_9D65 delete();

        var_0 delete();
    }
}

_id_A925()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "all_detonated" );
    level endon( "game_ended" );
    self endon( "change_owner" );
    var_0 = 0;

    for (;;)
    {
        if ( self _meth_8341() )
        {
            var_0 = 0;

            while ( self _meth_8341() )
            {
                var_0 = var_0 + 0.05;
                waitframe();
            }

            if ( var_0 >= 0.5 )
                continue;

            var_0 = 0;

            while ( !self _meth_8341() && var_0 < 0.35 )
            {
                var_0 = var_0 + 0.05;
                waitframe();
            }

            if ( var_0 >= 0.35 )
                continue;

            if ( !self._id_5FDB.size )
                return;

            self notify( "detonate_double_tap" );
        }

        waitframe();
    }
}

_id_A924()
{
    self endon( "death" );
    self endon( "faux_spawn" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "detonate" );
        _id_5FD9( 1 );
    }
}

_id_A923()
{
    self endon( "death" );
    self endon( "faux_spawn" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "detonate_double_tap" );
        var_0 = self getcurrentweapon();

        if ( !_func_27E( var_0 ) )
            _id_5FD9( 2 );
    }
}

_id_5FD9( var_0 )
{
    var_1 = 0;
    var_2 = [];

    for ( var_3 = 0; var_3 < self._id_5FDB.size; var_3++ )
    {
        if ( !self._id_5FDB[var_3][var_0] )
        {
            var_1 = 1;
            continue;
        }

        var_4 = self._id_5FDB[var_3][0];

        if ( isdefined( var_4 ) )
        {
            if ( var_4._id_94B9 )
            {
                var_1 = 1;
                return;
            }

            if ( isdefined( var_4._id_A9E0 ) && !self _meth_84D0( var_4._id_A9E0 ) )
            {
                var_1 = 1;
                continue;
            }

            if ( isdefined( var_4._id_5FDC ) )
            {
                self thread [[ var_4._id_5FDC ]]( var_4 );
                continue;
            }

            var_4 thread _id_A684( 0, var_0 );
        }
    }

    if ( var_1 )
        self._id_5FDB = _id_5FDA( self._id_5FDB );
    else
    {
        self._id_5FDB = var_2;
        self notify( "all_detonated" );
    }
}

_id_A684( var_0, var_1 )
{
    self endon( "death" );
    wait( var_0 );
    _id_A77C();
    self _meth_81D6();
    level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );
}

_id_2D2E()
{
    self endon( "faux_spawn" );
    self endon( "death" );
    self waittill( "disconnect" );
    var_0 = self._id_5FDB;
    var_1 = self._id_232F;
    waitframe();

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( isdefined( var_0[var_2][0] ) )
            var_0[var_2][0] delete();
    }

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( isdefined( var_1[var_2] ) )
            var_1[var_2] delete();
    }
}

_id_1DF0()
{
    self endon( "death" );
    self _meth_82C3( 1 );
    self.maxhealth = 100000;
    self.health = self.maxhealth;
    var_0 = undefined;

    for (;;)
    {
        self waittill( "damage", var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !isplayer( var_0 ) )
            continue;

        if ( !_id_3ECD( self._id_0117, var_0 ) )
            continue;

        if ( isdefined( var_9 ) )
        {
            switch ( var_9 )
            {
                case "smoke_grenade_mp":
                case "stun_grenade_mp":
                case "flash_grenade_mp":
                case "concussion_grenade_mp":
                    continue;
            }
        }

        break;
    }

    if ( level._id_1DF7 )
        wait( 0.1 + _func_0A3( 0.4 ) );
    else
        waitframe();

    if ( !isdefined( self ) )
        return;

    level._id_1DF7 = 1;
    thread _id_7D54();

    if ( isdefined( var_4 ) && ( issubstr( var_4, "MOD_GRENADE" ) || issubstr( var_4, "MOD_EXPLOSIVE" ) ) )
        self._id_A86B = 1;

    if ( isdefined( var_8 ) && var_8 & level._id_5039 )
        self._id_A86F = 1;

    self._id_A86E = 1;

    if ( isplayer( var_0 ) )
    {

    }

    if ( level.teambased )
    {
        if ( isdefined( var_0 ) && isdefined( self._id_0117 ) )
        {
            var_10 = var_0.pers["team"];
            var_11 = self._id_0117.pers["team"];

            if ( isdefined( var_10 ) && isdefined( var_11 ) && var_10 != var_11 )
                var_0 notify( "destroyed_explosive" );
        }
    }
    else if ( isdefined( self._id_0117 ) && isdefined( var_0 ) && var_0 != self._id_0117 )
        var_0 notify( "destroyed_explosive" );

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    self _meth_81D6( var_0 );
}

_id_7D54()
{
    waitframe();
    level._id_1DF7 = 0;
}

_id_8077( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 60; var_2++ )
        waitframe();
}

_id_A77C()
{
    if ( !isdefined( self._id_2F74 ) )
        return;

    self waittill( "enabled" );
}

_id_5FB8( var_0 )
{
    common_scripts\utility::_id_5FA9( self._id_0117.team );

    if ( _func_0C3( self ) )
        self _meth_8173( "DogsDontAttack" );
}

_id_8A08()
{
    self._id_1906 = [];

    if ( self.detectexplosives && !self._id_1905.size )
    {
        for ( var_0 = 0; var_0 < 4; var_0++ )
        {
            self._id_1905[var_0] = _func_19B( self );
            self._id_1905[var_0].x = 0;
            self._id_1905[var_0].y = 0;
            self._id_1905[var_0]._id_01D9 = 0;
            self._id_1905[var_0].alpha = 0;
            self._id_1905[var_0].archived = 1;
            self._id_1905[var_0] setshader( "waypoint_bombsquad", 14, 14 );
            self._id_1905[var_0] _meth_80CB( 0, 0 );
            self._id_1905[var_0]._id_2E53 = "";
        }
    }
    else if ( !self.detectexplosives )
    {
        for ( var_0 = 0; var_0 < self._id_1905.size; var_0++ )
            self._id_1905[var_0] destroy();

        self._id_1905 = [];
    }
}

_id_8BFE( var_0 )
{
    var_1 = var_0._id_2E53;
    var_2 = -1;

    for ( var_3 = 0; var_3 < 4; var_3++ )
    {
        var_4 = self._id_1905[var_3]._id_2E53;

        if ( var_4 == var_1 )
            return;

        if ( var_4 == "" )
            var_2 = var_3;
    }

    if ( var_2 < 0 )
        return;

    self._id_1906[var_1] = 1;
    self._id_1905[var_2].x = var_0.origin[0];
    self._id_1905[var_2].y = var_0.origin[1];
    self._id_1905[var_2]._id_01D9 = var_0.origin[2] + 24 + 128;
    self._id_1905[var_2] fadeovertime( 0.25 );
    self._id_1905[var_2].alpha = 1;
    self._id_1905[var_2]._id_2E53 = var_0._id_2E53;

    while ( isalive( self ) && isdefined( var_0 ) && self istouching( var_0 ) )
        waitframe();

    if ( !isdefined( self ) )
        return;

    self._id_1905[var_2]._id_2E53 = "";
    self._id_1905[var_2] fadeovertime( 0.25 );
    self._id_1905[var_2].alpha = 0;
    self._id_1906[var_1] = undefined;
}

_id_4486( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_5 = var_1 * var_1;
    var_6 = level.players;

    for ( var_7 = 0; var_7 < var_6.size; var_7++ )
    {
        if ( !isalive( var_6[var_7] ) || var_6[var_7].sessionstate != "playing" )
            continue;

        var_8 = get_damagable_player_pos( var_6[var_7] );
        var_9 = distancesquared( var_0, var_8 );

        if ( var_9 < var_5 && ( !var_2 || _id_A9C3( var_0, var_8, var_3, var_6[var_7] ) ) )
            var_4[var_4.size] = get_damagable_player( var_6[var_7], var_8 );
    }

    var_10 = getentarray( "grenade", "classname" );

    for ( var_7 = 0; var_7 < var_10.size; var_7++ )
    {
        var_11 = get_damagable_grenade_pos( var_10[var_7] );
        var_9 = distancesquared( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_A9C3( var_0, var_11, var_3, var_10[var_7] ) ) )
            var_4[var_4.size] = get_damagable_grenade( var_10[var_7], var_11 );
    }

    var_12 = getentarray( "destructible", "targetname" );

    for ( var_7 = 0; var_7 < var_12.size; var_7++ )
    {
        var_11 = var_12[var_7].origin;
        var_9 = distancesquared( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_A9C3( var_0, var_11, var_3, var_12[var_7] ) ) )
        {
            var_13 = spawnstruct();
            var_13.isplayer = 0;
            var_13.isadestructable = 0;
            var_13.entity = var_12[var_7];
            var_13.damagecenter = var_11;
            var_4[var_4.size] = var_13;
        }
    }

    var_14 = getentarray( "destructable", "targetname" );

    for ( var_7 = 0; var_7 < var_14.size; var_7++ )
    {
        var_11 = var_14[var_7].origin;
        var_9 = distancesquared( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_A9C3( var_0, var_11, var_3, var_14[var_7] ) ) )
        {
            var_13 = spawnstruct();
            var_13.isplayer = 0;
            var_13.isadestructable = 1;
            var_13.entity = var_14[var_7];
            var_13.damagecenter = var_11;
            var_4[var_4.size] = var_13;
        }
    }

    var_15 = getentarray( "script_model", "classname" );

    foreach ( var_17 in var_15 )
    {
        if ( var_17.model != "projectile_bouncing_betty_grenade" && var_17.model != "ims_scorpion_body" )
            continue;

        var_11 = var_17.origin + ( 0, 0, 32 );
        var_9 = distancesquared( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_A9C3( var_0, var_11, var_3, var_17 ) ) )
            var_4[var_4.size] = _id_4139( var_17, var_11 );
    }

    return var_4;
}

_id_44B3( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_5 = getentarray( "grenade", "classname" );

    foreach ( var_7 in var_5 )
    {
        var_8 = var_7.origin;
        var_9 = distance( var_0, var_8 );

        if ( var_9 < var_1 && ( !var_2 || _id_A9C3( var_0, var_8, var_3, var_7 ) ) )
            var_4[var_4.size] = var_7;
    }

    var_11 = getentarray( "misc_turret", "classname" );

    foreach ( var_13 in var_11 )
    {
        var_8 = var_13.origin;
        var_9 = distance( var_0, var_8 );

        if ( var_9 < var_1 && ( !var_2 || _id_A9C3( var_0, var_8, var_3, var_13 ) ) )
            var_4[var_4.size] = var_13;
    }

    return var_4;
}

_id_A9C3( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = var_1 - var_0;

    if ( _func_0E5( var_5 ) < var_2 * var_2 )
        return 1;

    var_6 = vectornormalize( var_5 );
    var_4 = var_0 + ( var_6[0] * var_2, var_6[1] * var_2, var_6[2] * var_2 );
    var_7 = bullettrace( var_4, var_1, 0, var_3 );

    if ( getdvarint( "scr_damage_debug" ) != 0 || getdvarint( "scr_debugMines" ) != 0 )
    {
        thread _id_2B5B( var_0, ".dmg" );

        if ( isdefined( var_3 ) )
            thread _id_2B5B( var_1, "." + var_3.classname );
        else
            thread _id_2B5B( var_1, ".undefined" );

        if ( var_7["fraction"] == 1 )
            thread _id_2B57( var_4, var_1, ( 1, 1, 1 ) );
        else
        {
            thread _id_2B57( var_4, var_7["position"], ( 1, 0.9, 0.8 ) );
            thread _id_2B57( var_7["position"], var_1, ( 1, 0.4, 0.3 ) );
        }
    }

    return var_7["fraction"] == 1;
}

_id_29C0( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( self.isplayer )
    {
        self._id_29D2 = var_5;
        self.entity thread [[ level.callbackplayerdamage ]]( var_0, var_1, var_2, 0, var_3, var_4, var_5, var_6, "none", 0 );
    }
    else
    {
        if ( self.isadestructable && ( var_4 == "artillery_mp" || var_4 == "claymore_mp" || var_4 == "stealth_bomb_mp" ) )
            return;

        self.entity notify( "damage", var_2, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ), "MOD_EXPLOSIVE", "", "", "", undefined, var_4 );
    }
}

_id_2B57( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < 600; var_3++ )
        waitframe();
}

_id_2B4D( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 16;

    var_4 = 360 / var_3;
    var_5 = [];

    for ( var_6 = 0; var_6 < var_3; var_6++ )
    {
        var_7 = var_4 * var_6;
        var_8 = _func_0A7( var_7 ) * var_1;
        var_9 = _func_0A6( var_7 ) * var_1;
        var_10 = var_0[0] + var_8;
        var_11 = var_0[1] + var_9;
        var_12 = var_0[2];
        var_5[var_5.size] = ( var_10, var_11, var_12 );
    }

    for ( var_6 = 0; var_6 < var_5.size; var_6++ )
    {
        var_13 = var_5[var_6];

        if ( var_6 + 1 >= var_5.size )
            var_14 = var_5[0];
        else
            var_14 = var_5[var_6 + 1];

        thread _id_2B57( var_13, var_14, var_2 );
    }
}

_id_2B5B( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 600; var_2++ )
        waitframe();
}

_id_9304( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_0._id_A9E0 ) )
        return;

    if ( !issubstr( var_0._id_A9E0, "semtex" ) )
        return;

    var_0 thread _id_63DE();
}

_id_63DE()
{
    self._id_0117 endon( "disconnect" );
    self._id_0117 endon( "death" );
    self._id_0117 endon( "faux_spawn" );
    self waittill( "missile_stuck", var_0 );
    thread _id_93A1( "detonate" );

    if ( !isplayer( var_0 ) )
        return;

    if ( self._id_0117 _id_57E7( var_0 ) )
    {
        self._id_0117._id_57E6 = "friendly";
        return;
    }

    self._id_57E6 = "enemy";
    self._id_9488 = var_0;
    self._id_0117 notify( "process", "ch_bullseye" );
}

_id_57E7( var_0 )
{
    return level.teambased && isdefined( var_0.team ) && var_0.team == self.team;
}

_id_9F3A()
{
    for (;;)
    {
        self waittill( "trigger", var_0 );
        thread _id_9F4A( var_0 );
    }
}

_id_9F4A( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 notify( "weapon_change", "none" );
    self waittill( "turret_deactivate" );
    var_0 notify( "weapon_change", var_0 getcurrentweapon() );
}

_id_9078( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_3 ) )
        var_3 = ( 0, _func_0A3( 360 ), 0 );

    var_7 = self.model;
    var_8 = spawn( "script_model", var_0 );
    var_8.angles = var_3;
    var_8 setmodel( var_7 );
    var_8._id_0117 = var_1;
    var_8._id_94B9 = 0;
    var_8._id_A9E0 = var_2;
    level._id_61ED[level._id_61ED.size] = var_8;

    if ( 0 )
    {
        var_8._id_5A30 = ( 0, 0, 4 );
        var_8._id_5A2C = spawn( "script_model", var_8.origin + var_8._id_5A30 );
    }

    var_1._id_37FB = common_scripts\utility::_id_0FA0( var_1._id_37FB );
    var_9 = level._id_6092;

    if ( isdefined( level._id_1B55 ) )
        var_9 = level._id_1B55;

    if ( var_9 > 0 )
    {
        if ( var_1._id_37FB.size >= var_9 )
        {
            var_1._id_37FB[0] delete();
            level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );
        }
    }

    var_1._id_37FB[var_1._id_37FB.size] = var_8;

    if ( 0 )
        var_8 thread _id_27D0( "projectile_bouncing_betty_grenade_bombsquad", "tag_origin", var_1 );

    if ( isdefined( var_6 ) && var_6 )
        var_8 thread _id_61D0();

    var_8 thread _id_61DD();
    var_8 thread _id_61EB();
    var_10 = self _meth_83F2();

    if ( isdefined( var_10 ) )
        var_8 _meth_8055( var_10 );

    var_8 _id_5FB8( !var_4 );
    return var_8;
}

_id_61DD()
{
    self endon( "mine_triggered" );
    self endon( "mine_selfdestruct" );
    self endon( "death" );

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
    {
        if ( 1 )
        {
            self _meth_82C3( 1 );
            self.maxhealth = 100000;
            self _meth_8058( self.maxhealth );
        }
    }
    else if ( 1 )
    {
        self _meth_82C3( 1 );
        self.maxhealth = 100000;
        self _meth_8058( self.maxhealth );
    }

    var_0 = undefined;

    for (;;)
    {
        self waittill( "damage", var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( isdefined( var_9 ) && var_9 == "bouncingbetty_mp" )
            continue;

        if ( isdefined( var_9 ) && var_9 == "t43_mine_sp" && isdefined( var_4 ) && var_4 == "MOD_IMPACT" )
            continue;

        if ( !_id_3ECD( self._id_0117, var_0 ) )
            continue;

        if ( isdefined( var_9 ) )
        {
            switch ( var_9 )
            {
                case "smoke_grenade_mp":
                    continue;
            }
        }

        break;
    }

    self notify( "mine_destroyed" );

    if ( isdefined( var_4 ) && ( issubstr( var_4, "MOD_GRENADE" ) || issubstr( var_4, "MOD_EXPLOSIVE" ) ) )
        self._id_A86B = 1;

    self._id_A86E = 1;

    if ( isplayer( var_0 ) )
    {

    }

    if ( level.teambased )
    {
        if ( isdefined( var_0 ) && isdefined( self._id_0117 ) )
        {
            var_10 = var_0.pers["team"];
            var_11 = self._id_0117.pers["team"];

            if ( isdefined( var_10 ) && isdefined( var_11 ) && var_10 != var_11 )
                var_0 notify( "destroyed_explosive" );
        }
    }
    else if ( isdefined( self._id_0117 ) && isdefined( var_0 ) && var_0 != self._id_0117 )
        var_0 notify( "destroyed_explosive" );

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
        thread _id_2FBC( var_0 );
    else
        thread _id_61E3( var_0 );
}

_id_61EB()
{
    self endon( "mine_destroyed" );
    self endon( "mine_selfdestruct" );
    self endon( "death" );
    wait 1;
    var_0 = undefined;
    var_1 = 17;

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
        var_0 = spawn( "trigger_radius", self.origin + ( 0, 0, 5 ), var_1, level._id_2FBB, level._id_2FBA );
    else
        var_0 = spawn( "trigger_radius", self.origin - ( 0, 0, 5 ), var_1, level._id_61E2, level._id_61E1 );

    var_0._id_0117 = self;
    thread _id_61DF( var_0 );
    var_2 = undefined;

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );

        if ( self._id_94B9 )
            continue;

        if ( getdvarint( "scr_minesKillOwner" ) != 1 )
        {
            if ( isdefined( self._id_0117 ) )
            {
                if ( var_2 == self._id_0117 )
                    continue;

                if ( isdefined( var_2._id_0117 ) && var_2._id_0117 == self._id_0117 )
                    continue;
            }

            if ( !_id_3ECD( self._id_0117, var_2, 0 ) )
                continue;
        }

        if ( isplayer( var_2 ) )
        {
            if ( _func_0E5( var_2 _meth_81AD() ) < 10 )
                continue;
        }

        if ( var_2 _meth_81D7( self._id_9D65.origin, self ) > 0 )
            break;
    }

    self notify( "mine_triggered" );

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
    {
        wait( level._id_2FB9 );
        thread _id_2FBC();
    }
    else
    {
        wait( level._id_61E0 );
        thread _id_61D2();
    }
}

_id_61DF( var_0 )
{
    var_1 = common_scripts\utility::_id_A715( "mine_triggered", "mine_destroyed", "mine_selfdestruct", "death" );

    if ( var_1 == "death" && isdefined( self.health ) && self.health < 0.0 )
    {
        if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
            thread _id_2FBC();
        else if ( !isdefined( self._id_61C5 ) || self._id_61C5 )
            thread _id_61E3();
    }

    level._id_61ED = common_scripts\utility::_id_0F93( level._id_61ED, self );
    level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    var_0 delete();
}

_id_61EE()
{
    self endon( "mine_triggered" );
    self endon( "mine_destroyed" );
    self endon( "death" );
    var_0 = undefined;

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
        var_0 = level._id_2FBD;
    else
        var_0 = level._id_61EF;

    if ( var_0 < 0.0 )
        return;

    wait( var_0 );
    wait( _func_0A3( 0.4 ) );
    self notify( "mine_selfdestruct" );

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
        thread _id_2FBC();
    else
        thread _id_61E3();
}

_id_61D2()
{
    _id_0363::_id_8D74( "mine_betty_spin" );
    self._id_61C5 = 1;
    playfx( level._id_61CC, self.origin );

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    var_0 = self.origin + ( 0, 0, 64 );
    self _meth_82B1( var_0, 0.7, 0, 0.65 );

    if ( 0 )
        self._id_5A2C _meth_82B1( var_0 + self._id_5A30, 0.7, 0, 0.65 );

    self _meth_82C0( ( 0, 750, 32 ), 0.7, 0, 0.65 );
    thread _id_74DD();
    wait 0.65;
    thread _id_61E3();
}

_id_61E3( var_0 )
{
    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = self._id_0117;

    _id_0363::_id_8D74( "mine_betty_explode" );
    var_1 = self gettagorigin( "tag_fx" );
    playfx( level._id_61C8, var_1 );
    waitframe();

    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    self _meth_805C();
    self _meth_81D5( self.origin, level._id_61DE, level._id_61DB, level._id_61DC, var_0, "MOD_EXPLOSIVE", "bouncingbetty_mp" );
    _func_17F( 0.3, 1, self.origin, 1000 );
    _func_1BB( "grenade_rumble", self.origin );

    if ( isdefined( self._id_0117 ) && isdefined( level._id_5C44 ) )
        self._id_0117 thread [[ level._id_5C44 ]]( "mine_destroyed", undefined, undefined, self.origin );

    wait 0.2;

    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    if ( 0 )
        self._id_5A2C delete();

    self delete();
}

_id_2FBC( var_0 )
{
    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    wait 0.1;

    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = self._id_0117;

    _id_0363::_id_8D74( "teller_mine_exp" );
    var_1 = self.origin;
    playfx( level._id_2FB3, var_1 );
    waitframe();

    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    self _meth_805C();
    self _meth_81D5( self.origin + ( 0, 0, 5 ), level._id_2FB8, level._id_2FB6, level._id_2FB7, var_0, "MOD_EXPLOSIVE", self._id_A9E0 );
    _func_17F( 0.3, 1, self.origin, 1000 );
    _func_1BB( "grenade_rumble", self.origin );

    if ( isdefined( self._id_0117 ) && isdefined( level._id_5C44 ) )
        self._id_0117 thread [[ level._id_5C44 ]]( "mine_destroyed", undefined, undefined, self.origin );

    wait 0.2;

    if ( !isdefined( self ) || !isdefined( self._id_0117 ) )
        return;

    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    if ( 0 )
        self._id_5A2C delete();

    self delete();
}

_id_74DD()
{
    self endon( "death" );
    var_0 = gettime() + 1000;

    while ( gettime() < var_0 )
    {
        waitframe();
        _func_147( level._id_61CF, self, "tag_fx_spin1" );
        _func_147( level._id_61CF, self, "tag_fx_spin3" );
        waitframe();
        _func_147( level._id_61CF, self, "tag_fx_spin2" );
        _func_147( level._id_61CF, self, "tag_fx_spin4" );
    }
}

_id_61D8( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6[0] = ( 1, 0, 0 );
    var_6[1] = ( 0, 1, 0 );

    if ( var_1[2] < var_5 )
        var_7 = 0;
    else
        var_7 = 1;

    var_8 = ( var_0[0], var_0[1], var_5 );
    var_9 = ( var_1[0], var_1[1], var_5 );
    thread _id_2B4D( var_8, level._id_61DE, var_6[var_7], 32 );
    var_10 = distancesquared( var_0, var_1 );

    if ( var_10 > var_2 )
        var_7 = 0;
    else
        var_7 = 1;

    thread _id_2B57( var_8, var_9, var_6[var_7] );
}

_id_61DA( var_0, var_1 )
{
    if ( var_1.classname == "misc_turret" )
        var_2 = var_1.origin + ( 0, 0, 32 );
    else
        var_2 = var_1.origin;

    var_3 = 0;
    var_4 = var_0.origin[2] + var_3 + level._id_61D9;
    var_5 = var_0.origin[2] + var_3 - level._id_61D9;

    if ( var_2[2] > var_4 || var_2[2] < var_5 )
        return 0;

    return 1;
}

_id_5316()
{
    if ( isdefined( self._id_37FB ) )
    {

    }
    else
        self._id_37FB = [];

    if ( !isdefined( self._id_5A6D ) )
        self._id_5A6D = [];
}

_id_3C15( var_0, var_1 )
{
    if ( var_1 == "bouncingbetty" || var_1 == "bouncingbetty_mp" || var_1 == "bouncingbetty_sp" )
    {
        if ( !isalive( self ) )
        {
            var_0 delete();
            return;
        }

        var_0 thread _id_61F9( self, 1 );
    }
}

_id_3BE3( var_0, var_1 )
{
    if ( var_1 == "t43_mine_sp" || var_1 == "m1a1_mine_sp" )
    {
        if ( !isalive( self ) )
        {
            var_0 delete();
            return;
        }

        var_0 thread _id_2FBE( self, 1 );
    }
}

_id_214F( var_0 )
{
    var_1 = self _meth_8319( var_0 );
    var_2 = self getammocount( var_0 );

    if ( var_1 && var_2 == 0 )
    {
        common_scripts\utility::waittill_notify_or_timeout( "picked_up_discmine" + var_0, 0.2 );
        self takeweapon( var_0 );
    }
}

_id_61EA( var_0, var_1, var_2, var_3, var_4 )
{
    self._id_A9E0 = var_0;
    self _meth_8057();

    if ( var_0 == "bouncingbetty_sp" )
    {
        var_5 = level.player getweaponammoclip( self._id_A9E0 );
        var_6 = level.player getweaponammostock( self._id_A9E0 );

        if ( var_5 > 0 )
            level.player setweaponammoclip( self._id_A9E0, var_5 - 1 );
        else if ( var_6 > 0 )
            level.player setweaponammostock( self._id_A9E0, var_6 - 1 );
        else
        {

        }

        if ( 0 )
        {
            if ( 1 )
            {
                if ( level.player getammocount( self._id_A9E0 ) == 0 )
                {
                    level.player takeweapon( self._id_A9E0 );

                    if ( !level.player _meth_8319( "s2_weapon_shovel" ) )
                        level.player giveweapon( "s2_weapon_shovel" );

                    level.player setactionslot( 2, "weapon", "s2_weapon_shovel" );
                    level.player _meth_831B( "s2_weapon_shovel" );
                }
            }
        }
    }

    var_7 = 1;
    thread _id_61FA( var_1, var_2, var_3, var_7, var_4 );
}

_id_61F9( var_0, var_1 )
{
    var_2 = 1;
    var_3 = 0;
    _id_61FA( var_0, var_1, 1.0, var_3, var_2 );
}

_id_2FBE( var_0, var_1 )
{
    var_2 = 0;
    var_3 = 0;
    _id_61FA( var_0, var_1, 0.0, var_3, var_2 );
}

_id_61FA( var_0, var_1, var_2, var_3, var_4 )
{
    self._id_0117 = var_0;

    if ( var_3 == 0 )
        self waittill( "missile_stuck" );

    if ( !isdefined( var_0 ) )
        return;

    var_5 = _id_02FA::_id_41B3();
    var_6 = self.origin[2] - var_5[2];

    if ( !isdefined( var_2 ) )
        var_2 = -1.0 * var_6;

    var_7 = self.angles;

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
    {
        var_8 = bullettrace( self.origin + ( 0, 0, 5 ), self.origin - ( 0, 0, 1000 ), 0, self, 0, 0, 1, 0, 1, 0 );
        var_9 = vectornormalize( var_8["normal"] );
        var_7 = vectortoangles( var_9 );
        var_7 = _func_110( ( 0, 0, 0 ), var_7 );
        var_7 = var_7 + ( 90, 0, 0 );
        var_7 = _func_110( var_7, ( 0, _func_0A4( 0, 360 ), 0 ) );
    }

    var_10 = _id_9078( self.origin - ( 0, 0, var_6 + var_2 ), var_0, self._id_A9E0, var_7, var_1, var_4 );
    var_10._id_9D65 = spawn( "script_origin", var_10.origin + ( 0, 0, 25 ) );
    var_10._id_9D65._id_0117 = var_10;
    var_10 thread _id_3800( var_0 );
    var_0 thread _id_61FE( var_10 );
    var_0 thread _id_61FD( var_10 );
    level.player notify( "planted", var_10.origin, var_10.angles, var_10 );
    self delete();
}

_id_61FE( var_0 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "change_owner" );
    self waittill( "disconnect" );

    if ( isdefined( var_0._id_9D65 ) )
        var_0._id_9D65 delete();

    var_0 delete();
}

_id_61FD( var_0 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "change_owner" );
    common_scripts\utility::_id_A732( "joined_team", "joined_spectators" );

    if ( isdefined( var_0._id_9D65 ) )
        var_0._id_9D65 delete();

    var_0 delete();
}

_id_61D0()
{
    self endon( "change_owner" );
    self._id_359B["friendly"] = undefined;
    self._id_359B["enemy"] = undefined;

    if ( self._id_A9E0 == "t43_mine_sp" || self._id_A9E0 == "m1a1_mine_sp" )
    {
        self._id_359B["friendly"] = _func_14B( level._id_2FB2["friendly"], self gettagorigin( "tag_fx" ) );
        self._id_359B["enemy"] = _func_14B( level._id_2FB2["enemy"], self gettagorigin( "tag_fx" ) );
    }
    else
    {
        self._id_359B["friendly"] = _func_14B( level._id_61C2["friendly"], self gettagorigin( "tag_fx" ) );
        self._id_359B["enemy"] = _func_14B( level._id_61C2["enemy"], self gettagorigin( "tag_fx" ) );
    }

    self waittill( "death" );
    self._id_359B["friendly"] delete();
    self._id_359B["enemy"] delete();
}

_id_2CF3()
{
    if ( isdefined( self._id_5FDB ) )
    {
        for ( var_0 = 0; var_0 < self._id_5FDB.size; var_0++ )
        {
            if ( isdefined( self._id_5FDB[var_0][0] ) )
            {
                if ( isdefined( self._id_5FDB[var_0][0]._id_9D65 ) )
                    self._id_5FDB[var_0][0]._id_9D65 delete();

                self._id_5FDB[var_0][0] delete();
            }
        }
    }

    self._id_5FDB = [];

    if ( isdefined( self._id_232F ) )
    {
        for ( var_0 = 0; var_0 < self._id_232F.size; var_0++ )
        {
            if ( isdefined( self._id_232F[var_0] ) )
            {
                if ( isdefined( self._id_232F[var_0]._id_9D65 ) )
                    self._id_232F[var_0]._id_9D65 delete();

                self._id_232F[var_0] delete();
            }
        }
    }

    self._id_232F = [];

    if ( isdefined( self._id_1B56 ) )
    {
        for ( var_0 = 0; var_0 < self._id_1B56.size; var_0++ )
        {
            if ( isdefined( self._id_1B56[var_0] ) )
            {
                if ( isdefined( self._id_1B56[var_0]._id_9D65 ) )
                    self._id_1B56[var_0]._id_9D65 delete();

                self._id_1B56[var_0] delete();
            }
        }
    }

    self._id_1B56 = [];

    if ( isdefined( self._id_2FB4 ) )
    {
        for ( var_0 = 0; var_0 < self._id_2FB4.size; var_0++ )
        {
            if ( isdefined( self._id_2FB4[var_0] ) )
            {
                if ( isdefined( self._id_2FB4[var_0]._id_9D65 ) )
                    self._id_2FB4[var_0]._id_9D65 delete();

                self._id_2FB4[var_0] delete();
            }
        }
    }

    self._id_2FB4 = [];
}

_id_2CF6()
{
    if ( isdefined( self._id_37FB ) )
    {
        self._id_37FB = common_scripts\utility::_id_0FA0( self._id_37FB );

        foreach ( var_1 in self._id_37FB )
        {
            if ( isdefined( var_1._id_9D65 ) )
                var_1._id_9D65 delete();

            var_1 delete();
        }
    }
}

_id_37F5()
{
    playfx( common_scripts\utility::_id_44F5( "equipment_sparks" ), self.origin );
    self playsound( "sentry_explode" );
}

_id_37F6()
{
    playfx( common_scripts\utility::_id_44F5( "equipment_explode_big" ), self.origin );
    playfx( common_scripts\utility::_id_44F5( "equipment_smoke" ), self.origin );
}

_id_37F8()
{
    _func_147( common_scripts\utility::_id_44F5( "emp_stun" ), self, "tag_origin" );
}

_id_9B90()
{
    self._id_29A2 = [];
    thread _id_7D30();
}

_id_7D30()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        if ( self.health >= 100 && isdefined( self._id_29A2 ) && self._id_29A2.size > 0 )
            self._id_29A2 = [];

        waitframe();
    }
}

_id_93A1( var_0, var_1 )
{
    var_2 = spawnstruct();

    if ( isdefined( var_0 ) )
        var_2.notifystring = var_0;

    if ( isdefined( var_1 ) )
        var_2._id_36DE = var_1;

    var_2._id_2AA8 = ::_id_93A2;
}

_id_93A2( var_0 )
{
    if ( !isdefined( self ) )
        return;

    self endon( "death" );

    if ( isdefined( self ) )
    {
        if ( isdefined( var_0.notifystring ) )
        {
            if ( var_0.notifystring == "detonate" )
                self _meth_81D6();
            else
                self notify( var_0.notifystring );
        }
        else
            self delete();
    }
}

_id_4501()
{
    var_0 = 10;

    if ( isdefined( level._id_4867 ) )
        var_0 = level._id_4867;

    var_1 = 0;

    if ( isdefined( level._id_7690 ) )
        var_1 = ( gettime() - level._id_7690 ) / 1000;

    return var_0 - var_1;
}

_id_513A()
{
    return _id_4501() > 0;
}

_id_584D( var_0 )
{
    if ( _func_115( var_0, "_gl" ) )
        return 0;

    switch ( var_0 )
    {
        case "semtex_mp":
        case "frag_grenade_mp":
            return 0;
        default:
            break;
    }

    var_1 = _func_05F( var_0 );

    if ( isdefined( var_1 ) )
    {
        switch ( var_1 )
        {
            case "iw5_maaws_mp":
            case "iw5_mahem_mp":
                return 0;
            default:
                break;
        }
    }

    return 1;
}

_id_A917()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        [var_1, var_2, var_3] = common_scripts\utility::_id_A717( "grenade_fire", "missile_fire" );

        if ( !isdefined( var_3 ) || var_3 == "" )
            continue;

        if ( _id_513A() )
        {
            if ( !_id_584D( var_3 ) )
            {
                var_4 = int( _id_4501() + 0.5 );

                if ( !var_4 )
                    var_4 = 1;

                if ( isplayer( self ) )
                    _func_18C( &"MP_EXPLOSIVES_UNAVAILABLE_FOR_N" );
            }

            continue;
        }

        break;
    }
}

getintproperty( var_0, var_1 )
{
    var_2 = var_1;
    var_2 = getdvarint( var_0, var_1 );
    return var_2;
}

isreallyalive( var_0 )
{
    if ( isalive( var_0 ) )
        return 1;

    return 0;
}

setselfusable( var_0 )
{
    self makeusable();
}

_id_871D()
{
    self _meth_80B3();
}

get_damagable_player_pos( var_0 )
{
    return var_0.origin + ( 0, 0, 32 );
}

get_damagable_player( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2.isplayer = 1;
    var_2.isadestructable = 0;
    var_2.entity = var_0;
    var_2.damagecenter = var_1;
    return var_2;
}

get_damagable_grenade( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2.isplayer = 0;
    var_2.isadestructable = 0;
    var_2.entity = var_0;
    var_2.damagecenter = var_1;
    return var_2;
}

_id_4139( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2.isplayer = 0;
    var_2.isadestructable = 0;
    var_2.entity = var_0;
    var_2.damagecenter = var_1;
    return var_2;
}

get_damagable_grenade_pos( var_0 )
{
    return var_0.origin;
}

_id_8773()
{

}
