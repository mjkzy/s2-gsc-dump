// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5193( var_0 )
{
    level._id_24FD = [];
    level._id_24FD[level._id_24FD.size] = "r";
    level._id_24FD[level._id_24FD.size] = "b";
    level._id_24FD[level._id_24FD.size] = "y";
    level._id_24FD[level._id_24FD.size] = "c";
    level._id_24FD[level._id_24FD.size] = "g";
    level._id_24FD[level._id_24FD.size] = "p";
    level._id_24FD[level._id_24FD.size] = "o";
    level._id_0FC2 = [];
    level._id_0FC2["axis"] = [];
    level._id_0FC2["allies"] = [];
    level._id_0FC3 = [];
    level._id_0FC3["axis"] = [];
    level._id_0FC3["allies"] = [];
    level._id_24EF = [];
    level._id_24EF["allies"] = "allies";
    level._id_24EF["axis"] = "axis";
    level._id_24EF["team3"] = "axis";
    level._id_24EF["neutral"] = "neutral";
    var_1 = [];
    var_1 = common_scripts\utility::_id_0F73( var_1, getentarray( "trigger_multiple", "code_classname" ) );
    var_1 = common_scripts\utility::_id_0F73( var_1, getentarray( "trigger_radius", "code_classname" ) );
    var_1 = common_scripts\utility::_id_0F73( var_1, getentarray( "trigger_once", "code_classname" ) );
    var_2 = getentarray( "info_volume", "code_classname" );

    foreach ( var_4 in var_0 )
    {
        if ( isdefined( var_4._id_813B ) )
            var_4 _id_0949( var_4._id_813B, "allies" );

        if ( isdefined( var_4._id_813C ) )
            var_4 _id_0949( var_4._id_813C, "axis" );
    }

    foreach ( var_7 in var_2 )
    {
        if ( isdefined( var_7._id_813B ) )
            var_7 _id_098A( var_7._id_813B, "allies" );

        if ( isdefined( var_7._id_813C ) )
            var_7 _id_098A( var_7._id_813C, "axis" );
    }

    foreach ( var_10 in var_1 )
    {
        if ( isdefined( var_10._id_813B ) )
            var_10 thread _id_9D8C( var_10._id_813B, "allies" );

        if ( isdefined( var_10._id_813C ) )
            var_10 thread _id_9D8C( var_10._id_813C, "axis" );
    }

    level._id_24ED = [];
    _id_0912( "BAD NODE" );
    _id_0912( "Cover Stand" );
    _id_0912( "Cover Crouch" );
    _id_0912( "Cover Prone" );
    _id_0912( "Cover Crouch Window" );
    _id_0912( "Cover Right" );
    _id_0912( "Cover Left" );
    _id_0912( "Cover Wide Left" );
    _id_0912( "Cover Wide Right" );
    _id_0912( "Cover Multi" );
    _id_0912( "Conceal Stand" );
    _id_0912( "Conceal Crouch" );
    _id_0912( "Conceal Prone" );
    _id_0912( "Reacquire" );
    _id_0912( "Balcony" );
    _id_0912( "Scripted" );
    _id_0912( "Begin" );
    _id_0912( "End" );
    _id_0912( "Turret" );
    _id_0954( "Ambush" );
    _id_0954( "Guard" );
    _id_0954( "Path" );
    _id_0954( "Exposed" );
    _id_0954( "Scripted" );
    level._id_24F8["red"] = "r";
    level._id_24F8["r"] = "r";
    level._id_24F8["blue"] = "b";
    level._id_24F8["b"] = "b";
    level._id_24F8["yellow"] = "y";
    level._id_24F8["y"] = "y";
    level._id_24F8["cyan"] = "c";
    level._id_24F8["c"] = "c";
    level._id_24F8["green"] = "g";
    level._id_24F8["g"] = "g";
    level._id_24F8["purple"] = "p";
    level._id_24F8["p"] = "p";
    level._id_24F8["orange"] = "o";
    level._id_24F8["o"] = "o";
    level._id_292C = [];
    level._id_292C["allies"] = [];
    level._id_292C["axis"] = [];
    level._id_5B85 = [];
    level._id_5B85["allies"] = [];
    level._id_5B85["axis"] = [];

    foreach ( var_13 in level._id_24FD )
    {
        level._id_0FC4["allies"][var_13] = [];
        level._id_0FC4["axis"][var_13] = [];
        level._id_292C["allies"][var_13] = undefined;
        level._id_292C["axis"][var_13] = undefined;
    }

    level thread _id_7246();
    common_scripts\utility::flag_init( "respawn_friendlies" );
    common_scripts\utility::flag_init( "respawn_enemies" );
    common_scripts\utility::flag_init( "friendly_spawner_locked" );
    common_scripts\utility::flag_init( "enemy_spawner_locked" );
    common_scripts\utility::flag_init( "player_looks_away_from_friendly_spawner" );
    common_scripts\utility::flag_init( "player_looks_away_from_enemy_spawner" );
    level._id_7DAB = 1;
    level._id_7DA9 = 1;
    level._id_7DAC = 2.0;
    level thread _id_9020();
    level._id_7DAA = 2.0;
    level thread _id_9021();
    level._id_7DAF = [];
    level._id_0FC1 = [];
    level._id_0FC1["allies"] = [];
    level._id_0FC1["axis"] = [];
    var_15 = _func_0CF( "allies" );
    var_16 = _func_0CF( "team3" );
    var_16 = common_scripts\utility::_id_0F73( _func_0CF( "axis" ), var_16 );

    foreach ( var_18 in var_15 )
    {
        if ( isdefined( var_18._id_0165 ) && var_18._id_0165 == "color_spawner" )
            var_18 _id_0965( "allies" );

        if ( isdefined( var_18._id_8260 ) && var_18._id_8260 == "color_replace" )
            var_18 thread _id_0959();
    }

    foreach ( var_18 in var_16 )
    {
        if ( isdefined( var_18._id_0165 ) && var_18._id_0165 == "color_spawner" )
            var_18 _id_0965( "axis" );

        if ( isdefined( var_18._id_8260 ) && var_18._id_8260 == "color_replace" )
            var_18 thread _id_0959();
    }

    _id_524F();
}

