// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5263()
{
    self.stats["kills"] = 0;
    self.stats["kills_melee"] = 0;
    self.stats["kills_explosives"] = 0;
    self.stats["kills_grenades"] = 0;
    self.stats["kills_juggernaut"] = 0;
    self.stats["kills_vehicle"] = 0;
    self.stats["kills_sentry"] = 0;
    self.stats["headshots"] = 0;
    self.stats["shots_fired"] = 0;
    self.stats["shots_hit"] = 0;
    self.stats["weapon"] = [];
    self.stats["current_checkpoint"] = 0;
    self.stats["checkpoint_start"] = 0;
    self.stats["final_difficulty"] = "";
    self.stats["level_name"] = "";
    self.stats["start_difficulty"] = "";
    self.stats["career_kills_total"] = 0;
    self.stats["career_deaths_total"] = 0;
    self.stats["career_levels_completed"] = [];
    self.stats["career_level_completed_timestamps"] = [];
    self.stats["register_kills_for_vehicle_occupants"] = 0;
    thread _id_8B36();
}

_id_A862()
{
    if ( isdefined( self._id_2EF0 ) && self._id_2EF0 )
        return 1;

    if ( !isdefined( self._id_0065 ) )
        return 0;

    return self._id_0065 == "helmet" || self._id_0065 == "head" || self._id_0065 == "neck";
}

_id_7BA7( var_0, var_1 )
{
    var_2 = self;

    if ( isdefined( self._id_0117 ) )
        var_2 = self._id_0117;

    if ( !isplayer( var_2 ) )
        return;

    if ( var_1 )
    {
        var_2.stats["start_difficulty"] = var_0;
        _func_287( "start_difficulty", var_0 );
    }
    else
    {
        var_2.stats["final_difficulty"] = var_0;
        _func_287( "final_difficulty", var_0 );
    }
}

_id_7BB5( var_0 )
{
    var_1 = self;

    if ( isdefined( self._id_0117 ) )
        var_1 = self._id_0117;

    if ( !isplayer( var_1 ) )
        return;

    var_1.stats["level_name"] = var_0;
    _func_287( "level_name", var_0 );
}

