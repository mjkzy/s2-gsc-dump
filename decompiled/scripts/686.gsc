// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6826( var_0, var_1, var_2 )
{
    self._id_3385 = var_0;
    self._id_3384 = var_1;
    self._id_3383 = var_2;
}

_id_682D( var_0, var_1 )
{
    var_2 = "TAG_WEAPON_LEFT";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    self._id_95B2 = var_2;
    self._id_5DAD = var_0;
    var_0 _meth_805C();
}

_id_682C( var_0 )
{
    self._id_5DAD.origin = var_0 gettagorigin( self._id_95B2 );
    self._id_5DAD.angles = var_0 _meth_8181( self._id_95B2 );
    self._id_5DAD _meth_8055( var_0, self._id_95B2 );
    var_0._id_95B2 = self._id_95B2;
    var_0._id_5DAD = self._id_5DAD;
    var_0._id_5DAD _meth_805B();
    var_0._id_01D0 = undefined;
}

_id_683B( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
        var_0 setmodel( var_2 );
    else
        var_0 setmodel( var_1.model );

    if ( isdefined( var_1.headmodel ) )
        var_0 attach( var_1.headmodel, "", 1 );

    var_0.angles = var_1.angles;

    if ( 1 )
        var_0._id_A01E = var_1._id_A01E;

    var_0 _meth_810F( anim._id_32D4._id_681F );
    var_3 = anim._id_32D4._id_0EAB["prone_idle"];
    var_0 _meth_8584();
    var_0._id_3385 = var_1._id_3385;
    var_0._id_3384 = var_1._id_3384;
    var_0._id_3383 = var_1._id_3383;

    if ( isdefined( var_1._id_5DAD ) )
        _id_682C( var_0 );
    else
    {
        var_0._id_01D0 = var_1._id_01D0;
        var_0._id_95B1 = "tag_weapon_left";

        if ( isdefined( var_0._id_01D0 ) && var_0._id_01D0 != "none" )
        {
            var_4 = _func_041( var_0._id_01D0 );
            var_0 attach( var_4, var_0._id_95B1 );
        }
    }

    if ( isdefined( var_1._id_8206 ) && issubstr( var_1._id_8206, _id_02DC::_id_421D() ) )
    {
        [var_6, var_7] = _id_02DC::_id_421C( var_1._id_8206 );
        [var_9, var_10] = _id_02DC::_id_421F( var_1._id_8206 );

        if ( isdefined( var_6 ) && var_6 != var_1.model )
            var_0 setmodel( var_6 );

        if ( isdefined( var_9 ) && var_9 != var_1.headmodel )
            var_0 codescripts\character::_id_86A0( var_9 );

        var_0._id_6408 = var_1._id_8206;
    }

    var_11 = var_0 _id_44D3();

    if ( isdefined( var_11 ) )
        var_0.angles = var_11;
    else
        var_0.angles = var_1 _id_3304();

    if ( isdefined( var_1._id_6CB7 ) )
        var_0._id_6CB7 = var_1._id_6CB7;
    else
        var_0._id_6CB7 = 0;

    if ( isdefined( var_1._id_3333 ) )
        var_0._id_3333 = var_1._id_3333;

    if ( isdefined( var_0._id_3333 ) )
    {
        var_0._id_3333._id_18A8 = var_0;
        var_0._id_3333 thread _id_53FA( var_0 );
    }

    var_0._id_A01E = var_1._id_A01E;
    var_0._id_01D0 = var_1._id_01D0;
    var_0.headmodel = var_1.headmodel;
    var_0._id_3348 = var_1._id_3348;
    var_0._id_3390 = var_1._id_3390;
    var_0._id_3352 = var_1._id_3352;

    if ( common_scripts\utility::_id_562E( var_0._id_3348 ) )
    {
        var_0._id_4B26 = var_1._id_4B26;
        var_0._id_4B27 = var_1._id_4B27;

        if ( !isdefined( level._id_3310 ) )
            level._id_3310 = [];

        level._id_3310 = common_scripts\utility::_id_0F73( level._id_3310, [ var_0 ] );
    }
}

_id_6839( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        var_1 = self _meth_81BE( var_0, "right", 5 );
        waitframe();
        self._id_01D0 = "none";
        waitframe();
    }
    else
        self._id_01D0 = "m1garand_sp";
}

#using_animtree("generic_human");

_id_683A( var_0, var_1, var_2, var_3 )
{
    var_4 = common_scripts\utility::_id_8FFC();
    var_5 = undefined;
    var_6 = undefined;

    if ( isdefined( var_3 ) )
        var_6 = self.model;

    if ( isdefined( var_1 ) )
    {
        var_5 = var_1 _meth_8045();
        var_5.origin = self.origin;
        var_5 _meth_8134( "allies", 0 );
        var_5 _meth_8173( "dragged_bodies" );
        var_5._id_00CE = 1;

        if ( issubstr( self.model, "usa" ) )
            _id_6839( var_3 );

        var_5._id_30BC = 1;
    }
    else if ( _func_388( self ) )
    {
        var_5 = self;
        var_5._id_3348 = 1;
    }
    else
    {
        var_5 = spawn( "script_model", self.origin );
        _id_6839( var_3 );
        var_5._id_30BC = 1;
    }

    if ( isdefined( self._id_8206 ) && issubstr( self._id_8206, _id_02DC::_id_421D() ) )
        var_5._id_6408 = self._id_8206;

    if ( isdefined( var_5 ) && var_5 != self )
    {
        var_5._id_0F48 = self._id_0F48;
        _id_683B( var_5, self, var_6 );
        var_5 _meth_813E( %drag_injured_knockdown_guy, 1, 0.2, 1 );
        self notify( "drag_body_spawned", var_5 );
        self delete();
        wait( _func_065( %drag_injured_knockdown_guy ) );
        var_5 _meth_813D( %root, 0.2 );
        var_5 _meth_813E( anim._id_32D4._id_0EAB["idle"], 1, 0.2, 1 );
        var_5._id_A5D9 = randomint( 3 );
        var_5 thread _id_70F2();
    }

    if ( isdefined( var_2 ) )
        var_5._id_6CB7 = var_2;
    else
        var_5._id_6CB7 = 0;

    if ( isdefined( var_0 ) )
    {
        if ( _func_0C0( var_0 ) )
            var_5._id_6CC2 = var_0;
        else
            var_5._id_6CC2 = [ var_0 ];
    }

    var_4._id_18A8 = var_5;

    if ( common_scripts\utility::_id_562E( var_5._id_3348 ) )
        var_4 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_DRAG_CORPSE" );
    else
        var_4 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_DRAG" );

    var_4 thread _id_338A();
    var_4 thread _id_53FA( var_5 );
    var_5 _id_32D9();
    wait 0.2;
    var_5._id_3333 = var_4;
    return var_5;
}

_id_44D3()
{
    var_0 = common_scripts\utility::_id_46B7( "struct_drag_facing", "targetname" );

    if ( var_0.size > 0 )
    {
        var_1 = common_scripts\utility::_id_4461( self.origin, var_0 );

        if ( isdefined( var_1 ) )
        {
            if ( !isdefined( var_1.target ) )
                return var_1.angles + ( 0, 90, 0 );
            else
            {
                var_2 = common_scripts\utility::_id_46B5( var_1.target, "targetname" );
                self._id_36A9 = var_2;
                return vectortoangles( var_2.origin - var_1.origin ) + ( 0, 90, 0 );
            }
        }
    }
}

_id_338E( var_0, var_1 )
{
    self waittill( var_0 );
    self._id_3395 = 1;
    var_2 = _id_683A( var_1 );
    var_2 endon( "death" );
    thread _id_334F( var_2 );
    return var_2;
}

_id_334E( var_0 )
{
    self._id_3395 = 1;
    var_1 = _id_683A( var_0 );
    var_1 endon( "death" );
    thread _id_334F( var_1 );
    return var_1;
}

_id_338F( var_0, var_1, var_2 )
{
    self._id_3395 = 1;
    var_3 = var_1;

    if ( !isdefined( var_3 ) )
        var_3 = 0.4;

    for (;;)
    {
        common_scripts\utility::_id_A70A( "damage", "death" );

        if ( isdefined( self._id_0068 ) && self._id_0068 )
            continue;

        if ( _func_0A3( 1.0 ) < var_3 )
        {
            if ( _id_55A9( var_0 ) )
                break;
        }

        if ( !isalive( self ) )
        {
            self notify( "drag_body_spawned", undefined );
            return;
        }
    }

    var_4 = _id_683A( var_2 );
    var_4 endon( "death" );
    thread _id_334F( var_4 );
    return var_4;
}

_id_338D( var_0, var_1, var_2 )
{
    self._id_3395 = 1;
    self waittill( "death" );
    var_3 = var_1;

    if ( !isdefined( var_3 ) )
        var_3 = 0.4;

    if ( _func_0A3( 1.0 ) < var_3 )
        return;

    if ( _id_55A9( var_0 ) )
    {
        var_4 = _id_683A( var_2 );
        var_4 endon( "death" );
        thread _id_334F( var_4 );
        return var_4;
    }
    else
        self notify( "drag_body_spawned", undefined );
}