_id_0949( var_0, var_1 )
{
    self._id_24F1 = undefined;
    var_2 = strtok( var_0, " " );
    var_2 = common_scripts\utility::_id_0F97( var_2 );

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( level._id_0FC2[var_1] ) && isdefined( level._id_0FC2[var_1][var_4] ) )
        {
            level._id_0FC2[var_1][var_4] = common_scripts\utility::_id_0F6F( level._id_0FC2[var_1][var_4], self );
            continue;
        }

        level._id_0FC2[var_1][var_4][0] = self;
    }
}

_id_098A( var_0, var_1 )
{
    var_2 = strtok( var_0, " " );
    var_2 = common_scripts\utility::_id_0F97( var_2 );

    foreach ( var_4 in var_2 )
        level._id_0FC3[var_1][var_4] = self;
}

_id_0912( var_0 )
{
    level._id_24ED[var_0][1]["allies"] = ::_id_7748;
    level._id_24ED[var_0][1]["axis"] = ::_id_7749;
    level._id_24ED[var_0][0]["allies"] = ::_id_7747;
    level._id_24ED[var_0][0]["axis"] = ::_id_7747;
}

_id_0954( var_0 )
{
    level._id_24ED[var_0][1]["allies"] = ::_id_774D;
    level._id_24ED[var_0][1]["axis"] = ::_id_774D;
    level._id_24ED[var_0][0]["allies"] = ::_id_774D;
    level._id_24ED[var_0][0]["axis"] = ::_id_774D;
}

_id_0965( var_0 )
{
    if ( !isdefined( level._id_0FC1[var_0][self.classname] ) )
        level._id_0FC1[var_0][self.classname] = [];

    level._id_0FC1[var_0][self.classname] = common_scripts\utility::_id_0F6F( level._id_0FC1[var_0][self.classname], self );
}

_id_0959()
{
    self endon( "death" );
    level waittill( "load_finished" );
    _id_0321::_id_0961( ::_id_2500 );
}

_id_524F()
{
    var_0 = [];
    var_1["trigger_multiple_colors_friendly_respawn"] = ::_id_9D7F;
    var_1["trigger_multiple_colors_enemy_respawn"] = ::_id_9D71;
    var_1["trigger_multiple_colors_friendly_stop_respawn"] = ::_id_9D80;
    var_1["trigger_multiple_colors_enemy_stop_respawn"] = ::_id_9D72;

    foreach ( var_5, var_3 in var_1 )
    {
        var_4 = getentarray( var_5, "classname" );
        common_scripts\utility::_id_0F8A( var_4, var_3 );
    }
}

_id_9D7F( var_0 )
{
    var_0 endon( "death" );
    var_1 = _func_18E( var_0.target, "targetname" );
    var_2 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_2 = var_1.origin;
        var_1 delete();
    }
    else
    {
        var_1 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
        var_2 = var_1.origin;
    }

    for (;;)
    {
        var_0 waittill( "trigger" );
        _id_2503( var_2, "allies" );
        common_scripts\utility::flag_set( "respawn_friendlies" );
        wait 0.5;
    }
}

_id_9D80( var_0 )
{
    for (;;)
    {
        var_0 waittill( "trigger" );
        common_scripts\utility::_id_3C7B( "respawn_friendlies" );
    }
}

_id_9D71( var_0 )
{
    var_0 endon( "death" );
    var_1 = _func_18E( var_0.target, "targetname" );
    var_2 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_2 = var_1.origin;
        var_1 delete();
    }
    else
    {
        var_1 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
        var_2 = var_1.origin;
    }

    for (;;)
    {
        var_0 waittill( "trigger" );
        _id_2503( var_2, "axis" );
        common_scripts\utility::flag_set( "respawn_enemies" );
        wait 0.5;
    }
}

_id_9D72( var_0 )
{
    for (;;)
    {
        var_0 waittill( "trigger" );
        common_scripts\utility::_id_3C7B( "respawn_enemies" );
    }
}

_id_9D8C( var_0, var_1 )
{
    var_2 = _id_4118( var_0, var_1 );
    var_3 = var_2["colorCodes"];
    var_4 = var_2["colorCodesByColorIndex"];
    var_5 = var_2["colors"];
    self endon( "death" );

    for (;;)
    {
        self waittill( "trigger" );
        _id_088F( var_3, var_5, var_1, var_4 );

        if ( isdefined( self._id_8256 ) && self._id_8256 )
            thread _id_9D6E();
    }
}

_id_088F( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    foreach ( var_6 in var_1 )
    {
        var_7 = var_3[var_6];

        if ( _id_803D( var_2, var_6, var_7 ) )
            continue;

        level._id_0FC4[var_2][var_6] = _id_0321::_id_0F9C( level._id_0FC4[var_2][var_6] );
        var_4[var_6] = _id_57EE( var_7, var_6, var_2 );
    }

    foreach ( var_6 in var_1 )
    {
        var_7 = var_3[var_6];

        if ( _id_803D( var_2, var_6, var_7 ) )
            continue;

        level._id_5B85[var_2][var_6] = level._id_292C[var_2][var_6];
        level._id_292C[var_2][var_6] = var_7;

        if ( !isdefined( var_4[var_6] ) )
            continue;

        _id_57EB( var_7, var_6, var_2, var_4[var_6] );
    }
}

