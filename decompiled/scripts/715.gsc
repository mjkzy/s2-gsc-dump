// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _func_13F( "black" );
    var_0 = 0;
    common_scripts\utility::_id_3C9F( "start_is_set" );

    if ( !isdefined( level._id_54C9 ) || !_id_0321::_id_5564() || var_0 )
        _id_0321::_id_2CED( 0.05, common_scripts\utility::flag_set, "introscreen_complete" );
    else
    {
        if ( isdefined( level._id_54C9._id_297B ) )
        {
            [[ level._id_54C9._id_297B ]]();
            return;
        }

        _id_54C9();
    }
}

_id_54CC()
{
    if ( !isdefined( level._id_54C9 ) )
        return 0;

    var_0 = level._id_54C9._id_5D99;
    var_1 = getarraykeys( var_0 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];
        var_4 = 1;
        var_5 = var_2 * var_4 + 1;
        _id_0321::_id_2CED( var_5, ::_id_54CB, var_0[var_3], var_0.size - var_2 - 1, var_4, var_3 );
    }

    return 1;
}

_id_54CD( var_0, var_1, var_2 )
{
    _id_54CE( "black", var_0, var_1, var_2 );
}

_id_54CE( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1.5;

    if ( !isdefined( var_3 ) )
        _id_02C6::_id_925A( var_0 );
    else
        _id_02C6::_id_39B8( var_3, var_0 );

    wait( var_1 );
    _id_02C6::_id_39B1( var_2, var_0 );
    wait( var_2 );
    _func_0C8( "2196", 0 );
}

_id_54CB( var_0, var_1, var_2, var_3 )
{
    level notify( "new_introscreen_element" );

    if ( !isdefined( level._id_5487 ) )
        level._id_5487 = 0;
    else
        level._id_5487++;

    var_4 = _id_266B();
    var_5 = newhudelem();
    var_5.x = 20;
    var_5.y = var_4;
    var_5.alignx = "left";
    var_5.aligny = "bottom";
    var_5._id_00C6 = "left";
    var_5._id_01CA = "bottom";
    var_5.sort = 1;
    var_5.foreground = 1;
    var_5 settext( var_0 );
    var_5.alpha = 0;
    var_5 fadeovertime( 0.2 );
    var_5.alpha = 1;
    var_5.hidewheninmenu = 1;
    var_5.fontscale = 2.0;
    var_5.color = ( 0.8, 1, 0.8 );
    var_5._id_009A = "default";
    var_5.glowcolor = ( 0.3, 0.6, 0.3 );
    var_5.glowalpha = 1;
    var_6 = int( var_1 * var_2 * 1000 + 4000 );
    var_5 _meth_8083( 30, var_6, 700 );
    thread _id_4F6D( var_5 );
}

_id_266B()
{
    return level._id_5487 * 20 - 82;
}

_id_4F6D( var_0 )
{
    wait 16;
    var_0 notify( "destroying" );
    level._id_5486 = undefined;
    var_1 = 0.5;
    var_0 fadeovertime( var_1 );
    var_0.alpha = 0;
    wait( var_1 );
    var_0 notify( "destroy" );
    var_0 destroy();
}

_id_6A39()
{
    level.player freezecontrols( 1 );
    thread _id_54CD( level._id_54C9._id_2567, level._id_54C9._id_39BC, level._id_54C9._id_39B7 );

    if ( !_id_54CC() )
        waitframe();

    wait( level._id_54C9._id_2567 );
    common_scripts\utility::flag_set( "introscreen_complete" );
    level.player freezecontrols( 0 );
}

_id_206F( var_0 )
{
    if ( !_func_0C0( var_0 ) )
        var_0 = [ var_0 ];

    var_1 = 3;
    var_2 = 1;
    var_3 = [];

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_3[var_3.size] = _id_206E( var_0[var_4], var_4, var_1 + var_0.size - var_4 );
        wait 1;
    }

    wait( var_1 );

    foreach ( var_6 in var_3 )
        var_6 thread _id_02C6::_id_39BD( 0, var_2 );

    wait( var_2 );

    foreach ( var_6 in var_3 )
        var_6 destroy();
}

_id_206E( var_0, var_1, var_2 )
{
    var_3 = newhudelem();
    var_3.alignx = "center";
    var_3.aligny = "top";
    var_3._id_00C6 = "center";
    var_3._id_01CA = "middle";
    var_3.x = 0;
    var_3._id_009A = "objective";
    var_3._id_017A = 1;
    var_3.foreground = 1;
    var_3.hidewheninmenu = 1;
    var_3._id_00C0 = 1;
    var_3.sort = 2;
    var_3.color = ( 0.99, 0.99, 0.88 );
    var_3.glowcolor = ( 0, 0, 0 );
    var_3.glowalpha = 1;
    var_4 = getdvarint( "377", 0 );

    if ( var_4 != 16 )
        var_3 _meth_8083( 100, 900000, 700 );

    var_5 = -70;

    switch ( var_1 )
    {
        case 0:
            var_3.fontscale = 3;
            var_3.y = var_5;
            break;
        default:
            var_3.fontscale = 1.15;
            var_3.y = var_5 + 20 + 15 * var_1;
            break;
    }

    var_3.label = var_0;
    return var_3;
}

