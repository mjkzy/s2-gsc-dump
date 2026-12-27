// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8DF1()
{
    _id_278B();
    _id_7BCD();
    level._id_071D._id_2602 = [ [ "mute", 0 ], [ "slomo", 0 ], [ "deathsdoor", 0 ], [ "underwater", 0 ], [ "diveboat", 0 ], [ "bullet_metal_vehicle", 0 ], [ "bullet_whizby_glass", 0 ], [ "drag_sequence", 0 ], [ "finale_handgun", 0 ] ];
}

_id_7BCD()
{
    level._id_80D1["squelches"]["plt"]["on"] = "squelch_on_plt";
    level._id_80D1["squelches"]["plt"]["off"] = "squelch_off_plt";
    level._id_80D1["squelches"]["hqr"]["on"] = "squelch_on_hqr";
    level._id_80D1["squelches"]["hqr"]["off"] = "squelch_off_hqr";
    level._id_80D1["squelches"]["prophet"]["on"] = "squelch_on_prophet";
    level._id_80D1["squelches"]["prophet"]["off"] = "squelch_off_hqr";
    level._id_80D1["squelches"]["battle_commander"]["on"] = "squelch_on_plt";
    level._id_80D1["squelches"]["battle_commander"]["off"] = "squelch_off_hqr";
    level._id_80D1["squelches"]["cormack_sfa"]["on"] = "squelch_on_plt";
    level._id_80D1["squelches"]["cormack_sfa"]["off"] = "squelch_off_hqr";
}

_id_278B()
{
    level._id_071D._id_37EE["explo_shake_over_distance"] = [ [ 0.0, 1.0 ], [ 0.25, 0.65 ], [ 0.35, 0.5 ], [ 0.75, 0.2 ], [ 1.0, 0.1 ] ];
    level._id_071D._id_37EE["veh_crash_intensity_to_pitch"] = [ [ 0.0, 0.7 ], [ 0.1, 0.7 ], [ 0.5, 0.8 ], [ 0.9, 1.0 ], [ 1.0, 1.1 ] ];
    level._id_071D._id_37EE["veh_crash_vel_to_lfe_vol"] = [ [ 0.0, 0.0 ], [ 200, 0.05 ], [ 500, 0.25 ], [ 850, 0.35 ], [ 1000, 0.6 ] ];
}

_id_8D5C( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_0 + "_" + var_1 + "_" + var_2;

    if ( isdefined( var_4 ) )
        var_6 = _id_0359::_id_2D7B( var_5, var_4, undefined, undefined, undefined, undefined, var_3 );
    else
        var_6 = _id_0359::_id_2D7C( var_5, var_3 );

    return var_6;
}

_id_51E8()
{
    level._id_071D._id_A2C0._id_9504 = [ "vehicle", "wood", "metal", "dirt" ];
}

_id_8DAF( var_0, var_1, var_2 )
{
    var_3 = var_0["vehicle"];
    var_4 = var_3 _id_8E91( var_0, var_1, var_2 );
    var_3 thread _id_8E8E( var_4 );
}

