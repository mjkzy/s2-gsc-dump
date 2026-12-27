// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    setdvarifuninitialized( "in_mementos_menu", 0 );
    setdvarifuninitialized( "in_mission_select_menu", 0 );
    setdvarifuninitialized( "ui_selected_memento_id", 0 );
    level._effect["memento_glint"] = loadfx( "vfx/ui/ui_memento_attract" );
    level._id_6105 = spawnstruct();
    level._id_6105._id_3E48 = 0;
    level._id_6105._id_9AB5 = 0;
    level._id_6105._id_9AB4 = 0;
    _id_5204();
    level.player _meth_82FF( "ui_level_mementos", level._id_6105._id_9AB5 );
    level.player _meth_82FF( "ui_level_player_mementos", level._id_6105._id_3E48 );

    if ( level._id_015D == "mission_select" )
        thread _id_6321();

    _id_6106();
    waitframe();
}

_id_7647()
{
    foreach ( var_1 in level._id_6105._id_6107 )
    {
        foreach ( var_3 in var_1 )
        {
            precachemodel( var_3._id_38CB );
            precachemodel( var_3._id_38CB + "_locked" );
        }
    }
}

_id_5204()
{
    level._id_6105._id_6107 = [];
    var_0 = _id_4121();
    var_1 = strtok( _func_117( var_0 ), "_" );

    if ( var_1[0] != "wb" )
        var_0 = var_1[0];

    if ( _func_1B2( "sp/mementos_items.csv" ) )
    {
        for ( var_2 = 1; var_2 <= 64; var_2++ )
        {
            var_3 = tablelookup( "sp/mementos_items.csv", 0, var_2, 1 );

            if ( var_3 == "" )
                var_3 = undefined;

            var_4 = tablelookup( "sp/mementos_items.csv", 0, var_2, 2 );

            if ( var_4 == "" )
                var_4 = undefined;

            var_5 = tablelookup( "sp/mementos_items.csv", 0, var_2, 3 );

            if ( var_5 == "" )
                var_5 = "npc_ger_combat_knife";

            var_6 = tablelookup( "sp/mementos_items.csv", 0, var_2, 4 );

            if ( var_6 == "" )
                var_6 = "npc_ger_combat_knife";

            var_7 = tablelookup( "sp/mementos_items.csv", 0, var_2, 8 );

            if ( var_7 == "" )
                var_7 = ( 0, 0, 0 );
            else
            {
                var_8 = strtok( var_7, " " );
                var_7 = ( _func_0AD( var_8[0] ), _func_0AD( var_8[1] ), _func_0AD( var_8[2] ) );
            }

            if ( isdefined( var_3 ) && isdefined( var_4 ) )
            {
                var_1 = strtok( _func_117( var_3 ), "_" );

                if ( var_1[0] != "wb" )
                    var_3 = var_1[0];

                if ( !isdefined( level._id_6105._id_6107[var_3] ) )
                    level._id_6105._id_6107[var_3] = [];

                var_9 = level._id_6105._id_6107[var_3].size;
                level._id_6105._id_6107[var_3][var_9] = spawnstruct();
                level._id_6105._id_6107[var_3][var_9]._id_5ADC = var_4;
                level._id_6105._id_6107[var_3][var_9]._id_6104 = var_2;
                level._id_6105._id_6107[var_3][var_9]._id_AA87 = var_5;
                level._id_6105._id_6107[var_3][var_9]._id_38CB = var_6;
                level._id_6105._id_6107[var_3][var_9]._id_1DD4 = var_7;
                var_10 = _func_18E( var_4, "targetname" );

                if ( isdefined( var_5 ) )
                    precachemodel( var_5 );

                if ( var_0 == var_3 )
                    level._id_6105._id_9AB5++;

                level._id_6105._id_9AB4++;
                level._id_6105._id_6107[var_3][var_9]._id_586B = var_10;

                if ( isdefined( var_10 ) )
                    level._id_6105._id_6107[var_3][var_9]._id_1DD5 = var_10.origin + _func_112( var_7, var_10.angles );

                var_11 = level.player _meth_8238( level._id_6105._id_6107[var_3][var_9]._id_6104 );
                level._id_6105._id_6107[var_3][var_9]._id_3E41 = var_11;
            }
        }
    }
}

