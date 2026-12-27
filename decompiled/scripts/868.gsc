// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8D03()
{
    return _id_082E();
}

_id_8D01( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    return _id_082C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_8D02( var_0 )
{
    _id_082D( var_0 );
}

_id_8D00()
{
    return _id_0829();
}

_id_8D07( var_0, var_1, var_2, var_3 )
{
    return _id_0837( var_0, var_1, var_2, var_3 );
}

_id_8D05()
{
    return _id_0835();
}

_id_8D08()
{
    thread _id_0838();
}

_id_8D09()
{
    return _id_0839();
}

_id_8D06()
{
    return _id_0836();
}

_id_8D04( var_0, var_1 )
{
    return _id_0831( var_0, var_1 );
}

_id_8D0A( var_0, var_1, var_2, var_3 )
{
    return _id_0815( var_0, var_1, var_2, var_3 );
}

_id_082E()
{
    if ( !isdefined( level._id_071D._id_0814 ) )
    {
        var_0 = spawnstruct();
        var_0 _id_0830();
        var_0 _id_082F();
        level._id_071D._id_0814 = var_0;
    }
}

_id_081C()
{
    return level._id_071D._id_0814;
}

_id_0830()
{
    self._id_8098 = [];
}

_id_082F()
{
    self._id_1725 = [];
    var_0 = [];
    var_0["post_scene_start"] = ::_id_0834;
    self._id_1725["scene_event"] = _id_0817( var_0 );
    var_0 = [];
    var_0["post_scene_start"] = ::_id_0833;
    self._id_1725["scene_ambi"] = _id_0817( var_0 );
    var_0 = [];
    var_0["group_handle_event"] = ::_id_0822;
    var_0["group_npc_should_speak"] = ::_id_0824;
    self._id_1725["group_explo"] = _id_0817( var_0 );
    var_0 = [];
    var_0["group_handle_event"] = ::_id_0821;
    var_0["group_npc_should_speak"] = ::_id_0824;
    self._id_1725["group_combat"] = _id_0817( var_0 );
    var_0 = [];
    var_0["group_handle_event"] = ::_id_0821;
    var_0["group_npc_should_speak"] = ::_id_0825;
    self._id_1725["group_combat_enemies_can_see"] = _id_0817( var_0 );
    var_0 = [];
    var_0["group_handle_event"] = ::_id_0821;
    var_0["group_npc_should_speak"] = ::_id_0826;
    self._id_1725["group_stealth"] = _id_0817( var_0 );
    var_0 = [];
    var_0["group_handle_event"] = ::_id_0823;
    var_0["group_npc_should_speak"] = ::_id_0826;
    self._id_1725["group_stealth_hotspot"] = _id_0817( var_0 );
}

_id_0817( var_0, var_1 )
{
    var_2 = var_0;

    if ( isdefined( var_1 ) )
    {
        var_3 = _id_081D( var_1 );
        var_2 = [];
        var_4 = getarraykeys( var_3 );

        foreach ( var_6 in var_4 )
            var_2[var_6] = var_3[var_6];

        var_4 = getarraykeys( var_0 );

        foreach ( var_6 in var_4 )
            var_2[var_6] = var_0[var_6];
    }

    return var_2;
}

_id_081F( var_0, var_1 )
{
    var_2 = [];

    foreach ( var_6, var_4 in var_1 )
    {
        var_5 = distance( var_0, var_4.origin );

        if ( var_5 <= var_4.radius )
            var_2[var_6] = var_4;
    }

    return var_2;
}

_id_0819( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = _id_081A( var_0, var_1, var_2, var_3, var_4 );

    if ( var_6.size > 0 )
        var_5 = var_6[_func_0A4( 0, var_6.size )];

    return var_5;
}

_id_0818( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = _id_081A( var_0, var_1, var_2, var_3, var_4 );
    var_7 = 100000000;

    foreach ( var_9 in var_6 )
    {
        var_10 = _func_0E1( var_0, var_9.origin );

        if ( var_10 < var_7 )
        {
            var_5 = var_9;
            var_7 = var_10;
        }
    }

    return var_5;
}

_id_081A( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];
    var_6 = var_0;
    var_7 = _id_0359::_id_1225( 180, var_2 );
    var_8 = _id_0359::_id_1225( 1440, var_3 );
    var_9 = _id_084A();
    var_10 = 2;
    var_11 = 2;

    if ( !_func_0C0( var_0 ) )
        var_6 = [ var_0 ];

    foreach ( var_0 in var_6 )
    {
        foreach ( var_14 in var_9 )
        {
            if ( isalive( var_14 ) && ( var_14._id_A600 == var_1 || var_1 == "all" ) )
            {
                var_15 = distance( var_0, var_14.origin );

                if ( var_15 >= var_7 && var_15 <= var_8 )
                    var_5[var_5.size] = var_14;
            }
        }

        if ( isdefined( var_4 ) )
        {
            if ( var_11 <= 0 )
            {
                waitframe();
                var_11 = var_10;
                continue;
            }

            var_11 = var_11 - 1;
        }
    }

    return var_5;
}

