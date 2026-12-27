// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_43B2()
{
    return 1;
}

_id_5210()
{
    precachemodel( "usa_tripod_stand" );
    setdvarifuninitialized( "turret_mp_weapon_plant", 1 );
    setdvarifuninitialized( "turret_mp_weapon_plant_nm", 0 );
    _id_5276();
    setdvarifuninitialized( "_defense_turret_debug", 0 );
    setdvarifuninitialized( "turret_clip_plant", 1 );
    setdvarifuninitialized( "turret_mantle_plant", 1 );
    setdvarifuninitialized( "turret_prone_plant", 1 );
    setdvarifuninitialized( "turret_carry_quick_drop", 1 );
    setdvarifuninitialized( "turret_plant_debug", 0 );
    setdvarifuninitialized( "turret_anti_stacking_debug", 0 );

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        precachemodel( "npc_usa_m1919_bipod_turret" );
        precachemodel( "npc_ger_mg42_bipod_turret" );
    }

    _func_001( "turretweapon_mg42" );
    _func_001( "turretweapon_m1919" );
    level.player thread _id_73A4();
    waittillframeend;
    waittillframeend;
    waittillframeend;
    var_0 = level.player getweaponlistall();

    foreach ( var_2 in var_0 )
    {
        if ( _func_2C6( var_2, "mg42_sp" ) || _func_2C6( var_2, "m1919_sp" ) )
        {
            level.player notify( "weapon_given", var_2 );
            waittillframeend;
            waittillframeend;
            waittillframeend;
        }
    }
}

_id_8C32()
{
    level notify( "defense_turret_shutdown" );
}

_id_4146()
{
    if ( !isdefined( level._id_2C8A ) )
    {
        level._id_2C8A = spawnstruct();
        level._id_2C8A._id_35F4 = [];
        level._id_2C8A._id_9F96 = [];
    }

    return level._id_2C8A;
}

_id_5276()
{
    var_0 = _id_4146();
    var_1 = getentarray( "script_defense_turret_emplacement", "classname" );

    foreach ( var_3 in var_1 )
    {
        var_3 setmodel( "usa_tripod_stand" );
        var_4 = var_3.script_exploder;
        var_5 = var_3 common_scripts\utility::_id_41ED();

        for ( var_6 = 0; var_6 < var_5.size; var_6++ )
        {
            var_7 = var_5[var_6];

            switch ( var_7.classname )
            {
                case "trigger_use":
                    var_7 delete();
                    break;
                case "script_origin":
                    var_3._id_670E = var_7;
                    break;
            }
        }

        var_0._id_35F4[var_0._id_35F4.size] = var_3;
    }

    var_9 = getentarray( "defense_mode_turret", "script_noteworthy" );
    var_10 = common_scripts\utility::_id_0F73( level._id_2C8A._id_35F4, [] );

    foreach ( var_12 in var_9 )
    {
        var_13 = common_scripts\utility::_id_4461( var_12.origin, var_10 );
        _id_527A( var_12, var_0, undefined, 1 );
        var_12 _id_89E8( var_13 );
        var_10 = common_scripts\utility::_id_0F93( var_10, var_13 );
    }

    if ( isdefined( level._id_9F92 ) )
    {
        foreach ( var_20, var_16 in level._id_9F92 )
        {
            if ( isdefined( var_16._id_646B ) )
            {
                var_9 = getentarray( var_20, "classname" );

                foreach ( var_12 in var_9 )
                {
                    var_18 = var_12 _meth_83F2();

                    if ( isdefined( var_18 ) && var_18._id_003B == "misc_vehicle" )
                        continue;

                    if ( isdefined( var_12._id_0165 ) && var_12._id_0165 == "not_movable" )
                    {
                        if ( getdvarint( "turret_mp_weapon_plant_nm", 0 ) == 0 || getdvarint( "turret_mp_weapon_plant" ) == 0 )
                            continue;
                    }

                    if ( !isdefined( var_12._id_0165 ) || var_12._id_0165 != "defense_mode_turret" )
                    {
                        var_3 = undefined;

                        if ( var_16._id_646B == "tripod" )
                        {
                            var_3 = spawn( "script_model", var_12.origin );
                            var_3.angles = var_12.angles;
                            var_3 setmodel( "usa_tripod_stand" );
                            var_3._id_6759 = 1;
                            var_0._id_35F4[var_0._id_35F4.size] = var_3;
                        }

                        _id_527A( var_12, var_0, undefined, 1 );

                        if ( var_16._id_646B == "tripod" )
                            var_12 _id_89E8( var_3 );
                    }
                }
            }
        }
    }
}

#using_animtree("turret");