_id_803D( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_292C[var_0][var_1] ) )
        return 0;

    return var_2 == level._id_292C[var_0][var_1];
}

_id_57EE( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = level._id_0FC4[var_2][var_1];

    foreach ( var_6 in var_4 )
    {
        if ( isdefined( var_6._id_292B ) && var_6._id_292B == var_0 )
            continue;

        if ( isdefined( var_6._id_3DE6 ) )
            continue;

        var_3[var_3.size] = var_6;
    }

    if ( !var_3.size )
        return;

    common_scripts\utility::_id_0FB2( var_3, ::_id_5C67 );
    return var_3;
}

_id_5C67()
{
    if ( !isdefined( self._id_24E9 ) )
        return;

    if ( isdefined( self._id_24E9._id_24F1 ) && self._id_24E9._id_24F1 == self )
        self._id_24E9._id_24F1 = undefined;

    self._id_24E9 = undefined;
}

_id_57EB( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( isdefined( level._id_0FC2[var_2][var_0] ) )
    {
        _id_7731( var_2, var_0, var_1 );
        var_4 = _id_4116( var_2, var_0 );
    }
    else
    {
        var_5 = _id_4117( var_2, var_0 );
        common_scripts\utility::_id_0FB2( var_3, ::_id_83D2, var_5, var_0 );
        return;
    }

    var_6 = 0;

    for ( var_7 = undefined; var_3.size > 0; var_6++ )
    {
        var_4 = _id_7CA6( var_4 );
        var_8 = _id_40C6( var_4, var_3 );

        if ( !isdefined( var_8 ) )
            break;

        var_3 = common_scripts\utility::_id_0F93( var_3, var_8["guy"] );
        var_7 = var_8["node"];
        var_4 = common_scripts\utility::_id_0F93( var_4, var_8["node"] );
        var_8["guy"] _id_95C5( var_8["node"], var_0, self, var_6 );
    }
}

_id_7CA6( var_0 )
{
    for ( var_1 = var_0.size - 1; var_1 >= 0; var_1-- )
    {
        if ( isdefined( var_0[var_1]._id_24F1 ) && isalive( var_0[var_1]._id_24F1 ) )
            var_0 = common_scripts\utility::_id_0F93( var_0, var_0[var_1] );
    }

    return var_0;
}

_id_40C6( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = 999999999;

    if ( !isdefined( var_0 ) || var_0.size <= 0 )
        return undefined;

    var_5 = var_0[0]._id_24EE;

    for ( var_6 = 0; var_6 < var_0.size; var_6++ )
    {
        var_7 = var_0[var_6];

        if ( var_7._id_24EE > var_5 )
            break;

        var_8 = common_scripts\utility::_id_4461( var_7.origin, var_1 );

        if ( !isdefined( var_8 ) )
            continue;

        var_9 = distance( var_8.origin, var_7.origin );

        if ( var_9 < var_4 )
        {
            var_2 = var_7;
            var_3 = var_8;
            var_4 = var_9;
        }
    }

    if ( isdefined( var_2 ) )
    {
        var_10 = [];
        var_10["guy"] = var_3;
        var_10["node"] = var_2;
        return var_10;
    }
    else
        return undefined;
}

_id_95C5( var_0, var_1, var_2, var_3 )
{
    self notify( "stop_color_move" );
    self notify( "color_code_move_update", var_0 );
    self._id_292B = var_1;
    thread _id_7746( var_0, var_2, var_3 );
}

_id_7746( var_0, var_1, var_2 )
{
    thread _id_95C6( var_0 );
    self endon( "stop_color_move" );
    self endon( "death" );

    if ( isdefined( var_1._id_8135 ) )
        self._id_8135 = var_1._id_8135;

    if ( isdefined( var_1 ) && issubstr( var_1.classname, "trigger" ) )
        var_1 common_scripts\utility::script_delay();

    if ( !_id_65D7() )
    {
        if ( isdefined( var_2 ) && var_2 > 0 )
            wait( var_2 * _func_0A5( 0.2, 0.35 ) );
    }

    _id_0AD7( var_0 );

    for (;;)
    {
        var_3 = undefined;
        self waittill( "node_taken", var_3 );

        if ( isplayer( var_3 ) )
        {
            if ( !isdefined( level._id_2509 ) || !level._id_2509 )
                continue;

            waitframe();
        }

        if ( !isalive( var_3 ) )
            continue;

        if ( !isdefined( var_3._id_010D ) )
            continue;

        var_4 = var_3._id_010D;
        var_5 = 0;

        if ( isdefined( self._id_010D ) )
        {
            if ( self._id_010D == var_4 && self._id_24E9 == var_4 )
                var_5 = 1;
            else
                continue;
        }
        else if ( isdefined( self._id_0139 ) )
        {
            if ( self._id_0139 == var_4 && self._id_24E9 == var_4 )
                var_5 = 1;
        }

        if ( !var_5 )
        {
            var_6 = _func_0B8( self._id_24E9.origin, self._id_00AE, 0, self._id_00AC );
            var_7 = 0;

            foreach ( var_0 in var_6 )
            {
                if ( !_func_026( var_0 ) )
                    var_7++;
            }

            if ( var_7 == 0 )
                var_5 = 1;
        }

        if ( !var_5 )
            continue;

        if ( isdefined( self._id_24E9._id_24F1 ) && var_3 != self._id_24E9._id_24F1 )
            self._id_24E9._id_24F1 = undefined;

        self._id_24E9 = undefined;
        var_0 = _id_40C8();

        if ( isdefined( var_0 ) )
        {
            self._id_24E9 = var_0;
            var_0._id_24F1 = self;
            _id_0AD7( var_0 );
            continue;
        }
    }
}

