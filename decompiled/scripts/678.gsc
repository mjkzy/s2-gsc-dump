// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7648()
{
    _func_13F( "jet_hud_red_doublecircle" );
}

main()
{
    setdvarifuninitialized( "qte_debug_button_mash", 0 );
    setdvarifuninitialized( "qte_debug_always_success", 0 );
    setdvarifuninitialized( "qte_started", 0 );
    precachestring( &"init_qte_button" );
    precachestring( &"result_qte_button" );
    precachestring( &"qte_button_add_timer_delta" );
    precachestring( &"qte_button_show_timer" );
    precachestring( &"qte_button_set_timer_angle" );
    precachestring( &"qte_button_stable" );
    precachestring( &"result_qte_mash" );
    common_scripts\utility::flag_init( "flag_CustomQTE_flash_wait" );
    common_scripts\utility::flag_init( "flag_CustomQTE_success" );
    common_scripts\utility::flag_init( "flag_CustomQTE_early_fail" );
    common_scripts\utility::flag_init( "flag_CustomQTE_reversal_finished" );
    common_scripts\utility::flag_init( "flag_CustomQTE_flash_wait" );
    common_scripts\utility::flag_init( "flag_CustomQTE_actor_died_during" );
    _id_7648();
}

_id_2B4B()
{
    var_0 = _func_19B( level.player );
    var_1 = _id_02FA::_id_4D87( "x" );
    var_0 settext( var_1 );
    var_0.fontscale = 3;
    var_0._id_009A = "buttonprompt";
    var_0._id_017A = 1;
    var_0.alpha = 1;
    var_0.hidewheninmenu = 1;
    var_0.sort = -3;
    var_0._id_68FB = level.player;
    var_0.x = 0;
    var_0.y = 0;
    var_0.alignx = "center";
    var_0.aligny = "middle";
    var_0._id_00C6 = "center";
    var_0._id_01CA = "middle";

    for (;;)
    {
        var_2 = level.player geteye() + anglestoforward( level.player _meth_8566() ) * 100 + anglestoright( level.player _meth_8566() ) * -50 + anglestoup( level.player _meth_8566() ) * 30;
        var_3 = level.player _meth_8404( var_2, getdvarfloat( "cg_fov", 65 ) );

        if ( isdefined( var_3 ) )
        {
            var_0.x = var_3[0];
            var_0.y = var_3[1];
        }

        waitframe();
    }
}

_id_780E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = undefined;

    if ( self == level )
        var_10 = undefined;
    else
        var_10 = self;

    var_11 = "qte_button_single_anim";
    var_12 = undefined;
    var_13 = undefined;
    var_14 = undefined;
    var_15 = undefined;
    var_16 = undefined;
    var_17 = _id_7801( var_11, var_3, var_2, var_0, var_4, var_5, var_12, var_1, var_10, var_8, var_14, var_6, var_7, var_15, var_16, var_13, var_9 );
    return var_17;
}

_id_780F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = undefined;

    if ( self == level )
        var_11 = undefined;
    else
        var_11 = self;

    var_12 = "qte_button_loop_anim";
    var_13 = undefined;
    var_14 = undefined;
    var_15 = undefined;
    var_16 = undefined;
    var_17 = _id_7801( var_12, var_3, var_2, var_0, var_4, var_5, var_13, var_1, var_11, var_9, var_8, var_6, var_7, var_15, var_16, var_14, var_10 );
    return var_17;
}

_id_7812( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    var_13 = undefined;

    if ( self == level )
        var_13 = undefined;
    else
        var_13 = self;

    var_14 = "qte_button_needle_thread";
    var_15 = undefined;
    var_16 = undefined;
    var_17 = undefined;

    if ( !isdefined( var_2 ) )
        var_2 = _id_42E0();

    var_18 = _id_7801( var_14, var_3, var_2, var_1, var_4, var_5, var_15, var_0, var_13, var_10, var_17, var_6, var_7, var_8, var_9, var_16, var_11, var_12 );
    return var_18;
}

_id_77F9( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    var_13 = undefined;

    if ( self == level )
        var_13 = undefined;
    else
        var_13 = self;

    var_14 = "qte_button_mash";
    var_15 = undefined;
    var_16 = undefined;
    var_17 = undefined;

    if ( !isdefined( var_12 ) )
        var_12 = 0;

    var_18 = _id_7801( var_14, var_1, var_6, var_2, var_4, var_5, var_3, var_0, var_13, var_10, var_15, var_8, var_9, var_16, var_17, var_7, var_11, undefined, var_12 );
    return var_18;
}

