// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_533C()
{
    level.raidtriggermovespeedscale = 0.2;
    level._id_79BF = [];
    var_0 = _id_0502::_id_2548( "raid_door" );
    var_1 = var_0 _id_0502::_id_2548( "open_trigger", ::_id_793C );
    var_2 = var_0 _id_0502::_id_2548( "locked_trigger", ::_id_79A3 );
    var_3 = var_0 _id_0502::_id_2548( "lockpick_trigger", ::_id_79A4 );
    var_4 = var_0 _id_0502::_id_2548( "explosive_trigger", ::_id_7968 );
    var_4 _id_0502::_id_2548( "explosive_model", ::_id_7964 );
    var_4 _id_0502::_id_2548( "explosive_model_cant_use", ::_id_7965 );
    var_4 _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_4 _id_0502::_id_2548( "objective", _id_0502::_id_2080 );
    var_5 = var_0 _id_0502::_id_2548( "door_clip", ::_id_793A );
    var_5 _id_0502::_id_2548( "link", _id_0502::_id_2084 );
    var_5 _id_0502::_id_2548( "close_pos", _id_0502::_id_2081 );
    var_5 _id_0502::_id_2548( "open_pos", _id_0502::_id_2080 );
    var_5 _id_0502::_id_2548( "explode_open_pos", _id_0502::_id_2080 );
    var_5 _id_0502::_id_2548( "lockpick_open_pos", _id_0502::_id_2080 );
    var_6 = _id_0502::_id_2548( "raid_wall", ::raidwallfullinit );
    var_4 = var_6 _id_0502::_id_2548( "explosive_trigger", ::raidexplosivetriggerstartfull );
    var_4 _id_0502::_id_2548( "explosive_model", ::raidexplosivemodelstartfull );
    var_4 _id_0502::_id_2548( "explosive_model_cant_use", ::_id_7965 );
    var_4 _id_0502::_id_2548( "delete_on_trigger", _id_0502::_id_207A );
    var_4 _id_0502::_id_2548( "physics_launch_on_trigger", _id_0502::_id_2087 );
    var_4 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_4 _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_4 _id_0502::_id_2548( "objective", _id_0502::_id_2080 );
    var_4 _id_0502::_id_2548( "build_static", ::_id_7A13 );
    var_4 _id_0502::_id_2548( "destroyed", ::raidwalldestroyedpartstartfull );
    var_7 = var_6 _id_0502::_id_2548( "repair_trigger", ::raidrepairtriggerstartfull );
    var_7 _id_0502::_id_2548( "repair_model", ::raidwallrepairmodelstartfull );
    var_7 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_6 _id_0502::_id_2548( "cant_use_trigger", ::_id_7962 );
    var_6 _id_0502::_id_2548( "build_static", ::raidwallstaticbuildpartstartfull );
    var_8 = var_6 _id_0502::_id_2548( "build_animated", ::raidwallanimatedstartfull );
    var_9 = var_8 _id_0502::_id_2548( "build_animated_clip", ::_id_5293 );
    var_9 _id_0502::_id_2548( "full_pos", _id_0502::_id_2081 );
    var_9 _id_0502::_id_2548( "half_pos", _id_0502::_id_2080 );
    var_10 = var_8 _id_0502::_id_2548( "mantle_brush" );
    var_6 _id_0502::_id_2548( "bomb_traversal_start" );
    var_6 _id_0502::_id_2548( "mantle_traversal_start" );
    var_6 _id_0502::_id_2548( "delete_on_load", ::raidwalldeleteonload );
    var_6 = _id_0502::_id_2548( "raid_wall_destroyed", ::_id_7A03 );
    var_4 = var_6 _id_0502::_id_2548( "explosive_trigger", ::_id_7969 );
    var_4 _id_0502::_id_2548( "explosive_model", ::_id_7966 );
    var_4 _id_0502::_id_2548( "explosive_model_cant_use", ::_id_7965 );
    var_4 _id_0502::_id_2548( "delete_on_trigger", _id_0502::_id_207A );
    var_4 _id_0502::_id_2548( "physics_launch_on_trigger", _id_0502::_id_2087 );
    var_4 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_4 _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_4 _id_0502::_id_2548( "objective", _id_0502::_id_2080 );
    var_4 _id_0502::_id_2548( "build_static", ::_id_7A14 );
    var_4 _id_0502::_id_2548( "destroyed", ::raidwalldestroyedpartstartdestroyed );
    var_7 = var_6 _id_0502::_id_2548( "repair_trigger", ::_id_79C0 );
    var_7 _id_0502::_id_2548( "repair_model", ::_id_7A12 );
    var_7 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_6 _id_0502::_id_2548( "cant_use_trigger", ::_id_7962 );
    var_6 _id_0502::_id_2548( "build_static", ::_id_7A14 );
    var_11 = var_6 _id_0502::_id_2548( "mesh_sheen", ::raidwallstaticsheensetup );
    var_8 = var_6 _id_0502::_id_2548( "build_animated", ::_id_79FF );
    var_9 = var_8 _id_0502::_id_2548( "build_animated_clip", ::_id_5293 );
    var_9 _id_0502::_id_2548( "full_pos", _id_0502::_id_2081 );
    var_9 _id_0502::_id_2548( "half_pos", _id_0502::_id_2080 );
    var_10 = var_8 _id_0502::_id_2548( "mantle_brush" );
    var_12 = var_8 _id_0502::_id_2548( "destroyed_clip" );
    var_6 _id_0502::_id_2548( "bomb_traversal_start" );
    var_6 _id_0502::_id_2548( "mantle_traversal_start" );
    var_6 _id_0502::_id_2548( "ladder_traversal_start", ::raidwallladdertraversalstartdestroyed );
    var_6 _id_0502::_id_2548( "build_ladder_traversal_start", ::raidwallbuildladdertraversalstartdestroyed );
    var_6 _id_0502::_id_2548( "delete_on_load", ::raidwalldeleteonload );
    var_6 = _id_0502::_id_2548( "raid_wall_half", ::raidwallhalfinit );
    var_4 = var_6 _id_0502::_id_2548( "explosive_trigger", ::raidexplosivetriggerstarthalf );
    var_4 _id_0502::_id_2548( "explosive_model", ::raidexplosivemodelstarthalf );
    var_4 _id_0502::_id_2548( "explosive_model_cant_use", ::_id_7965 );
    var_4 _id_0502::_id_2548( "delete_on_trigger", _id_0502::_id_207A );
    var_4 _id_0502::_id_2548( "physics_launch_on_trigger", _id_0502::_id_2087 );
    var_4 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_4 _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_4 _id_0502::_id_2548( "objective", _id_0502::_id_2080 );
    var_4 _id_0502::_id_2548( "build_static", ::raidwallstaticbuildpartstarthalf );
    var_4 _id_0502::_id_2548( "destroyed", ::raidwalldestroyedpartstarthalf );
    var_7 = var_6 _id_0502::_id_2548( "repair_trigger", ::raidrepairtriggerstarthalf );
    var_7 _id_0502::_id_2548( "repair_model", ::raidwallrepairmodelstarthalf );
    var_7 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_6 _id_0502::_id_2548( "cant_use_trigger", ::_id_7962 );
    var_6 _id_0502::_id_2548( "build_static", ::raidwallstaticbuildpartstarthalf );
    var_8 = var_6 _id_0502::_id_2548( "build_animated", ::raidwallanimatedstarthalf );
    var_9 = var_8 _id_0502::_id_2548( "build_animated_clip", ::_id_5293 );
    var_9 _id_0502::_id_2548( "full_pos", _id_0502::_id_2081 );
    var_9 _id_0502::_id_2548( "half_pos", _id_0502::_id_2080 );
    var_10 = var_8 _id_0502::_id_2548( "mantle_brush" );
    var_6 _id_0502::_id_2548( "bomb_traversal_start" );
    var_6 _id_0502::_id_2548( "mantle_traversal_start" );
    var_6 _id_0502::_id_2548( "delete_on_load", ::raidwalldeleteonload );
    var_13 = _id_0502::_id_2548( "raid_foxhole_filled", ::_id_7973 );
    var_13 _id_0502::_id_2548( "trigger", ::_id_7976 );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage0_geo", ::_id_796E );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage1_geo", ::_id_796D );
    var_13 _id_0502::_id_2548( "stage0_model", ::_id_7972 );
    var_13 _id_0502::_id_2548( "stage1_model", ::_id_796F );
    var_13 _id_0502::_id_2548( "stage2_model", ::_id_796F );
    var_13 = _id_0502::_id_2548( "raid_foxhole_midway", ::_id_7974 );
    var_13 _id_0502::_id_2548( "trigger", ::_id_7976 );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage0_geo", ::_id_796D );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage1_geo", ::_id_796E );
    var_13 _id_0502::_id_2548( "stage0_model", ::_id_796F );
    var_13 _id_0502::_id_2548( "stage1_model", ::_id_7972 );
    var_13 _id_0502::_id_2548( "stage2_model", ::_id_796F );
    var_13 = _id_0502::_id_2548( "raid_foxhole_dug", ::_id_7975 );
    var_13 _id_0502::_id_2548( "trigger", ::_id_7976 );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage0_geo", ::_id_796D );
    var_13 _id_0502::_id_2548( "raid_foxhole_stage1_geo", ::_id_796D );
    var_13 _id_0502::_id_2548( "stage0_model", ::_id_796F );
    var_13 _id_0502::_id_2548( "stage1_model", ::_id_796F );
    var_13 _id_0502::_id_2548( "stage2_model", ::_id_7972 );
    var_14 = _id_0502::_id_2548( "raid_barbed_wire", ::_id_7A1D );
    var_14 _id_0502::_id_2548( "expand_trigger", ::_id_7A1C );
    var_14 _id_0502::_id_2548( "wire", ::_id_7A1A );
    var_14 _id_0502::_id_2548( "slow_trigger", ::_id_7A1F );
    var_14 _id_0502::_id_2548( "shrink_trigger", ::_id_7A1E );
    var_14 _id_0502::_id_2548( "arrow", ::_id_7A1B );
    var_14 _id_0502::_id_2548( "repair_model" );
    var_15 = _id_0502::_id_2548( "barbed_wire_animated", ::raidwireanimated );
    var_15 _id_0502::_id_2548( "trigger", ::raidwireanimatedtrigger );
    var_15 _id_0502::_id_2548( "model", ::raidwireanimatedmodel );
    var_15 _id_0502::_id_2548( "slow_trigger", ::_id_7A1F );
    var_15 _id_0502::_id_2548( "ghost_model", ::raidwireanimatedghostmodel );
    var_15 _id_0502::_id_2548( "explosive_model", ::raidwireanimatedexplosivemodel );
    var_15 _id_0502::_id_2548( "animated_model", ::raidwireanimatedanimatedmodel );
    var_16 = _id_0502::_id_2548( "raid_sliding_door", ::raidslidingdoor );
    var_5 = var_16 _id_0502::_id_2548( "clip", ::_id_79C7 );
    var_5 _id_0502::_id_2548( "trigger", ::_id_79C8 );
    var_5 _id_0502::_id_2548( "link", _id_0502::_id_2084 );
    var_5 _id_0502::_id_2548( "open_pos", _id_0502::_id_2081 );
    var_5 _id_0502::_id_2548( "close_pos", _id_0502::_id_2080 );
    var_16 _id_0502::_id_2548( "open_door_traversal_start" );
    var_16 _id_0502::_id_2548( "mantle_traversal_start" );
}