_id_0AD7( var_0 )
{
    self notify( "stop_going_to_node" );
    self._id_0098 = 1;
    self._id_1729 = 0;
    _id_8438( var_0 );

    if ( isdefined( self._id_8135 ) && self._id_8135 == 1 )
    {
        var_1 = level._id_0FC3[_id_437D()][self._id_292B];

        if ( isdefined( var_1 ) )
            self _meth_81A9( var_1 );
        else
            self _meth_815A();

        thread _id_1FF5( var_0, var_1 );
    }
    else
        self _meth_815A();
}

_id_8438( var_0 )
{
    if ( isdefined( self._id_24FF ) )
        self thread [[ self._id_24FF ]]( var_0 );

    if ( isdefined( self._id_05E9 ) )
    {
        thread _id_0293::_id_0E76( self, self._id_05E9 );
        self._id_05E9 = undefined;
    }

    if ( isdefined( self._id_2504 ) )
        self thread [[ self._id_2504 ]]( var_0 );
    else if ( var_0.type == "Scripted" )
    {
        thread _id_24EA( var_0 );
        return;
    }
    else
    {
        self _meth_81A1( var_0 );
        thread _id_24EC( var_0 );
    }

    if ( isdefined( var_0._id_0099 ) )
        self._id_0099 = var_0._id_0099;
    else if ( isdefined( level._id_3C73 ) )
        self._id_0099 = level._id_3C73;
    else
        self._id_0099 = 64;

    if ( isdefined( var_0.radius ) && var_0.radius > 0 )
        self._id_00AE = var_0.radius;
}

_id_24EA( var_0 )
{
    self endon( "death" );
    self endon( "start_being_careful" );
    self endon( "stop_color_move" );
    self._id_0098 = 0;
    self._id_00AE = level._id_2BA0;
    thread _id_24EC( var_0 );

    if ( isdefined( var_0._id_81B0 ) && var_0._id_81B0 )
        self._id_3DE6 = 1;

    self._id_6F53 = 1;
    var_0 _id_0293::_id_0E45( self, var_0._id_8109 );
    thread _id_24EB( var_0 );
}

_id_24EB( var_0 )
{
    self endon( "death" );
    var_0 _id_0293::_id_0E79( self, var_0._id_8109 );
    self._id_6F53 = undefined;
    self._id_3DE6 = undefined;

    if ( self._id_292B != level._id_292C[_id_437D()][self._id_81AD] )
    {
        self._id_292B = level._id_292C[_id_437D()][self._id_81AD];
        thread _id_4818();
    }
}

_id_24EC( var_0 )
{
    self endon( "stop_color_move" );

    for (;;)
    {
        self waittill( "goal" );

        if ( !isdefined( self._id_1729 ) || !self._id_1729 )
        {
            if ( isdefined( var_0._id_81A0 ) )
                common_scripts\utility::flag_set( var_0._id_81A0 );

            if ( isdefined( var_0._id_8183 ) )
                common_scripts\utility::_id_379A( var_0._id_8183 );

            if ( isdefined( var_0._id_819B ) )
                common_scripts\utility::_id_3C7B( var_0._id_819B );

            if ( isdefined( var_0._id_0165 ) )
                self notify( var_0._id_0165 );

            return;
        }
    }
}

_id_95C6( var_0 )
{
    self endon( "stop_color_move" );
    var_0._id_24F1 = self;
    self._id_24E9 = var_0;
    self waittill( "death" );

    if ( isdefined( self ) && isdefined( self._id_24E9 ) )
        self._id_24E9._id_24F1 = undefined;
}

_id_83D2( var_0, var_1 )
{
    self notify( "stop_color_move" );
    self._id_292B = var_1;

    if ( isdefined( var_0.target ) )
    {
        var_2 = _func_0B5( var_0.target, "targetname" );

        if ( isdefined( var_2 ) )
            self _meth_81A1( var_2 );
    }

    self._id_0098 = 0;
    self _meth_81A5( var_0 );
}

_id_23AD( var_0, var_1 )
{
    var_2 = undefined;

    foreach ( var_2 in level._id_24FD )
    {
        if ( issubstr( var_0, var_2 ) )
            break;

        var_2 = undefined;
    }

    level._id_292C[var_1][var_2] = undefined;
    level._id_5B85[var_1][var_2] = undefined;
    var_5 = level._id_0FC4[var_1][var_2];

    foreach ( var_7 in var_5 )
        var_7._id_292B = undefined;
}

_id_7246()
{
    for (;;)
    {
        var_0 = undefined;

        if ( !isdefined( level.player._id_010D ) )
        {
            waitframe();
            continue;
        }

        var_1 = level.player._id_010D._id_24F1;

        if ( isdefined( var_1 ) && !isdefined( var_1._id_6F53 ) )
        {
            if ( isdefined( var_1 ) )
                var_1 notify( "node_taken", level.player );

            var_0 = level.player._id_010D;
            var_0._id_24F1 = level.player;

            for (;;)
            {
                if ( !isdefined( level.player._id_010D ) )
                    break;

                if ( level.player._id_010D != var_0 )
                    break;

                waitframe();
            }

            var_0._id_24F1 = undefined;
            continue;
        }

        waitframe();
    }
}

_id_1FF5( var_0, var_1 )
{
    self endon( "death" );
    self endon( "stop_being_careful" );
    self endon( "stop_going_to_node" );
    thread _id_7B3F( var_0 );

    for (;;)
    {
        _id_A67D( var_0, var_1 );
        self._id_1729 = 1;
        self._id_6F53 = undefined;
        self notify( "start_being_careful" );
        _id_A1D7( var_0, var_1 );
        wait( _func_0A5( 0.0, 1.5 ) );
        self._id_1729 = 0;
        self._id_0098 = 1;
        _id_8438( var_0 );
    }
}