_id_527A( var_0, var_1, var_2, var_3 )
{
    var_0 _meth_810F( #animtree );
    var_1._id_9F96[var_1._id_9F96.size] = var_0;
    var_0._id_05F9 = spawnstruct();
    var_0 thread _id_7A52( var_2 );
    var_0._id_05F9._id_55DA = var_3;
    var_0 _id_9F5C();
}

_id_7A52( var_0 )
{
    if ( isdefined( self._id_05F9._id_7A4F ) )
        return;
    else
        self._id_05F9._id_7A4F = 1;

    if ( isdefined( var_0 ) && var_0 )
        return;

    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = _func_1A3( self._id_01D1 );

    if ( isdefined( self._id_8104 ) )
        var_4 = self._id_8104;
    else
        var_4 = self _meth_817C();

    if ( isdefined( self._id_8106 ) )
        var_3 = self._id_8106;
    else
        var_3 = self _meth_817B();

    if ( isdefined( self._id_8104 ) && isdefined( self._id_8106 ) )
        var_6 = "[ preset clip(" + var_4 + ") preset stock(" + var_3 + ") ]";
    else
    {
        var_7 = var_3 + var_4;
        var_8 = _func_0A4( 65, 90 );

        if ( var_7 < var_8 )
            var_6 = "[ not randomizing, current amounts less than random roll.  clip(" + var_4 + ") preset stock(" + var_3 + ") ]";
        else if ( isdefined( self._id_8104 ) )
        {
            if ( self._id_8104 == -1 )
            {
                var_2 = _func_0A4( 65, 90 );
                self _meth_817D( self _meth_817C(), var_2 );
            }
            else
            {
                var_2 = var_8 - var_4;

                if ( var_2 < 0 )
                    var_2 = 0;

                self _meth_817D( var_4, var_2 );
            }

            var_6 = "[ preset clip(" + var_4 + ") randomizing stock from(" + var_3 + "->" + var_2 + ") ]";
        }
        else if ( isdefined( self._id_8106 ) )
        {
            if ( self._id_8106 == -1 )
            {
                var_1 = _func_0A4( 0, var_5 );
                self _meth_817D( var_1, self _meth_817B() );
            }
            else
            {
                var_1 = var_8 - var_3;

                if ( var_1 > var_5 )
                    var_1 = var_5;
                else if ( var_1 < 0 )
                    var_1 = _func_0A4( 0, var_5 );

                self _meth_817D( var_1, var_3 );
            }

            var_6 = "[ randomizing clip from(" + var_4 + "->" + var_1 + ") preset stock(" + var_3 + ") ]";
        }
        else
        {
            if ( var_5 > 65 )
                var_1 = _func_0A4( 0, 66 );
            else
                var_1 = _func_0A4( 0, var_5 + 1 );

            var_2 = var_8 - var_1;
            self _meth_817D( var_1, var_2 );
            var_6 = "[ randomizing clip from(" + var_4 + "->" + var_1 + ") randomizing stock from(" + var_3 + "->" + var_2 + ") ]";
        }
    }

    var_9 = "none";

    if ( isdefined( self.targetname ) )
        var_9 = self.targetname;

    {

    }
}

_id_9F5C()
{
    self._id_05F9._id_931A = "empty";
    self._id_6289 = self.model;
    self._id_3486 = self _meth_85E7();

    if ( isdefined( undefined ) )
        self._id_3487 = undefined;
    else
        self._id_3487 = self._id_3486;

    thread _id_9F5D();
    thread _id_9EF7();
}

_id_9F52( var_0 )
{
    self._id_05F9._id_931A = var_0;
    self notify( "state_change" );
}

_id_9F5D()
{
    self endon( "death" );

    for (;;)
    {
        switch ( self._id_05F9._id_931A )
        {
            case "empty":
                _id_9F06();
                break;
            case "aimanned":
                _id_9EE1();
                break;
            case "weaponplant_playermanned":
                _id_9F6F();
                break;
            case "playermanned":
                _id_9F48();
                break;
            case "weaponplant_carried":
                _id_9F6E();
                break;
            case "carried":
                _id_9EF6();
                break;
            case "dropped":
                _id_9F05();
                break;
            case "takeweapon":
                _id_9F5F();
                break;
            case "shutdown":
                return;
        }
    }
}

_id_9F06()
{
    thread _id_6305();
    thread _id_6306();
    self waittill( "state_change" );
    thread _id_38E8();
}

_id_9F48()
{
    var_0 = self _meth_80E2();
    var_0 notify( "using_defense_turret", self );
    level.player _meth_80D0( &"_DEFENSE_TURRET_PICKUP_OR_EXIT" );
    thread _id_633C();
    self waittill( "state_change" );
    var_0 notify( "stop_using_defense_turret", self );
}

_id_9F6F()
{
    var_0 = self._id_05F9._id_35F2;
    _id_7CBC();
    var_1 = getdvarint( "camera_procs" );

    if ( var_1 )
        setdvar( "camera_procs", "0" );

    self._id_05F9._id_35F2 = var_0;
    level.player notify( "using_defense_turret", self );
    thread _id_6335();
    thread _id_6332();
    thread _id_6313();
    self _meth_85A9( 0 );
    self waittill( "state_change" );

    if ( var_1 )
        setdvar( "camera_procs", "1" );

    if ( isdefined( var_0 ) )
        var_0 _meth_805B();

    _id_361A();
    level.player notify( "stop_using_defense_turret", self );
}

_id_6313()
{
    var_0 = undefined;
    self endon( "state_change" );
    self endon( "death" );
    var_1 = level.player._id_7073;
    level.player waittill( "medkit_heal_start" );

    if ( 0 )
    {
        if ( !level.player _meth_806F() )
        {
            var_0 = level.player common_scripts\utility::_id_8FFC();
            var_0.angles = level.player.angles;
            level.player _meth_8077( var_0, "TAG_ORIGIN", 1.0, 0, 0, 0, 0 );
        }

        var_2 = level.player common_scripts\utility::_id_A715( "medkit_heal_complete", "medkit_interrupt" );
        level.player waittill( "weapon_change" );

        if ( isdefined( var_0 ) )
        {
            level.player _meth_8057();
            var_0 delete();
        }

        level.player _id_2F33();
        var_3 = _id_031B::_id_43AB( self );

        if ( 1 )
            level.player._id_7072 = _id_55BD();

        [var_5, var_6, var_7, var_8] = _id_02D9::_id_43A7();
        level.player thread _id_028D::_id_5369( var_3, var_5, var_6, var_7, var_8, 1, var_1 );
    }
    else if ( 0 )
        level.player notify( "plant_button_up" );
    else if ( 1 )
        level.player notify( "healthkit_dismount" );
}

_id_4212()
{
    return "PLAYER_DISMOUNTS_TURRET";
}

_id_9EE1()
{
    var_0 = self _meth_80E2();

    if ( isdefined( self._id_80FA ) )
        childthread _id_62E5();
    else if ( isdefined( var_0 ) && var_0.team != "axis" )
        thread _id_6317();

    thread _id_62E0();
    self waittill( "state_change" );

    if ( isdefined( var_0 ) && var_0.team != "axis" )
        thread _id_7C98();
}

_id_9F6E()
{
    _id_2F53();
    var_0 = level.player;
    thread _id_2001();
    _id_089B();

    if ( 1 )
        thread _id_76CF();

    self waittill( "state_change" );
    _id_363A();
    level.player._id_646C = undefined;
    _id_2A70();
    var_0._id_2C81 = undefined;
    var_0 _meth_8323();
}

_id_9EF6()
{
    var_0 = level.player;
    thread _id_2001();
    _id_089B();

    if ( 1 )
        thread _id_76CF();

    self waittill( "state_change" );
    level.player._id_646C = undefined;
    _id_2A70();
    var_0._id_2C81 = undefined;
    var_0 _meth_8323();
}

_id_2001()
{
    self endon( "death" );
    self endon( "state_change" );
    var_0 = -1;
    waitframe();

    for (;;)
    {
        var_1 = level.player _meth_83DD();

        if ( var_0 != var_1 )
        {
            if ( var_1 )
                level.player notify( "movable_turret_audio", "movable_turret_sprint_start", self );
            else
                level.player notify( "movable_turret_audio", "movable_turret_sprint_stop", self );
        }

        var_0 = var_1;
        waitframe();
    }
}

_id_9EF7()
{
    self endon( "death" );
    level waittill( "defense_turret_shutdown" );
    _id_9F52( "shutdown" );
}

_id_089B()
{
    foreach ( var_1 in level._id_2C8A._id_35F4 )
    {
        if ( !isdefined( var_1._id_9EDD ) )
            thread _id_632F( var_1 );
    }

    if ( getdvarint( "turret_mantle_plant" ) || getdvarint( "turret_prone_plant" ) || getdvarint( "turret_clip_plant" ) )
        thread _id_632E();

    if ( getdvarint( "turret_carry_quick_drop" ) )
        thread _id_62F1();
}

_id_632F( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = level.player;
    self endon( "death" );
    self endon( "state_change" );
    var_4 = var_0 gettagorigin( "TAG_TURRET" ) + ( 0, 0, 5 );

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        var_2 = _id_9015( var_4, var_0, &"_DEFENSE_TURRET_PLACE_TRIPOD", "left" );
        var_2._id_35F2 = var_0;

        for (;;)
        {
            var_3 waittill( "WEAPON_PLANT_MOUNTED", var_5, var_6, var_7, var_8 );
            var_1 = "WEAPON_PLANT_MOUNTED";

            if ( !isdefined( var_6 ) || var_6 != var_0 gettagorigin( "TAG_TURRET" ) )
            {
                waitframe();
                continue;
            }

            break;
        }
    }
    else
    {
        var_2 = _id_9015( var_4, var_0, &"_DEFENSE_TURRET_PLACE_TRIPOD" );
        var_1 = var_2 common_scripts\utility::_id_A715( "trigger" );
    }

    if ( !isdefined( var_1 ) )
        return;

    var_9 = _id_031B::_id_43AB( self );

    if ( isdefined( undefined ) )
        self._id_3487 = undefined;
    else
        self._id_3487 = self._id_3486;

    if ( var_1 == "trigger" )
    {
        self notify( "kill_monitor_carry_to_dropped_or_takeweapon" );
        _id_2661( self, var_9 );
        level.player takeweapon( var_9 );
        self _meth_8132();
        self makeusable();
        var_10 = _id_031C::_id_439F( self.classname );

        if ( isdefined( var_10 ) && isdefined( var_10._id_5FD1 ) )
        {
            self _meth_808C();
            self.origin = var_0.origin;
            self.angles = var_0.angles;
            var_11 = self gettagorigin( "TAG_AIM" );
            var_12 = self _meth_8181( "TAG_AIM" );
            self setmodel( var_10._id_5FD1 );
            _id_02FA::_id_988F( self, "TAG_AIM", var_11, var_12 );
        }

        childthread _id_031B::_id_30FB( self, 1 );
        var_13 = self _meth_80E2();

        if ( !isdefined( var_13 ) || var_13 != level.player )
            level.player waittill( "turretownerchange", var_14 );

        _id_89E8( var_0, 0 );
        var_10 = _id_031C::_id_439F( self.classname );

        if ( isdefined( var_10 ) && isdefined( var_10._id_A4B2 ) )
            self setmodel( var_10._id_A4B2 );

        level.player switchtoweapon( level.player._id_A99F );
        var_3 notify( "defense_turret_placed", self );
        _id_9F52( "playermanned" );
        return;
    }
    else if ( var_1 == "WEAPON_PLANT_MOUNTED" )
    {
        _id_89E8( var_0, 0 );
        self._id_05F9._id_35F2 = var_0;
        var_0._id_9EDD = self;
        var_3 notify( "defense_turret_placed", self );
        _id_9F52( "weaponplant_playermanned" );
    }
    else
    {
        var_3 notify( "defense_turret_placed", self );
        _id_9F52( "empty" );
    }
}

