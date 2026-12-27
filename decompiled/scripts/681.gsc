// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_2B4C()
{
    var_0 = _func_0B7();
    var_1 = 0;
    var_2 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( !( var_0[var_3].spawnflags & 2 ) && ( isdefined( var_0[var_3].target ) && _func_0B6( var_0[var_3].target, "targetname" ).size > 0 || isdefined( var_0[var_3].targetname ) && _func_0B6( var_0[var_3].targetname, "target" ).size > 0 ) )
        {
            var_2[var_1] = var_0[var_3];
            var_1++;
        }
    }

    var_4 = 0;

    for (;;)
    {
        if ( getdvar( "chain" ) == "1" )
        {
            for ( var_3 = 0; var_3 < var_2.size; var_3++ )
            {
                if ( distance( level.player _meth_808F(), var_2[var_3].origin ) < 1500 )
                {

                }
            }

            var_5 = _func_0CB( "allies" );

            for ( var_3 = 0; var_3 < var_5.size; var_3++ )
            {
                var_6 = var_5[var_3] animscripts\shg_asm\soldier\common\shared::_id_40F2();

                if ( isdefined( var_6 ) )
                {

                }
            }
        }

        waitframe();
    }
}

_id_2ADE( var_0 )
{
    var_1 = _func_0CB();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( var_1[var_2] getentitynumber() != var_0 )
            continue;

        var_1[var_2] thread _id_2ADF();
        break;
    }
}

_id_2B42( var_0 )
{
    var_1 = _func_0CB();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( var_1[var_2] getentitynumber() != var_0 )
            continue;

        var_1[var_2] notify( "stop_drawing_enemy_pos" );
        break;
    }
}

_id_2ADF()
{

}

_id_2AE0()
{

}

_id_33D4( var_0 )
{

}

_id_33E0( var_0, var_1, var_2 )
{
    var_3 = self gettagorigin( var_0 );
    var_4 = self _meth_8181( var_0 );
    _id_33D2( var_3, var_4, var_1, var_2 );
}

_id_33DC( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;

    for (;;)
    {
        if ( isdefined( self ) )
        {
            var_1 = self.origin;
            var_2 = self.angles;
        }

        _id_33D2( var_1, var_2, var_0 );
        waitframe();
    }
}

_id_33D3( var_0, var_1 )
{
    for (;;)
    {
        _id_33D2( var_0, var_1 );
        waitframe();
    }
}

_id_33DD()
{
    while ( isdefined( self ) )
    {
        _id_33D2( self.origin, self.angles );
        waitframe();
    }
}

_id_33D2( var_0, var_1, var_2, var_3 )
{
    var_4 = 10;
    var_5 = anglestoforward( var_1 );
    var_6 = var_5 * var_4;
    var_7 = var_5 * ( var_4 * 0.8 );
    var_8 = anglestoright( var_1 );
    var_9 = var_8 * ( var_4 * -0.2 );
    var_10 = var_8 * ( var_4 * 0.2 );
    var_11 = anglestoup( var_1 );
    var_8 = var_8 * var_4;
    var_11 = var_11 * var_4;
    var_12 = ( 0.9, 0.2, 0.2 );
    var_13 = ( 0.2, 0.9, 0.2 );
    var_14 = ( 0.2, 0.2, 0.9 );

    if ( isdefined( var_2 ) )
    {
        var_12 = var_2;
        var_13 = var_2;
        var_14 = var_2;
    }

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    {

    }
}

_id_33D5( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 100;

    if ( !isdefined( var_1 ) )
        var_1 = ( 0, 1, 0 );

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        var_2 = anglestoforward( self.angles );
        waitframe();
    }
}

_id_33DE()
{
    for (;;)
    {
        _id_33D2( level.player.origin, level.player getplayerangles(), ( 1, 1, 1 ) );
        waitframe();
    }
}

_id_33E1( var_0, var_1 )
{
    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        _id_33E0( var_0, var_1 );
        waitframe();
    }
}

_id_33E2( var_0, var_1 )
{
    for (;;)
    {
        if ( !isdefined( self.origin ) )
            break;

        _id_33E0( var_0, var_1, 1000 );
        waitframe();
    }
}

_id_339A( var_0, var_1 )
{
    self endon( "death" );

    for (;;)
    {
        if ( !isdefined( self ) )
            break;

        if ( !isdefined( self.origin ) )
            break;

        _id_33E0( var_0, var_1 );
        waitframe();
    }
}

_id_A4B3( var_0, var_1 )
{
    if ( var_0 == "ai" )
    {
        var_2 = _func_0CB();

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
            var_2[var_3] _id_33E0( var_1 );
    }
}

_id_2ACC()
{
    level.player._id_00CE = 1;
    var_0 = _func_0B7();
    var_1 = [];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( var_0[var_2].type == "Cover Left" )
            var_1[var_1.size] = var_0[var_2];

        if ( var_0[var_2].type == "Cover Right" )
            var_1[var_1.size] = var_0[var_2];
    }

    var_3 = _func_0CB();

    for ( var_2 = 0; var_2 < var_3.size; var_2++ )
        var_3[var_2] delete();

    level._id_2B60 = _func_0CD();
    level._id_08DA = [];
    level._id_2569 = [];

    for ( var_2 = 0; var_2 < level._id_2B60.size; var_2++ )
        level._id_2B60[var_2].targetname = "blah";

    var_4 = 0;

    for ( var_2 = 0; var_2 < 30; var_2++ )
    {
        if ( var_2 >= var_1.size )
            break;

        var_1[var_2] thread _id_2708();
        var_4++;
    }

    if ( var_1.size <= 30 )
        return;

    for (;;)
    {
        level waittill( "debug_next_corner" );

        if ( var_4 >= var_1.size )
            var_4 = 0;

        var_1[var_4] thread _id_2708();
        var_4++;
    }
}