_id_9A79( var_0 )
{
    var_1 = self;

    if ( isdefined( self._id_0117 ) )
        var_1 = self._id_0117;

    if ( !isplayer( var_1 ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    var_1.stats["register_kills_for_vehicle_occupants"] = var_0;
}

_id_8B70()
{
    var_0 = self;

    if ( isdefined( self._id_0117 ) )
        var_0 = self._id_0117;

    if ( !isplayer( var_0 ) )
        return 0;

    if ( isdefined( var_0.stats["register_kills_for_vehicle_occupants"] ) && var_0.stats["register_kills_for_vehicle_occupants"] )
        return 1;

    return 0;
}

_id_7BB3( var_0, var_1, var_2, var_3 )
{
    var_4 = self;
    var_5 = 0;

    if ( isdefined( self._id_0117 ) )
        var_4 = self._id_0117;

    if ( !isplayer( var_4 ) )
    {
        if ( isdefined( level._id_7511 ) && level._id_7511 )
            var_4 = level.players[randomint( level.players.size )];
    }

    if ( !isplayer( var_4 ) )
        return;

    var_4 thread _id_02DC::_id_7BB3( var_0, var_1, var_2, var_3 );

    if ( !isdefined( level._id_730A ) )
        level._id_730A = 0;

    level._id_730A++;
    var_6 = 0;
    var_7 = "none";
    var_8 = ( 0, 0, 0 );
    var_9 = var_1;
    var_10 = var_2;
    var_11 = 0;

    if ( isdefined( var_0 ) )
    {
        var_7 = var_0.classname;
        var_8 = var_0.origin;
        var_12 = vectornormalize( var_4.origin - var_8 );
        var_13 = anglestoforward( var_0.angles );
        var_6 = vectordot( var_12, var_13 );
        var_11 = int( distance( var_4.origin, var_0.origin ) );
    }

    if ( !isdefined( var_1 ) )
        var_9 = "unknown";

    if ( !isdefined( var_2 ) )
        var_10 = "unknown";

    _func_0F6( var_4.origin, "script_player_kill: \tenemy_classname %s, enemy_position %v, \tenemydotproduct %f, cause %s, \tweapon %s, \t\t\tkill_dist %d", var_7, var_8, var_6, var_9, var_10, var_11 );

    if ( isdefined( level._id_8C7E ) && isdefined( var_0._id_3401 ) && var_0._id_3401 )
        return;

    var_4.stats["kills"]++;
    var_4 _id_1FF3( "kills", 1 );

    if ( _id_0321::_id_5612() )
        level notify( "specops_player_kill", var_4, var_0, var_2, var_3 );

    if ( isdefined( var_0 ) )
    {
        if ( var_0 _id_A862() && var_1 != "MOD_MELEE" )
        {
            var_4.stats["headshots"]++;
            var_4 _id_1FF3( "headshots", 1 );
            var_5 = 1;
        }

        if ( isdefined( var_0._id_597D ) )
        {
            var_4.stats["kills_juggernaut"]++;
            var_4 _id_1FF3( "kills_juggernaut", 1 );
        }

        if ( isdefined( var_0._id_57C5 ) )
            var_4.stats["kills_sentry"]++;

        if ( var_0._id_003B == "script_vehicle" )
        {
            var_4.stats["kills_vehicle"]++;

            if ( var_4 _id_8B70() )
            {
                if ( isdefined( var_0._id_7E77 ) )
                {
                    foreach ( var_15 in var_0._id_7E77 )
                    {
                        if ( isdefined( var_15 ) )
                            var_4 _id_7BB3( var_15, var_1, var_2, var_3 );
                    }
                }
            }
        }
    }

    var_17 = 0;

    if ( _id_2052( var_1 ) )
    {
        var_4.stats["kills_explosives"]++;
        var_17 = 1;
    }

    if ( _id_2053( var_1, var_2 ) && ( !isdefined( var_4._id_60BA ) || !isdefined( var_4._id_60BA._id_08BE ) || !var_4._id_60BA._id_08BE ) )
    {
        var_4.stats["kills_grenades"]++;
        var_4 _id_930F( "kills_grenades", 1 );
        var_17 = 1;
    }

    if ( !isdefined( var_2 ) )
        var_2 = var_4 getcurrentweapon();

    if ( issubstr( _func_117( var_1 ), "melee" ) )
    {
        var_4.stats["kills_melee"]++;

        if ( weaponinventorytype( var_2 ) == "primary" )
            return;
    }

    if ( var_4 _id_55C3( var_2 ) )
        var_4 _id_7BBF( var_2 );

    var_4.stats["weapon"][var_2]._id_00E3++;
    var_4.stats["career_kills_total"]++;

    if ( !var_17 )
        _id_02FB::_id_50F1( var_2, var_5 );
}

_id_9311( var_0 )
{
    if ( !isdefined( self._id_9310 ) )
        self._id_9310 = [];

    self._id_9310[self._id_9310.size] = var_0;
}

_id_930F( var_0, var_1 )
{
    if ( isdefined( self._id_9310 ) )
    {
        foreach ( var_3 in self._id_9310 )
            self [[ var_3 ]]( var_0, var_1 );
    }
}

_id_1FF3( var_0, var_1 )
{
    _id_930F( var_0, var_1 );

    if ( !_id_0321::_id_5612() )
        return;
}

_id_7BD1()
{
    if ( !isplayer( self ) )
        return;

    if ( isdefined( self._id_7BE8 ) )
        return;

    self._id_7BE8 = 1;
    self.stats["shots_hit"]++;
    _id_1FF3( "bullets_hit", 1 );
    var_0 = self getcurrentweapon();

    if ( _id_55C3( var_0 ) )
        _id_7BBF( var_0 );

    self.stats["weapon"][var_0]._id_8B37++;
    thread _id_02FB::_id_50EF( var_0 );
    waittillframeend;
    self._id_7BE8 = undefined;
}

_id_8B36()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        var_0 = self getcurrentweapon();

        if ( !isdefined( var_0 ) || !_id_0321::_id_5795( var_0 ) )
            continue;

        self.stats["shots_fired"]++;
        _id_1FF3( "bullets_fired", 1 );

        if ( _id_55C3( var_0 ) )
            _id_7BBF( var_0 );

        self.stats["weapon"][var_0]._id_8B35++;
        thread _id_02FB::_id_8B35( var_0 );
    }
}