_id_8E91( var_0, var_1, var_2 )
{
    if ( !isdefined( self._id_1355 ) )
        self._id_1355 = spawnstruct();

    if ( !_func_0C0( var_1 ) )
        var_1 = [];

    self._id_1355._id_2ABC = _id_0359::_id_1225( 0, var_1["Debug"] );
    self._id_1355._id_A3F4 = _id_0359::_id_1225( "veh_impact", var_1["VehicleID"] );
    self._id_1355._id_77CD = _id_0359::_id_1225( 25, var_1["PV_MinVelocityThreshold"] );
    self._id_1355._id_77CC = _id_0359::_id_1225( 1000, var_1["PV_MaxVelocity"] );
    self._id_1355._id_77CE = _id_0359::_id_1225( 3, var_1["PV_NumVelocityRanges"] );
    self._id_1355._id_77CB = _id_0359::_id_1225( 250, var_1["PV_MaxSmlVelocity"] );
    self._id_1355._id_77CA = _id_0359::_id_1225( 900, var_1["PV_MaxMedVelocity"] );
    self._id_1355._id_77C9 = _id_0359::_id_1225( 1000, var_1["PV_MaxLrgVelocity"] );
    self._id_1355._id_6832 = _id_0359::_id_1225( 25, var_1["NPC_MinVelocityThreshold"] );
    self._id_1355._id_6831 = _id_0359::_id_1225( 800, var_1["NPC_MaxVelocity"] );
    self._id_1355._id_6833 = _id_0359::_id_1225( 3, var_1["NPC_NumVelocityRanges"] );
    self._id_1355._id_6830 = _id_0359::_id_1225( 100, var_1["NPC_MaxSmlVelocity"] );
    self._id_1355._id_682F = _id_0359::_id_1225( 400, var_1["NPC_MaxMedVelocity"] );
    self._id_1355._id_682E = _id_0359::_id_1225( 800, var_1["NPC_MaxLrgVelocity"] );
    self._id_1355._id_621B = _id_0359::_id_1225( 0.0, var_1["MinLFEVolumeThreshold"] );
    self._id_1355._id_3A1D = _id_0359::_id_1225( 2, var_1["FallVelMultiplier"] );
    self._id_1355._id_6222 = _id_0359::_id_1225( 250, var_1["MinTimeThreshold"] );
    self._id_1355._id_9A26 = _id_0359::_id_1225( 35, var_1["TireSkidProbability"] );
    self._id_1355._id_6080 = _id_0359::_id_1225( 6000, var_1["MaxDistanceThreshold"] );
    self._id_1355._id_60CB = _id_0359::_id_1225( 0.1, var_1["MedVolMin"] );
    self._id_1355._id_5F35 = _id_0359::_id_1225( 0.3, var_1["LrgVolMin"] );
    self._id_1355._id_672F = _id_0359::_id_1225( 0.0, var_1["NonPlayerImpVolReduction"] );

    if ( !isdefined( self._id_1355._id_76C2 ) )
        self._id_1355._id_76C2 = 0;

    if ( !isdefined( level._id_071D._id_A2C0 ) )
    {
        level._id_071D._id_A2C0 = spawnstruct();
        _id_51E8();
        level._id_071D._id_A2C0._id_5603 = 0;
        level._id_071D._id_A2C0._id_80DB = _id_0359::_id_1225( 1, var_1["ScrapeEnabled"] );
        level._id_071D._id_A2C0._id_80DD = _id_0359::_id_1225( 0.5, var_1["ScrapeSeperationTime"] );
        level._id_071D._id_A2C0._id_80DC = _id_0359::_id_1225( 0.5, var_1["ScrapeFadeOutTime"] );
        level._id_071D._id_A2C0._id_80DE = _id_0359::_id_1225( 0.05, var_1["ScrapeUpdateRate"] );
    }

    if ( var_0["surface"] == "none" )
        var_0["surface"] = "vehicle";

    var_3 = level._id_071D._id_A2C0._id_9504;

    if ( isdefined( var_2 ) )
        var_3 = var_2;

    if ( !_id_037F::_id_8D69( var_0["surface"], var_3 ) )
        var_0["surface"] = "default";

    return var_0;
}