_id_6923( var_0, var_1, var_2, var_3 )
{
    level _id_2071( var_1, var_3 );
    level thread _id_2073( var_0, var_2 );
}

_id_2073( var_0, var_1 )
{
    var_2 = 3;
    var_3 = "OBJECTIVE UPDATE";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    _id_2070( var_3, var_0, var_2 );
}

_id_80EC( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = 3;

    if ( isdefined( var_1 ) )
        var_5 = var_1;

    _id_80EA( var_0, var_5, var_2, var_3, var_4 );
}

_id_2071( var_0, var_1 )
{
    var_2 = 1;
    var_3 = "OBJECTIVE COMPLETE";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    _id_2070( var_3, var_0, var_2 );
}

_id_80EB( var_0, var_1, var_2, var_3 )
{
    var_4 = 1;

    if ( isdefined( var_1 ) )
        var_4 = var_1;

    _id_80EA( var_0, var_4, var_2, var_3 );
}

_id_2070( var_0, var_1, var_2 )
{
    var_3 = [ var_0, var_1 ];
    var_4 = 1;
    var_5 = [];
    var_5[var_5.size] = _id_2074( var_2 + var_4 );

    for ( var_6 = 0; var_6 < var_3.size; var_6++ )
    {
        var_5[var_5.size] = _id_2072( var_3[var_6], var_6, var_2 + var_3.size - var_6 );
        wait 1;
    }

    wait( var_2 );

    foreach ( var_8 in var_5 )
        var_8 thread _id_02C6::_id_39BD( 0, var_4 );

    wait( var_4 );
    level notify( "clear_objective_text" );

    foreach ( var_8 in var_5 )
        var_8 destroy();
}

_id_2072( var_0, var_1, var_2 )
{
    var_3 = newhudelem();
    var_3.alignx = "center";
    var_3.aligny = "top";
    var_3._id_00C6 = "center";
    var_3._id_01CA = "middle";
    var_3.x = 0;
    var_3._id_009A = "objective";
    var_3._id_017A = 0;
    var_3.foreground = 1;
    var_3.hidewheninmenu = 1;
    var_3._id_00C0 = 1;
    var_3.sort = 2;
    var_3.color = ( 0.90588236, 0.8784314, 0.76862746 );
    var_4 = getdvarint( "377", 0 );

    if ( var_4 != 16 )
        var_3 _meth_8083( 100, 900000, 700 );

    var_5 = -180;

    switch ( var_1 )
    {
        case 0:
            var_3.fontscale = 1.5;
            var_3.y = var_5;
            break;
        default:
            var_3.fontscale = 2.5;
            var_3.y = var_5 + 10 + 15 * var_1;
            break;
    }

    var_3.label = var_0;
    return var_3;
}

_id_80EA( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [ var_0 ];
    var_6 = 1;
    var_7 = [];

    for ( var_8 = 0; var_8 < var_5.size; var_8++ )
    {
        var_7[var_7.size] = _id_80E9( var_5[var_8], var_8, var_1 + var_5.size - var_8, var_2, var_3, var_4 );
        wait 1;
    }

    wait( var_1 );

    foreach ( var_10 in var_7 )
        var_10 thread _id_02C6::_id_39BD( 0, var_6 );

    wait( var_6 );
    level notify( "clear_objective_text" );

    foreach ( var_10 in var_7 )
        var_10 destroy();
}

_id_80E9( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = newhudelem();
    var_6.alignx = "right";
    var_6.aligny = "bottom";
    var_6._id_00C6 = "left";
    var_6._id_01CA = "bottom";
    var_6.x = var_3;
    var_6.y = var_4;
    var_6._id_009A = "objective";
    var_6._id_017A = 0;
    var_6.foreground = 1;
    var_6.hidewheninmenu = 1;
    var_6._id_00C0 = 1;
    var_6.sort = 2;
    var_6.color = ( 1, 1, 1 );
    var_6.fontscale = var_5;
    var_7 = getdvarint( "377", 0 );

    if ( var_7 != 16 )
        var_6 _meth_8083( 100, 900000, 700 );

    var_6.label = var_0;
    return var_6;
}

_id_2074( var_0 )
{
    var_1 = _func_19B( level.player );
    var_1._id_01D2 = 0;
    var_1.x = 0;
    var_1.y = 0;
    var_1._id_8AC7 = "white";
    var_1.sort = -1;
    var_1 setshader( var_1._id_8AC7, 0, 1 );
    var_1._id_35B2 = "icon";
    var_1._id_21F6 = [];
    var_1 _id_02C6::setparent( level._id_A012 );
    var_1.alpha = 0;
    var_1 _id_02C6::setpoint( "CENTER", "center", 0, -158 );
    var_1.color = ( 1, 0, 0 );
    var_1 setshader( var_1._id_8AC7, 0, 1 );
    var_1 _id_0321::_id_2CED( 1, ::_id_2075, var_0 );
    return var_1;
}

