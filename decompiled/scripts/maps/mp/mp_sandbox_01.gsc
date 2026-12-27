// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_sandbox_01_precache::main();
    maps\createart\mp_sandbox_01_art::main();
    maps\mp\mp_sandbox_01_fx::main();
    _id_0483::main();
    maps\mp\mp_sandbox_01_lighting::main();
    maps\mp\mp_sandbox_01_aud::main();
    _id_0496::init();
    _id_0472::_id_8A2F( "compass_map_mp_sandbox_01" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_sandbox_01_osp";
    level._id_6C5E = "mp_sandbox_01_osp";
    level._id_3445 = "mp_sandbox_01_drone";
    level._id_343A = "mp_sandbox_01_drone";
    level._id_A853 = "mp_sandbox_01_warbird";
    level._id_A852 = "mp_sandbox_01_warbird";
    level._id_47CD = "mp_sandbox_01_glide1";
    level._id_47CE = "mp_sandbox_01_glide2";
    setdvarifuninitialized( "spv_sandbox_magnifying_glass", 1 );
    setdvarifuninitialized( "spv_sandbox_player_army_men", 1 );
    setdvarifuninitialized( "spv_sandbox_prop_army_men", 1 );
    setdvarifuninitialized( "spv_sandbox_butcher", 1 );
    setdvarifuninitialized( "spv_sandbox_butcher_dance", 1 );
    setdvarifuninitialized( "spv_sandbox_baseball", 1 );
    level thread sandboxcustomstreakheight();
    level thread onplayerconnect();
    level thread preparemagnifyingglass();

    if ( getdvarint( "spv_sandbox_butcher", 1 ) == 1 )
        level thread summongiant();

    if ( getdvarint( "spv_sandbox_baseball", 1 ) == 1 )
        level thread summongiantbaseballplayers();

    if ( getdvarint( "spv_sandbox_prop_army_men", 1 ) == 0 )
        level thread removeproparmymen();

    level thread waterdamagethink();
    _func_142( "artillery_sandbox_rumble" );
}

sandboxcustomstreakheight()
{
    if ( !isdefined( level._id_0B99 ) )
        level._id_0B99 = spawnstruct();

    level._id_0B99._id_906E = 2200;
}

onplayerconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_7682 = ::_id_7417;
        var_0 thread _id_6BA4();
    }
}

waterdamagethink()
{
    level endon( "game_ended" );
    var_0 = _func_18E( "water_damage_trigger", "targetname" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( isdefined( var_1 ) && isplayer( var_1 ) )
        {
            var_1 _meth_8059( 10, var_1.origin + anglestoforward( var_1.angles ) * 5, undefined, var_0, "MOD_TRIGGER_HURT" );
            wait 0.15;
        }
    }
}

_id_6BA4()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( getdvarint( "spv_sandbox_player_army_men", 1 ) == 1 )
    {
        for (;;)
        {
            self waittill( "applyLoadout" );

            if ( level.gametype == "infect" && self.team == "axis" )
                continue;

            var_0 = [ 0, 0, 0, 0, 0, 0, 0 ];
            var_1 = 143363;
            var_2 = 143394;
            var_3 = 490;
            var_4 = 491;

            if ( self.team == "allies" || level.gametype == "dm" || level.gametype == "gun" )
                var_0 = [ var_1, var_3, var_1, var_1, var_1, var_1 ];
            else
                var_0 = [ var_2, var_4, var_2, var_2, var_2, var_2 ];

            self._id_267E = var_0;
            self _meth_84C7( var_0, undefined, 1, 0 );
        }
    }
}

removeproparmymen()
{
    var_0 = getentarray( "armyman_prop", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 delete();
}

_id_7417( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( level.butcherlaughing ) )
    {
        if ( isdefined( var_2 ) && isplayer( var_2 ) && isdefined( var_5 ) && var_5 == "magnifying_glass_mp" )
            playsoundatpos( level.butchervoorigin, "butcher_laugh" );

        level thread butcherlaughing();
    }
}