_id_338C()
{
    self._id_3395 = 1;
    var_0 = self getentitynumber();
    var_1 = self._id_A01E;
    var_2 = self.headmodel;
    self waittill( "death" );
    var_3 = undefined;

    while ( !isdefined( var_3 ) && isdefined( self ) )
    {
        waitframe();
        var_4 = _func_0CE();

        foreach ( var_6 in var_4 )
        {
            if ( var_6 getentitynumber() == var_0 )
            {
                var_3 = var_6;
                var_3._id_A01E = var_1;
                var_3._id_01D0 = "none";
                var_3.headmodel = var_2;
                break;
            }
        }
    }

    if ( isdefined( var_3 ) )
    {
        var_8 = var_3 _id_683A();
        var_8 endon( "death" );
        thread _id_334F( var_8 );
    }
}

_id_55A9( var_0 )
{
    var_1 = 0;

    if ( isdefined( var_0 ) )
    {
        if ( _func_0C0( var_0 ) )
        {
            foreach ( var_3 in var_0 )
            {
                if ( self istouching( var_3 ) )
                {
                    var_1 = 1;
                    break;
                }
            }
        }
        else if ( self istouching( var_0 ) )
            var_1 = 1;
    }
    else
        var_1 = 1;

    return var_1;
}

_id_30AA( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 _id_32D8();
    thread animscripts\shared::_id_70C6();
    var_0 _meth_8584();

    if ( var_1 )
    {
        level.player thread _id_730C();
        var_2 _id_0331::_id_A2D6( [ var_3, var_0 ], [ anim._id_32D4._id_0EAB["two_hand_letdown"], anim._id_32D4._id_0EAB["NPC_drag_fail_death"] ], undefined, var_4 );
        var_0 _meth_8028();
        var_0 thread _id_7884( anim._id_32D4._id_0EAB["NPC_two_hand_letdown"], anim._id_32D4._id_0EAB["NPC_drag_fail_death"], var_4 );
    }
    else
    {
        var_0 _meth_814D( "drag_death", anim._id_32D4._id_0EAB["NPC_drag_fail_death"] );
        var_0 thread animscripts\shared::_id_3222( "drag_death" );
    }

    if ( isdefined( var_0._id_3333 ) )
        var_0._id_3333 delete();
}

_id_334F( var_0 )
{
    if ( !isdefined( var_0._id_3357 ) && !common_scripts\utility::_id_562E( var_0._id_3348 ) )
        var_0 thread _id_3311( "pre_drag" );

    var_1 = "";

    for (;;)
    {
        [var_1, var_3] = var_0._id_3333 common_scripts\utility::_id_A70E( var_0._id_3333, "trigger", var_0, "drag_failed" );

        if ( var_1 == "drag_failed" )
        {
            if ( 1 && !isdefined( var_0._id_3357 ) )
                var_0 notify( "drag_save_morale_action", 0 );

            var_0 _id_30AA( var_0, 0 );
            return;
        }
        else if ( 1 && !isdefined( var_0._id_3357 ) )
            var_0 notify( "drag_save_morale_action", 1 );

        if ( isdefined( level.player _meth_83F2() ) )
            continue;

        if ( isdefined( var_0 _id_02DB::_id_A682( "drag", 0.11 ) ) )
            break;
    }

    if ( var_1 == "trigger" )
    {
        level.player._id_3349 = level.player.origin;
        level.player.drag_last_valid_rig_pos = level.player._id_3349;
    }

    if ( !isdefined( var_0._id_3357 ) )
        var_0 notify( "end_drag_timer" );

    level.player._id_293E = 1;
    var_4 = _id_87FA( var_0 );
    var_4 thread _id_330A( var_4._id_6688, var_4._id_830E );
}

_id_7696( var_0, var_1 )
{
    var_0 setmodel( level._id_80CD["player_world_body"] );
    var_0 _meth_810F( anim._id_32D4._id_7226 );
    var_1._id_3333 notify( "drag_usable" );
    var_1._id_3333 _meth_80B3();
}

_id_53FA( var_0 )
{
    self notify( "interact_cleanup" );
    self endon( "interact_cleanup" );
    var_0 waittill( "death" );

    if ( isdefined( self ) )
        self delete();
}

_id_338A()
{
    self notify( "drag_usable" );
    self endon( "drag_usable" );
    self endon( "death" );
    var_0 = 0;

    for (;;)
    {
        self makeusable();

        if ( isdefined( self._id_18A8 ) && gettime() >= var_0 )
        {
            self.origin = self._id_18A8 gettagorigin( "j_spine4" );
            self _meth_8055( self._id_18A8, "j_spine4" );
            var_0 = gettime() + 1000;
        }

        waitframe();
    }
}

_id_A26A( var_0 )
{
    var_0 endon( "death" );

    if ( !isdefined( level._id_335D ) )
    {
        level._id_335D = [];
        level thread _id_A26B();
    }

    level._id_335D[level._id_335D.size] = var_0;
    var_0 waittill( "drag_scene_validated", var_1 );
    return var_1;
}

_id_335A()
{
    if ( !isdefined( level._id_335C ) )
        level._id_335C = spawnstruct();

    if ( !isdefined( level._id_335B ) )
    {
        level._id_335B = spawn( "script_model", level.player.origin );
        level._id_335B setmodel( level._id_80CD["player_world_body"] );
        level._id_335B _meth_810F( anim._id_32D4._id_7226 );
        level._id_335B _meth_805C();
    }
}

_id_3359( var_0, var_1 )
{
    if ( isdefined( level._id_3359 ) && isdefined( level._id_3359[var_1] ) )
        return level._id_3359[var_1];

    _id_335A();
    level._id_335C.origin = ( 0, 0, 0 );
    level._id_335C.angles = ( 0, 0, 0 );
    level._id_335C _id_0331::_id_A2D4( [ level._id_335B ], [ var_0 ] );
    waitframe();
    var_2 = level._id_335B gettagorigin( "tag_camera" );
    var_3 = level._id_335B _meth_8181( "tag_camera" );
    var_3 = ( 0, var_3[1], 0 );
    var_4 = level._id_335C.origin - var_2;
    var_4 = _func_234( var_4, var_3 );
    var_5 = level._id_335C.origin + anglestoforward( level._id_335C.angles );
    var_5 = var_5 - var_2;
    var_5 = _func_234( var_5, var_3 );
    var_6 = vectortoangles( var_5 - var_4 );
    var_7 = [ var_4, var_6 ];

    if ( !isdefined( level._id_3359 ) )
        level._id_3359 = [];

    level._id_3359[var_1] = var_7;
    return var_7;
}

_id_A26B()
{
    for (;;)
    {
        if ( level._id_335D.size > 0 )
        {
            var_0 = level._id_335D[0];

            if ( isdefined( var_0 ) )
            {
                _id_335A();
                [var_3, var_4, var_5, var_6] = var_0 _id_0331::_id_40CD( "TAG_ORIGIN", undefined, level.player.origin, anim._id_32D4._id_0EAB["two_hand_pickup"], undefined, anim._id_32D4._id_0EAB["NPC_two_hand_pickup"] );
                [var_8, var_9] = _id_41D5( var_0, "two_hand_pickup" );

                if ( common_scripts\utility::_id_562E( var_0._id_3352 ) )
                    [var_8, var_9] = _id_42A8( var_0, "two_hand_pickup" );

                level._id_335C.origin = var_8;
                level._id_335C.angles = var_9;
                level._id_335C _id_0331::_id_A2D4( [ level._id_335B ], [ var_3 ] );
                waitframe();

                if ( !isdefined( var_0 ) )
                    continue;

                var_11 = level._id_335B gettagorigin( "tag_camera" );
                var_11 = ( var_11[0], var_11[1], level.player.origin[2] );
                var_12 = _func_081( level.player.origin, var_11 );

                if ( distancesquared( var_12, var_11 ) > 0.0001 )
                {
                    var_13 = var_12 - var_11;
                    var_13 = var_13 + vectornormalize( var_13 ) * 0.1;
                    var_0 notify( "drag_scene_validated", 0 );

                    if ( !isdefined( var_0._id_3352 ) )
                        var_0._id_3352 = 1;
                    else
                        var_0._id_3352 = undefined;
                }
                else
                    var_0 notify( "drag_scene_validated", 1 );

                level._id_335D = common_scripts\utility::_id_0F93( level._id_335D, var_0 );
            }
            else
                level._id_335D = common_scripts\utility::_id_0FA0( level._id_335D );
        }

        waitframe();
    }
}

_id_3304()
{
    if ( _func_388( self ) )
        return ( 0, self.angles[1] + 180, 0 );

    return self.angles;
}

