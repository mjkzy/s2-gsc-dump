// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachemodel( "drop_pouch" );
    _func_13F( "combathigh_overlay" );
    _func_13F( "combathigh_overlay_dark_edges" );
    _func_0F8( "allies" );
    _func_0F8( "axis" );
    _func_0F8( "team3" );
    _func_0F8( "civilian" );

    foreach ( var_1 in level.players )
        var_1 _meth_8173( "allies" );

    if ( !isdefined( level._id_94C8 ) )
        level._id_94C8 = [];

    level._id_94C8["regular"] = ::_id_94C7;
    level._id_94C8["elite"] = ::_id_94C6;

    if ( !isdefined( level._id_9845 ) )
        level._id_9845 = [];

    level._id_9845["allies"] = ::_id_9002;
    level._id_9845["axis"] = ::_id_9003;
    level._id_9845["team3"] = ::_id_9005;
    level._id_9845["neutral"] = ::_id_9004;

    if ( !isdefined( level._id_2BA0 ) )
        level._id_2BA0 = 2048;

    if ( !isdefined( level._id_2B9F ) )
        level._id_2B9F = 512;

    level._id_47F5 = [];
    level._id_84BF = [];
    level._id_84BE["entity"] = ::_id_47F9;
    level._id_84BE["node"] = ::_id_47FA;
    level._id_84BE["struct"] = ::_id_47FB;
    level._id_0596 = [];

    if ( !isdefined( level._id_2AA2 ) )
        level._id_2AA2 = [];

    var_3 = _func_0CD();
    common_scripts\utility::_id_0FB2( var_3, ::_id_8FE8 );
    var_4 = _func_0CC();
    common_scripts\utility::_id_0FB2( var_4, ::_id_5DDC );
    common_scripts\utility::_id_0FB2( var_4, ::_id_900A );
}

_id_904B()
{

}

_id_904C()
{

}

_id_904A( var_0 )
{

}

_id_0BA7()
{

}

_id_94C7()
{

}

_id_94C6()
{
    self._id_35D4 = 1;
    self._id_3289 = 0.5;

    if ( !isdefined( self._id_80F9 ) )
        self._id_15F2 = 2.0;

    self._id_0A61 = 1;
    self._id_0104 = 100;
    _id_0321::_id_0913( ::_id_6DE5 );
}

_id_9002()
{
    self._id_01BD = 0;
    thread _id_0C44();
}

_id_0C44()
{
    common_scripts\utility::_id_A732( "death", "pain_death" );
    _id_351E();
}

_id_9003()
{
    if ( self.type == "human" && !isdefined( level._id_2F88 ) )
        thread _id_3470();

    _id_0321::_id_0913( _id_02BA::_id_1374 );

    if ( isdefined( self._id_813F ) )
        self._id_0057 = self._id_813F;
}

_id_9005()
{
    _id_9003();
}

_id_9004()
{

}

_id_6DE5( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "death" );

    if ( self.health <= 0 )
        return;

    if ( var_0 >= self._id_0104 )
    {
        var_7 = self._id_0104;
        self._id_0104 = var_7 * 3;
        wait 5;
        self._id_0104 = var_7;
    }
}

_id_1D79( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( self ) || self.health <= 0 )
        return;

    if ( isdefined( self._id_5F6E ) && self._id_5F6E )
        return;

    if ( !issubstr( var_4, "BULLET" ) )
        return;

    var_7 = self._id_1D79;

    if ( var_0 < self._id_1D79 )
        var_7 = var_0;

    self.health = self.health + var_7;
}

_id_5DDC()
{
    if ( isdefined( self._id_814E ) )
        thread _id_0A7E();

    if ( isdefined( self._id_80FC ) )
        _id_10D2();

    if ( isdefined( self.target ) )
        _id_276E();
}

_id_8FE8()
{
    self endon( "death" );
    level endon( "spawn_prethink_stop" );

    if ( !isdefined( self._id_8164 ) )
        self._id_8164 = "recruit";

    if ( !_id_8B76( self._id_8164 ) )
        _id_0321::_id_8445( 0 );

    if ( isdefined( self._id_814E ) )
        thread _id_904E();

    if ( isdefined( self._id_80FC ) )
        _id_10D8();

    if ( isdefined( self.target ) )
        _id_276E();

    if ( !isdefined( self._id_8FB9 ) )
        self._id_8FB9 = [];

    for (;;)
    {
        var_0 = undefined;
        self waittill( "spawned", var_0 );

        if ( !isalive( var_0 ) )
            continue;

        var_0._id_8FB8 = self._id_8FB9;
        var_0._id_0186 = self;

        if ( !isdefined( var_0.targetname ) && isdefined( self.targetname ) )
            var_0.targetname = self.targetname + "_AI";

        if ( isdefined( self.targetname ) )
            var_0 thread _id_900A( self.targetname );
        else
            var_0 thread _id_900A();

        if ( self._id_005C == 0 )
            self notify( "spawner_emptied" );
    }
}

_id_900A( var_0 )
{
    _id_900B( var_0 );
    self endon( "death" );
    thread _id_7F71();
    self._id_3BAA = 1;
    self notify( "finished spawning" );

    if ( self.team == "allies" )
        thread _id_3EA8();
}

