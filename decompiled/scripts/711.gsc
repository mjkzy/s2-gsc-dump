// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("player");

_id_885A()
{
    level._id_80C5["player_world_body"]["player_cover_flip_vb"] = %player_cover_flip_vb;
    level._id_80C5["player_world_body"]["player_cover_pull_vb"] = %player_cover_pull_vb;
}

main()
{
    level._id_50C2 = [ "ger_oil_lamp_01_a_physics", "water_pitcher_enamel_01_white_physics", "cob_chamberpot_01_physics", "ndy_bottle_alcohol_02_physics", "ndy_bottle_alcohol_03_physics", "ndy_bottle_alcohol_04_physics" ];
    _id_7650();
    _id_885A();
    thread _id_50C0();
    _id_0321::_id_0930( "improvised_cover", &"PLAYER_VEHICLES_TURRETS_IMPROVISED_COVER" );
}

_id_7650()
{
    foreach ( var_1 in level._id_50C2 )
        precachemodel( var_1 );

    precachemodel( "ger_infantrya_org2" );
    level._effect["cover_flip_fx"] = loadfx( "vfx/dust/zombie_spawn_dust" );
}

_id_50C0()
{
    level._id_50C3 = [];
    level._id_50C3 = getentarray( "improvised_cover", "script_noteworthy" );

    foreach ( var_1 in level._id_50C3 )
        var_1 thread _id_50C1();
}

_id_50C1()
{
    self endon( "improvised_cover_begin" );
    self._id_A955 = common_scripts\utility::_id_44BD( self.target, "targetname" );
    var_0 = getentarray( self._id_A955.target, "targetname" );
    var_1 = _func_0B5( self._id_A955.target, "targetname" );

    if ( isdefined( var_1 ) )
    {
        self._id_0B5C = var_1;
        self._id_0B79 = _func_0B5( self._id_0B5C.target, "targetname" );
        self._id_0B5B = _func_0B5( self._id_0B79.target, "targetname" );
        self._id_0B5A = _func_0B5( self._id_0B5B.target, "targetname" );
    }

    foreach ( var_3 in var_0 )
    {
        if ( isdefined( var_3._id_0165 ) )
        {
            if ( var_3._id_0165 == "default_interact_brush" )
            {
                self._id_2BCC = var_3;
                continue;
            }

            if ( var_3._id_0165 == "after_pull_interact_brush" )
            {
                self._id_0A3F = var_3;
                continue;
            }

            if ( var_3._id_0165 == "after_kick_interact_brush" )
            {
                self._id_0A35 = var_3;
                continue;
            }

            if ( var_3._id_0165 == "default_mantle" )
            {
                self._id_2BCD = var_3;
                continue;
            }

            if ( var_3._id_0165 == "interact_volume" )
            {
                self._id_53FD = var_3;
                continue;
            }

            if ( var_3._id_0165 == "explosion_org" )
            {
                self._id_3951 = var_3;
                continue;
            }

            if ( var_3._id_0165 == "explosion_org_ai" )
            {
                self._id_3952 = var_3;
                continue;
            }

            if ( issubstr( var_3._id_0165, "material" ) )
            {
                var_4 = strtok( var_3._id_0165, "_" );
                self._id_603E = var_4[1];
            }
        }
    }

    var_6 = 0;
    var_7 = 0;
    self._id_825E = 0;

    if ( isdefined( self._id_8260 ) )
    {
        var_4 = strtok( self._id_8260, " " );

        for ( var_8 = 0; var_8 < var_4.size; var_8++ )
        {
            switch ( var_4[var_8] )
            {
                case "kick":
                    var_6 = 1;
                    break;
                case "pull":
                    var_7 = 1;
                    break;
                default:
                    break;
            }
        }
    }

    if ( 0 || self._id_825E )
        self._id_9594 = _id_8FFA();

    self._id_2BCC _meth_82C1();
    self._id_2BCC _meth_805F();

    if ( isdefined( self._id_0A3F ) )
    {
        self._id_0A3F _meth_82C2();
        self._id_0A3F _meth_8060();
    }

    if ( isdefined( self._id_0A35 ) )
    {
        self._id_0A35 _meth_82C2();
        self._id_0A35 _meth_8060();
    }

    if ( isdefined( self._id_0B5A ) )
        self._id_0B5A _meth_8063( 1, "all" );

    if ( isdefined( self._id_0B5B ) )
        self._id_0B5B _meth_8063( 0, "all" );

    if ( isdefined( self._id_0B5C ) )
        self._id_0B5C _meth_8063( 0, "all" );

    if ( isdefined( self._id_0B79 ) )
        self._id_0B79 _meth_8063( 0, "all" );

    if ( 0 || 1 )
        self._id_26FA = "player_cover_flip_vb";
    else if ( 0 )
        self._id_26FA = "player_cover_pull_vb";
    else if ( var_6 )
        self._id_26FA = "player_cover_flip_vb";
    else if ( var_7 )
        self._id_26FA = "player_cover_pull_vb";
    else if ( _func_0A3( 100 ) > 50 )
        self._id_26FA = "player_cover_pull_vb";
    else
        self._id_26FA = "player_cover_flip_vb";

    if ( self._id_26FA == "player_cover_flip_vb" )
    {
        if ( !isdefined( self._id_0A35 ) )
        {

        }
    }
    else if ( self._id_26FA == "player_cover_pull_vb" )
    {
        if ( !isdefined( self._id_0A3F ) )
        {

        }
    }

    var_9 = self._id_A955.origin;
    var_10 = bullettrace( self.origin + ( 0, 0, 10 ), self.origin - ( 0, 0, 20 ), 0, self, 0, 0, 0, 0 );
    self._id_019C = _id_435B( var_10["surfacetype"] );
    self._id_603E = _id_435B( self._id_603E );
    self._id_3D74 = 0;

    if ( isdefined( self._id_819A ) )
        common_scripts\utility::_id_3C9F( self._id_819A );

    self.health = 999999;

    if ( 1 )
        self._id_A955 _id_02E9::_id_0956( var_9, undefined, "melee", self._id_53FD, 42, undefined, undefined, undefined, "hide_button", 300, undefined, undefined, undefined, undefined, 0, undefined, undefined, 0, [ self ], ::_id_1F15, self );
    else
        self._id_A955 _id_02E9::_id_0956( var_9, undefined, "use", self._id_53FD, 42, undefined, undefined, undefined, "hide_button", 300 );

    if ( !self._id_3D74 )
    {
        if ( isdefined( self._id_3951 ) )
        {
            var_11 = 0.45;

            if ( 1 )
                var_11 = 0.1;

            common_scripts\utility::_id_6754( var_11, ::_func_175, self._id_3951.origin, 150, 80, 1, 1, 0 );
        }

        thread _id_73CB();
    }
}