_id_7970( var_0, var_1 )
{
    var_0._id_914B = var_1;
    var_0._id_2F16 = 0;
    var_0._id_2F0C = "down";
}

_id_7973( var_0 )
{
    _id_7970( var_0, 0 );
}

_id_7974( var_0 )
{
    _id_7970( var_0, 1 );
}

_id_7975( var_0 )
{
    _id_7970( var_0, 2 );
}

_id_7976( var_0 )
{
    var_1 = 0;
    var_2 = ( 0, 0, 0 );

    for (;;)
    {
        if ( self._id_914B == 0 )
            var_3 = &"RAIDS_USE_DIG_FOXHOLE";
        else if ( self._id_914B == 2 )
            var_3 = &"RAIDS_USE_FILL_FOXHOLE";
        else if ( self._id_2F0C == "down" )
            var_3 = &"RAIDS_USE_DIG_FOXHOLE";
        else
            var_3 = &"RAIDS_USE_FILL_FOXHOLE";

        _id_0502::_id_79E1( var_0, var_3, 3, 8, var_1 );
        var_4 = var_0._id_A240;
        var_4 _id_04D1::_id_86EC( "none" );
        var_4 _id_04D1::_id_8A60( "any" );
        var_4._id_502A = "raidDigFoxhole";
        var_4._id_A248 = "war_dynamite_mp";
        var_4._id_113F = 0;
        var_4._id_7894 = 1;
        var_0 waittill( "trigger", var_5, var_6, var_7 );

        if ( self._id_914B == 0 )
        {
            self._id_914B = 1;
            self._id_2F0C = "down";
        }
        else if ( self._id_914B == 1 )
        {
            if ( self._id_2F0C == "down" )
                self._id_914B = 2;
            else if ( self._id_2F0C == "up" )
                self._id_914B = 0;
        }
        else if ( self._id_914B == 2 )
        {
            self._id_914B--;
            self._id_2F0C = "up";
        }

        _id_7971();
    }
}

_id_7971()
{
    switch ( self._id_914B )
    {
        case 0:
            _id_7972( self._id_982D["stage0_model"][0] );
            _id_796F( self._id_982D["stage1_model"][0] );
            _id_796F( self._id_982D["stage2_model"][0] );
            _id_7972( self._id_982D["raid_foxhole_stage0_geo"][0] );
            _id_796F( self._id_982D["raid_foxhole_stage1_geo"][0] );
            break;
        case 1:
            _id_796F( self._id_982D["stage0_model"][0] );
            _id_7972( self._id_982D["stage1_model"][0] );
            _id_796F( self._id_982D["stage2_model"][0] );
            _id_796F( self._id_982D["raid_foxhole_stage0_geo"][0] );
            _id_7972( self._id_982D["raid_foxhole_stage1_geo"][0] );
            break;
        case 2:
            _id_796F( self._id_982D["stage0_model"][0] );
            _id_796F( self._id_982D["stage1_model"][0] );
            _id_7972( self._id_982D["stage2_model"][0] );
            _id_796F( self._id_982D["raid_foxhole_stage0_geo"][0] );
            _id_796F( self._id_982D["raid_foxhole_stage1_geo"][0] );
            break;
        default:
            break;
    }
}

_id_796B( var_0 )
{
    var_1 = _func_081( var_0.origin + ( 0, 0, 60 ), var_0.origin, var_0 );
    var_0 setorigin( var_1 );
}

_id_796C( var_0 )
{
    var_0._id_A049 = 1;
    var_0._id_A045 = ::_id_796B;
}

_id_796D( var_0 )
{
    _id_796C( var_0 );
    var_0 _id_0502::_id_7997();
}

_id_796E( var_0 )
{
    _id_796C( var_0 );
    var_0 _id_0502::_id_79C6();
}

_id_796F( var_0 )
{
    var_0 _id_0502::_id_7997();
}

_id_7972( var_0 )
{
    var_0 _id_0502::_id_79C6();
}

_id_793B( var_0 )
{
    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        switch ( var_1 )
        {
            case "lockpick":
            case "open":
            case "explode":
                waittillframeend;
                var_0 delete();
                return;
            default:
                break;
        }
    }
}

_id_793C( var_0 )
{
    var_0 endon( "death" );
    thread _id_793B( var_0 );
    _id_0502::_id_79E1( var_0, &"RAIDS_USE_OPEN" );
    var_0 waittill( "used", var_1 );
    self notify( "trigger", "open", var_1 );
}

_id_79A3( var_0 )
{
    var_0 endon( "death" );
    thread _id_793B( var_0 );
    _id_0502::_id_79E1( var_0, &"RAIDS_USE_OPEN" );

    for (;;)
    {
        var_0 waittill( "used", var_1 );
        var_1 iprintlnbold( "Locked" );
        _id_04F3::_id_79CB( "ammo_crate_use", var_0.origin );
    }
}

_id_79A4( var_0 )
{
    var_0 endon( "death" );
    thread _id_793B( var_0 );
    _id_0502::_id_79E1( var_0, &"RAIDS_USE_LOCK_PICK", 10, &"RAIDS_USING_LOCK_PICK" );
    var_0 waittill( "used", var_1 );
    var_1 iprintlnbold( "Lock Picked" );
    self notify( "trigger", "lockpick", var_1 );
}

_id_793A( var_0 )
{
    var_0._id_2949 = var_0._id_982D["close_pos"][0];

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        switch ( var_1 )
        {
            case "lockpick":
                _id_0502::_id_64D5( var_0, "lockpick_open_pos", 1.0 );
                return;
            case "explode":
                _id_0502::_id_64D5( var_0, "explode_open_pos", 0.1 );
                return;
            case "open":
                _id_0502::_id_64D5( var_0, "open_pos", 0.5 );
                return;
            default:
                break;
        }
    }
}

_id_7A08( var_0, var_1 )
{
    var_0._id_5708 = var_1 == 1;
    var_0._id_2F16 = 0;
    var_0._id_6210 = undefined;
    var_0._id_2599 = var_1 == 0;

    if ( isdefined( var_0.script_exploder ) )
    {
        var_2 = getentarray( var_0.script_exploder, "script_linkname" );

        foreach ( var_4 in var_2 )
        {
            if ( isdefined( var_4 ) && var_4.classname == "misc_turret" )
            {
                var_0._id_9EDD = var_4;
                continue;
            }

            if ( isdefined( var_4 ) && var_4.classname == "trigger_multiple" )
                var_0.death_trigger = var_4;
        }
    }

    _id_0502::_id_1D39( var_0 );
}

_id_7A03( var_0 )
{
    _id_7A08( var_0, 2 );
}

raidwallfullinit( var_0 )
{
    _id_7A08( var_0, 0 );
}

raidwallhalfinit( var_0 )
{
    _id_7A08( var_0, 1 );
}

_id_7968( var_0, var_1 )
{
    var_0 endon( "disable_explode" );
    var_2 = var_1 == 2 || var_1 == 1;
    var_3 = 0;
    var_4 = ( 0, 0, 0 );

    if ( isdefined( var_0._id_982D["objective"] ) && var_0._id_982D["objective"].size )
    {
        var_3 = 1;
        var_4 = var_0._id_982D["objective"][0].origin - var_0.origin;
    }

    if ( common_scripts\utility::_id_562E( var_2 ) )
    {
        var_0 _meth_80CE( "" );
        var_0 _meth_80B3();
        self waittillmatch( "trigger", "repaired" );
    }

    for (;;)
    {
        var_0 makeusable();
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_PLACE_EXPLOSIVE", 3, 8, var_3 );
        var_5 = var_0._id_A240;
        var_5 _id_04D1::_id_86EC( "none" );
        var_5 _id_04D1::_id_8A60( "any" );
        var_5._id_502A = "raidPlantExplosive";

        if ( isdefined( self.targetname ) && ( self.targetname == "shingle" || self.targetname == "barbed_wire" ) )
            var_5._id_A248 = "war_bangalore_mp";
        else
            var_5._id_A248 = "war_dynamite_mp";

        var_5._id_A23C = 0;
        var_5._id_113F = 0;
        var_5._id_7894 = 1;

        if ( var_3 )
        {
            var_5 _id_04D1::_id_860A( "friendly", "waypoint_defend" );
            var_5 _id_04D1::_id_860E( "friendly", "waypoint_defend" );
            var_5 _id_04D1::_id_860A( "enemy", "waypoint_target" );
            var_5 _id_04D1::_id_860E( "enemy", "waypoint_target" );
        }

        thread _id_796A( var_0, "explosive_planted" );

        for (;;)
        {
            self waittill( "trigger", var_6, var_7, var_8 );

            if ( var_6 == "explosive_planted" && var_8 == var_0 || var_6 == "explode" )
                break;
        }

        if ( var_6 == "explode" )
        {
            self notify( "stopRaidExplosiveTriggerUsedWait" );
            var_0 _meth_80CE( "" );
            var_0 _meth_80B3();
            self waittillmatch( "trigger", "repaired" );
            continue;
        }

        thread _id_7967( var_0, var_7 );
        var_0 _meth_80CE( "" );

        for (;;)
        {
            self waittill( "trigger", var_6, var_7, var_8 );

            if ( var_6 == "explode" )
            {
                self notify( "stopRaidExplosiveTriggerUsedWait" );
                var_0 _meth_80CE( "" );
                var_0 _meth_80B3();
                self waittillmatch( "trigger", "repaired" );
                break;
            }
        }
    }
}

_id_7969( var_0 )
{
    _id_7968( var_0, 2 );
}

raidexplosivetriggerstartfull( var_0 )
{
    _id_7968( var_0, 0 );
}

raidexplosivetriggerstarthalf( var_0 )
{
    _id_7968( var_0, 1 );
}

_id_796A( var_0, var_1 )
{
    self endon( "stopRaidExplosiveTriggerUsedWait" );
    var_0 waittill( "used", var_2 );
    self notify( "trigger", var_1, var_2, var_0 );
    var_0 notify( var_1 );
}