_id_2CD2()
{
    self endon( "death" );
    level.player endon( "death" );
    level.player endon( "kill_delayed_start_drag_release_button_detection" );

    while ( level.player _meth_8341() )
        waitframe();

    self._id_32E1 = 1;
}

_id_87FA( var_0 )
{
    if ( level._id_2A1E.size == 0 )
        level._id_2A1E = level._id_2A1F;

    thread _id_70EA();
    _id_0363::_id_8D74( "ai_drag_pick_up" );
    var_1 = 1;
    var_2 = anim._id_32D4._id_0EAB["two_hand"];
    var_3 = anim._id_32D4._id_0EAB["NPC_two_hand"];
    var_4 = anim._id_32D4._id_0EAB["idle"];
    var_0 _id_32D8();
    var_0 thread _id_70F3();
    level.player _id_475F();
    level.player _id_02FA::_id_898C( undefined, undefined, undefined, 0, 1, 0 );
    _id_02E5::_id_8450( 0.5 );
    var_5 = spawn( "script_origin", level.player.origin );

    if ( _func_388( var_0 ) )
    {
        var_6 = spawn( "script_model", var_0.origin );
        _id_683B( var_6, var_0 );
        var_0 delete();
        var_0 = var_6;
    }

    var_7 = spawn( "script_model", level.player.origin );
    var_7 _meth_8088();
    var_7._id_6688 = var_0;
    level.player._id_AA7F = var_7;
    _id_7696( var_7, var_0 );
    var_7 _meth_805C();
    [var_9, var_10, var_11, var_12] = var_0 _id_0331::_id_40CD( "TAG_ORIGIN", undefined, level.player.origin, anim._id_32D4._id_0EAB["two_hand_pickup"], undefined, anim._id_32D4._id_0EAB["NPC_two_hand_pickup"] );
    [var_14, var_15] = _id_41D5( var_0, "two_hand_pickup" );

    if ( common_scripts\utility::_id_562E( var_0._id_3352 ) )
        [var_14, var_15] = _id_42A8( var_0, "two_hand_pickup" );

    var_5.origin = var_14;
    var_5.angles = var_15;
    var_17 = 0.42;
    var_5 _id_0331::_id_A2D4( [ var_7 ], [ var_9 ] );
    level.player _meth_807B( var_7, "TAG_PLAYER", var_17 );
    var_7 common_scripts\utility::_id_2CBE( 0.45, ::_meth_805B );
    level.player common_scripts\utility::_id_2CBE( 0.45, ::_meth_8078, var_7, "TAG_PLAYER", 1.0, 0, 0, 0, 0 );
    level.player common_scripts\utility::_id_2CBE( 0.45, ::_meth_808C );

    if ( common_scripts\utility::_id_562E( var_0._id_3348 ) && common_scripts\utility::_id_562E( var_0._id_3390 ) && !common_scripts\utility::_id_562E( var_0._id_3352 ) )
        var_5 _id_0331::_id_A2D6( [ var_7 ], [ var_9 ] );
    else
        var_5 _id_0331::_id_A2D6( [ var_7, var_0 ], [ var_9, var_11 ] );

    var_0._id_3390 = 1;
    var_0 thread _id_2CD2();
    var_0 _meth_813C();
    var_7 _meth_813C();
    var_18 = 0.2;
    var_0 _meth_813E( var_3, 1, var_18, 1 );
    var_7 _meth_813E( var_2, 1, var_18, 0 );
    var_0 _meth_8583( "phys_mode_drag" );
    var_0 _meth_8055( var_5 );
    var_7 _meth_8055( var_5 );
    level.player _meth_8078( var_7, "TAG_PLAYER", 0.0 );

    if ( 1 )
    {
        level.player _meth_8096( 0.0, 0.0, 0.0, 80, 140, 90, 120 );
        var_19 = _func_233( var_7 _meth_8181( "TAG_PLAYER" ) );
        var_20 = _func_110( var_19, level.player.angles );
        level.player._id_5DA4 = var_20;
        var_21 = _func_110( level.player.angles, ( 0, -135, 0 ) );
        level.player._id_5C6B = _func_110( var_19, var_21 );
        var_22 = _func_110( level.player.angles, ( 0, 75, 0 ) );
        level.player._id_7E8D = _func_110( var_19, var_22 );
    }
    else
        level.player _meth_8078( var_7, "tag_player", 0.0 );

    var_7._id_5DB1 = level.player;
    var_7._id_830E = var_5;
    return var_7;
}

_id_475F()
{
    var_0 = undefined;
    var_0 = "m1911_sp_onehand_r";
    level.player endon( "stop_delay_call" );
    self._id_6AF2 = var_0;

    if ( !isdefined( self._id_6C3D ) )
        self._id_6C3D = self getcurrentweapon();

    if ( !isdefined( self._id_6C3C ) )
        self._id_6C3C = self _meth_8317();

    self giveweapon( var_0 );
    self _meth_831B( var_0 );
}

_id_37F3()
{
    var_0 = undefined;
    var_0 = "m1911_sp_onehand_r";
    level.player endon( "stop_delay_call" );

    if ( !isdefined( self._id_6C3D ) )
        self._id_6C3D = self getcurrentweapon();

    if ( !isdefined( self._id_6C3C ) )
        self._id_6C3C = self _meth_8317();

    self _meth_8323();

    if ( !isdefined( self._id_6AF2 ) )
    {
        self giveweapon( var_0 );
        self._id_6AF2 = var_0;
    }

    self _meth_831B( var_0 );
    _func_0C8( "5559", 1 );
    self _meth_8326();
    return var_0;
}

_id_7DE7()
{
    if ( isdefined( self._id_6AF2 ) )
        self takeweapon( self._id_6AF2 );

    if ( isdefined( self._id_6C3D ) )
        self switchtoweapon( self._id_6C3D );

    self _meth_8327();
    _func_0C8( "5559", 0 );
    self._id_6C3D = undefined;
    self._id_6AF2 = undefined;
}

_id_7884( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "drag_death" );
    var_3 = gettime();
    var_4 = var_3 + 5000.0;

    for (;;)
    {
        var_5 = self _meth_814A( var_0 );

        if ( var_5 >= 1.0 )
            break;

        if ( gettime() > var_4 )
            break;

        waitframe();
    }

    self _meth_813C();
    self _meth_814D( "drag_next_anim", var_1, 1, var_2, 1 );
    animscripts\shared::_id_3222( "drag_next_anim" );
}

_id_1790( var_0, var_1, var_2, var_3 )
{
    var_4 = self _meth_814A( var_0 );
    self _meth_813E( var_1, 1, var_2, var_3 );
    self _meth_8111( var_1, var_4 );
}

_id_4072( var_0, var_1 )
{
    var_2 = undefined;

    if ( var_0 == "left" )
    {
        var_3 = _func_110( var_1 _meth_8181( "TAG_PLAYER" ), level.player._id_5C6B );
        var_2 = anglestoforward( var_3 );
    }
    else if ( var_0 == "right" )
    {
        var_4 = _func_110( var_1 _meth_8181( "TAG_PLAYER" ), level.player._id_7E8D );
        var_2 = anglestoforward( var_4 );
    }

    return var_2;
}

_id_42F4( var_0 )
{
    if ( !isdefined( var_0._id_76BB ) )
        var_0._id_76BB = 0.0;

    var_1 = var_0 _meth_8181( "TAG_PLAYER" );
    var_2 = _func_233( level.player.angles );
    var_3 = _func_110( var_2, var_1 );
    var_4 = _func_0DD( var_3[1] );

    if ( var_0._id_76BB > 100 && var_4 < -100 )
        var_4 = var_4 + 360.0;
    else if ( var_0._id_76BB < -100 && var_4 > 100 )
        var_4 = var_4 - 360.0;

    var_0._id_76BB = var_4;
    return var_4;
}

_id_A0B9( var_0 )
{
    var_1 = [];
    var_2 = [];
    var_3 = [];
    var_4 = [];
    var_5 = [];
    var_6 = [];

    if ( 0 || 1 )
    {
        var_1 = var_0 _id_423B( var_0.origin, 15 );

        if ( 1 )
        {
            if ( 0 )
                var_1 = [ var_1[0] ];

            if ( !isdefined( level._id_A013 ) )
                var_2 = var_1;
            else
                [var_2, var_3] = _id_0F7A( var_1, level._id_A013 );

            foreach ( var_9 in var_2 )
            {
                var_10 = _id_02DC::_id_421D();
                var_11 = "none";
                var_12 = 0;
                var_13 = 1.0;
                var_14 = 800;
                var_15 = 0;
                var_16 = 1.0;
                var_17 = 1.0;
                var_18 = 0;
                var_19 = 0;
                var_20 = 0;
                var_21 = undefined;
                var_22 = 1;
                var_23 = ( var_0._id_3319 - gettime() ) * 0.001;
                var_9 thread _id_02DD::_id_0942( var_10, var_9.origin + ( 0, 0, 20 ), var_11, "tag_origin", var_12, var_13, var_14, var_15, 15.0, var_19, var_16, var_17, var_18, var_20, var_21, var_22, 15.0 - var_23 );
            }

            foreach ( var_9 in var_3 )
                var_9 _id_02DD::_id_7C9F( 0 );
        }

        if ( 1 )
        {
            if ( getdvarint( "drag_debug" ) )
                thread common_scripts\utility::_id_33A4( var_0.origin, 75, 0, 0, 1, 0.05 );

            foreach ( var_9 in var_1 )
            {
                if ( _func_211( var_9.origin, var_0.origin ) < 5625 )
                    var_4[var_4.size] = var_9;
            }

            if ( !isdefined( level._id_8395 ) )
                var_5 = var_4;
            else
                [var_5, var_6] = _id_0F7A( var_4, level._id_8395 );

            foreach ( var_9 in var_5 )
            {
                var_9._id_762B = _id_670C( var_9 );
                var_9 _meth_8063( 0, "all" );
            }

            foreach ( var_9 in var_6 )
                var_9 _id_7DEC();
        }
    }

    level._id_A013 = var_1;
    level._id_8395 = var_4;
}