_id_900B( var_0 )
{
    if ( !isdefined( self._id_A01E ) )
        _id_0321::_id_8402();

    level thread _id_02B8::_id_3EAE( self );
    thread _id_29AD();
    thread _id_9730();
    thread _id_2A98();
    self._id_01CE = 16;

    if ( self.team == "allies" )
        self._id_0025 = 1;
    else
        self._id_0025 = 0;

    _id_524E();
    _id_51D7();
    _id_5249();
    _id_0321::_id_0913( ::_id_1DAD );
    self [[ level._id_9845[self.team] ]]();
    self thread [[ level._id_94C8[self._id_94C5] ]]();
    thread _id_02A7::_id_6377();
    _id_0287::_id_0AAB();

    if ( isdefined( self._id_826E ) )
    {
        self _meth_81A3( level.player );
        return;
    }

    if ( isdefined( self._id_82A2 ) )
    {
        if ( isdefined( self._id_82A4 ) )
        {
            var_1 = level._id_9365[self._id_82A4];
            self thread [[ var_1 ]]();
        }
        else
            self thread [[ level._id_47D3["_spawner_stealth_default"] ]]();
    }

    if ( isdefined( self._id_81DA ) )
    {
        self thread [[ level._id_47D3["_idle_call_idle_func"] ]]();
        return;
    }

    if ( isdefined( self._id_8266 ) && !isdefined( self._id_8208 ) )
    {
        if ( _func_30E( self._id_8266 ) )
            self._id_8266 = int( self._id_8266 );

        thread _id_02E1::_id_6EF7();
        return;
    }

    if ( isdefined( self._id_8208 ) )
    {
        _id_84BD();
        self _meth_81A2( self.origin );
        return;
    }

    if ( isdefined( self._id_81DB ) )
        self thread [[ level._id_47D3["_idle_call_idle_func"] ]]();

    _id_84BD();

    if ( isdefined( self.target ) )
        thread _id_47F8();
}

_id_8BBD()
{

}

_id_29AD()
{
    self._id_299C = [];

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
        thread _id_02BE::_id_2FE1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( isdefined( var_1 ) && isplayer( var_1 ) )
        {
            var_10 = var_1 getcurrentweapon();

            if ( isdefined( var_10 ) && _id_0321::_id_5795( var_10 ) && isdefined( var_4 ) && ( var_4 == "MOD_PISTOL_BULLET" || var_4 == "MOD_RIFLE_BULLET" ) )
            {
                var_1 thread _id_02E7::_id_7BD1();

                if ( isdefined( var_9 ) && level._id_11CB._id_4DEB == 1 )
                    _id_0363::_id_8D74( "aud_focus_mode_bullet_hit", var_9 );
            }

            if ( isdefined( self ) )
                self._id_4DCC = 1;
        }

        if ( isdefined( self ) )
        {
            foreach ( var_12 in self._id_299C )
                self thread [[ var_12 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_7 );
        }

        if ( !isalive( self ) || self._id_0073 )
            break;
    }
}

_id_9730()
{
    if ( isdefined( level._id_66FD ) && level._id_66FD != 1 )
        return;

    if ( isdefined( level._id_5CC2 ) && !level._id_5CC2 )
        return;

    _id_0321::_id_0913( ::_id_972F );
}

_id_972F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( self ) )
        return;

    if ( isalive( self ) )
        return;

    if ( var_4 != "MOD_CRUSH" && var_4 != "MOD_TRIGGER_HURT" && var_4 != "MOD_IMPACT" )
        return;

    if ( !isalive( var_1 ) )
        return;

    if ( !isdefined( var_1._id_01C8 ) )
        return;

    if ( var_1 _id_0323::_id_570E() )
        return;

    if ( !isdefined( self._id_6737 ) )
        self _meth_8028();

    if ( !isdefined( self ) )
        return;

    _id_0321::_id_7C7C( ::_id_972F );
}

_id_2A98()
{
    if ( !isdefined( self._id_2A87 ) )
        self._id_2A87 = [];

    self waittill( "death", var_0, var_1, var_2 );
    level notify( "ai_killed", self );

    if ( !isdefined( self ) )
        return;

    var_3 = self.team;

    if ( isdefined( var_0 ) )
    {
        if ( var_3 == "axis" || var_3 == "team3" )
        {
            var_4 = undefined;

            if ( isdefined( var_0._id_1180 ) )
            {
                if ( isdefined( var_0._id_57C5 ) && var_0._id_57C5 )
                    var_4 = "sentry";

                if ( isdefined( var_0._id_0075 ) )
                    var_4 = "destructible";

                var_0 = var_0._id_1180;
            }
            else if ( isdefined( var_0._id_0117 ) )
            {
                if ( _func_0C1( var_0 ) && isplayer( var_0._id_0117 ) )
                    var_4 = "friendly";

                var_0 = var_0._id_0117;
            }
            else if ( isdefined( var_0._id_29D4 ) )
            {
                if ( isdefined( var_0._id_0075 ) )
                    var_4 = "destructible";

                var_0 = var_0._id_29D4;
            }

            var_5 = 0;

            if ( isplayer( var_0 ) )
                var_5 = 1;
            else
            {
                var_6 = level.player _meth_85E2();

                if ( isdefined( level.player _meth_85E2() ) && var_6 == var_0 )
                {
                    var_0 = level.player;
                    var_5 = 1;
                }
            }

            if ( isdefined( self._id_8243 ) && self._id_8243 )
            {

            }
            else if ( var_5 )
                var_0 _id_02E7::_id_7BB3( self, var_1, var_2, var_4 );
            else if ( isdefined( self._id_4DCC ) && self._id_4DCC && !isplayer( var_0 ) )
                level.player _id_02DC::_id_7B9D();
        }

        _id_600C( var_3 );
    }

    foreach ( var_8 in self._id_2A87 )
    {
        if ( isdefined( var_8["param5"] ) )
        {
            self thread [[ var_8["function"] ]]( var_8["param1"], var_8["param2"], var_8["param3"], var_8["param4"], var_8["param5"] );
            continue;
        }

        if ( isdefined( var_8["param4"] ) )
        {
            self thread [[ var_8["function"] ]]( var_8["param1"], var_8["param2"], var_8["param3"], var_8["param4"] );
            continue;
        }

        if ( isdefined( var_8["param3"] ) )
        {
            self thread [[ var_8["function"] ]]( var_8["param1"], var_8["param2"], var_8["param3"] );
            continue;
        }

        if ( isdefined( var_8["param2"] ) )
        {
            self thread [[ var_8["function"] ]]( var_8["param1"], var_8["param2"] );
            continue;
        }

        if ( isdefined( var_8["param1"] ) )
        {
            self thread [[ var_8["function"] ]]( var_8["param1"] );
            continue;
        }

        self thread [[ var_8["function"] ]]();
    }
}