_id_2A70()
{
    foreach ( var_1 in level._id_2C8A._id_35F4 )
    {
        if ( isdefined( var_1._id_9EDD ) && var_1._id_9EDD != self )
            continue;

        var_1 _id_02E9::_id_7CAD();
    }
}

_id_0982( var_0 )
{
    var_1 = self;

    if ( isdefined( var_0 ) && isdefined( var_0._id_9F3F ) )
    {
        self._id_9F3D = var_0._id_9F3F;
        _func_022( self._id_9F3D, var_1 );
    }
    else if ( !isdefined( self._id_9F3D ) )
    {
        _id_02D7::_id_8F7F( var_1, 1 );
        self._id_9F3D._id_82AF = self;
        self._id_9F3D._id_A571 = 0;
        _id_02D7::_id_0F2D( var_1, self._id_9F3D );
    }

    if ( isdefined( var_0 ) && !isdefined( var_0._id_9F3F ) && !_func_322( self._id_9F3D ) )
        var_0._id_9F3F = self._id_9F3D;
}

_id_7CBF( var_0 )
{
    if ( isdefined( self._id_9F3D ) )
    {
        _func_023( self._id_9F3D );

        if ( _func_322( self._id_9F3D ) )
            self._id_9F3D _meth_8567();

        self._id_9F3D = undefined;
    }
}

_id_7CBC()
{
    if ( getdvarint( "turret_mantle_plant" ) || getdvarint( "turret_prone_plant" ) || getdvarint( "turret_clip_plant" ) )
    {
        if ( isdefined( self._id_05F9._id_35F2 ) )
            _id_7CBB();
        else
            _id_7CBD();
    }
    else
        _id_7CBB();

    if ( isdefined( self _meth_83F2() ) )
        self _meth_8057();
}

_id_7CBB()
{
    self _meth_805C();
    self _meth_8133();
    self _meth_80B3();
    var_0 = self._id_05F9._id_35F2;
    _id_7CBF( var_0 );
    self notify( "turret_removed_from_emplacement" );
    var_0 _meth_805B();
    var_0._id_9EDD = undefined;
    self._id_05F9._id_35F2 = undefined;
}

_id_89E8( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    self._id_05F9._id_35F2 = var_0;
    var_0._id_9EDD = self;

    if ( var_1 )
        _id_0982( var_0 );

    var_0 _meth_805C();
    _id_02FA::_id_9890( self, "TAG_TURRET", var_0, "TAG_TURRET" );
    self _meth_808C();
    self _meth_8132();
    self makeusable();
    self _meth_805B();
    self._id_7065 = "tripod";
    _id_5DA7( level.player._id_7073, level.player._id_706D );
}

_id_6306()
{
    self endon( "state_change" );
    self endon( "death" );

    for (;;)
    {
        var_0 = level.player;
        var_1 = common_scripts\utility::_id_A715( "input_button_hold_custom", "force_animated_mount", "player_ownerchanged" );
        level.player._id_2C8C = self;

        if ( _id_031B::_id_5630( "reload" ) )
        {
            waitframe();
            continue;
        }

        _id_7CBF( self._id_05F9._id_35F2 );

        if ( var_1 == "input_button_hold_custom_button_y" )
        {
            if ( _id_031C::_id_5634( self ) )
            {
                level.player._id_A99F = level.player getcurrentweapon();
                level.player._id_A9A0 = level.player _meth_82F6();
                level.player._id_A9A1 = level.player getweaponammostock( level.player getcurrentweapon() );
                _id_3098( var_0 );
                return;
            }
        }
        else if ( var_1 == "input_button_hold_custom" || var_1 == "player_ownerchanged" || var_1 == "force_animated_mount" )
        {
            if ( var_1 == "player_ownerchanged" )
                level.player _meth_85E9();

            if ( level.player _id_028D::_id_5855() )
                level.player _id_028D::_id_239A();

            if ( level.player getcurrentweapon() == "medkit_sp" )
            {
                level.player._id_A99F = level.player._id_A99E;

                if ( isdefined( level.player._id_A99F ) )
                {
                    level.player._id_A9A0 = level.player getweaponammoclip( level.player._id_A99E );
                    level.player._id_A9A1 = level.player getweaponammostock( level.player._id_A99E );
                }
            }
            else
            {
                level.player._id_A99F = level.player getcurrentweapon();
                level.player._id_A9A0 = level.player _meth_82F6();
                level.player._id_A9A1 = level.player getweaponammostock( level.player getcurrentweapon() );
            }

            level.player notify( "movable_turret_audio", "movable_turret_mount", self );

            if ( getdvarint( "turret_mp_weapon_plant" ) )
            {
                self _meth_805C();
                level.player _meth_8179( "stand" );
                level.player _id_2F33();

                if ( !_id_031C::_id_5634( self ) )
                {
                    if ( getdvarint( "turret_mp_weapon_plant_nm", 0 ) )
                        level.player._id_706E = 1;
                }

                if ( 1 )
                    level.player._id_7072 = _id_55BD();

                level.player _id_02D9::_id_4757( self, self, 1 );
                _id_9F52( "weaponplant_playermanned" );
                return;
            }
            else
                _id_031B::_id_30FB( self );
        }
    }
}

_id_3098( var_0, var_1 )
{
    if ( !isdefined( var_0._id_2C81 ) )
    {
        var_0 notify( "defense_turret_picked_up", self );
        var_0._id_2C81 = 1;
        _id_7CBC();

        if ( isdefined( self._id_05F9._id_55DA ) && self._id_05F9._id_55DA )
        {
            self._id_05F9._id_55DA = 0;

            if ( 1 )
            {
                var_2 = 45;
                var_3 = 45;
                var_4 = 45;
                var_5 = 45;
                self._id_0155 = undefined;
                self._id_00EB = undefined;
                self._id_01B3 = undefined;
                self._id_002C = undefined;
                self _meth_8151( var_2 );
                self _meth_8150( var_3 );
                self _meth_8152( var_4 );
                self _meth_8153( var_5 );
                level.player._id_7072 = 0;
                [var_7, var_8, var_9, var_10] = _id_02D9::_id_43A7();
                level.player _id_028D::_id_941B( var_7, var_8, var_9, var_10 );
            }
        }

        if ( !isdefined( var_0._id_A99F ) )
        {
            var_0._id_A99F = var_0 getcurrentweapon();
            var_0._id_A9A0 = var_0 _meth_82F6();
            var_0._id_A9A1 = var_0 getweaponammostock( var_0 getcurrentweapon() );
        }

        if ( !isdefined( var_1 ) || !var_1 )
        {
            if ( 1 )
                level.player._id_7072 = undefined;

            level.player _id_02D9::_id_4757( self, self, 0 );
        }
        else
        {
            var_11 = _id_031B::_id_43AB( self, 1 );
            [var_13, var_14, var_15, var_16] = _id_02D9::_id_43A7();
            level.player thread _id_028D::_id_5369( var_11, var_13, var_14, var_15, var_16, 0 );
        }

        if ( getdvarint( "turret_mp_weapon_plant" ) )
            _id_9F52( "weaponplant_carried" );
        else
            _id_9F52( "carried" );
    }
}

