// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level thread _id_04F3::_id_533A();
    level thread objectivecountdownmusic();
    level._id_0777["tank_sherman"] = 7.0;
    level._id_0777["plane_stuka"] = 130.0;
    level._warvehicledopplerscale["tank_sherman"] = 120.0;
    level._warvehicledopplerscale["plane_stuka"] = 24.0;
    level.onhostagedoorbeginuse = ::onhostagedoorbeginuse;
    level.onhostagedoorenduse = ::onhostagedoorenduse;
    level.onhostagebeginuse = ::onhostagebeginuse;
    level.onhostageenduse = ::onhostageenduse;
    level.ondestructionaddobject = ::ondestructionaddobject;
    level.ondestructiondamagecallback = ::ondestructiondamagecallback;
    level.ondestructiblerepairuse = ::ondestructiblerepairuse;
    level thread tankescortsounds();
}

objectivecountdownmusic()
{
    level endon( "game_ended" );
    _id_04F3::_id_A785();
    waittillframeend;
    var_0 = _id_02EF::randomarrayelement( [ "default", "epic", "urban_02a", "urban_02b" ] );
    _id_04F3::raidmusicsetcountdown( var_0 );

    for (;;)
    {
        level waittill( "objectiveComplete", var_1 );

        switch ( var_1 )
        {
            default:
                break;
            case "hostage_b":
            case "hostage_a":
                break;
            case "rescue":
            case "tram_fill":
                var_2 = _id_02EF::randomarrayelement( [ "action_05", "default", "epic", "urban_02a" ] );
                _id_04F3::raidmusicsetcountdown( var_2 );
                break;
            case "destroy":
                var_2 = _id_02EF::randomarrayelement( [ "action_05", "default", "urban_02a" ] );
                _id_04F3::raidmusicsetcountdown( var_2 );
                break;
            case "escort":
                break;
        }
    }
}

footstepnotetrack( var_0 )
{
    var_1 = self.origin;
    var_2 = undefined;
    var_3 = 0;
    var_4 = 0;

    if ( common_scripts\utility::_id_9467( var_0, "footstep_left" ) )
    {
        var_2 = _func_36D( var_0, "footstep_left_" );
        var_1 = self gettagorigin( "J_Ankle_LE" );
        var_3 = 1;
    }
    else if ( common_scripts\utility::_id_9467( var_0, "footstep_right" ) )
    {
        var_2 = _func_36D( var_0, "footstep_right_" );
        var_1 = self gettagorigin( "J_Ankle_RI" );
        var_3 = 0;
    }

    if ( !isdefined( var_2 ) )
        return;

    switch ( var_2 )
    {
        case "large":
            var_4 = 1;
        case "step":
        case "small":
            var_4 = 0;
        default:
            _id_02EF::_id_7FF8( var_3, var_4 );
            break;
        case "land":
            _id_04F3::_id_79CB( "step_land_hv_dirt", var_1 );
            common_scripts\utility::_id_2CB4( 0.1, _id_04F3::_id_79CF, "gear_rattle_crouch_drop", self );
            break;
        case "scuff":
        case "scrape":
            _id_04F3::_id_79CB( "step_scrape_dirt", var_1 );
            break;
    }

    common_scripts\utility::_id_2CB4( 0.2, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
}

_id_54E4()
{
    var_0 = self;
    var_1 = 3.0;
    var_2 = 6.0;
    var_3 = 0.22387211;
    var_4 = 1.0 - var_3;
    var_5 = 14.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {

    }
}

introvignettealliesplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.2;

    switch ( var_0 )
    {
        case 1:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_01", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_02", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_02", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_03", var_2 );
            break;
        case 4:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_03", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_04", var_2 );
            break;
        case 5:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_04", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_05", var_2 );
            break;
        case 6:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_05", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_06", var_2 );
            break;
        case 7:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_06", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_07", var_2 );
            break;
        case 8:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_07", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_08", var_2 );
            level waittill( "allies_intro_cleanup" );
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_allies_08", 6 );
            break;
        default:
    }
}

outrovignettealliesplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.2;

    switch ( var_0 )
    {
        case 1:
            var_1 _id_02F2::_id_8A9D( "mp_war_outro_allies_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_01", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_01", var_2 );
            break;
        case 4:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_allies_01", var_2 );
            break;
        default:
    }
}