_id_600C( var_0 )
{
    if ( isdefined( self ) )
    {
        var_1 = getdvarfloat( "5204", 92.0 );
        var_2 = var_1 + 100.0;

        foreach ( var_4 in level._id_A3FA )
        {
            foreach ( var_6 in var_4 )
            {
                if ( isdefined( var_6 ) && distancesquared( self.origin, var_6.origin ) < var_2 * var_2 )
                    var_6 _meth_8671( self.team, self.origin, var_1 );
            }
        }
    }
}

_id_276E()
{
    var_0 = _id_41AE();
    _id_526B( var_0 );
}

_id_526B( var_0 )
{
    var_1 = 0;

    for (;;)
    {
        var_2 = var_0[var_1];

        if ( isdefined( var_2 ) )
        {
            if ( isdefined( var_2._id_81A0 ) && !common_scripts\utility::_id_3C83( var_2._id_81A0 ) )
                common_scripts\utility::flag_init( var_2._id_81A0 );

            if ( isdefined( var_2._id_81A3 ) && !common_scripts\utility::_id_3C83( var_2._id_81A3 ) )
                common_scripts\utility::flag_init( var_2._id_81A3 );

            if ( isdefined( var_2._id_819B ) && !common_scripts\utility::_id_3C83( var_2._id_819B ) )
                common_scripts\utility::flag_init( var_2._id_819B );

            if ( isdefined( var_2.target ) )
            {
                var_3 = var_2 _id_41AE();
                var_0 = common_scripts\utility::_id_0F8C( var_0, var_3 );
            }
        }

        var_1++;

        if ( var_1 >= var_0.size )
            return;
    }
}

_id_8B76( var_0 )
{
    switch ( var_0 )
    {
        case "recruit":
            if ( level._id_3FD4 >= 0 )
                return 1;

            break;
        case "normal":
            if ( level._id_3FD4 >= 1 )
                return 1;

            break;
        case "hardened":
            if ( level._id_3FD4 >= 2 )
                return 1;

            break;
        case "veteran":
            if ( level._id_3FD4 >= 3 )
                return 1;

            break;
    }

    return 0;
}

_id_7F71()
{
    if ( !isdefined( self._id_8FB8 ) )
        return;

    foreach ( var_1 in self._id_8FB8 )
    {
        if ( isdefined( var_1["param5"] ) )
        {
            self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"], var_1["param4"], var_1["param5"] );
            continue;
        }

        if ( isdefined( var_1["param4"] ) )
        {
            self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"], var_1["param4"] );
            continue;
        }

        if ( isdefined( var_1["param3"] ) )
        {
            self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"] );
            continue;
        }

        if ( isdefined( var_1["param2"] ) )
        {
            self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"] );
            continue;
        }

        if ( isdefined( var_1["param1"] ) )
        {
            self thread [[ var_1["function"] ]]( var_1["param1"] );
            continue;
        }

        self thread [[ var_1["function"] ]]();
    }

    var_3 = common_scripts\utility::_id_98E7( isdefined( level._id_A3B9 ) && level._id_A3B9 && self._id_003B == "script_vehicle", self._id_82B2, self.team );

    if ( isdefined( var_3 ) )
    {
        foreach ( var_1 in level._id_8FB8[var_3] )
        {
            if ( isdefined( var_1["param5"] ) )
            {
                self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"], var_1["param4"], var_1["param5"] );
                continue;
            }

            if ( isdefined( var_1["param4"] ) )
            {
                self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"], var_1["param4"] );
                continue;
            }

            if ( isdefined( var_1["param3"] ) )
            {
                self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"], var_1["param3"] );
                continue;
            }

            if ( isdefined( var_1["param2"] ) )
            {
                self thread [[ var_1["function"] ]]( var_1["param1"], var_1["param2"] );
                continue;
            }

            if ( isdefined( var_1["param1"] ) )
            {
                self thread [[ var_1["function"] ]]( var_1["param1"] );
                continue;
            }

            self thread [[ var_1["function"] ]]();
        }
    }

    self._id_8FB8 = undefined;
}

_id_524E()
{
    _id_0321::_id_845C();

    if ( isdefined( self._id_81CF ) )
        self._id_00B2 = self._id_81CF;
    else
        self._id_00B2 = 3;
}

_id_51D7()
{
    _id_02BA::_id_2B95();
    _id_02BA::_id_00B3();
}