_id_7DEC()
{
    if ( isdefined( self._id_762B ) )
    {
        foreach ( var_1 in self._id_762B )
            self _meth_8063( 1, var_1 );

        self._id_762B = undefined;
    }
}

_id_2368( var_0, var_1 )
{
    if ( isdefined( level._id_A013 ) )
    {
        foreach ( var_3 in level._id_A013 )
            var_3 _id_02DD::_id_7C9F( 0 );
    }

    if ( 1 )
    {
        if ( isdefined( level._id_8395 ) )
        {
            foreach ( var_3 in level._id_8395 )
            {
                if ( isdefined( var_1 ) && var_1 == var_3 )
                    continue;
                else
                    var_3 _id_7DEC();
            }
        }
    }

    if ( 1 || 0 )
    {
        if ( isdefined( var_1 ) )
            var_1 _meth_8063( 0, "all" );
    }

    level._id_A013 = undefined;
    level._id_8395 = undefined;
}

_id_670C( var_0 )
{
    var_1 = [];

    if ( var_0 _meth_86A2( "axis" ) )
        var_1[var_1.size] = "axis";

    if ( var_0 _meth_86A2( "allies" ) )
        var_1[var_1.size] = "allies";

    return var_1;
}

_id_0F7A( var_0, var_1 )
{
    var_2 = common_scripts\utility::_id_0F7D( var_0, var_1 );
    var_3 = common_scripts\utility::_id_0F7D( var_1, var_0 );
    return [ var_2, var_3 ];
}

_id_A010()
{
    if ( isdefined( level._id_2451 ) )
    {
        foreach ( var_1 in level._id_2451 )
            var_1 _id_02DD::_id_7C9F( 0 );
    }

    level._id_2451 = undefined;
}

