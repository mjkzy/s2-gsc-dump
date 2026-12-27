// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52B4()
{
    var_0 = 0;

    if ( !var_0 )
    {
        _id_5364();
        level._effect["turret_destruction"] = loadfx( "vfx/metal_equipment_sm_expl" );
    }

    if ( isdefined( level._id_79C2 ) )
    {
        level._id_79C2._id_9F96 = [];
        var_1 = getentarray( "raid_turret", "targetname" );

        foreach ( var_3 in var_1 )
        {
            if ( !var_0 )
            {
                _id_5363( var_3, 0 );
                continue;
            }

            _id_7D01( var_3 );
        }

        var_5 = getentarray( "raid_turret_prebuilt", "targetname" );

        foreach ( var_3 in var_5 )
        {
            if ( !var_0 )
            {
                _id_5363( var_3, 1 );
                continue;
            }

            _id_7D01( var_3 );
        }

        var_8 = getentarray( "raid_turret_static", "targetname" );

        foreach ( var_3 in var_8 )
            level._id_79C2._id_9F96[level._id_79C2._id_9F96.size] = var_3;
    }
}

_id_7D01( var_0 )
{
    var_1 = getentarray( var_0.target, "targetname" );

    foreach ( var_3 in var_1 )
        var_3 delete();

    var_0 delete();
}

_id_7CCF()
{
    var_0 = getentarray( "raid_turret", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_2._id_0E9E delete();
        var_2._id_A21B delete();
        var_2 delete();
    }

    var_4 = getentarray( "raid_turret_prebuilt", "targetname" );

    foreach ( var_2 in var_4 )
    {
        var_2._id_0E9E delete();
        var_2._id_A21B delete();
        var_2 delete();
    }
}

_id_5363( var_0, var_1 )
{
    level._id_79C2._id_9F96[level._id_79C2._id_9F96.size] = var_0;
    _id_0502::_id_1D39( var_0 );
    var_0._id_79E8 = level._id_79E8[var_0._id_0165];
    var_0 thread _id_8A4C( var_1 );
}

#using_animtree("raids");

_id_5364()
{
    level._id_79E8 = [];
    level._id_79E8["mg42"] = [];
    level._id_79E8["mg42"]["constructTime"] = 5;
    level._id_79E8["mg42"]["flipTime"] = 0;
    level._id_79E8["mg42"]["useLocationOffset"] = ( 0, 0, 9 );
    level._id_79E8["mg42"]["inactiveIdleAnimName"] = "mp_raids_turret_mg42_inactive_idle";
    level._id_79E8["mg42"]["clipParts"] = [ "tag_clip", "J_Bullet_01", "J_Bullet_02", "J_Bullet_03", "J_Bullet_04", "J_Bullet_05" ];
    level._id_79E8["mg42"]["buildAnimName"] = "mp_raids_turret_mg42_build";
    level._id_79E8["mg42"]["buildAnimRef"] = %mp_raids_turret_mg42_build;
    level._id_79E8["mg42"]["objectiveModel"] = "npc_ger_mg42_bipod_turret_raid_obj";
    level._id_79E8["pak38"] = [];
    level._id_79E8["pak38"]["constructTime"] = 5;
    level._id_79E8["pak38"]["flipTime"] = 0;
    level._id_79E8["pak38"]["useLocationOffset"] = ( 0, 0, 20 );
    level._id_79E8["pak38"]["objectiveModel"] = "ger_btry_pak38_raid_obj";
}

_id_5837()
{
    var_0 = getarraykeys( level._id_79E8 );
    return common_scripts\utility::_id_0F79( var_0, self._id_0165 );
}

