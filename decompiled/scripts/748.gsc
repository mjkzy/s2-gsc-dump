// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7648()
{
    _func_13F( "jet_hud_red_doublecircle" );
    precachemodel( "npc_ger_combat_knife" );
    precachemodel( "vm_usa_combat_knife" );
}

_id_8A04()
{
    _id_523F();
    _id_522B();
}

#using_animtree("player");

_id_523F()
{
    level._id_80C5["player_world_arms"]["qte_attempt"] = %qte_knife_attempt_wa;
    _id_0293::_id_09CC( "player_world_arms", "hide_knife", ::_id_8BE8, "qte_attempt" );
    level._id_80C5["player_world_arms"]["qte_sfail"] = %qte_knife_sfail_wa;
    level._id_80C5["player_world_arms"]["qte_finalfail"] = %qte_knife_sfail_wa;
    level._id_80C5["player_world_arms"]["qte_success"] = %qte_knife_success_wa;
    level._id_80C5["player_world_arms"]["qte_success_critical"] = %qte_knife_success_critical_wa;
    level._id_80C5["player_world_arms"]["qte_stealth_attempt"] = %qte_stealthkill_attempt_vm;
    level._id_80C5["player_world_arms"]["qte_stealth_sfail"] = %qte_stealthkill_sfail_vm;
    level._id_80C5["player_world_arms"]["qte_stealth_finalfail"] = %qte_stealthkill_fail_vm;
    level._id_80C5["player_world_arms"]["qte_stealth_success"] = %qte_stealthkill_success_vm;
}

#using_animtree("generic_human");

_id_522B()
{
    level._id_80C5["qte_attacker"]["qte_attempt"] = %qte_knife_attempt_guy;
    level._id_80C5["qte_attacker"]["qte_sfail"] = %qte_knife_sfail_guy;
    level._id_80C5["qte_attacker"]["qte_finalfail"] = %qte_knife_sfail_guy;
    level._id_80C5["qte_attacker"]["qte_success"] = %qte_knife_success_guy;
    _id_0293::_id_09CC( "qte_attacker", "drophelmet", ::_id_3497, "qte_success" );
    level._id_80C5["qte_attacker"]["qte_success_critical"] = %qte_knife_fail_guy;
    level._id_80C5["qte_attacker"]["qte_stealth_attempt"] = %qte_stealthkill_attempt_guy;
    level._id_80C5["qte_attacker"]["qte_stealth_sfail"] = %qte_stealthkill_sfail_guy;
    level._id_80C5["qte_attacker"]["qte_stealth_finalfail"] = %qte_stealthkill_fail_guy;
    level._id_80C5["qte_attacker"]["qte_stealth_success"] = %qte_stealthkill_success_guy;
    level._id_80CD["qte_attacker"] = "germany_infantry_body";
    level._id_80C8["qte_attacker"] = #animtree;
}

