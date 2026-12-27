// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    var_0 = getdvarint( "ds_bot_test" );

    if ( var_0 != 0 )
    {
        thread _id_09F4();
        setdvar( "scr_testclients", var_0 );
        setdvar( "scr_testclients_type", "0" );
        setdvar( "scr_devchangetimelimit", "-1" );
    }
}

_id_09F4()
{
    wait 5;

    for (;;)
    {
        if ( getdvarint( "scr_testclients" ) > 0 )
            break;

        wait 1;
    }

    var_0 = getdvarint( "scr_testclients" );
    setdvar( "scr_testclients", 0 );
    var_1 = _id_9918();

    if ( var_0 )
        setdvar( "bot_DisableAutoConnect", "1" );

    if ( var_1 )
        level thread [[ level._id_19D5["bots_spawn"] ]]( var_0, "autoassign" );
    else
        level _id_9007( var_0 );

    if ( maps\mp\_utility::matchmakinggame() )
        setmatchdata( "match_common", "has_bots", 1 );

    thread _id_8744();
    thread _id_871C();
    thread _id_09F4();
}

_id_8744()
{
    var_0 = getdvarint( "ds_time_limit" );

    if ( var_0 > 0 )
    {
        var_1 = getdvarfloat( "ds_time_limit" ) / 60;
        level.starttime = gettime();
        var_2 = "scr_" + level.gametype + "_timelimit";
        level.watchdvars[var_2].value = var_1;
        setdvar( var_2, var_1 );
    }
}

_id_871C()
{
    var_0 = getdvarint( "ds_score_limit" );

    if ( var_0 > 0 )
    {
        var_1 = "scr_" + level.gametype + "_scorelimit";
        level.watchdvars[var_1].value = var_0;
        setdvar( var_1, var_0 );
    }
}

_id_9007( var_0 )
{
    var_1 = [];

    while ( var_1.size < var_0 )
    {
        waitframe();

        if ( _func_367() )
            var_2 = _func_166( 1, level._id_746E );
        else
            var_2 = _func_166( 1 );

        if ( !isdefined( var_2 ) )
        {
            wait 1;
            continue;
        }
        else
        {
            var_3 = spawnstruct();
            var_3._id_9843 = var_2;
            var_3._id_7ABD = 0;
            var_3._id_0843 = 0;
            var_1[var_1.size] = var_3;
            var_3._id_9843 thread _id_535E( "autoassign", var_3 );
        }
    }

    var_4 = 0;

    while ( var_4 < var_1.size )
    {
        var_4 = 0;

        foreach ( var_3 in var_1 )
        {
            if ( var_3._id_7ABD || var_3._id_0843 )
                var_4++;
        }

        waitframe();
    }
}

_id_535E( var_0, var_1 )
{
    while ( !self _meth_8421() )
    {
        waitframe();

        if ( !isdefined( self ) )
        {
            if ( isdefined( var_1 ) )
                var_1._id_0843 = 1;

            return;
        }
    }

    self _meth_8422();
    maps\mp\gametypes\_playerlogic::_id_90A5();

    while ( !isdefined( self.pers["team"] ) )
    {
        waitframe();

        if ( !isdefined( self ) )
        {
            if ( isdefined( var_1 ) )
                var_1._id_0843 = 1;

            return;
        }
    }

    self [[ level._id_1385 ]]();

    if ( maps\mp\_utility::_id_0C1E() )
    {
        var_2 = "class" + randomint( 5 );
        self notify( "luinotifyserver", "class_select", var_2 );
    }

    common_scripts\utility::waittill_notify_or_timeout( "spawned_player", 0.5 );
    wait 0.1;

    if ( isdefined( var_1 ) )
        var_1._id_7ABD = 1;
}

_id_9918()
{
    var_0 = getdvarint( "scr_testclients_type" ) == 0;

    if ( var_0 )
    {
        if ( !isdefined( level._id_19D5 ) || !isdefined( level._id_19D5["bots_spawn"] ) )
            var_0 = 0;
    }

    return var_0;
}
