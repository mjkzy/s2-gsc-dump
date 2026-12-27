// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_806B( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    level.player endon( "death" );

    if ( level.player.health == 0 )
        return;

    var_2 = level.player _id_0321::_id_4352();

    if ( !isdefined( var_2 ) || var_2 == "none" )
    {

    }

    game["weaponstates"][var_0]["current"] = var_2;
    var_3 = level.player _meth_8318();
    var_4 = level.player _meth_834A();
    var_5 = level.player getoffhandsecondaryclass();
    game["weaponstates"][var_0]["offhand"] = var_3;
    game["weaponstates"][var_0]["list"] = [];
    var_6 = common_scripts\utility::_id_0F73( level.player getweaponlistprimaries(), level.player _meth_82D1() );
    var_7 = 0;

    foreach ( var_9 in var_6 )
    {
        if ( level.player _id_0321::_id_5639( var_9 ) )
            continue;

        game["weaponstates"][var_0]["list"][var_7]["name"] = var_6[var_7];
        var_10 = level.player _meth_831C( var_6[var_7] );
        game["weaponstates"][var_0]["list"][var_7]["hybrid_sight_enabled"] = var_10;

        if ( var_6[var_7] == var_4 )
            game["weaponstates"][var_0]["list"][var_7]["isLethal"] = 1;
        else
            game["weaponstates"][var_0]["list"][var_7]["isLethal"] = 0;

        if ( var_6[var_7] == var_5 )
            game["weaponstates"][var_0]["list"][var_7]["isTactical"] = 1;
        else
            game["weaponstates"][var_0]["list"][var_7]["isTactical"] = 0;

        if ( var_1 )
        {
            game["weaponstates"][var_0]["list"][var_7]["clip"] = level.player getweaponammoclip( var_6[var_7] );
            game["weaponstates"][var_0]["list"][var_7]["stock"] = level.player getweaponammostock( var_6[var_7] );
        }

        var_7++;
    }

    game["weaponstates"][var_0]["playerHealth"] = level.player _meth_8076();
    game["weaponstates"][var_0]["playerMedkits"] = level.player _meth_8662();
}

_id_7DF4( var_0, var_1, var_2 )
{
    var_3 = common_scripts\utility::_id_98E7( isdefined( var_2 ) && var_2, ::_meth_831B, ::switchtoweapon );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( game["weaponstates"] ) )
        return 0;

    if ( !isdefined( game["weaponstates"][var_0] ) )
        return 0;

    level.player _meth_8315();
    var_4 = [];

    for ( var_5 = 0; var_5 < game["weaponstates"][var_0]["list"].size; var_5++ )
    {
        var_6 = game["weaponstates"][var_0]["list"][var_5]["name"];

        if ( var_6 == "c4" )
            continue;

        if ( var_6 == "claymore" )
            continue;

        if ( game["weaponstates"][var_0]["list"][var_5]["isLethal"] == 1 )
            level.player _meth_8349( var_6 );

        if ( game["weaponstates"][var_0]["list"][var_5]["isTactical"] == 1 )
            level.player setoffhandsecondaryclass( var_6 );

        level.player giveweapon( var_6 );
        level.player givemaxammo( var_6 );
        var_7 = game["weaponstates"][var_0]["list"][var_5]["hybrid_sight_enabled"];
        level.player _meth_8443( var_6, var_7 );

        if ( var_1 )
        {
            var_8 = var_4.size;
            var_4[var_8]["name"] = var_6;
            var_4[var_8]["clip"] = game["weaponstates"][var_0]["list"][var_5]["clip"];
            var_4[var_8]["stock"] = game["weaponstates"][var_0]["list"][var_5]["stock"];
        }
    }

    foreach ( var_10 in var_4 )
    {
        level.player setweaponammoclip( var_10["name"], var_10["clip"] );
        level.player setweaponammostock( var_10["name"], var_10["stock"] );
    }

    level.player _meth_831D( game["weaponstates"][var_0]["offhand"] );
    level.player call [[ var_3 ]]( game["weaponstates"][var_0]["current"] );
    var_12 = game["weaponstates"][var_0]["playerHealth"];
    var_13 = game["weaponstates"][var_0]["playerMedkits"];
    _id_02E5::init( var_13 );
    level.player _meth_8058( var_12 );
    return 1;
}

_id_865E()
{
    self setactionslot( 1, "" );
    self setactionslot( 2, "" );
    self setactionslot( 3, "altMode" );
    self setactionslot( 4, "" );
}

_id_523E()
{
    _id_865E();
    self _meth_8315();
}

_id_41FD()
{
    if ( isdefined( level._id_5DEE ) )
        return level._id_5DEE;

    return level._id_015D;
}

_id_1EF4( var_0 )
{
    level._id_066F = var_0;
}

_id_6F75( var_0, var_1 )
{
    var_2 = _id_41FD();

    if ( var_0 != var_2 )
        return;

    if ( !isdefined( game["previous_map"] ) )
        return;

    level._id_0670 = 1;
    _id_7DF4( var_1, 1 );
    level._id_4B33 = 1;
}

_id_5DEE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( isdefined( var_0 ) )
    {
        var_8 = _id_41FD();

        if ( var_0 != var_8 || isdefined( level._id_0670 ) )
            return;
    }

    if ( isdefined( var_1 ) )
    {
        level._id_2BC1 = var_1;
        level.player giveweapon( var_1 );
    }

    if ( isdefined( var_2 ) )
        level.player giveweapon( var_2 );

    if ( isdefined( var_3 ) )
        level.player giveweapon( var_3 );

    if ( isdefined( var_4 ) )
    {
        level.player _meth_8349( var_4 );
        level.player giveweapon( var_4 );
    }

    if ( isdefined( var_5 ) )
    {
        level.player setoffhandsecondaryclass( var_5 );
        level.player giveweapon( var_5 );
    }

    _id_02E5::init( var_7 );
    level.player switchtoweapon( var_1 );

    if ( isdefined( var_6 ) )
        level.player _meth_8348( var_6 );

    level._id_1EF4 = level._id_066F;
    level._id_066F = undefined;
    level._id_4B33 = 1;
}

_id_5DF0()
{
    level._id_5DF3 = 1;
    level notify( "loadout complete" );
}

_id_2BAC()
{
    if ( level._id_4B33 )
        return;

    _id_5DEE( undefined, "m1garand_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms", 2 );
    level._id_5FEA = 1;
}