_id_2075( var_0 )
{
    level endon( "clear_objective_text" );
    var_1 = 200;
    var_2 = 120;
    self.alpha = 1;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        self._id_01D2 = int( max( ( _func_0D8( var_3 / var_2 ) / 2 + 2 ) * var_1 / 2, 0 ) );
        self setshader( self._id_8AC7, int( self._id_01D2 ), 1 );
        waitframe();
    }
}

_id_54C9( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        var_0 = 0;
        var_2 = 1;
    }

    if ( isdefined( var_1 ) )
    {
        var_0 = 1;
        _id_02C6::_id_925A();
        level.player freezecontrols( 1 );
        level.player common_scripts\utility::_id_2CBE( var_1, ::freezecontrols, 0 );
        _id_0321::_id_2CED( var_1, _id_02C6::_id_39B1, 2 );
    }

    level._id_22E0 = spawnstruct();
    level._id_22E0._id_4F75 = [];
    level._id_22E0._id_9473 = [];
    level._id_22E0._id_5B53 = [];
    level._id_22E0._id_0FD3 = [];
    level._id_22E0._id_9926 = 20;
    level._id_22E0._id_9927 = -82;
    level._id_22E0._id_9920 = 0;
    level._id_22E0._id_9474 = 0;
    level._id_22E0._id_8F38 = spawn( "script_origin", level.player.origin );
    level._id_22E0._id_8F38 _meth_8055( level.player );
    level._id_22E0._id_66E3 = var_0;

    if ( !var_0 )
    {
        level.player freezecontrols( 1 );
        _id_02C6::_id_925A();
    }

    var_3 = 0.4;
    thread _id_788F( 0, var_3 );
    wait( var_3 );
    _id_9A2B( level._id_54C9._id_5D99[0] );
    _id_94C4( level._id_54C9._id_5D99[1], 0 );
    wait 2;
    var_4 = _id_94C4( level._id_54C9._id_5D99[2], 1, "default", 1, 1 );
    var_4.color = ( 0.87, 0.79, 0.45 );
    var_5 = undefined;

    if ( isdefined( level._id_54C9._id_5D99[3] ) )
    {
        var_5 = _id_94C4( level._id_54C9._id_5D99[3], 2, "default", 1, 1 );
        var_5.color = ( 0.87, 0.79, 0.45 );
        level._id_22E0._id_4F75 = common_scripts\utility::_id_0F93( level._id_22E0._id_4F75, var_5 );
    }

    wait 1;
    level._id_22E0._id_9474 = 1;
    wait 2;
    level._id_22E0._id_9474 = 0;
    wait 1;
    _id_3A64( 0, 1 );

    if ( !var_0 )
    {
        _id_22E2( 0, "ui_chyron_off" );
        thread _id_02C6::_id_39B1( 2 );
        level.player freezecontrols( 0 );
    }

    common_scripts\utility::flag_set( "introscreen_complete" );
    level notify( "stop_chyron" );
    level._id_22E0._id_8F38 delete();
    level._id_22E0 = undefined;
}

_id_6603()
{
    var_0 = self.color;
    var_1 = self.alpha;
    self notify( "stop_quick_pulse" );
    var_2 = 2;
    self.glowalpha = 1;
    self.glowcolor = ( 1, 1, 1 );
    thread _id_39B0( ( 0.10875, 0.09875, 0.05625 ), 0.1, var_2 );
    self.color = ( 1, 1, 1 );
    self.alpha = 1;
    self fadeovertime( var_2 );
    self.color = var_0;
    self.alpha = 0.8;
    var_2 = 4;
    self _meth_8080( var_2 * 3 );
    self _meth_8085( var_2 * 1.5 );
    self.x = self.x + _func_0A4( 5, 10 );
    self.y = self.y - _func_0A4( 3, 12 );
    self.fontscale = self.fontscale * _func_0A5( 1.2, 1.3 );
    wait( var_2 );
    self fadeovertime( 2 );
    self.alpha = 0;
    wait 2;
    self destroy();
}

_id_39B0( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_3 = var_2 * 20;
    var_4 = ( var_0 - self.glowcolor ) / var_3;
    var_5 = ( var_1 - self.glowalpha ) / var_3;

    for ( var_6 = 0; var_6 < var_3; var_6++ )
    {
        self.glowcolor = self.glowcolor + var_4;
        self.glowalpha = self.glowalpha + var_5;
        waitframe();
    }

    self.glowcolor = var_0;
    self.glowalpha = var_1;
}

_id_22E2( var_0, var_1 )
{
    if ( !_func_344( var_1 ) )
        return;

    if ( var_0 == 0 )
        level._id_22E0._id_8F38 playsound( var_1 );
    else
        level._id_3F95._id_8F38 playsound( var_1 );
}