_id_1F15( var_0 )
{
    if ( level.player _meth_8128() )
        return 0;

    if ( level.player _meth_833B() )
        return 0;

    if ( !level.player istouching( var_0._id_53FD ) )
        return 0;

    if ( !common_scripts\utility::within_fov( level.player getvieworigin(), level.player getplayerangles(), var_0._id_A955.origin, _func_0A7( 50 ) ) )
        return 0;

    return 1;
}

_id_435B( var_0 )
{
    if ( !isdefined( var_0 ) )
        return "wood";

    if ( issubstr( var_0, "metal" ) )
        return "metal";

    if ( issubstr( var_0, "rock" ) || issubstr( var_0, "asphalt" ) || issubstr( var_0, "concrete" ) || issubstr( var_0, "brick" ) )
        return "concrete";

    if ( issubstr( var_0, "grass" ) || issubstr( var_0, "foliage" ) )
        return "foliage";

    if ( issubstr( var_0, "wood" ) )
        return "wood";

    if ( issubstr( var_0, "mud" ) || issubstr( var_0, "dirt" ) || issubstr( var_0, "sand" ) )
        return "dirt";

    return "dirt";
}

_id_8FFA()
{
    var_0 = _func_0A4( 0, 4 );
    var_1 = [];
    var_2 = [];
    var_3 = spawnstruct();
    var_3._id_AACB = -0.75;
    var_3._id_AAE5 = -0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = -0.75;
    var_3._id_AAE5 = 0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = 0.75;
    var_3._id_AAE5 = -0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = 0.75;
    var_3._id_AAE5 = 0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = 0.0;
    var_3._id_AAE5 = 0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = 0.0;
    var_3._id_AAE5 = -0.75;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = -0.5;
    var_3._id_AAE5 = 0.0;
    var_2[var_2.size] = var_3;
    var_3 = spawnstruct();
    var_3._id_AACB = 0.5;
    var_3._id_AAE5 = 0.0;
    var_2[var_2.size] = var_3;

    for ( var_4 = 0; var_4 < var_0; var_4++ )
    {
        var_5 = _func_0A4( 0, level._id_50C2.size );
        var_6 = undefined;
        var_7 = 0;

        while ( !isdefined( var_6 ) )
        {
            var_8 = _func_0A4( 0, var_2.size );

            if ( !isdefined( var_2[var_8]._id_95D9 ) )
            {
                var_6 = var_2[var_8];
                var_2[var_8]._id_95D9 = 1;
                break;
            }

            var_7++;

            if ( var_7 >= var_2.size )
                break;

            waitframe();
        }

        if ( isdefined( var_6 ) )
            var_9 = self _meth_8549( var_6._id_AACB + _func_0A5( -0.15, 0.15 ), var_6._id_AAE5 + _func_0A5( -0.15, 0.15 ), 1.0 );
        else
            var_9 = self _meth_8549( _func_0A5( -0.8, 0.8 ), _func_0A5( -0.8, 0.8 ), 1.0 );

        var_10 = spawn( "script_model", var_9 );
        var_10 setmodel( level._id_50C2[var_5] );
        var_10.angles = var_10.angles + ( 0, _func_0A5( 0, 360 ), 0 );
        var_1[var_1.size] = var_10;
    }

    return var_1;
}