_id_8E8E( var_0 )
{
    var_1 = self;
    var_2 = var_0["hit_entity"];
    var_3 = var_0["pos"];
    var_4 = var_0["impulse"];
    var_5 = var_0["relativeVel"];
    var_6 = var_0["surface"];
    var_7 = ( var_5[0], var_5[1], 0 );
    var_8 = length( var_7 );
    var_9 = _func_0AE( var_5[2] ) * self._id_1355._id_3A1D;
    var_10 = distance( var_3, level.player.origin );
    var_11 = gettime();
    var_12 = var_11 - self._id_1355._id_76C2;
    var_13 = undefined;
    var_14 = undefined;
    var_15 = 0;

    if ( isdefined( level.player._id_3401 ) )
    {
        var_13 = level.player._id_3401;

        if ( isdefined( var_2 ) && var_2 == var_13 || var_1 == var_13 )
        {
            var_14 = var_13;
            var_15 = 1;

            if ( level._id_071D._id_A2C0._id_5603 )
                thread _id_8E9B();
        }
    }

    if ( var_10 < self._id_1355._id_6080 && max( var_8, var_9 ) > self._id_1355._id_77CD )
    {
        var_8 = clamp( var_8, 0, self._id_1355._id_77CC );
        var_9 = clamp( var_9, 0, self._id_1355._id_77CC );
        var_16 = var_8;

        if ( var_9 > var_8 )
            var_16 = var_9;

        if ( var_15 )
        {
            var_17 = _id_8E96( var_16, self._id_1355._id_77CB, self._id_1355._id_77CA );
            var_18 = _id_8E97( var_16, self._id_1355._id_77CB, self._id_1355._id_77CA, self._id_1355._id_77C9 );
            var_19 = "PV-IMPACT";
        }
        else
        {
            var_17 = _id_8E96( var_16, self._id_1355._id_6830, self._id_1355._id_682F );
            var_18 = _id_8E97( var_16, self._id_1355._id_6830, self._id_1355._id_682F, self._id_1355._id_682E );
            var_19 = "NPC-IMPACT";

            if ( var_17 == "sml" )
                return;

            clamp( var_18, self._id_1355._id_672F, 1.0 );
            var_18 = var_18 - self._id_1355._id_672F;
        }

        if ( var_12 < self._id_1355._id_6222 )
        {
            if ( var_17 == "sml" )
                return;

            if ( !var_15 )
                return;
        }

        self._id_1355._id_76C2 = var_11;

        if ( var_15 )
        {
            if ( level._id_071D._id_A2C0._id_80DB )
            {
                if ( var_12 <= self._id_1355._id_6222 )
                {
                    level._id_071D._id_A2C0._id_80D9 = var_3;

                    if ( !level._id_071D._id_A2C0._id_5603 )
                        thread _id_8E9A( var_13 );
                    else
                        return;
                }
                else if ( level._id_071D._id_A2C0._id_5603 )
                    _id_8E9C();
            }
        }

        if ( isdefined( var_13 ) && var_1 != var_13 )
        {
            if ( randomint( 100 ) < self._id_1355._id_9A26 )
                _id_0359::_id_2D7C( "vehicle_tire_skid", var_3 );
        }

        var_20 = _id_0359::_id_2D78( var_18, level._id_071D._id_37EE["veh_crash_intensity_to_pitch"] );
        var_21 = _id_8D5C( self._id_1355._id_A3F4, var_6, var_17, var_3, var_14 );
        var_21 _meth_861B( var_18, 0.1 );

        if ( var_15 && var_17 != "sml" )
        {
            var_22 = _id_0359::_id_2D78( var_16, level._id_071D._id_37EE["veh_crash_vel_to_lfe_vol"] );

            if ( var_22 > self._id_1355._id_621B )
            {
                var_23 = _id_8D5C( self._id_1355._id_A3F4, var_6, "lfe", var_3 );
                var_23 _meth_861B( var_22, 0.1 );
            }
        }
    }
}

_id_8E96( var_0, var_1, var_2 )
{
    if ( var_0 <= var_1 )
        var_3 = "sml";
    else if ( var_0 <= var_2 )
        var_3 = "med";
    else
        var_3 = "lrg";

    return var_3;
}

_id_8E97( var_0, var_1, var_2, var_3 )
{
    if ( var_0 <= var_1 )
        var_4 = var_0 / var_1;
    else if ( var_0 <= self._id_1355._id_77CA )
    {
        var_4 = var_0 / var_2;

        if ( var_4 < self._id_1355._id_60CB )
            var_4 = self._id_1355._id_60CB;
    }
    else
    {
        var_4 = var_0 / var_3;

        if ( var_4 < self._id_1355._id_5F35 )
            var_4 = self._id_1355._id_5F35;
    }

    return var_4;
}

