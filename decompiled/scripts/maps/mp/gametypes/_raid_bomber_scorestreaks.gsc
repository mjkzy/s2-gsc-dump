// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init_bomber_killstreaks()
{
    level._id_5A61["raid_flak"] = ::tryuseraidflak;
    level._id_5A61["raid_fighters"] = ::tryuseraidfighters;
    level._id_5A7D["killstreak_flak_gun_raids"] = "raid_flak";
    level._id_5A7D["agent_raid_fighters_mp"] = "raid_fighters";
    level thread _id_0528::_id_52F3();
}

tryuseraidflak( var_0 )
{
    if ( level.flak_in_progress )
    {
        self iprintlnbold( &"KILLSTREAKS_RAIDS_TOO_MUCH_FLAK" );
        return 0;
    }

    level.flak_in_progress = 1;
    level.flak_scorestreak_id++;
    level._id_9854[maps\mp\_utility::getotherteam( self.team )] = 1;
    level thread _id_0528::_id_A0E0();
    thread raid_atmosphereflak();
    thread raid_flakrundamage();
    thread raid_flak_timer();
    return 1;
}

raid_flak_timer()
{
    wait 15;
    level notify( "flakGunsDisabled" );
    destroy_remaining_agents();
    level.flak_in_progress = 0;
    level._id_9854[maps\mp\_utility::getotherteam( self.team )] = 0;
    level thread _id_0528::_id_A0E0();
    clear_flak_death_flags();
}

fighter_scorestreak_watcher( var_0 )
{
    level endon( "game_ended" );

    if ( isplayer( var_0 ) && !isbot( var_0 ) )
        var_0 _meth_82E1( "activate_fighter_scorestreak", "+actionslot 4" );

    for (;;)
    {
        var_0 waittill( "activate_fighter_scorestreak" );

        if ( isdefined( var_0._id_5A69 ) )
            var_0 _id_051E::_id_5A7A();

        waitframe();
    }
}

raid_flakgettimescale( var_0 )
{
    return 1.0 + ( 6 - var_0 ) / 6;
}

raid_flakisvalidtarget( var_0 )
{
    var_1 = common_scripts\utility::_id_562E( var_0.occupied_player.hasdiedtoflak );
    var_2 = gettime() - var_0.occupied_player._id_5BE2 >= 3500;
    return !var_1 && var_2;
}

raid_atmosphereflak()
{
    level endon( "flakGunsDisabled" );
    level._id_3CE1 = 0;

    for (;;)
    {
        if ( level._id_3CE1 < 30 )
        {
            var_0 = getflaktargets();

            if ( var_0.size == 0 )
                var_1 = ( _func_0A5( -18000, 18000 ) + level._id_5FEB[0], _func_0A5( -18000, 18000 ) + level._id_5FEB[1], _func_0A5( -8000, 8000 ) + level._id_5FEB[2] );
            else
            {
                var_2 = common_scripts\utility::random( var_0 );
                var_1 = ( _func_0A5( -500, 500 ) + var_2.origin[0], _func_0A5( -500, 500 ) + var_2.origin[1], _func_0A5( -500, 500 ) + var_2.origin[2] );
            }

            level._id_3CE1++;
            thread raid_flakexplosioneffects( var_1 );
            var_3 = raid_flakgettimescale( var_0.size );
            wait( _func_0A5( 0.1 * var_3, 0.3 * var_3 ) );
        }
        else
            waitframe();
    }
}

raid_flakexplosioneffects( var_0 )
{
    var_1 = common_scripts\utility::_id_8FFC();
    var_1.origin = var_0;
    var_1 _meth_805B();
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "flak_gun_explosion" ), var_1, "tag_origin" );
    _id_0378::_id_8D74( "ks_flak_cannon_explo", var_0 );
    wait 4.5;
    var_1 delete();
    level._id_3CE1--;
}

raid_flakrundamage()
{
    level endon( "flakGunsDisabled" );
    level endon( "game_ended" );

    for (;;)
    {
        var_0 = getflaktargets();
        var_1 = common_scripts\utility::random( var_0 );

        if ( isdefined( var_1 ) && raid_flakisvalidtarget( var_1 ) )
        {
            var_2 = ( _func_0A5( -100, 100 ) + var_1.origin[0], _func_0A5( -100, 100 ) + var_1.origin[1], _func_0A5( -100, 100 ) + var_1.origin[2] );
            thread raid_flakexplosioneffects( var_2 );

            if ( _func_1EF( var_1.occupied_player ) )
                var_1 _meth_8059( _func_0A5( 450, 500 ) * 10, var_2, self, undefined, "MOD_UNKNOWN", "killstreak_flak_gun_raids" );
            else
                var_1 _meth_8059( _func_0A5( 100, 150 ) * 10, var_2, self, undefined, "MOD_UNKNOWN", "killstreak_flak_gun_raids" );

            if ( 1 )
            {
                var_1.occupied_player _meth_809F( "artillery_rumble" );
                _func_17F( 0.7, 0.5, var_1.origin, 800, var_1.occupied_player );
            }
        }

        var_3 = raid_flakgettimescale( var_0.size );
        wait( _func_0A5( 0.5 * var_3, 1.5 * var_3 ) );
    }
}

destroy_remaining_agents()
{
    var_0 = getflaktargets();

    foreach ( var_2 in var_0 )
    {
        if ( _func_1EF( var_2.occupied_player ) )
            var_2 _meth_8059( _func_0A5( 450, 500 ) * 10, var_2.origin, self, undefined, "MOD_UNKNOWN", "killstreak_flak_gun_raids" );
    }
}

tryuseraidfighters( var_0 )
{
    if ( !isdefined( level.bomberescortfighteragents ) )
        level.bomberescortfighteragents = [];

    if ( !canspawnmorefighters() )
        return 0;

    level.fighters_in_progress = 1;
    [[ level.bot_spawnagents_func ]]();
    return 1;
}

canspawnmorefighters()
{
    var_0 = 0;

    foreach ( var_2 in level.bomberescortfighteragents )
    {
        if ( var_2._id_565F && !var_2._id_4B60 )
            var_0++;
    }

    if ( var_0 >= 5 )
    {
        self iprintlnbold( &"KILLSTREAKS_RAIDS_TOO_MANY_FIGHTERS" );
        return 0;
    }

    return 1;
}

getflaktargets()
{
    var_0 = [];

    foreach ( var_2 in level.pp_array )
    {
        if ( isdefined( var_2.team ) && var_2.team == game["attackers"] )
            var_0 = common_scripts\utility::_id_0F6F( var_0, var_2 );
    }

    return var_0;
}

clear_flak_death_flags()
{
    var_0 = getflaktargets();

    foreach ( var_2 in var_0 )
        var_2.occupied_player.hasdiedtoflak = undefined;
}