_id_7801( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17, var_18 )
{
    if ( !isdefined( var_3 ) )
    {

    }

    if ( !isdefined( var_0 ) || isdefined( var_0 ) && var_0 == "" )
    {

    }

    if ( var_0 == "qte_button_loop_anim" && !isdefined( var_10 ) )
    {

    }

    if ( var_0 != "qte_button_needle_thread" )
    {
        if ( !isdefined( var_11 ) )
        {

        }

        if ( isdefined( var_11 ) && !_func_296( var_11 ) )
        {
            if ( !isdefined( var_12 ) )
            {

            }

            if ( var_11 _meth_8445( var_12 ) == -1 )
            {

            }
        }
    }

    if ( var_0 == "qte_button_needle_thread" )
    {
        if ( isdefined( var_13 ) && !_func_296( var_13 ) )
        {
            if ( !isdefined( var_14 ) )
            {

            }

            if ( var_13 _meth_8445( var_14 ) == -1 )
            {

            }
        }
    }

    if ( isdefined( var_2 ) )
        _id_77FA( var_2 );

    if ( isdefined( var_1 ) && !_func_0C0( var_1 ) )
    {

    }

    _id_780D( var_0, var_7, var_1, var_2, var_8, var_3, var_4, var_5, var_6, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17, var_18 );
    level thread _id_A89A();
    var_19 = _id_92FB();

    if ( !isdefined( var_19 ) )
    {
        level.player _meth_82FF( "ui_custom_qte_enabled", 0 );
        _id_7187( 0 );
        var_19 = 0;
        thread _id_7258();
    }

    level notify( "custom_qte_complete", var_19 );
    return var_19;
}

_id_7258()
{
    waitframe();
    level notify( "custom_qte_complete_return_fail" );
}

_id_A89A()
{
    self endon( "custom_qte_complete" );
    self waittill( "qte_fail" );
    common_scripts\utility::flag_set( "flag_CustomQTE_early_fail" );
}

_id_780D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17, var_18 )
{
    var_19 = 0.2;
    level.player._id_2981 = spawnstruct();
    level.player._id_2981._id_7814 = var_0;
    level.player._id_2981._id_08ED = var_2;
    level.player._id_2981._id_77F3 = var_5;
    level.player._id_2981._id_7810 = var_6;
    level.player._id_2981._id_77FC = var_7;
    level.player._id_2981._id_5F1C = undefined;
    level.player._id_2981._id_7815 = _id_43AF();

    if ( var_0 == "qte_button_mash" )
        level.player._id_2981._id_0CB3 = var_18;

    if ( !isdefined( var_16 ) )
    {
        if ( var_0 == "qte_button_single_anim" )
            level.player._id_2981._id_5CA7 = 0;
        else
            level.player._id_2981._id_5CA7 = 1;
    }
    else
        level.player._id_2981._id_5CA7 = var_16;

    if ( isdefined( var_8 ) )
    {
        if ( var_8 != var_5 )
            level.player._id_2981._id_5F1C = var_8;
        else
        {

        }
    }

    if ( isdefined( var_3 ) )
        level.player._id_2981._id_1DDA = _id_77FA( var_3 );
    else
        level.player._id_2981._id_1DDA = _id_6FB5();

    level.player._id_2981._id_A1EB = var_9;

    if ( isdefined( var_10 ) )
        level.player._id_2981._id_5EDD = var_10;

    if ( var_0 != "qte_button_needle_thread" )
    {
        if ( _func_296( var_11 ) )
        {
            level.player._id_2981._id_37D2 = common_scripts\utility::_id_8FFC();
            level.player._id_2981._id_37D2.origin = var_11;
            level.player._id_2981._id_37D0 = "tag_origin";
            level.player._id_2981._id_7C83 = 1;
        }
        else
        {
            level.player._id_2981._id_37D2 = var_11;
            level.player._id_2981._id_37D0 = var_12;
        }

        level.player _meth_85C4( level.player._id_2981._id_37D2 );
        level.player _meth_85C5( level.player._id_2981._id_37D0 );
    }
    else
    {
        level.player._id_2981._id_6644 = _func_0A5( 0.0, 360.0 );

        if ( isdefined( var_11 ) )
            level.player._id_2981._id_6644 = var_11;

        level.player._id_2981._id_6645 = 45;

        if ( isdefined( var_12 ) )
            level.player._id_2981._id_6645 = var_12;
    }

    if ( !isdefined( var_17 ) )
        level.player._id_2981._id_5EEB = 0;
    else
        level.player._id_2981._id_5EEB = var_17;

    if ( var_0 == "qte_button_needle_thread" )
    {
        level.player._id_2981._id_7C83 = 0;

        if ( _func_296( var_13 ) )
        {
            level.player._id_2981._id_37D1 = common_scripts\utility::_id_8FFC();
            level.player._id_2981._id_37D1.origin = var_13;
            level.player._id_2981._id_37C9 = "tag_origin";
            level.player._id_2981._id_7C83 = 1;
        }
        else
        {
            level.player._id_2981._id_37D1 = var_13;
            level.player._id_2981._id_37C9 = var_14;
        }

        level.player _meth_85C4( level.player._id_2981._id_37D1 );
        level.player _meth_85C5( level.player._id_2981._id_37C9 );
    }

    level.player._id_2981._id_A24F = 0;

    if ( isdefined( var_1 ) )
    {
        level.player._id_2981._id_7E82 = var_1;
        level.player._id_2981._id_A24F = 1;
    }
    else
    {
        level.player _id_02FA::_id_898C();
        level.player._id_2981._id_7E82 = _id_0321::_id_8F82( "player_world_arms", level.player.origin, level.player.angles );
        level.player _meth_807B( level.player._id_2981._id_7E82, "tag_player", var_19 );
    }

    var_20 = common_scripts\utility::_id_0F8C( [ level.player._id_2981._id_7E82 ], level.player._id_2981._id_08ED );
    level.player._id_2981._id_0BC5 = var_20;

    if ( !isdefined( var_15 ) )
        level.player._id_2981._id_7611 = 4;
    else
        level.player._id_2981._id_7611 = var_15;

    if ( isdefined( var_4 ) )
        level.player._id_2981._id_780B = var_4;
    else
        level.player._id_2981._id_780B = spawn( "script_origin", level.player.origin );

    _func_0C8( "5231", 280 );
}

