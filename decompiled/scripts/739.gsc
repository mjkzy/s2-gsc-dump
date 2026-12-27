// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level.player thread _id_737E();
    level endon( "new_quote_string" );
    level.player waittill( "death", var_0, var_1, var_2, var_3 );

    if ( level.player _meth_806F() )
    {
        var_4 = _func_082( level.player geteye(), 16.0 );

        if ( isdefined( var_4 ) )
            level.player setorigin( var_4 );

        level.player _meth_8057();
    }

    level.player _id_02FA::_id_4CFE();
    level.player _id_02FA::_id_4CDF();
    _id_0363::_id_8D74( "player_death" );
    _func_032( "ui_player_medkit_delay", 0 );

    if ( isdefined( var_3 ) )
    {
        var_5 = level.player.origin - level.player geteye() + ( 0, 0, 35 );
        var_6 = spawn( "script_model", level.player.origin + ( 0, 0, var_5[2] ) );
        var_6.angles = ( -10, level.player.angles[2], 30 );
        var_6 _meth_8055( var_3 );
        level.player _meth_8077( var_6 );
    }

    _id_02FB::_id_7BA5( var_2, var_1 );
    _id_90C7( var_0, var_1, var_2 );
}

_id_737E()
{
    self endon( "death" );
    self._id_5BA2 = 0;

    for (;;)
    {
        while ( !self _meth_8126() )
            waitframe();

        self._id_5BA2 = gettime();

        while ( self _meth_8126() )
            waitframe();
    }
}

_id_90C7( var_0, var_1, var_2 )
{
    if ( _id_0321::_id_5612() )
        return;

    if ( level._id_6256 )
        return;

    if ( var_1 != "MOD_GRENADE" && var_1 != "MOD_GRENADE_SPLASH" && var_1 != "MOD_SUICIDE" && var_1 != "MOD_EXPLOSIVE" )
        return;

    if ( level._id_3FD4 >= 2 )
    {
        if ( !_id_02D2::_id_5FE3() )
            return;
    }

    switch ( var_1 )
    {
        case "MOD_SUICIDE":
            if ( level.player._id_5BA2 - gettime() > 3500.0 )
                return;

            thread _id_4858( &"SCRIPT_GRENADE_SUICIDE_LINE1", &"SCRIPT_GRENADE_SUICIDE_LINE2" );
            break;
        case "MOD_EXPLOSIVE":
            if ( level.player _id_2DF1( var_0 ) )
                return;

            if ( level.player _id_A2ED( var_0 ) )
                return;

            if ( level.player _id_394A( var_0 ) )
                return;

            break;
        case "MOD_GRENADE":
        case "MOD_GRENADE_SPLASH":
            if ( isdefined( var_2 ) && ( !issubstr( var_2, "grenade" ) || isplayer( var_0 ) && issubstr( var_2, "m1garand_sp_rifle_grenade" ) ) )
                return;

            thread _id_4858( &"SCRIPT_GRENADE_DEATH_LINE1", &"SCRIPT_GRENADE_DEATH_LINE2" );
            thread _id_4859( var_2 );
            break;
        default:
            break;
    }
}

_id_A2ED( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( var_0._id_003B != "script_vehicle" )
        return 0;

    level notify( "new_quote_string" );
    _id_8455( &"SCRIPT_EXPLODING_VEHICLE_DEATH" );
    thread _id_8457( "hud_burningcaricon", 96, 96 );
    return 1;
}

_id_2DF1( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !isdefined( var_0._id_0075 ) )
        return 0;

    level notify( "new_quote_string" );

    if ( issubstr( var_0._id_0075, "vehicle" ) )
    {
        _id_8455( &"SCRIPT_EXPLODING_VEHICLE_DEATH" );
        thread _id_8457( "hud_burningcaricon", 96, 96 );
    }
    else
    {
        _id_8455( &"SCRIPT_EXPLODING_DESTRUCTIBLE_DEATH" );
        thread _id_8457( "hud_destructibledeathicon", 96, 96 );
    }

    return 1;
}