_id_8999( var_0 )
{
    var_1 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_2 = _id_0321::_id_8F82( "qte_attacker", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 = _id_0321::_id_8F82( "player_world_arms", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 _meth_805C();
    var_2 _meth_805C();
    var_3 _meth_805C();

    if ( !isdefined( level._id_0DBC ) )
        level._id_0DBC = [];

    level._id_0DBC[var_0] = _id_0292::_id_9420( var_2, var_3, var_1, var_0 );
    var_1 delete();
    var_2 delete();
    var_3 delete();
}

_id_77F5( var_0 )
{
    var_1 = isdefined( level._id_80C5["qte_attacker"][var_0] );
    var_2 = isdefined( level._id_80C5["player_world_arms"][var_0] );

    if ( !var_1 )
    {

    }

    if ( !var_2 )
    {

    }

    if ( !var_1 || !var_2 )
        return;

    self._id_0E33 = var_0;

    if ( isdefined( self._id_0E33 ) )
        thread _id_8999( self._id_0E33 );
}

_id_7811( var_0 )
{
    var_1 = isdefined( level._id_80C5["qte_attacker"][var_0] );
    var_2 = isdefined( level._id_80C5["player_world_arms"][var_0] );

    if ( !var_1 )
    {

    }

    if ( !var_2 )
    {

    }

    if ( !var_1 || !var_2 )
        return;

    self._id_0E35 = var_0;

    if ( isdefined( self._id_0E35 ) )
        thread _id_8999( self._id_0E35 );
}

_id_77FE( var_0 )
{
    var_1 = isdefined( level._id_80C5["qte_attacker"][var_0] );
    var_2 = isdefined( level._id_80C5["player_world_arms"][var_0] );

    if ( !var_1 )
    {

    }

    if ( !var_2 )
    {

    }

    if ( !var_1 || !var_2 )
        return;

    self._id_0E34 = var_0;

    if ( isdefined( self._id_0E34 ) )
        thread _id_8999( self._id_0E34 );
}

_id_77FB( var_0, var_1, var_2 )
{
    if ( isdefined( var_0 ) && var_0 )
        self._id_0E33 = undefined;

    if ( isdefined( var_1 ) && var_1 )
        self._id_0E35 = undefined;

    if ( isdefined( var_2 ) && var_2 )
        self._id_0E34 = undefined;
}

main()
{
    setdvarifuninitialized( "qte_system_on", 0.0 );
    setdvarifuninitialized( "qte_system_attempts", 1 );
    setdvarifuninitialized( "qte_system_normal_fail_dmg", 100 );
    setdvarifuninitialized( "qte_system_stumble", 1 );
    setdvarifuninitialized( "qte_system_stumble_fail_dmg", 30 );
    setdvarifuninitialized( "qte_system_random_button", 1 );
    setdvarifuninitialized( "qte_system_dmg_blur_seconds", 0.25 );
    setdvarifuninitialized( "qte_system_dmg_blur_amount", 10 );
    common_scripts\utility::flag_init( "flag_QTE_flash_wait" );
    common_scripts\utility::flag_init( "flag_QTE_success" );
    _id_7648();
    _id_8A04();
    thread _id_8999( "qte_attempt" );
    thread _id_8999( "qte_sfail" );
    thread _id_8999( "qte_success" );
    thread _id_8999( "qte_success_critical" );
    thread _id_A911();
}

_id_A911()
{
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "QTE_setup_player", var_0, var_1 );
        _id_780D( var_0 );
        level.player _meth_848D();
        var_0 _meth_80B3();
        level.player._id_77F2._id_681C = var_0;
        level.player._id_77F2._id_72B1 = var_1;
        thread _id_A8AA();
        thread _id_A8A9();
        thread _id_59D6();
        var_2 = "QTE_initiate";

        if ( !isdefined( var_1 ) || isdefined( var_1 ) && !var_1 )
            var_2 = level.player common_scripts\utility::_id_A715( "QTE_initiate", "QTE_cancelled" );

        if ( var_2 == "QTE_cancelled" )
            continue;

        if ( isdefined( level.player._id_77F2._id_681C ) && _func_0C1( level.player._id_77F2._id_681C ) && isalive( level.player._id_77F2._id_681C ) )
        {
            var_3 = _id_92FB();
            level.player notify( "QTE_complete", var_3 );
        }

        waitframe();
        level.player _meth_848C();
    }
}

_id_59D6()
{
    level.player endon( "QTE_initiate" );
    level.player endon( "death" );
    level.player endon( "QTE_cancelled" );
    level.player._id_77F2._id_681C endon( "death" );

    for (;;)
    {
        if ( isdefined( level.player._id_77F2._id_681C ) && isalive( level.player._id_77F2._id_681C ) && isdefined( level.player._id_7E82 ) )
            level.player._id_7E82.angles = vectortoangles( level.player._id_77F2._id_681C geteye() - level.player geteye() );
        else
            return;

        waitframe();
    }
}

_id_A8A9()
{
    level.player endon( "death" );
    level.player endon( "QTE_complete" );
    level.player._id_77F2._id_681C endon( "death" );
    level.player waittill( "QTE_cancelled" );
    _id_7DE8();
}

_id_A8AA()
{
    level.player endon( "death" );
    level.player endon( "QTE_complete" );
    level.player endon( "QTE_cancelled" );
    level.player._id_77F2._id_681C waittill( "death" );
    _id_7DE8();
}