_id_2708()
{
    _id_2707();
}

_id_2707()
{
    var_0 = undefined;
    var_1 = undefined;

    for (;;)
    {
        for ( var_2 = 0; var_2 < level._id_2B60.size; var_2++ )
        {
            waitframe();
            var_1 = level._id_2B60[var_2];
            var_3 = 0;

            for ( var_4 = 0; var_4 < level._id_08DA.size; var_4++ )
            {
                if ( distance( level._id_08DA[var_4].origin, self.origin ) > 250 )
                    continue;

                var_3 = 1;
                break;
            }

            if ( var_3 )
                continue;

            var_5 = 0;

            for ( var_4 = 0; var_4 < level._id_2569.size; var_4++ )
            {
                if ( level._id_2569[var_4] != self )
                    continue;

                var_5 = 1;
                break;
            }

            if ( var_5 )
                continue;

            level._id_08DA[level._id_08DA.size] = self;
            var_1.origin = self.origin;
            var_1.angles = self.angles;
            var_1._id_005C = 1;
            var_0 = var_1 _meth_808E();

            if ( _id_0321::_id_8FA3( var_0 ) )
            {
                _id_7CCB( self );
                continue;
            }

            break;
        }

        if ( isalive( var_0 ) )
            break;
    }

    wait 1;

    if ( isalive( var_0 ) )
    {
        var_0._id_00CE = 1;
        var_0.team = "neutral";
        var_0 _meth_81A2( var_0.origin );
        thread _id_2812( self.origin );
        var_0 thread _id_0321::_id_2B5A();
        thread _id_2813( var_0 );
        var_0 waittill( "death" );
    }

    _id_7CCB( self );
    level._id_2569[level._id_2569.size] = self;
}

_id_7CCB( var_0 )
{
    var_1 = [];

    for ( var_2 = 0; var_2 < level._id_08DA.size; var_2++ )
    {
        if ( level._id_08DA[var_2] == var_0 )
            continue;

        var_1[var_1.size] = level._id_08DA[var_2];
    }

    level._id_08DA = var_1;
}

_id_2812( var_0 )
{
    for (;;)
        waitframe();
}

_id_2813( var_0 )
{
    var_1 = undefined;

    while ( isalive( var_0 ) )
    {
        var_1 = var_0.origin;
        waitframe();
    }

    for (;;)
        waitframe();
}

_id_2B58()
{
    self notify( "stopdebugmisstime" );
    self endon( "stopdebugmisstime" );
    self endon( "death" );

    for (;;)
    {
        if ( self._id_0794._id_6259 <= 0 )
        {

        }
        else
        {

        }

        waitframe();
    }
}

_id_2B59()
{
    self notify( "stopdebugmisstime" );
}

_id_8674( var_0, var_1 )
{

}

_id_2B55( var_0 )
{

}

_id_5FEF( var_0, var_1, var_2, var_3, var_4 )
{
    return var_3 + ( var_0 - var_1 ) * ( var_4 - var_3 ) / ( var_2 - var_1 );
}

_id_64B4()
{

}

_id_64B1()
{

}

_id_9153()
{

}

_id_4152()
{
    var_0 = anglestoforward( self.angles );
    var_1 = _id_02FA::_id_4150();

    if ( !isdefined( var_1 ) || !isdefined( var_0 ) )
        return "none";

    if ( length( var_1 ) == 0 )
        var_1 = self._id_01C9;

    var_2 = vectordot( vectornormalize( var_0 ), vectornormalize( var_1 ) );
    var_2 = clamp( var_2, -1, 1 );
    var_3 = _func_0AA( var_2 );

    if ( var_3 > 135 )
        return "back";
    else if ( var_3 < 45 )
        return "forward";
    else if ( var_3 > 45 && var_3 < 135 )
        return "left";
    else
        return "right";
}

_id_5262()
{
    var_0 = [];
    var_0[0] = "Invalid";
    var_0[1] = "Exposed";
    var_0[2] = "Turret";
    var_0[3] = "Grenade_Response";
    var_0[4] = "Badplace";
    var_0[5] = "Cover_Arrival";
    var_0[6] = "Death";
    var_0[7] = "Pain";
    var_0[8] = "Flashed";
    var_0[9] = "Scripted_Anim";
    var_0[10] = "Custom_Anim";
    var_0[11] = "Negotiation";
    return var_0;
}

_id_9326( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 99;

    switch ( var_0 )
    {
        case "death":
            return 0;
        case "scripted":
            return 1;
        case "traverse":
            return 2;
        case "combat":
            return 3;
        case "patrol":
            return 4;
        case "stealth":
            return 5;
        case "cover_arrival":
            return 6;
        case "cover":
            return 7;
        case "flashed":
            return 8;
        case "reaction":
            return 9;
        case "pain":
            return 10;
        case "init":
            return 11;
        case "move":
            return 12;
        case "stop":
            return 13;
        case "grenade_cower":
            return 14;
        case "grenade_return_throw":
            return 15;
        case "<custom>":
        case "cover_stand":
        case "cover_crouch":
        case "cover_swim_up":
        case "cover_swim_right":
        case "cover_swim_left":
        case "cover_right":
        case "cover_prone":
        case "cover_multi":
        case "cover_left":
            return 16;
        case "turret":
            return 17;
        default:
            return 99;
    }
}

_id_829F( var_0, var_1 )
{
    return _id_9326( var_0 ) < _id_9326( var_1 );
}