_id_7967( var_0, var_1 )
{
    self endon( "stop_timer" );
    var_2 = 5;

    if ( isdefined( var_1 ) && var_1 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
        var_2 = 2.5;

    var_3 = gettime() + var_2 * 1000;
    var_4 = 0;

    while ( var_3 > gettime() )
    {
        if ( var_4 != 0 )
            _id_04F3::_id_79CB( "dynamite_timer_tick", var_0.origin );
        else
            _id_04F3::_id_79CB( "dynamite_timer_tock", var_0.origin );

        var_4 = ( var_4 + 1 ) % 2;
        var_5 = ( var_3 - gettime() ) / 1000;
        var_6 = 0.05;

        if ( var_5 > 2.0 )
            var_6 = 0.5;
        else if ( var_5 > 1.0 )
            var_6 = 0.25;

        maps\mp\gametypes\_hostmigration::_id_A783( var_6 );

        if ( isdefined( level.hostmigrationtimer ) )
        {
            var_7 = maps\mp\gametypes\_hostmigration::_id_A782();
            var_3 = var_3 + var_7;
        }
    }

    maps\mp\gametypes\_hostmigration::_id_A782();
    thread _id_7963( var_0, undefined, var_1, 0 );
}

_id_7963( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0._id_982D["explosive_model"][0];

    if ( !common_scripts\utility::_id_562E( var_3 ) )
    {
        var_5 = var_4.origin + vectornormalize( anglestoright( var_4.angles ) ) * 15;

        if ( isdefined( var_2 ) )
            var_0 _meth_81D5( var_5, 150, 180, 80, var_2, "MOD_EXPLOSIVE", "bomb_site_mp" );
        else
            var_0 _meth_81D5( var_5, 150, 180, 80, undefined, "MOD_EXPLOSIVE", "bomb_site_mp" );
    }

    self notify( "stop_timer" );

    if ( isdefined( var_1 ) && isdefined( var_1._id_A240 ) )
        var_1._id_A240 notify( "disabled" );

    if ( isdefined( var_0 ) && isdefined( var_0._id_A240 ) )
        var_0._id_A240 thread _id_2F6E();

    self._id_2599 = 0;
    self notify( "trigger", "explode", var_2, var_0, var_3 );

    if ( isdefined( var_2 ) )
    {
        if ( !common_scripts\utility::_id_562E( var_3 ) )
            _id_0506::_id_166E( var_2, "wall_destroyed" );

        if ( _id_0502::_id_21AC( self, var_2 ) )
            _id_0502::_id_7923( var_2 );
    }
}

_id_2F6E()
{
    self notify( "disabled" );
    waittillframeend;
    _id_04D1::_id_2D58();
}

_id_7964( var_0, var_1 )
{
    level._effect["raid_door_explode"] = loadfx( "vfx/map/mp_raid_cobra/raid_wall_breach_mp" );
    var_2 = var_1 == 2 || var_1 == 1;
    var_3 = var_0._id_982E;
    var_0._id_6A55 = var_0 _meth_85A0();

    if ( common_scripts\utility::_id_562E( var_2 ) )
        var_0 _id_0502::_id_7997();

    var_0 thread maps\mp\gametypes\_damage::_id_8676( 10, "standard_nosound", ::_id_7A01, _id_0502::_id_1D37, 0 );
    var_0 _meth_82C3( 0 );
    var_0._id_0C2E = 1;
    var_4 = undefined;

    for (;;)
    {
        self waittill( "trigger", var_5, var_6, var_7, var_8 );

        switch ( var_5 )
        {
            case "explode":
                if ( var_7 == var_3 && !common_scripts\utility::_id_562E( var_8 ) )
                {
                    _id_04F3::_id_79CB( "mp_war_bomb_explo", var_0.origin );
                    var_9 = "default";

                    if ( isdefined( var_0._id_8260 ) )
                        var_9 = var_0._id_8260;

                    switch ( var_9 )
                    {
                        case "brick":
                            playfx( common_scripts\utility::_id_44F5( "raid_wall_mp" ), var_0.origin, anglestoforward( var_0.angles + ( 0, -90, 0 ) ) );
                            break;
                        case "sand":
                            playfx( common_scripts\utility::_id_44F5( "raid_sand_breach_mp" ), var_0.origin, anglestoforward( var_0.angles + ( -30, -90, 0 ) ) );
                            break;
                        default:
                            playfx( common_scripts\utility::_id_44F5( "raid_door_explode" ), var_0.origin, anglestoforward( var_0.angles + ( 0, -90, 0 ) ) );
                            break;
                    }
                }

                var_0 _id_0502::_id_7997();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_4 ) )
                    var_4 delete();

                if ( isdefined( self._id_8260 ) && self._id_8260 == "raid_wall_single_destroy" )
                {
                    var_10 = var_0._id_982E._id_982E._id_982D["bomb_traversal_start"];

                    if ( isdefined( var_10 ) )
                    {
                        _id_2FC5( var_10 );
                        var_0._id_982E._id_982E._id_982D["bomb_traversal_start"] = undefined;
                    }
                }

                break;
            case "explosive_planted":
                if ( var_7 == var_3 )
                {
                    var_11 = 5;

                    if ( isdefined( var_6 ) && var_6 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
                        var_11 = 2.5;

                    var_4 = _func_071( "war_dynamite_mp", var_0.origin, ( 0, 0, 0 ), var_11 + 1 );
                    var_4 linktosynchronizedparent( var_0 );

                    if ( var_0.model == "par_dynamite_01_sheen" )
                        var_0 setmodel( "par_dynamite_01" );

                    if ( var_0.model == "npc_usa_bangalore_base_sheen" )
                        var_0 setmodel( "npc_usa_bangalore_war" );
                    else
                        var_0 setmodel( "par_dynamite_01" );

                    var_0 _meth_82C3( 1 );
                    var_0._id_706B = var_6.team;
                    _id_0502::_id_7D5C( var_0 );
                    _func_01E( "war_dynamite_mp_" + var_0 getentitynumber(), var_11 + 1, var_0.origin, 300, 300, "allies", "axis" );
                    var_7 thread _id_0502::_id_8A18( var_0 );
                }

                break;
            case "explosive_defused":
            case "repaired":
                if ( var_0.model == "par_dynamite_01" )
                    var_0 setmodel( "par_dynamite_01_sheen" );

                if ( var_0.model == "npc_usa_bangalore_base" )
                    var_0 setmodel( "npc_usa_bangalore_base_sheen" );
                else
                    var_0 setmodel( "par_dynamite_01_sheen" );

                var_0 _id_0502::_id_79C6();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_4 ) )
                    var_4 delete();

                break;
            default:
                break;
        }
    }
}

_id_7966( var_0 )
{
    _id_7964( var_0, 2 );
}

raidexplosivemodelstartfull( var_0 )
{
    _id_7964( var_0, 0 );
}

raidexplosivemodelstarthalf( var_0 )
{
    _id_7964( var_0, 1 );
}

_id_7965( var_0 )
{
    var_0 delete();
}

_id_7962( var_0 )
{
    var_0 delete();
}

raidwalldeleteonload( var_0 )
{
    var_0 delete();
}

_id_2F87( var_0, var_1 )
{
    var_0 endon( "deleted" );

    for (;;)
    {
        self waittillmatch( "trigger", var_1 );
        var_0 notify( "disabled" );
    }
}

_id_79BF( var_0, var_1 )
{
    var_0 endon( "disable_repair" );
    level._id_79BF[level._id_79BF.size] = var_0;
    var_2 = var_1 == 2 || var_1 == 1;
    var_3 = ( 0, 0, 0 );
    var_4 = self._id_982D["repair_trigger"];

    foreach ( var_6 in var_4 )
        var_3 = var_3 + var_6.origin;

    var_3 = var_3 / var_4.size;
    _id_0502::_id_1D3A( var_3, !var_2 );

    for (;;)
    {
        if ( !common_scripts\utility::_id_562E( var_2 ) )
        {
            _id_0502::_id_1D3B( self._id_2599 );
            var_0 _meth_80B3();
            var_0 _meth_80CE( "" );

            for (;;)
            {
                self waittill( "trigger", var_8, var_9, var_10 );

                if ( var_8 == "explode" )
                    break;
            }
        }

        var_2 = 0;
        var_0 makeusable();
        var_11 = 7;

        if ( common_scripts\utility::_id_562E( self.nohalfstate ) )
            var_11 = 6;

        _id_0502::_id_79E1( var_0, &"RAIDS_REPAIR_USE", 5, var_11 );
        var_0._id_A240 _id_04D1::_id_86EC( "none" );
        var_0._id_A240._id_502A = "raidRepair";
        var_0._id_A240._id_A248 = "war_hammer_assemble_mp";
        var_0._id_A240._id_A23C = 0;

        if ( !( isdefined( var_0._id_8260 ) && var_0._id_8260 == "dontSaveProgress" ) )
            var_0._id_A240._id_5F95 = 1;

        var_0._id_A240._id_113F = 0;
        var_0._id_A240._id_7894 = 1;
        thread _id_2F87( var_0._id_A240, "explode" );
        _id_0502::_id_1D3B( self._id_2599 );
        var_0 waittill( "used", var_9 );

        if ( _id_0502::_id_21AC( self, var_9 ) )
            _id_0502::_id_7922( var_9 );

        _id_0506::_id_166E( var_9, "wall_built" );
        self._id_2599 = 1;
        self notify( "trigger", "repaired", var_9, var_0 );
    }
}

_id_79C0( var_0 )
{
    _id_79BF( var_0, 2 );
}

raidrepairtriggerstartfull( var_0 )
{
    _id_79BF( var_0, 0 );
}

raidrepairtriggerstarthalf( var_0 )
{
    _id_79BF( var_0, 1 );
}

_id_7A13( var_0, var_1 )
{
    var_0 endon( "death" );
    var_2 = var_1 == 2 || var_1 == 1;
    var_3 = self._id_982D["repair_trigger"];
    var_4 = _id_0502::_id_207D( "bomb_traversal_start" );
    self._id_56FC = 1;

    for (;;)
    {
        if ( !common_scripts\utility::_id_562E( var_2 ) )
        {
            if ( !( isdefined( var_0._id_8260 ) && var_0._id_8260 == "noDamage" ) )
                thread _id_7A15( var_0 );

            self waittillmatch( "trigger", "explode" );

            foreach ( var_6 in var_3 )
                var_6 makeusable();

            var_0 _meth_82C3( 0 );
            var_0 notify( "end_damageWatch" );
        }

        var_2 = 0;
        _id_0502::_id_985E( var_0, game["attackers"] );
        var_0 _id_0502::_id_7997();
        self._id_56FC = 0;
        _id_7A0B( var_0, undefined, var_4 );
        self waittillmatch( "trigger", "repaired" );

        foreach ( var_6 in var_3 )
            var_6 _meth_80B3();

        var_0 _id_0502::_id_79C6();
        self._id_56FC = 1;
        _id_7A09( var_0, undefined, var_4 );
    }
}

raidwallladdertraversalstartdestroyed( var_0 )
{
    var_0 endon( "death" );
    var_1 = var_0;
    var_2 = _func_0B5( var_0.target, "targetname" );

    for (;;)
    {
        _func_205( var_1, var_2, 1 );
        self waittillmatch( "trigger", "repaired" );
        _func_206( var_1, var_2, 1 );
        self waittillmatch( "trigger", "explode" );
    }
}

raidwallbuildladdertraversalstartdestroyed( var_0 )
{
    var_0 endon( "death" );
    var_1 = var_0;
    var_2 = _func_0B5( var_0.target, "targetname" );

    for (;;)
    {
        _func_206( var_1, var_2, 1 );
        self waittillmatch( "trigger", "repaired" );
        _func_205( var_1, var_2, 1 );
        self waittillmatch( "trigger", "explode" );
    }
}