_id_7B3F( var_0 )
{
    self endon( "death" );
    self endon( "stop_going_to_node" );
    self waittill( "stop_being_careful", var_1 );

    if ( var_1 )
    {
        self._id_1729 = 0;
        self._id_0098 = 1;
        _id_8438( var_0 );
    }
}

_id_A67D( var_0, var_1 )
{
    for (;;)
    {
        if ( self _meth_816A( var_0.origin, self._id_0099 ) )
            return;

        if ( isdefined( var_1 ) && self _meth_816B( var_1 ) )
            return;

        wait 1;
    }
}

_id_A1D7( var_0, var_1 )
{
    self _meth_81A2( self.origin );

    if ( isdefined( level._id_2BA0 ) )
        self._id_00AE = level._id_2BA0;
    else
        self._id_00AE = 1024;

    self._id_0098 = 0;

    for (;;)
    {
        wait 1;

        if ( self _meth_816A( var_0.origin, self._id_0099 ) )
            continue;

        if ( isdefined( var_1 ) && self _meth_816B( var_1 ) )
            continue;

        return;
    }
}

_id_7748( var_0, var_1 )
{
    if ( issubstr( var_0._id_813B, var_1 ) )
    {
        var_0._id_24EE = 2;
        self._id_2703[self._id_2703.size] = var_0;
    }
    else
    {
        var_0._id_24EE = 1;
        self._id_2702[self._id_2702.size] = var_0;
    }
}

_id_7749( var_0, var_1 )
{
    if ( issubstr( var_0._id_813C, var_1 ) )
    {
        var_0._id_24EE = 2;
        self._id_2703[self._id_2703.size] = var_0;
    }
    else
    {
        var_0._id_24EE = 1;
        self._id_2702[self._id_2702.size] = var_0;
    }
}

_id_7747( var_0, var_1 )
{
    var_0._id_24EE = 1;
    self._id_2702[self._id_2702.size] = var_0;
}

_id_774D( var_0, var_1 )
{
    var_0._id_24EE = 3;
    self._id_6ECB[self._id_6ECB.size] = var_0;
}

_id_7731( var_0, var_1, var_2 )
{
    var_3 = level._id_0FC2[var_0][var_1];
    var_4 = spawnstruct();
    var_4._id_6ECB = [];
    var_4._id_2702 = [];
    var_4._id_2703 = [];
    var_5 = isdefined( level._id_5B85[var_0][var_2] );

    for ( var_6 = 0; var_6 < var_3.size; var_6++ )
    {
        var_7 = var_3[var_6];
        var_4 [[ level._id_24ED[var_7.type][var_5][var_0] ]]( var_7, level._id_5B85[var_0][var_2] );
    }

    var_4._id_2702 = common_scripts\utility::array_randomize( var_4._id_2702 );
    var_8 = [];
    var_3 = [];

    foreach ( var_7 in var_4._id_2702 )
    {
        if ( isdefined( var_7._id_813E ) )
        {
            var_7._id_24EE = 4;
            var_8[var_8.size] = var_7;
            continue;
        }

        var_3[var_3.size] = var_7;
    }

    var_3 = common_scripts\utility::_id_0F73( var_3, var_4._id_2703 );
    var_3 = common_scripts\utility::_id_0F73( var_3, var_4._id_6ECB );
    var_3 = common_scripts\utility::_id_0F73( var_3, var_8 );
    level._id_0FC2[var_0][var_1] = var_3;
}

_id_40C8()
{
    var_0 = level._id_292C[_id_437D()][self._id_81AD];
    var_1 = _id_4116( _id_437D(), var_0 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( !isalive( var_1[var_2]._id_24F1 ) )
            return var_1[var_2];
    }
}

_id_4118( var_0, var_1 )
{
    var_2 = strtok( var_0, " " );
    var_2 = common_scripts\utility::_id_0F97( var_2 );
    var_3 = [];
    var_4 = [];
    var_5 = [];

    foreach ( var_7 in var_2 )
    {
        var_8 = undefined;

        foreach ( var_8 in level._id_24FD )
        {
            if ( issubstr( var_7, var_8 ) )
                break;

            var_8 = undefined;
        }

        if ( !_id_24F9( var_1, var_7 ) )
            continue;

        var_4[var_8] = var_7;
        var_3[var_3.size] = var_8;
        var_5[var_5.size] = var_7;
    }

    var_12 = [];
    var_12["colorCodes"] = var_5;
    var_12["colorCodesByColorIndex"] = var_4;
    var_12["colors"] = var_3;
    return var_12;
}

_id_24F9( var_0, var_1 )
{
    if ( isdefined( level._id_0FC2[var_0][var_1] ) )
        return 1;

    return isdefined( level._id_0FC3[var_0][var_1] );
}

_id_9D6E()
{
    var_0 = [];
    var_1 = self;

    while ( isdefined( var_1 ) )
    {
        var_0[var_0.size] = var_1;

        if ( !isdefined( var_1.targetname ) )
            break;

        var_2 = getentarray( var_1.targetname, "target" );
        var_1 = undefined;

        foreach ( var_4 in var_2 )
        {
            if ( !isdefined( var_4._id_813B ) && !isdefined( var_4._id_813C ) )
                continue;

            var_1 = var_4;
        }
    }

    _id_0321::_id_0F7B( var_0 );
}

_id_24FC( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_24FD.size; var_1++ )
    {
        if ( var_0 == level._id_24FD[var_1] )
            return 1;
    }

    return 0;
}

_id_437D( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self.team;

    return level._id_24EF[var_0];
}

_id_4116( var_0, var_1 )
{
    return level._id_0FC2[var_0][var_1];
}

_id_4117( var_0, var_1 )
{
    return level._id_0FC3[var_0][var_1];
}

_id_8B2E( var_0 )
{
    return level._id_24F8[_func_117( var_0 )];
}