_id_081B( var_0, var_1 )
{
    var_2 = [];
    var_3 = _id_084A();
    var_4 = 2;
    var_5 = 2;

    foreach ( var_7 in var_3 )
    {
        if ( isalive( var_7 ) && ( var_7._id_A600 == var_1 || var_1 == "all" ) )
        {
            foreach ( var_10, var_9 in var_0 )
            {
                if ( distance( var_9.origin, var_7.origin ) < var_9.radius )
                {
                    var_2[var_10] = var_7;
                    break;
                }
            }
        }
    }

    return var_2;
}

_id_081D( var_0 )
{
    return self._id_1725[var_0];
}

_id_081E( var_0, var_1 )
{
    return self._id_1725[var_0][var_1];
}

_id_0816( var_0, var_1 )
{
    self._id_8098[var_0] = var_1;
}

_id_0820( var_0 )
{
    return self._id_8098[var_0];
}

_id_0832( var_0 )
{
    if ( self._id_8098[var_0] )
    {
        self._id_8098[var_0]._id_933D = 1;
        self._id_8098[var_0] = undefined;
    }
}

_id_0831( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2._id_6509 = var_0;
    var_2._id_6E5C = var_1;
    level notify( "abc_notify", var_2 );
}

_id_082C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( var_2 == "" )
        var_2 = undefined;

    var_8 = spawnstruct();
    var_8._id_3655 = 1;
    var_8._id_4891 = var_0;
    var_8._id_39AB = var_1;
    var_8._id_301E = _id_0359::_id_1225( undefined, var_2 );
    var_8._id_1722 = _id_0359::_id_1225( "ambi", var_3 );
    var_8._id_61B9 = _id_0359::_id_1225( 1.0, var_4 ) * 1000;
    var_8._id_6069 = _id_0359::_id_1225( 10.0, var_5 ) * 1000;
    var_8._id_61A4 = _id_0359::_id_1225( 180, var_6 );
    var_8._id_604C = _id_0359::_id_1225( 1800, var_7 );
    var_8._id_66B6 = 0;
    var_8 _id_0827();
    return var_8;
}

_id_082D( var_0 )
{
    self._id_3655 = var_0;
}

_id_0829()
{
    return self._id_3655;
}

_id_0815( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( self._id_4EE3 ) )
        self._id_4EE3 = [];

    var_4 = _id_0359::_id_1225( "abc_group_loc_" + _id_0363::_id_8D86(), var_2 );
    var_5 = _id_0359::_id_1225( undefined, var_3 );
    var_9 = spawnstruct();
    var_9.name = var_4;
    var_9.origin = var_0;
    var_9.radius = var_1;
    var_9._id_35E1 = var_5;
    self._id_4EE3[var_4] = var_9;
}

_id_0827()
{
    var_0 = "abc_" + self._id_4891;

    if ( isdefined( self._id_301E ) )
        var_0 = var_0 + "_" + self._id_301E;

    var_0 = var_0 + "_" + self._id_39AB;
    self._id_0BBC = [];
    self._id_0BBC["main"] = var_0;
    var_1 = var_0 + "_occl";

    if ( _func_344( var_1 ) )
        self._id_0BBC["occl"] = var_1;
}

_id_0828( var_0 )
{
    var_1 = undefined;

    if ( !var_0 && isdefined( self._id_0BBC["occl"] ) )
        var_1 = self._id_0BBC["occl"];

    if ( !isdefined( var_1 ) )
        var_1 = self._id_0BBC["main"];

    return var_1;
}