_id_5249()
{
    if ( isdefined( self._id_80F9 ) )
        self._id_15F2 = self._id_80F9;

    if ( isdefined( self._id_810E ) )
        self._id_0022 = self._id_810E;

    if ( isdefined( self._id_8125 ) )
        _id_0321::_id_841E( self._id_8125 );

    if ( isdefined( self._id_8143 ) )
        self._id_0147 = 1;

    if ( isdefined( self._id_8148 ) )
        _id_0321::_id_3617( self._id_8148 );

    if ( isdefined( self._id_814E ) )
        thread _id_0A7E();

    if ( isdefined( self._id_8163 ) )
        self._id_0076 = 1;

    if ( isdefined( self._id_8170 ) )
        self._id_324D = 1;

    if ( isdefined( self._id_818B ) )
        self._id_00FA = self._id_818B;

    if ( isdefined( self._id_8191 ) )
    {
        self._id_0094 = level.player;
        level.player.targetname = "player";
    }

    if ( isdefined( self._id_8199 ) )
        self._id_0098 = 1;

    if ( isdefined( self._id_81A5 ) )
    {
        self._id_00B4 = "flash_grenade";
        self._id_00B2 = self._id_81A5;
    }

    if ( isdefined( self._id_81AD ) )
        _id_0321::_id_84A1( self._id_81AD );

    if ( isdefined( self._id_81CB ) )
        self._id_00AC = self._id_81CB;
    else
        self._id_00AC = level._id_2B9F;

    if ( isdefined( self._id_81DD ) )
    {
        self._id_00CA = 1;
        self _meth_8162();
    }

    if ( isdefined( self._id_81DE ) )
        self._id_00CE = 1;

    if ( isdefined( self._id_81DC ) )
        self._id_00D2 = 1;

    if ( isdefined( self._id_81F1 ) )
        self._id_0794._id_2F8D = 1;

    if ( isdefined( self._id_8245 ) )
        self._id_8C84 = 1;

    if ( isdefined( self._id_8248 ) )
    {
        if ( _func_031( self._id_8248 ) )
        {

        }
        else
        {

        }

        self._id_0082 = 0;
    }

    if ( isdefined( self._id_824D ) )
        _id_0321::_id_2F5E();

    if ( isdefined( self._id_825A ) )
        self._id_0118 = 1;

    if ( isdefined( self._id_8263 ) )
        self._id_011D = self._id_8263;

    if ( isdefined( self._id_8264 ) )
        self._id_011E = self._id_8264;

    if ( isdefined( self._id_8277 ) )
        _id_0321::_id_363C();

    if ( isdefined( self._id_8284 ) )
        self._id_0100 = self._id_8284;

    if ( isdefined( self._id_829A ) )
        self.health = self._id_829A;

    if ( isdefined( self._id_829D ) )
        thread _id_9253();

    if ( isdefined( self._id_82B6 ) )
        self _meth_8173( self._id_82B6 );
    else if ( self.team == "neutral" )
        self _meth_8173( "civilian" );
    else
        self _meth_8173( self.team );

    if ( isdefined( self._id_81AC ) )
    {

    }
}

_id_5228( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2._id_82B2 ) )
        {
            var_2 _meth_8063( 0, "all" );
            var_2 _meth_8063( 1, var_2._id_82B2 );
        }
    }
}

_id_9253()
{
    self endon( "death" );
    _id_0290::_id_0ACD( "exits", 0 );
    self._id_01A8 = 0;
    wait 3.0;
    _id_0290::_id_0ACD( "exits", 1 );
    self._id_01A8 = 1;
}

_id_47F8( var_0, var_1 )
{
    var_2 = _id_41AE( var_0, var_1 );

    if ( var_2.size == 0 )
    {
        self notify( "reached_path_end" );
        return;
    }

    _id_47FC( var_2 );
}

_id_47FC( var_0 )
{
    self notify( "stop_going_to_node" );
    self endon( "stop_going_to_node" );
    self endon( "death" );

    for (;;)
    {
        var_1 = var_0[0];

        if ( isdefined( var_1.classname ) && issubstr( var_1.classname, "misc_turret" ) )
        {
            if ( !var_1 _id_031A::_id_9F0D() && getdvar( "1673" ) == "cobra" )
                break;

            if ( !var_1._id_9F3D._id_A571 )
            {
                var_1._id_9F3D._id_A571 = 1;
                var_1 = var_1._id_9F3D;
                var_1._id_47F6 = "node";
            }
            else
            {
                var_1._id_9F3D._id_A571 = 0;
                break;
            }
        }

        if ( isdefined( var_1.radius ) )
            self._id_00AE = var_1.radius;
        else
            self._id_00AE = level._id_2BA0;

        if ( isdefined( var_1._id_00BD ) )
            self._id_00AC = var_1._id_00BD;
        else
            self._id_00AC = level._id_2B9F;

        self [[ level._id_84BE[var_1._id_47F6] ]]( var_1 );
        self waittill( "goal" );
        var_1 notify( "trigger", self );

        if ( isdefined( var_1._id_81A0 ) )
            common_scripts\utility::flag_set( var_1._id_81A0, self );

        if ( isdefined( var_1._id_819B ) )
            common_scripts\utility::_id_3C7B( var_1._id_819B, self );

        if ( isdefined( var_1._id_8183 ) )
            common_scripts\utility::_id_379A( var_1._id_8183 );

        if ( isdefined( var_1._id_0165 ) )
            self notify( var_1._id_0165 );

        var_1 common_scripts\utility::script_delay();

        if ( isdefined( var_1._id_81A3 ) )
            common_scripts\utility::_id_3C9F( var_1._id_81A3 );

        var_1 common_scripts\utility::_id_8155();

        if ( isdefined( var_1._id_8279 ) )
            _id_47FD( var_1 );

        if ( !isdefined( var_1.target ) )
            break;

        var_0 = var_1 _id_41AE();

        if ( var_0.size == 0 )
            break;
    }

    self notify( "reached_path_end" );

    if ( isdefined( self._id_81B0 ) && self._id_81B0 )
        return;

    if ( isdefined( self _meth_81A6() ) )
        self _meth_81A5( self _meth_81A6() );
    else
        self._id_00AE = level._id_2BA0;
}