_id_08B8()
{
    common_scripts\utility::_id_9DA3();
}

_id_74C7( var_0 )
{
    self endon( "cover_flip_end" );
    var_1 = common_scripts\utility::_id_8FFC();
    wait( var_0 );
    _func_147( common_scripts\utility::_id_44F5( "cover_flip_fx" ), var_1, "tag_origin" );
}

#using_animtree("generic_human");

_id_73CB()
{
    self._id_3D74 = 1;
    self._id_A955 _id_02E9::_id_7CAD();

    if ( self._id_26FA == "player_cover_flip_vb" )
        _id_0363::_id_8D74( "aud_start_cover_kick", self._id_019C, self._id_603E );

    if ( self._id_26FA == "player_cover_pull_vb" )
        _id_0363::_id_8D74( "aud_start_cover_pull", self._id_019C, self._id_603E );

    self notify( "improvised_cover_begin" );
    var_0 = self._id_0B5A.origin;
    var_0 = ( var_0[0], var_0[1], self.origin[2] );
    var_1 = spawn( "script_model", var_0 );
    var_2 = "ger_infantrya_org2";
    var_1 setmodel( var_2 );
    var_1 _meth_810F( #animtree );
    var_1 _meth_805C();
    var_1 _meth_82C2();
    var_3 = var_0 - self.origin;
    var_1.origin = var_0 - 2 * var_3;
    var_1.angles = self._id_0B5A.angles + ( 0, 180, 0 );
    var_4 = %s2_table_flip_vm;
    var_5 = _func_067( var_4, "cover_end_flip" );
    var_1 _meth_8146( var_4, 1, 0, 1.5, 0 );
    var_6 = 0.3;

    if ( 1 )
        var_6 = 0.1;

    if ( 0 )
    {
        if ( self._id_26FA == "player_cover_flip_vb" )
            level.player _meth_84C2( "player_cover_flip_vm", 0.0, 0.2 );

        if ( self._id_26FA == "player_cover_pull_vb" )
            level.player _meth_84C2( "player_cover_pull_vm", 0.0, 0.2 );
    }

    self _meth_8055( var_1, "TAG_INHAND", ( 0, 0, 0 ), ( 0, 90, 0 ), 0 );

    if ( 0 || self._id_825E )
        thread _id_2CB0( level.player, self._id_26FA );

    thread _id_74C7( 0.2 );

    if ( isdefined( self._id_2BCC ) )
        self._id_2BCC _meth_82C2();

    if ( self._id_26FA == "player_cover_flip_vb" && isdefined( self._id_0A35 ) )
        self._id_0A35 _meth_82C1();
    else if ( self._id_26FA == "player_cover_pull_vb" && isdefined( self._id_0A3F ) )
        self._id_0A3F _meth_82C1();

    wait( var_5[0] );

    if ( isdefined( self._id_0B5A ) )
        self._id_0B5A _meth_8063( 0, "all" );

    if ( self._id_26FA == "player_cover_flip_vb" )
    {
        if ( isdefined( self._id_0B5B ) )
            self._id_0B5B _meth_8063( 0, "all" );

        if ( isdefined( self._id_0B79 ) )
            self._id_0B79 _meth_8063( 1, "all" );

        if ( isdefined( self._id_0B5C ) )
            self._id_0B5C _meth_8063( 0, "all" );
    }
    else if ( self._id_26FA == "player_cover_pull_vb" )
    {
        if ( isdefined( self._id_0B5B ) )
            self._id_0B5B _meth_8063( 1, "all" );

        if ( isdefined( self._id_0B79 ) )
            self._id_0B79 _meth_8063( 0, "all" );

        if ( isdefined( self._id_0B5C ) && 0 )
            self._id_0B5C _meth_8063( 1, "all" );
    }

    if ( isdefined( self._id_2BCD ) )
        self._id_2BCD delete();

    if ( isdefined( self._id_2BCC ) )
        self._id_2BCC _meth_8060();

    if ( self._id_26FA == "player_cover_flip_vb" && isdefined( self._id_0A35 ) )
        self._id_0A35 _meth_805F();
    else if ( self._id_26FA == "player_cover_pull_vb" && isdefined( self._id_0A3F ) )
        self._id_0A3F _meth_805F();

    var_1 delete();
    level.player _id_02FA::_id_898A();
    level.player _meth_848C();
    level.player _meth_8057();
}

_id_0A7B()
{
    self endon( "killanimscript" );
    self._id_00E0 = 1;
    self _meth_818D( "noclip" );
    self _meth_818E( "face angle", self._id_26FC._id_0B5A.angles[1] );
    self._id_26FC._id_A955 notify( "hide_button", 1 );
    self._id_26FC thread _id_74C7( 0.6 );
    var_0 = "exposed_table_flip";
    var_1 = spawn( "script_model", self.origin );
    var_2 = self _meth_83BE();
    var_1 setmodel( var_2 );
    var_1 attach( self.headmodel, "", 1 );
    var_1 _meth_810F( self._id_0E8E );
    var_1 _meth_805C();
    var_1 _meth_82C2();
    var_1.origin = self.origin;
    var_1.angles = self.angles;
    var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_0 );
    var_4 = _func_067( var_3, "cover_start_flip" );
    var_5 = _func_067( var_3, "cover_end_flip" );
    var_6 = _func_083( var_3, 0, var_5[0] );
    var_1 _meth_8146( var_3, 1, 0, 0, 0 );
    var_1 _meth_8111( var_3, var_5[0] );
    var_1.origin = var_1.origin + _func_112( var_6, var_1.angles );
    self._id_26FC._id_2426 = var_1 gettagorigin( "TAG_INHAND" );
    self._id_26FC._id_2425 = _func_110( var_1 _meth_8181( "TAG_INHAND" ), ( 0, -90, 0 ) );
    var_1 delete();
    self._id_26FC._id_3D6B = var_5[0] - var_4[0];
    animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A88 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
    animscripts\shg_asm\asm_interface::_id_107D( var_0 );
    var_7 = animscripts\shg_asm\soldier\common\shared::_id_4249( self._id_26FC._id_0B5B );
    animscripts\shg_asm\soldier\common\shared::_id_5C9E( self._id_26FC._id_0B5A, var_7, 0.2, 0 );
    animscripts\shg_asm\asm_interface::_id_107A( "cover_start_flip" );

    if ( 0 || self._id_26FC._id_825E )
        self._id_26FC thread _id_2CB0( self, "player_cover_flip_vb" );

    self._id_26FC._id_3D6C = gettime();
    var_8 = self;
    var_8 _id_0363::_id_8D74( "aud_start_cover_kick_ai", self._id_26FC._id_019C, self._id_26FC._id_603E );

    if ( isdefined( self._id_26FC._id_3952 ) )
        common_scripts\utility::_id_6754( 0.15, ::_func_175, self._id_26FC._id_3952.origin, 150, 80, 1, 1, 0 );

    self._id_26FC._id_4DD2 = 1;
    self._id_26FC._id_3D74 = 1;
    self._id_26FC._id_A955 _id_02E9::_id_7CAD();
    self._id_26FC _meth_8055( self, "TAG_INHAND", ( 0, 0, 0 ), ( 0, -90, 0 ) );
    animscripts\shg_asm\asm_interface::_id_107A( "cover_end_flip" );
    self._id_26FC._id_4DCE = 1;
    self._id_26FC _meth_8057();
    animscripts\shg_asm\soldier\common\shared::_id_5C9E( self._id_26FC._id_0B5B, var_7, 0.2, 0 );
    animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    _id_8403();
}