_id_4F5F( var_0 )
{
    self endon( "death" );
    self fadeovertime( var_0 );
    self.alpha = 0;
    wait( var_0 );
    self destroy();
}

_id_788F( var_0, var_1 )
{
    wait 0.5;
    var_2 = newhudelem();

    if ( var_0 == 0 )
    {
        var_2.x = level._id_22E0._id_9926 - 5;
        var_2.y = level._id_22E0._id_9927;
        var_2._id_01CA = "bottom";
    }
    else
    {
        var_2.x = level._id_3F95._id_9926 - 5;
        var_2.y = level._id_3F95._id_9927;
        var_2._id_01CA = "top";
    }

    var_2.fontscale = 3;
    var_2._id_00C6 = "left";
    var_2.sort = 1;
    var_2.foreground = 1;
    var_2.hidewheninmenu = 1;
    var_2.alpha = 0.8;
    var_2 setshader( "white", 1, 35 );
    var_2.color = ( 0.87, 0.79, 0.45 );
    var_2 _meth_8080( var_1 );
    var_2 fadeovertime( var_1 * 0.5 );
    var_2.alpha = 0;
    var_2.x = var_2.x + 300;
    wait 0.4;
    var_2 destroy();
}

_id_0FD3( var_0 )
{
    if ( var_0 == 0 )
        level endon( "chyron_faze_out_text_intro" );
    else
        level endon( "chyron_faze_out_text_gamenotify" );

    var_1 = [ ".", "-", "_", "|", "+" ];
    var_2 = 0.7;

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        var_4 = _id_2786( "" );
        var_4.fontscale = var_2;
        var_4.alpha = 0;
        var_4.sort = 2;
        var_4.color = ( 0.75, 0.83, 0.89 );
        var_4._id_77AF = 0;
        level._id_22E0._id_0FD3[level._id_22E0._id_0FD3.size] = var_4;
    }

    level._id_22E0._id_0FD4 = 0;
    thread _id_0FD2( var_0 );
    var_5 = 0;
    var_6 = level._id_22E0._id_9927 - 10;

    for (;;)
    {
        var_7 = 0;
        var_1 = common_scripts\utility::array_randomize( var_1 );

        foreach ( var_4 in level._id_22E0._id_0FD3 )
        {
            var_4.fontscale = var_2;

            if ( var_1[var_7] == "+" )
                var_4.fontscale = 0.55;

            var_4 settext( var_1[var_7] );
            var_4.x = var_5 + randomint( 200 );
            var_4.y = var_6 + randomint( 60 );
            var_4._id_77AF = 1;
            var_7++;
            wait( _func_0A5( 0.05, 0.1 ) );
        }

        wait( _func_0A5( 4, 7 ) );
        level._id_22E0._id_0FD4 = 1;
        level waittill( "chyron_artifact_faded" );
    }
}

_id_0FD2( var_0 )
{
    if ( var_0 == 0 )
        level endon( "chyron_faze_out_text_intro" );
    else
        level endon( "chyron_faze_out_text_gamenotify" );

    var_1 = 0.6;
    var_2 = 1;

    for (;;)
    {
        if ( level._id_22E0._id_0FD4 )
            var_1 = var_1 - 0.07;
        else
        {
            if ( var_1 < 0.15 || var_1 > 0.6 )
                var_2 = var_2 * -1;

            var_1 = var_1 + ( 0.02 + _func_0A3( 0.04 ) ) * var_2;
        }

        var_1 = max( var_1, 0 );

        foreach ( var_4 in level._id_22E0._id_0FD3 )
        {
            if ( var_4._id_77AF )
            {
                if ( var_1 == 0 )
                {
                    var_4.alpha = 0;
                    continue;
                }

                var_4.alpha = _func_0A5( var_1 * 0.6, var_1 );
            }
        }

        if ( var_1 == 0 )
        {
            level notify( "chyron_artifact_faded" );
            var_1 = 0.8;
            level._id_22E0._id_0FD4 = 0;

            foreach ( var_4 in level._id_22E0._id_0FD3 )
                var_4._id_77AF = 0;
        }

        waitframe();
    }
}

_id_9473( var_0 )
{
    if ( var_0 == 0 )
        level endon( "chyron_faze_out_text_intro" );
    else
        level endon( "chyron_faze_out_text_gamenotify" );

    var_1 = 5;
    var_2 = 0;
    var_3 = 1;

    for (;;)
    {
        if ( var_0 == 0 && level._id_22E0._id_9474 || var_0 == 1 && level._id_3F95._id_9474 )
        {
            waitframe();
            continue;
        }

        var_2++;
        var_4 = int( _func_0AF( var_2, var_1 ) );

        for ( var_5 = 0; var_5 < var_4; var_5++ )
        {
            thread _id_27BE( var_0 );
            wait( _func_0A5( 0, 0.1 ) );
        }

        if ( var_0 == 0 && level._id_22E0._id_9920 || var_0 == 1 && level._id_3F95._id_9920 )
        {
            waitframe();
            continue;
        }

        wait( _func_0A5( var_3 * 0.5, var_3 ) );
        var_3 = var_3 - 0.05;
        var_3 = max( var_3, 0.2 );
    }
}