_id_9836( var_0 )
{
    if ( !isdefined( var_0.target ) )
        return 0;

    var_1 = getentarray( var_0.target, "targetname" );

    if ( !var_1.size )
        return 0;

    var_2 = undefined;

    foreach ( var_4 in var_1 )
    {
        if ( var_4.classname == "misc_turret" )
        {
            var_2 = var_4;
            break;
        }
    }

    if ( !isdefined( var_2 ) )
        return 0;

    thread _id_A1D3( var_2 );
    return 1;
}

_id_A1D3( var_0 )
{

}

_id_0927( var_0, var_1 )
{
    if ( !isdefined( level._id_2AA2 ) )
        level._id_2AA2 = [];

    if ( !isdefined( level._id_2AA2[var_0._id_814E] ) )
        level._id_2AA2[var_0._id_814E] = [];

    if ( !isdefined( level._id_2AA2[var_0._id_814E][var_1] ) )
        level._id_2AA2[var_0._id_814E][var_1] = [];

    if ( !common_scripts\utility::_id_3C83( var_0._id_814E ) )
        common_scripts\utility::flag_init( var_0._id_814E );

    level._id_2AA2[var_0._id_814E][var_1] = common_scripts\utility::_id_0F6F( level._id_2AA2[var_0._id_814E][var_1], var_0 );
}

_id_7C86( var_0, var_1 )
{
    level._id_2AA2[var_0._id_814E][var_1] = common_scripts\utility::_id_0F93( level._id_2AA2[var_0._id_814E][var_1], var_0 );
}

_id_7CC1( var_0, var_1 )
{
    level._id_2AA2[var_0][var_1] = common_scripts\utility::_id_0FA0( level._id_2AA2[var_0][var_1] );
}

_id_37C8( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) && var_2 == 1 && self._id_005C == 0 )
        return 0;

    _id_0927( self, var_0 );
    var_3 = self._id_814E;
    self [[ var_1 ]]();

    if ( _func_279( self ) )
        _id_7CC1( var_3, var_0 );
    else
        _id_7C86( self, var_0 );

    _id_A0A0( var_3 );
}

_id_904E()
{
    _id_37C8( "spawner", ::_id_8FC2, 1 );
}

_id_0A7E()
{
    _id_37C8( "ai", ::_id_A721, 0 );
}

_id_A2F7()
{
    _id_37C8( "vehicle", ::_id_A72F, 0 );
}

_id_A3BE()
{
    _id_37C8( "vehicle_spawner", ::_id_8FC2, 0 );
}

_id_A0A0( var_0 )
{
    level notify( "updating_deathflag_" + var_0 );
    level endon( "updating_deathflag_" + var_0 );
    waittillframeend;

    foreach ( var_3, var_2 in level._id_2AA2[var_0] )
    {
        if ( getarraykeys( var_2 ).size > 0 )
            return;
    }

    common_scripts\utility::flag_set( var_0 );
}

_id_10D8()
{
    if ( self._id_005C <= 0 )
        return;

    if ( !isdefined( level._id_0596[self._id_80FC] ) )
        _id_0B53( self._id_80FC );

    thread _id_0B57( _id_406A( self._id_80FC ) );
}

_id_10D2()
{
    if ( !isdefined( level._id_0596[self._id_80FC] ) )
        _id_0B53( self._id_80FC );

    thread _id_0B54( _id_406A( self._id_80FC ) );
}

_id_0B53( var_0 )
{
    level._id_0596[var_0] = spawnstruct();
    level._id_0596[var_0]._id_0A62 = [];
    level._id_0596[var_0]._id_905E = [];
}

_id_406A( var_0 )
{
    return level._id_0596[var_0];
}

_id_0B57( var_0 )
{
    self endon( "death" );
    var_0._id_905E = common_scripts\utility::_id_0F6F( var_0._id_905E, self );
    thread _id_0B55( var_0 );
    thread _id_0B56( var_0 );

    while ( self._id_005C )
    {
        self waittill( "spawned", var_1 );

        if ( _id_0321::_id_8FA3( var_1 ) )
            continue;

        var_1 thread _id_0B54( var_0 );
    }

    waittillframeend;

    if ( !_func_279( self ) && common_scripts\utility::_id_0F79( var_0._id_905E, self ) )
        var_0._id_905E = common_scripts\utility::_id_0F93( var_0._id_905E, self );
}

_id_0B55( var_0 )
{
    self waittill( "death" );

    if ( _func_279( self ) )
        var_0._id_905E = common_scripts\utility::_id_0FA0( var_0._id_905E );
    else if ( common_scripts\utility::_id_0F79( var_0._id_905E, self ) )
        var_0._id_905E = common_scripts\utility::_id_0F93( var_0._id_905E, self );
}