_id_780D( var_0 )
{
    var_1 = 0.2;
    level.player _id_02FA::_id_898C();
    var_2 = vectortoangles( var_0 geteye() - level.player geteye() );
    level.player._id_7E82 = _id_0321::_id_8F82( "player_world_arms", level.player.origin, var_2 );
    level.player._id_7E82 _meth_805C();
    level.player._id_7E82 common_scripts\utility::_id_2CBE( var_1, ::_meth_805B );
    level.player._id_7E82 attach( "vm_usa_combat_knife", "TAG_WEAPON_RIGHT", 1 );
    level.player._id_77F2 = spawnstruct();
    level.player._id_77F2._id_780B = spawn( "script_origin", level.player.origin );

    if ( getdvarint( "qte_system_attempts", 1 ) <= 0 )
        setdvar( "qte_system_attempts", 1 );

    var_3 = _func_065( level._id_80C5["qte_attacker"]["qte_attempt"] ) + max( _func_065( level._id_80C5["player_world_arms"]["qte_finalfail"] ), max( _func_065( level._id_80C5["player_world_arms"]["qte_sfail"] ), _func_065( level._id_80C5["player_world_arms"]["qte_success"] ) ) );
    level.player._id_77F2._id_6061 = getdvarint( "qte_system_attempts", 1 ) * var_3 + 1;

    if ( getdvarint( "qte_system_stumble", 0 ) == 1 )
        level.player._id_77F2._id_308E = getdvarint( "qte_system_stumble_fail_dmg", 30 );
    else
        level.player._id_77F2._id_308E = getdvarint( "qte_system_normal_fail_dmg", 100 );

    level.player _meth_807B( level.player._id_7E82, "tag_player", var_1 );
}

_id_92FB()
{
    _id_8756();
    level.player._id_77F2._id_77F4 = 0;
    var_0 = 0;

    while ( level.player._id_77F2._id_77F4 < getdvarint( "qte_system_attempts", 1 ) )
    {
        level.player._id_77F2._id_77F4++;
        [var_2, var_3, var_4] = _id_6FB6();
        var_0 = _id_92FC( var_2, var_3, var_4 );

        if ( var_0 || getdvarint( "qte_system_stumble", 0 ) == 1 )
            break;

        waitframe();
    }

    _id_7DE8();
    _id_7DD8();
    return var_0;
}

_id_6FB6()
{
    var_0 = "qte_attempt";
    var_1 = "qte_success";
    var_2 = "qte_sfail";
    var_3 = level.player._id_77F2._id_681C._id_0E33;
    var_4 = level.player._id_77F2._id_681C._id_0E35;
    var_5 = level.player._id_77F2._id_681C._id_0E34;

    if ( isdefined( var_3 ) )
        var_0 = var_3;

    if ( isdefined( var_4 ) )
        var_1 = var_4;

    if ( isdefined( var_5 ) )
        var_2 = var_5;

    return [ var_0, var_1, var_2 ];
}

_id_89B5( var_0 )
{
    [var_2, var_3] = _id_41D6( level.player._id_77F2._id_681C, var_0 );
    level.player._id_77F2._id_780B.origin = var_2;
    level.player._id_77F2._id_780B.angles = var_3;
}

_id_92FC( var_0, var_1, var_2 )
{
    _id_77C1();
    var_3 = _func_065( level._id_80C5["qte_attacker"][var_0] );
    var_4 = var_3 * 1000;
    var_5 = gettime() + 0.0 * var_4;
    var_6 = gettime() + 1.0 * var_4;
    var_7 = var_4 + gettime();
    _id_89B5( var_0 );
    thread _id_0359::_id_77F6( var_0 );
    level.player._id_77F2._id_780B thread _id_0293::_id_0E6E( [ level.player._id_7E82, level.player._id_77F2._id_681C ], var_0 );
    _id_52E8();
    thread _id_2163( var_7, var_5, var_6 );
    _id_0321::_id_A64C( "flag_QTE_success", var_3 );

    if ( !isdefined( level.player._id_77F2._id_72B1 ) || isdefined( level.player._id_77F2._id_72B1 ) && !level.player._id_77F2._id_72B1 )
        _func_008( 1.0 );

    _id_2DB4();

    if ( common_scripts\utility::_id_3C77( "flag_QTE_success" ) )
    {
        common_scripts\utility::_id_3C7B( "flag_QTE_success" );
        _id_94D9( var_1 );
        return 1;
    }
    else
    {
        _id_39E2( var_2 );
        return 0;
    }
}