_id_8E9A( var_0 )
{
    level._id_071D._id_A2C0._id_5603 = 1;
    level endon( "aud_stop_vehicle_scraping" );

    while ( level._id_071D._id_A2C0._id_5603 )
    {
        if ( isdefined( var_0 ) )
        {
            var_1 = var_0.origin;

            if ( isdefined( level._id_071D._id_A2C0._id_80D9 ) )
                var_1 = level._id_071D._id_A2C0._id_80D9;

            var_2 = var_0._id_1355._id_A3F4 + "_scrape";
            var_3 = _id_0359::_id_2D7B( var_2, var_0, undefined, undefined, undefined, undefined, var_1 );

            if ( !isdefined( level._id_071D._id_A2C0._id_80DA ) )
                level._id_071D._id_A2C0._id_80DA = [];

            level._id_071D._id_A2C0._id_80DA[level._id_071D._id_A2C0._id_80DA.size] = var_3;
        }

        waitframe();
        wait( level._id_071D._id_A2C0._id_80DD );
    }
}

_id_8E9B()
{
    level notify( "aud_vehicle_collision_scrape_timer_reset" );
    level endon( "aud_vehicle_collision_scrape_timer_reset" );
    wait( level._id_071D._id_A2C0._id_80DE );
    waittillframeend;
    _id_8E9C();
}

_id_8E9C( var_0 )
{
    var_1 = level._id_071D._id_A2C0._id_80DC;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    level notify( "aud_stop_vehicle_scraping" );
    level._id_071D._id_A2C0._id_5603 = 0;

    if ( isdefined( level._id_071D._id_A2C0._id_80DA ) )
    {
        for ( var_2 = 0; var_2 < level._id_071D._id_A2C0._id_80DA.size; var_2++ )
        {
            if ( isdefined( level._id_071D._id_A2C0._id_80DA[var_2] ) )
            {
                var_3 = level._id_071D._id_A2C0._id_80DA[var_2];
                thread _id_0359::_id_121A( var_3, var_1 );
            }
        }

        level._id_071D._id_A2C0._id_80DA = undefined;
    }
}

_id_8E99( var_0, var_1, var_2, var_3 )
{
    if ( self._id_1355._id_2ABC )
    {
        if ( !isdefined( var_1 ) )
            var_1 = "-";

        if ( !isdefined( var_2 ) )
            var_2 = "-";

        if ( !isdefined( var_3 ) )
            var_3 = "-";

        if ( self._id_1355._id_6C75 )
        {
            if ( isdefined( var_0 ) )
            {

            }
        }
        else
        {

        }
    }
}

_id_8E98( var_0, var_1, var_2, var_3 )
{
    if ( self._id_1355._id_2ABC )
    {
        if ( !isdefined( var_0 ) )
            var_0 = "-";

        if ( !isdefined( var_1 ) )
            var_1 = "-";

        if ( !isdefined( var_2 ) )
            var_2 = "-";

        if ( !isdefined( var_3 ) )
            var_3 = "-";
    }
}

_id_8E95()
{
    _id_035B::_id_626C( "impact_system_solo" );
}

_id_8E92()
{
    _id_035B::_id_6270( "impact_system_solo" );
}

_id_8E93()
{
    if ( isdefined( self._id_1355._id_53BE ) )
        self._id_1355._id_6C75 = 1;
}

_id_8E94()
{
    if ( isdefined( self._id_1355._id_53BE ) )
        self._id_1355._id_6C75 = 0;
}

_id_38CC()
{

}

_id_8D15( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 1;
    var_7 = _id_0359::_id_1225( 7, var_1 );
    var_8 = _id_0359::_id_1225( 20, var_2 );
    var_9 = 0;
    var_10 = _id_0359::_id_1225( 3500, var_3 );
    var_11 = 15;
    var_12 = 60;
    var_13 = 60;
    var_14 = 180;
    var_15 = _id_0359::_id_1225( 250, var_4 );
    var_16 = _id_0359::_id_1225( 500, var_5 );
    var_17 = [ [ var_8 * 0.01, var_14 * 1.0 ], [ var_8 * 0.25, var_14 * 0.75 ], [ var_8 * 0.5, var_14 * 0.5 ], [ var_8 * 0.75, var_14 * 0.25 ] ];

    switch ( var_0 )
    {
        case "axis":
            var_9 = _func_0CB( "axis" );
            break;
        case "allies":
            var_9 = _func_0CB( "allies" );
            break;
        case "all":
            var_9 = _func_0CB( "axis", "allies" );
            break;
    }

    var_18 = 0;

    foreach ( var_20 in var_9 )
    {
        if ( isalive( var_20 ) )
        {
            var_21 = _func_0E1( level.player.origin, var_20.origin );

            if ( var_21 < var_10 )
                var_18++;
        }
    }

    var_23 = _func_22D( var_18, var_17 );
    var_24 = var_23 * 0.3;

    if ( var_24 < var_11 )
        var_24 = var_11;

    if ( var_23 < var_13 )
        var_23 = var_13;

    if ( var_18 >= var_7 )
        _func_33A( var_0, var_24, var_23, var_15, var_16 );
}