_id_0B56( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        for (;;)
        {
            self waittill( "spawner_emptied" );
            waittillframeend;

            if ( self._id_005C == 0 )
                break;
        }

        if ( !_func_279( self ) && common_scripts\utility::_id_0F79( var_0._id_905E, self ) )
            var_0._id_905E = common_scripts\utility::_id_0F93( var_0._id_905E, self );

        while ( self._id_005C <= 0 )
            waitframe();

        if ( !_func_279( self ) && !common_scripts\utility::_id_0F79( var_0._id_905E, self ) )
            var_0._id_905E = common_scripts\utility::_id_0F6F( var_0._id_905E, self );
    }
}

_id_0B54( var_0 )
{
    var_0._id_0A62 = common_scripts\utility::_id_0F6F( var_0._id_0A62, self );
    _id_A721();

    if ( _func_279( self ) )
        var_0._id_0A62 = common_scripts\utility::_id_0FA0( var_0._id_0A62 );
    else if ( common_scripts\utility::_id_0F79( var_0._id_0A62, self ) )
        var_0._id_0A62 = common_scripts\utility::_id_0F93( var_0._id_0A62, self );
}

_id_41AE( var_0, var_1 )
{
    var_2 = [];

    if ( isdefined( var_0 ) )
    {
        var_0._id_47F6 = var_1;
        var_2[0] = var_0;
    }
    else if ( isdefined( level._id_47F5[self.target] ) )
    {
        if ( level._id_47F5[self.target].size > 0 )
        {
            var_3 = level._id_47F5[self.target][0];
            level._id_47F5[self.target] = common_scripts\utility::_id_0F93( level._id_47F5[self.target], var_3 );
            level._id_47F5[self.target] = common_scripts\utility::_id_0F6F( level._id_47F5[self.target], var_3 );
        }

        var_2 = level._id_47F5[self.target];
    }
    else
    {
        var_4 = getentarray( self.target, "targetname" );

        foreach ( var_6 in var_4 )
            var_6._id_47F6 = "entity";

        var_2 = common_scripts\utility::_id_0F8C( var_2, var_4 );
        var_8 = _func_0B6( self.target, "targetname" );

        foreach ( var_10 in var_8 )
            var_10._id_47F6 = "node";

        var_2 = common_scripts\utility::_id_0F8C( var_2, var_8 );
        var_12 = common_scripts\utility::_id_46B7( self.target, "targetname" );

        foreach ( var_14 in var_12 )
            var_14._id_47F6 = "struct";

        var_2 = common_scripts\utility::_id_0F8C( var_2, var_12 );
        level._id_47F5[self.target] = var_2;
    }

    return var_2;
}

_id_47F9( var_0 )
{
    if ( var_0.classname == "info_volume" )
    {
        self _meth_81A5( var_0 );
        self notify( "go_to_node_new_goal" );
        return;
    }

    _id_47FB( var_0 );
}

_id_47FB( var_0 )
{
    _id_0321::_id_84BA( var_0 );
    self notify( "go_to_node_new_goal" );
}

_id_47FA( var_0 )
{
    _id_0321::_id_84C0( var_0 );
    self notify( "go_to_node_new_goal" );
}

_id_3470()
{
    var_0 = self.team;
    _id_A730();

    if ( !isdefined( self ) )
        return;

    if ( !self._id_0082 )
        return;

    self._id_00CD = 1;
    var_1 = _id_351E();

    if ( !var_1 )
    {
        if ( self._id_00B2 <= 0 )
            return;

        level._id_66C1--;

        if ( level._id_66C1 > 0 )
            return;

        level._id_66C1 = 3 + randomint( 2 );
        var_2 = 25;
        var_3 = 12;
        var_4 = self.origin + ( randomint( var_2 ) - var_3, randomint( var_2 ) - var_3, 2 ) + ( 0, 0, 42 );
        var_5 = ( 0, randomint( 360 ), 90 );
        thread _id_8FBC( var_4, var_5, self.team );
    }
}

_id_351E()
{
    if ( !isdefined( self ) )
        return;

    var_0 = 25;
    var_1 = 12;
    var_2 = self.origin + ( randomint( var_0 ) - var_1, randomint( var_0 ) - var_1, 0 );

    if ( getdvarint( "disable_player_regen" ) == 1 && _id_02E5::_id_8B40() && _id_02E5::_id_55B6() )
    {
        thread _id_02E5::_id_3480( var_2, self.team );
        return 1;
    }

    return 0;
}

_id_8FBC( var_0, var_1, var_2 )
{
    var_3 = spawn_grenade( var_0, var_2 );
    var_3 setmodel( "drop_pouch" );
    var_3.angles = var_1;
    var_3 _meth_805C();
    wait 0.7;

    if ( !isdefined( var_3 ) )
        return;

    var_3 _meth_805B();
}

_id_8FC4( var_0, var_1, var_2 )
{
    var_3 = spawn( "trigger_radius", var_0, 0, 16, 32 );
    var_4 = spawn( "script_model", var_0 );
    var_4 setmodel( "usa_health_med_01" );
    var_4.angles = var_1;
    var_4 _meth_805C();
    wait 0.7;

    if ( !isdefined( var_4 ) )
        return;

    var_4 _meth_805B();

    while ( isdefined( var_3 ) )
    {
        var_3 waittill( "trigger" );

        if ( level.player.health < level.player.maxhealth )
        {
            var_5 = level.player.health + 15;

            if ( var_5 > level.player.maxhealth )
                var_5 = level.player.maxhealth;

            level.player.health = var_5;
            var_6 = 1;
            var_7 = newhudelem();
            var_7.x = 0;
            var_7.y = 0;
            var_7._id_00C6 = "fullscreen";
            var_7._id_01CA = "fullscreen";
            var_7 setshader( "combathigh_overlay", 640, 480 );
            var_7.alpha = 1;
            var_7 fadeovertime( var_6 );
            var_7.alpha = 0;
            var_4 delete();
            var_3 delete();
            wait( var_6 );
            var_7 destroy();
        }
        else
        {
            var_3 delete();
            waitframe();
            var_3 = spawn( "trigger_radius", var_0, 0, 16, 32 );
        }
    }
}