_id_5293( var_0 )
{

}

_id_79FF( var_0 )
{
    _id_79FB( var_0, 2 );
}

raidwallanimatedstartfull( var_0 )
{
    _id_79FB( var_0, 0 );
}

raidwallanimatedstarthalf( var_0 )
{
    _id_79FB( var_0, 1 );
}

_id_79FB( var_0, var_1 )
{
    var_0 endon( "death" );

    if ( var_0.model == "mp_raid_breakable_wall" )
    {
        var_2 = "mp_raids_wall_full_destroy";
        var_3 = "mp_raids_wall_full_repair";
        var_4 = "mp_raids_wall_full_reverse";
        var_5 = "mp_raids_wall_full2half_destroy";
        var_6 = "mp_raid_breakable_wall";
        var_7 = "mp_raid_breakable_wall_static_half";
        var_8 = "mp_raid_breakable_wall_static_whole_dmg";
        var_9 = "mp_raid_breakable_wall_static_whole_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "mp_raid_breakable_manor_wall" )
    {
        var_2 = "mp_raids_manorwall_full_destroy";
        var_3 = "mp_raids_manorwall_full_repair";
        var_4 = "mp_raids_manorwall_full_reverse";
        var_5 = "mp_raids_manorwall_full2half_destroy";
        var_6 = "mp_raid_breakable_manor_wall";
        var_7 = "mp_raid_breakable_manor_wall_static_half";
        var_8 = "mp_raid_breakable_manor_wall_static_whole";
        var_9 = "mp_raid_breakable_manor_wall_static_whole_dmg";
        var_10 = "buildable_wood_wall_lp";
        var_11 = "buildable_wood_wall_collapse";
    }
    else if ( var_0.model == "mp_raid_ladder_01_broken_rig" )
    {
        var_2 = "mp_raids_ladder_destroy";
        var_3 = "mp_raids_ladder_repair";
        var_4 = "mp_raids_ladder_destroy";
        var_5 = undefined;
        var_6 = "mp_raid_ladder_01_broken_rig";
        var_7 = undefined;
        var_8 = "mp_raid_ladder_01";
        var_9 = "mp_raid_ladder_01_broken";
        var_10 = "buildable_wood_wall_lp";
        var_11 = "buildable_wood_wall_collapse";
    }
    else if ( var_0.model == "mp_raid_ladder_03_broken" )
    {
        var_2 = "mp_raids_tun_ladder_destroy";
        var_3 = "mp_raids_tun_ladder_repair";
        var_4 = "mp_raids_tun_ladder_destroy";
        var_5 = undefined;
        var_6 = "mp_raid_ladder_03_broken";
        var_7 = undefined;
        var_8 = "mp_raid_ladder_03_broken";
        var_9 = "mp_raid_ladder_03_broken";
        var_10 = "buildable_wood_wall_lp";
        var_11 = "buildable_wood_wall_collapse";
    }
    else if ( var_0.model == "rblg_breakable_log_wall" )
    {
        var_2 = "mp_raids_logwall_full_destroy";
        var_3 = "mp_raids_logwall_full_repair";
        var_4 = "mp_raids_logwall_full_reverse";
        var_5 = "mp_raids_logwall_full2half_destroy";
        var_6 = "rblg_breakable_log_wall";
        var_7 = "rblg_breakable_log_wall_static_half";
        var_8 = "rblg_breakable_log_wall_static_whole";
        var_9 = "rblg_breakable_log_wall_static_whole_dmg";
        var_10 = "buildable_wood_wall_lp";
        var_11 = "buildable_wood_wall_collapse";
    }
    else if ( var_0.model == "mp_bunker_door_brick_01_window_01" )
    {
        var_2 = "mp_raids_bunkerdoor_window_full_destroy";
        var_3 = "mp_raids_bunkerdoor_window_full_repair";
        var_4 = "mp_raids_bunkerdoor_window_full_reverse";
        var_5 = "mp_raids_bunkerdoor_window_full2half_destroy";
        var_6 = "mp_bunker_door_brick_01_window_01";
        var_7 = "mp_raids_bunker_door_window_01_static_half";
        var_8 = "mp_raids_bunker_door_window_01_static_whole";
        var_9 = "mp_raids_bunker_door_window_01_static_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "swf_bunker_door_brick_01_window_01" )
    {
        var_2 = "mp_raids_dlc4_vaultdoor_full_destroy";
        var_3 = "mp_raids_dlc4_vaultdoor_full_repair";
        var_4 = "mp_raids_dlc4_vaultdoor_full_reverse";
        var_5 = "mp_raids_dlc4_vaultdoor_full2half_destroy";
        var_6 = "swf_bunker_door_brick_01_window_01";
        var_7 = "swf_bunker_door_brick_01_window_01_static_half";
        var_8 = "swf_bunker_door_brick_01_window_01_static_whole";
        var_9 = "swf_bunker_door_brick_01_window_01_static_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "mp_tun_door_brick_01_window_01" )
    {
        var_2 = "mp_raids_bunkerdoor_window_full_destroy";
        var_3 = "mp_raids_bunkerdoor_window_full_repair_b";
        var_4 = "mp_raids_bunkerdoor_window_full_reverse_b";
        var_5 = "mp_raids_bunkerdoor_window_full2half_destroy";
        var_6 = "mp_tun_door_brick_01_window_01";
        var_7 = "mp_raids_tun_door_window_01_static_half";
        var_8 = "mp_raids_tun_door_window_01_static_whole";
        var_9 = "mp_raids_tun_door_window_01_static_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "hus_door_buildable_wall_01" )
    {
        var_2 = "mp_war_husky_door_full_destroy";
        var_3 = "mp_war_husky_door_full_repair";
        var_4 = "mp_war_husky_door_full_reverse";
        var_5 = "mp_war_husky_door_full2half_destroy";
        var_6 = "hus_door_buildable_wall_01";
        var_7 = "hus_door_buildable_wall_static_half";
        var_8 = "hus_door_buildable_wall_static_full";
        var_9 = "hus_door_buildable_wall_static_full_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "tun_door_buildable_wall_01" )
    {
        var_2 = "mp_war_husky_door_full_destroy";
        var_3 = "mp_war_husky_door_full_repair_b";
        var_4 = "mp_war_husky_door_full_reverse_b";
        var_5 = "mp_war_husky_door_full2half_destroy";
        var_6 = "tun_door_buildable_wall_01";
        var_7 = "tun_door_buildable_wall_static_half";
        var_8 = "tun_door_buildable_wall_static_full";
        var_9 = "tun_door_buildable_wall_static_full_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }
    else if ( var_0.model == "tun_guard_tower_01" )
    {
        var_2 = "mp_raids_guard_tower_full_destroy";
        var_3 = "mp_raids_guard_tower_full_repair";
        var_4 = "mp_raids_guard_tower_full_reverse";
        var_5 = undefined;
        var_6 = "tun_guard_tower_01";
        var_7 = undefined;
        var_8 = "tun_guard_tower_01";
        var_9 = "tun_guard_tower_01";
        var_10 = "buildable_wood_wall_lp";
        var_11 = "buildable_wood_wall_collapse";
    }
    else
    {
        var_2 = "mp_raids_bunkerdoor_full_destroy";
        var_3 = "mp_raids_bunkerdoor_full_repair";
        var_4 = "mp_raids_bunkerdoor_full_reverse";
        var_5 = "mp_raids_bunkerdoor_full2half_destroy";
        var_6 = "mp_raids_bunker_door_brick_01_des";
        var_7 = "mp_raids_bunker_door_brick_01_static_half";
        var_8 = "mp_raids_bunker_door_brick_01_static_whole";
        var_9 = "mp_raids_bunker_door_brick_01_static_dmg";
        var_10 = "buildable_wall_lp";
        var_11 = "buildable_wall_collapse";
    }

    if ( !isdefined( var_5 ) || !isdefined( var_7 ) )
        self.nohalfstate = 1;

    if ( isdefined( var_0._id_8260 ) )
    {
        var_0.mesh_anim_sheen = var_0._id_8260;
        var_0.mesh_anim_original = var_0.model;
    }

    waittillframeend;

    if ( var_1 == 2 )
    {
        var_0 _id_7A0C( var_2, undefined, var_6 );
        raidwallturrettoggle( 0 );
        raidwallsheenanimatetoggle( 0, var_0 );
        raidwallsheentoggle( 0 );
        raidwalldeathtrigger( 0 );
    }
    else if ( var_1 == 1 )
    {
        var_0 _id_7A0C( var_5, undefined, var_6 );
        _id_0502::_id_7D5C( var_0 );
        _id_79FD( var_0, 2 );
    }

    var_12 = var_1 == 2 || var_1 == 1;
    var_13 = var_1 == 1;

    for (;;)
    {
        if ( !var_12 )
        {
            _id_79FC( var_0, "full" );
            raidwallturrettoggle( 1 );
            raidwallsheenanimatetoggle( 1, var_0 );
            raidwallsheentoggle( 1 );
            raidwalldeathtrigger( 1 );
            _id_0502::_id_7D5C( var_0 );
            _id_79FD( var_0, 4, var_9 );
            self waittillmatch( "trigger", "explode" );
            var_0._id_93FD = 1;
            var_0 _id_0502::_id_793D( "drop" );
            var_0 _id_7A0C( var_2, undefined, var_6 );
        }

        if ( !var_13 )
        {
            _id_79FC( var_0, "none" );
            raidwallturrettoggle( 0 );
            raidwallsheenanimatetoggle( 0, var_0 );
            raidwallsheentoggle( 0 );
            raidwalldeathtrigger( 0 );
        }

        var_12 = 0;
        var_14 = 0;

        if ( common_scripts\utility::_id_562E( self._id_2F16 ) )
            break;

        var_15 = self._id_982D["repair_trigger"];

        if ( !var_15.size )
            break;

        if ( !var_13 )
            var_14 = _id_7A05( var_15, var_0, var_3, var_4, var_5, var_6, var_7, var_8, var_10, var_11 );
        else
        {
            var_16 = var_15[0]._id_A240;
            raidwallrepairtriggersetcurprogress( var_15, int( var_16._id_A23F / 2 ) );
        }

        var_13 = 0;

        if ( !var_14 )
        {
            _id_79FC( var_0, "half" );
            raidwallturrettoggle( 0 );
            raidwallsheenanimatetoggle( 0, var_0 );
            raidwallsheentoggle( 0 );
            raidwalldeathtrigger( 0 );
            _id_0502::_id_7D5C( var_0 );
            _id_79FD( var_0, 2 );
            thread _id_7A07( var_15, var_0, var_3, var_5, var_4, var_6, var_7, var_8, var_10, var_11 );

            for (;;)
            {
                self waittill( "trigger", var_17 );

                if ( var_17 == "explode" || var_17 == "repaired" )
                {
                    var_0._id_93FD = 1;
                    raidwallrepairtriggersetcurprogress( var_15, 0 );

                    if ( var_17 == "explode" )
                    {
                        var_12 = 1;
                        var_0 _id_0502::_id_793D( "drop" );
                        var_0 _id_7A0C( var_2, 2.5, undefined, var_6 );
                    }

                    self notify( "stopHalfThink" );
                    var_0 _id_7A17();
                    break;
                }
            }
        }
        else
        {

        }
    }
}

raidwallturrettoggle( var_0 )
{
    if ( !isdefined( self._id_9EDD ) )
        return;

    if ( var_0 == 1 )
    {
        self._id_9EDD _meth_8132();
        self._id_9EDD _meth_805B();
    }
    else
    {
        var_1 = self._id_9EDD _meth_80E2();

        if ( isplayer( var_1 ) )
        {
            if ( var_1 _meth_8347() )
                var_1 _meth_85E9();
        }

        self._id_9EDD _meth_8133();
        self._id_9EDD _meth_805C();
    }
}

raidwallsheenanimatetoggle( var_0, var_1 )
{
    if ( isdefined( var_1.mesh_anim_sheen ) )
    {
        if ( var_0 == 1 )
            var_1 setmodel( var_1.mesh_anim_original );
        else
            var_1 setmodel( var_1.mesh_anim_sheen );
    }
}

raidwallsheentoggle( var_0 )
{
    var_1 = self._id_982D["mesh_sheen"];

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( var_0 == 1 )
            {
                var_3 setmodel( var_3.mesh_original );
                continue;
            }

            var_3 setmodel( var_3.mesh_sheen );
        }
    }
}

raidwalldeathtrigger( var_0 )
{
    if ( !isdefined( self.death_trigger ) )
        return;

    var_1 = self.death_trigger;

    if ( var_0 == 1 )
        return;
    else
    {
        var_2 = var_1 _meth_809E( level.players );

        foreach ( var_4 in var_2 )
            var_4 _meth_8059( 500, var_4.origin, undefined, undefined, "MOD_EXPLOSIVE" );
    }
}

raidwallrepairtriggersetcurprogress( var_0, var_1 )
{
    foreach ( var_3 in var_0 )
    {
        var_4 = var_3._id_A240;
        var_4._id_28D5 = var_1;
    }
}

_id_258A( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        var_3 = _func_0B5( var_2.target, "targetname" );
        _func_205( var_2, var_3 );
        _func_206( var_2, var_3, 1 );
    }
}

_id_2FC5( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        var_3 = _func_0B5( var_2.target, "targetname" );
        _func_205( var_2, var_3 );
    }
}

_id_7A09( var_0, var_1, var_2 )
{
    if ( var_0 _id_0502::_id_56D3() )
    {
        if ( isdefined( var_2 ) )
        {
            _id_258A( var_2 );

            if ( isdefined( level._id_1B31 ) )
                self [[ level._id_1B31 ]]( var_2 );
        }

        if ( isdefined( var_1 ) )
            _id_2FC5( var_1 );

        var_0 _meth_805F();
    }
}

_id_7A0A( var_0, var_1, var_2 )
{
    if ( var_0 _id_0502::_id_56D3() )
    {
        if ( isdefined( var_1 ) )
        {
            _id_258A( var_1 );

            foreach ( var_4 in var_2 )
            {
                _func_39D( var_4, game["defenders"], 0 );
                _func_39D( var_4, game["attackers"], 0 );
            }
        }

        if ( isdefined( var_2 ) )
            _id_2FC5( var_2 );

        var_0 _meth_805F();
    }
}

_id_7A0B( var_0, var_1, var_2 )
{
    if ( var_0 _id_0502::_id_56D3() )
    {
        var_0 _meth_8060();

        if ( isdefined( var_2 ) )
        {
            _id_2FC5( var_2 );

            foreach ( var_4 in var_2 )
            {
                _func_39D( var_4, game["defenders"], 0 );
                _func_39D( var_4, game["attackers"], 0 );
            }
        }

        if ( isdefined( var_1 ) )
            _id_2FC5( var_1 );
    }
}

_id_79A0( var_0 )
{
    foreach ( var_2 in level.players )
    {
        if ( var_2 _id_028D::_id_5855() && isdefined( var_2._id_706D ) && var_2._id_706D == var_0 )
            var_2 _id_028D::forcedismountweapon();
    }
}

removecollidingplantedtripwires( var_0 )
{
    if ( !isdefined( level.tripwireplantedmodels ) )
        return;

    foreach ( var_2 in level.tripwireplantedmodels )
    {
        if ( isdefined( var_2 ) )
        {
            if ( distancesquared( var_0.origin, var_2.origin ) > 360000 )
                continue;

            if ( var_2 istouching( var_0 ) || isdefined( var_2._id_9D65 ) && var_2._id_9D65 istouching( var_0 ) )
                var_2 notify( "tripwire_delete" );
            else
            {
                var_3 = var_2.hitdir;
                var_4 = var_2.startpoint;

                for ( var_5 = 0; var_5 <= 1.0; var_5 = var_5 + 0.05 )
                {
                    var_6 = var_4 + var_3 * var_5;

                    if ( var_0 _meth_858B( var_6 ) )
                    {
                        var_2 notify( "tripwire_delete" );
                        break;
                    }
                }
            }
        }
    }
}

_id_79FC( var_0, var_1 )
{
    var_2 = var_0._id_982D["build_animated_clip"];
    var_3 = var_0._id_982D["mantle_brush"];
    var_4 = var_0._id_982D["destroyed_clip"];
    var_5 = var_0._id_982E._id_982D["mantle_traversal_start"];
    var_6 = var_0._id_982E._id_982D["bomb_traversal_start"];

    foreach ( var_8 in var_2 )
    {
        if ( var_1 == "full" )
        {
            self._id_5708 = 0;
            self._id_56FC = 1;
            var_8 _meth_82C1();
            var_8.origin = var_8._id_982D["full_pos"][0].origin;

            if ( isdefined( var_4 ) )
            {
                foreach ( var_10 in var_4 )
                {
                    var_10 _meth_82C2();
                    var_10._id_A046 = 0;
                    var_10 _meth_82B1( var_10.origin - ( 0, 320, 0 ), 0.1 );
                }
            }

            _id_79A0( var_8 );
            _id_7A09( var_8, var_5, var_6 );
            removecollidingplantedtripwires( var_8 );
            var_8 _id_0502::_id_793D();
            continue;
        }

        if ( var_1 == "half" )
        {
            self._id_5708 = 1;
            self._id_56FC = 0;
            var_8 _meth_82C1();
            var_8.origin = var_8._id_982D["half_pos"][0].origin;

            if ( isdefined( var_4 ) )
            {
                foreach ( var_10 in var_4 )
                {
                    var_10 _meth_82C2();
                    var_10._id_A046 = 0;
                    var_10 _meth_82B1( var_10.origin - ( 0, 320, 0 ), 0.1 );
                }
            }

            _id_7A0A( var_8, var_5, var_6 );
            removecollidingplantedtripwires( var_8 );
            var_8 _id_0502::_id_793D();
            continue;
        }

        var_8 _id_0502::_id_793D( "drop" );
        self._id_5708 = 0;
        self._id_56FC = 0;
        var_8 _meth_82C2();

        if ( isdefined( var_4 ) )
        {
            foreach ( var_10 in var_4 )
            {
                var_10 _meth_82C1();
                var_10._id_A046 = 1;
                var_10 _meth_82B1( var_10.origin + ( 0, 320, 0 ), 0.1 );
            }
        }

        _id_7A0B( var_8, var_5, var_6 );
    }

    if ( isdefined( var_3 ) )
    {
        foreach ( var_18 in var_3 )
        {
            if ( !isdefined( var_18._id_6C51 ) )
                var_18._id_6C51 = var_18 _meth_85A0();

            if ( var_1 == "full" )
            {
                var_18 _meth_82C2();
                var_18 _meth_80B1();
                continue;
            }

            if ( var_1 == "half" )
            {
                var_18 _meth_82C1();
                var_18 _meth_80B0( var_18._id_6C51 );
                continue;
            }

            var_18 _meth_82C2();
            var_18 _meth_80B1();
        }
    }
}

_id_6987( var_0, var_1 )
{
    var_1 endon( "death" );
    var_1 endon( "disconnect" );
    var_0 endon( "endUse" );

    while ( isdefined( self._id_A248 ) && var_1 getcurrentweapon() != self._id_A248 )
    {
        waitframe();
        waittillframeend;
    }

    return 1;
}

_id_7A18( var_0 )
{
    self endon( "beginUse" );
    var_0._id_A240 _id_04D1::_id_0C30( "any" );
    var_0 waittill( "beginUse", var_1 );
    self notify( "beginUse", var_0, var_1 );
}

_id_7A00( var_0 )
{
    var_1 = spawnstruct();

    foreach ( var_3 in var_0 )
    {
        if ( isdefined( var_3._id_A240 ) )
            var_1 thread _id_7A18( var_3 );
    }

    var_1 waittill( "beginUse", var_5, var_6 );

    foreach ( var_3 in var_0 )
    {
        if ( var_3 != var_5 )
            var_3._id_A240 _id_04D1::_id_0C30( "none" );
    }

    return [ var_5, var_6 ];
}

_id_7A05( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "stopFullThink" );
    var_10 = 0.5;

    if ( common_scripts\utility::_id_562E( self.nohalfstate ) )
        var_10 = 1.0;

    for (;;)
    {
        [var_12, var_13] = _id_7A00( var_0 );
        var_14 = var_12._id_A240 _id_6987( var_12, var_13 );

        if ( !common_scripts\utility::_id_562E( var_14 ) )
            continue;

        if ( !var_13 istouching( var_12 ) && !common_scripts\utility::_id_562E( self.devcommandactive ) )
            continue;

        thread _id_7A06( var_12, var_1, var_10 );

        if ( isdefined( var_1.mesh_anim_sheen ) )
            var_1 _id_7A0C( var_2, undefined, var_1.mesh_anim_sheen, var_7, var_13 );
        else
            var_1 _id_7A0C( var_2, undefined, var_5, var_7, var_13 );

        var_1 _id_7A0E( var_8 );
        var_12 waittill( "endUse", var_13, var_14 );
        var_1 _id_7A17();
        var_15 = var_12._id_A240;

        if ( var_14 && !self._id_2F16 )
        {
            raidwallrepairtriggersetcurprogress( var_0, 0 );
            return 1;
        }

        var_16 = 2.0;
        var_17 = var_15._id_28D5 / var_15._id_A23F;
        var_18 = var_15._id_A23F / 1000;
        var_19 = _id_02EF::_id_8086( var_17, 0.0, 1.0, 0.01, 1.0 );

        if ( var_17 < var_10 || self._id_2F16 )
        {
            var_20 = var_18 * ( 1.0 - var_17 ) / var_16;

            if ( isdefined( var_1.mesh_anim_sheen ) )
                var_1 _id_7A0C( var_3, var_20, undefined, var_1.mesh_anim_sheen, var_13 );
            else
                var_1 _id_7A0C( var_3, var_20, var_5, undefined, var_13 );

            var_1 _id_7A0F( var_9, var_19 );
            raidwallrepairtriggersetcurprogress( var_0, 0 );

            if ( self._id_2F16 )
            {
                _id_79FC( var_1, "none" );
                raidwallturrettoggle( 0 );
                raidwallsheenanimatetoggle( 0, var_1 );
                raidwallsheentoggle( 0 );
                raidwalldeathtrigger( 0 );
            }

            continue;
        }

        var_20 = var_18 * ( 1.0 - ( 2.0 * var_17 - 1.0 ) ) / var_16;
        var_1 thread _id_7A0C( var_4, var_20, var_5, var_6, var_13 );
        var_1 _id_7A0F( var_9, var_19 );
        raidwallrepairtriggersetcurprogress( var_0, int( var_15._id_A23F / 2 ) );
        return 0;
    }
}

_id_7A06( var_0, var_1, var_2 )
{
    self endon( "stopFullThink" );
    var_0 endon( "endUse" );
    var_0 endon( "death" );
    var_3 = var_0._id_A240;

    while ( var_3._id_28D5 / var_3._id_A23F < var_2 )
        waitframe();

    _id_79FC( var_1, "half" );
    raidwallturrettoggle( 0 );
    raidwallsheenanimatetoggle( 0, var_1 );
    raidwallsheentoggle( 0 );
    raidwalldeathtrigger( 0 );
}

_id_7A07( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "stopHalfThink" );

    for (;;)
    {
        [var_11, var_12] = _id_7A00( var_0 );
        var_13 = var_11._id_A240 _id_6987( var_11, var_12 );

        if ( !common_scripts\utility::_id_562E( var_13 ) )
            continue;

        if ( !var_12 istouching( var_11 ) && !common_scripts\utility::_id_562E( self.devcommandactive ) )
            continue;

        var_1 _id_7A0C( var_2, 2.5, var_5, var_7, var_12 );
        var_1 _id_7A0E( var_8 );
        var_11 waittill( "endUse", var_12, var_13 );
        var_1 _id_7A17();

        if ( var_13 && !self._id_2F16 )
            return 1;

        var_14 = 2.0;
        var_15 = var_11._id_A240;
        var_16 = var_15._id_28D5 / var_15._id_A23F;
        var_17 = var_15._id_A23F / 1000;
        var_18 = var_17 * ( 1.0 - ( 2.0 * var_16 - 1.0 ) ) / var_14;
        var_19 = _id_02EF::_id_8086( var_16, 0.0, 1.0, 0.01, 1.0 );

        if ( self._id_2F16 )
        {
            var_18 = var_17 * ( 1.0 - var_16 ) / var_14;
            var_1 _id_7A0C( var_4, var_18, var_5, undefined, var_12 );
            var_1 _id_7A0F( var_9, var_19 );
            raidwallrepairtriggersetcurprogress( var_0, 0 );
            _id_79FC( var_1, "none" );
            raidwallturrettoggle( 0 );
            raidwallsheenanimatetoggle( 0, var_1 );
        }
        else
        {
            var_1 thread _id_7A0C( var_3, var_18, var_5, var_6, var_12 );
            var_1 thread _id_7A0F( var_9, var_19 );
        }

        raidwallrepairtriggersetcurprogress( var_0, int( var_15._id_A23F / 2 ) );
    }
}