_id_9A2B( var_0, var_1 )
{
    var_2 = _id_2786( var_0 );
    level._id_22E0._id_9921 = var_2.x;
    level._id_22E0._id_9922 = var_2.y;
    level._id_22E0._id_9920 = 1;
    wait 0.5;
    level._id_22E0._id_9920 = 0;
    var_3 = _id_350F( var_2, 1 );
    var_4 = 4;
    var_3[0] thread _id_5E59( var_4 );
    var_2.glowalpha = 0.05;
    var_2.glowcolor = ( 0.435, 0.395, 0.225 ) * _id_47E9();
    var_5 = 0.3;
    var_6 = 0.5;
    var_6 = var_6 - var_5;
    wait( var_5 );
    var_2.alpha = 1;
    wait( var_6 );
}

_id_6A1C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_0A4( 1, 2 );

    for ( var_7 = 0; var_7 < var_6; var_7++ )
    {
        var_8 = _id_7A4A( var_0, var_1, var_2 );
        var_9 = _id_7A4A( var_3, var_4, var_5 );
        var_10[0] = [ var_8, var_9 ];
        var_10[1] = [ var_8 - 10, var_9 ];
        thread _id_4F65( var_10 );
        wait( _func_0A5( 0.5, 1 ) );
    }
}

_id_3A64( var_0, var_1 )
{
    var_2 = undefined;

    if ( !var_1 )
    {
        var_2 = newhudelem();

        if ( var_0 == 0 )
        {
            var_2.x = level._id_22E0._id_9926 + 60;
            var_2.y = level._id_22E0._id_9927 + 30;
            var_2._id_01CA = "bottom";
        }
        else
        {
            var_2.x = level._id_3F95._id_9926 + 60;
            var_2.y = level._id_3F95._id_9927 + 10;
            var_2._id_01CA = "top";
        }

        var_2.alignx = "center";
        var_2.aligny = "middle";
        var_2._id_00C6 = "left";
        var_2.sort = 1;
        var_2.foreground = 1;
        var_2.hidewheninmenu = 1;
        var_2.alpha = 0;
        var_2 setshader( "white", 1, 60 );
        var_2.color = ( 0.87, 0.79, 0.45 );
        var_2 fadeovertime( 0.25 );
        var_2.alpha = 0.1;
        var_2 scaleovertime( 0.1, 2000, 60 );
    }

    wait 0.5;
    var_3 = 0.15;
    _id_39BB( var_0, var_3 );

    if ( !var_1 )
    {
        var_2 fadeovertime( 0.25 );
        var_2.alpha = 0.2;
        var_2.color = ( 1, 1, 1 );
        var_2 scaleovertime( var_3, 2000, 2 );
        wait( var_3 );
        var_3 = 0.15;
        var_2 scaleovertime( var_3, 2, 2 );
        var_2 thread _id_3A65( var_3 );
    }
    else
        wait( var_3 );
}

_id_3A65( var_0 )
{
    self fadeovertime( var_0 );
    self.alpha = 0;
    wait( var_0 );
    self destroy();
}

_id_39BB( var_0, var_1 )
{
    if ( var_0 == 0 )
    {
        level notify( "chyron_faze_out_text_intro" );

        foreach ( var_3 in level._id_22E0._id_4F75 )
        {
            if ( !isdefined( var_3 ) )
                continue;

            var_3 thread _id_4F5F( var_1 );
        }

        foreach ( var_3 in level._id_22E0._id_9473 )
            var_3 thread _id_4F5F( var_1 );
    }
    else
    {
        level notify( "chyron_faze_out_text_gamenotify" );

        foreach ( var_3 in level._id_3F95._id_4F75 )
        {
            if ( !isdefined( var_3 ) )
                continue;

            var_3 thread _id_4F5F( var_1 );
        }

        foreach ( var_3 in level._id_3F95._id_9473 )
            var_3 thread _id_4F5F( var_1 );
    }
}

_id_94C4( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_2786( var_0 );
    var_5.y = var_5.y + ( 20 + var_1 * 15 );

    if ( isdefined( var_2 ) )
        var_5._id_009A = var_2;

    var_5._id_017A = 1;
    var_5.fontscale = 1;

    if ( isdefined( var_3 ) )
        var_5.fontscale = var_3;

    level._id_22E0._id_9921 = var_5.x;
    level._id_22E0._id_9922 = var_5.y;
    level._id_22E0._id_9920 = 1;
    wait 0.5;
    var_5.glowalpha = 0.05;
    var_5.glowcolor = ( 0.435, 0.395, 0.225 ) * _id_47E9();
    var_5.alpha = 1;

    if ( isdefined( var_4 ) )
        var_5.alpha = var_4;

    var_5 _meth_8083( 30, 50000, 700 );
    level._id_22E0._id_9920 = 0;
    return var_5;
}