spawn_grenade( var_0, var_1 )
{
    if ( !isdefined( level._id_4854 ) || !isdefined( level._id_4854[var_1] ) )
    {
        level._id_4855[var_1] = 0;
        level._id_4854[var_1] = [];
    }

    var_2 = level._id_4855[var_1];
    var_3 = level._id_4854[var_1][var_2];

    if ( isdefined( var_3 ) )
        var_3 delete();

    var_4 = "weapon_grenade_frag_usa";

    if ( isdefined( level.player ) )
    {
        if ( randomint( 100 ) < 90 )
            var_4 = "weapon_grenade_frag_usa";
        else
            var_4 = "weapon_grenade_smoke_usa";
    }

    var_3 = spawn( var_4, var_0 );
    level._id_4854[var_1][var_2] = var_3;
    level._id_4855[var_1] = ( var_2 + 1 ) % 16;
    return var_3;
}

_id_8FC2()
{
    self endon( "death" );

    while ( self._id_005C > 0 )
    {
        self waittill( "spawned" );
        waittillframeend;
    }
}

_id_A721()
{
    if ( isdefined( self._id_814F ) )
        _id_A730();
    else
        _id_A72F();
}

_id_A730()
{
    common_scripts\utility::_id_A732( "death", "pain_death" );
}

_id_A72F()
{
    self waittill( "death" );
}

_id_3EA8()
{
    if ( !isdefined( level._id_9AB3 ) )
        level._id_9AB3 = 0;

    level._id_9AB3++;
    self waittill( "death" );
    level notify( "friendly_died" );
    level._id_9AB3--;
}

_id_84BD()
{
    if ( isdefined( self._id_8276 ) )
    {
        self._id_00AE = self._id_8276;
        return;
    }

    if ( !isdefined( self _meth_81A6() ) )
    {
        if ( self.type == "civilian" )
            self._id_00AE = 128;
        else
            self._id_00AE = level._id_2BA0;
    }
}

_id_47FD( var_0 )
{
    var_1 = var_0._id_8279;
    var_2 = var_1 * var_1;

    for (;;)
    {
        if ( distancesquared( level.player.origin, var_0.origin ) < var_2 )
            return;

        waitframe();
    }
}

_id_731B( var_0, var_1 )
{
    if ( isdefined( self._id_81AC ) )
        return 1;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( isalive( var_1 ) && isplayer( var_1 ) )
        return 1;

    if ( isdefined( var_1 ) && var_1.classname == "worldspawn" )
        return 0;

    if ( distance( var_0.origin, level.player.origin ) < 200 )
        return 1;

    return _func_07E( level.player geteye(), var_0 geteye(), 0, undefined );
}

#using_animtree("generic_human");

_id_904F( var_0 )
{
    var_1 = var_0 _meth_8045();
    var_1 _meth_810F( #animtree );

    if ( var_1._id_01D0 != "none" )
    {
        var_2 = _func_041( var_1._id_01D0 );
        var_1 attach( var_2, "tag_weapon_right" );
        var_1 _id_0321::_id_A0D9( var_1._id_01D0 );
    }

    if ( var_1 _meth_8585() )
        var_1 _meth_8584();

    var_1._id_0186 = var_0;
    var_1._id_340E = isdefined( var_0._id_0165 ) && var_0._id_0165 == "drone_delete_on_unload";
    var_0 notify( "drone_spawned", var_1 );

    if ( isdefined( var_0._id_829A ) && isdefined( var_1 ) )
        var_1.health = var_0._id_829A;

    var_1 thread _id_475D();
    return var_1;
}

_id_475D()
{
    self waittill( "death", var_0 );

    if ( isdefined( var_0 ) && var_0 == level.player )
    {
        var_0 _id_02DC::_id_7BC0();
        var_0 _id_031E::_id_4764( 1 );
    }
}

_id_9DB2( var_0 )
{
    var_1 = var_0 common_scripts\utility::_id_4395();

    if ( !common_scripts\utility::_id_3C83( var_1 ) )
        common_scripts\utility::flag_init( var_1 );

    _id_9DB1( var_0, var_1 );
}

_id_9DB1( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 waittill( "trigger", var_2 );
    var_0 common_scripts\utility::script_delay();
    var_3 = getentarray( var_0.target, "targetname" );

    foreach ( var_5 in var_3 )
    {
        if ( var_5._id_003B == "script_vehicle" )
        {
            if ( isdefined( var_5._id_8208 ) && var_5._id_8208 == 1 || !isdefined( var_5.target ) )
                level thread _id_0323::_id_A3B8( var_5 );
            else
                var_5 thread _id_0323::_id_9019();

            continue;
        }

        var_5 thread _id_0321::_id_8F71();
    }

    if ( isdefined( var_1 ) )
        common_scripts\utility::flag_set( var_1, var_2 );
}

_id_9D7C( var_0 )
{
    var_0 endon( "death" );
    var_0 waittill( "trigger" );
    var_0 common_scripts\utility::script_delay();
    var_1 = getentarray( var_0.target, "targetname" );
    common_scripts\utility::_id_0FB2( var_1, ::_id_3D85, var_0 );
}

_id_3D83( var_0 )
{
    common_scripts\utility::_id_0FB2( var_0, ::_id_3D85, undefined );
}

_id_3D85( var_0 )
{
    self endon( "death" );
    self notify( "stop_current_floodspawner" );
    self endon( "stop_current_floodspawner" );
    var_1 = isdefined( var_0 ) && isdefined( var_0._id_8279 );

    while ( self._id_005C > 0 )
    {
        while ( var_1 && !level.player istouching( var_0 ) )
            wait 0.5;

        var_2 = undefined;

        if ( self._id_003B == "script_vehicle" )
        {
            if ( isdefined( self._id_8208 ) && self._id_8208 == 1 || !isdefined( self.target ) )
                var_2 = _id_0323::_id_A3B8( self );
            else
                var_2 = _id_0323::_id_9019();
        }
        else
            var_2 = _id_0321::_id_8F71();

        if ( !isdefined( var_2 ) )
        {
            wait 2;
            continue;
        }

        self notify( "flood_spawn_single", var_2 );
        var_2 thread _id_7C0E( self );
        var_2 waittill( "death", var_3 );

        if ( !_id_731B( var_2, var_3 ) )
            self._id_005C++;

        if ( !isdefined( var_2 ) )
            continue;

        if ( !common_scripts\utility::_id_8155() )
            wait( _func_0A5( 5, 9 ) );
    }
}

_id_7C0E( var_0 )
{
    var_0 endon( "death" );

    if ( isdefined( self._id_81AC ) && self._id_81AC == 1 )
        return;

    self waittill( "death" );

    if ( !isdefined( self ) )
        var_0._id_005C++;
}

_id_3D84()
{
    self notify( "stop current floodspawner" );
}

_id_9D8D( var_0 )
{
    var_0 notify( "stop_current_killspawner" );
    var_0 endon( "stop_current_killspawner" );
    var_0 waittill( "trigger" );
    waittillframeend;
    _id_5A56( var_0._id_81E6 );
}

_id_5A56( var_0 )
{
    var_1 = _func_0CD();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( isdefined( var_1[var_2]._id_81E6 ) && var_1[var_2]._id_81E6 == var_0 )
            var_1[var_2] delete();
    }
}