_id_38E8()
{
    if ( isdefined( level.player._id_2C8C ) )
        level.player._id_2C8C = undefined;
}

_id_6305()
{
    self endon( "state_change" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "turretownerchange" );
        var_0 = self _meth_80E2();

        if ( isdefined( var_0 ) )
        {
            if ( isplayer( var_0 ) )
            {
                if ( getdvarint( "turret_mp_weapon_plant" ) )
                    self notify( "player_ownerchanged" );
                else
                    _id_9F52( "playermanned" );

                continue;
            }

            _id_9F52( "aimanned" );
        }
    }
}

_id_62E0()
{
    self endon( "state_change" );
    self endon( "death" );
    self waittill( "turret_deactivate" );
    _id_9F52( "empty" );
}

_id_633C()
{
    self endon( "state_change" );
    self endon( "death" );

    for (;;)
    {
        var_0 = common_scripts\utility::_id_A715( "turret_deactivate", "turret_pickup_turret", "turret_reload" );
        var_1 = _id_031B::_id_43AB( self, 1 );

        if ( var_0 == "turret_pickup_turret" )
        {
            level.player _meth_80D1();
            _id_028B::_id_7E4B( self );
            _id_031B::_id_A76A( "pickup" );
            _id_3098( level.player );
            return;
        }
        else if ( var_0 == "turret_deactivate" )
        {
            level.player _meth_80D1();
            level.player notify( "movable_turret_audio", "movable_turret_release", self );
            _id_028B::_id_7E4B( self );
            _id_031B::_id_A76A( "reload" );
            level.player _id_02D9::_id_956C( var_1, 0 );
            self makeusable();
            _id_0982( self._id_05F9._id_35F2 );
            break;
        }
        else if ( var_0 == "turret_reload" )
        {
            level.player _meth_80D1();
            _id_031B::_id_A76A( "reload" );

            if ( _id_031B::_id_5630( "dismount" ) )
            {
                self notify( "kill_monitor_carry_to_dropped_or_takeweapon" );
                level.player _id_02D9::_id_956C( var_1, 0 );
                break;
            }
            else if ( _id_031B::_id_5630( "pickup" ) )
            {
                _id_3098( level.player );
                return;
            }

            level.player _meth_80D0( &"_DEFENSE_TURRET_PICKUP" );
        }
    }

    _id_9F52( "empty" );
}

_id_9015( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = undefined;
    var_7 = undefined;

    if ( !isdefined( var_3 ) )
        var_3 = "x";

    if ( isdefined( var_5 ) && var_5 )
        var_6 = 1.0;

    if ( 1 && var_2 == &"PLAYER_VEHICLES_TURRETS_FRIENDLY_GETOUT" )
    {
        var_7 = common_scripts\utility::_id_8FFC();
        var_7.origin = var_0;
        var_7 _meth_8055( var_1 );
        var_7 makeusable();
        self._id_05F9.regular_use_ent = var_7;
    }
    else
    {
        var_1 thread _id_02E9::_id_0956( var_0, undefined, var_3, undefined, var_6, undefined, undefined, 1, var_4 );
        var_7 = var_1._id_77A8._id_37A6._id_3790[0];
    }

    if ( getdvarint( "turret_mp_weapon_plant" ) && var_2 == &"_DEFENSE_TURRET_PLACE_TRIPOD" )
        var_7 _meth_80CE( &"GAME_EMPTY_STRING" );
    else
        var_7 _meth_80CE( var_2 );

    return var_7;
}

_id_6335()
{
    var_0 = level.player;
    self endon( "state_change" );
    self endon( "death" );

    if ( !level.player _meth_834E() )
        level.player _meth_82E1( "keyboard_activate_key", "+activate" );

    childthread _id_031B::_id_2166();
    [var_2, var_3] = common_scripts\utility::_id_A70E( var_0, "weapon_plant_cleanup", var_0, "healthkit_dismount", var_0, "weapon_plant_dismount", self, "turret_released_button_y", self, "turret_tap_button_b", self, "turret_press_r", self, "turret_press_a", var_0, "keyboard_activate_key" );

    if ( isdefined( var_2 ) && ( var_2 == "weapon_plant_cleanup" || var_2 == "turret_released_button_y" || var_2 == "healthkit_dismount" || var_2 == "turret_tap_button_b" || var_2 == "turret_press_r" || var_2 == "turret_press_a" || var_2 == "keyboard_activate_key" ) )
    {
        if ( isdefined( self._id_3487 ) )
            self _meth_8156( self._id_3487 );

        level.player _meth_84A7( "keyboard_activate_key", "+activate" );
        var_4 = _id_031B::_id_43AB( self );
        _id_2661( self, var_4 );
        var_0 takeweapon( var_4 );

        if ( level.player _id_028D::_id_584E() )
            level.player _id_028D::_id_239A();

        if ( var_2 != "healthkit_dismount" )
            level.player _id_955E();
        else
        {
            level.player._id_A99F = undefined;
            level.player._id_A9A0 = undefined;
            level.player._id_A9A1 = undefined;
        }

        var_0 common_scripts\utility::_id_A71A( 3, "weapon_change" );

        if ( isdefined( self._id_05F9._id_35F2 ) )
            _id_89E8( self._id_05F9._id_35F2, 1 );
        else
        {
            _id_89E9( self.origin, self.angles, level.player._id_706D, 0, 1 );
            _id_0982();
        }

        if ( !_id_031C::_id_5634( self ) )
        {
            if ( getdvarint( "turret_mp_weapon_plant_nm", 0 ) )
                level.player._id_706E = undefined;
        }

        _id_9F52( "empty" );
    }
    else if ( isdefined( var_2 ) && var_2 == "weapon_plant_dismount" )
        _id_3098( var_0, 1 );
}

_id_6332()
{
    self endon( "state_change" );
    self endon( "death" );
}

_id_6317()
{
    self endon( "state_change" );
    self endon( "death" );
    var_0 = _id_8FCC( 0 );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        var_2 = self _meth_80E2();

        if ( isdefined( var_2 ) )
            thread _id_59E9( var_2 );

        waitframe();
    }
}

_id_62E5()
{
    self endon( "state_change" );
    self endon( "death" );
    var_0 = undefined;

    if ( isdefined( self._id_05F9._id_137F ) && self._id_05F9._id_137F )
        return;

    thread _id_137E();
}

_id_9F3E( var_0, var_1 )
{
    if ( isdefined( var_1 ) && isdefined( var_0._id_010D ) && isdefined( var_0._id_0098 ) && var_0._id_0098 )
        return 1;

    return 0;
}