_id_8403()
{
    if ( isdefined( self._id_26FC._id_0B5A ) )
        self._id_26FC._id_0B5A _meth_8063( 0, "all" );

    if ( isdefined( self._id_26FC._id_0B5B ) )
    {
        self._id_26FC._id_0B5B _meth_8063( 1, "all" );
        thread _id_A94D( self._id_26FC, self._id_26FC._id_0B5B );
        self _meth_81A1( self._id_26FC._id_0B5B );
    }

    if ( isdefined( self._id_26FC._id_0B79 ) )
        self._id_26FC._id_0B79 _meth_8063( 0, "all" );

    if ( isdefined( self._id_26FC._id_0B5C ) && 0 )
    {
        self._id_26FC._id_0B5C _meth_8063( 1, "all" );
        thread _id_A94D( self._id_26FC, self._id_26FC._id_0B5C );
    }

    if ( isdefined( self._id_26FC._id_2BCC ) )
    {
        self._id_26FC._id_2BCC _meth_82C2();
        self._id_26FC._id_2BCC _meth_8060();
    }

    if ( isdefined( self._id_26FC._id_0A3F ) )
    {
        self._id_26FC._id_0A3F _meth_82C1();
        self._id_26FC._id_0A3F _meth_805F();
    }

    if ( isdefined( self._id_26FC._id_2BCD ) )
        self._id_26FC._id_2BCD delete();

    self._id_26FC._id_855F = 1;
}