_id_92FB()
{
    var_0 = _id_92FC();

    if ( ( isdefined( level.player._id_2981._id_7810 ) || isdefined( level.player._id_2981._id_77FC ) ) && level.player._id_2981._id_A24F == 0 )
        _id_A65D();
    else
        _id_7DE8();

    if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) )
        common_scripts\utility::_id_3C7B( "flag_CustomQTE_success" );

    if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_early_fail" ) )
        common_scripts\utility::_id_3C7B( "flag_CustomQTE_early_fail" );

    if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
        common_scripts\utility::_id_3C7B( "flag_CustomQTE_reversal_finished" );

    if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
        common_scripts\utility::_id_3C7B( "flag_CustomQTE_actor_died_during" );

    return var_0;
}

_id_A65D()
{
    level.player endon( "death" );
    level common_scripts\utility::_id_A732( "custom_qte_complete_return_success", "custom_qte_complete_return_fail" );
    _id_7DE8();
}

_id_7166( var_0, var_1, var_2 )
{
    if ( var_2 )
        self _meth_814D( "single anim", var_0, var_1, 0.2, 1.0 );
    else
        self _meth_810B( "single anim", var_0, var_1, 0.2, 1.0 );
}

_id_717C( var_0, var_1, var_2 )
{
    if ( var_2 )
        self _meth_814D( "single anim", var_0, var_1, 0.2, 1.0 );
    else
        self _meth_810B( "single anim", var_0, var_1, 0.2, 1.0 );
}

_id_70B3( var_0, var_1, var_2 )
{
    if ( self == level.player._id_2981._id_7E82 )
        _id_717C( var_0, var_1, var_2 );
    else
        _id_7166( var_0, var_1, var_2 );
}