_id_65D7()
{
    if ( !isdefined( self._id_24E9 ) )
        return 0;

    if ( isdefined( self._id_813D ) )
    {
        wait( self._id_813D );
        return 1;
    }

    return self._id_24E9 common_scripts\utility::script_delay();
}

_id_08F9( var_0, var_1 )
{
    self notify( "new_color_being_set" );
    self endon( "new_color_being_set" );
    self endon( "death" );
    self._id_668B = 1;
    var_2 = _id_8B2E( var_0 );

    if ( !_func_0C1( self ) )
    {
        _id_84A2( var_2 );
        return;
    }

    if ( self.team == "allies" )
    {
        self._id_011D = 0;
        self._id_011E = 0;
    }

    self._id_813C = undefined;
    self._id_813B = undefined;
    self._id_6A31 = undefined;
    var_3 = _id_437D();

    if ( isdefined( self._id_81AD ) )
        level._id_0FC4[var_3][self._id_81AD] = common_scripts\utility::_id_0F93( level._id_0FC4[var_3][self._id_81AD], self );

    self._id_81AD = var_2;
    level._id_0FC4[var_3][self._id_81AD] = common_scripts\utility::_id_0F6F( level._id_0FC4[var_3][self._id_81AD], self );
    self._id_292B = level._id_292C[_id_437D()][self._id_81AD];

    if ( isdefined( self._id_3241 ) )
        self._id_3241 = undefined;
    else if ( isdefined( var_1 ) )
        thread _id_0AA7( var_1 );
    else
        thread _id_4818();

    self._id_668B = undefined;
    self notify( "done_setting_new_color" );
}

_id_0AA7( var_0 )
{
    self endon( "death" );
    var_1 = self._id_00AE;
    self._id_00AE = 128;
    self _meth_81A2( var_0 );
    self waittill( "goal" );
    self._id_00AE = var_1;
    thread _id_4818();
}

_id_7C6E()
{
    level._id_0FC4[_id_437D()][self._id_81AD] = common_scripts\utility::_id_0F93( level._id_0FC4[_id_437D()][self._id_81AD], self );
    _id_5C67();
    self notify( "stop_color_move" );
    self._id_81AD = undefined;
    self._id_292B = undefined;
    self._id_0098 = 0;
    self._id_6F53 = undefined;
    self._id_3DE6 = undefined;
}

_id_84A2( var_0 )
{
    self._id_81AD = var_0;
    self._id_6A31 = undefined;
}

_id_4818()
{
    if ( !isdefined( self._id_292B ) )
        return;

    if ( !isdefined( self._id_3BAA ) )
        common_scripts\utility::_id_A732( "finished spawning", "death" );

    if ( !isalive( self ) )
        return;

    _id_5C67();
    var_0[0] = self;
    _id_57EB( self._id_292B, self._id_81AD, self.team, var_0 );
}

_id_57ED( var_0, var_1 )
{
    var_2 = _id_4118( var_0, var_1 );
    var_3 = var_2["colorCodes"];
    var_4 = var_2["colorCodesByColorIndex"];
    var_5 = var_2["colors"];
    _id_088F( var_3, var_5, var_1, var_4 );
}

_id_4115()
{
    var_0 = _id_410F();
    var_1 = var_0["team"];

    foreach ( var_3 in var_0["codes"] )
    {
        var_4 = level._id_0FC3[var_1][var_3];

        if ( isdefined( var_4 ) )
            return var_4;
    }

    return undefined;
}

_id_4111()
{
    var_0 = _id_410F();
    var_1 = var_0["team"];

    foreach ( var_3 in var_0["codes"] )
    {
        var_4 = level._id_0FC2[var_1][var_3];

        if ( isdefined( var_4 ) )
            return var_4;
    }

    return undefined;
}

_id_410F()
{
    var_0 = "allies";

    if ( isdefined( self._id_813C ) )
        var_0 = "axis";

    var_1 = [];

    if ( var_0 == "allies" )
    {
        var_2 = _id_4118( self._id_813B, "allies" );
        var_1 = var_2["colorCodes"];
    }
    else
    {
        var_2 = _id_4118( self._id_813C, "axis" );
        var_1 = var_2["colorCodes"];
    }

    var_3 = [];
    var_3["team"] = var_0;
    var_3["codes"] = var_1;
    return var_3;
}

_id_24FE( var_0 )
{
    if ( !isdefined( level._id_28F2 ) )
        return;

    if ( isdefined( var_0 ) )
    {
        level._id_28F2[var_0] = [];
        return;
    }

    foreach ( var_2 in getarraykeys( level._id_28F2 ) )
        level._id_28F2[var_2] = [];
}

_id_2502( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_28F2 ) )
        level._id_28F2 = [];

    if ( !isdefined( level._id_28F2[var_0] ) )
        level._id_28F2[var_0] = [];

    var_1 = _id_8B2E( var_1 );
    var_2 = _id_8B2E( var_2 );
    level._id_28F2[var_0][var_1] = var_2;

    if ( !isdefined( level._id_28F2[var_0][var_2] ) )
        _id_2501( var_0, var_2 );
}

_id_2501( var_0, var_1 )
{
    if ( !isdefined( level._id_28F2 ) )
        level._id_28F2 = [];

    if ( !isdefined( level._id_28F2[var_0] ) )
        level._id_28F2[var_0] = [];

    level._id_28F2[var_0][var_1] = "none";
}

_id_4113( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return "none";

    if ( !isdefined( level._id_28F2 ) )
        return "none";

    if ( !isdefined( level._id_28F2[var_0] ) )
        return "none";

    if ( !isdefined( level._id_28F2[var_0][var_1] ) )
        return "none";

    return level._id_28F2[var_0][var_1];
}