_id_137E()
{
    self endon( "death" );
    self._id_05F9._id_137F = 1;
    var_0 = undefined;
    var_1 = 1;
    var_2 = 1;
    var_3 = 1;
    var_4 = undefined;

    for (;;)
    {
        var_5 = self _meth_85B0()[0];

        if ( isdefined( var_5 ) )
        {
            if ( isdefined( self._id_80FA ) )
                var_3 = _func_211( self.origin, level.player.origin ) < int( self._id_80FA ) * int( self._id_80FA ) && _func_0AE( self.origin[2] - level.player.origin[2] ) < 60.0;
            else
                var_3 = 0;

            if ( var_3 != var_1 )
                var_2 = 1;

            if ( !isdefined( var_0 ) || var_5 != var_0 )
                var_2 = 1;

            if ( var_2 )
            {
                if ( var_3 )
                {
                    var_6 = 1;
                    var_7 = self _meth_80E2();

                    if ( isdefined( var_7 ) && _func_0C1( var_7 ) )
                    {
                        if ( _id_9F3E( var_7, var_5 ) )
                            var_6 = 0;
                    }

                    if ( var_6 )
                    {
                        var_5 _meth_8063( 0, "allies" );

                        if ( isdefined( var_7 ) && _func_0C1( var_7 ) )
                            thread _id_59E9( var_7 );

                        if ( 0 )
                        {
                            if ( isdefined( var_4 ) )
                                var_4 = _id_7C98();
                        }
                    }
                }
                else
                    var_5 _meth_8063( 1, "allies" );
            }
            else if ( 0 )
            {
                if ( !isdefined( var_4 ) )
                {
                    var_7 = self _meth_80E2();

                    if ( isdefined( var_7 ) && var_7.team != "axis" )
                        var_4 = _id_8FCC( 1 );
                }
            }

            var_1 = var_3;
        }

        var_0 = var_5;
        var_2 = 0;
        waitframe();
    }

    self._id_05F9._id_137F = undefined;
}

_id_9572( var_0 )
{
    self endon( "state_change" );
    self endon( "death" );
    var_0 endon( "death" );
    var_1 = 1;

    for (;;)
    {
        var_2 = self _meth_8562();

        if ( var_2 != var_1 )
        {
            if ( var_2 )
            {
                var_0 makeusable();
                self notify( "do_hide_hud", 0 );
            }
            else
            {
                var_0 _meth_80B3();
                self notify( "do_hide_hud", 1 );
            }
        }

        var_1 = var_2;
        waitframe();
    }
}

_id_59E9( var_0 )
{
    thread _id_5FB2( 5 );
    var_0 _meth_818A();
}

_id_5FB2( var_0 )
{
    self notify( "cancel_thread_make_turret_unusable_by_ai" );
    self endon( "cancel_thread_make_turret_unusable_by_ai" );
    self endon( "turret_removed_from_emplacement" );
    self endon( "death" );
    _id_7CBF( self._id_05F9._id_35F2 );
    wait( var_0 );
    _id_0982( self._id_05F9._id_35F2 );
}

_id_8FCC( var_0 )
{
    var_1 = self gettagorigin( "TAG_TURRET" );
    var_2 = self _meth_8181( "TAG_TURRET" );
    var_3 = anglestoforward( var_2 );
    var_4 = anglestoup( var_2 );
    var_5 = ( -50, 8, 15 );
    var_6 = _func_112( var_5, var_2 );
    var_1 = var_1 + var_6;
    var_7 = _id_9015( var_1, self, &"PLAYER_VEHICLES_TURRETS_FRIENDLY_GETOUT", undefined, "do_hide_hud", var_0 );
    childthread _id_9572( var_7 );
    return var_7;
}

_id_7C98()
{
    if ( isdefined( self._id_05F9.regular_use_ent ) )
    {
        self._id_05F9.regular_use_ent delete();
        self._id_05F9.regular_use_ent = undefined;
    }
    else
        _id_02E9::_id_7CAD();
}

_id_9F05()
{
    self endon( "death" );
    thread _id_6300();
    self waittill( "state_change" );
}

_id_6300()
{
    self endon( "death" );
    var_0 = undefined;
    var_1 = undefined;
    var_2 = _id_031B::_id_43AB( self );

    for (;;)
    {
        level.player waittill( "pickup", var_0, var_3, var_4 );

        if ( _func_115( var_0.classname, var_2 ) )
        {
            if ( isdefined( var_0._id_2C8B ) && var_0._id_2C8B == self )
            {
                if ( getdvarint( "turret_mp_weapon_plant" ) )
                {
                    if ( var_4 )
                    {
                        self delete();
                        return;
                    }
                }

                if ( !isdefined( var_0._id_9F5E ) || !var_0._id_9F5E )
                {
                    level.player._id_A99F = level.player getcurrentweapon();
                    level.player._id_A9A0 = level.player _meth_82F6();
                    level.player._id_A9A1 = level.player getweaponammostock( level.player getcurrentweapon() );
                }

                level.player waittill( "weapon_change" );
                level.player thread _id_02D9::_id_200E( var_2, self.classname, self._id_9F86, self.model );

                if ( getdvarint( "turret_mp_weapon_plant" ) )
                {
                    if ( 1 )
                        level.player._id_7072 = undefined;

                    [var_6, var_7, var_8, var_9] = _id_02D9::_id_43A7();
                    level.player thread _id_028D::_id_5369( var_2, var_6, var_7, var_8, var_9, 0 );
                    _id_9F52( "weaponplant_carried" );
                }
                else
                    _id_9F52( "carried" );

                break;
            }
        }
    }
}

_id_8313( var_0 )
{
    var_1 = undefined;
    var_2 = var_0.origin;
    var_3 = var_0.angles;
    var_4 = getsubstr( var_0.classname, 7, 9999 );
    var_5 = level.player _meth_82D4( "primary" );

    if ( var_5.size > 2 )
    {
        foreach ( var_7 in var_5 )
        {
            if ( var_7 != var_4 )
            {
                var_1 = var_7;
                break;
            }
        }

        var_9 = level.player _meth_8247( var_1 );
        var_9.origin = var_2;
        var_9.angles = var_3;
        var_10 = var_5[1];
        return var_10;
    }
}

_id_9F5F()
{
    thread _id_634B();
    self waittill( "state_change" );
}

_id_634B()
{
    self endon( "death" );
    self endon( "state_change" );
    level.player endon( "death" );
    var_0 = level.player;

    for (;;)
    {
        var_0 waittill( "weapon_given", var_1 );

        if ( isdefined( level.player._id_47C1 ) && level.player._id_47C1 == var_1 )
            continue;

        if ( isdefined( level.player._id_95F6 ) && gettime() <= level.player._id_95F6 )
            continue;

        var_2 = _id_031B::_id_43AB( self );

        if ( isdefined( var_1 ) && var_1 == var_2 )
        {
            level.player._id_95F6 = gettime();
            var_0._id_2C81 = 1;

            if ( !isdefined( var_0._id_A99F ) )
            {
                var_0._id_A99F = var_0 getcurrentweapon();

                if ( !level.player _meth_8319( var_0._id_A99F ) )
                    var_0._id_A99F = level.player.weapon_before_turret_takeweapon;

                level.player.weapon_before_turret_takeweapon = undefined;
                var_0._id_A9A0 = var_0 _meth_82F6();
                var_0._id_A9A1 = var_0 getweaponammostock( var_0 getcurrentweapon() );
            }

            level.player thread _id_02D9::_id_200E( var_2, self.classname, self._id_9F86, self.model );

            if ( getdvarint( "turret_mp_weapon_plant" ) )
            {
                if ( 1 )
                    level.player._id_7072 = undefined;

                [var_4, var_5, var_6, var_7] = _id_02D9::_id_43A7();
                level.player thread _id_028D::_id_5369( var_2, var_4, var_5, var_6, var_7, 0 );
                _id_9F52( "weaponplant_carried" );
            }
            else
                _id_9F52( "carried" );
        }
    }
}