_id_54E5()
{
    var_0 = self;
    var_1 = 3.0;
    var_2 = 6.0;
    var_3 = 0.22387211;
    var_4 = 1.0 - var_3;
    var_5 = 25.0;
    var_6 = 1.0;

    if ( isdefined( level._id_54D0["allies"] ) == 1 && isdefined( level._id_54D0["allies"].starttime ) == 1 )
    {

    }
}

introvignetteaxisplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.2;

    switch ( var_0 )
    {
        case 1:
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_01", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_02", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_02", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_03", var_2 );
            break;
        case 4:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_03", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_04", var_2 );
            break;
        case 5:
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_04", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_intro_axis_05", var_2 );
            level waittill( "axis_vingnette_end" );
            var_1 _id_02F2::_id_8A9F( "mp_war_intro_axis_05", 6 );
            break;
        default:
    }
}

outrovignetteaxisplayercameramix( var_0 )
{
    var_1 = self;
    var_2 = 0.2;

    switch ( var_0 )
    {
        case 1:
            var_1 _id_02F2::_id_8A9D( "mp_war_outro_axis_01", var_2 );
            break;
        case 2:
            var_1 _id_02F2::_id_8A9F( "mp_war_outro_axis_01", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_outro_axis_02", var_2 );
            break;
        case 3:
            var_1 _id_02F2::_id_8A9F( "mp_war_outro_axis_02", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_outro_axis_03", var_2 );
            break;
        case 4:
            var_1 _id_02F2::_id_8A9F( "mp_war_outro_axis_03", var_2 );
            var_1 _id_02F2::_id_8A9D( "mp_war_outro_axis_04", var_2 );
            level waittill( "axis_outro_cleanup" );
            var_1 _id_02F2::_id_8A9F( "mp_war_outro_axis_04", 6 );
            break;
        default:
    }
}

outrovignetteaxisexplos()
{
    wait 0.75;
    _id_04F3::_id_79CB( "stuka_bomb_incoming", ( -2645, 3057, 767 ) );
    wait 0.75;
    _id_04F3::_id_79CB( "axis_win_explo_filler", ( -2645, 3057, 767 ) );
    wait 0.75;
    _id_04F3::_id_79CB( "stuka_bomb_explo", ( -2645, 3057, 767 ) );
}

onhostagedoorbeginuse( var_0, var_1 )
{
    var_2 = var_0._id_982D["visuals"][0];

    if ( isdefined( self._id_A238 ) == 0 && isdefined( var_2 ) == 1 )
        self._id_A238 = _id_04F3::_id_79CF( "ob1_allies_lock_pick_lp", var_2, "J_Handle" );
}

onhostagedoorenduse( var_0, var_1 )
{
    if ( isdefined( self._id_A238 ) == 1 )
    {
        _id_04F3::_id_79D0( self._id_A238, 0.1 );
        self._id_A238 = undefined;
    }

    if ( isdefined( self.doorunlocked ) == 1 && self.doorunlocked == 1 )
    {
        wait 0.1;
        _id_04F3::raidmusiconteam( "attackers", "stinger_pos", "stinger_neg" );
    }
}

onhostagebeginuse( var_0 )
{
    var_1 = self.hostagevisual.bodymodel;

    if ( isdefined( self._id_A238 ) == 0 && isdefined( var_1 ) == 1 )
        self._id_A238 = _id_04F3::_id_79CF( "ob1_allies_rope_untie", var_1, "J_MainRoot" );
}

onhostageenduse( var_0, var_1 )
{
    waitframe();

    if ( isdefined( self.hostageused ) && self.hostageused == 1 )
    {
        if ( level.raidhostagecount > 0 )
        {
            wait 0.1;
            _id_04F3::raidmusiconteam( "attackers", "stinger_pos", "stinger_neg" );
        }

        var_2 = self.hostagevisual.bodymodel;
        var_3 = var_2.model;
        var_4 = getsubstr( var_2.model, 23, 24 );

        if ( isdefined( var_2 ) == 1 && isdefined( var_3 ) == 1 )
        {
            wait 2.9;

            switch ( var_4 )
            {
                case "f":
                    _id_04F3::_id_79CF( "ob1_rescue_female", var_2, "j_head" );
                    break;
                case "m":
                    _id_04F3::_id_79CF( "ob1_rescue_male", var_2, "j_head" );
                    break;
            }

            return;
        }
    }
    else if ( isdefined( self._id_A238 ) == 1 )
    {
        _id_04F3::_id_79D0( self._id_A238, 0.1 );
        self._id_A238 = undefined;
    }
}

ondestructionaddobject( var_0 )
{
    var_1 = [];
    var_1["small"] = ( 0, 0, 8 );
    var_1["medium"] = ( 0, 0, 48 );
    var_1["large"] = ( 0, 0, 64 );
    ondestructionaddobjectwait();

    if ( isdefined( var_0 ) == 1 && _func_279( var_0 ) == 0 && isdefined( var_0.ambientsoundlp ) == 0 )
    {
        var_2 = var_0._id_6E56["size"];
        var_3 = "ob2_comm_amb_sml_lp";
        var_4 = var_0.origin;
        var_5 = isdefined( var_0._id_6E56["sndcluster"] );
        var_6 = var_4[2] > 512.0;

        switch ( var_2 )
        {
            case "small":
            default:
                var_3 = "ob2_comm_amb_sml_lp";
                var_4 = var_4 + var_1["small"];
                break;
            case "medium":
                var_3 = "ob2_comm_amb_med_lp";
                var_4 = var_4 + var_1["medium"];
                break;
            case "large":
                var_3 = "ob2_comm_amb_lrg_lp";
                var_4 = var_4 + var_1["large"];
                break;
        }

        var_0.ambientsoundlp = _id_02F0::_id_8012( "clientsnd", var_3, var_4 );
        var_0.ambientsoundstage = var_0._id_3F7C;

        if ( isdefined( var_0.ambientsoundlp ) == 1 && var_5 == 1 )
        {
            var_7 = 0.70794576;
            var_0.ambientsoundlp _id_02EF::_id_8AAF( var_7, 0.0 );
        }
    }
}

ondestructionaddobjectwait()
{
    if ( !isdefined( level.ondestructionaddobjectplays ) )
        level.ondestructionaddobjectplays = 0;

    for (;;)
    {
        level thread ondestructionaddobjectclearcount();

        if ( level.ondestructionaddobjectplays < 3 )
        {
            level.ondestructionaddobjectplays++;
            return;
        }

        waitframe();
    }
}

ondestructionaddobjectclearcount()
{
    level notify( "onDestructionAddObjectClearCount" );
    level endon( "onDestructionAddObjectClearCount" );
    waittillframeend;
    level.ondestructionaddobjectplays = 0;
}

ondestructiondamagecallback( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    _id_04F3::_id_79CB( "ob2_comm_bullet_hit", var_3 );

    if ( isplayer( var_5 ) == 1 )
        _id_04F3::_id_79CD( "mp_war_hit_destructible", var_5 );

    waitframe();
    var_6 = var_0._id_29DD.size - 1;
    var_7 = var_0._id_3F7C;

    if ( isdefined( var_0 ) == 1 && _func_279( var_0 ) == 0 && var_7 == var_6 && isdefined( var_0.ambientsoundlp ) == 1 )
    {
        var_0.ambientsoundlp _id_02EF::_id_8AAC( 0.5, 0.25 );
        _id_04F3::_id_79D0( var_0.ambientsoundlp, 0.25 );
        var_0.ambientsoundlp = undefined;
    }
    else if ( isdefined( var_0.ambientsoundlp ) == 1 && var_0.ambientsoundstage != var_7 )
    {
        if ( var_7 >= 0 )
        {
            var_8 = 1 + var_7;
            var_9 = 0.9438743 / var_8;
            var_0.ambientsoundlp _id_02EF::_id_8AAC( var_9, 0.5 );
        }
        else
            var_0.ambientsoundlp _id_02EF::_id_8AAC( 1.0, 0.5 );

        var_0.ambientsoundstage = var_0._id_3F7C;
    }
}

ondestructiblerepairuse( var_0 )
{
    if ( isdefined( var_0 ) == 1 && var_0 == 1 )
        ondestructionaddobject( self );
}

tankescortsounds()
{
    var_0 = ( -1104, 3232, 864 );
    level waittill( "runEscortObjective" );
    wait 13;
    _id_04F3::_id_79CB( "aachen_train_whistle_end_1", var_0 );
    level waittill( "escortVehicleReachedCheckpoint" );
    wait 2.0;
    _id_04F3::_id_79CB( "aachen_train_whistle_end_2", var_0 );
    level waittill( "escortVehicleReachedCheckpoint" );
    wait 2.0;
    _id_04F3::_id_79CB( "aachen_train_whistle_end_3", var_0 );
}