_id_6A88()
{
    self _meth_818D( "noclip" );
    self _meth_818E( "face angle", self._id_26FC._id_0B5A.angles[1] );
}

_id_A94D( var_0, var_1 )
{
    if ( var_0 _meth_8687() )
    {
        for (;;)
        {
            if ( var_0 _meth_8672() > 0.5 )
                break;

            waitframe();
        }

        wait 1;
        var_1 _meth_8063( 0, "all" );
    }
}

_id_0A7C()
{
    animscripts\shg_asm\asm_interface::_id_103B();
    self._id_00E0 = 0;

    if ( self._id_26FC _meth_806F() )
        self._id_26FC _meth_8057();

    if ( !isdefined( self._id_26FC._id_4DD2 ) || isdefined( self._id_26FC._id_4DD2 ) && !self._id_26FC._id_4DD2 )
    {
        self._id_26FC notify( "cover_flip_end" );

        if ( self._id_26FC._id_A955 _id_02E9::_id_7395() )
            self._id_26FC._id_A955 notify( "hide_button", 0 );
    }
    else if ( !isdefined( self._id_26FC._id_4DCE ) || isdefined( self._id_26FC._id_4DCE ) && !self._id_26FC._id_4DCE )
        self._id_26FC thread _id_5C89( self._id_26FC._id_2426, self._id_26FC._id_2425, max( 0.1, 0.1 + self._id_26FC._id_3D6B - ( gettime() - self._id_26FC._id_3D6C ) / 1000 ) );

    if ( isdefined( self._id_26FC._id_4DD2 ) && self._id_26FC._id_4DD2 && ( !isdefined( self._id_26FC._id_855F ) || !self._id_26FC._id_855F ) )
        _id_8403();
}

_id_5C89( var_0, var_1, var_2 )
{
    var_3 = 0.05;
    var_4 = 0;

    while ( var_4 <= var_2 )
    {
        var_4 = var_4 + var_3;
        var_5 = _func_0AF( var_4 / var_2, 1 );
        var_6 = _func_10A( self.origin, var_0, var_5 );
        var_7 = _func_10B( self.angles, var_1, var_5 );
        self.origin = var_6;
        self.angles = var_7;
        wait( var_3 );
    }
}

_id_2CB0( var_0, var_1 )
{
    self endon( "cover_flip_end" );

    if ( 0 )
    {
        if ( var_1 == "player_cover_flip_vb" )
            wait 0.2;
        else
            wait 0.2;
    }

    var_2 = var_0.angles;
    var_3 = vectornormalize( anglestoforward( var_2 ) );

    if ( var_1 == "player_cover_pull_vb" )
        var_3 = var_3 * -1.0;

    for ( var_4 = 0; var_4 < self._id_9594.size; var_4++ )
    {
        var_5 = var_3 * _func_0A5( 60000, 70000 );
        var_6 = var_5[0];
        var_7 = var_5[1];
        var_8 = 0;

        if ( var_1 == "player_cover_flip_vb" )
            var_8 = _func_0A5( 30000, 45000 );
        else
            var_8 = _func_0A5( 18000, 22000 );

        var_9 = ( var_6, var_7, var_8 );
        var_10 = self._id_9594[var_4];
        var_11 = var_10.origin;
        var_10 _meth_82C5( var_11, ( var_6, var_7, var_8 ) );
        var_10 thread _id_2CF1();
    }
}

_id_2CF1()
{
    wait 60;

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        if ( distancesquared( self.origin, level.player.origin ) > 262144 )
            break;

        wait 30;
    }

    self delete();
}