_id_47E9()
{
    var_0 = 1;

    if ( isdefined( level._id_22E0 ) && level._id_22E0._id_66E3 )
        var_0 = 0.3;

    return var_0;
}

_id_4F65( var_0 )
{
    var_1 = self.x;
    var_2 = self.y;

    foreach ( var_4 in var_0 )
    {
        self.x = var_1 + var_4[0];
        self.y = var_2 + var_4[1];
        wait( _func_0A5( 0.05, 0.2 ) );
    }

    self.x = var_1;
    self.y = var_2;
}

_id_7890( var_0, var_1 )
{
    self endon( "death" );
    self endon( "stop_quick_pulse" );

    if ( var_0 == 0 )
        level endon( "chyron_faze_out_text_intro" );
    else
        level endon( "chyron_faze_out_text_gamenotify" );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    for (;;)
    {
        waitframe();
        self.alpha = _func_0A5( var_1 * 0.7, var_1 );
    }
}

_id_5E59( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    self endon( "death" );
    var_2 = self.x;
    var_3 = self.y;
    var_4 = 0.15;

    if ( !var_1 )
    {
        self.x = self.x + _func_0A4( -30, -10 );
        self.y = self.y + _func_0A4( 10, 20 );
        self _meth_8080( var_4 );
        self.x = var_2;
        self.y = var_3;
        self fadeovertime( var_4 );
        self.alpha = 0.1;
        wait( var_4 );
    }

    self _meth_8080( var_0 );
    self.x = self.x + _func_0A4( 15, 20 );
    self.y = self.y + _func_0A4( -4, 4 );
    wait( var_0 );
    var_4 = 0.05;
    self _meth_8080( var_4 );
    self.x = var_2;
    self.y = var_3;
    wait( var_4 );
    self fadeovertime( var_4 );
    self.alpha = 0;
}

_id_7A4A( var_0, var_1, var_2 )
{
    var_3 = _func_0A4( var_0, var_1 );
    var_4 = 1;

    if ( var_3 < 0 )
        var_4 = -1;

    var_3 = max( _func_0AE( var_3 ), var_2 );
    return var_3 * var_4;
}

_id_2786( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = level._id_22E0._id_9926;

    if ( !isdefined( var_2 ) )
        var_2 = level._id_22E0._id_9927;

    var_3 = newhudelem();
    var_3.x = var_1;
    var_3.y = var_2;
    var_3._id_00C6 = "left";
    var_3._id_01CA = "bottom";
    var_3.aligny = "bottom";
    var_3.sort = 3;
    var_3.foreground = 1;
    var_3 settext( var_0 );
    var_3.text = var_0;
    var_3.alpha = 0;
    var_3.hidewheninmenu = 1;
    var_3.fontscale = 1.4;

    if ( level._id_258F )
        var_3.fontscale = 1.2;

    var_3.color = ( 0.87, 0.79, 0.45 );
    var_3._id_009A = "default";

    if ( isdefined( level._id_22E0 ) )
        level._id_22E0._id_4F75[level._id_22E0._id_4F75.size] = var_3;

    return var_3;
}

_id_435A( var_0 )
{
    var_1 = spawnstruct();
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;

    if ( var_0 == 0 )
    {
        var_5 = -85;
        var_2 = level._id_22E0._id_9920;
        var_3 = level._id_22E0._id_9921;
        var_4 = level._id_22E0._id_9922;
    }
    else
    {
        var_5 = 0;
        var_2 = level._id_3F95._id_9920;
        var_3 = level._id_3F95._id_9921;
        var_4 = level._id_3F95._id_9922;
    }

    var_6 = 200;
    var_7 = 60;
    var_1._id_01D2 = _func_0A4( 20, var_6 );
    var_8 = [ 5, 10, 15 ];
    var_1._id_00BD = var_8[randomint( var_8.size )];
    var_1.x = _func_0A4( 0, var_6 - var_1._id_01D2 );
    var_1.y = var_5 + randomint( var_7 - var_1._id_00BD );
    var_1.alpha = _func_0A5( 0.3, 0.7 );
    var_1.color = _id_4359();
    var_1.time = _func_0A5( 0.05, 0.1 );

    if ( var_2 )
    {
        var_1.x = int( var_3 + _func_0A4( -1, 1 ) );
        var_1.y = int( var_4 + _func_0A4( 0, 7 ) );
        var_1._id_01D2 = _func_0A4( 100, var_6 );
        var_1._id_00BD = _func_0A4( 10, 15 );
        var_1.color = ( 0.87, 0.79, 0.45 ) * _func_0A5( 0.2, 0.4 );
    }

    return var_1;
}