_id_7A0C( var_0, var_1, var_2, var_3, var_4 )
{
    self notify( "raidWallPlayAnim" );

    if ( isdefined( var_2 ) )
        self setmodel( var_2 );

    if ( isdefined( var_1 ) )
    {
        if ( isdefined( var_4 ) && var_4 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
            self _meth_8276( var_0, "raidWall", var_1, var_4._id_696D );
        else
            self _meth_8276( var_0, "raidWall", var_1 );
    }
    else if ( isdefined( var_4 ) && var_4 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
        self _meth_8276( var_0, "raidWall", 0, var_4._id_696D );
    else
        self _meth_8276( var_0, "raidWall" );

    if ( isdefined( var_3 ) )
        thread _id_7A0D( var_3 );
}

_id_7A0F( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1.0;

    if ( isdefined( var_0 ) )
    {
        var_2 = self.origin + ( 0, 0, 48 );
        var_3 = _func_351( var_0, undefined, var_2, "world", undefined, undefined, undefined, undefined, var_1 );
        return var_3;
    }

    return undefined;
}

_id_7A0E( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        if ( !isdefined( self._id_5F05 ) )
        {
            var_1 = self.origin + ( 0, 0, 48 );
            self._id_5F05 = _id_7A0F( var_0 );
        }
    }
}

_id_7A17()
{
    if ( isdefined( self._id_5F05 ) )
    {
        _func_352( self._id_5F05 );
        self._id_5F05 = undefined;
    }
}

_id_7A0D( var_0 )
{
    self endon( "raidWallPlayAnim" );
    self waittillmatch( "raidWall", "end" );
    self setmodel( var_0 );

    if ( var_0 == "swf_bunker_door_brick_01_window_01_static_whole" )
        self _meth_8277();
}

_id_79FD( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_0._id_93FD = undefined;
    var_0._id_29D1 = var_2;
    var_0 maps\mp\gametypes\_damage::_id_8676( var_1, "raid_buildable", ::_id_7A01, _id_0502::_id_1D38 );
}

_id_79FE( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_7A02( var_1, var_2 );

    if ( var_4 > 0 && isdefined( self._id_29D1 ) )
        self setmodel( self._id_29D1 );

    return var_4;
}

_id_7A15( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "end_damageWatch" );
    var_0._id_93FD = undefined;
    var_0 maps\mp\gametypes\_damage::_id_8676( 4, "raid_buildable", ::_id_7A01, _id_0502::_id_1D38 );
}