_id_82BA( var_0 )
{
    var_1 = [];

    if ( !_func_0C1( var_0 ) )
    {
        var_1 = common_scripts\utility::_id_0F6F( var_1, "Undefined" );
        return var_1;
    }

    if ( !isdefined( var_0._id_015D ) )
    {
        var_1 = common_scripts\utility::_id_0F6F( var_1, "Undefined" );
        return var_1;
    }

    if ( isdefined( self._id_8266 ) && self._id_8266 != 0 )
        var_1 = common_scripts\utility::_id_0F6F( var_1, "patrol" );

    if ( isdefined( self._id_580C ) && self._id_580C )
        var_1 = common_scripts\utility::_id_0F6F( var_1, "traverse" );

    if ( isdefined( self._id_05E6 ) && self._id_05E6 != "default_stealth_state" )
        var_1 = common_scripts\utility::_id_0F6F( var_1, "stealth" );

    switch ( var_0._id_015D )
    {
        case "<custom>":
        case "reaction":
        case "scripted":
        case "turret":
        case "init":
        case "move":
        case "combat":
        case "pain":
        case "grenade_return_throw":
        case "stop":
        case "grenade_cower":
        case "flashed":
        case "cover_arrival":
        case "death":
            var_1 = common_scripts\utility::_id_0F6F( var_1, var_0._id_015D );
            break;
        case "cover_stand":
        case "cover_crouch":
        case "cover_swim_up":
        case "cover_swim_right":
        case "cover_swim_left":
        case "cover_right":
        case "cover_prone":
        case "cover_multi":
        case "cover_left":
            var_1 = common_scripts\utility::_id_0F6F( var_1, "cover" );
            break;
        default:
            if ( common_scripts\utility::_id_9462( var_0._id_015D, "mantle" ) != -1 )
            {
                var_1 = common_scripts\utility::_id_0F6F( var_1, "mantle" );
                break;
            }

            var_1 = common_scripts\utility::_id_0F6F( var_1, var_0._id_015D );
            break;
    }

    if ( var_1.size > 1 )
        var_1 = common_scripts\utility::_id_0FA5( var_1, ::_id_829F );

    return var_1;
}

_id_9C67( var_0 )
{
    var_1 = " -> ";
    var_2 = common_scripts\utility::_id_9462( var_0, var_1 );
    var_3 = getsubstr( var_0, 0, var_2 );
    var_4 = getsubstr( var_0, var_2 + var_1.size, var_0.size );
    var_5 = var_4 + var_1 + var_3;

    if ( isdefined( common_scripts\utility::_id_0F7E( level._id_9C80, var_5 ) ) )
    {
        var_6 = [];
        var_6["reversed"] = var_5;
        var_6["new"] = var_3 + " -- " + var_4;
        return var_6;
    }

    return undefined;
}

_id_6C74( var_0 )
{

}

_id_931F()
{

}

_id_2B51()
{

}

_id_2E70()
{
    self endon( "death" );
    var_0 = 0.15;
    self._id_0DBA = 1;

    for (;;)
    {
        if ( getdvarint( "scr_ammoRegen" ) == 0 )
        {
            self._id_0DBA = 0;
            break;
        }

        var_1 = self getcurrentweapon();

        if ( var_1 != "none" )
        {
            var_2 = self getweaponammostock( var_1 );
            self setweaponammostock( var_1, var_2 + 1 );
        }

        var_3 = self _meth_834A();

        if ( var_3 != "none" )
        {
            var_4 = self getweaponammoclip( var_3 );
            self setweaponammoclip( var_3, var_4 + 1 );
        }

        var_5 = self getoffhandsecondaryclass();

        if ( var_5 != "none" )
        {
            var_4 = self getweaponammoclip( var_5 );
            self setweaponammoclip( var_5, var_4 + 1 );
        }

        wait( var_0 );
    }
}

_id_7CB1()
{

}

_id_27B6()
{

}

_id_27B5()
{

}

_id_2B02()
{

}

_id_2B03()
{

}

_id_7C90()
{

}

_id_279E()
{

}

_id_7126()
{

}

_id_2AE9()
{

}

_id_2ADA()
{

}

_id_2AEA()
{

}

_id_8BF3()
{
    var_0 = undefined;
    var_1 = undefined;
    var_0 = ( 15.1859, -12.2822, 4.071 );
    var_1 = ( 947.2, -10918, 64.9514 );

    for (;;)
    {
        waitframe();
        var_2 = var_0;
        var_3 = var_1;

        if ( !isdefined( var_0 ) )
            var_2 = level._id_9B89;

        if ( !isdefined( var_1 ) )
            var_3 = level.player geteye();

        var_4 = bullettrace( var_2, var_3, 0, undefined );
    }
}

_id_2AC3()
{
    var_0 = newhudelem();
    var_0.alignx = "left";
    var_0.aligny = "middle";
    var_0.x = 10;
    var_0.y = 100;
    var_0.label = &"DEBUG_DRONES";
    var_0.alpha = 0;
    var_1 = newhudelem();
    var_1.alignx = "left";
    var_1.aligny = "middle";
    var_1.x = 10;
    var_1.y = 115;
    var_1.label = &"DEBUG_ALLIES";
    var_1.alpha = 0;
    var_2 = newhudelem();
    var_2.alignx = "left";
    var_2.aligny = "middle";
    var_2.x = 10;
    var_2.y = 130;
    var_2.label = &"DEBUG_AXIS";
    var_2.alpha = 0;
    var_3 = newhudelem();
    var_3.alignx = "left";
    var_3.aligny = "middle";
    var_3.x = 10;
    var_3.y = 145;
    var_3.label = &"DEBUG_VEHICLES";
    var_3.alpha = 0;
    var_4 = newhudelem();
    var_4.alignx = "left";
    var_4.aligny = "middle";
    var_4.x = 10;
    var_4.y = 160;
    var_4.label = &"DEBUG_TOTAL";
    var_4.alpha = 0;
    var_5 = "off";

    for (;;)
    {
        var_6 = getdvar( "debug_character_count" );

        if ( var_6 == "off" )
        {
            if ( var_6 != var_5 )
            {
                var_0.alpha = 0;
                var_1.alpha = 0;
                var_2.alpha = 0;
                var_3.alpha = 0;
                var_4.alpha = 0;
                var_5 = var_6;
            }

            wait 0.25;
            continue;
        }
        else if ( var_6 != var_5 )
        {
            var_0.alpha = 1;
            var_1.alpha = 1;
            var_2.alpha = 1;
            var_3.alpha = 1;
            var_4.alpha = 1;
            var_5 = var_6;
        }

        var_7 = getentarray( "drone", "targetname" ).size;
        var_0 setvalue( var_7 );
        var_8 = _func_0CB( "allies" ).size;
        var_1 setvalue( var_8 );
        var_9 = _func_0CB( "bad_guys" ).size;
        var_2 setvalue( var_9 );
        var_3 setvalue( getentarray( "script_vehicle", "classname" ).size );
        var_4 setvalue( var_7 + var_8 + var_9 );
        wait 0.25;
    }
}