_id_330A( var_0, var_1 )
{
    var_2 = ( 0, 90, 0 );
    var_3 = self;
    var_4 = 2;
    var_5 = 1.3;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = 0.0;
    var_9 = anim._id_32D4._id_0EAB["two_hand"];
    var_10 = anim._id_32D4._id_0EAB["idle"];
    var_11 = anim._id_32D4._id_0EAB["NPC_two_hand"];
    var_12 = anim._id_32D4._id_0EAB["safe"];
    var_3 _meth_8146( var_9, 1, 0.2, 1 );

    if ( 0 )
        var_0 _meth_8146( var_11, 1, 0.2, 1 );

    var_13 = 0;

    if ( level.player _meth_82CF() )
    {
        level.player _meth_82CD();
        var_13 = 1;
    }

    var_14 = var_3._id_5DB1;
    var_15 = 0;

    if ( 1 )
    {
        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_l_root"], 0.01, 0.05, 1.0 );
        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_l"], 1.0, 0.05, 1.0 );
        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_r_root"], 0.01, 0.05, 1.0 );
        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_r"], 1.0, 0.05, 1.0 );
    }

    if ( !isdefined( var_0._id_3357 ) && !common_scripts\utility::_id_562E( var_0._id_3348 ) )
        var_0 thread _id_3311( "drag_control" );

    if ( !isdefined( var_0._id_3357 ) || var_0._id_3357 != "failed" )
        var_0._id_3357 = "inprogress";

    var_0 thread animscripts\shared::_id_351A();

    if ( 1 )
    {
        var_0 _id_02DD::_id_7C9F( 0 );

        if ( 0 )
            var_0 _id_02DC::_id_924D( var_0, "j_ball_ri", 15000.0, "drag_save_morale_action", "unused", undefined, undefined, 1 );
    }

    for ( var_16 = var_3; isdefined( var_16 _meth_83F2() ); var_16 = var_16 _meth_83F2() )
    {

    }

    var_17 = undefined;
    var_18 = 0;

    for (;;)
    {
        var_19 = level.player _meth_82F9();
        var_19 = ( var_19[0], -1 * var_19[1], 0.0 );
        var_20 = level.player _meth_8312();
        var_20 = ( var_20[0], -1 * var_20[1], 0.0 );
        var_21 = _func_112( var_19, level.player.angles );
        var_22 = _func_112( var_20, level.player.angles );
        _id_A0B9( var_0 );
        var_25 = undefined;

        if ( 1 )
        {
            var_25 = _func_234( var_21, var_1.angles );
            var_19 = var_21;
            var_20 = var_22;
        }
        else if ( 0 )
            var_25 = _func_112( var_19, var_2 );

        var_1._id_A401 = ( 0, 0, 0 );
        var_14._id_AAE9 = 0.0;
        var_27 = 151.2771;

        if ( level.player _meth_83C1() )
            var_15 = gettime() + 2000;

        if ( var_15 > 0 && gettime() < var_15 )
        {
            if ( var_18 )
                var_14._id_648A = 40.0 / var_27;
            else
                var_14._id_648A = 50.0 / var_27;
        }
        else if ( var_18 )
            var_14._id_648A = 30.0 / var_27;
        else
            var_14._id_648A = 40.0 / var_27;

        var_14._id_648B = 0.75;
        var_1 _id_0384::_id_619E( var_14, var_1, 127 * var_25[0], -127 * var_25[1] );
        var_28 = undefined;
        var_29 = 0;

        if ( getdvarint( "drag_daniel_mode" ) == 0 )
        {
            var_30 = var_14 _meth_8312();
            var_30 = ( var_30[0], -1 * var_30[1], 0 );
            var_31 = var_14 _meth_83AD();

            if ( var_31[1] )
                var_28 = 0.05 * var_31[1] * var_14._id_AAE9;
            else
                var_28 = 2 * var_30[1] * var_14._id_AAE9;
        }
        else
        {
            var_28 = 0;
            var_32 = "none";
            var_33 = 0.02;
            var_34 = length( var_19 );

            if ( var_34 > var_33 )
                var_32 = "roate_from_movement_stick";

            if ( 1 )
            {
                var_35 = "false";
                var_36 = 0.0;
                var_37 = _id_42F4( var_3 );

                if ( var_37 > 135 )
                    var_35 = "left";
                else if ( var_37 < -75 )
                    var_35 = "right";

                if ( 1 )
                {
                    if ( var_37 > 0.0 )
                        var_36 = var_37 / 135;
                    else
                        var_36 = var_37 / 75;

                    if ( var_36 > 0.0 )
                    {
                        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_r_root"], var_36, 0.05, 1.0 );
                        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_l_root"], 0.01, 0.05, 1.0 );
                    }
                    else
                    {
                        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_l_root"], -1 * var_36, 0.05, 1.0 );
                        var_3 _meth_8146( anim._id_32D4._id_0EAB["rearlook_additive_r_root"], 0.01, 0.05, 1.0 );
                    }
                }

                if ( var_35 != "false" )
                {
                    var_32 = "none";
                    var_38 = vectornormalize( var_19 );
                    var_39 = undefined;

                    if ( var_35 == "left" )
                        var_39 = _id_4072( "left", var_3 );
                    else if ( var_35 == "right" )
                        var_39 = _id_4072( "right", var_3 );

                    if ( var_34 > var_33 && vectordot( var_38, var_39 ) < -0.52532196 )
                        var_32 = "roate_from_movement_stick";
                    else if ( 1 )
                    {
                        if ( _func_0E4( var_22 ) > var_33 )
                        {
                            var_40 = vectordot( var_22, var_39 );

                            if ( var_40 > -0.52532196 && var_40 < 0.52532196 )
                                var_32 = "roate_from_camera_stick";
                        }
                    }
                }
            }

            if ( var_32 != "none" )
            {
                var_41 = _func_110( var_2, var_1.angles );
                var_42 = undefined;

                if ( var_32 == "roate_from_camera_stick" )
                    var_42 = -1.0 * var_22;
                else if ( var_32 == "roate_from_movement_stick" )
                    var_42 = -1.0 * var_21;

                var_43 = vectortoangles( var_42 );
                var_28 = _func_0DD( var_43[1] - var_41[1] );
                var_44 = 2.0;

                if ( var_32 == "roate_from_camera_stick" )
                    var_44 = 1.0;

                if ( var_28 > var_44 )
                    var_28 = var_44;

                if ( var_28 < -1.0 * var_44 )
                    var_28 = -1 * var_44;
            }
        }

        var_45 = var_1.angles[1] + var_28;
        var_1.angles = ( var_1.angles[0], _func_0DD( var_45 ), var_1.angles[2] );
        var_46 = length( var_19 );
        var_46 = var_46 * ( var_14._id_648A * var_27 / 40.0 );

        if ( common_scripts\utility::_id_562E( var_0._id_3348 ) )
            var_46 = var_46 * 1.25;

        var_47 = clamp( _func_0AE( var_28 ), 0.0, 1.0 );
        var_48 = max( var_46, var_47 );
        var_3 _meth_83CC( var_9, var_48 );

        if ( 0 )
            var_0 _meth_83CC( var_11, var_48 );

        _id_0363::_id_8D74( "ai_drag_audio", var_48 );
        [var_50, var_51, var_52] = var_16 drag_validate_move( level.player.drag_last_valid_rig_pos, var_3.origin, var_0 );

        if ( var_50 || !var_52 )
        {
            [var_54, var_55, var_56] = var_16 drag_validate_move( level.player._id_3349, level.player.origin, var_0 );

            if ( var_54 )
            {
                level.player._id_3349 = var_55;
                level.player.drag_last_valid_rig_pos = var_51;
            }
        }

        waittillframeend;

        if ( level.player _id_56D1( var_0 ) || var_0._id_3357 == "failed" || level.player.health <= 0 )
        {
            _id_A010();
            level.player notify( "kill_delayed_start_drag_release_button_detection" );
            var_0._id_32E1 = 0;
            var_57 = 0;
            var_58 = 0;
            var_59 = 0.2;
            level.player _meth_8322();
            var_0 _meth_8057();
            var_0._id_3352 = undefined;
            var_60 = _id_553E( var_0 );

            if ( var_0._id_3357 != "failed" && var_0._id_3357 != "release_forced" )
            {
                if ( var_60 )
                    var_0._id_3357 = "success";
                else
                    var_0._id_3357 = "release";
            }

            if ( 1 && 0 )
                var_0 _id_02DC::_id_7C9E( var_60 );

            switch ( var_0._id_3357 )
            {
                case "failed":
                    if ( 1 )
                        var_0 notify( "drag_save_morale_action", 0 );

                    _id_30AA( var_0, 1, var_1, var_3, var_59 );
                    var_58 = 0;
                    thread _id_70E9();
                    var_0 thread _id_70F4();
                    _id_0363::_id_8D74( "ai_drag_death_drop" );
                    break;
                case "release_forced":
                case "success":
                    thread _id_70EB();
                    var_0 thread _id_70F5();
                    _id_0363::_id_8D74( "ai_drag_safe_drop" );
                    var_0._id_74AE = 1;
                    var_0 notify( "end_drag_timer" );

                    if ( 1 )
                        var_0 notify( "drag_save_morale_action", 1 );

                    var_0 _meth_8146( var_10, 0, 0.0, 1 );
                    var_0 _meth_8146( var_11, 0, 0.0, 1 );
                    var_61 = anim._id_32D4._id_0EAB["two_hand_success"];
                    var_62 = anim._id_32D4._id_0EAB["NPC_two_hand_success"];
                    var_63 = anim._id_32D4._id_0EAB["NPC_two_hand_success_idle"];

                    if ( isdefined( var_0._id_3384 ) )
                    {
                        var_57 = 1;
                        var_61 = var_0._id_3385;
                        var_62 = var_0._id_3384;
                        var_0 _meth_8584();
                        level.player _meth_8096( 1.0, 0.5, 0.5, 0.0, 0.0, 0.0, 0.0 );
                    }

                    if ( isdefined( var_0._id_3383 ) )
                        var_63 = var_0._id_3383;

                    var_17 = var_0 _id_4360( var_0.origin );
                    _id_2368( var_0, var_17 );
                    level.player thread _id_730C();
                    var_1 _id_0331::_id_A2D6( [ var_3, var_0 ], [ var_61, var_62 ], undefined, var_59 );
                    var_0 thread _id_7884( var_62, var_63, var_59 );

                    if ( var_0._id_3357 == "success" )
                    {
                        var_64 = common_scripts\utility::_id_8FFC();
                        var_64.origin = var_0.origin;
                        var_64.angles = var_0.angles;
                        var_65 = var_17.angles + ( 0, 180, 0 );
                        var_66 = var_17.origin + anglestoforward( var_65 ) * 9.5;
                        var_0 _meth_8055( var_64 );
                        var_67 = distance( var_0.origin, var_66 );

                        if ( var_67 > 0 )
                        {
                            var_68 = _func_0AF( 2.0, max( 0.2, var_67 / 10 ) );
                            var_64 _meth_82B1( var_66, var_68 );
                            var_64 _meth_82B8( var_65, var_68 );
                        }
                        else
                        {
                            var_64.origin = var_66;
                            var_64 _meth_82B8( var_65, 0.2 );
                        }

                        var_64 common_scripts\utility::_id_2CBE( 5.0, ::delete );
                    }

                    level.player thread _id_02DC::_id_7BA8( var_0._id_6408 );
                    _id_031D::_id_7430( "HEROIC_DRAG_PERFORMED" );
                    var_58 = 0;
                    var_0._id_74AE = undefined;
                    break;
                case "release":
                default:
                    level.player thread _id_730C();
                    var_1 _id_0331::_id_A2D6( [ var_3, var_0 ], [ anim._id_32D4._id_0EAB["two_hand_letdown"], anim._id_32D4._id_0EAB["NPC_two_hand_letdown"] ], undefined, var_59 );

                    if ( !common_scripts\utility::_id_562E( var_0._id_3348 ) )
                        var_0 thread _id_7884( anim._id_32D4._id_0EAB["NPC_two_hand_letdown"], anim._id_32D4._id_0EAB["idle"], var_59 );

                    var_58 = 1;
                    _id_0363::_id_8D74( "ai_drag_release_drop" );
                    var_69 = ( var_0._id_3319 - gettime() ) * 0.001;
                    var_70 = _id_02DC::_id_421D();
                    var_0 thread _id_02DD::_id_0942( var_70, var_0._id_3333, "none", "j_spine4", 10, 100, 500, 0.11, 15.0, 1, 0.2, 1.0, 0, 0, 0, undefined, 15.0 - var_69 );
                    break;
            }

            if ( level.player.health <= 0 )
                break;

            if ( var_58 )
            {
                var_0._id_3333 thread _id_338A();
                var_0 _meth_8584();
                thread _id_334F( var_0 );
                var_0 _id_32D9();
            }
            else
            {
                var_0 notify( "stop_dyingCrawlBloodSmear" );

                if ( isdefined( var_0._id_3333 ) )
                    var_0._id_3333 delete();
            }

            var_3 _meth_8057();
            waitframe();

            if ( getdvarint( "drag_daniel_mode" ) == 0 )
                level.player _meth_8099( 0.0 );

            if ( var_13 )
            {
                level.player _meth_82CE();
                var_13 = 0;
            }

            level.player _meth_8057();
            level.player _id_02FA::_id_898A();
            _id_02E5::_id_8450( undefined );
            level.player _id_7DE7();
            level.player._id_293E = 0;
            var_1 _meth_8057();
            var_1 delete();
            var_3 delete();
            level.player thread _id_8B00( level.player._id_3349, 0.2 );
            break;
        }

        waitframe();
    }

    _id_2368( var_0, var_17 );
}

drag_validate_move( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = ( 0, 0, 20 );
    var_5 = var_0 + var_4;
    var_6 = ( var_1[0], var_1[1], var_5[2] );
    var_7 = _func_223( var_5, var_6, var_2 );
    var_8 = _func_223( var_6, var_6 - var_4 * 2, var_2 );

    if ( var_7["fraction"] < 1.0 || var_8["fraction"] >= 1.0 || vectordot( var_8["normal"], ( 0, 0, 1 ) ) < 0.8 )
    {
        var_9 = var_0 - var_1;
        var_3[0] = 0;
        var_3[1] = var_0;

        if ( _func_0E5( var_9 ) > 0.001 )
        {
            thread _id_8B00( self.origin + var_9, 0.2 );
            var_3[2] = 1;
        }
        else
            var_3[2] = 0;
    }
    else
    {
        var_3[0] = 1;
        var_3[1] = var_8["position"];
        var_3[2] = 0;
    }

    return var_3;
}

_id_730C()
{
    self notify( "player_release_view" );
    self endon( "player_release_view" );
    var_0 = 0.7;
    level.player freezecontrols( 1 );
    level.player _meth_8096( var_0, 0, var_0 * 0.25, 30, 30, 30, 30 );
    wait( var_0 );
    level.player freezecontrols( 0 );
}

