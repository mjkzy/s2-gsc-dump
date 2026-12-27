// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    maps\mp\gametypes\_raid_tesla_gun_moon::_id_6402();
}

gettesladevguipath( var_0 )
{
    var_1 = "Game Raids/Weapons/Special Items/Tesla Gun";

    if ( isdefined( var_0 ) )
        var_1 = var_1 + ( "/" + var_0 );

    return var_1;
}

_id_408C()
{
    return [ "teslagun_war_moon_mp" ];
}

devguigiveweapon( var_0 )
{
    foreach ( var_2 in level.players )
    {
        var_2 giveweapon( var_0 );
        var_2 switchtoweapon( var_0 );
    }
}

devguitakeweapon( var_0 )
{
    foreach ( var_2 in level.players )
        var_2 takeweapon( var_0 );
}

_id_98FA( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5._id_8FAD = var_1;
    var_5._id_9014 = var_2;
    var_5._id_606B = var_3;
    var_5._id_A0A7 = var_4;
    var_5._id_953E = var_0;
    level thread maps\mp\_utility::_id_6F74( ::_id_98F9, var_5 );
}

_id_98F9( var_0 )
{
    var_1 = self;

    for (;;)
    {
        var_1 waittill( "weapon_fired", var_2 );

        if ( !_id_5565( var_2, var_0._id_953E ) )
            continue;

        var_3 = [[ var_0._id_8FAD ]]();
        var_4 = [[ var_0._id_9014 ]]();
        var_5 = [[ var_0._id_606B ]]();
        var_6 = var_1 _meth_8566();
        var_7 = anglestoforward( var_6 );
        var_8 = anglestoup( var_6 );
        var_9 = var_1 geteye() + var_7 * var_3 + var_8 * var_4;
        var_10 = bullettrace( var_9, var_9 + var_5 * var_7, 0, undefined, 0, 0, 0, 0, 0, 0, 0 );
        var_11 = spawn( "script_model", var_9 );
        var_11.angles = var_1.angles;
        var_11 setmodel( "tag_origin" );
        var_11._id_2DA7 = var_10["position"];
        var_11._id_2F0C = vectornormalize( var_11._id_2DA7 - var_11.origin );
        var_11._id_9B7F = var_10["fraction"];
        var_11.player = var_1;
        var_11._id_953E = var_0._id_953E;
        var_11 thread _id_98FC();
        var_11 thread [[ var_0._id_A0A7 ]]();
    }
}

_id_98E9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    radiusdamage( var_0, var_1, 100, 200, var_2, "MOD_ENERGY", var_4 );
    _func_176( var_0, var_1, 0, 1.7 );
}

_id_98FC()
{
    var_0 = self;
    var_0 endon( "death" );
    var_1 = 30.0;
    var_2 = [];
    var_3 = 0;

    for (;;)
    {
        waitframe();

        foreach ( var_5 in get_all_enemies( var_0.player ) )
        {
            if ( !isalive( var_5 ) )
                continue;

            var_6 = 30;

            if ( isdefined( var_5._id_8303 ) )
                var_6 = var_5._id_8303;

            if ( _func_0E1( var_5.origin, var_0.origin ) > var_6 + var_1 )
                continue;

            var_7 = 70;

            if ( isdefined( var_5._id_8302 ) )
                var_7 = var_5._id_8302;

            if ( var_0.origin[2] < var_5.origin[2] - var_1 || var_0.origin[2] > var_5.origin[2] + var_7 + var_1 )
                continue;

            var_8 = var_5 getentitynumber();

            if ( isdefined( var_2[var_8] ) )
                continue;

            var_2[var_8] = 1;

            if ( issubstr( var_0._id_953E, "moon" ) )
                var_0 maps\mp\gametypes\_raid_tesla_gun_moon::_id_63FC( var_5 );
            else
            {

            }

            var_3++;

            if ( var_3 == 4 )
            {
                var_3 = 0;
                waitframe();
            }
        }
    }
}

_id_5565( var_0, var_1 )
{
    return isdefined( var_0 ) && isdefined( var_1 ) && var_0 == var_1;
}

get_all_enemies( var_0 )
{
    var_1 = [];

    foreach ( var_3 in level.players )
    {
        if ( var_0 != var_3 && isdefined( var_3.team ) && var_0.team != var_3.team )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}