_id_8A4C( var_0 )
{
    self _meth_85A9( 0, 0 );
    self _meth_80B3();
    self._id_1D3D = 0;
    self._id_1D3C = 0;
    self._id_2599 = 0;
    self _meth_805C();
    _id_52BB( self );
    thread _id_9F8C();
    var_1 = getentarray( self.target, "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( var_3.classname == "trigger_use_touch" )
        {
            if ( var_3._id_0165 == "canBuildTurret" )
            {
                self._id_1F89 = var_3;
                var_4 = self.origin + self._id_79E8["useLocationOffset"];
                self._id_1F89 _meth_8660( 1, var_4 );
                self._id_1D4F = _id_04D1::_id_2837( "neutral", self._id_1F89, [ self ], ( 0, 0, 32 ), 1 );
                self._id_1D4F _id_04D1::_id_8A5A( self._id_79E8["constructTime"] );
                self._id_1D4F _id_04D1::_id_8A59( &"RAIDS_USING_CONSTRUCT" );
                self._id_1D4F _id_04D1::_id_8A57( &"RAIDS_USE_CONSTRUCT" );
                self._id_1D4F _id_04D1::_id_0C30( "any" );
                self._id_1D4F._id_6BBF = ::_id_6BC1;
                self._id_1D4F._id_6ABC = ::_id_6ABB;
                self._id_1D4F._id_6AFA = ::_id_6AF8;
                self._id_1D4F._id_A248 = "war_wrench_assemble_mp";
                self._id_1D4F._id_A23C = 0;
                self._id_1D4F._id_1F84 = ::_id_2982;
                self._id_1D4F._id_502A = "raidConstruct";
                self._id_1D4F._id_113F = 0;
                self._id_1D4F._id_7894 = 1;
                self._id_1D4F._id_A23E = 6;
                var_3 _id_52BB( self );
            }
            else if ( var_3._id_0165 == "flipTrigger" )
            {
                self._id_3D79 = var_3;
                var_4 = self.origin + self._id_79E8["useLocationOffset"];
                self._id_3D79 _meth_8660( 1, var_4 );
                self._id_1D4F = _id_04D1::_id_2837( "neutral", self._id_3D79, [], ( 0, 0, 32 ), 1 );
                self._id_1D4F _id_04D1::_id_8A5A( self._id_79E8["flipTime"] );
                self._id_1D4F _id_04D1::_id_8A59( &"FLIPPING_TURRET" );
                self._id_1D4F _id_04D1::_id_8A57( &"FLIP_TURRET" );
                self._id_1D4F _id_04D1::_id_0C30( "any" );
                self._id_1D4F._id_6BBF = ::_id_6BC4;
                self._id_1D4F._id_1F84 = ::_id_2982;
                self._id_1D4F._id_113F = 0;
                self._id_1D4F._id_A23E = 6;
                self._id_1D4F._id_9EDD = self;
                var_3 _id_52BB( self );
            }

            continue;
        }

        if ( var_3.classname == "script_model" )
        {
            self._id_A21B = var_3;
            self._id_A21B _id_52BB( self );
        }
    }

    self._id_0E9E = spawn( "script_model", self.origin );
    self._id_0E9E.angles = self.angles;

    if ( isdefined( self._id_3D73 ) )
    {
        self._id_0E9E._id_92F0 = self._id_92F0;
        self._id_0E9E._id_92B8 = self._id_92B8;
        self._id_0E9E._id_3D73 = self._id_3D73;
        self._id_0E9E._id_3D6E = self._id_3D6E;
        self._id_0E9E thread _id_3D78( self );
    }

    self._id_0E9E setmodel( self._id_79E8["objectiveModel"] );

    if ( isdefined( self._id_79E8["inactiveIdleAnimName"] ) )
        self._id_0E9E _meth_8276( self._id_79E8["inactiveIdleAnimName"], "turret_anim" );

    if ( isdefined( self._id_79E8["clipParts"] ) )
    {
        foreach ( var_7 in self._id_79E8["clipParts"] )
            self._id_0E9E _meth_8050( var_7 );
    }

    self._id_0E9E._id_9EDD = self;

    if ( var_0 )
        thread _id_3668( 0.1 );

    _id_0502::_id_1D3A( self, var_0 );
}

_id_2982( var_0 )
{
    if ( isdefined( var_0 ) && isdefined( var_0._id_2016 ) )
        return 0;

    return 1;
}

_id_9F8C()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "turretownerchange" );
        _id_3D7A();
    }
}

_id_52BB( var_0 )
{
    if ( !isdefined( self.target ) )
        return;

    if ( !isdefined( self.angles ) )
        self.angles = ( 0, 0, 0 );

    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    self._id_92F0 = self.origin;
    self._id_92B8 = self.angles;
    self._id_92D1 = self._id_92F0;
    self._id_92D0 = self._id_92B8;

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3.angles ) )
            var_3.angles = ( 0, 0, 0 );

        switch ( var_3._id_0165 )
        {
            case "origin":
                self._id_92D1 = var_3.origin;
                self._id_92D0 = var_3.angles;
                break;
            case "flip":
                self._id_3D73 = var_3.origin;
                self._id_3D6E = var_3.angles;
                break;
        }
    }

    if ( !isdefined( self._id_92B8 ) )
        self._id_92B8 = ( 0, 0, 0 );

    if ( !isdefined( self._id_92D0 ) )
        self._id_92D0 = ( 0, 0, 0 );

    if ( isdefined( self._id_3D73 ) )
    {
        var_5 = _func_111( self._id_3D73, self._id_3D6E, self._id_92D1, self._id_92D0, self.origin, self.angles );
        self._id_3D73 = var_5["origin"];
        self._id_3D6E = var_5["angles"];
        thread _id_3D78( var_0 );
    }
}