_id_2F53()
{
    var_0 = [ "misc_turret_flak38" ];
    var_1 = _func_024();

    foreach ( var_3 in var_1 )
    {
        if ( var_3 == self || common_scripts\utility::_id_0F79( var_0, var_3.classname ) || isdefined( var_3._id_6DB3 ) )
            var_4 = 0;
        else
        {
            if ( !isdefined( var_3._id_A1D0 ) )
                var_3._id_A1D0 = var_3 _meth_8562();

            if ( var_3._id_A1D0 )
                var_3 _meth_80B3();
        }
    }
}

_id_363A()
{
    var_0 = _func_024();

    foreach ( var_2 in var_0 )
    {
        if ( var_2 == self )
            var_3 = 0;
        else if ( isdefined( var_2._id_A1D0 ) && var_2._id_A1D0 )
        {
            var_2 makeusable();
            var_2._id_A1D0 = undefined;
        }
    }
}

_id_361A()
{
    var_0 = _func_002();

    foreach ( var_2 in var_0 )
    {
        if ( issubstr( var_2.classname, "m1919_sp" ) || issubstr( var_2.classname, "mg42_sp" ) )
        {
            if ( isdefined( var_2._id_A1D0 ) && var_2._id_A1D0 )
                thread _id_363F( var_2 );
        }
    }
}

_id_363F( var_0 )
{
    level.player endon( "disable_dropped_turret_ammopickup" );
    var_0 endon( "death" );
    var_1 = var_0 _meth_85D1();

    for (;;)
    {
        if ( distancesquared( level.player.origin, var_0.origin ) > var_1 * var_1 )
        {
            var_0 makeusable();
            var_0._id_A1D0 = undefined;
            return;
        }

        waitframe();
    }
}

_id_2F33()
{
    level.player notify( "disable_dropped_turret_ammopickup" );
    var_0 = _func_002();

    foreach ( var_2 in var_0 )
    {
        if ( issubstr( var_2.classname, "m1919_sp" ) || issubstr( var_2.classname, "mg42_sp" ) )
        {
            if ( !isdefined( var_2._id_A1D0 ) )
                var_2._id_A1D0 = var_2 _meth_8562();

            if ( var_2._id_A1D0 )
                var_2 _meth_80B3();
        }
    }
}

_id_7CBD()
{
    self _meth_805C();
    self _meth_8133();
    self _meth_80B3();
    self notify( "turret_removed_from_mantle" );
    self setmodel( self._id_6289 );
}

_id_89E9( var_0, var_1, var_2, var_3, var_4 )
{
    self.origin = var_0;
    self.angles = var_1;
    var_5 = _id_031C::_id_439F( self.classname );

    if ( isdefined( var_5 ) )
    {
        if ( getdvarint( "turret_mp_weapon_plant" ) )
        {
            if ( isdefined( var_5._id_5FD2 ) )
                self setmodel( var_5._id_5FD2 );
        }
        else if ( var_3 && isdefined( var_5._id_5FD1 ) )
            self setmodel( var_5._id_5FD1 );
        else if ( !var_3 && isdefined( var_5._id_5FD2 ) )
            self setmodel( var_5._id_5FD2 );
    }

    self _meth_808C();

    if ( var_4 )
    {
        self _meth_8132();
        self makeusable();
        self _meth_805B();
    }

    _id_5DA7( var_0, var_2 );
}

_id_422F()
{
    var_0 = undefined;
    var_1 = level.player getweaponlistprimaries();

    if ( isdefined( var_1.size > 0 ) )
        var_0 = var_1[0];
    else
    {
        var_2 = level.player _meth_82D4( "secondary" );

        if ( isdefined( var_2.size > 0 ) )
            var_0 = var_2[0];
    }

    return var_0;
}

_id_955E()
{
    if ( !isdefined( level.player._id_A99F ) )
        level.player._id_A99F = level.player _id_422F();

    level.player switchtoweapon( level.player._id_A99F );
    level.player._id_A99F = undefined;
    level.player._id_A9A0 = undefined;
    level.player._id_A9A1 = undefined;
}

_id_5584( var_0, var_1 )
{
    return var_0 == "pickup" && !isdefined( var_1 );
}

_id_62F1()
{
    self endon( "death" );
    self endon( "state_change" );
    self endon( "kill_monitor_carry_to_dropped_or_takeweapon" );
    level.player endon( "death" );
    var_0 = _id_031B::_id_43AB( self );

    for (;;)
    {
        [var_2, var_3, var_4, var_5] = level.player common_scripts\utility::_id_A717( "turret_carry_quick_drop", "weapon_change", "pickup", "turretownerchange" );
        var_6 = level.player _meth_8193();

        if ( var_2 == "turret_carry_quick_drop" || var_2 == "turretownerchange" && isdefined( var_6 ) && var_6 != self && !isdefined( var_6._id_6DB3 ) )
        {
            var_7 = level.player _meth_8247( var_0, ( 0, 0, 0 ), ( 0, level.player.angles[1], 90 ), 1 );
            var_7._id_2C8B = self;
            level.player _id_955E();
            level.player notify( "movable_turret_audio", "movable_turret_dropped", self );
            _id_9F52( "dropped" );
            break;
        }
        else
        {
            if ( var_2 == "pickup" )
            {
                if ( _id_02D9::_id_43D7() == "ALLOW_PICKUP_BUT_DROP_BOTH_PRIMARY_AND_TURRET" )
                {
                    var_8 = undefined;
                    var_9 = var_3;
                    var_10 = var_4;
                    var_11 = var_5;

                    if ( 1 )
                    {
                        if ( _id_5584( var_2, var_9 ) )
                        {
                            var_7 = level.player _meth_8247( var_0, ( 0, 0, 0 ), ( 0, level.player.angles[1], 90 ), 1 );
                            var_7._id_2C8B = self;
                            level.player notify( "movable_turret_audio", "movable_turret_dropped", self );
                            _id_9F52( "dropped" );
                            break;
                        }
                    }

                    if ( var_11 )
                    {
                        if ( isdefined( var_9._id_2C8B ) && var_9._id_2C8B == self )
                            return;
                        else
                            continue;
                    }

                    var_12 = getsubstr( var_9.classname, 7, 9999 );

                    if ( isdefined( var_10 ) )
                        var_8 = getsubstr( var_10.classname, 7, 9999 );
                    else
                    {
                        var_13 = level.player _meth_82D4( "tertiary" );

                        if ( var_13.size > 0 )
                        {
                            foreach ( var_15 in var_13 )
                            {
                                if ( var_15 == var_0 )
                                {
                                    var_10 = level.player _meth_8247( var_15, ( 0, 0, 0 ), ( 0, level.player.angles[1], 90 ), 1 );
                                    break;
                                }
                            }
                        }
                    }

                    if ( issubstr( var_12, "m1919_sp" ) || issubstr( var_12, "mg42_sp" ) )
                    {

                    }
                    else
                    {
                        level.player._id_A99F = undefined;
                        level.player._id_A9A0 = undefined;
                        level.player._id_A9A1 = undefined;
                    }

                    if ( _func_115( var_10.classname, var_0 ) )
                    {
                        if ( weaponinventorytype( var_12 ) == "primary" )
                            var_17 = _id_8313( var_9 );

                        var_9._id_9F5E = 1;
                        var_10._id_2C8B = self;
                        level.player notify( "weapon_plant_cleanup" );
                        _id_9F52( "dropped" );
                        level.player notify( "movable_turret_audio", "movable_turret_dropped", self );
                    }
                }

                continue;
            }

            if ( var_2 == "weapon_change" && !_id_0334::_id_A9B2( level.player getcurrentweapon(), var_0 ) )
            {
                if ( getdvarint( "turret_mp_weapon_plant" ) )
                {
                    if ( level.player getcurrentweapon() != "none" && var_0 == _func_05F( level.player getcurrentweapon() ) )
                        continue;
                }

                if ( level.player getcurrentweapon() == "medkit_sp" || level.player getcurrentweapon() == "grenade_smoke_mortar_strike_sp" )
                {
                    var_2 = level.player common_scripts\utility::_id_A715( "medkit_heal_complete", "medkit_interrupt" );
                    level.player waittill( "weapon_change" );

                    if ( 1 )
                        level.player._id_7072 = undefined;

                    [var_19, var_20, var_21, var_22] = _id_02D9::_id_43A7();
                    level.player thread _id_028D::_id_5369( var_0, var_19, var_20, var_21, var_22, 0 );
                    continue;
                }
                else if ( level.player _meth_8319( var_0 ) )
                {
                    var_7 = level.player _meth_8247( var_0, ( 0, 0, 0 ), ( 0, level.player.angles[1], 90 ), 1 );
                    var_7._id_2C8B = self;
                    level.player._id_A99F = undefined;
                    level.player._id_A9A0 = undefined;
                    level.player._id_A9A1 = undefined;
                    _id_9F52( "dropped" );
                    level.player notify( "movable_turret_audio", "movable_turret_dropped", self );
                }
                else
                {
                    level.player.weapon_before_turret_takeweapon = level.player._id_A99F;
                    level.player._id_A99F = undefined;
                    level.player._id_A9A0 = undefined;
                    level.player._id_A9A1 = undefined;
                    _id_9F52( "takeweapon" );
                }

                break;
            }
        }
    }
}