_id_77C1()
{
    level.player._id_A860 = _func_0C4( level.player );
    level.player._id_480F = 1;
    level.player._id_77F2._id_681C._id_A860 = _func_0C4( level.player._id_77F2._id_681C );
    level.player._id_77F2._id_681C._id_480F = 1;
}

_id_7DDC()
{
    level.player._id_77F2._id_681C._id_480F = level.player._id_77F2._id_681C._id_A860;
    level.player._id_480F = level.player._id_A860;
}

_id_94D9( var_0 )
{
    level.player._id_77F2._id_681C._id_2A7F = 1;
    _id_89B5( var_0 );
    thread _id_0359::_id_77F6( var_0 );
    level.player._id_77F2._id_780B _id_0293::_id_0E6E( [ level.player._id_7E82, level.player._id_77F2._id_681C ], var_0 );
    _id_7DDC();
    level.player._id_77F2._id_681C _meth_805A( level.player.origin, level.player );
}

_id_39E2( var_0 )
{
    _id_89B5( var_0 );

    if ( level.player.health <= level.player._id_77F2._id_308E )
    {
        level.player._id_77F2._id_780B _id_0293::_id_0E6E( [ level.player._id_7E82, level.player._id_77F2._id_681C ], "qte_finalfail" );
        _id_7DE8();
        _id_7DDC();
        level.player _meth_805A( level.player.origin, level.player );
    }
    else
    {
        thread _id_0359::_id_77F6( var_0 );
        level.player._id_77F2._id_780B _id_0293::_id_0E6E( [ level.player._id_7E82, level.player._id_77F2._id_681C ], var_0 );
        _id_7DDC();
        level.player _meth_8059( level.player._id_77F2._id_308E, level.player._id_77F2._id_681C.origin, level.player._id_77F2._id_681C, level.player._id_77F2._id_681C, "MOD_FALLING" );
        var_1 = getdvarfloat( "qte_system_dmg_blur_seconds", 0.25 );

        if ( var_1 > 0.0 )
            level.player thread _id_1882( var_1 );

        if ( getdvarint( "qte_system_stumble", 0 ) == 1 )
        {
            var_2 = level.player._id_77F2._id_681C.origin + anglestoright( level.player._id_77F2._id_681C.angles ) * _func_0E1( level.player._id_77F2._id_681C.origin, level.player.origin ) * 0.25;
            thread _id_77FF( var_2, "monitor_scripted_mortar_hit()", 1, 1 );
        }
    }
}

_id_77FF( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = 30.0;
    var_6 = var_0 - level.player.origin;
    var_7 = _func_0E5( var_6 );

    if ( !isdefined( level._id_3A1F ) )
        level._id_3A1F = _func_0A7( 50.0 );

    if ( !isdefined( level._id_6630 ) )
        level._id_6630 = _func_0A7( 80 );

    var_8 = _id_02E8::_id_409C( var_0 );

    if ( var_8 > level._id_3A1F && var_7 < 90000.0 || var_8 > level._id_6630 && var_7 < 10000.0 )
    {
        if ( isdefined( level.player._id_94B1 ) && gettime() < level.player._id_94B1 )
            return;

        if ( !isdefined( var_3 ) || isdefined( var_3 ) && var_3 == 0 )
            wait 0.25;

        if ( isdefined( level.player._id_74B2 ) && level.player._id_74B2 )
            return;
        else if ( isdefined( level.player._id_74B5 ) && level.player._id_74B5 )
            return;

        level.player._id_74B5 = 1;
        level.player._id_94B1 = gettime() + 3000.0;
        var_6 = var_0 - level.player.origin;
        var_6 = ( var_6[0], var_6[1], 0.0 );
        var_6 = vectornormalize( var_6 );
        var_9 = level.player _meth_8178();
        thread _id_02E8::_id_70A8( var_6, 1 );

        if ( !isdefined( var_2 ) || isdefined( var_2 ) && var_2 == 0 )
        {
            if ( level.player _meth_8178() == "stand" )
                level.player _meth_8179( "crouch" );
        }

        var_6 = var_6 * -1;

        if ( 1 )
        {
            var_10 = level.player _meth_82F9();
            var_11 = ( var_10[0], 0.0, 0.0 );
            var_12 = _func_112( var_11, level.player.angles );
            var_12 = vectornormalize( var_12 ) * 1.0;
            var_6 = var_6 + var_12;
        }

        level.player _meth_83DC( var_6 * var_5 );
        wait 0.15;
        level.player _meth_83DC( var_6 * var_5 * 0.333 );
        wait 0.1;

        if ( !isdefined( var_2 ) || isdefined( var_2 ) && var_2 == 0 )
        {
            if ( level.player _meth_8178() == "crouch" )
                level.player _meth_8179( "prone" );

            wait 0.5;
        }

        level.player _meth_83DC( var_6 * var_5 * 0.666 );
        level.player _meth_8179( var_9 );
        wait 0.2;
        level.player _meth_83DC( var_6 * 0.0 );
        level.player._id_74B5 = undefined;
    }
}