_id_6851()
{
    if ( !self._id_0068 )
        self _meth_805A( ( 0, 0, -500 ), level.player, level.player );
}

_id_2AF9()
{

}

_id_1E99()
{
    waitframe();
    var_0 = getentarray( "camera", "targetname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = _func_18E( var_0[var_1].target, "targetname" );
        var_0[var_1]._id_6C47 = var_2.origin;
        var_0[var_1].angles = vectortoangles( var_2.origin - var_0[var_1].origin );
    }

    for (;;)
    {
        var_3 = _func_0CB( "axis" );

        if ( !var_3.size )
        {
            _id_3E8A();
            wait 0.5;
            continue;
        }

        var_4 = [];

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        {
            for ( var_5 = 0; var_5 < var_3.size; var_5++ )
            {
                if ( distance( var_0[var_1].origin, var_3[var_5].origin ) > 256 )
                    continue;

                var_4[var_4.size] = var_0[var_1];
                break;
            }
        }

        if ( !var_4.size )
        {
            _id_3E8A();
            wait 0.5;
            continue;
        }

        var_6 = [];

        for ( var_1 = 0; var_1 < var_4.size; var_1++ )
        {
            var_7 = var_4[var_1];
            var_8 = var_7._id_6C47;
            var_9 = var_7.origin;
            var_10 = vectortoangles( ( var_9[0], var_9[1], var_9[2] ) - ( var_8[0], var_8[1], var_8[2] ) );
            var_11 = ( 0, var_10[1], 0 );
            var_12 = anglestoforward( var_11 );
            var_10 = vectornormalize( var_9 - level.player.origin );
            var_13 = vectordot( var_12, var_10 );

            if ( var_13 < 0.85 )
                continue;

            var_6[var_6.size] = var_7;
        }

        if ( !var_6.size )
        {
            _id_3E8A();
            wait 0.5;
            continue;
        }

        var_14 = distance( level.player.origin, var_6[0].origin );
        var_15 = var_6[0];

        for ( var_1 = 1; var_1 < var_6.size; var_1++ )
        {
            var_16 = distance( level.player.origin, var_6[var_1].origin );

            if ( var_16 > var_14 )
                continue;

            var_15 = var_6[var_1];
            var_14 = var_16;
        }

        _id_8705( var_15 );
        wait 3;
    }
}

_id_3E8A()
{
    setdvar( "3833", "0" );
}

_id_8705( var_0 )
{
    setdvar( "3833", "2" );
}

_id_0DDD()
{
    for (;;)
    {
        if ( getdvar( "angles", "0" ) == "1" )
            setdvar( "angles", "0" );

        wait 1;
    }
}

_id_2AB5()
{
    waittillframeend;

    for ( var_0 = 0; var_0 < 50; var_0++ )
    {
        if ( !isdefined( level._id_2AB4[var_0] ) )
            continue;

        var_1 = level._id_2AB4[var_0];

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        {
            var_3 = var_1[var_2];

            if ( isdefined( var_3._id_9E04 ) )
                continue;
        }
    }
}

_id_5BDD()
{

}

_id_A927()
{
    for (;;)
    {
        _id_A138();
        wait 0.25;
    }
}