_id_410E( var_0, var_1 )
{
    if ( isdefined( level._id_0FC4[var_0][var_1] ) )
    {
        level._id_0FC4[var_0][var_1] = _id_0321::_id_0F9C( level._id_0FC4[var_0][var_1] );
        return level._id_0FC4[var_0][var_1];
    }

    return undefined;
}

_id_2503( var_0, var_1 )
{
    if ( var_1 == "allies" || var_1 == "axis" )
        level._id_7DAF[var_1] = var_0;
    else
    {
        level._id_7DAF["allies"] = var_0;
        level._id_7DAF["axis"] = var_0;
    }
}

_id_9020()
{
    for (;;)
    {
        wait( level._id_7DAC );
        level notify( "spawn_allies_wave" );
    }
}

_id_9021()
{
    for (;;)
    {
        wait( level._id_7DAA );
        level notify( "spawn_axis_wave" );
    }
}

_id_2505( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    level endon( "kill_color_replacements" );
    level endon( "kill_hidden_reinforcement_waiting" );

    if ( var_0 == "axis" )
        level waittill( "spawn_axis_wave" );
    else if ( var_0 == "allies" )
        level waittill( "spawn_allies_wave" );

    var_6 = _id_8FC8( var_0, var_1, var_2, var_4, var_5 );

    if ( !isdefined( var_6 ) )
    {
        var_7 = 0;

        if ( var_0 == "allies" && common_scripts\utility::_id_3C77( "respawn_friendlies" ) )
            var_7 = 1;
        else if ( var_0 == "axis" && common_scripts\utility::_id_3C77( "respawn_enemies" ) )
            var_7 = 1;

        if ( var_7 )
        {

        }

        return;
    }

    if ( var_6.team == "allies" && isdefined( level._id_3EBD ) )
        var_6 thread [[ level._id_3EBD ]]();
    else if ( var_6.team == "axis" && isdefined( level._id_3750 ) )
        var_6 thread [[ level._id_3750 ]]();

    if ( isdefined( var_3 ) && var_3 == 1 )
        var_6 thread _id_2500();
}

_id_8FC8( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "kill_color_replacements" );
    level endon( "kill_hidden_reinforcement_waiting" );
    var_5 = undefined;

    if ( var_0 == "allies" && !common_scripts\utility::_id_3C77( "respawn_friendlies" ) )
        return undefined;

    if ( var_0 == "axis" && !common_scripts\utility::_id_3C77( "respawn_enemies" ) )
        return undefined;

    for (;;)
    {
        if ( !_id_7DAE( var_0 ) )
        {
            if ( !isdefined( level._id_3EBC ) )
                thread _id_905B( "allies" );

            if ( !isdefined( level._id_3749 ) )
                thread _id_905B( "axis" );

            for (;;)
            {
                _id_A683( var_0 );

                if ( _id_7DAE( var_0, 1 ) )
                    break;

                waitframe();
            }
        }

        thread _id_5E66( var_0 );
        var_6 = _id_4112( var_0, var_1 );
        var_6._id_005C = 1;
        var_6._id_6C2E = var_6._id_829D;
        var_6._id_829D = 1;
        var_7 = var_6.origin;
        var_6.origin = level._id_7DAF[var_0];
        var_8 = undefined;

        if ( isdefined( var_6._id_81AD ) )
        {
            var_8 = var_6._id_81AD;
            var_6._id_81AD = undefined;
        }

        var_5 = var_6 _meth_808E();
        var_6._id_81AD = var_8;
        var_6.origin = var_7;
        var_6._id_829D = var_6._id_6C2E;

        if ( _id_0321::_id_8FA3( var_5 ) )
        {
            thread _id_5E66( var_0 );
            wait 1;
            continue;
        }

        level notify( "reinforcement_spawned", var_5 );
        break;
    }

    var_5._id_8135 = var_4;
    var_5 _id_08F9( var_2, var_3 );
    return var_5;
}

_id_7DAE( var_0, var_1 )
{
    if ( !isdefined( var_1 ) || var_1 == 0 )
    {
        if ( var_0 == "allies" && isdefined( level._id_7DAB ) )
            return 0;
        else if ( var_0 == "axis" && isdefined( level._id_7DA9 ) )
            return 0;
    }

    if ( var_0 == "allies" )
        return common_scripts\utility::_id_3C77( "respawn_friendlies" ) && !common_scripts\utility::_id_3C77( "friendly_spawner_locked" );
    else if ( var_0 == "axis" )
        return common_scripts\utility::_id_3C77( "respawn_enemies" ) && !common_scripts\utility::_id_3C77( "enemy_spawner_locked" );
}

_id_A683( var_0 )
{
    if ( var_0 == "allies" )
    {
        if ( common_scripts\utility::_id_3C77( "player_looks_away_from_friendly_spawner" ) )
            return;

        level endon( "player_looks_away_from_friendly_spawner" );
    }
    else
    {
        if ( common_scripts\utility::_id_3C77( "player_looks_away_from_enemy_spawner" ) )
            return;

        level endon( "player_looks_away_from_enemy_spawner" );
    }

    for (;;)
    {
        if ( _id_7DAE( var_0 ) )
            return;

        waitframe();
    }
}

_id_905B( var_0 )
{
    if ( var_0 == "allies" )
        level._id_3EBC = 1;
    else
        level._id_3749 = 1;

    var_1 = 0;

    for (;;)
    {
        wait 1.0;

        if ( !isdefined( level._id_7DAF[var_0] ) )
        {
            var_1 = 0;
            continue;
        }

        var_2 = level._id_7DAF[var_0] - level.player.origin;

        if ( length( var_2 ) < 200 )
        {
            _id_731F( var_0 );
            var_1 = 0;
            continue;
        }

        var_3 = anglestoforward( ( 0, level.player getplayerangles()[1], 0 ) );
        var_4 = vectornormalize( var_2 );
        var_5 = vectordot( var_3, var_4 );

        if ( var_5 > 0.2 )
        {
            var_6 = !_func_07F( level.player geteye(), level._id_7DAF[var_0], 0, level.player );

            if ( var_6 )
                var_6 = !_func_07F( level.player geteye(), level._id_7DAF[var_0] + ( 0, 0, 96 ), 0, level.player );

            if ( !var_6 )
            {
                _id_731F( var_0 );
                var_1 = 0;
                continue;
            }
        }

        var_1++;

        if ( var_1 < 3 )
            continue;

        _id_7261( var_0 );
    }
}