_id_1882( var_0 )
{
    if ( !isplayer( self ) )
        return;

    self _meth_82DD( getdvarint( "qte_system_dmg_blur_amount", 10 ), var_0 );
    wait( var_0 );
    self _meth_82DD( 0, var_0 );
}

_id_8756()
{
    if ( isdefined( level.player._id_77F2._id_681C ) && isalive( level.player._id_77F2._id_681C ) )
    {
        level.player._id_77F2._id_681C._id_0EC4 = "qte_attacker";
        level.player._id_77F2._id_681C _id_0321::_id_48D9();
        level.player._id_77F2._id_681C _id_0321::_id_0AAA();
        level.player._id_77F2._id_681C attach( "npc_ger_combat_knife", "TAG_WEAPON_RIGHT", 1 );
    }
}

_id_7DD8()
{
    if ( isdefined( level.player._id_77F2._id_681C ) )
    {
        level.player._id_77F2._id_681C detach( "npc_ger_combat_knife", "TAG_WEAPON_RIGHT", 0 );
        level.player._id_77F2._id_681C _id_0321::_id_48D8();
        level.player._id_77F2._id_681C _id_0321::_id_0B20();
    }
}

_id_7DE8()
{
    if ( isdefined( level.player._id_7E82 ) )
    {
        level.player._id_7E82 detach( "vm_usa_combat_knife", "TAG_WEAPON_RIGHT", 0 );
        level.player _meth_8057();
        var_0 = _func_082( level.player.origin, 16.0 );
        level.player setorigin( ( level.player.origin[0], level.player.origin[1], var_0[2] ) );
        level.player _id_02FA::_id_898A();
        level.player._id_7E82 delete();
    }
}

_id_2163( var_0, var_1, var_2 )
{
    level.player endon( "death" );
    var_3 = 0.2;
    var_4 = 0.6;
    var_5 = 1;
    var_6 = 0.05;
    var_7 = 0.05;

    if ( !isdefined( level.player._id_77F2._id_7803 ) )
    {

    }

    level.player._id_77F2._id_7803 thread _id_7802( var_3, var_4, var_5, var_6, var_7 );

    for (;;)
    {
        var_8 = gettime();

        if ( var_8 >= var_0 )
            return;
        else if ( var_8 >= var_1 && var_8 <= var_2 )
        {
            if ( !isdefined( level.player._id_77F2._id_72B1 ) || isdefined( level.player._id_77F2._id_72B1 ) && !level.player._id_77F2._id_72B1 )
                _func_008( 0.25 );

            _id_8BDD();
            var_9 = _id_A0C7();
            var_10 = 0;

            if ( level.player._id_77F2._id_1DCC == "x" || getdvarint( "qte_system_random_button", 0 ) == 0 )
                var_10 = level.player _id_02FA::_id_7DCA();
            else if ( level.player._id_77F2._id_1DCC == "a" )
                var_10 = level.player _id_02FA::_id_7DC3();
            else if ( level.player._id_77F2._id_1DCC == "b" )
                var_10 = level.player _id_02FA::_id_7DC0();
            else if ( level.player._id_77F2._id_1DCC == "y" )
                var_10 = level.player _id_02FA::_id_7DC8();

            if ( var_10 && var_9 )
            {
                if ( !common_scripts\utility::_id_3C77( "flag_QTE_success" ) )
                    common_scripts\utility::flag_set( "flag_QTE_success" );

                return;
            }
        }
        else
        {
            if ( !isdefined( level.player._id_77F2._id_72B1 ) || isdefined( level.player._id_77F2._id_72B1 ) && !level.player._id_77F2._id_72B1 )
                _func_008( 1.0 );

            _id_4CF3();

            if ( common_scripts\utility::_id_3C77( "flag_QTE_flash_wait" ) )
                common_scripts\utility::_id_3C7B( "flag_QTE_flash_wait" );
        }

        waitframe();
    }
}