_id_8D37()
{
    if ( !isdefined( level._id_071D._id_380A ) )
    {
        level._id_071D._id_380A = spawnstruct();
        level._id_071D._id_380A._id_4F52 = spawnstruct();
        level._id_071D._id_380A._id_2ABB = _id_0374::_id_387B();
        _id_515A();
        setdvar( "snd_explosion_system_monitor", 0 );
        level._id_071D._id_380A._id_390F = 0;
        level._id_071D._id_380A._id_3910 = 0;
        level._id_071D._id_380A._id_3912 = 0;
        level._id_071D._id_380A._id_3911 = 0;
    }
}

_id_8D36( var_0, var_1 )
{
    if ( _func_031( var_0 ) )
    {
        var_2 = _id_0374::_id_387F( var_0, var_1 );
        _id_387E( var_2 );
    }
    else
        _id_387E( var_0, var_1 );
}

_id_3882()
{
    var_0 = undefined;
    return var_0;
}

_id_387E( var_0, var_1 )
{
    var_2 = _id_3879( var_0, var_1 );

    if ( isdefined( var_2 ) )
        thread _id_387D( var_2 );
}

_id_3879( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        var_0._id_7584 = var_1;
    else if ( isdefined( self ) && _func_296( self.origin ) && !isdefined( var_1 ) )
        var_0._id_7584 = self.origin;

    if ( 3000 < distance( level.player.origin, var_0._id_7584 ) )
        return undefined;

    if ( !isdefined( level._id_071D._id_0D22 ) )
        _id_515A();

    if ( !isdefined( var_0._id_3921 ) )
    {
        var_0._id_3921 = level._id_071D._id_0D22["exp_generic_explo_shot"];

        if ( !isdefined( var_0._id_3922 ) )
            var_0._id_3922 = "exp_generic_explo_tail";
    }

    if ( isdefined( var_0._id_34C4 ) )
    {
        if ( isdefined( var_0._id_34C5 ) )
            var_0._id_34C5 = max( var_0._id_34C5, 0 );
        else
            var_0._id_34C5 = 1000;
    }

    if ( isdefined( var_0._id_391F ) )
        var_0._id_391F = max( var_0._id_391F, 0 );
    else
        var_0._id_391F = 50;

    if ( isdefined( var_0._id_8ACC ) )
        var_0._id_8ACC = max( var_0._id_8ACC, 0 );

    if ( !isdefined( var_0._id_8ACE ) )
        var_0._id_8ACE = level._id_071D._id_37EE["explo_shake_over_distance"];

    if ( isdefined( var_0._id_8ACD ) )
        var_0._id_8ACD = max( var_0._id_8ACD, 0 );
    else
        var_0._id_8ACD = 0.5;

    if ( isdefined( var_0._id_487F ) )
    {
        if ( isdefined( var_0._id_4880 ) )
            var_0._id_4880 = max( var_0._id_4880, 0 );
        else
            var_0._id_4880 = 500;
    }

    return var_0;
}

_id_387A( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = anglestoforward( var_0.angles );
    var_5 = var_1 - var_0.origin;
    var_6 = vectordot( var_4, var_5 );

    if ( isdefined( var_2 ) )
    {
        var_3 = var_2;

        if ( var_2 > 90 )
            var_2 = 90;

        if ( var_3 < 0 )
            var_3 = 0;
    }

    return var_6 > var_3;
}

