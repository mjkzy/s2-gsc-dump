// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_7BD2();
    _id_5C22();
}

_id_5C22()
{
    thread _id_5C18();
}

_id_5C18()
{
    wait 0.5;
}

_id_7BD2()
{
    _id_0378::_id_8DC7( "start_hub_music", ::_id_922A );
    _id_0378::_id_8DC7( "truck_grp_a_moving", ::_id_4A87 );
    _id_0378::_id_8DC7( "truck_grp_b_moving", ::_id_4A88 );
    _id_0378::_id_8DC7( "truck_load", ::_id_9DE7 );
    _id_0378::_id_8DC7( "truck_unload", ::_id_9DEF );
    _id_0378::_id_8DC7( "theater_cinematic_started", ::_id_4A76 );
    _id_0378::_id_8DC7( "theater_cinematic_stopped", ::_id_4A77 );
    _id_0378::_id_8DC7( "ks_carepackage_firstImpact", ::_id_1FF7 );
    _id_0378::_id_8DC7( "res_bomber_flyby_start", ::resistance_bomber_flyby );
    _id_0378::_id_8DC7( "aud_timer_tag_take_bomb", ::timer_tag_take_bomb );
    _id_0378::_id_8DC7( "aud_timer_tag_give_bomb", ::timer_tag_give_bomb );
    _id_0378::_id_8DC7( "aud_timer_tag_fireworks", ::timer_tag_fireworks );
}

_id_922A()
{
    var_0 = self;
    var_0 _meth_8626( "mp_hub_allies_postmatch_mus_mix" );
    var_0 thread _id_483B();
    var_0 thread _id_9216();
}

_id_1FF7()
{
    var_0 = self;
    _id_0380::_id_6844( "mp_hub_crpkg_imp_allies", undefined, self );
}

_id_4A87()
{
    var_0 = self;
    var_1 = _id_0380::_id_6846( "mp_hub_allies_truck_engine_lp_dist", undefined, var_0 );
}

_id_4A88( var_0, var_1 )
{
    var_2 = _id_0380::_id_6846( "mp_hub_allies_truck_engine_lp", undefined, var_0 );
    var_3 = _id_0380::_id_6846( "mp_hub_allies_truck_engine_lp", undefined, var_1 );
}

_id_9DE7()
{
    var_0 = self;
    var_1 = _id_0380::_id_6846( "mp_hub_qm_load_box_truck", undefined, var_0 );
}

_id_9DEF()
{
    var_0 = self;
    var_1 = _id_0380::_id_6846( "mp_hub_qm_unload_box_truck", undefined, var_0 );
}

_id_4A76()
{
    var_0 = self;
    var_0 _meth_8626( "duck_background_sfx" );
}

_id_4A77()
{
    var_0 = self;
    var_0 _meth_8627( "duck_background_sfx" );
}

_id_9216()
{
    self endon( "disconnect" );
    self endon( "death" );
    wait 1;
    var_0 = self;
    _id_0380::_id_2889( "emt_mp_hub_allies_projector_lp", var_0, ( -1579, 1589, 20 ) );
}

_id_483B()
{
    self endon( "disconnect" );
    self endon( "death" );
    wait 1;
    var_0 = self;
    var_1 = _func_35D( "mp_hub_mus_1" );
    var_2 = _func_35D( "mp_hub_mus_2" );
    var_3 = _func_35D( "mp_hub_mus_3" );
    var_4 = _func_35D( "mp_hub_mus_4" );
    var_5 = 0;
    var_6 = 0;

    for (;;)
    {
        for ( var_5 = _func_0A4( 1, 5 ); var_5 == var_6; var_5 = _func_0A4( 1, 4 ) )
        {

        }

        var_6 = var_5;
        var_7 = common_scripts\utility::_id_9AAD( var_5 );
        var_8 = "mp_hub_mus_" + var_7;
        var_9 = _id_0380::_id_2889( var_8, var_0, ( -973, 3317, -245 ) );
        wait 1.5;

        if ( var_5 == 1 )
            wait( var_1 );
        else if ( var_5 == 2 )
            wait( var_2 );
        else if ( var_5 == 3 )
            wait( var_3 );
        else if ( var_5 == 4 )
            wait( var_4 );

        wait 1;
    }
}

resistance_bomber_flyby()
{
    var_0 = self;
    _id_0380::_id_6846( "mp_hub_resistance_bomber_flyby", undefined, var_0 );
    wait 5.0;
    var_1 = _id_0380::_id_6840( "mp_resistance_flyers_lp", undefined, 3.0, 1.0 );
    wait 10.0;

    if ( isdefined( var_1 ) )
    {
        _id_0380::_id_6850( var_1, 10.0 );
        var_1 = undefined;
    }
}

timer_tag_take_bomb()
{
    var_0 = self;
    _id_0380::_id_2889( "mp_hub_timer_tag_bomb_take", undefined, var_0.origin );
}

timer_tag_give_bomb()
{
    var_0 = self;
    _id_0380::_id_2889( "mp_hub_timer_tag_bomb_give", undefined, var_0.origin );
}

timer_tag_fireworks()
{
    var_0 = self;
    _id_0380::_id_2889( "mp_hub_timer_tag_fireworks", undefined, var_0.origin );
}