_id_7A02( var_0, var_1 )
{
    var_2 = -1;

    if ( _func_17B( var_1 ) && isdefined( var_0 ) )
    {
        var_3 = var_0;

        if ( _func_30D( var_0 ) )
            var_3 = maps\mp\_utility::_id_452B( var_0 );

        if ( maps\mp\_utility::_id_5856( var_3 ) )
            var_3 = maps\mp\gametypes\_class::_id_4432( var_3 );

        switch ( var_3 )
        {
            case "bouncingbetty_mp":
            case "frag_grenade_german_mp":
            case "semtex_mp":
            case "frag_grenade_mp":
                var_2 = 1;
                break;
            case "panzerschreck_mp":
            case "bazooka_mp":
            case "c4_mp":
                var_2 = 2;
                break;
            default:
                break;
        }
    }

    return var_2;
}

_id_7A16( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_7A02( var_1, var_2 );
    return var_4;
}

_id_7A01( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_0502::_id_207F();
    var_6 = 999999;
    var_7 = undefined;

    foreach ( var_9 in var_5._id_982D["explosive_trigger"] )
    {
        var_10 = distancesquared( var_9.origin, self.origin );

        if ( var_10 < var_6 )
        {
            var_6 = var_10;
            var_7 = var_9;
        }
    }

    if ( !isdefined( var_7 ) )
        var_7 = var_5._id_982D["explosive_trigger"][0];

    var_12 = var_5._id_982D["repair_trigger"][0];
    var_5 _id_7963( var_7, var_12, var_0, var_4 );
}

raidwallstaticsheensetup( var_0 )
{
    if ( isdefined( var_0._id_8260 ) )
    {
        var_0.mesh_sheen = var_0._id_8260;
        var_0.mesh_original = var_0.model;
    }
}

_id_7A14( var_0 )
{
    _id_7A13( var_0, 2 );
}

raidwallstaticbuildpartstartfull( var_0 )
{
    _id_7A13( var_0, 0 );
}

raidwallstaticbuildpartstarthalf( var_0 )
{
    _id_7A13( var_0, 1 );
}

_id_7A04( var_0, var_1 )
{
    var_0 endon( "death" );
    var_2 = var_1 == 2 || var_1 == 1;

    for (;;)
    {
        if ( !common_scripts\utility::_id_562E( var_2 ) )
        {
            var_0 _id_0502::_id_7997();
            self waittillmatch( "trigger", "explode" );
        }

        var_2 = 0;
        var_0 _id_0502::_id_79C6();
        self waittillmatch( "trigger", "repaired" );
    }
}

raidwalldestroyedpartstartdestroyed( var_0 )
{
    _id_7A13( var_0, 2 );
}

raidwalldestroyedpartstartfull( var_0 )
{
    _id_7A13( var_0, 0 );
}

raidwalldestroyedpartstarthalf( var_0 )
{
    _id_7A13( var_0, 1 );
}

_id_7A11( var_0, var_1 )
{
    thread _id_7A04( var_0, var_1 );
}

_id_7A12( var_0 )
{
    _id_7A11( var_0, 2 );
}

raidwallrepairmodelstartfull( var_0 )
{
    _id_7A11( var_0, 0 );
}

raidwallrepairmodelstarthalf( var_0 )
{
    _id_7A11( var_0, 1 );
}

_id_440F()
{
    var_0 = common_scripts\utility::_id_46B7( "raid_wall", "script_noteworthy" );
    var_1 = common_scripts\utility::_id_46B7( "raid_wall_half", "script_noteworthy" );
    var_2 = common_scripts\utility::_id_46B7( "raid_wall_destroyed", "script_noteworthy" );
    return common_scripts\utility::_id_0F73( common_scripts\utility::_id_0F73( var_0, var_2 ), var_1 );
}

_id_5A4F( var_0, var_1, var_2 )
{
    var_3 = var_1 * var_1;
    var_4 = _id_440F();
    var_5 = common_scripts\utility::_id_46B7( "exempt_from_kill", "targetname" );
    var_4 = common_scripts\utility::_id_0F94( var_4, var_5 );

    foreach ( var_7 in var_4 )
    {
        var_8 = distancesquared( var_0, var_7.origin );

        if ( var_8 < var_3 )
        {
            var_9 = var_7 _id_0502::_id_207E( "explosive_trigger" );

            if ( isdefined( var_9 ) )
            {
                var_10 = var_9 _id_0502::_id_207E( "explosive_model" );

                if ( ( var_7._id_2599 || var_7._id_5708 ) && isdefined( var_10 ) )
                    var_10 thread _id_7A01( var_2, "bomb_site_mp", "MOD_EXPLOSIVE", 10000, 1 );
            }
        }
    }
}

_id_2F99( var_0, var_1 )
{
    var_2 = var_1 * var_1;
    var_3 = _id_440F();
    var_4 = common_scripts\utility::_id_46B7( "exempt_from_kill", "targetname" );
    var_3 = common_scripts\utility::_id_0F94( var_3, var_4 );

    foreach ( var_6 in var_3 )
    {
        if ( common_scripts\utility::_id_562E( var_6._id_2F16 ) )
            continue;

        var_7 = distancesquared( var_0, var_6.origin );

        if ( var_7 < var_2 )
            disable_wall( var_6 );
    }
}