_id_55C3( var_0 )
{
    if ( isdefined( self.stats["weapon"][var_0] ) )
        return 0;

    return 1;
}

_id_2052( var_0 )
{
    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "splash":
        case "mod_grenade_splash":
        case "mod_grenade":
        case "mod_explosive":
        case "mod_projectile_splash":
        case "mod_projectile":
            return 1;
        default:
            return 0;
    }

    return 0;
}

_id_2053( var_0, var_1 )
{
    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "emp_grenade":
            if ( isdefined( var_1 ) && var_1 == "emp_grenade_var" )
                return 1;

            break;
        case "mod_projectile_splash":
            if ( isdefined( var_1 ) && var_1 == "iw5_microdronelauncher_sp" )
                return 1;

            break;
        case "mod_grenade_splash":
        case "mod_grenade":
            return 1;
        default:
            return 0;
    }

    return 0;
}

_id_7BBF( var_0 )
{
    self.stats["weapon"][var_0] = spawnstruct();
    self.stats["weapon"][var_0].name = var_0;
    self.stats["weapon"][var_0]._id_8B35 = 0;
    self.stats["weapon"][var_0]._id_8B37 = 0;
    self.stats["weapon"][var_0]._id_00E3 = 0;
    self.stats["weapon"][var_0].deaths = 0;
}

_id_8595()
{
    var_0 = 1;

    foreach ( var_2 in level.players )
    {
        setdvar( "stats_" + var_0 + "_kills_melee", var_2.stats["kills_melee"] );
        setdvar( "stats_" + var_0 + "_kills_juggernaut", var_2.stats["kills_juggernaut"] );
        setdvar( "stats_" + var_0 + "_kills_explosives", var_2.stats["kills_explosives"] );
        setdvar( "stats_" + var_0 + "_kills_vehicle", var_2.stats["kills_vehicle"] );
        setdvar( "stats_" + var_0 + "_kills_sentry", var_2.stats["kills_sentry"] );
        var_3 = var_2 _id_40D2( 5 );

        foreach ( var_5 in var_3 )
        {
            var_5._id_0006 = 0;

            if ( var_5._id_8B35 > 0 )
                var_5._id_0006 = int( var_5._id_8B37 / var_5._id_8B35 * 100 );
        }

        for ( var_7 = 1; var_7 < 6; var_7++ )
        {
            setdvar( "stats_" + var_0 + "_weapon" + var_7 + "_name", " " );
            setdvar( "stats_" + var_0 + "_weapon" + var_7 + "_kills", " " );
            setdvar( "stats_" + var_0 + "_weapon" + var_7 + "_shots", " " );
            setdvar( "stats_" + var_0 + "_weapon" + var_7 + "_accuracy", " " );
        }

        for ( var_7 = 0; var_7 < var_3.size; var_7++ )
        {
            if ( !isdefined( var_3[var_7] ) )
                break;

            setdvar( "stats_" + var_0 + "_weapon" + ( var_7 + 1 ) + "_name", var_3[var_7].name );
            setdvar( "stats_" + var_0 + "_weapon" + ( var_7 + 1 ) + "_kills", var_3[var_7]._id_00E3 );
            setdvar( "stats_" + var_0 + "_weapon" + ( var_7 + 1 ) + "_shots", var_3[var_7]._id_8B35 );
            setdvar( "stats_" + var_0 + "_weapon" + ( var_7 + 1 ) + "_accuracy", var_3[var_7]._id_0006 + "%" );
        }

        var_0++;
    }
}

_id_40D2( var_0 )
{
    var_1 = [];

    for ( var_2 = 0; var_2 < var_0; var_2++ )
        var_1[var_2] = _id_43E0( var_1 );

    return var_1;
}

_id_43E0( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = [];

    var_1 = undefined;

    foreach ( var_3 in self.stats["weapon"] )
    {
        var_4 = 0;

        foreach ( var_6 in var_0 )
        {
            if ( var_3.name == var_6.name )
            {
                var_4 = 1;
                break;
            }
        }

        if ( var_4 )
            continue;

        if ( !isdefined( var_1 ) )
        {
            var_1 = var_3;
            continue;
        }

        if ( var_3._id_00E3 > var_1._id_00E3 )
            var_1 = var_3;
    }

    return var_1;
}

_id_600E()
{

}