_id_8B00( var_0, var_1 )
{
    self endon( "shift_position" );

    if ( _func_2A2( var_1 ) && var_1 > 0 )
    {
        if ( isdefined( self._id_8B00 ) )
        {
            self._id_8B00 = var_0;
            return;
        }

        self._id_8B00 = var_0;
        var_2 = gettime();
        var_3 = var_1 * 1000.0;
        var_4 = var_2 + var_3;
        var_5 = common_scripts\utility::_id_8FFC();
        var_5.origin = self.origin;
        var_6 = var_5.origin;

        if ( isplayer( self ) )
            self _meth_8077( var_5 );
        else
            self _meth_8055( var_5 );

        while ( gettime() <= int( var_4 ) )
        {
            var_5.origin = _func_10A( var_6, self._id_8B00, ( gettime() - var_2 ) / var_3 );
            waitframe();
        }

        if ( isdefined( self ) && isdefined( self _meth_83F2() ) && self _meth_83F2() == var_5 )
            self _meth_8057();

        var_5 delete();
    }

    if ( isdefined( self ) )
    {
        if ( isplayer( self ) )
            self setorigin( self._id_8B00 );
        else
            self.origin = self._id_8B00;

        self._id_8B00 = undefined;
    }

    self notify( "shift_position" );
}

_id_56D1( var_0 )
{
    if ( var_0._id_3357 == "release_forced" )
        return 1;

    if ( common_scripts\utility::_id_562E( var_0._id_32E1 ) && level.player _meth_8341() )
        return 1;
    else if ( 1 && !common_scripts\utility::_id_562E( var_0._id_6CB7 ) )
    {
        if ( _id_553E( var_0 ) )
            return 1;
    }

    return 0;
}

_id_3311( var_0 )
{
    self endon( "death" );
    self endon( "end_drag_timer" );
    var_1 = undefined;

    if ( var_0 == "pre_drag" )
    {
        var_2 = 15.0;
        var_1 = 500;
    }
    else
        var_2 = 15.0;

    if ( isdefined( var_1 ) )
    {
        for (;;)
        {
            if ( distancesquared( level.player.origin, self.origin ) < var_1 * var_1 )
            {
                if ( level.player _meth_8214( self.origin, 65, 500 ) && _func_07F( self.origin + ( 0, 0, 30 ), level.player geteye(), 0, level.player ) )
                    break;
            }

            waitframe();
        }
    }

    self._id_3380 = gettime();
    self._id_3319 = gettime() + var_2 * 1000;

    if ( 1 && var_0 == "pre_drag" )
        thread _id_A8A2( self._id_3333 );

    thread _id_3312();

    for (;;)
    {
        if ( gettime() > self._id_3319 )
        {
            self notify( "drag_failed" );
            break;
        }

        waitframe();
    }
}

_id_09E4()
{
    var_0 = _id_02DC::_id_421D();
    thread _id_02DD::_id_0942( var_0, self._id_3333, "none", "j_spine4", 10, 100, 500, 0.11, 15.0, 1, 0.2, 1.0, 0, 0, 0 );
}

_id_A8A2( var_0 )
{
    var_0 endon( "death" );
    var_1 = 1;
    var_2 = undefined;

    for (;;)
    {
        if ( _func_078() )
        {
            if ( getdvarfloat( "4796" ) != 0 )
            {
                var_1 = 1;
                var_2 = 2.0;
            }
        }

        if ( var_1 )
        {
            if ( !isdefined( self ) || !isdefined( self._id_3333 ) || self._id_3333 != var_0 )
                return;

            _id_09E4();
            var_1 = 0;
        }

        if ( isdefined( var_2 ) )
        {
            wait( var_2 );
            var_2 = undefined;
        }

        waitframe();
    }
}

_id_3312()
{
    self endon( "death" );
    self endon( "end_drag_timer" );
    self waittill( "drag_failed" );
    self._id_3357 = "failed";
}

_id_A099()
{
    if ( !isdefined( level._id_3306 ) || gettime() > level._id_3306 )
    {
        level._id_3306 = gettime() + 500.0;
        level._id_3305 = _id_40EA();
    }
}

_id_40EA()
{
    var_0 = undefined;

    if ( isdefined( level._id_3356 ) )
        var_0 = level._id_3356;
    else
        var_0 = 6000.0;

    [var_2, var_3] = _id_0317::_id_416C( 1, var_0 );
    return var_2;
}

_id_553E( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0._id_3348 ) )
        return 0;

    var_1 = var_0 _id_4360( var_0.origin );

    if ( isdefined( var_1 ) )
        return 1;
    else
        return 0;
}

_id_55C5( var_0 )
{
    if ( !isdefined( var_0._id_334B ) || gettime() > var_0._id_334B + 5000.0 )
    {
        var_1 = int( 100.0 ) + 1;
        var_2 = var_0.origin + ( 0, 0, 18 );
        var_3 = anglestoforward( var_0.angles );
        var_4 = anglestoright( var_0.angles );
        var_5 = var_2 - var_4 * 20;
        var_6 = var_2 + var_4 * 20;
        var_7 = [];
        var_7[var_7.size] = var_6;

        for ( var_8 = 0; var_8 <= 40; var_8 = var_8 + 5.0 )
        {
            var_9 = var_4 * var_8;
            var_7[var_7.size] = var_5 + var_9;
        }

        var_0._id_334A = 0;

        foreach ( var_11 in var_7 )
        {
            var_12 = var_11;
            var_13 = var_11 + var_3 * 80.0;
            var_14 = bullettrace( var_12, var_13, 0, self );

            if ( var_14["fraction"] < 1.0 )
            {
                var_0._id_334A = 1;

                if ( getdvarint( "drag_debug", 0 ) < 3 )
                    break;
            }
        }

        var_0._id_334B = gettime();
    }

    return var_0._id_334A;
}

_id_332B( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = undefined;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( isdefined( self._id_6CC2 ) )
    {
        var_4 = self._id_6CC2;

        foreach ( var_6 in var_4 )
        {
            if ( _func_211( var_6.origin, var_0 ) < var_1 * var_1 || _func_0AE( var_6.origin[2] - var_0[2] ) < 60.0 )
                var_3[var_3.size] = var_6;
        }
    }
    else
    {
        var_4 = _func_0B9( var_0, var_1, 0, 60.0, "Cover" );

        foreach ( var_6 in var_4 )
        {
            switch ( var_6.type )
            {
                case "Conceal Prone":
                case "Cover Prone":
                case "Conceal Stand":
                case "Cover Stand":
                case "Cover Crouch Window":
                case "Conceal Crouch":
                case "Cover Crouch":
                case "Cover Right Crouch":
                case "Cover Right":
                case "Cover Left Crouch":
                case "Cover Left":
                case "Cover Multi":
                    if ( _id_55C5( var_6 ) )
                        var_3[var_3.size] = var_6;

                    break;
            }

            if ( var_3.size >= 3 )
                break;
        }
    }

    if ( var_2 )
    {
        var_10 = var_1 + var_1 * 0.2;
        var_11 = [];

        foreach ( var_6 in var_3 )
        {
            var_13 = _func_38E( var_6.origin, var_0 );

            if ( var_13 <= var_10 )
                var_11[var_11.size] = var_6;
        }

        return var_11;
    }
    else
        return var_3;
}

_id_55E8( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = undefined;
    var_5 = _func_0AE( var_0.origin[2] - var_1[2] );

    if ( var_5 > 60.0 )
    {
        var_4 = 0;

        if ( getdvarint( "drag_debug" ) == 0 )
            return 0;
    }
    else
        var_4 = 1;

    var_6 = var_1 - var_0.origin;
    var_7 = anglestoright( var_0.angles );
    var_8 = anglestoforward( var_0.angles );
    var_9 = vectordot( var_6, var_7 );
    var_10 = vectordot( var_6, var_8 );

    if ( var_9 > -20 && var_9 < 20 && var_10 > -50 && var_10 < 25 )
    {
        if ( var_4 )
            var_3 = 1;
    }

    return var_3;
}

_id_670A( var_0, var_1 )
{
    var_2 = _func_38E( level.player.origin, var_0.origin );
    var_3 = _func_38E( level.player.origin, var_1.origin );

    if ( var_2 < var_3 )
        return 1;
    else
        return 0;
}

_id_423B( var_0, var_1 )
{
    var_2 = [];
    var_3 = _id_332B( var_0, 800, 1 );
    var_3 = common_scripts\utility::_id_7897( var_3, ::_id_670A );

    if ( var_3.size > 0 )
    {
        foreach ( var_5 in var_3 )
        {
            if ( _id_55E7( var_5.origin, var_5, isdefined( self._id_6CC2 ) ) )
            {
                var_2[var_2.size] = var_5;

                if ( var_2.size >= var_1 )
                    break;
            }
        }
    }

    return var_2;
}