_id_3A17( var_0 )
{

}

_id_3EBF()
{

}

_id_3EC0()
{

}

_id_9058( var_0 )
{
    if ( !isdefined( var_0._id_0186 ) )
    {

    }

    var_0._id_0186._id_005C = var_0._id_0186._id_005C + 1;
    var_1 = var_0._id_0186;
    var_1._id_005C++;
    var_2 = var_1.origin;
    var_3 = var_1.angles;
    var_1.origin = var_0.origin;
    var_1.angles = var_0.angles;
    var_4 = var_1 _meth_808E();
    var_5 = _id_0321::_id_8FA3( var_4 );

    if ( var_5 )
    {
        waitframe();
        var_4 = var_1 _meth_808E();
    }

    if ( !isdefined( var_4.model ) || var_0.model != var_4.model )
        var_4 setmodel( var_0.model );

    if ( !isdefined( var_4.headmodel ) || var_0.headmodel != var_4.headmodel )
        var_4 codescripts\character::_id_86A0( var_0.headmodel );

    var_4 _meth_83C5( var_0 );
    _id_2668( var_0, var_4 );
    var_1.origin = var_2;
    var_1.angles = var_3;
    var_0 delete();
    var_6 = var_4._id_011F;
    return var_4;
}

_id_9057( var_0 )
{
    var_1 = spawnstruct();
    _id_2668( var_0, var_1 );
    var_0 delete();
    return var_1;
}

_id_9056( var_0 )
{
    return _id_5421( var_0, 1 );
}

_id_5421( var_0, var_1 )
{
    var_2 = var_0._id_0186;
    var_3 = var_2.origin;
    var_4 = var_2.angles;
    var_2.origin = var_0.origin;
    var_2.angles = var_0.angles;
    var_5 = var_2 _id_0321::_id_3440();

    if ( !isdefined( var_5 ) )
    {

    }

    var_5 setmodel( var_0.model );
    var_5 codescripts\character::_id_86A0( var_0.headmodel );

    if ( var_1 )
        var_5 _meth_83C5( var_0 );

    var_2.origin = var_3;
    var_2.angles = var_4;
    _id_2668( var_0, var_5 );

    if ( var_1 )
        var_0 delete();

    var_5 notify( "drone_stop" );
    return var_5;
}

_id_2668( var_0, var_1 )
{
    var_1._id_0186 = var_0._id_0186;

    if ( !_func_0C1( var_1 ) )
    {
        var_1.origin = var_0.origin;
        var_1.angles = var_0.angles;
    }

    var_1._id_A345 = var_0._id_A345;
    var_1._id_A390 = var_0._id_A390;
    var_1._id_9169 = var_0._id_9169;
    var_1._id_3E0D = var_0._id_3E0D;

    if ( !isdefined( var_1.classname ) )
        var_1.model = var_0.model;

    var_1.headmodel = var_0.headmodel;
}

_id_1DAD( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( var_4 == "MOD_BURNED" )
    {
        if ( !common_scripts\utility::_id_3798( "imBurning_Owwwwwww" ) )
            common_scripts\utility::_id_3799( "imBurning_Owwwwwww" );

        if ( common_scripts\utility::_id_3794( "imBurning_Owwwwwww" ) || _id_0321::_id_5590() )
            return;
        else
        {
            common_scripts\utility::_id_379A( "imBurning_Owwwwwww" );
            _id_0363::_id_8D74( "aud_fire_death_scream" );
        }
    }
}