_id_731F( var_0 )
{
    if ( var_0 == "allies" )
        common_scripts\utility::_id_3C7B( "player_looks_away_from_friendly_spawner" );
    else
        common_scripts\utility::_id_3C7B( "player_looks_away_from_enemy_spawner" );
}

_id_7261( var_0 )
{
    if ( var_0 == "allies" )
        common_scripts\utility::flag_set( "player_looks_away_from_friendly_spawner" );
    else
        common_scripts\utility::flag_set( "player_looks_away_from_enemy_spawner" );
}

_id_4112( var_0, var_1 )
{
    if ( isdefined( var_1 ) && isdefined( level._id_0FC1[var_0][var_1] ) )
        return common_scripts\utility::random( level._id_0FC1[var_0][var_1] );
    else
    {
        var_2 = getarraykeys( level._id_0FC1[var_0] );
        var_3 = [];

        foreach ( var_5 in var_2 )
            var_3 = common_scripts\utility::_id_0F6F( var_3, level._id_0FC1[var_5] );

        return common_scripts\utility::random( var_3 );
    }
}

_id_5E66( var_0 )
{
    level notify( "stop_lock_spawner_for_team_" + var_0 );
    level endon( "stop_lock_spawner_for_team_" + var_0 );

    if ( var_0 == "allies" )
        common_scripts\utility::flag_set( "friendly_spawner_locked" );
    else
        common_scripts\utility::flag_set( "enemy_spawner_locked" );

    if ( var_0 == "allies" && isdefined( level._id_3EBB ) )
        [[ level._id_3EBB ]]();
    else if ( var_0 == "axis" && isdefined( level._id_3748 ) )
        [[ level._id_3748 ]]();
    else
        wait 0.1;

    if ( var_0 == "allies" )
        common_scripts\utility::_id_3C7B( "friendly_spawner_locked" );
    else
        common_scripts\utility::_id_3C7B( "enemy_spawner_locked" );
}

_id_2500()
{
    level endon( "kill_color_replacements" );
    self endon( "_disable_reinforcement" );

    if ( isdefined( self._id_7D12 ) )
        return;

    self._id_7D12 = 1;
    waittillframeend;

    if ( isalive( self ) )
        self waittill( "death" );

    if ( _func_279( self ) )
        return;

    var_0 = self.classname;
    var_1 = self._id_81AD;
    var_2 = self.team;
    var_3 = self.origin;
    var_4 = self._id_8135;

    if ( !isdefined( var_1 ) )
        return;

    var_5 = _id_4113( var_2, var_1 );

    if ( var_5 != "none" )
    {
        for (;;)
        {
            var_6 = _id_410E( var_2, var_5 );

            if ( !isdefined( var_6 ) )
                break;

            if ( !isdefined( level._id_24E7 ) )
                var_6 = _id_0321::_id_7C92( var_6 );

            if ( !isdefined( level._id_24E6 ) )
                var_6 = _id_0321::_id_7CC6( var_6, var_0 );

            if ( var_6.size <= 0 )
                break;

            var_7 = common_scripts\utility::_id_4461( var_3, var_6 );

            if ( !isalive( var_7 ) )
                continue;

            var_8 = var_7.classname;
            var_5 = var_7._id_81AD;
            var_9 = var_7._id_8135;
            var_7._id_8135 = var_4;
            var_7 _id_08F9( var_1, var_3 );

            if ( var_2 == "allies" && isdefined( level._id_3EBA ) )
                var_7 [[ level._id_3EBA ]]( var_1 );

            if ( var_2 == "axis" && isdefined( level._id_3746 ) )
                var_7 [[ level._id_3746 ]]( var_1 );

            var_0 = var_8;
            var_1 = var_5;
            var_3 = var_7.origin;
            var_4 = var_9;
            break;
        }
    }

    thread _id_2505( var_2, var_0, var_1, 1, var_3, var_4 );
}

_id_2506( var_0, var_1 )
{
    if ( isdefined( var_1 ) && !_id_24FC( var_1 ) )
    {

    }

    foreach ( var_3 in level._id_24FD )
    {
        if ( isdefined( var_1 ) && var_3 != var_1 )
            continue;

        if ( isdefined( var_0 ) && var_0 == "axis" || var_0 == "allies" )
        {
            foreach ( var_5 in level._id_0FC4[var_0][var_3] )
            {
                if ( isalive( var_5 ) )
                    var_5 notify( "_disable_reinforcement" );
            }
        }
        else
        {
            foreach ( var_5 in level._id_0FC4["axis"][var_3] )
            {
                if ( isalive( var_5 ) )
                    var_5 notify( "_disable_reinforcement" );
            }

            foreach ( var_5 in level._id_0FC4["allies"][var_3] )
            {
                if ( isalive( var_5 ) )
                    var_5 notify( "_disable_reinforcement" );
            }
        }
    }
}

_id_59F9()
{
    common_scripts\utility::_id_3C7B( "friendly_spawner_locked" );
    common_scripts\utility::_id_3C7B( "enemy_spawner_locked" );
    level notify( "kill_color_replacements" );
    var_0 = _func_0CB();
    common_scripts\utility::_id_0FB2( var_0, ::_id_7CB2 );
}

_id_7CB2()
{
    self._id_7D12 = undefined;
}