_id_387D( var_0 )
{
    var_1 = var_0._id_7584;
    var_2 = var_0._id_393C;
    var_3 = var_0._id_50E4;
    var_4 = var_0._id_90EC;
    var_5 = var_0._id_3921;
    var_6 = var_0._id_34C4;
    var_7 = var_0._id_34C5;
    var_8 = var_0._id_391F;
    var_9 = var_0._id_3922;
    var_10 = var_0._id_8ACC;
    var_11 = var_0._id_8ACE;
    var_12 = var_0._id_8ACD;
    var_13 = var_0._id_391E;
    var_14 = var_0._id_487F;
    var_15 = var_0._id_4880;
    var_16 = distance( level.player.origin, var_1 );

    if ( isdefined( var_4 ) && var_4 == 1 )
    {
        var_17 = var_16 * 0.00008333333;
        wait( var_17 );
    }

    if ( isdefined( var_2 ) )
    {
        if ( isdefined( var_3 ) )
            _id_0380::_id_2889( var_3, undefined, var_1 );

        common_scripts\_exploder::exploder( var_2 );
    }

    var_18 = randomint( var_5.size );
    var_19 = var_5[var_18];
    var_20 = var_19[0];
    var_21 = _id_0380::_id_6842( var_20, undefined, var_1 );
    thread _id_3883( var_21 );

    if ( isdefined( var_6 ) )
    {
        if ( var_16 < var_7 )
            _id_0380::_id_2889( var_6, undefined, var_1 );
    }

    var_22 = var_19[1];

    if ( isdefined( var_22 ) )
    {
        if ( _id_0359::_id_1285( var_8 ) )
            wait( var_22 );
    }

    if ( isdefined( var_9 ) )
        _id_0380::_id_2889( var_9, undefined, var_1 );

    if ( isdefined( var_10 ) )
    {
        if ( var_16 < var_10 )
        {
            var_23 = var_16 / var_10;
            var_24 = _id_0359::_id_2D78( var_23, var_11 );
            _func_17F( var_24, var_12, level.player.origin, var_10 );
        }
    }

    if ( isdefined( var_13 ) )
        _id_0380::_id_2889( var_13, undefined, var_1 );
    else
    {
        var_25 = bullettrace( var_0._id_7584, var_0._id_7584 + ( 0, 0, -1000 ), 0 );
        var_26 = var_25["surfacetype"];

        if ( isdefined( var_26 ) )
        {
            var_27 = _id_0374::_id_3880( var_26 );
            _id_0380::_id_2889( var_27, undefined, var_1 );
        }
    }

    if ( isdefined( var_14 ) && var_16 < var_15 )
        _id_0380::_id_2889( var_14, undefined, var_1 );
}

_id_387C()
{

}

_id_3883( var_0, var_1 )
{
    var_2 = var_0.origin;
    var_3 = 800;
    var_4 = 1750;
    var_5 = 2500;
    level._id_071D._id_380A._id_390F++;
    var_6 = distance( level.player.origin, var_2 );

    if ( var_6 < var_3 )
    {
        level._id_071D._id_380A._id_3910++;

        if ( isdefined( var_0 ) )
            var_0 waittill( "sounddone" );

        level._id_071D._id_380A._id_3910--;
    }
    else if ( var_6 > var_3 && var_6 < var_5 )
    {
        level._id_071D._id_380A._id_3912++;

        if ( isdefined( var_0 ) )
            var_0 waittill( "sounddone" );

        level._id_071D._id_380A._id_3912--;
    }
    else
    {
        level._id_071D._id_380A._id_3911++;

        if ( isdefined( var_0 ) )
            var_0 waittill( "sounddone" );

        level._id_071D._id_380A._id_3911--;
    }

    level._id_071D._id_380A._id_390F--;
}

_id_3881()
{

}