_id_632E()
{
    self endon( "death" );
    self endon( "state_change" );
    level.player endon( "death" );

    for (;;)
    {
        var_0 = undefined;
        var_1 = undefined;
        var_2 = undefined;

        if ( getdvarint( "turret_mp_weapon_plant" ) )
        {
            level.player waittill( "WEAPON_PLANT_MOUNTED", var_3, var_0, var_1, var_2 );
            waittillframeend;
            self notify( "kill_monitor_carry_to_dropped_or_takeweapon" );
            _id_89E9( var_0, var_1, var_2, 1, 0 );
            level.player notify( "defense_turret_placed", self );

            if ( var_3 == "prone" )
            {
                if ( isdefined( -10 ) )
                    self._id_3487 = -10;
            }
            else if ( isdefined( -20 ) )
                self._id_3487 = -20;

            _id_9F52( "weaponplant_playermanned" );
            return;
        }
        else
        {
            var_4 = level.player common_scripts\utility::_id_A715( "button_x_on_prone", "button_x_on_clip_or_mantle" );
            var_5 = undefined;
            var_6 = self.model;
            var_7 = _id_031C::_id_439F( self.classname );

            if ( isdefined( var_7 ) && isdefined( var_7._id_5FD1 ) )
                var_6 = var_7._id_5FD1;

            var_5 = spawn( "script_model", self.origin );
            var_5.angles = self.angles;
            var_5 setmodel( var_6 );

            if ( var_4 == "button_x_on_clip_or_mantle" )
            {
                var_0 = level.player._id_2427;
                var_1 = level.player.angles;
                level.player notify( "movable_turret_audio", "movable_turret_deploy_clip_or_mantle", self, level.player._id_2428 );

                if ( isdefined( -20 ) )
                    self._id_3487 = -20;

                self._id_7065 = "clip";
            }
            else if ( var_4 == "button_x_on_prone" )
            {
                var_8 = var_5 gettagorigin( "TAG_PLAYER" );
                var_9 = var_5 gettagorigin( "TAG_TURRET" );
                var_10 = var_5 _meth_8181( "TAG_TURRET" );
                var_11 = var_8 - var_9;
                var_12 = _func_112( var_11, _func_233( var_10 ) );
                var_13 = _func_112( var_12, level.player.angles );
                var_0 = level.player geteye() - var_13;
                var_1 = level.player.angles;
                var_2 = undefined;
                var_14 = bullettrace( var_0 + ( 0, 0, 20 ), var_0 + ( 0, 0, -20 ), 0, self );
                var_0 = var_14["position"];
                level.player notify( "movable_turret_audio", "movable_turret_deploy_prone", self, var_14["surfacetype"] );

                if ( isdefined( -10 ) )
                    self._id_3487 = -10;

                self._id_7065 = "prone";
            }

            _id_02FA::_id_988F( var_5, "TAG_TURRET", var_0, var_1 );
            _id_028B::_id_10D0( self, var_5, level.player.origin );
            var_5 delete();
        }

        var_15 = _id_031B::_id_43AB( self );
        _id_2661( self, var_15 );

        if ( var_4 == "button_x_on_prone" || var_4 == "button_x_on_clip_or_mantle" )
        {
            self notify( "kill_monitor_carry_to_dropped_or_takeweapon" );
            _id_89E9( var_0, var_1, var_2, 1, 0 );
            level.player takeweapon( var_15 );
            childthread _id_031B::_id_30FB( self, 1 );
            var_16 = self _meth_80E2();

            if ( !isdefined( var_16 ) || var_16 != level.player )
                level.player waittill( "turretownerchange", var_17 );

            level.player switchtoweapon( level.player._id_A99F );
            level.player notify( "defense_turret_placed", self );
            _id_9F52( "playermanned" );
            return;
        }
        else
            continue;
    }
}

_id_2661( var_0, var_1 )
{
    var_2 = var_1;
    var_3 = level.player getweaponammoclip( var_2 );
    var_4 = level.player getweaponammostock( var_2 );

    if ( var_0 _meth_80D8() )
    {
        if ( getdvarint( "turret_mp_weapon_plant" ) )
        {
            if ( _id_0334::_id_A9B2( level.player getcurrentweapon(), var_1 ) )
                var_2 = var_1;
            else
            {
                var_5 = _id_0334::_id_40D7( var_1 );

                if ( level.player getcurrentweapon() == var_5 )
                    var_2 = var_5;
            }
        }

        var_0 _meth_817D( var_3, var_4 );
    }

    var_0._id_A9AF = var_3;
    var_0._id_A9B0 = var_4;
}

_id_73A4()
{
    level endon( "defense_turret_shutdown" );
    level.player endon( "death" );

    for (;;)
    {
        var_0 = undefined;
        var_1 = undefined;
        var_2 = undefined;
        var_3 = undefined;
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_8 = undefined;

        if ( 1 )
        {
            [var_0, var_4, var_3, var_1, var_2] = level.player _id_031D::_id_A770( "pickup", "weapon_given" );

            if ( isdefined( level.player._id_47C1 ) && level.player._id_47C1 == var_4 )
                continue;

            if ( 1 )
            {
                if ( _id_5584( var_0, var_1 ) )
                {
                    var_0 = "given_from_console_command";
                    var_10 = level.player getweaponlistall();

                    if ( var_10.size > 0 )
                    {
                        var_4 = var_10[var_10.size - 1];

                        if ( _func_2C6( var_4, "alt+" ) )
                            var_4 = getsubstr( var_4, 4, 99999 );
                    }
                }
            }
        }
        else
        {
            var_0 = "pickup";
            level.player waittill( "pickup", var_1, var_2, var_3 );
            var_4 = var_1.classname;
        }

        waittillframeend;

        if ( !( issubstr( var_4, "mg42_sp" ) || issubstr( var_4, "m1919_sp" ) ) )
            continue;

        var_11 = 0;

        if ( var_0 == "pickup" )
        {
            if ( !isdefined( var_1 ) || _func_279( var_1 ) )
                continue;

            if ( getdvarint( "turret_mp_weapon_plant" ) )
            {
                if ( _func_279( var_1._id_2C8B ) )
                    continue;
            }

            if ( isdefined( var_1._id_2C8B ) )
                continue;

            if ( isdefined( var_1._id_9F5E ) )
                var_11 = var_1._id_9F5E;

            var_5 = var_1._id_00EB;
            var_6 = var_1._id_0155;
            var_7 = var_1._id_01B3;
            var_8 = var_1._id_002C;
        }
        else if ( var_0 == "weapon_given" )
            var_12 = 0;
        else if ( var_0 == "given_from_console_command" )
            var_12 = 0;
        else
            continue;

        if ( isdefined( level.player._id_95F6 ) && gettime() <= level.player._id_95F6 )
            continue;

        if ( _func_2C6( var_4, "weapon_" ) )
            var_4 = getsubstr( var_1.classname, 7, 9999 );

        if ( !var_11 )
        {
            if ( level.player getcurrentweapon() == "none" && gettime() < 400 )
                level.player._id_A99F = level.player getweaponlistprimaries()[0];
            else
                level.player._id_A99F = level.player getcurrentweapon();

            level.player._id_A9A0 = level.player _meth_82F6();
            level.player._id_A9A1 = level.player getweaponammostock( level.player getcurrentweapon() );
        }

        if ( _id_028D::_id_43DC( var_4 ) == "SCRIPTED_ALTSWITCH" || _id_028D::_id_43DC( var_4 ) == "NATIVE_DPAD_LEFT" )
        {
            var_13 = _id_0334::_id_40D7( var_4 );
            _id_9533( var_4 );
            level.player waittill( "weapon_change" );
            _id_8FDB( var_13, var_5, var_6, var_7, var_8 );
        }
        else
        {
            level.player waittill( "weapon_change" );
            _id_8FDB( var_4, var_5, var_6, var_7, var_8 );
        }
    }
}