_id_52E8()
{
    var_0 = [ "x", "a", "b", "y" ];

    if ( getdvarint( "qte_system_random_button", 0 ) == 1 )
    {
        var_1 = _func_0A4( 0, var_0.size );
        level.player._id_77F2._id_1DCC = var_0[var_1];
    }
    else
        level.player._id_77F2._id_1DCC = "x";

    level.player._id_77F2._id_1DCD = "ls";
    var_2 = _func_19B( level.player );
    var_2 setshader( "jet_hud_red_doublecircle", 80, 80 );
    var_2.x = 150;
    var_2.y = 0;
    var_2.alignx = "center";
    var_2.aligny = "middle";
    var_2._id_00C6 = "center";
    var_2._id_01CA = "middle";
    var_2.alpha = 1.0;
    var_2.hidewheninmenu = 1;
    var_2.sort = -1;
    var_2._id_68FB = level.player._id_7E82;
    level.player._id_77F2._id_77F8 = var_2;
    var_3 = _func_0A5( 0.0, 360.0 );
    var_4 = _func_0A7( var_3 ) * 70;
    var_4 = var_4 + 150;
    var_5 = _func_0A6( var_3 ) * 70;
    var_5 = var_5 + 0;
    var_6 = _func_19B( level.player );
    var_6.x = var_4;
    var_6.y = var_5;
    var_6.alignx = "center";
    var_6.aligny = "middle";
    var_6._id_00C6 = "center";
    var_6._id_01CA = "middle";
    var_6.fontscale = 3;
    var_6._id_009A = "buttonprompt";
    var_6._id_017A = 1;
    var_6.alpha = 0;
    var_7 = _id_02FA::_id_4D87( level.player._id_77F2._id_1DCD );
    var_6 settext( var_7 );
    var_6.hidewheninmenu = 1;
    var_6.sort = -2;
    var_6._id_68FB = level.player._id_7E82;
    level.player._id_77F2._id_7803 = var_6;
}

_id_A0C7()
{
    var_0 = ( level.player._id_77F2._id_7803.x, level.player._id_77F2._id_7803.y, level.player._id_77F2._id_7803._id_01D9 );
    var_1 = ( level.player._id_77F2._id_77F8.x, level.player._id_77F2._id_77F8.y, level.player._id_77F2._id_77F8._id_01D9 );
    var_2 = getdvarfloat( "cg_fov" );
    var_3 = level.player _meth_84F6( var_0, var_2, 100 );
    var_4 = level.player _meth_84F6( var_1, var_2, 100 );
    var_5 = level.player _meth_82F9();
    var_5 = ( -1 * var_5[0], var_5[1], 0.0 );
    level.player._id_77F2._id_7803.x = level.player._id_77F2._id_7803.x + var_5[1] * 11;
    level.player._id_77F2._id_7803.y = level.player._id_77F2._id_7803.y + var_5[0] * 11;

    if ( _func_211( var_0, var_1 ) < 1600 )
    {
        var_6 = level.player._id_77F2._id_1DCC;
        var_7 = _id_02FA::_id_4D87( var_6 );
        level.player._id_77F2._id_7803 settext( var_7 );

        if ( !common_scripts\utility::_id_3C77( "flag_QTE_flash_wait" ) )
            common_scripts\utility::flag_set( "flag_QTE_flash_wait" );

        return 1;
    }
    else
    {
        var_6 = level.player._id_77F2._id_1DCD;
        var_7 = _id_02FA::_id_4D87( var_6 );
        level.player._id_77F2._id_7803 settext( var_7 );

        if ( common_scripts\utility::_id_3C77( "flag_QTE_flash_wait" ) )
            common_scripts\utility::_id_3C7B( "flag_QTE_flash_wait" );

        return 0;
    }
}