_id_7C9C()
{
    if ( isdefined( self._id_586B ) )
    {
        self._id_586B _meth_805C();
        self._id_586B _meth_82C2();
        self._id_586B _id_02E9::_id_7CAD();
        _id_02CA::_id_7C97( self._id_586B );
    }

    if ( isdefined( self._id_3F3E ) )
        self._id_3F3E delete();

    level._id_6105._id_3E48++;
    level.player _meth_82FF( "ui_level_player_mementos", level._id_6105._id_3E48 );
    self notify( "end_trigger_thread" );
}

_id_4121()
{
    var_0 = level._id_015D;

    switch ( var_0 )
    {
        case "transport_ship":
            var_0 = "normandy";
            break;
        case "aachen_b":
            var_0 = "aachen";
            break;
        case "labor_camp":
        case "taken_tent":
            var_0 = "remagen";
            break;
    }

    return var_0;
}

_id_6106()
{
    var_0 = _id_4121();
    var_1 = strtok( _func_117( var_0 ), "_" );

    if ( var_1[0] != "wb" )
        var_0 = var_1[0];

    if ( isdefined( level._id_6105._id_6107[var_0] ) )
    {
        foreach ( var_3 in level._id_6105._id_6107[var_0] )
        {
            if ( var_3 _id_217F() )
            {
                var_3 _id_7C9C();
                continue;
            }

            if ( isdefined( var_3._id_586B ) )
            {
                var_3 thread _id_A653();
                var_3 thread _id_756F();
            }
        }
    }
}

_id_6321()
{
    self endon( "death" );
    self endon( "shutdown_map_threads" );
    _id_7647();
    var_0 = 1;

    for (;;)
    {
        if ( getdvarint( "in_mementos_menu" ) )
        {
            level.player _meth_84B4();
            level.player _meth_8115( 0 );

            if ( var_0 )
            {
                wait 0.2;
                var_0 = 0;
            }

            _id_38CB( 0, getdvarint( "ui_selected_memento_id" ) );
        }
        else
        {
            level.player _meth_8115( 1 );
            var_0 = 1;
            level.player _meth_84B7( 1.8, 52.8, 20, 20 );
            level.player _meth_83C6( "mission_select" );
            level.player _id_0321::_id_A566( "mission_select", 0 );
            level.player _meth_806B( 0.7, 1, 1, 1, 0, 0 );
        }

        waitframe();
    }
}

_id_8524( var_0 )
{
    thread _id_02D0::_id_5C98( "mementos_key_light", 0.2, 5000 );
    thread _id_02D0::_id_5C98( "mementos_fill_light", 0.2, 15000 );
    thread _id_02D0::_id_5C98( "mementos_rim_light", 0.2, 3000 );
}

_id_8525( var_0 )
{
    thread _id_02D0::_id_5C98( "mementos_key_light", 0.2, 0 );
    thread _id_02D0::_id_5C98( "mementos_fill_light", 0.2, 0 );
    thread _id_02D0::_id_5C98( "mementos_rim_light", 0.2, 0 );
}