butcherlaughing()
{
    level.butcherlaughing = 1;
    wait 3;
    level.butcherlaughing = undefined;
}

preparemagnifyingglass()
{
    level.magnifyingglass = _func_18E( "magnifying_glass_01", "targetname" );
    level.defaultglassorigin = level.magnifyingglass.origin;
    level.defaultglassangles = level.magnifyingglass.angles;
    level._effect["mp_sandbox_magnifying_glass_fire"] = loadfx( "vfx/map/mp_sandbox/mp_sandbox_magnifying_glass_fire" );
    level._effect["mp_sandbox_impact_angle"] = loadfx( "vfx/map/mp_sandbox/mp_sandbox_impact_angle" );
    level._effect["mp_sandbox_spotlight"] = loadfx( "vfx/map/mp_sandbox/mp_sandbox_spotlight" );
    level thread constructburnpaths();
}

constructburnpaths()
{
    level.burnpaths = [];

    for ( var_0 = 0; var_0 < 2; var_0++ )
    {
        var_1 = "burn_path_0" + ( var_0 + 1 );
        var_2 = common_scripts\utility::_id_46B5( var_1, "targetname" );
        level.burnpaths[var_0] = spawnstruct();
        level.burnpaths[var_0]._id_6EB7 = [];
        level.burnpaths[var_0]._id_6EB7[0] = var_2;

        for ( var_3 = 1; isdefined( var_2.target ); var_3++ )
        {
            var_2 = common_scripts\utility::_id_46B5( var_2.target, "targetname" );
            level.burnpaths[var_0]._id_6EB7[var_3] = var_2;
        }

        level.burnpaths[var_0].secondspernode = 40 / var_3;
        level.burnpaths[var_0].numnodes = var_3;
    }
}