_id_4360( var_0 )
{
    var_1 = undefined;
    var_2 = _id_332B( var_0, 50 );

    if ( var_2.size > 0 )
    {
        foreach ( var_4 in var_2 )
        {
            if ( _id_55E7( var_0, var_4, isdefined( self._id_6CC2 ) ) )
            {
                var_1 = var_4;
                break;
            }
        }
    }

    if ( isdefined( var_1 ) )
    {

    }

    return var_1;
}

_id_55E7( var_0, var_1, var_2 )
{
    if ( var_1.origin != var_0 && !_id_55E8( var_1, var_0 ) )
        return 0;

    if ( var_2 )
        return 1;
    else
    {
        _id_A099();
        var_3 = var_1.angles[1];
        var_4 = 0;

        if ( level._id_3305.size == 0 )
            return 1;

        foreach ( var_14, var_6 in level._id_3305 )
        {
            if ( !isalive( var_6 ) )
                continue;

            var_7 = vectornormalize( ( var_6.origin[0], var_6.origin[1], 0.0 ) - ( level.player.origin[0], level.player.origin[1], 0.0 ) );
            var_8 = vectortoangles( var_7 );
            var_9 = var_8[1];
            var_10 = _func_0AE( _func_0DD( var_9 - var_3 ) );

            if ( var_10 > 80.0 )
            {
                var_4 = 1;

                if ( getdvarint( "drag_debug" ) == 0 )
                    break;
            }
        }

        if ( var_4 == 0 )
            return 1;

        return 0;
    }
}

_id_3387( var_0 )
{
    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !isdefined( var_1._id_3333 ) && _func_0C1( var_1 ) )
            var_1 thread _id_338F( var_0 );
    }
}

#using_animtree("player");

_id_523F()
{
    anim._id_32D4._id_7226 = #animtree;
    anim._id_32D4._id_0EAB["one_hand"] = %drag_1handpull_walk_loop_vb;
    anim._id_32D4._id_0EAB["two_hand"] = %drag_2handpull_walk_loop_vb;
    anim._id_32D4._id_0EAB["two_hand_pickup"] = %drag_2handpull_pickup_vb;
    anim._id_32D4._id_0EAB["two_hand_letdown"] = %drag_2handpull_letdown_vb;
    anim._id_32D4._id_0EAB["two_hand_success"] = %drag_2handpull_success_vb;
    anim._id_32D4._id_0EAB["rearlook_additive_l_root"] = %drag_additive_l_root;
    anim._id_32D4._id_0EAB["rearlook_additive_r_root"] = %drag_additive_r_root;
    anim._id_32D4._id_0EAB["rearlook_additive_l"] = %drag_additive_lookleft_vb;
    anim._id_32D4._id_0EAB["rearlook_additive_r"] = %drag_additive_lookright_vb;
    level._id_80C5["player_world_body"]["two_hand_pickup"] = %drag_2handpull_pickup_vb;
    level._id_80C5["player_world_body"]["two_hand_letdown"] = %drag_2handpull_letdown_vb;
    level._id_80C5["player_world_body"]["two_hand_success"] = %drag_2handpull_success_vb;
    level._id_80C8["ammo_thrower"] = #animtree;
}

#using_animtree("generic_human");

_id_522B()
{
    anim._id_32D4._id_681F = #animtree;
    anim._id_32D4._id_0EAB["NPC_one_hand"] = %drag_1handpull_walk_loop_guy;
    anim._id_32D4._id_0EAB["NPC_two_hand"] = %drag_2handpull_walk_loop_guy;
    anim._id_32D4._id_0EAB["idle"] = %drag_injured_idle_guy;
    anim._id_32D4._id_0EAB["safe"] = %drag_success_idle_guy;
    anim._id_32D4._id_0EAB["prone_idle"] = %prone_aim_5;
    anim._id_32D4._id_0EAB["NPC_two_hand_pickup"] = %drag_2handpull_pickup_guy;
    anim._id_32D4._id_0EAB["NPC_two_hand_letdown"] = %drag_2handpull_letdown_guy;
    anim._id_32D4._id_0EAB["NPC_two_hand_success"] = %drag_2handpull_success_guy;
    anim._id_32D4._id_0EAB["NPC_two_hand_success_idle"] = %drag_2handpull_success_idle_guy;
    anim._id_32D4._id_0EAB["NPC_drag_fail_death"] = %drag_injured_death_guy;
    level._id_80CD["ammo_thrower"] = "usa_infantrya_org1";
    level._id_80C5["ammo_thrower"]["two_hand_pickup"] = %drag_2handpull_pickup_guy;
    level._id_80C5["ammo_thrower"]["two_hand_letdown"] = %drag_2handpull_letdown_guy;
    level._id_80C5["ammo_thrower"]["two_hand_success"] = %drag_2handpull_success_guy;
    level._id_80C5["ammo_thrower"]["drag_guy_success_idle"] = %drag_2handpull_success_idle_guy;
    level._id_80C5["ammo_thrower"]["drag_guy_fail_idle"] = %drag_injured_idle_guy;
    level._id_80C8["ammo_thrower"] = #animtree;
}

_id_7644()
{
    if ( !isdefined( anim._id_32D4 ) )
    {
        anim._id_32D4 = spawnstruct();
        anim._id_32D4._id_0EAB = [];
        _id_523F();
        _id_522B();
    }

    precachemodel( "npc_usa_m1garand_base" );
    setdvarifuninitialized( "drag_daniel_mode", 1 );
    setdvarifuninitialized( "show_drag_preview", 0 );
    setdvarifuninitialized( "drag_debug", 0 );
    level.player._id_293E = 0;
    thread _id_0292::_id_89D8( "two_hand_pickup" );
    thread _id_0292::_id_89D8( "two_hand_letdown" );
    thread _id_0292::_id_89D8( "two_hand_success" );
    thread _id_0292::_id_89D8( "drag_guy_fail_idle" );
    thread _id_0292::_id_89D8( "drag_guy_success_idle" );
}