_id_4359()
{
    var_0 = [];
    var_0[var_0.size] = ( 0.15, 0.14, 0.22 );
    var_0[var_0.size] = ( 0.09, 0.11, 0.13 );
    var_0[var_0.size] = ( 0.34, 0.22, 0.22 );
    var_0[var_0.size] = ( 0.29, 0.34, 0.22 );
    return var_0[randomint( var_0.size )];
}

_id_27BE( var_0 )
{
    if ( var_0 == 0 )
    {
        level endon( "chyron_faze_out_text_intro" );

        if ( level._id_22E0._id_9473.size < 8 )
        {
            var_1 = newhudelem();
            var_1._id_A55D = 0;
            level._id_22E0._id_9473[level._id_22E0._id_9473.size] = var_1;
        }

        var_2 = undefined;

        foreach ( var_4 in level._id_22E0._id_9473 )
        {
            if ( var_4._id_A55D )
                continue;

            var_2 = var_4;
        }

        if ( !isdefined( var_2 ) )
            return;

        var_6 = _id_435A( var_0 );

        if ( !level._id_22E0._id_9920 )
        {
            if ( level._id_22E0._id_5B53.size > 0 && level._id_22E0._id_5B53.size < 3 && randomint( 100 ) > 10 )
            {
                var_7 = level._id_22E0._id_5B53[level._id_22E0._id_5B53.size - 1];
                var_6.x = var_7.x;
                var_6.y = var_7.y + var_7._id_00BD;

                if ( common_scripts\utility::_id_24A6() )
                    var_6.y = var_7.y - var_6._id_00BD;
            }
            else
                level._id_22E0._id_5B53 = [];

            level._id_22E0._id_5B53[level._id_22E0._id_5B53.size] = var_2;
        }
    }
    else
    {
        level endon( "chyron_faze_out_text_gamenotify" );

        if ( level._id_3F95._id_9473.size < 8 )
        {
            var_1 = newhudelem();
            var_1._id_A55D = 0;
            level._id_3F95._id_9473[level._id_3F95._id_9473.size] = var_1;
        }

        var_2 = undefined;

        foreach ( var_4 in level._id_3F95._id_9473 )
        {
            if ( var_4._id_A55D )
                continue;

            var_2 = var_4;
        }

        if ( !isdefined( var_2 ) )
            return;

        var_6 = _id_435A( var_0 );

        if ( !level._id_3F95._id_9920 )
        {
            if ( level._id_3F95._id_5B53.size > 0 && level._id_3F95._id_5B53.size < 3 && randomint( 100 ) > 10 )
            {
                var_7 = level._id_3F95._id_5B53[level._id_3F95._id_5B53.size - 1];
                var_6.x = var_7.x;
                var_6.y = var_7.y + var_7._id_00BD;

                if ( common_scripts\utility::_id_24A6() )
                    var_6.y = var_7.y - var_6._id_00BD;
            }
            else
                level._id_3F95._id_5B53 = [];

            level._id_3F95._id_5B53[level._id_3F95._id_5B53.size] = var_2;
        }
    }

    var_2.x = var_6.x;
    var_2.y = var_6.y;
    var_2._id_01D2 = var_6._id_01D2;
    var_2._id_00BD = var_6._id_00BD;
    var_2 setshader( "white", var_6._id_01D2, var_6._id_00BD );
    var_2.alpha = var_6.alpha;
    var_2.color = var_6.color;
    var_2._id_00C6 = "left";
    var_2._id_01CA = "bottom";

    if ( var_0 == 1 )
        var_2._id_01CA = "top";

    var_2.sort = 1;
    var_2.foreground = 1;
    var_2.hidewheninmenu = 1;
    var_2._id_A55D = 1;
    wait( var_6.time );
    var_2.alpha = 0;
    var_2._id_A55D = 0;
}

_id_350F( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1; var_3++ )
        var_2[var_2.size] = _id_2786( var_0.text );

    return var_2;
}

_id_3F93( var_0 )
{
    level._id_3F95._id_9923[level._id_3F95._id_9923.size] = var_0;

    if ( !level._id_3F95._id_08BE )
        level thread _id_3F96();
}

_id_3F98()
{
    level._id_3F95._id_08BE = 1;
    level._id_3F95._id_9920 = 0;
    level._id_3F95._id_9474 = 1;
    level._id_3F95._id_9926 = 6;
    level._id_3F95._id_9927 = 10;
    level._id_3F95._id_4F75 = [];
    level._id_3F95._id_9473 = [];
    level._id_3F95._id_5B53 = [];
    level._id_3F95._id_0FD3 = [];
    level._id_3F95._id_8F38 = spawn( "script_origin", level.player.origin );
    level._id_3F95._id_8F38 _meth_8055( level.player );
}

_id_3F97()
{
    level._id_3F95._id_8F38 delete();
    level._id_3F95 = spawnstruct();
    level._id_3F95._id_08BE = 0;
    level._id_3F95._id_9923 = [];
}