summongiant()
{
    wait 1;
    var_0 = common_scripts\utility::_id_46B5( "giant_01", "targetname" );
    var_1 = spawn( "script_model", var_0.origin + ( -300, 0, 0 ) );
    var_1.angles = var_0.angles;
    var_1 setmodel( "eng_m_quarter_sandbox" );
    var_2 = spawn( "script_model", var_0.origin + ( -300, 0, 0 ) );
    var_2 setmodel( "mp_head_boehmer_sandbox" );
    var_2 _meth_8055( var_1, "J_SpineUpper", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1.butcherhead = var_2;
    level.butchervoorigin = var_1.origin + ( -1200, 0, 1400 );
    level thread setupmagnifyingglasskillcam( var_1 );
    level thread butcheranimationloop( var_1 );
    level thread notetrackearthquakes( var_1 );
}

playbutcheranimation( var_0, var_1 )
{
    var_0 _meth_8276( var_1, "animNotify", 0, 0.65 );
    var_0.butcherhead _meth_8276( var_1, "animNotify", 0, 0.65 );
}

setupmagnifyingglasskillcam( var_0 )
{
    var_1 = spawn( "script_model", ( 2450, -75, 1881 ) );
    var_1.angles = ( 27.47, 171.91, 0 );
    var_1 setmodel( "tag_origin" );
    var_1 _meth_80B1();
    var_1 _meth_834D( "script_entity" );
    var_0._id_5A2C = var_1;
    var_1 thread cleanupmagnifyingglasskillcam();
}

cleanupmagnifyingglasskillcam()
{
    level waittill( "game_ended" );
    self delete();
}

magnifyingglasssequence( var_0 )
{
    playsoundatpos( level.butchervoorigin, "butcher_targetPractice" );
    playbutcheranimation( var_0, "mp_sandbox_giant_magnifying_glass_in" );
    level thread grabmagnifyingglass( var_0 );
    var_0 waittillmatch( "animNotify", "end" );
    playbutcheranimation( var_0, "mp_sandbox_giant_magnifying_glass_loop" );
    level thread activateflame( var_0 );
    level waittill( "FlamePathComplete" );
    playbutcheranimation( var_0, "mp_sandbox_giant_magnifying_glass_out" );
    level notify( "CleanupFlameVFX" );
    level notify( "CleanupSpotlightVFX" );
    level thread dropmagnifyingglass( var_0 );
    var_0 waittillmatch( "animNotify", "end" );
}

grabmagnifyingglass( var_0 )
{
    var_0 waittillmatch( "animNotify", "magnifying_glass_pickup" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 setmodel( "tag_origin" );
    var_1 _meth_80B1();
    var_2 = _func_2A8( common_scripts\utility::_id_44F5( "mp_sandbox_spotlight" ), var_1, "tag_origin" );
    var_1.spotlightvfx = var_2;
    var_1 _meth_8055( level.magnifyingglass, "tag_fx", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0.spotlightstruct = var_1;
    level.magnifyingglass _meth_8055( var_0, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    level thread cleanupspotlightvfx( var_1 );
}

dropmagnifyingglass( var_0 )
{
    var_0 waittillmatch( "animNotify", "magnifying_glass_drop" );
    level.magnifyingglass _meth_8057();
    level.magnifyingglass.origin = level.defaultglassorigin;
    level.magnifyingglass.angles = level.defaultglassangles;
}

cleanupspotlightvfx( var_0 )
{
    level endon( "game_ended" );
    level waittill( "CleanupSpotlightVFX" );
    _func_149( common_scripts\utility::_id_44F5( "mp_sandbox_spotlight" ), var_0, "tag_origin" );
    waitframe();
    var_0.spotlightvfx delete();
    var_0 delete();
}

activateflame( var_0 )
{
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 setmodel( "tag_origin" );
    var_1 _meth_80B1();
    var_2 = spawn( "script_model", ( 0, 0, 0 ) );
    var_2 setmodel( "tag_origin" );
    var_2 _meth_80B1();
    var_1.flamevfx = _func_2A8( common_scripts\utility::_id_44F5( "mp_sandbox_magnifying_glass_fire" ), var_1, "tag_origin" );
    _func_14C( var_1.flamevfx );
    var_2.beamvfx = _func_2A8( common_scripts\utility::_id_44F5( "mp_sandbox_impact_angle" ), var_2, "tag_origin" );
    _func_14C( var_2.beamvfx );
    _func_14C( var_0.spotlightstruct.spotlightvfx );
    level thread burnpath( var_1, var_2 );
    level thread flamedamageloop( var_1, var_0 );
    level thread delayedfiresfx( var_1 );
    level thread cleanupflamevfx( var_1, var_2 );
}

cleanupflamevfx( var_0, var_1 )
{
    level endon( "game_ended" );
    level waittill( "CleanupFlameVFX" );
    var_0.flamevfx delete();
    var_0 _meth_8614();
    var_0 notify( "DeactivateFlame" );
    _func_149( common_scripts\utility::_id_44F5( "mp_sandbox_impact_angle" ), var_1, "tag_origin" );
    waitframe();
    var_1.beamvfx delete();
    var_0 delete();
    var_1 delete();
}

burnpath( var_0, var_1 )
{
    var_2 = _func_0A4( 0, 2 );
    var_3 = level.burnpaths[var_2].secondspernode;
    var_0.origin = level.burnpaths[var_2]._id_6EB7[0].origin;
    var_4 = common_scripts\utility::_id_46B5( "beam_angle_guide", "targetname" );

    for ( var_5 = 1; var_5 < level.burnpaths[var_2].numnodes; var_5++ )
    {
        var_0 _meth_82B1( level.burnpaths[var_2]._id_6EB7[var_5].origin, var_3, 0, 0 );
        var_1 _meth_82B1( level.burnpaths[var_2]._id_6EB7[var_5].origin, var_3, 0, 0 );
        var_6 = ( 0, 0, 150 );
        var_7 = vectornormalize( var_4.origin + var_6 - var_1.origin );
        var_8 = vectortoangles( var_7 );
        var_1 _meth_82B8( var_8, var_3, 0, 0 );
        wait( var_3 );
    }

    level notify( "FlamePathComplete" );
}

flamedamageloop( var_0, var_1 )
{
    level endon( "game_ended" );
    var_0 endon( "DeactivateFlame" );

    for (;;)
    {
        if ( isdefined( level.players ) )
        {
            foreach ( var_3 in level.players )
            {
                if ( distance( var_3.origin, var_0.origin ) < 75 )
                    var_3 _meth_8059( 35, var_0.origin, var_1, undefined, "MOD_BURNED", "magnifying_glass_mp" );
            }
        }

        waitframe();
    }
}

delayedfiresfx( var_0 )
{
    waitframe();
    var_0 _meth_861D( "magnifying_glass_fire_lrg" );
}

notetrackearthquakes( var_0 )
{
    level endon( "game_ended" );

    for (;;)
    {
        var_0 waittillmatch( "animNotify", "butcher_earthquake" );
        _func_17F( 0.3, 1, ( 1250, 165, 875 ), 550 );
        _func_1BB( "artillery_sandbox_rumble", ( 1250, 165, 875 ) );
    }
}

gamemodemagnifyingglasscycle()
{
    if ( getdvarint( "spv_sandbox_magnifying_glass", 1 ) == 0 )
        return -1;

    switch ( level.gametype )
    {
        case "blades":
        case "demo":
        case "relic":
        case "ball":
        case "ctf":
        case "undead":
        case "hp":
        case "dom":
        case "conf":
        case "war":
        case "gun":
        case "dm":
            return 3;
        case "prop":
        case "sr":
        case "sd":
        case "infect":
            return -1;
        default:
            return 3;
    }
}

butcheranimationloop( var_0 )
{
    level endon( "game_ended" );
    var_1 = 0;
    var_2 = gamemodemagnifyingglasscycle();

    for (;;)
    {
        var_1++;
        playbutcheranimation( var_0, "mp_sandbox_sitting_in" );
        var_0 waittillmatch( "animNotify", "end" );
        var_3 = _func_0A4( 3, 5 );

        for ( var_4 = 0; var_4 < var_3; var_4++ )
        {
            playbutcheranimation( var_0, "mp_sandbox_sitting_loop" );
            var_0 waittillmatch( "animNotify", "end" );
        }

        if ( var_2 != -1 )
        {
            if ( var_1 % var_2 == 0 )
                level magnifyingglasssequence( var_0 );
        }

        playbutcheranimation( var_0, "mp_sandbox_sitting_out" );
        var_0 waittillmatch( "animNotify", "end" );

        if ( _func_0A5( 0.0, 1.0 ) < 0.1 )
        {
            if ( _func_0A5( 0.0, 1.0 ) < 0.1 )
            {
                if ( _func_0A5( 0.0, 1.0 ) < 0.5 && getdvarint( "spv_sandbox_butcher_dance", 1 ) == 1 )
                {
                    playbutcheranimation( var_0, "mp_sandbox_butthead_dance_loop" );
                    var_0 waittillmatch( "animNotify", "end" );
                }
                else
                {
                    playbutcheranimation( var_0, "mp_sandbox_charleston_helicopter" );
                    var_0 waittillmatch( "animNotify", "end" );
                }
            }
            else
            {
                var_5 = _func_0A4( 1, 4 );

                if ( var_5 == 1 )
                {
                    playbutcheranimation( var_0, "mp_sandbox_jumpingjacks_in" );
                    var_0 waittillmatch( "animNotify", "end" );
                    playbutcheranimation( var_0, "mp_sandbox_jumpingjacks_loop" );
                    var_0 waittillmatch( "animNotify", "end" );
                    playbutcheranimation( var_0, "mp_sandbox_jumpingjacks_out" );
                    var_0 waittillmatch( "animNotify", "end" );
                }
                else if ( var_5 == 2 )
                {
                    playbutcheranimation( var_0, "mp_sandbox_highkick" );
                    var_0 waittillmatch( "animNotify", "end" );
                }
                else
                {
                    playbutcheranimation( var_0, "mp_sandbox_back_flip" );
                    var_0 waittillmatch( "animNotify", "end" );
                }
            }
        }

        var_5 = _func_0A4( 1, 7 );

        if ( var_5 == 1 )
        {
            playbutcheranimation( var_0, "mp_sandbox_bicep_flex" );
            var_0 waittillmatch( "animNotify", "end" );
            continue;
        }

        if ( var_5 == 2 )
        {
            playbutcheranimation( var_0, "mp_sandbox_clap_cheer" );
            var_0 waittillmatch( "animNotify", "end" );
            continue;
        }

        if ( var_5 == 3 )
        {
            playbutcheranimation( var_0, "mp_sandbox_kneelncry_loop" );
            var_0 waittillmatch( "animNotify", "end" );
            continue;
        }

        if ( var_5 == 4 )
        {
            playbutcheranimation( var_0, "mp_sandbox_sit_squat" );
            var_0 waittillmatch( "animNotify", "end" );
            continue;
        }

        if ( var_5 == 5 )
        {
            playbutcheranimation( var_0, "mp_sandbox_slitthroat" );
            var_0 waittillmatch( "animNotify", "end" );
            continue;
        }

        if ( var_5 == 6 )
        {
            playbutcheranimation( var_0, "mp_sandbox_raise_the_roof" );
            var_0 waittillmatch( "animNotify", "end" );
        }
    }
}

summongiantbaseballplayers()
{
    wait 1;
    var_0 = ( -4500, -1500, 600 );
    var_1 = ( -4325, 9900, 600 );
    var_2 = ( 0, 180, 0 );
    var_3 = spawn( "script_model", var_0 );
    var_3 setmodel( "eng_m_quarter_org1_sandbox" );
    var_4 = spawn( "script_model", ( 0, 0, 0 ) );
    var_4 setmodel( "mp_head_habhab_r1c2s2_sandbox" );
    var_4 _meth_8055( var_3, "J_SpineUpper", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_5 = spawn( "script_model", var_1 );
    var_5 setmodel( "eng_m_quarter_org1_sandbox" );
    var_6 = spawn( "script_model", ( 0, 0, 0 ) );
    var_6 setmodel( "mp_head_clark_r1c2_sandbox" );
    var_6 _meth_8055( var_5, "J_SpineUpper", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_7 = spawn( "script_model", var_0 );
    var_7 setmodel( "mp_sandbox_baseball_glove_01" );
    var_7 _meth_8055( var_3, "tag_weapon_left", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_8 = spawn( "script_model", var_0 );
    var_8 setmodel( "mp_sandbox_baseball_glove_01" );
    var_8 _meth_8055( var_5, "tag_weapon_left", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_9 = spawn( "script_model", ( 0, 0, 0 ) );
    var_9 setmodel( "mp_sandbox_baseball_01" );
    var_9 _meth_8055( var_3, "tag_inhand", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_7 _meth_8276( "mp_sandbox_baseball_guy1_glove" );
    var_8 _meth_8276( "mp_sandbox_baseball_guy2_glove" );
    var_9 _meth_8276( "mp_sandbox_baseball" );
    var_3 _meth_8495( "mp_sandbox_baseball_guy1", var_0, var_2 );
    var_4 _meth_8495( "mp_sandbox_baseball_guy1", var_0, var_2 );
    var_5 _meth_8495( "mp_sandbox_baseball_guy2", var_1, var_2 );
    var_6 _meth_8495( "mp_sandbox_baseball_guy2", var_1, var_2 );
}