_id_A138()
{
    var_0 = getdvarfloat( "scr_requiredMapAspectRatio", 1 );

    if ( !isdefined( level._id_620B ) )
    {
        setdvar( "scr_minimap_corner_targetname", "minimap_corner" );
        level._id_620B = "minimap_corner";
    }

    if ( !isdefined( level._id_620C ) )
    {
        setdvar( "scr_minimap_height", "0" );
        level._id_620C = 0;
    }

    var_1 = getdvarfloat( "scr_minimap_height" );
    var_2 = getdvar( "scr_minimap_corner_targetname" );

    if ( var_1 != level._id_620C || var_2 != level._id_620B )
    {
        if ( isdefined( level._id_6212 ) )
        {
            level._id_6213 _meth_8057();
            level._id_6212 delete();
            level notify( "end_draw_map_bounds" );
        }

        if ( var_1 > 0 )
        {
            level._id_620C = var_1;
            level._id_620B = var_2;
            var_3 = level.player;
            var_4 = getentarray( var_2, "targetname" );

            if ( var_4.size == 2 )
            {
                var_5 = var_4[0].origin + var_4[1].origin;
                var_5 = ( var_5[0] * 0.5, var_5[1] * 0.5, var_5[2] * 0.5 );
                var_6 = ( var_4[0].origin[0], var_4[0].origin[1], var_5[2] );
                var_7 = ( var_4[0].origin[0], var_4[0].origin[1], var_5[2] );

                if ( var_4[1].origin[0] > var_4[0].origin[0] )
                    var_6 = ( var_4[1].origin[0], var_6[1], var_6[2] );
                else
                    var_7 = ( var_4[1].origin[0], var_7[1], var_7[2] );

                if ( var_4[1].origin[1] > var_4[0].origin[1] )
                    var_6 = ( var_6[0], var_4[1].origin[1], var_6[2] );
                else
                    var_7 = ( var_7[0], var_4[1].origin[1], var_7[2] );

                var_8 = var_6 - var_5;
                var_5 = ( var_5[0], var_5[1], var_5[2] + var_1 );
                var_9 = spawn( "script_origin", var_3.origin );
                var_10 = ( _func_0A7( _func_085() ), _func_0A6( _func_085() ), 0 );
                var_11 = ( var_10[1], 0 - var_10[0], 0 );
                var_12 = vectordot( var_10, var_8 );

                if ( var_12 < 0 )
                    var_12 = 0 - var_12;

                var_13 = vectordot( var_11, var_8 );

                if ( var_13 < 0 )
                    var_13 = 0 - var_13;

                if ( var_0 > 0 )
                {
                    var_14 = var_13 / var_12;

                    if ( var_14 < var_0 )
                    {
                        var_15 = var_0 / var_14;
                        var_13 = var_13 * var_15;
                        var_16 = _id_A2B5( var_11, vectordot( var_11, var_6 - var_5 ) * ( var_15 - 1 ) );
                        var_7 = var_7 - var_16;
                        var_6 = var_6 + var_16;
                    }
                    else
                    {
                        var_15 = var_14 / var_0;
                        var_12 = var_12 * var_15;
                        var_16 = _id_A2B5( var_10, vectordot( var_10, var_6 - var_5 ) * ( var_15 - 1 ) );
                        var_7 = var_7 - var_16;
                        var_6 = var_6 + var_16;
                    }
                }

                if ( level._id_258F )
                {
                    var_17 = 1.7777778;
                    var_18 = 2 * _func_0AB( var_13 * 0.8 / var_1 );
                    var_19 = 2 * _func_0AB( var_12 * var_17 * 0.8 / var_1 );
                }
                else
                {
                    var_17 = 1.3333334;
                    var_18 = 2 * _func_0AB( var_13 * 1.05 / var_1 );
                    var_19 = 2 * _func_0AB( var_12 * var_17 * 1.05 / var_1 );
                }

                if ( var_18 > var_19 )
                    var_20 = var_18;
                else
                    var_20 = var_19;

                var_21 = var_1 - 1000;

                if ( var_21 < 16 )
                    var_21 = 16;

                if ( var_21 > 10000 )
                    var_21 = 10000;

                var_3 _meth_807A( var_9 );
                var_9.origin = var_5 + ( 0, 0, -62 );
                var_9.angles = ( 90, _func_085(), 0 );
                var_3 giveweapon( "defaultweapon" );
                _func_0C8( "cg_fov", var_20 );
                level._id_6213 = var_3;
                level._id_6212 = var_9;
                thread _id_33DA( var_5, var_7, var_6 );
            }
            else
            {

            }
        }
    }
}

_id_444E()
{
    var_0 = [];
    var_0 = getentarray( "minimap_line", "script_noteworthy" );
    var_1 = [];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        var_1[var_2] = var_0[var_2] _id_444D();

    return var_1;
}

_id_444D()
{
    var_0 = [];
    var_1 = self;

    while ( isdefined( var_1 ) )
    {
        var_0[var_0.size] = var_1;

        if ( !isdefined( var_1 ) || !isdefined( var_1.target ) )
            break;

        var_1 = _func_18E( var_1.target, "targetname" );

        if ( isdefined( var_1 ) && var_1 == var_0[0] )
        {
            var_0[var_0.size] = var_1;
            break;
        }
    }

    var_2 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
        var_2[var_3] = var_0[var_3].origin;

    return var_2;
}

_id_A2B5( var_0, var_1 )
{
    return ( var_0[0] * var_1, var_0[1] * var_1, var_0[2] * var_1 );
}

_id_33DA( var_0, var_1, var_2 )
{
    level notify( "end_draw_map_bounds" );
    level endon( "end_draw_map_bounds" );
    var_3 = var_0[2] - var_2[2];
    var_4 = length( var_1 - var_2 );
    var_5 = var_1 - var_0;
    var_5 = vectornormalize( ( var_5[0], var_5[1], 0 ) );
    var_1 = var_1 + _id_A2B5( var_5, var_4 * 1 / 800 * 0 );
    var_6 = var_2 - var_0;
    var_6 = vectornormalize( ( var_6[0], var_6[1], 0 ) );
    var_2 = var_2 + _id_A2B5( var_6, var_4 * 1 / 800 * 0 );
    var_7 = ( _func_0A7( _func_085() ), _func_0A6( _func_085() ), 0 );
    var_8 = var_2 - var_1;
    var_9 = _id_A2B5( var_7, vectordot( var_8, var_7 ) );
    var_10 = _id_A2B5( var_7, _func_0AE( vectordot( var_8, var_7 ) ) );
    var_11 = var_1;
    var_12 = var_1 + var_9;
    var_13 = var_2;
    var_14 = var_2 - var_9;
    var_15 = _id_A2B5( var_1 + var_2, 0.5 ) + _id_A2B5( var_10, 0.51 );
    var_16 = var_4 * 0.003;
    var_17 = _id_444E();

    for (;;)
    {
        common_scripts\utility::_id_0F8A( var_17, common_scripts\utility::_id_74F1 );
        waitframe();
    }
}

_id_574E( var_0 )
{
    var_1 = vectornormalize( var_0 - self _meth_8091() );
    var_2 = vectornormalize( var_0 - ( 0, 0, 24 ) - self _meth_8091() );
    var_3 = vectordot( var_1, var_2 );
    var_4 = anglestoforward( self getplayerangles() );
    var_5 = vectordot( var_4, var_1 );

    if ( var_5 > var_3 )
        return 1;
    else
        return 0;
}