_id_3D7A()
{
    var_0 = self._id_3D79;

    if ( !isdefined( var_0 ) )
        return;

    if ( self._id_1D3C || isdefined( self _meth_80E2() ) )
        var_0 _meth_80B3();
    else
        var_0 makeusable();
}

_id_3D78( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_0 waittill( "flip" );
        self.origin = self._id_3D73;
        self.angles = self._id_3D6E;
        var_0 waittill( "flip" );
        self.origin = self._id_92F0;
        self.angles = self._id_92B8;
    }
}

_id_6BC4( var_0 )
{
    self._id_9EDD notify( "flip" );
}

_id_3668( var_0 )
{
    wait( var_0 );
    self._id_1D3D = 1;
    thread _id_3667();
}

_id_9F78()
{
    self endon( "pauseBuildAnim" );
    self endon( "built" );

    for (;;)
    {
        self waittill( "turret_anim", var_0 );
        thread _id_9F79( var_0 );

        if ( var_0 == "end" )
            break;
    }
}

_id_9F79( var_0 )
{
    if ( common_scripts\utility::_id_9467( var_0, "snd_" ) )
    {
        var_1 = getsubstr( var_0, 4 );
        var_2 = strtok( var_1, ";" );
        var_3 = var_2[0];
        var_4 = var_2[1];
        var_5 = self.origin;

        if ( isdefined( var_4 ) )
            var_5 = self gettagorigin( var_4 );

        _id_04F3::_id_79CB( var_3, var_5 );
    }

    if ( var_0 == "show_piece_clip" )
    {
        if ( isdefined( self._id_9EDD._id_79E8["clipParts"] ) )
        {
            foreach ( var_7 in self._id_9EDD._id_79E8["clipParts"] )
                self _meth_8053( var_7 );
        }
    }

    if ( var_0 == "end" )
        self._id_9EDD._id_1D3D = 1;
}

_id_6ABB( var_0 )
{
    var_1 = self._id_A582[0];
    var_1 thread _id_9F7A( var_0 );
    var_1._id_0E9E _id_0502::_id_793D( "drop" );
    var_1._id_1D3C = 1;
    var_1 _id_3D7A();
}

_id_6AF8( var_0, var_1, var_2 )
{
    var_3 = self._id_A582[0];

    if ( !var_2 )
    {
        var_3 thread _id_9F7B();
        var_3._id_0E9E _id_0502::_id_793D();
    }

    var_3._id_1D3C = 0;
    var_3 _id_3D7A();
}

_id_9F85()
{
    var_0 = "buildable_mg42_handle";
    var_1 = "tag_barrel";
    _id_04F3::_id_79CF( var_0, self, var_1 );
}