_id_394A( var_0 )
{
    if ( isdefined( level._id_5B99 ) )
    {
        if ( gettime() != level._id_5B99["time"] )
            return 0;

        var_1 = distance( self.origin, level._id_5B99["origin"] );

        if ( var_1 > level._id_5B99["radius"] )
            return 0;

        level notify( "new_quote_string" );
        _id_8455( &"SCRIPT_EXPLODING_BARREL_DEATH" );
        thread _id_8457( "hud_burningbarrelicon", 64, 64 );
        return 1;
    }

    return 0;
}

_id_8455( var_0 )
{
    setdvar( "4668", var_0 );
}

_id_2A81( var_0 )
{
    if ( var_0 == getdvar( "ui_deadquote_v1" ) )
        return 1;

    if ( var_0 == getdvar( "ui_deadquote_v2" ) )
        return 1;

    if ( var_0 == getdvar( "ui_deadquote_v3" ) )
        return 1;

    return 0;
}

_id_5ED3( var_0 )
{
    var_1 = tablelookup( "sp/deathQuoteTable.csv", 0, var_0, 1 );

    if ( _func_117( var_1[0] ) != _func_117( "@" ) )
        var_1 = "@" + var_1;

    return var_1;
}

_id_4858( var_0, var_1 )
{
    level.player._id_39E7 = 1;
    _id_8455( "" );
    wait 1.5;
    var_2 = newhudelem();
    var_2._id_35B2 = "font";
    var_2._id_009A = "default";
    var_2._id_017A = 1;
    var_2.fontscale = 1.5;
    var_2.x = 0;
    var_2.y = -30;
    var_2.alignx = "center";
    var_2.aligny = "middle";
    var_2._id_00C6 = "center";
    var_2._id_01CA = "middle";
    var_2 settext( var_0 );
    var_2.foreground = 1;
    var_2.alpha = 0;
    var_2 fadeovertime( 1 );
    var_2.alpha = 1;

    if ( isdefined( var_1 ) )
    {
        var_2 = newhudelem();
        var_2._id_35B2 = "font";
        var_2._id_009A = "default";
        var_2._id_017A = 1;
        var_2.fontscale = 1.5;
        var_2.x = 0;
        var_2.y = -25 + level._id_3DD8 * var_2.fontscale;
        var_2.alignx = "center";
        var_2.aligny = "middle";
        var_2._id_00C6 = "center";
        var_2._id_01CA = "middle";
        var_2 settext( var_1 );
        var_2.foreground = 1;
        var_2.alpha = 0;
        var_2 fadeovertime( 1 );
        var_2.alpha = 1;
    }
}

_id_4859( var_0 )
{
    wait 1.5;
    var_1 = newhudelem();
    var_1.x = 0;
    var_1.y = 68;

    if ( var_0 == "grenade_frag_usa" )
        var_1 setshader( "hud_grenadeicon", 35, 35 );
    else if ( var_0 == "grenade_frag_ger" )
        var_1 setshader( "frag_grenade_ger_hud", 35, 35 );
    else
        var_1 setshader( "frag_grenade_ger_hud", 35, 35 );

    var_1.alignx = "center";
    var_1.aligny = "middle";
    var_1._id_00C6 = "center";
    var_1._id_01CA = "middle";
    var_1.foreground = 1;
    var_1.alpha = 0;
    var_1 fadeovertime( 1 );
    var_1.alpha = 1;
    var_1 = newhudelem();
    var_1.x = 0;
    var_1.y = 40;
    var_1 setshader( "hud_grenadepointer", 35, 15 );
    var_1.alignx = "center";
    var_1.aligny = "middle";
    var_1._id_00C6 = "center";
    var_1._id_01CA = "middle";
    var_1.foreground = 1;
    var_1.alpha = 0;
    var_1 fadeovertime( 1 );
    var_1.alpha = 1;
}

_id_8457( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 1.5;

    wait( var_3 );
    var_4 = newhudelem();
    var_4.x = 0;
    var_4.y = 40;
    var_4 setshader( var_0, var_1, var_2 );
    var_4.alignx = "center";
    var_4.aligny = "middle";
    var_4._id_00C6 = "center";
    var_4._id_01CA = "middle";
    var_4.foreground = 1;
    var_4.alpha = 0;
    var_4 fadeovertime( 1 );
    var_4.alpha = 1;
}