_id_9533( var_0 )
{
    var_1 = _id_0334::_id_40D7( var_0 );

    if ( var_0 != var_1 )
    {
        var_2 = level.player getweaponammoclip( var_0 );
        var_3 = level.player getweaponammostock( var_0 );
        level.player takeweapon( var_0 );
        level.player thread _id_02D9::_id_47C1( var_1 );
        level.player setweaponammoclip( var_1, var_2 );
        level.player setweaponammostock( var_1, var_3 );
        level.player switchtoweapon( var_1 );
    }
}

_id_55BD()
{
    if ( !isdefined( self._id_05F9 ) || !isdefined( self._id_05F9._id_55DA ) )
        return 0;
    else
        return self._id_05F9._id_55DA;
}

_id_42D5( var_0 )
{
    var_0 = _func_05F( var_0 );

    if ( var_0 == "mg42_sp" )
        return [ "misc_turret_mg42", "turretweapon_mg42", "npc_ger_mg42_bipod_turret", 10 ];

    if ( var_0 == "m1919_sp" )
        return [ "misc_turret_m1919", "turretweapon_m1919", "npc_usa_m1919_bipod_turret", -40 ];

    {

    }
}

_id_8FDB( var_0, var_1, var_2, var_3, var_4 )
{
    [var_6, var_7, var_8, var_9] = _id_42D5( var_0 );
    var_10 = _func_016( var_6, self.origin + ( 0, 0, 50 ), var_7 );
    var_10._id_01D1 = var_7;
    var_10 setmodel( var_8 );
    var_10 _meth_85A9( var_9 );
    _id_527A( var_10, _id_4146(), 1, 0 );
    thread _id_031A::_id_89BD( var_10 );
    level.player._id_2C81 = 1;

    if ( isdefined( var_1 ) )
        var_10 _meth_8151( int( var_1 ) );

    if ( isdefined( var_2 ) )
        var_10 _meth_8150( int( var_2 ) );

    if ( isdefined( var_3 ) )
        var_10 _meth_8152( int( var_3 ) );

    if ( isdefined( var_4 ) )
        var_10 _meth_8153( int( var_4 ) );

    var_10 _id_7CBC();
    level.player thread _id_02D9::_id_200E( var_0, var_10.classname, var_10._id_9F86, var_10.model );

    if ( getdvarint( "turret_mp_weapon_plant" ) )
    {
        if ( 1 )
            level.player._id_7072 = undefined;

        [var_12, var_13, var_14, var_15] = var_10 _id_02D9::_id_43A7();
        level.player thread _id_028D::_id_5369( var_0, var_12, var_13, var_14, var_15, 0 );
        var_10 _id_9F52( "weaponplant_carried" );
    }
    else
        var_10 _id_9F52( "carried" );
}

_id_55BC()
{
    if ( isdefined( level.player._id_2C8C ) && level.player._id_2C8C == self )
        return 1;

    if ( isdefined( self._id_05F9 ) && isdefined( self._id_05F9._id_931A ) && self._id_05F9._id_931A != "empty" )
        return 1;

    return 0;
}

_id_76CF()
{
    self endon( "death" );
    self endon( "state_change" );
    level.player._id_706F = 0;

    for (;;)
    {
        var_0 = level.player._id_7070;

        if ( !isdefined( var_0 ) )
            var_0 = level.player._id_7073;

        if ( isdefined( var_0 ) )
        {
            var_1 = undefined;

            for ( var_2 = 0; var_2 < level._id_2C8A._id_9F96.size; var_2++ )
            {
                var_3 = level._id_2C8A._id_9F96[var_2];

                if ( !isdefined( var_3 ) )
                {
                    var_4 = level._id_2C8A._id_9F96.size;
                    level._id_2C8A._id_9F96[var_2] = level._id_2C8A._id_9F96[var_4 - 1];
                    level._id_2C8A._id_9F96[var_4 - 1] = undefined;
                }
                else
                {
                    if ( self == var_3 )
                        continue;

                    if ( _func_0AE( var_3.origin[2] - var_0[2] ) > 5 )
                        continue;

                    if ( _func_211( var_3.origin, var_0 ) > 1225 )
                        continue;

                    var_5 = _func_112( ( 15, 0, 0 ), level.player.angles ) + var_0;
                    var_6 = _func_112( ( -15, 0, 0 ), level.player.angles ) + var_0;
                    var_7 = _func_112( ( 15, 0, 0 ), var_3.angles ) + var_3.origin;
                    var_8 = _func_112( ( -15, 0, 0 ), var_3.angles ) + var_3.origin;
                    [var_10, var_11, var_12, var_13, var_14] = _id_02FA::_id_4106( var_5, var_6, var_7, var_8 );

                    if ( var_10 > 0 && var_10 < 1 && var_14 > 0 && var_14 < 1 )
                        var_1 = var_3;
                    else if ( _func_211( var_12, var_13 ) < 16.0 )
                        var_1 = var_3;

                    if ( isdefined( var_1 ) )
                        break;
                }
            }

            if ( isdefined( var_1 ) )
                level.player._id_706F = 1;
            else
                level.player._id_706F = 0;
        }

        waitframe();
    }
}

_id_5DA7( var_0, var_1 )
{
    var_2 = undefined;

    if ( _id_0334::_id_5778( var_1 ) )
    {
        var_3 = _id_4230( var_0, var_1 );

        if ( isdefined( var_3 ) )
            self _meth_8055( var_1, var_3 );
        else
            self _meth_8055( var_1 );

        return 1;
    }
    else
        return 0;
}

_id_4230( var_0, var_1 )
{
    if ( var_1 _id_0323::_id_5845() )
    {
        if ( var_1 _meth_8445( "TAG_TURRET" ) != -1 )
        {
            var_2 = var_1 gettagorigin( "TAG_TURRET" );

            if ( var_0[2] > var_2[2] + 5 )
                return "TAG_TURRET";
        }

        if ( var_1 _meth_8445( "body_animate_jnt" ) != -1 )
            return "body_animate_jnt";
    }
    else
        return undefined;
}