_id_38CB( var_0, var_1 )
{
    var_2 = level.player _meth_8238( var_1 + 1 );
    var_3 = _func_1AE( "sp/mementos_items.csv", var_1, 4 );
    var_4 = _func_1AE( "sp/mementos_items.csv", var_1, 11 );
    var_5 = _func_1AE( "sp/mementos_items.csv", var_1, 12 );

    if ( var_4 == "" )
        var_4 = ( 0, 0, 0 );
    else
    {
        var_6 = strtok( var_4, " " );
        var_4 = ( _func_0AD( var_6[0] ), _func_0AD( var_6[1] ), _func_0AD( var_6[2] ) );
    }

    if ( var_5 == "" )
        var_5 = ( 0, 0, 0 );
    else
    {
        var_7 = strtok( var_5, " " );
        var_5 = ( _func_0AD( var_7[0] ), _func_0AD( var_7[1] ), _func_0AD( var_7[2] ) );
    }

    var_8 = level.player getvieworigin();
    var_9 = level.player _meth_8566();
    var_10 = vectornormalize( anglestoforward( var_9 ) );
    var_11 = vectornormalize( anglestoright( var_9 ) );
    var_12 = vectornormalize( anglestoup( var_9 ) );
    var_13 = var_8 + var_11 * ( 10 + var_4[0] ) + var_12 * ( 0 + var_4[1] ) + var_10 * ( 30 + var_4[2] );
    var_14 = spawn( "script_model", var_13 );

    if ( var_2 )
        var_14 setmodel( var_3 );
    else
        var_14 setmodel( var_3 + "_locked" );

    var_14.angles = var_5;
    var_15 = var_14.origin;

    if ( var_2 )
        _id_8524( var_14 );
    else
        _id_8525( var_14 );

    switch ( var_3 )
    {
        case "vm_memento_par_bottle":
            var_15 = var_14.origin + vectornormalize( var_14.origin - level.player geteye() ) * 10;
            break;
        default:
            break;
    }

    var_16 = undefined;

    if ( var_0 )
    {
        var_16 = _id_0321::_id_8F82( "player_world_arms", level.player.origin, level.player.angles );
        var_16.angles = var_9;
        var_16 _meth_805C();
        level.player _id_02FA::_id_898C();
        level.player _meth_8077( var_16, "tag_player", 0, 0, 0, 0, 0 );
    }
    else
    {
        level.player _meth_84B7( 10, 29, 20, 20, var_15 );
        level.player _meth_83C6( "mission_select_mementos" );
        level.player _id_0321::_id_A566( "mission_select_mementos", 0 );
        level.player _meth_806B( 1, 0.4, 1, 1, 0, 0 );
    }

    while ( getdvarint( "in_mementos_menu" ) )
    {
        var_17 = _func_087();
        var_18 = level.player _meth_8312();
        var_19 = level.player _meth_82F9();

        if ( isdefined( var_17 ) && level.player common_scripts\utility::_id_55E0() )
        {
            if ( issubstr( var_17, "legacysouthpaw" ) )
                var_18 = ( var_19[0], var_18[1], 0 );
            else if ( issubstr( var_17, "southpaw" ) )
                var_18 = level.player _meth_82F9();
            else if ( issubstr( var_17, "legacy" ) )
                var_18 = ( var_18[0], var_19[1], 0 );
        }

        var_20 = _func_22E( level.player _meth_8566() );
        var_21 = var_20["up"];
        var_22 = var_20["right"];
        var_23 = var_18[1] * 8;
        var_24 = -1 * var_18[0] * 8;
        var_25 = _func_22E( var_14.angles );
        var_26 = var_25["forward"];
        var_27 = var_25["up"];
        var_28 = var_25["right"];
        var_26 = _func_113( var_21, var_26, var_23 );
        var_27 = _func_113( var_21, var_27, var_23 );
        var_28 = _func_113( var_21, var_28, var_23 );
        var_26 = _func_113( var_22, var_26, var_24 );
        var_27 = _func_113( var_22, var_27, var_24 );
        var_28 = _func_113( var_22, var_28, var_24 );
        var_14.angles = _func_0EA( var_26, var_28, var_27 );

        if ( getdvarint( "ui_selected_memento_id" ) != var_1 )
            break;

        waitframe();
    }

    if ( var_0 )
    {
        level.player _meth_8057();
        level.player _id_02FA::_id_898A();
        var_16 delete();
    }

    var_14 delete();
}

_id_756F()
{
    self endon( "end_loop_thread" );

    while ( !_id_217F() )
        wait 0.1;

    _id_7C9C();
}