_id_2ACB()
{
    waitframe();
    var_0 = _func_0CB();
    var_1 = [];
    var_1["axis"] = [];
    var_1["allies"] = [];
    var_1["neutral"] = [];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = var_0[var_2];

        if ( !isdefined( var_3._id_292B ) )
            continue;

        var_1[var_3.team][var_3._id_292B] = 1;
        var_4 = ( 1, 1, 1 );

        if ( isdefined( var_3._id_81AD ) )
            var_4 = level._id_24E5[var_3._id_81AD];

        var_5 = var_3._id_292B;

        if ( isdefined( var_3._id_1729 ) && var_3._id_1729 == 1 )
            var_5 = var_5 + " (c)";

        var_3 _id_9E13();
    }

    _id_33AE( var_1, "allies" );
    _id_33AE( var_1, "axis" );
}

_id_33AE( var_0, var_1 )
{
    var_2 = getarraykeys( var_0[var_1] );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = ( 1, 1, 1 );
        var_4 = level._id_24E5[getsubstr( var_2[var_3], 0, 1 )];

        if ( isdefined( level._id_2507[var_1][var_2[var_3]] ) )
        {
            var_5 = level._id_2507[var_1][var_2[var_3]];

            for ( var_6 = 0; var_6 < var_5.size; var_6++ )
            {
                var_7 = "";

                if ( isdefined( var_5[var_6].classname ) && var_5[var_6].classname == "info_volume" )
                    var_7 = "V-" + var_2[var_3];
                else
                    var_7 = "N-" + var_2[var_3];

                if ( isdefined( var_5[var_6]._id_24F1 ) && var_5[var_6]._id_24F1 == level.player )
                    var_7 = var_7 + " (p)";
            }
        }
    }
}

_id_437F()
{
    if ( self.team == "allies" )
    {
        if ( isdefined( self._id_010D ) && isdefined( self._id_010D._id_813B ) )
            return self._id_010D._id_813B;

        var_0 = self _meth_81A6();

        if ( isdefined( var_0 ) && isdefined( var_0._id_813B ) )
            return var_0._id_813B;
    }

    if ( self.team == "axis" )
    {
        if ( isdefined( self._id_010D ) && isdefined( self._id_010D._id_813C ) )
            return self._id_010D._id_813C;

        var_0 = self _meth_81A6();

        if ( isdefined( var_0 ) && isdefined( var_0._id_813C ) )
            return var_0._id_813C;
    }
}

_id_9E13()
{
    var_0 = undefined;
    var_1 = undefined;

    if ( isdefined( self._id_24E9 ) )
        var_0 = self._id_24E9.origin;
    else if ( isdefined( self _meth_81A6() ) )
    {
        var_2 = self _meth_81A6();
        var_1 = var_2.origin;
    }
    else
        return;

    if ( isdefined( self._id_010D ) )
        var_1 = self._id_010D.origin;

    if ( !isdefined( self._id_81AD ) )
        return;

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_1 ) && var_1 != var_0 )
        {

        }
    }
}

_id_3DAA()
{
    if ( getdvar( "depth_close" ) == "" )
        setdvar( "depth_close", "0" );

    if ( getdvar( "depth_far" ) == "" )
        setdvar( "depth_far", "1500" );

    var_0 = getdvarint( "depth_close" );
    var_1 = getdvarint( "depth_far" );
}

_id_2B62()
{
    level._id_5B5A = gettime();
    thread _id_2B63();
}

_id_2B63()
{

}

_id_3017( var_0, var_1 )
{
    if ( self.team == var_0.team )
        return;

    var_2 = 0;
    var_2 = var_2 + self._id_01AA;
    var_3 = 0;
    var_3 = var_3 + var_0._id_01AA;
    var_4 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_4 = self _meth_8174();

        if ( isdefined( var_4 ) )
        {
            var_3 = var_3 + _func_0FC( var_1, var_4 );
            var_2 = var_2 + _func_0FC( var_4, var_1 );
        }
    }

    if ( var_0._id_00CE || var_3 < -900000 )
        var_3 = "Ignore";

    if ( self._id_00CE || var_2 < -900000 )
        var_2 = "Ignore";

    var_5 = 20;
    var_6 = ( 1, 0.5, 0.2 );
    var_7 = ( 0.2, 0.5, 1 );
    var_8 = !isplayer( self ) && self._id_0118;

    for ( var_9 = 0; var_9 <= var_5; var_9++ )
    {
        if ( isdefined( var_1 ) )
        {

        }

        if ( isdefined( var_4 ) )
        {

        }

        if ( var_8 )
        {

        }

        waitframe();
    }
}

_id_2B4E()
{
    level._id_2AC7 = [];
    level._id_2AC8 = [];

    for (;;)
    {
        level waittill( "updated_color_friendlies" );
        _id_33AC();
    }
}

_id_33AC()
{
    level endon( "updated_color_friendlies" );
    var_0 = getarraykeys( level._id_2AC7 );
    var_1 = [];
    var_2 = [];
    var_2[var_2.size] = "r";
    var_2[var_2.size] = "o";
    var_2[var_2.size] = "y";
    var_2[var_2.size] = "g";
    var_2[var_2.size] = "c";
    var_2[var_2.size] = "b";
    var_2[var_2.size] = "p";
    var_3 = _id_0321::_id_4314();

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
        var_1[var_2[var_4]] = 0;

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = level._id_2AC7[var_0[var_4]];
        var_1[var_5]++;
    }

    for ( var_4 = 0; var_4 < level._id_2AC8.size; var_4++ )
        level._id_2AC8[var_4] destroy();

    level._id_2AC8 = [];
    var_6 = 15;
    var_7 = 365;
    var_8 = 25;
    var_9 = 25;

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
    {
        if ( var_1[var_2[var_4]] <= 0 )
            continue;

        for ( var_10 = 0; var_10 < var_1[var_2[var_4]]; var_10++ )
        {
            var_11 = newhudelem();
            var_11.x = var_6 + 25 * var_10;
            var_11.y = var_7;
            var_11 setshader( "white", 16, 16 );
            var_11.alignx = "left";
            var_11.aligny = "bottom";
            var_11.alpha = 1;
            var_11.color = var_3[var_2[var_4]];
            level._id_2AC8[level._id_2AC8.size] = var_11;
        }

        var_7 = var_7 + var_9;
    }
}