_id_92FC()
{
    level.player endon( "death" );
    var_0 = undefined;

    if ( isdefined( level.player._id_2981._id_08ED ) && level.player._id_2981._id_08ED.size > 0 )
        var_0 = level.player._id_2981._id_08ED[0] _id_0321::_id_4417( level.player._id_2981._id_77F3 );
    else
        var_0 = level.player._id_2981._id_7E82 _id_0321::_id_4417( level.player._id_2981._id_77F3 );

    var_1 = _func_065( var_0 );
    var_2 = var_1 * 1000;
    var_2 = var_2 + gettime();
    var_3 = 1.0;

    if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
        var_3 = ( var_2 - 100 ) / var_2;

    if ( level.player._id_2981._id_7814 == "qte_button_loop_anim" )
    {
        level.player._id_2981._id_780B thread _id_5ED6( level.player._id_2981._id_77F3, level.player._id_2981._id_0BC5, "stop_anim_loop", level.player._id_2981._id_5EDD * 1000 );

        if ( level.player._id_2981._id_5CA7 )
            _id_2163( gettime() + level.player._id_2981._id_5EDD * 1000, level.player._id_2981._id_5EDD );
        else
        {
            thread _id_2163( gettime() + level.player._id_2981._id_5EDD * 1000, level.player._id_2981._id_5EDD );
            common_scripts\utility::_id_3C9F( "flag_CustomQTE_reversal_finished" );
        }

        level.player._id_2981._id_780B notify( "stop_anim_loop" );
    }
    else if ( level.player._id_2981._id_7814 == "qte_button_mash" )
    {
        level.player._id_2981._id_780B thread _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_77F3 );
        thread _id_3096( var_2, var_1 );
        common_scripts\utility::_id_3C9F( "flag_CustomQTE_reversal_finished" );
    }
    else if ( level.player._id_2981._id_7814 == "qte_button_single_anim" )
    {
        level.player._id_2981._id_780B thread _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_77F3 );

        if ( level.player._id_2981._id_5CA7 )
            _id_2163( var_2, var_1 );
        else
        {
            thread _id_2163( var_2, var_1 );
            common_scripts\utility::_id_3C9F( "flag_CustomQTE_reversal_finished" );
        }
    }
    else if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
    {
        level.player._id_2981._id_780B thread _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_77F3, undefined, undefined, undefined, undefined, var_3 );

        if ( level.player._id_2981._id_5CA7 )
            _id_2163( var_2, var_1, var_3 );
        else
        {
            thread _id_2163( var_2, var_1, var_3 );
            common_scripts\utility::_id_3C9F( "flag_CustomQTE_reversal_finished" );
        }
    }

    if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
        level.player _meth_82FF( "ui_custom_qte_enabled", 0 );

    var_4 = 0;

    if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) || getdvarint( "qte_debug_always_success", 0 ) == 1 )
    {
        common_scripts\utility::_id_3C7B( "flag_CustomQTE_success" );

        if ( isdefined( level.player._id_2981._id_7810 ) && !common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
            thread _id_94D9();

        var_4 = 1;
    }
    else
    {
        if ( isdefined( level.player._id_2981._id_77FC ) && !common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
            thread _id_39E2();

        var_4 = 0;
    }

    if ( level.player._id_2981._id_7814 == "qte_button_mash" || ( !level.player._id_2981._id_5CA7 || !var_4 ) || getdvarint( "qte_debug_always_success", 0 ) == 1 )
        _id_7187( var_4 );

    return var_4;
}

_id_7187( var_0 )
{
    if ( level.player._id_2981._id_7814 != "qte_button_needle_thread" )
        _func_327( &"result_qte_mash", 2, level.player._id_2981._id_7815, var_0 );
}

_id_3096( var_0, var_1 )
{
    level.player endon( "death" );
    var_2 = undefined;

    if ( isdefined( level.player._id_2981._id_A1EB ) && level.player._id_2981._id_A1EB )
        var_2 = level common_scripts\utility::_id_A74D( "qte_start", var_1 );

    if ( isdefined( var_2 ) && var_2 == "timeout" )
    {
        if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
            common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

        return;
    }
    else
    {
        _id_52E8();

        foreach ( var_4 in level.player._id_2981._id_08ED )
        {
            if ( !var_4 _id_0321::_id_4B52( level.player._id_2981._id_77F3 ) )
            {

            }

            var_5 = var_4 _id_0321::_id_4417( level.player._id_2981._id_77F3 );
            var_6 = undefined;

            if ( isdefined( level.player._id_2981._id_5F1C ) && var_4 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
            {
                var_6 = var_4 _id_0321::_id_4417( level.player._id_2981._id_5F1C );
                continue;
            }

            if ( isdefined( level.player._id_2981._id_5F1C ) && !var_4 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
            {

            }
        }

        if ( !level.player._id_2981._id_7E82 _id_0321::_id_4B52( level.player._id_2981._id_77F3 ) )
        {

        }

        var_8 = level.player._id_2981._id_7E82 _id_0321::_id_4417( level.player._id_2981._id_77F3 );
        var_9 = undefined;

        if ( isdefined( level.player._id_2981._id_5F1C ) && level.player._id_2981._id_7E82 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
            var_9 = level.player._id_2981._id_7E82 _id_0321::_id_4417( level.player._id_2981._id_5F1C );
        else if ( isdefined( level.player._id_2981._id_5F1C ) && !level.player._id_2981._id_7E82 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
        {

        }

        if ( isdefined( var_9 ) )
        {
            level.player._id_2981._id_7E82 _id_70B3( var_8, 0.5, 0 );
            level.player._id_2981._id_7E82 _id_70B3( var_9, 0.5, 0 );
        }
        else
            level.player._id_2981._id_7E82 _id_70B3( var_8, 1.0, 0 );

        var_10 = 0.2;
        var_11 = 0.6;
        var_12 = 1;
        var_13 = 0.05;
        var_14 = 0.05;
        var_15 = _id_5540( level.player._id_2981._id_1DCC );
        var_16 = var_15;
        var_17 = [ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ];
        var_18 = 0;
        var_19 = 0;
        var_20 = 2300.0;
        var_21 = 0.0;
        var_22 = 0;
        var_23 = 0.0;
        var_24 = 0.0;
        var_25 = undefined;
        var_26 = 0;
        setdvar( "qte_started", 0 );
        _func_032( "ui_qte_pulse_speed", 512 );

        for (;;)
        {
            waitframe();
            _id_2190();
            var_27 = gettime();
            var_28 = getdvarint( "qte_started" ) == 1 || level.player._id_2981._id_0CB3;

            if ( !isdefined( var_25 ) && var_28 )
                var_25 = gettime();

            if ( !var_26 )
            {
                if ( var_28 )
                {
                    var_26 = 1;
                    _func_327( &"qte_button_stable", 2, level.player._id_2981._id_7815, 1 );
                }
                else
                    _func_327( &"qte_button_stable", 2, level.player._id_2981._id_7815, 0 );
            }

            foreach ( var_4 in level.player._id_2981._id_08ED )
            {
                if ( _func_0C1( var_4 ) )
                {
                    if ( !isalive( var_4 ) )
                    {
                        if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
                            common_scripts\utility::flag_set( "flag_CustomQTE_actor_died_during" );

                        break;
                    }
                }
            }

            if ( var_27 >= var_0 || common_scripts\utility::_id_3C77( "flag_CustomQTE_early_fail" ) || common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
            {
                if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
                    common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

                if ( var_24 >= 350.0 || common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
                {
                    if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) )
                        common_scripts\utility::flag_set( "flag_CustomQTE_success" );
                }

                return;
            }
            else
            {
                if ( _id_5540( level.player._id_2981._id_1DCC ) )
                    var_15 = 1;
                else
                    var_15 = 0;

                if ( var_16 == 0 && var_15 == 1 )
                {
                    level.player notify( "custom_qte_button_pressed" );
                    var_17[var_18] = 1;
                }
                else
                    var_17[var_18] = 0;

                var_19 = 0;

                for ( var_31 = 0; var_31 < 20; var_31++ )
                {
                    if ( var_17[var_31] == 1 )
                        var_19++;
                }

                var_18++;

                if ( var_18 == 20 )
                    var_18 = 0;

                if ( getdvarint( "qte_debug_button_mash", 0 ) == 1 )
                    _func_18C( var_19 );

                if ( !level.player._id_2981._id_5CA7 && var_19 >= level.player._id_2981._id_7611 )
                {
                    if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
                        common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

                    if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) )
                        common_scripts\utility::flag_set( "flag_CustomQTE_success" );

                    return;
                }

                if ( var_19 >= level.player._id_2981._id_7611 )
                {
                    _func_032( "ui_qte_pulse_speed", 256 );

                    if ( !var_22 )
                    {
                        if ( isdefined( var_25 ) )
                        {
                            var_22 = 1;

                            if ( var_27 - var_25 > var_20 && var_0 - var_25 - var_20 > 0 )
                                var_21 = var_0 - var_25 - var_20;
                            else
                                var_21 = var_0 - var_27;

                            var_23 = 360000.0 / ( 20 * var_21 );
                        }
                    }

                    var_24 = var_24 + var_23;
                    _func_327( &"qte_button_add_timer_delta", 3, level.player._id_2981._id_7815, var_23, 100 );

                    foreach ( var_4 in level.player._id_2981._id_08ED )
                    {
                        if ( !var_4 _id_0321::_id_4B52( level.player._id_2981._id_77F3 ) )
                        {

                        }

                        var_5 = var_4 _id_0321::_id_4417( level.player._id_2981._id_77F3 );
                        var_6 = undefined;

                        if ( isdefined( level.player._id_2981._id_5F1C ) && var_4 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
                            var_6 = var_4 _id_0321::_id_4417( level.player._id_2981._id_5F1C );

                        if ( isdefined( var_6 ) )
                        {
                            var_4 _id_70B3( var_5, 0.95, 0 );
                            var_4 _id_70B3( var_6, 0.05, 0 );
                            continue;
                        }

                        var_4 _id_70B3( var_5, 1.0, 0 );
                    }

                    if ( isdefined( var_9 ) )
                    {
                        level.player._id_2981._id_7E82 _id_70B3( var_8, 0.95, 0 );
                        level.player._id_2981._id_7E82 _id_70B3( var_9, 0.05, 0 );
                    }
                    else
                        level.player._id_2981._id_7E82 _id_70B3( var_8, 1.0, 0 );
                }
                else
                {
                    _func_032( "ui_qte_pulse_speed", 512 );
                    var_24 = var_24 - var_23;

                    if ( var_24 < 0.0 )
                        var_24 = 0.0;

                    _func_327( &"qte_button_set_timer_angle", 3, level.player._id_2981._id_7815, var_24, 100 );
                    var_34 = var_19 / level.player._id_2981._id_7611;

                    if ( var_34 == 0 )
                        var_34 = 0.05;

                    foreach ( var_4 in level.player._id_2981._id_08ED )
                    {
                        if ( !var_4 _id_0321::_id_4B52( level.player._id_2981._id_77F3 ) )
                        {

                        }

                        var_5 = var_4 _id_0321::_id_4417( level.player._id_2981._id_77F3 );
                        var_6 = undefined;

                        if ( isdefined( level.player._id_2981._id_5F1C ) && var_4 _id_0321::_id_4B52( level.player._id_2981._id_5F1C ) )
                            var_6 = var_4 _id_0321::_id_4417( level.player._id_2981._id_5F1C );

                        if ( isdefined( var_6 ) )
                        {
                            var_4 _id_70B3( var_5, var_34, 0 );
                            var_4 _id_70B3( var_6, 1.0 - var_34, 0 );
                            continue;
                        }

                        var_4 _id_70B3( var_5, 1.0, 0 );
                    }

                    if ( isdefined( var_9 ) )
                    {
                        level.player._id_2981._id_7E82 _id_70B3( var_8, var_34, 0 );
                        level.player._id_2981._id_7E82 _id_70B3( var_9, 1.0 - var_34, 0 );
                    }
                    else
                        level.player._id_2981._id_7E82 _id_70B3( var_8, 1.0, 0 );
                }
            }

            var_16 = var_15;
        }
    }
}

_id_1DD1()
{
    var_0 = self _meth_8341();
    var_1 = var_0;
    var_2 = [ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ];
    var_3 = 0;

    for (;;)
    {
        if ( self _meth_8341() )
            var_0 = 1;
        else
            var_0 = 0;

        if ( var_1 == 0 && var_0 == 1 )
            var_2[var_3] = 1;
        else
            var_2[var_3] = 0;

        var_4 = 0;

        for ( var_5 = 0; var_5 < 20; var_5++ )
        {
            if ( var_2[var_5] == 1 )
                var_4++;
        }

        var_3++;

        if ( var_3 == 20 )
            var_3 = 0;

        _func_18C( var_4 );
        var_1 = var_0;
        waitframe();
    }
}

_id_5540( var_0 )
{
    var_1 = 0;

    if ( var_0 == "+activate" )
        var_1 = level.player _id_02FA::_id_7DCA();
    else if ( var_0 == "+gostand" )
        var_1 = level.player _id_02FA::_id_7DC3();
    else if ( var_0 == "+stance" )
        var_1 = level.player _id_02FA::_id_7DC0();
    else if ( var_0 == "+weapnext" )
        var_1 = level.player _id_02FA::_id_7DC8();
    else if ( var_0 == "+attack" )
        var_1 = level.player _id_02FA::_id_7DBE();
    else if ( var_0 == "+ads" )
        var_1 = level.player _id_02FA::_id_7DBD();
    else if ( var_0 == "+frag" )
        var_1 = level.player _id_02FA::_id_7DC2();
    else if ( var_0 == "+smoke" )
        var_1 = level.player _id_02FA::_id_7DC5();
    else if ( var_0 == "+melee" )
        var_1 = level.player _id_02FA::_id_7DC4();
    else if ( var_0 == "+holdbreath" )
        var_1 = level.player _id_02FA::_id_7DC7();
    else if ( var_0 == "+actionslot1" )
        var_1 = isdefined( level.player.actionslot1_pressed_time ) && gettime() - level.player.actionslot1_pressed_time <= 50;
    else if ( var_0 == "+actionslot2" )
        var_1 = isdefined( level.player.actionslot2_pressed_time ) && gettime() - level.player.actionslot2_pressed_time <= 50;
    else if ( var_0 == "+actionslot3" )
        var_1 = isdefined( level.player.actionslot3_pressed_time ) && gettime() - level.player.actionslot3_pressed_time <= 50;
    else if ( var_0 == "+actionslot4" )
        var_1 = isdefined( level.player.actionslot4_pressed_time ) && gettime() - level.player.actionslot4_pressed_time <= 50;

    return var_1;
}

_id_5ED6( var_0, var_1, var_2, var_3 )
{
    self endon( var_2 );
    var_4 = gettime();
    var_5 = var_4 + var_3;

    while ( var_4 <= var_5 )
    {
        var_4 = gettime();
        _id_0293::_id_0E6E( var_1, var_0 );
    }
}

_id_94D9( var_0 )
{
    if ( isdefined( level.player._id_2981._id_0BC5 ) )
    {
        foreach ( var_2 in level.player._id_2981._id_0BC5 )
        {
            if ( !var_2 _id_0321::_id_4B52( level.player._id_2981._id_7810 ) )
            {

            }
        }
    }

    level.player._id_2981._id_780B _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_7810 );
    level notify( "custom_qte_complete_return_success" );
}

_id_39E2( var_0 )
{
    if ( isdefined( level.player._id_2981._id_0BC5 ) )
    {
        foreach ( var_2 in level.player._id_2981._id_0BC5 )
        {
            if ( !var_2 _id_0321::_id_4B52( level.player._id_2981._id_77FC ) )
            {

            }
        }
    }

    level.player._id_2981._id_780B _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_77FC );
    level notify( "custom_qte_complete_return_fail" );
}

_id_7DE8()
{
    level.player._id_2981._id_5248 = 0;

    if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
    {
        level.player _meth_85C6();

        if ( level.player._id_2981._id_7C83 )
            level.player._id_2981._id_37D1 delete();
    }

    if ( !level.player._id_2981._id_A24F )
    {
        level.player _meth_8057();
        var_0 = _func_082( level.player.origin, 16.0 );
        level.player setorigin( ( level.player.origin[0], level.player.origin[1], var_0[2] ) );
        level.player _id_02FA::_id_898A();
        level.player._id_2981._id_7E82 delete();
    }
}

_id_215F()
{
    level endon( "flag_CustomQTE_reversal_finished" );
    _func_0C8( "5104", 0 );

    for (;;)
    {
        if ( getdvarint( "5104" ) != 0 )
            level notify( "qte_in_success_range" );

        waitframe();
    }
}

_id_2163( var_0, var_1, var_2 )
{
    level.player endon( "death" );
    var_3 = undefined;
    var_4 = undefined;

    if ( !isdefined( var_2 ) )
        var_2 = 1.0;

    if ( isdefined( level.player._id_2981._id_A1EB ) && level.player._id_2981._id_A1EB )
        var_3 = level common_scripts\utility::_id_A74D( "qte_start", var_1 );

    if ( isdefined( var_3 ) && var_3 == "timeout" )
    {
        if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
            common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

        return;
    }
    else
    {
        var_5 = 0.2;
        var_6 = 0.6;
        var_7 = 1;
        var_8 = 0.05;
        var_9 = 0.05;
        _func_0C8( "530", 0 );
        _id_52E8();

        if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
            childthread _id_215F();

        for (;;)
        {
            if ( !isdefined( var_4 ) && level.player._id_2981._id_7814 == "qte_button_needle_thread" )
            {
                var_10 = level.player._id_2981._id_37D1 gettagorigin( level.player._id_2981._id_37C9 );
                var_4 = level.player _meth_8404( var_10, getdvarfloat( "cg_fov", 65 ) );

                if ( !isdefined( var_4 ) )
                {
                    waitframe();
                    continue;
                }

                var_11 = _func_0A7( level.player._id_2981._id_6644 ) * level.player._id_2981._id_6645;
                var_12 = _func_0A6( -1.0 * level.player._id_2981._id_6644 ) * level.player._id_2981._id_6645;
                var_13 = getdvarint( "4817", 1 );
                var_14 = 640;

                if ( var_13 )
                    var_14 = 853.3;

                var_15 = 480;
                _func_0C8( "2739", ( var_4[0] + var_11 + var_14 / 2 ) / var_14 );
                _func_0C8( "5219", ( var_4[1] + var_12 + var_15 / 2 ) / var_15 );
                _func_0C8( "3920", level.player._id_2981._id_1DDA );
                level.player _meth_82FF( "ui_custom_qte_enabled", 1 );
            }

            var_16 = gettime();
            var_17 = 1;
            var_18 = 1;

            if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
            {
                var_18 = 0;
                var_17 = 0;

                if ( getdvarint( "530", 1 ) )
                {
                    level.player _meth_82FF( "ui_custom_qte_enabled", 0 );
                    var_17 = 1;
                    var_18 = 1;
                }
            }
            else
                var_17 = _id_5540( level.player._id_2981._id_1DCC );

            foreach ( var_20 in level.player._id_2981._id_08ED )
            {
                if ( _func_0C1( var_20 ) )
                {
                    if ( !isalive( var_20 ) )
                    {
                        if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
                            common_scripts\utility::flag_set( "flag_CustomQTE_actor_died_during" );

                        break;
                    }
                }
            }

            if ( var_17 && var_18 || common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
            {
                if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
                    common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

                if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) )
                {
                    common_scripts\utility::flag_set( "flag_CustomQTE_success" );

                    if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
                        level notify( "qte_in_success_range" );

                    if ( level.player._id_2981._id_5CA7 )
                        _id_7187( 1 );
                }

                level notify( "custom_qte_succeed_passed" );

                if ( !level.player._id_2981._id_5CA7 )
                    return;
            }

            if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
            {
                if ( !level.player._id_2981._id_5EEB && var_16 > var_0 - 50 )
                    level.player _meth_82FF( "ui_custom_qte_enabled", 0 );
            }

            if ( level.player._id_2981._id_5EEB )
            {
                if ( common_scripts\utility::_id_3C77( "flag_CustomQTE_success" ) || common_scripts\utility::_id_3C77( "flag_CustomQTE_early_fail" ) || common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
                {
                    if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
                        common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

                    return;
                }
                else if ( var_16 > var_0 )
                {
                    level.player._id_2981._id_780B thread _id_0293::_id_0E6E( level.player._id_2981._id_0BC5, level.player._id_2981._id_77F3, undefined, undefined, undefined, undefined, var_2 );
                    var_0 = var_1 * 1000 + var_16;
                }
            }
            else if ( var_16 > var_0 || common_scripts\utility::_id_3C77( "flag_CustomQTE_early_fail" ) || common_scripts\utility::_id_3C77( "flag_CustomQTE_actor_died_during" ) )
            {
                if ( !common_scripts\utility::_id_3C77( "flag_CustomQTE_reversal_finished" ) )
                    common_scripts\utility::flag_set( "flag_CustomQTE_reversal_finished" );

                return;
            }

            waitframe();
        }
    }
}

_id_77FA( var_0 )
{
    switch ( var_0 )
    {
        case "+activate":
        case "activate":
        case "usereload":
        case "reload":
        case "use":
        case "x":
            return "+activate";
        case "+gostand":
        case "gostand":
        case "jump":
        case "a":
            return "+gostand";
        case "+weapnext":
        case "weapnext":
        case "y":
            return "+weapnext";
        case "+stance":
        case "stance":
        case "crouch":
        case "b":
            return "+stance";
        case "+melee":
        case "rs":
        case "melee":
            return "+melee";
        case "holdbreath":
        case "+holdbreath":
        case "breath":
        case "ls":
        case "sprint":
            return "+holdbreath";
        case "r2":
        case "attack":
        case "rt":
        case "+attack":
            return "+attack";
        case "grenade":
        case "+frag":
        case "frag":
        case "rb":
        case "r1":
            return "+frag";
        case "+ads":
        case "ads":
        case "l1":
        case "lt":
            return "+ads";
        case "+smoke":
        case "flash":
        case "smoke":
        case "l2":
        case "lb":
        case "flashbang":
            return "+smoke";
        case "+actionslot1":
        case "+actionslot 1":
        case "up":
            return "+actionslot1";
        case "+actionslot2":
        case "+actionslot 2":
        case "down":
            return "+actionslot2";
        case "+actionslot3":
        case "+actionslot 3":
        case "left":
            return "+actionslot3";
        case "+actionslot4":
        case "+actionslot 4":
        case "right":
            return "+actionslot4";
        default:
            break;
    }

    return "+activate";
}

_id_6FB5()
{
    var_0 = [ "+activate", "+gostand", "+weapnext", "+stance", "+melee", "+holdbreath", "+attack", "+ads", "+frag", "+smoke" ];
    return var_0[randomint( var_0.size )];
}

_id_2190()
{
    if ( isdefined( level.player._id_2981._id_5248 ) && level.player._id_2981._id_5248 )
    {
        if ( _func_078() && ( !isdefined( level.player._id_2981._id_7C28 ) || !level.player._id_2981._id_7C28 ) )
        {
            level.player._id_2981._id_7C28 = 1;
            _id_52E8();
        }
        else if ( !_func_078() )
            level.player._id_2981._id_7C28 = 0;
    }
    else
        _id_52E8();
}

_id_52E8()
{
    level.player._id_2981._id_5248 = 1;
    level.player._id_2981._id_1DCC = level.player._id_2981._id_1DDA;
    level.player._id_2981._id_1DCD = "ls";
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;

    if ( level.player._id_2981._id_7814 != "qte_button_needle_thread" )
    {
        if ( isdefined( level.player._id_2981._id_37D2 ) )
        {
            if ( isdefined( level.player._id_2981._id_37D0 ) && level.player._id_2981._id_37D2 _meth_8445( level.player._id_2981._id_37D0 ) != -1 )
                var_4 = level.player._id_2981._id_37D2 gettagorigin( level.player._id_2981._id_37D0 );
            else
                var_4 = level.player._id_2981._id_37D2.origin;
        }
    }

    if ( level.player._id_2981._id_7814 == "qte_button_needle_thread" )
        var_5 = level.player._id_2981._id_37D1 gettagorigin( level.player._id_2981._id_37C9 );

    if ( isdefined( var_4 ) )
        var_0 = level.player _meth_8404( var_4, getdvarfloat( "cg_fov", 65 ) );

    if ( isdefined( var_5 ) )
        var_1 = level.player _meth_8404( var_5, getdvarfloat( "cg_fov", 65 ) );

    if ( level.player._id_2981._id_7814 != "qte_button_needle_thread" )
    {
        if ( isdefined( level.player._id_2981._id_37D2 ) )
        {
            var_6 = 0;

            if ( level.player._id_2981._id_7814 == "qte_button_mash" )
                var_6 = 1;

            if ( isdefined( level.player._id_2981._id_37D0 ) && level.player._id_2981._id_37D2 _meth_8445( level.player._id_2981._id_37D0 ) != -1 )
                level.player._id_2981._id_37D2 _id_4DA3( level.player._id_2981._id_1DCC, level.player._id_2981._id_37D2, level.player._id_2981._id_37D0, 1, var_6 );
            else
                level.player._id_2981._id_37D2 _id_4DA3( level.player._id_2981._id_1DCC, level.player._id_2981._id_37D2, "TAG_ORIGIN", 1, var_6 );
        }
    }
    else if ( isdefined( level.player._id_2981._id_37D1 ) )
    {
        var_6 = 0;

        if ( isdefined( level.player._id_2981._id_37C9 ) && level.player._id_2981._id_37D1 _meth_8445( level.player._id_2981._id_37C9 ) != -1 )
            level.player._id_2981._id_37D1 _id_4DA3( level.player._id_2981._id_1DCC, level.player._id_2981._id_37D1, level.player._id_2981._id_37C9, 0, var_6 );
        else
            level.player._id_2981._id_37D1 _id_4DA3( level.player._id_2981._id_1DCC, level.player._id_2981._id_37D1, "TAG_ORIGIN", 0, var_6 );
    }
}

_id_4DA3( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_4DA2( var_0, var_1, var_2, var_3, var_4 );
}

_id_4DA2( var_0, var_1, var_2, var_3, var_4 )
{
    _func_327( &"init_qte_button", 6, level.player._id_2981._id_7815, var_0, var_1, var_2, var_3, var_4 );
}

_id_43AF()
{
    if ( !isdefined( level._id_7815 ) )
        level._id_7815 = 1;
    else
        level._id_7815++;

    return level._id_7815;
}

_id_42E0()
{
    return common_scripts\utility::random( [ "activate", "weapnext", "gostand", "stance" ] );
}