disable_wall( var_0 )
{
    var_0._id_2F16 = 1;
    var_1 = var_0 _id_0502::_id_207D( "repair_trigger" );

    foreach ( var_3 in var_1 )
    {
        var_4 = var_3 _id_0502::_id_207D( "repair_model" );

        foreach ( var_6 in var_4 )
        {
            var_6 notify( "death" );
            var_6 _id_0502::_id_7997();
        }

        var_3 notify( "disable_repair" );

        if ( isdefined( var_3._id_A240 ) )
            var_3._id_A240 thread _id_2F6E();

        var_3 thread _id_2CFA();
    }

    var_9 = var_0 _id_0502::_id_207D( "explosive_trigger" );

    foreach ( var_3 in var_9 )
    {
        var_11 = var_3 _id_0502::_id_207D( "explosive_model" );

        foreach ( var_6 in var_11 )
        {
            var_6 notify( "death" );
            var_6 _id_0502::_id_7997();
        }

        var_3 notify( "disable_explode" );

        if ( isdefined( var_3._id_A240 ) )
            var_3._id_A240 thread _id_2F6E();

        var_3 thread _id_2CFA();
    }

    var_15 = var_0 _id_0502::_id_207D( "mantle_traversal_start" );
    _id_2FC5( var_15 );
    var_16 = var_0 _id_0502::_id_207D( "bomb_traversal_start" );
    _id_2FC5( var_16 );
}

_id_2CFA()
{
    self endon( "death" );
    waittillframeend;
    self delete();
}

_id_79DF( var_0, var_1, var_2, var_3, var_4, var_5 )
{

}

_id_79E0( var_0, var_1, var_2, var_3, var_4, var_5 )
{

}

raidwireanimated( var_0 )
{
    _id_0502::_id_1D39( var_0 );

    if ( !isdefined( level._id_79C2._id_159A ) )
        level._id_79C2._id_159A = [];

    level._id_79C2._id_159A[level._id_79C2._id_159A.size] = var_0;
    self._id_172D = "";
    raidwireanimatedbenefitsteam( game["defenders"] );
    self._id_2599 = 0;

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        switch ( var_1 )
        {
            case "constructed":
                break;
            case "bomb_planted":
                self._id_18C6 = 1;
                break;
            case "bomb_exploded":
            case "destroyed":
                self._id_18C6 = 0;
                break;
            default:
                break;
        }
    }
}

raidwireanimatedbenefitsteam( var_0 )
{
    if ( self._id_172D == var_0 )
        return;

    self._id_172D = var_0;
}

raidwireanimateddeleteonremove( var_0 )
{
    self waittillmatch( "trigger", "remove" );
    var_0 delete();
}

raidwireanimatedwaittillbombplanted( var_0 )
{
    self notify( "raidWireAnimatedWaittillBombPlanted" );
    self endon( "raidWireAnimatedWaittillBombPlanted" );
    var_0 waittill( "used", var_1 );
    self notify( "trigger", "bomb_planted", var_1 );
}

raidwireanimatedtriggeronbeginuse( var_0 )
{
    _id_0502::_id_79E3( var_0 );
    var_0 _meth_8305( 0 );
}

raidwireanimatedtriggeronenduse( var_0, var_1, var_2 )
{
    _id_0502::_id_79E4( var_0, var_1, var_2 );

    if ( isdefined( var_1 ) )
        var_1 _meth_8305( 1 );
}

raidwireanimatedtriggerinit( var_0, var_1 )
{
    var_0._id_A240._id_159A = self;
    var_0._id_A240._id_2F90 = 1;
    var_0._id_A240._id_6ABC = ::raidwireanimatedtriggeronbeginuse;
    var_0._id_A240._id_6AFA = ::raidwireanimatedtriggeronenduse;
    var_0._id_A240._id_A248 = var_1;
    var_0._id_A240._id_A23C = 0;
    var_0._id_A240._id_7894 = 1;
}

raidwireanimatedtrigger( var_0 )
{
    var_0 endon( "death" );
    var_1 = self._id_982D["slow_trigger"][0];
    self._id_9D65 = var_0;
    _id_0502::_id_1D3A( var_0, self._id_2599 );

    for (;;)
    {
        var_1 _id_0502::_id_79C9( 0 );
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_CONSTRUCT", 3, 6 );
        raidwireanimatedtriggerinit( var_0, "war_wrench_assemble_mp" );
        _id_0502::_id_1D3B( self._id_2599 );
        var_0 waittill( "used", var_2 );
        var_0 _meth_80CE( "" );
        self._id_2599 = 1;
        _id_0502::_id_1D3B( self._id_2599 );
        self notify( "trigger", "constructed", var_2 );

        if ( _id_0502::_id_21AC( self, var_2 ) )
            _id_0502::_id_7922( var_2 );

        for (;;)
        {
            var_3 = undefined;
            var_4 = undefined;
            var_1 _id_0502::_id_79C9( 1 );
            _id_0502::_id_79E1( var_0, &"RAIDS_USE_PLACE_EXPLOSIVE", 3, 8 );
            raidwireanimatedtriggerinit( var_0, "war_bangalore_mp" );
            thread raidwireanimatedwaittillbombplanted( var_0 );

            for (;;)
            {
                self waittill( "trigger", var_3, var_4 );

                if ( var_3 == "bomb_planted" || var_3 == "destroyed" )
                    break;
            }

            var_0 _meth_80CE( "" );

            if ( var_3 == "destroyed" )
                break;

            thread raidwireaimatedexplosivetimer( var_0, var_4 );
            var_0 _meth_80CE( "" );

            for (;;)
            {
                self waittill( "trigger", var_3, var_4 );

                if ( var_3 == "bomb_exploded" || var_3 == "destroyed" )
                    break;
            }

            var_0 _meth_80CE( "" );
            self notify( "stop_timer" );

            if ( var_3 == "bomb_exploded" || var_3 == "destroyed" )
                break;
        }
    }
}

raidwireaimatedexplosivetimer( var_0, var_1 )
{
    self endon( "stop_timer" );
    var_2 = 5;

    if ( isdefined( var_1 ) && var_1 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
        var_2 = 2.5;

    var_3 = gettime() + var_2 * 1000;
    var_4 = 0;

    while ( var_3 > gettime() )
    {
        if ( var_4 != 0 )
            _id_04F3::_id_79CB( "dynamite_timer_tick", var_0.origin );
        else
            _id_04F3::_id_79CB( "dynamite_timer_tock", var_0.origin );

        var_4 = ( var_4 + 1 ) % 2;
        var_5 = ( var_3 - gettime() ) / 1000;
        var_6 = 0.05;

        if ( var_5 > 2.0 )
            var_6 = 0.5;
        else if ( var_5 > 1.0 )
            var_6 = 0.25;

        maps\mp\gametypes\_hostmigration::_id_A783( var_6 );

        if ( isdefined( level.hostmigrationtimer ) )
        {
            var_7 = maps\mp\gametypes\_hostmigration::_id_A782();
            var_3 = var_3 + var_7;
        }
    }

    maps\mp\gametypes\_hostmigration::_id_A782();
    thread raidwireanimatedexplosiveexplode( var_0, var_1, 0 );
}

raidwireanimatedexplosiveexplode( var_0, var_1, var_2 )
{
    var_3 = var_0 _id_0502::_id_207F();
    var_4 = var_3._id_982D["explosive_model"][0];
    self._id_2599 = 0;

    if ( !common_scripts\utility::_id_562E( var_2 ) )
        var_0 _meth_81D5( var_4.origin, 256, 150, 20, var_1, "MOD_EXPLOSIVE", "bomb_site_mp" );

    self notify( "stop_timer" );

    if ( isdefined( var_0 ) && isdefined( var_0._id_A240 ) )
        var_0._id_A240 thread _id_2F6E();

    self notify( "trigger", "bomb_exploded", var_1, var_2 );

    if ( _id_0502::_id_21AC( self, var_1 ) )
        _id_0502::_id_7923( var_1 );
}

raidwireanimatedmodel( var_0 )
{
    var_0._id_79AD = self;
    var_0 _id_0502::_id_7997();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "constructed" )
        {
            var_0 _id_0502::_id_79C6();
            continue;
        }

        if ( var_1 == "bomb_exploded" || var_1 == "destroyed" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == "remove" || var_1 == "disable" )
        {
            var_0 delete();
            return;
        }
    }
}

raidwireanimateddamagewatch( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_0._id_93FD = undefined;
    var_0.damage_anim = var_2;
    var_0 maps\mp\gametypes\_damage::_id_8676( var_1, "raid_buildable", ::raidwireanimateddeath, _id_0502::_id_1D38 );
}

raidwireanimatedanimatedmodel( var_0 )
{
    var_0 endon( "death" );
    thread raidwireanimateddeleteonremove( var_0 );
    waittillframeend;
    var_0 _meth_8278( "mp_raids_barbedwire_full_destroy", "barbedwire" );
    _id_0502::_id_7D5C( var_0 );
    raidwireanimateddamagewatch( var_0, 3, "mp_raids_barbedwire_full_destroy" );

    for (;;)
    {
        var_0._id_93FD = 1;
        self._id_9D65 waittill( "beginUse", var_1 );

        if ( !self._id_9D65._id_A240._id_54F5 )
            continue;

        var_2 = _id_0380::_id_2889( "buildable_barbed_wire_start", undefined, self._id_9D65.origin );
        thread barbed_wire_lp_snd_handler( self._id_9D65 );

        if ( isdefined( var_1 ) && var_1 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
            var_0 _meth_8278( "mp_raids_barbedwire_full_repair_fast", "barbedwire" );
        else
            var_0 _meth_8278( "mp_raids_barbedwire_full_repair", "barbedwire" );

        self._id_9D65 waittill( "endUse", var_1, var_3 );

        if ( var_3 )
        {
            _id_0502::_id_7D5C( var_0 );
            var_4 = _id_0380::_id_2889( "buildable_barbed_wire_end", undefined, self._id_9D65.origin );

            for (;;)
            {
                self waittill( "trigger", var_5, var_1 );

                if ( var_5 == "bomb_exploded" || var_5 == "destroyed" )
                    break;
            }
        }

        if ( isdefined( var_3 ) && var_3 == 0 )
            var_6 = _id_0380::_id_2889( "buildable_barbed_wire_cancel", undefined, self._id_9D65.origin );
        else
        {

        }

        var_0 _meth_8278( "mp_raids_barbedwire_full_destroy", "barbedwire" );
    }
}

barbed_wire_lp_snd_handler( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "endUse" );
    wait 0.5;
    var_1 = _id_0380::_id_2889( "buildable_barbed_wire_loop_start", undefined, var_0.origin );
    thread play_barbed_wire_loop( var_0 );
    thread play_barbed_wire_wrench( var_0 );
}

play_barbed_wire_loop( var_0 )
{
    level endon( "game_ended" );
    var_1 = _id_0380::_id_2889( "buildable_barbed_wire_lp", undefined, var_0.origin );
    var_0 waittill( "endUse" );

    if ( isdefined( var_1 ) )
        _id_0380::_id_2893( var_1, 0.5 );
}

play_barbed_wire_wrench( var_0 )
{
    level endon( "game_ended" );
    var_1 = _id_0380::_id_2889( "buildable_barbed_wire_wrench", undefined, var_0.origin );
    var_0 waittill( "endUse" );

    if ( isdefined( var_1 ) )
        _id_0380::_id_2893( var_1, 0.1 );
}