_id_742F()
{
    for (;;)
    {
        if ( isdefined( level.player._id_010D ) )
        {

        }

        waitframe();
    }
}

_id_33E3()
{
    if ( isalive( self._id_24F1 ) )
    {

    }
}

_id_2B52()
{
    for (;;)
    {
        var_0 = _func_0CB();
        common_scripts\utility::_id_0FB2( var_0, ::_id_A4AA );
        waitframe();
    }
}

_id_A4AA()
{
    if ( !isdefined( self._id_00AD ) )
    {

    }
}

_id_24FA()
{
    wait 0.5;
    var_0 = [];
    var_0[var_0.size] = "r";
    var_0[var_0.size] = "g";
    var_0[var_0.size] = "b";
    var_0[var_0.size] = "y";
    var_0[var_0.size] = "o";
    var_0[var_0.size] = "p";
    var_0[var_0.size] = "c";

    for (;;)
    {
        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        {
            var_2 = level._id_292C["allies"][var_0[var_1]];

            if ( isdefined( var_2 ) )
                _id_33AD( var_2 );
        }

        waitframe();
    }
}

_id_33AD( var_0 )
{
    var_1 = level._id_0FC2["allies"][var_0];
    common_scripts\utility::_id_0FB2( var_1, ::_id_33E3 );
}

_id_0931( var_0, var_1, var_2 )
{
    var_3 = newhudelem();
    var_3.alignx = "left";
    var_3.aligny = "middle";
    var_3.x = var_0;
    var_3.y = var_1;
    var_3.alpha = 1;
    var_3.fontscale = 1;
    var_3.label = var_2;
    level._id_0EDF[level._id_0EDF.size] = var_3;
    return var_3;
}

_id_407E( var_0 )
{
    if ( !isdefined( level._id_0EDD[var_0._id_0EC4] ) )
        return;

    if ( !isdefined( level._id_0EDD[var_0._id_0EC4][var_0._id_0EB3] ) )
        return;

    if ( !isdefined( level._id_0EDD[var_0._id_0EC4][var_0._id_0EB3][var_0._id_6765] ) )
        return;

    return level._id_0EDD[var_0._id_0EC4][var_0._id_0EB3][var_0._id_6765]["soundalias"];
}

_id_5582( var_0, var_1, var_2 )
{
    return isdefined( level._id_0EDD[var_0][var_1][var_2]["created_by_animSound"] );
}

_id_2FF1()
{
    if ( distance( level.player.origin, self.origin ) > 1500 )
        return;

    level._id_0EE6[level._id_0EE6.size] = self;
}

_id_2ABE( var_0 )
{

}

_id_2ABF()
{

}

_id_95AD( var_0, var_1 )
{
    if ( !isdefined( level._id_0EE3 ) )
        return;

    if ( !isdefined( level._id_0EE3._id_0EE5[var_1] ) )
        return;

    var_2 = level._id_0EE3._id_0EE5[var_1];
    var_3 = _id_407E( var_2 );

    if ( !isdefined( var_3 ) || _id_5582( var_2._id_0EC4, var_2._id_0EB3, var_2._id_6765 ) )
    {
        level._id_0EDD[var_2._id_0EC4][var_2._id_0EB3][var_2._id_6765]["soundalias"] = var_0;
        level._id_0EDD[var_2._id_0EC4][var_2._id_0EB3][var_2._id_6765]["created_by_animSound"] = 1;
    }
}

_id_9AAC( var_0 )
{
    var_1 = "\"";

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( var_0[var_2] == "\"" )
        {
            var_1 = var_1 + "\\";
            var_1 = var_1 + "\"";
            continue;
        }

        var_1 = var_1 + var_0[var_2];
    }

    var_1 = var_1 + "\"";
    return var_1;
}

_id_5D95( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2 ) )
        var_2 = ( 1, 1, 1 );

    if ( isdefined( var_5 ) )
    {
        var_5 = var_5 * 20;

        for ( var_6 = 0; var_6 < var_5; var_6++ )
            waitframe();
    }
    else
    {
        for (;;)
            waitframe();
    }
}

_id_7719( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "stop_print3ddraw" );

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    for (;;)
        waitframe();
}

_id_2564()
{
    if ( getdvar( "credits_active" ) == "1" )
    {
        wait 7;
        setdvar( "credits_active", "0" );
        _id_02B3::_id_2840();
        return;
    }

    wait 7;
    _id_0321::_id_66C7();
}

_id_3B7A( var_0 )
{

}

_id_2126( var_0 )
{
    if ( !isdefined( level._id_20F6 ) )
        level._id_20F6 = -1;

    if ( level._id_20F6 == var_0 )
        return;

    _id_3B7A( var_0 );

    if ( !isdefined( level._id_20F7 ) )
        return;

    level._id_20F6 = var_0;

    if ( !isdefined( level._id_20F5 ) )
        level._id_20F5 = level._id_20F7 common_scripts\utility::_id_8FFC();

    thread _id_2127( level._id_20F7 );
}

_id_2127( var_0 )
{
    level notify( "new_chasecam" );
    level endon( "new_chasecam" );
    var_0 endon( "death" );
    level.player _meth_8057();
    level.player _meth_807B( level._id_20F5, "tag_origin", 2, 0.5, 0.5 );
    wait 2;
    level.player _meth_8078( level._id_20F5, "tag_origin", 1, 180, 180, 180, 180 );

    for (;;)
    {
        wait 0.2;

        if ( !isdefined( level._id_20F7 ) )
            return;

        var_1 = level._id_20F7.origin;
        var_2 = level._id_20F7.angles;
        var_3 = anglestoforward( var_2 );
        var_3 = var_3 * 200;
        var_1 = var_1 + var_3;
        var_2 = level.player getplayerangles();
        var_3 = anglestoforward( var_2 );
        var_3 = var_3 * -200;
        level._id_20F5 _meth_82B1( var_1 + var_3, 0.2 );
    }
}