_id_515A()
{
    level._id_071D._id_0D22["exp_generic_explo_shot"] = [ [ "exp_generic_explo_shot_01", 0.13 ], [ "exp_generic_explo_shot_02", 0.25 ], [ "exp_generic_explo_shot_03", 0.12 ], [ "exp_generic_explo_shot_04", 0.17 ], [ "exp_generic_explo_shot_05", 0.16 ], [ "exp_generic_explo_shot_06", 0.14 ], [ "exp_generic_explo_shot_07", 0.11 ], [ "exp_generic_explo_shot_08", 0.21 ], [ "exp_generic_explo_shot_09", 0.16 ], [ "exp_generic_explo_shot_10", 0.22 ], [ "exp_generic_explo_shot_11", 0.13 ], [ "exp_generic_explo_shot_12", 0.15 ], [ "exp_generic_explo_shot_13", 0.08 ], [ "exp_generic_explo_shot_14", 0.16 ], [ "exp_generic_explo_shot_16", 0.2 ], [ "exp_generic_explo_shot_17", 0.1 ], [ "exp_generic_explo_shot_18", 0.08 ], [ "exp_generic_explo_shot_19", 0.12 ], [ "exp_generic_explo_shot_20", 0.15 ], [ "exp_generic_explo_shot_21", 0.15 ], [ "exp_generic_explo_shot_22", 0.25 ] ];
}

_id_8D0D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    self endon( "death" );
    self endon( "deathspin" );
    self _meth_828D();

    if ( !isdefined( self._id_1355 ) )
        self._id_1355 = spawnstruct();

    self._id_1355._id_76BC = _id_8E6B( var_4 );
    self._id_1355._id_3D92 = 0;
    self._id_1355._id_3D91 = 0;
    self._id_1355._id_2A96 = 0;
    self._id_1355._id_0F3A = 1;
    self._id_1355._id_2AEC = var_10;

    if ( isdefined( var_5 ) )
        thread _id_8E67( var_5, var_10 );

    if ( isdefined( var_6 ) )
        thread _id_8E69( var_6, var_10 );

    self._id_1355._id_61AA = 5;

    if ( isdefined( var_7 ) )
        self._id_1355._id_61AA = var_7;

    self._id_1355._id_61A9 = 3;

    if ( isdefined( var_8 ) )
        self._id_1355._id_61A9 = var_8;

    var_12 = 0.05;

    if ( isdefined( var_9 ) )
        var_12 = var_9;

    if ( _func_0C0( var_1 ) )
    {
        foreach ( var_15, var_14 in var_1 )
            thread _id_8E6E( var_15, var_14, var_10 );
    }

    if ( _func_0C0( var_2 ) )
    {
        while ( isdefined( self ) )
        {
            var_16 = _id_8E6B( var_4 );

            for ( var_17 = 0; var_17 < var_2.size; var_17++ )
            {
                if ( var_16 < var_2[var_17] )
                {
                    if ( var_17 == 0 )
                    {
                        if ( self._id_1355._id_0F3A && self._id_1355._id_3D92 == 0 && self._id_1355._id_2A96 == 0 )
                        {
                            var_18 = _id_8E66( var_0, var_17, var_3, var_10 );

                            if ( isdefined( var_18 ) )
                                thread _id_8E6C( var_18, var_17 );
                        }
                        else if ( var_16 < self._id_1355._id_76BC )
                            self._id_1355._id_0F3A = 1;
                        else
                            self._id_1355._id_0F3A = 0;
                    }
                    else if ( var_16 > self._id_1355._id_76BC )
                    {
                        if ( self._id_1355._id_0F3A && self._id_1355._id_3D92 == 0 && self._id_1355._id_3D91 == 0 && self._id_1355._id_2A96 == 0 )
                        {
                            self._id_1355._id_0F3A = 0;
                            var_18 = _id_8E66( var_0, var_17, var_3, var_10 );

                            if ( isdefined( var_18 ) )
                                thread _id_8E6C( var_18, var_17 );
                        }
                    }
                    else
                        self._id_1355._id_0F3A = 1;

                    break;
                }
            }

            self._id_1355._id_76BC = var_16;
            wait( var_12 );
        }
    }
}

_id_8E6E( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "deathspin" );

    if ( !isdefined( self._id_1355._id_61B0 ) )
        self._id_1355._id_61B0 = 5;

    if ( var_0 == "min_postspawn_wait" )
        self._id_1355._id_61B0 = var_1;
    else
    {
        wait( var_1 );
        var_3 = 9;
        thread _id_8E6C( var_0, var_3 );
    }
}