_id_217F()
{
    foreach ( var_1 in level.players )
    {
        if ( !var_1 _meth_8238( self._id_6104 ) )
            return 0;
    }

    return 1;
}

_id_1454()
{
    _id_8058();
    _func_004();
    waittillframeend;
    _id_7C9C();
}

_id_A653()
{
    self endon( "end_trigger_thread" );
    thread _id_47D1();
    thread _id_0935();
    self._id_586B _id_02E9::_id_0956( self._id_1DD5, undefined, "x", undefined, 72, 1, undefined, 1, undefined, 128, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 0, [ self._id_586B ] );
    self notify( "end_loop_thread" );
    _id_6102( level.player );
    _id_1454();
}

_id_0935()
{
    if ( !isdefined( self._id_586B ) )
        return;

    _id_02CA::_id_0936( self._id_586B );
}

_id_47D1()
{
    self endon( "end_trigger_thread" );
    self._id_3F3E = undefined;

    while ( !self._id_3E41 )
    {
        while ( distancesquared( level.player.origin, self._id_1DD5 ) > 250000 )
            waitframe();

        self._id_3F3E = _func_14A( level._effect["memento_glint"], 2.0, self._id_1DD5 );

        while ( distancesquared( level.player.origin, self._id_1DD5 ) <= 250000 )
            waitframe();

        self._id_3F3E delete();
    }
}

_id_8058()
{
    foreach ( var_1 in level.players )
    {
        if ( var_1 _meth_8238( self._id_6104 ) )
            continue;

        var_1 _meth_8239( self._id_6104 );
        var_1 _id_02E7::_id_930F( "mementos", 1 );
    }

    _func_18D( "found memento item " + self._id_6104 );
    _id_02B3::_id_A16B();
}

_id_4768()
{
    var_0 = self _meth_820E( "mementosTotal" );
    self _meth_820F( "mementosTotal", var_0 + 1 );
    _id_217E( self );
}

_id_217E( var_0 )
{
    var_1 = var_0 _meth_820E( "mementosTotal" );

    if ( var_1 >= level._id_6105._id_9AB4 )
        _id_0321::_id_476F( "MEMENTOS" );

    if ( var_1 >= _func_0D5( level._id_6105._id_9AB4 / 2.0 ) )
    {

    }
}

_id_6102( var_0 )
{
    self._id_586B _meth_805C();
    self._id_586B _meth_82C2();
    level thread common_scripts\utility::_id_71A9( "intelligence_pickup", self._id_1DD5 );
    var_1 = 3000;
    var_2 = 700;
    var_3 = var_1 + var_2 / 1000;

    foreach ( var_5 in level.players )
    {
        if ( var_0 != var_5 && var_5 _meth_8238( self._id_6104 ) )
            continue;

        var_6 = var_5 _id_02C6::_id_27D8( "objective", 1.5 );
        var_6.glowcolor = ( 0.7, 0.7, 0.3 );
        var_6.glowalpha = 1;
        var_6 _id_8858();
        var_6.y = -50;
        var_6.alpha = 0;
        var_6 thread _id_02C6::_id_39BD( 1, 0.5 );
        var_6 _id_0321::_id_2CED( var_1 / 1000, _id_02C6::_id_39BD, 0, var_2 / 1000 );
        var_7 = 0;

        if ( var_0 == var_5 && var_5 _meth_8238( self._id_6104 ) )
            var_6.label = &"SCRIPT_MEMENTO_PREV_FOUND";
        else
        {
            var_6.label = &"SCRIPT_MEMENTO_THIRTYTHREE";
            var_5 _id_4768();
            var_7 = var_5 _meth_820E( "mementosTotal" );
            var_6 setvalue( var_7 );
        }

        var_6 common_scripts\utility::_id_2CBE( var_3, ::destroy );
    }
}

_id_8858()
{
    self.color = ( 1, 1, 1 );
    self.alpha = 1;
    self.x = 0;
    self.alignx = "center";
    self.aligny = "middle";
    self._id_00C6 = "center";
    self._id_01CA = "middle";
    self.foreground = 1;
}