_id_8BDD()
{
    if ( isdefined( level.player._id_77F2._id_7803 ) && level.player._id_77F2._id_7803.alpha == 0 )
        level.player._id_77F2._id_7803.alpha = 1.0;

    if ( isdefined( level.player._id_77F2._id_77F8 ) && level.player._id_77F2._id_77F8.alpha == 0 )
        level.player._id_77F2._id_77F8.alpha = 1.0;
}

_id_4CF3()
{
    if ( isdefined( level.player._id_77F2._id_7803 ) && level.player._id_77F2._id_7803.alpha != 0 )
        level.player._id_77F2._id_7803.alpha = 0;

    if ( isdefined( level.player._id_77F2._id_77F8 ) && level.player._id_77F2._id_77F8.alpha != 0 )
        level.player._id_77F2._id_77F8.alpha = 0;
}

_id_2DB4()
{
    if ( isdefined( level.player._id_77F2._id_7803 ) )
        level.player._id_77F2._id_7803 destroy();

    if ( isdefined( level.player._id_77F2._id_77F8 ) )
        level.player._id_77F2._id_77F8 destroy();

    if ( common_scripts\utility::_id_3C77( "flag_QTE_flash_wait" ) )
        common_scripts\utility::_id_3C7B( "flag_QTE_flash_wait" );
}

_id_7802( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );

    for (;;)
    {
        if ( common_scripts\utility::_id_3C77( "flag_QTE_flash_wait" ) )
        {
            if ( !isdefined( self ) )
                return;

            self fadeovertime( var_3 );
            self.fontscale = 3;
            self _meth_8085( 0.05 );
            self.fontscale = 4;
            wait( var_3 + 0.05 );

            if ( !isdefined( self ) )
                return;

            self fadeovertime( var_4 );
            self.fontscale = 4;
            self _meth_8085( 0.05 );
            self.fontscale = 3;
            wait( var_4 + 0.05 );
            continue;
        }

        self.fontscale = 2;
        waitframe();
    }
}

_id_8BE8( var_0 )
{
    var_1 = var_0._id_5AB4;

    if ( isdefined( var_1 ) )
        var_1 _meth_805B();
}

_id_4D01( var_0 )
{
    var_1 = var_0._id_5AB4;

    if ( isdefined( var_1 ) )
        var_1 _meth_805C();
}

_id_3497( var_0 )
{
    var_1 = anglestoforward( var_0.angles );
    var_1 = var_1 * _func_0A5( 2000, 4000 );
    var_2 = var_1[0];
    var_3 = var_1[1];
    var_4 = _func_0A5( 1500, 3000 );
    var_5 = var_0.origin + ( _func_0A5( -1, 1 ), _func_0A5( -1, 1 ), _func_0A5( -1, 1 ) ) * 5;
    var_0 _meth_8050( "J_Helmet" );

    if ( isdefined( var_0.hatmodel ) )
        var_6 = var_0.hatmodel;
    else
        return;

    var_7 = spawn( "script_model", var_0 gettagorigin( "J_Helmet" ) );
    var_7 setmodel( var_6 );
    var_7.angles = var_0 _meth_8181( "J_Helmet" );
    var_7 _meth_82C5( var_5, ( var_2, var_3, var_4 ) );
    wait 20;

    if ( isdefined( var_7 ) )
        var_7 delete();
}

_id_41D6( var_0, var_1, var_2 )
{
    [var_4, var_5] = _id_0292::_id_4317( var_1, var_0 );
    return [ var_4, var_5 ];
}