_id_3F96()
{
    _id_3F98();
    _id_22E2( 1, "ui_chyron_on" );

    for ( var_0 = 0; level._id_3F95._id_9923.size; level._id_3F95._id_9923 = common_scripts\utility::_id_0F9A( level._id_3F95._id_9923, 0 ) )
    {
        level thread _id_3F94( level._id_3F95._id_9923[0], var_0 );
        var_0++;
        wait 0.5;
    }

    _id_22E2( 1, "ui_chyron_off" );
    _id_3A64( 1, 1 );

    if ( level._id_3F95._id_9923.size )
    {
        level._id_3F95._id_8F38 delete();
        thread _id_3F96();
        return;
    }

    _id_3F97();
}

_id_3F94( var_0, var_1 )
{
    var_2 = _id_279F( var_0, var_1 );
    level._id_3F95._id_9921 = var_2.x;
    level._id_3F95._id_9922 = var_2.y;
    level._id_3F95._id_9920 = 1;
    var_2.alpha = 1;
}

_id_279F( var_0, var_1 )
{
    var_2 = newhudelem();
    var_2.x = level._id_3F95._id_9926;
    var_2.y = level._id_3F95._id_9927 + var_1 * 20;
    var_2._id_00C6 = "left";
    var_2._id_01CA = "top";
    var_2.sort = 3;
    var_2.foreground = 1;
    var_2 settext( var_0 );
    var_2.text = var_0;
    var_2.alpha = 0;
    var_2.hidewheninmenu = 1;
    var_2._id_009A = "default";
    var_2.fontscale = 1.25;

    if ( level._id_258F )
        var_2.fontscale = 1;

    var_2.color = ( 0.87, 0.79, 0.45 );
    var_2.glowalpha = 0;
    level._id_3F95._id_4F75[level._id_3F95._id_4F75.size] = var_2;
    return var_2;
}

_id_94C3( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _id_2786( var_0, var_2, var_3 );
    var_7.fontscale = 2;
    var_7._id_00C6 = "subleft";
    var_7._id_01CA = "subtop";
    var_7.aligny = "middle";
    var_7.alignx = "center";
    var_7.alpha = 1;
    var_7.sort = 3;

    if ( isdefined( var_5 ) )
        var_7.glowcolor = var_5;

    if ( !isdefined( var_6 ) )
        var_6 = 20;

    var_7 _meth_8083( var_6, 50000, 700 );
    var_8 = [ var_7 ];
    var_9 = _id_3510( var_7, 2 );

    foreach ( var_11 in var_9 )
    {
        var_11.alpha = 0;
        var_11 thread _id_4F53( _func_0A5( 0.5, 1.5 ), _func_0A5( 0.05, 0.2 ), var_1 - 0.5 );
    }

    var_8 = common_scripts\utility::_id_0F73( var_9, var_8 );
    return var_8;
}

_id_4F53( var_0, var_1, var_2 )
{
    wait( var_0 );
    self.alpha = var_1;
    thread _id_5E59( var_2 - 0.5, 1 );
}

_id_3510( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        var_4 = newhudelem();
        var_4.x = var_0.x;
        var_4.y = var_0.y;
        var_4.alpha = var_0.alpha;
        var_4.aligny = var_0.aligny;
        var_4.alignx = var_0.alignx;
        var_4._id_00C6 = var_0._id_00C6;
        var_4._id_01CA = var_0._id_01CA;
        var_4.foreground = var_0.foreground;
        var_4.hidewheninmenu = var_0.hidewheninmenu;
        var_4.fontscale = var_0.fontscale;
        var_4.sort = var_0.sort;
        var_4.color = var_0.color;
        var_4 settext( var_0.text );
        var_2[var_2.size] = var_4;
    }

    return var_2;
}

_id_94C2( var_0, var_1, var_2, var_3 )
{
    var_4 = newhudelem();
    var_4.x = var_1;
    var_4.y = var_2 + ( var_3 - 1 ) * 10;
    var_4.alignx = "center";
    var_4.aligny = "middle";
    var_4._id_00C6 = "subleft";
    var_4._id_01CA = "subtop";
    var_4.sort = 1;
    var_4.foreground = 1;
    var_4.hidewheninmenu = 1;
    var_4.alpha = 0;
    var_5 = var_3 * 40 + 20;
    var_4 setshader( "white", 1, var_5 );
    var_4.color = ( 0.87, 0.79, 0.45 );
    var_4 fadeovertime( 0.25 );
    var_4.alpha = 0.1;
    var_4 scaleovertime( 0.1, 2000, var_5 );
    wait 0.1;
    common_scripts\utility::_id_0FB2( var_0, ::_id_4F5F, 0.1 );
    var_6 = 0.15;
    var_4 fadeovertime( 0.25 );
    var_4.alpha = 0.2;
    var_4.color = ( 1, 1, 1 );
    var_4 scaleovertime( var_6, 2000, 2 );
    wait( var_6 );
    var_4 scaleovertime( var_6, 2, 2 );
    var_4 fadeovertime( var_6 );
    var_4.alpha = 0;
    wait( var_6 );
    var_4 destroy();
}