_id_A4AE()
{
    foreach ( var_1 in level.createfxent )
    {
        if ( isdefined( var_1.looper ) )
        {

        }
    }
}

_id_0939( var_0, var_1 )
{

}

_id_7713( var_0 )
{
    if ( !isdefined( level._id_A5CD ) )
        level._id_A5CD = 9500;

    level._id_A5CD++;
    var_1 = "bridge_helpers";
    _id_0939( "origin", self.origin[0] + " " + self.origin[1] + " " + self.origin[2] );
    _id_0939( "angles", self.angles[0] + " " + self.angles[1] + " " + self.angles[2] );
    _id_0939( "targetname", "helper_model" );
    _id_0939( "model", self.model );
    _id_0939( "classname", "script_model" );
    _id_0939( "spawnflags", "4" );
    _id_0939( "_color", "0.443137 0.443137 1.000000" );

    if ( isdefined( var_0 ) )
        _id_0939( "script_noteworthy", var_0 );

    {

    }
}

_id_33B4( var_0 )
{

}

_id_33B5()
{
    var_0 = level.player getplayerangles();
    var_1 = anglestoforward( var_0 );
    var_2 = level.player geteye();
    var_3 = self geteye();
    var_4 = vectortoangles( var_3 - var_2 );
    var_5 = anglestoforward( var_4 );
    var_6 = vectordot( var_5, var_1 );
}

_id_540B()
{
    var_0 = getentarray( "explodable_barrel", "targetname" );
    var_0 = common_scripts\utility::_id_0F73( var_0, getentarray( "explodable_barrel", "script_noteworthy" ) );

    if ( !var_0.size )
        return;

    foreach ( var_2 in var_0 )
    {
        var_2._id_0075 = "explodable_barrel";
        var_3 = var_2.model + "2";
        precachemodel( var_3 );
        var_2 setmodel( var_3 );

        if ( isdefined( var_2.target ) )
        {
            var_4 = _func_18E( var_2.target, "targetname" );

            if ( isdefined( var_4 ) )
                var_4._id_8161 = "pre";

            var_2.targetname = "destructible_toy";
        }
    }

    _func_18C( "Old Interactive_Objects being converted, rebuild map to avoid this warning " );
}

_id_469B( var_0 )
{
    common_scripts\utility::_id_33B7( var_0, 1 );
}

_id_9BC2( var_0 )
{
    var_1 = _id_469B( var_0 );
}

_id_2AD2( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{

}

_id_33A9( var_0, var_1, var_2, var_3 )
{

}

_id_9B8D( var_0 )
{

}

_id_37C7()
{

}

_id_4387( var_0 )
{

}

_id_0A02()
{

}

_id_8484( var_0, var_1, var_2 )
{

}

_id_37C6( var_0, var_1 )
{

}

_id_0A03( var_0 )
{

}

_id_4174( var_0, var_1 )
{
    var_2 = getentarray();
    var_3 = [];

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    foreach ( var_5 in var_2 )
    {
        if ( !isdefined( var_5.classname ) )
            var_6 = "UNKNOWN?";
        else
            var_6 = var_5.classname;

        if ( var_0 )
        {
            if ( _func_0C1( var_5 ) )
                var_6 = "actors";
            else if ( _func_194( var_5 ) )
            {
                var_7 = getsubstr( var_6, 0, 5 );

                if ( var_7 == "actor" )
                    var_6 = "AI_spawners";
                else
                    var_6 = "vehicle_spawners";
            }
            else if ( isdefined( var_5._id_27F7 ) )
                var_6 = var_5.classname + " CREATEFX";
            else if ( !isdefined( var_5._id_003B ) )
            {

            }
            else if ( var_5._id_003B == "script_model" )
            {
                if ( var_5.model == "tag_origin" )
                    var_6 = "script_model TAG_ORIGIN";
            }
            else if ( var_5._id_003B == "trigger_multiple" )
            {
                var_7 = getsubstr( var_6, 0, 22 );

                if ( var_7 == "trigger_multiple_bcs_" )
                    var_6 = "trigger_multiple_bcs";
                else
                    var_6 = "trigger_multiple";
            }
            else
            {
                var_7 = getsubstr( var_5._id_003B, 0, 7 );

                if ( var_7 == "weapon_" )
                    var_6 = "weapons";

                var_7 = getsubstr( var_5._id_003B, 0, 5 );

                if ( var_7 == "actor" )
                    var_6 = "drones";
            }
        }
        else
        {
            if ( isdefined( var_5._id_27F7 ) )
                var_6 = "CREATEFX " + var_5.classname;

            if ( var_6 == "script_model" )
                var_6 = var_6 + ( " " + var_5.model );
        }

        if ( !isdefined( var_3[var_6] ) )
            var_3[var_6] = 0;

        var_3[var_6]++;
    }

    if ( !isdefined( var_1 ) || !var_1 )
        var_3 = _id_8F1D( var_3 );

    return var_3;
}

_id_8F1D( var_0 )
{
    var_1 = getarraykeys( var_0 );

    for ( var_2 = 0; var_2 < var_1.size - 1; var_2++ )
    {
        for ( var_3 = var_2 + 1; var_3 < var_1.size; var_3++ )
        {
            if ( _func_119( var_1[var_2], var_1[var_3] ) > 0 )
            {
                var_4 = var_1[var_3];
                var_1[var_3] = var_1[var_2];
                var_1[var_2] = var_4;
            }
        }
    }

    var_5 = [];

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_5[var_1[var_2]] = var_0[var_1[var_2]];

    return var_5;
}