_id_9F7A( var_0 )
{
    var_0 endon( "disconnect" );

    if ( !isdefined( self._id_79E8["buildAnimName"] ) )
        return;

    self._id_0E9E endon( "pauseBuildAnim" );

    while ( isdefined( self._id_1D4F._id_A248 ) && var_0 getcurrentweapon() != self._id_1D4F._id_A248 )
        waitframe();

    var_1 = _func_065( self._id_79E8["buildAnimRef"] );
    var_2 = self._id_1D4F._id_28D5 / self._id_1D4F._id_A23F;
    var_3 = var_1 / ( self._id_1D4F._id_A23F / 1000 );

    if ( isdefined( var_0 ) && var_0 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
        var_3 = var_3 * var_0._id_696D;

    self._id_0E9E _meth_8276( self._id_79E8["buildAnimName"], "turret_anim", var_2 * var_1, var_3, 1 );
    self._id_0E9E thread _id_9F78();
    self._id_0E9E thread _id_9F85();
}

_id_9F7B()
{
    if ( isdefined( self._id_79E8["clipParts"] ) )
    {
        foreach ( var_1 in self._id_79E8["clipParts"] )
            self._id_0E9E _meth_8050( var_1 );
    }

    if ( !isdefined( self._id_79E8["inactiveIdleAnimName"] ) )
        return;

    self._id_0E9E notify( "pauseBuildAnim" );
    self._id_0E9E _meth_8276( self._id_79E8["inactiveIdleAnimName"], "turret_anim", undefined, undefined, 1 );
    self._id_0E9E thread _id_9F85();
}

_id_3667( var_0 )
{
    if ( isdefined( self._id_79E8["buildAnimName"] ) )
    {
        while ( !self._id_1D3D )
            waitframe();
    }

    if ( isdefined( self._id_A21B ) )
        self._id_A21B _id_0502::_id_7997();

    self _meth_805B();
    self._id_0E9E _id_0502::_id_7997();
    self _meth_85AA();
    self makeusable();
    self _meth_82C3( 1 );
    self _meth_8131();
    thread maps\mp\gametypes\_damage::_id_8676( 4, "raid_buildable", ::_id_35F3, _id_0502::_id_1D38, 0 );
    self._id_006A = 0;
    self._id_566B = 1;
    self._id_2599 = 1;
    _id_0502::_id_7D5C( self );
    self._id_1F89 _meth_80B3();
    self._id_1D4F notify( "disabled" );
    waitframe();
    self._id_1D4F _id_04D1::_id_2D58();
    self._id_1D4F = undefined;
    self._id_0E9E notify( "built" );
    _id_0502::_id_1D3B( self._id_566B );
}

_id_6BC1( var_0 )
{
    var_1 = self._id_A582[0];
    var_1 thread _id_3667( var_0 );

    if ( _id_0502::_id_21AC( var_1, var_0 ) )
        _id_0502::_id_7922( var_0 );

    _id_0506::_id_166E( var_0, "turret_repaired" );
}

_id_35F3( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isplayer( var_0 ) )
    {
        _id_0506::_id_166E( var_0, "turret_disabled" );

        if ( _id_0502::_id_21AC( self, var_0 ) )
            _id_0502::_id_7923( var_0 );
    }

    thread _id_2DDE();
}

_id_2DDE()
{
    while ( isdefined( self._id_1D4F ) )
        waitframe();

    self notify( "turret_destroyed" );
    self _meth_85A9( 0, 0 );
    self._id_1D3D = 0;
    self _meth_80B3();
    self _meth_805C();

    if ( isdefined( self._id_A21B ) )
        self._id_A21B _id_0502::_id_79C6();

    self _meth_82C3( 0 );
    self _meth_849F( 0 );
    self.damagecallback = undefined;
    self._id_566B = 0;

    if ( isdefined( self _meth_80E2() ) )
        self _meth_80E2() _meth_85E9();

    self._id_0E9E _id_0502::_id_79C6();

    if ( isdefined( self._id_79E8["clipParts"] ) )
    {
        foreach ( var_1 in self._id_79E8["clipParts"] )
            self._id_0E9E _meth_8050( var_1 );
    }

    if ( isdefined( self._id_79E8["inactiveIdleAnimName"] ) )
        self._id_0E9E _meth_8276( self._id_79E8["inactiveIdleAnimName"], "turret_anim" );

    if ( isdefined( self._id_79E8["constructTime"] ) )
    {
        self._id_1F89 makeusable();
        self._id_1D4F = _id_04D1::_id_2837( "neutral", self._id_1F89, [ self ], ( 0, 0, 32 ), 1 );
        self._id_1D4F _id_04D1::_id_8A5A( self._id_79E8["constructTime"] );
        self._id_1D4F _id_04D1::_id_8A59( &"RAIDS_USING_CONSTRUCT" );
        self._id_1D4F _id_04D1::_id_8A57( &"RAIDS_USE_CONSTRUCT" );
        self._id_1D4F _id_04D1::_id_0C30( "any" );
        self._id_1D4F._id_6BBF = ::_id_6BC1;
        self._id_1D4F._id_6ABC = ::_id_6ABB;
        self._id_1D4F._id_6AFA = ::_id_6AF8;
        self._id_1D4F._id_A248 = "war_wrench_assemble_mp";
        self._id_1D4F._id_A23C = 0;
        self._id_1D4F._id_502A = "raidConstruct";
        self._id_1D4F._id_A23E = 6;
        self._id_1D4F._id_113F = 0;
        self._id_1D4F._id_7894 = 1;
    }

    _id_04F3::_id_79CF( "mp_war_bomb_explo", self._id_0E9E, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "turret_destruction" ), self._id_0E9E, "tag_origin" );
    _id_0502::_id_1D3B( self._id_566B );
}