_id_8E6B( var_0 )
{
    var_1 = 0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    if ( var_1 )
        var_2 = distance( self.origin, level.player.origin );
    else
        var_2 = _func_0E1( self.origin, level.player.origin );

    return var_2;
}

_id_8E66( var_0, var_1, var_2, var_3 )
{
    var_4 = 0;
    var_5 = self _meth_8289();
    var_6 = length( var_5 ) * 0.05681818;

    if ( var_6 > 5 )
    {
        if ( _func_0C0( var_2 ) )
        {
            var_7 = level.player _meth_833D();
            var_8 = var_5 - var_7;
            var_9 = length( var_8 ) * 0.05681818;

            for ( var_10 = 0; var_10 < var_2.size; var_10++ )
            {
                var_4 = var_10 + 1;

                if ( var_9 > var_2[var_10] )
                {
                    var_4 = var_10;
                    break;
                }
            }
        }

        if ( var_4 == 0 )
            var_11 = "fast";
        else if ( var_4 == 1 )
            var_11 = "med";
        else
            var_11 = "slow";

        if ( var_1 == 0 )
            var_12 = "close";
        else if ( var_1 == 1 )
            var_12 = "mid";
        else if ( var_1 == 2 )
            var_12 = "far";
        else
            return undefined;

        var_13 = var_0 + "_" + var_11 + "_" + var_12;

        if ( var_1 == 0 )
            self._id_1355._id_3D92 = 1;
        else
            self._id_1355._id_3D91 = 1;

        return var_13;
    }
    else
        return undefined;
}

_id_8E6C( var_0, var_1 )
{
    thread _id_8E6D( var_1 );
    var_2 = _id_0380::_id_6844( var_0, undefined, self );
    _id_037F::_id_8D14( isdefined( var_2 ), "sndx_advanced_flyby_playsound needs to be able to play alias: " + var_0 );
    thread _id_8E68( var_2 );
    thread _id_8E6A( var_2 );
}

_id_8E68( var_0 )
{
    self endon( "crash_done" );
    var_0 endon( "death" );
    self waittill( "deathspin" );
    _id_0380::_id_6850( var_0, 2 );
}

_id_8E6A( var_0 )
{
    var_0 endon( "death" );
    self waittill( "crash_done" );
    _id_0380::_id_6850( var_0, 0.5 );
}

_id_8E67( var_0, var_1 )
{
    self endon( "crash_done" );
    self waittill( "deathspin" );
    _id_0380::_id_6847( var_0, undefined, self, undefined, undefined, 0.3, self, "crash_done" );
}

_id_8E69( var_0, var_1 )
{
    self waittill( "crash_done" );
    _id_0380::_id_2889( var_0, undefined, self.origin );
}

_id_8E6D( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        if ( var_0 == 9 )
        {
            self._id_1355._id_3D92 = 1;
            self._id_1355._id_3D91 = 1;
            wait( self._id_1355._id_61B0 );

            if ( isdefined( self ) )
            {
                self._id_1355._id_3D92 = 0;
                self._id_1355._id_3D91 = 0;
            }
        }
        else if ( var_0 == 0 )
        {
            wait( self._id_1355._id_61AA );

            if ( isdefined( self ) )
                self._id_1355._id_3D92 = 0;
        }
        else
        {
            wait( self._id_1355._id_61A9 );

            if ( isdefined( self ) )
                self._id_1355._id_3D91 = 0;
        }
    }
}

_id_8E65( var_0, var_1, var_2 )
{
    self waittill( var_1 );

    if ( isdefined( var_0 ) )
    {
        var_3 = 0.3;

        if ( isdefined( var_2 ) )
            var_3 = var_2;

        var_0 _meth_861B( 0.0, var_3 );
        wait( var_3 );

        if ( isdefined( var_0 ) )
        {
            var_0 _meth_8614();
            wait 0.1;

            if ( isdefined( var_0 ) )
                var_0 delete();
        }
    }
}