_id_2AD4()
{
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;

    for (;;)
    {
        if ( getdvarint( "show_drag_preview" ) == 1 )
        {
            if ( !isdefined( var_0 ) )
            {
                var_0 = spawn( "script_origin", ( 0, 0, 0 ) );
                var_1 = _id_0321::_id_8F82( "ammo_thrower", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                var_2 = _id_0321::_id_8F82( "player_world_body", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            }

            _id_41D5( self, "two_hand_pickup", [ var_0, var_2, var_1 ] );
        }

        waitframe();
    }
}

_id_41D5( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3.origin = var_0.origin;
    var_3.angles = var_0 _id_3304();
    [var_5, var_6] = _id_0292::_id_4317( var_1, var_3 );
    return [ var_5, var_6 ];
}

_id_42A8( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    [var_4, var_5] = _id_3359( anim._id_32D4._id_0EAB[var_1], var_1 );
    var_6 = level.player geteye() + var_4;
    var_7 = var_0.origin - level.player.origin;
    var_7 = ( var_7[0], var_7[1], 0 );
    var_8 = vectortoangles( var_7 ) + var_5;
    return [ var_6, var_8 ];
}

main()
{
    if ( !common_scripts\utility::_id_562E( level._id_32DA ) )
    {
        _id_7644();
        _func_0F8( "dragged_bodies" );
        _func_0FF( "dragged_bodies", "axis" );
        level._id_32DA = 1;
        level._id_2A1F = [ "gbl_dan_igotyou", "gbl_dan_youllbealright", "gbl_dan_youregonnabealright", "gbl_dan_hangon", "gbl_dan_hangintherebuddy" ];
        level._id_2A1E = level._id_2A1F;
        level._id_2A21 = [ "gbl_dan_hangintherebuddy" ];
        level._id_2A20 = level._id_2A21;
        level._id_2A1D = [ "gbl_dan_dammit", "gbl_dan_shit_1", "gbl_dan_hesgone", "gbl_dan_wasntfastenough" ];
        level._id_2A1C = level._id_2A1D;
        level._id_0B26 = [ "gbl_sld3_help", "gbl_sld3_icantwalk", "gbl_sld3_icantmove", "gbl_sld3_somebodyhelpme", "gbl_sld3_pleasehelpme" ];
        level._id_0B25 = level._id_0B26;
        level._id_0B28 = [ "gbl_sld3_getmetocover", "gbl_sld3_getmeouttahere" ];
        level._id_0B27 = level._id_0B28;
        level._id_0B2A = [ "gbl_sld3_uhhgg" ];
        level._id_0B29 = level._id_0B2A;
        level._id_0B2C = [ "gbl_sld3_imgoodthanks", "gbl_sld3_illbealright", "gbl_sld3_yousavedmylifeoutthereiow", "gbl_sld3_danielsioweyoumylifethank", "gbl_sld3_idbeadeadmanifitwasntfory" ];
        level._id_0B2B = level._id_0B2C;
        level._id_0B2E = [ "gbl_sld4_help", "gbl_sld4_icantwalk", "gbl_sld4_icantmove", "gbl_sld4_somebodyhelpme", "gbl_sld4_pleasehelpme" ];
        level._id_0B2D = level._id_0B2E;
        level._id_0B30 = [ "gbl_sld4_getmetocover", "gbl_sld4_getmeouttahere" ];
        level._id_0B2F = level._id_0B30;
        level._id_0B32 = [ "gbl_sld4_uhhgg" ];
        level._id_0B31 = level._id_0B32;
        level._id_0B34 = [ "gbl_sld4_imgoodthanks", "gbl_sld4_illbealright", "gbl_sld4_yousavedmylifeoutthereiow", "gbl_sld4_danielsioweyoumylifethank", "gbl_sld4_idbeadeadmanifitwasntfory" ];
        level._id_0B33 = level._id_0B34;
        level._id_0B36 = [ "gbl_sld5_help", "gbl_sld5_icantwalk", "gbl_sld5_icantmove", "gbl_sld5_somebodyhelpme", "gbl_sld5_pleasehelpme" ];
        level._id_0B35 = level._id_0B36;
        level._id_0B38 = [ "gbl_sld5_getmetocover", "gbl_sld5_getmeouttahere" ];
        level._id_0B37 = level._id_0B38;
        level._id_0B3A = [ "gbl_sld5_uhhgg" ];
        level._id_0B39 = level._id_0B32;
        level._id_0B3C = [ "gbl_sld5_imgoodthanks", "gbl_sld5_illbealright", "gbl_sld5_yousavedmylifeoutthereiow", "gbl_sld5_danielsioweyoumylifethank", "gbl_sld5_idbeadeadmanifitwasntfory" ];
        level._id_0B3B = level._id_0B3C;
    }
}

_id_8754()
{
    if ( !common_scripts\utility::_id_562E( level._id_32DF ) )
    {
        var_0 = getentarray( "trigger_multiple_gameplay_drag_ai", "classname" );

        foreach ( var_2 in var_0 )
            thread _id_3387( var_2 );

        level._id_32DF = 1;
    }
}

_id_32D9()
{
    if ( !isdefined( self._id_30BC ) || !self._id_30BC )
        return;

    if ( !_func_0C1( self ) )
    {
        self.type = "human";
        thread animscripts\shg_asm\common\head_tracking::main();
    }

    _id_0290::_id_0AD2( 1 );
}

_id_32D8()
{
    _id_0290::_id_0AD2( 0 );
}

_id_70F2()
{
    self endon( "drag_failed" );
    var_0 = [];
    var_1 = [];

    switch ( self._id_A5D9 )
    {
        case 0:
            var_0 = level._id_0B26;
            var_1 = level._id_0B25;
            break;
        case 1:
            var_0 = level._id_0B2E;
            var_1 = level._id_0B2D;
            break;
        case 2:
            var_0 = level._id_0B36;
            var_1 = level._id_0B35;
            break;
        default:
            var_0 = level._id_0B26;
            var_1 = level._id_0B25;
            break;
    }

    while ( !level.player._id_293E )
    {
        var_2 = common_scripts\utility::random( var_1 );
        var_1 = common_scripts\utility::_id_0F93( var_1, var_2 );

        if ( var_1.size == 0 )
            var_1 = var_0;

        if ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 )
        {
            var_3 = _id_0380::_id_288B( var_2, undefined, self );

            if ( isdefined( var_3 ) )
            {
                thread _id_A898( var_3 );
                _id_0380::_id_288F( var_3, self, "call_done" );
                common_scripts\utility::_id_A732( "call_done", "stop_drag_vo" );
                self notify( "drag_vo_done" );
            }
        }

        var_4 = _func_0A5( 2.0, 5.0 );
        wait( var_4 );
    }
}

_id_70F3()
{
    var_0 = [];
    var_1 = [];

    switch ( self._id_A5D9 )
    {
        case 0:
            var_0 = level._id_0B28;
            var_1 = level._id_0B27;
            break;
        case 1:
            var_0 = level._id_0B30;
            var_1 = level._id_0B2F;
            break;
        case 2:
            var_0 = level._id_0B38;
            var_1 = level._id_0B37;
            break;
        default:
            var_0 = level._id_0B28;
            var_1 = level._id_0B27;
            break;
    }

    var_2 = _func_0A5( 3.0, 5.0 );
    wait( var_2 );

    if ( !common_scripts\utility::_id_562E( self._id_3348 ) && ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 ) )
    {
        var_3 = common_scripts\utility::random( var_1 );
        var_1 = common_scripts\utility::_id_0F93( var_1, var_3 );

        if ( var_1.size == 0 )
            var_1 = var_0;

        var_4 = _id_0380::_id_288B( var_3, undefined, self );

        if ( isdefined( var_4 ) )
        {
            thread _id_A898( var_4 );
            _id_0380::_id_288F( var_4, self, "dragging_call_done" );
            common_scripts\utility::_id_A732( "dragging_call_done", "stop_drag_vo" );
            self notify( "drag_vo_done" );
        }
    }
}

_id_70F5()
{
    var_0 = [];
    var_1 = [];

    switch ( self._id_A5D9 )
    {
        case 0:
            var_0 = level._id_0B2C;
            var_1 = level._id_0B2B;
            break;
        case 1:
            var_0 = level._id_0B34;
            var_1 = level._id_0B33;
            break;
        case 2:
            var_0 = level._id_0B3C;
            var_1 = level._id_0B3B;
            break;
        default:
            var_0 = level._id_0B2C;
            var_1 = level._id_0B2B;
            break;
    }

    var_2 = _func_0A5( 2.0, 3.0 );
    wait( var_2 );

    if ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 )
    {
        var_3 = common_scripts\utility::random( var_1 );
        var_1 = common_scripts\utility::_id_0F93( var_1, var_3 );

        if ( var_1.size == 0 )
            var_1 = var_0;

        var_4 = _id_0380::_id_288B( var_3, undefined, self );

        if ( isdefined( var_4 ) )
        {
            thread _id_A898( var_4 );
            _id_0380::_id_288F( var_4, self, "safe_call_done" );
            common_scripts\utility::_id_A732( "safe_call_done", "stop_drag_vo" );
            self notify( "drag_vo_done" );
        }
    }
}

_id_70F4()
{
    var_0 = [];
    var_1 = [];

    switch ( self._id_A5D9 )
    {
        case 0:
            var_0 = level._id_0B2A;
            var_1 = level._id_0B29;
            break;
        case 1:
            var_0 = level._id_0B32;
            var_1 = level._id_0B31;
            break;
        case 2:
            var_0 = level._id_0B3A;
            var_1 = level._id_0B39;
            break;
        default:
            var_0 = level._id_0B2A;
            var_1 = level._id_0B29;
            break;
    }

    if ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 )
    {
        var_2 = common_scripts\utility::random( var_1 );
        var_1 = common_scripts\utility::_id_0F93( var_1, var_2 );

        if ( var_1.size == 0 )
            var_1 = var_0;

        var_3 = _id_0380::_id_288B( var_2, undefined, self );

        if ( isdefined( var_3 ) )
        {
            thread _id_A898( var_3 );
            _id_0380::_id_288F( var_3, self, "fail_call_done" );
            common_scripts\utility::_id_A732( "fail_call_done", "stop_drag_vo" );
            self notify( "drag_vo_done" );
        }
    }
}

_id_A898( var_0 )
{
    self endon( "death" );
    self endon( "drag_vo_done" );
    level waittill( "dialogue started" );
    self notify( "stop_drag_vo" );
    _id_0380::_id_2893( var_0, 0.05 );
}

_id_70EA()
{
    var_0 = common_scripts\utility::random( level._id_2A1E );
    level._id_2A1E = common_scripts\utility::_id_0F93( level._id_2A1E, var_0 );

    if ( level._id_2A1E.size == 0 )
        level._id_2A1E = level._id_2A1F;

    level.player _id_02A8::_id_859E( level.player );
    level _id_0321::_id_2EC5( var_0 );
    level.player _id_02A8::_id_23CE( level.player, var_0 );
}

_id_70EB()
{
    var_0 = common_scripts\utility::random( level._id_2A20 );
    level._id_2A20 = common_scripts\utility::_id_0F93( level._id_2A20, var_0 );

    if ( level._id_2A20.size == 0 )
        level._id_2A20 = level._id_2A21;

    level.player _id_02A8::_id_859E( level.player );
    level _id_0321::_id_2EC5( var_0 );
    level.player _id_02A8::_id_23CE( level.player, var_0 );
}

_id_70E9()
{
    var_0 = common_scripts\utility::random( level._id_2A1C );
    level._id_2A1C = common_scripts\utility::_id_0F93( level._id_2A1C, var_0 );

    if ( level._id_2A1C.size == 0 )
        level._id_2A1C = level._id_2A1D;

    var_1 = _func_0A5( 1.0, 2.0 );
    wait( var_1 );
    level.player _id_02A8::_id_859E( level.player );
    level _id_0321::_id_2EC5( var_0 );
    level.player _id_02A8::_id_23CE( level.player, var_0 );
}