_id_082B( var_0, var_1 )
{
    if ( _id_0829() )
    {
        var_2 = _id_081C();
        var_3 = var_2 _id_081E( self._id_1722, "group_handle_event" );

        if ( isdefined( var_3 ) )
            self thread [[ var_3 ]]( var_0, var_1 );
    }
}

_id_0821( var_0, var_1 )
{
    var_2 = 0;
    var_3 = gettime();
    var_4 = level.player.origin;

    if ( var_3 >= self._id_66B6 )
    {
        var_5 = self._id_39AB;

        if ( _id_0363::_id_8D1B( 0.5 ) )
            var_6 = _id_0819( var_4, var_5, self._id_61A4, self._id_604C );
        else
            var_6 = _id_0818( var_4, var_5, self._id_61A4, self._id_604C );

        if ( isdefined( var_6 ) )
        {
            var_7 = 1;
            var_8 = 0;

            if ( _func_0C3( var_6 ) )
            {
                var_7 = level.player common_scripts\utility::_id_7237( var_6 );
                var_8 = var_6 _meth_81B9( level.player );
            }

            var_9 = _id_0828( var_7 );
            var_10 = _id_081C();
            var_11 = var_10 _id_081E( self._id_1722, "group_npc_should_speak" );

            if ( var_6 [[ var_11 ]]( var_5, var_7, var_8 ) )
            {
                _id_037C::_id_8D97( var_9, var_6.origin );
                self._id_66B6 = var_3 + _func_0A5( self._id_61B9, self._id_6069 );
            }
        }
    }

    return var_2;
}

_id_0823( var_0, var_1 )
{
    if ( var_0 != "ambi" )
        return;

    var_2 = 0;
    var_3 = gettime();
    var_4 = level.player.origin;
    var_5 = [];
    var_6 = _id_081C();
    var_7 = self._id_39AB;

    if ( var_3 >= self._id_66B6 )
    {
        var_8 = _id_081F( var_4, self._id_4EE3 );
        var_9 = [];
        var_10 = [];

        foreach ( var_12 in var_8 )
        {
            if ( _func_0C0( var_12._id_35E1 ) )
            {
                var_10[var_10.size] = var_12;
                continue;
            }

            var_9[var_9.size] = var_12;
        }

        if ( var_10.size > 0 )
            _id_082A( var_10 );

        if ( var_9.size > 0 )
        {
            var_14 = _id_081B( var_9, self._id_39AB );

            foreach ( var_21, var_16 in var_14 )
            {
                var_17 = 1;
                var_18 = 0;

                if ( _func_0C3( var_16 ) )
                {
                    var_17 = level.player common_scripts\utility::_id_7237( var_16 );
                    var_18 = var_16 _meth_81B9( level.player );
                }

                var_6 = _id_081C();
                var_19 = var_6 _id_081E( self._id_1722, "group_npc_should_speak" );

                if ( var_16 [[ var_19 ]]( var_7, var_17, var_18 ) )
                {
                    var_20 = [];
                    var_20["npc"] = var_16;
                    var_20["alias"] = _id_0828( var_17 );
                    var_20["hotspot_name"] = var_21;
                    var_5[var_5.size] = var_20;
                }
            }

            if ( var_5.size > 0 )
            {
                var_20 = var_5[randomint( var_5.size )];
                var_22 = var_20["alias"];
                var_16 = var_20["npc"];
                _id_037C::_id_8D97( var_22, var_16.origin );
                self._id_66B6 = var_3 + _func_0A5( self._id_61B9, self._id_6069 );
            }
        }
    }

    return var_2;
}

_id_082A( var_0 )
{
    var_1 = var_0[randomint( var_0.size )];
    var_2 = var_1._id_35E1[randomint( var_1._id_35E1.size )];
    var_3 = _id_0828( 1 );
    _id_037C::_id_8D97( var_3, var_2 );
    self._id_66B6 = gettime() + _func_0A5( self._id_61B9, self._id_6069 );
}