raidwireanimatedghostmodel( var_0 )
{
    var_1 = 1;

    for (;;)
    {
        self waittill( "trigger", var_2, var_3 );

        if ( var_2 == "constructed" )
        {
            var_0 _id_0502::_id_7997();
            var_1 = 0;
            continue;
        }

        if ( var_2 == "bomb_exploded" || var_2 == "destroyed" )
        {
            if ( !common_scripts\utility::_id_562E( self._id_A3F6 ) )
                var_0 _id_0502::_id_79C6();

            var_1 = 1;
            continue;
        }

        if ( var_2 == "remove" || var_2 == "disable" )
        {
            var_0 delete();
            return;
        }
    }
}

raidwireanimatedexplosivemodel( var_0, var_1 )
{
    level._effect["raid_door_explode"] = loadfx( "vfx/map/mp_raid_cobra/raid_wall_breach_mp" );
    var_2 = var_0._id_982E;
    var_0._id_6A55 = var_0 _meth_85A0();
    var_0 _id_0502::_id_7997();
    var_0 thread maps\mp\gametypes\_damage::_id_8676( 10, "normal", ::raidwireaimateddamagedeath, _id_0502::_id_1D37, 0 );
    var_0 _meth_82C3( 0 );
    var_0._id_0C2E = 1;
    self.explosivemodel = var_0;
    var_3 = undefined;

    for (;;)
    {
        self waittill( "trigger", var_4, var_5, var_6 );

        switch ( var_4 )
        {
            case "bomb_exploded":
                if ( !common_scripts\utility::_id_562E( var_6 ) )
                {
                    _id_04F3::_id_79CB( "mp_war_bomb_explo", var_0.origin );
                    playfx( common_scripts\utility::_id_44F5( "raid_door_explode" ), var_0.origin, var_0.angles + ( 0, -90, 0 ) );
                }

                var_0 _id_0502::_id_7997();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "bomb_planted":
                var_7 = 5;

                if ( isdefined( var_5 ) && var_5 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
                    var_7 = 2.5;

                var_3 = _func_071( "war_dynamite_mp", var_0.origin, ( 0, 0, 0 ), var_7 + 1 );
                var_3 linktosynchronizedparent( var_0 );
                var_0 setmodel( "npc_usa_bangalore_base" );
                var_0 _meth_82C3( 1 );
                var_0._id_706B = var_5.team;
                _func_01E( "war_dynamite_mp_" + var_0 getentitynumber(), var_7 + 1, var_0.origin, 300, 300, "allies", "axis" );
                _id_0502::_id_7D5C( var_0 );
                self._id_9D65 thread _id_0502::_id_8A18( var_0 );
                break;
            case "constructed":
                var_0 setmodel( "npc_usa_bangalore_base_sheen" );
                var_0 _id_0502::_id_79C6();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "destroyed":
                var_0 _id_0502::_id_7997();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "disable":
            case "remove":
                var_0 delete();
                return;
            default:
                break;
        }
    }
}

raidwireaimateddamagedeath( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_0502::_id_207F();
    var_6 = var_5._id_982D["trigger"][0];
    var_5 raidwireanimatedexplosiveexplode( var_6, var_0, var_4 );
}

raidwireanimatedcollision( var_0 )
{
    var_0 _meth_82C2();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "constructed" )
        {
            var_0 _id_0502::_id_79C6();
            continue;
        }

        if ( var_1 == "bomb_exploded" || var_1 == "destroyed" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == "remove" )
        {
            var_0 delete();
            return;
        }
    }
}

raidwireanimateddeath( var_0, var_1, var_2, var_3 )
{
    var_4 = self._id_982E;

    if ( !var_4._id_2599 )
        return;

    var_4._id_2599 = 0;
    var_4 notify( "trigger", "destroyed", var_0 );

    if ( isdefined( var_4._id_9D65 ) && isdefined( var_4._id_9D65._id_A240 ) )
        var_4._id_9D65._id_A240 notify( "disabled" );

    if ( _id_0502::_id_21AC( var_4, var_0 ) )
        _id_0502::_id_7923( var_0 );
}

raidbarbedwirewaittillnotconstructed()
{
    if ( !self._id_2599 )
        return;

    for (;;)
    {
        self waittill( "trigger", var_0, var_1 );

        if ( var_0 == "bomb_exploded" || var_0 == "destroyed" )
            break;
    }
}

raidwireaimateddeletewhennotcontructed( var_0 )
{
    var_0 endon( "death" );
    raidbarbedwirewaittillnotconstructed();
    var_0 delete();
}

_id_7A1D( var_0 )
{
    _id_0502::_id_1D39( var_0 );
}

_id_7A1C( var_0 )
{
    _id_0502::_id_79E1( var_0, &"RAIDS_USE_DEPLOY", 1.5, 12 );
    var_1 = var_0._id_A240;
    var_1 _id_04D1::_id_86EC( "none" );
    var_1 _id_04D1::_id_8A60( "any" );
    var_1._id_502A = "raidExpandTrigger";
    var_1._id_A248 = "war_generic_assemble_mp";
    var_1._id_113F = 0;
    var_1._id_7894 = 1;
}

_id_7A1E( var_0 )
{
    _id_0502::_id_79E1( var_0, &"RAIDS_USE_REMOVE", 1.5, 13 );
    var_1 = var_0._id_A240;
    var_1 _id_04D1::_id_86EC( "none" );
    var_1 _id_04D1::_id_8A60( "any" );
    var_1._id_502A = "raidShrinkTrigger";
    var_1._id_A248 = "war_generic_assemble_mp";
    var_1._id_113F = 0;
    var_1._id_7894 = 1;
}

_id_7A1A( var_0 )
{
    waittillframeend;
    var_1 = self._id_982D["expand_trigger"][0];
    var_2 = self._id_982D["shrink_trigger"][0];
    var_3 = self._id_982D["slow_trigger"][0];
    var_4 = self._id_982D["arrow"][0];
    var_5 = self._id_982D["repair_model"][0];
    _id_0502::_id_1D3A( var_1, 0 );
    var_6 = var_0.origin;
    var_7 = var_0.origin + ( 0, 0, -50 );
    var_0.origin = var_7;

    for (;;)
    {
        _id_0502::_id_1D3B( 0 );
        var_2 _meth_80B3();
        var_3 _id_0502::_id_79C9( 0 );
        var_5 _id_0502::_id_79C6();

        for (;;)
        {
            wait 1.5;
            var_1 makeusable();
            var_1 waittill( "beginUse" );
            var_0 _meth_82B1( var_6, 2.0, 0.67, 0.67 );
            var_1 waittill( "endUse", var_8, var_9 );
            var_1 _meth_80B3();
            waitframe();

            if ( var_9 )
                break;
            else
                var_0 _meth_82B1( var_7, 1, 0.3, 0.3 );
        }

        _id_0502::_id_1D3B( 1 );
        var_1 _meth_80B3();
        var_3 _id_0502::_id_79C9( 1 );
        var_5 _id_0502::_id_7997();

        for (;;)
        {
            wait 1.5;
            var_2 makeusable();
            var_2 waittill( "beginUse" );
            var_0 _meth_82B1( var_7, 2.0, 0.67, 0.67 );
            var_2 waittill( "endUse", var_8, var_9 );
            var_2 _meth_80B3();
            waitframe();

            if ( var_9 )
                break;
            else
                var_0 _meth_82B1( var_6, 1, 0.3, 0.3 );
        }
    }
}

_id_7A1F( var_0 )
{
    var_1 = [ "buildable_barbed_wire_oneshot", "buildable_barbed_wire_settle" ];
    var_2 = "buildable_barbed_wire_oneshot";
    var_3 = "buildable_barbed_wire_settle";
    var_0 thread _id_0502::_id_79CA( 1 );
    var_0 thread play_barbed_wire_oneshots( var_2 );
    var_0 thread play_barbed_wire_settles( var_3 );
    var_0 thread play_barbed_wire_exit();
}

play_barbed_wire_oneshots( var_0 )
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "player_in_slowtrigger", var_1 );

        if ( isdefined( var_1 ) && isdefined( var_1._id_53C5 ) )
        {
            while ( isdefined( var_1 ) && var_1._id_53C5 == 1 )
            {
                _id_0380::_id_2889( var_0, undefined, var_1.origin );
                var_2 = _func_0A5( 0.5, 1.2 );
                wait( var_2 );
            }
        }

        waitframe();
    }
}

play_barbed_wire_settles( var_0 )
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "player_in_slowtrigger", var_1 );

        if ( isdefined( var_1 ) && isdefined( var_1._id_53C5 ) )
        {
            while ( isdefined( var_1 ) && var_1._id_53C5 == 1 )
            {
                _id_0380::_id_2889( var_0, undefined, var_1.origin );
                var_2 = _func_0A5( 0.5, 1.2 );
                wait( var_2 );
            }
        }

        waitframe();
    }
}

play_barbed_wire_exit()
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "player_out_of_slowtrigger" );
        var_0 = _id_0380::_id_2889( "buildable_barbed_wire_end", undefined, self.origin );
        waitframe();
    }
}

_id_7A1B( var_0 )
{
    var_0 _id_0502::_id_7997();
    var_0._id_7CD0 = var_0.angles;
    var_0._id_2D6B = ( var_0.angles[0], var_0.angles[1] - 180, var_0.angles[2] );
}

_id_79C8( var_0 )
{
    var_0 endon( "death" );
    var_0 _meth_8070();
    _id_0502::_id_2084( var_0 );
    self._id_9D65 = var_0;

    for (;;)
    {
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_CLOSE", 0.5, 17 );
        var_0 waittill( "used", var_1 );
        self notify( "trigger", "close", var_1 );
        var_0 _meth_80CE( "" );
        wait 0.4;
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_OPEN", 0.5, 20 );
        var_0 waittill( "used", var_1 );
        self notify( "trigger", "open", var_1 );
        var_0 _meth_80CE( "" );
        wait 0.4;
    }
}

raidslidingdoor( var_0 )
{
    if ( !isdefined( level._id_79C2.slidingdoors ) )
        level._id_79C2.slidingdoors = [];

    level._id_79C2.slidingdoors[level._id_79C2.slidingdoors.size] = var_0;
}

_id_79C7( var_0 )
{
    var_1 = var_0._id_982E._id_982D["open_door_traversal_start"];
    var_2 = var_0._id_982E._id_982D["mantle_traversal_start"];
    _id_7A0B( var_0, var_2, var_1 );

    for (;;)
    {
        self waittill( "trigger", var_3, var_4 );

        switch ( var_3 )
        {
            case "open":
                var_0 playsound( "aac_train_open" );
                _id_0502::_id_64D5( var_0, "open_pos", 0.4, 1 );
                wait 0.4;
                _id_7A0B( var_0, var_2, var_1 );
                break;
            case "close":
                var_0 playsound( "aac_train_close" );
                _id_0502::_id_64D5( var_0, "close_pos", 0.4, 1 );
                wait 0.4;
                _id_7A09( var_0, var_2, var_1 );
                break;
            default:
                break;
        }
    }
}