_id_0822( var_0, var_1 )
{
    if ( var_0 != "explo" )
        return;

    var_2 = 0;
    var_3 = var_1[0];
    var_4 = var_1[1];
    var_5 = level.player.origin;
    var_6 = distance( var_5, var_3 );
    var_7 = _id_081A( var_3, "all", 0, var_4 );

    foreach ( var_9 in var_7 )
    {
        var_10 = level.player common_scripts\utility::_id_7237( var_9 );
        var_11 = var_9.origin;
        var_12 = distance( var_11, var_5 );
        var_13 = distance( var_11, var_3 );

        if ( !var_10 )
            continue;

        if ( var_12 >= self._id_61A4 && var_12 <= self._id_604C )
        {
            var_14 = _id_0828( var_10 );
            var_15 = _func_0A5( self._id_61B9, self._id_6069 ) * 0.001;
            _id_037C::_id_8D99( var_14, var_11, var_15 );
        }
    }
}

_id_0824( var_0, var_1, var_2 )
{
    return 1;
}

_id_0825( var_0, var_1, var_2 )
{
    return var_0 == "german" && var_1;
}

_id_0826( var_0, var_1, var_2 )
{
    var_3 = self;
    var_4 = 0;

    if ( var_0 == "german" )
        var_4 = !var_2;

    return var_4;
}

_id_0837( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_081C();

    if ( isdefined( var_4 _id_0820( var_0 ) ) )
        return;

    var_5 = spawnstruct();
    var_5._id_8091 = var_0;
    var_5._id_1722 = var_1;
    var_5._id_4898 = var_2;
    var_5._id_933D = 1;
    var_5._id_4EE3 = var_3;
    var_4 _id_0816( var_0, var_5 );
    return var_5;
}

_id_0835()
{
    var_0 = _id_081C();
    var_0 _id_0832( self._id_8091 );
}

_id_0838()
{
    if ( self._id_933D == 2 )
        return;

    self._id_933D = 2;

    foreach ( var_1 in self._id_4898 )
        var_1._id_66B6 = gettime() + _func_0A5( var_1._id_61B9, var_1._id_6069 );

    thread _id_083A();
    var_3 = _id_081C();
    var_4 = var_3 _id_081E( self._id_1722, "post_scene_start" );

    if ( isdefined( var_4 ) )
        self thread [[ var_4 ]]();
}

_id_0839()
{
    self._id_933D = 1;
    self notify( "notify_abcx_scene_stop" );
}

_id_0836()
{
    return self._id_933D;
}

_id_083A()
{
    self endon( "notify_abcx_scene_stop" );
    var_0 = _id_081C();

    while ( self._id_933D == 2 )
    {
        level waittill( "abc_notify", var_1 );

        foreach ( var_3 in self._id_4898 )
            var_3 _id_082B( var_1._id_6509, var_1._id_6E5C );
    }
}

_id_0833()
{
    self endon( "notify_abcx_scene_stop" );
    var_0 = 0.1;

    while ( self._id_933D == 2 )
    {
        _id_0831( "ambi" );
        wait 0.1;
    }
}

_id_0834()
{
    return;
}

_id_084A()
{
    var_0 = _func_0CB();

    if ( isdefined( level._id_0EB7 ) )
    {
        foreach ( var_2 in level._id_0EB7 )
            var_0[var_0.size] = var_2;
    }

    return common_scripts\utility::_id_0FA0( var_0 );
}

_id_494D( var_0 )
{
    var_1 = gettime();
    var_2 = 0;

    if ( isdefined( var_0._id_7453 ) && var_0._id_7453 + var_2 >= var_1 )
        return var_0._id_7452;

    var_0._id_7453 = var_1;
    var_3 = level.player geteye();
    var_4 = var_0.origin;

    if ( _func_07F( var_3, var_4, 1, level.player, var_0 ) )
    {
        var_0._id_7452 = 1;
        return 1;
    }

    var_5 = var_0 geteye();

    if ( _func_07F( var_3, var_5, 1, level.player, var_0 ) )
    {
        var_0._id_7452 = 1;
        return 1;
    }

    var_6 = ( var_5 + var_4 ) * 0.5;

    if ( _func_07F( var_3, var_6, 1, level.player, var_0 ) )
    {
        var_0._id_7452 = 1;
        return 1;
    }

    var_0._id_7452 = 0;
    return 0;
}

_id_494E( var_0 )
{
    var_1 = level.player geteye();
    var_2 = var_0.origin;
    return _func_07F( var_1, var_2, 1, level.player, var_0 );
}
