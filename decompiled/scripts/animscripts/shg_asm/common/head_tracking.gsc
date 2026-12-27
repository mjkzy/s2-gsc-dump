// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

_id_5DE6( var_0 )
{
    if ( !isdefined( anim._id_4BD6 ) )
    {
        anim._id_4BD6 = [];
        anim._id_4BD6["COMPONENTS"] = [ "EYE", "HEAD", "SPINE" ];
        anim._id_4BD6["DIRECTIONS"] = [ "up", "down", "left", "right", "roll_left", "roll_right" ];
    }

    if ( isdefined( anim._id_4BD6[var_0] ) )
        return;

    var_1 = [];
    var_1["EYEup"] = [ %headtracking_eyes_up, %eyes_up, 35 ];
    var_1["EYEdown"] = [ %headtracking_eyes_down, %eyes_down, 35 ];
    var_1["EYEleft"] = [ %headtracking_eyes_left, %eyes_left, 45 ];
    var_1["EYEright"] = [ %headtracking_eyes_right, %eyes_right, 45 ];
    var_1["HEADup"] = [ %headtracking_head_up, %head_up, 35 ];
    var_1["HEADdown"] = [ %headtracking_head_down, %head_down, 35 ];
    var_1["HEADleft"] = [ %headtracking_head_left, %head_left, 45 ];
    var_1["HEADright"] = [ %headtracking_head_right, %head_right, 45 ];
    var_1["HEADroll_left"] = [ %headtracking_roll_head_left, %head_roll_left, 10 ];
    var_1["HEADroll_right"] = [ %headtracking_roll_head_right, %head_roll_right, 10 ];
    var_1["SPINEup"] = [ %headtracking_spine02_up, %torso_up, 35 ];
    var_1["SPINEdown"] = [ %headtracking_spine02_down, %torso_down, 35 ];
    var_1["SPINEleft"] = [ %headtracking_spine02_left, %torso_left, 45 ];
    var_1["SPINEright"] = [ %headtracking_spine02_right, %torso_right, 45 ];
    var_1["SPINEroll_left"] = [ %headtracking_roll_spine02_left, %torso_roll_left, 5 ];
    var_1["SPINEroll_right"] = [ %headtracking_roll_spine02_right, %torso_roll_right, 5 ];

    if ( !isdefined( anim._id_0E17 ) )
    {
        anim._id_0E17 = [];

        foreach ( var_3 in var_1 )
        {
            anim._id_0E17[anim._id_0E17.size] = var_3[0];
            anim._id_0E17[anim._id_0E17.size] = var_3[1];
        }

        if ( !isdefined( anim._id_0E25 ) )
            anim._id_0E25 = [];

        anim._id_0E25 = common_scripts\utility::_id_0F73( anim._id_0E25, anim._id_0E17 );
    }

    var_5 = [ "BLINK_DOWN_TIME", "BLINK_UP_TIME", "BLINK_MIN_TIME", "BLINK_MAX_TIME", "EXPLOSION_WAIT_TIME", "TRACK_CLOSE_FOV", "TRACK_FOV", "TRACK_STATIC_FOV", "TRACK_PLAYER_CLOSE_DISTANCE", "TRACK_PLAYER_DISTANCE", "TRACK_STATIC_DISTANCE", "TRACK_DISABLE_DISTANCE", "TRACK_REDUCED_DISTANCE", "BORED_TIME", "BORED_MIN_TIME", "BORED_CHANCE", "BORED_RETURN_CHANCE", "LOOK_RANDOM_TIME", "LOOK_RANDOM_CONE_YAW_LEFT", "LOOK_RANDOM_CONE_YAW_RIGHT", "LOOK_RANDOM_CONE_PITCH_UP", "LOOK_RANDOM_CONE_PITCH_DOWN", "LOOK_RANDOM_CONE_INITIAL_YAW_LEFT", "LOOK_RANDOM_CONE_INITIAL_YAW_RIGHT", "LOOK_RANDOM_CONE_INITIAL_PITCH_UP", "LOOK_RANDOM_CONE_INITIAL_PITCH_DOWN", "LOOK_RANDOM_LENGTH_MIN", "LOOK_RANDOM_LENGTH_MAX", "LOOK_RANDOM_SPEED_SCALE", "LOOK_RANDOM_RETURN_SPEED_SCALE", "EYE_JITTER_AMMOUNT", "EYE_JITTER_CHANCE", "EYE_DRIFT_CHANCE", "EYE_DRIFT_BLINK_CHANCE", "EYE_DRIFT_REFOCUS_CHANCE", "EYE_DRIFT_AMMOUNT_YAW_LEFT", "EYE_DRIFT_AMMOUNT_YAW_RIGHT", "EYE_DRIFT_AMMOUNT_PITCH_UP", "EYE_DRIFT_AMMOUNT_PITCH_DOWN", "EYE_DRIFT_COUNT", "EYE_PITCH_ADJUSTMENT", "HEAD_PITCH_ADJUSTMENT", "TORSO_PITCH_ADJUSTMENT", "WHIZBY_FLINCH_TIME", "WHIZBY_REACT_CHANCE", "WHIZBY_MIN_ANGLE", "WHIZBY_FLINCH_AMMOUNT", "WIZBY_SHAKE_NUM", "WIZBY_SHAKE_STRENGTH", "WIZBY_SHAKE_DISTANCE", "SHAKE_TIME", "NEUTRAL_RETURN_TIME", "SPEED_SCALE_DECAY" ];
    var_6 = [ "EYE_HEAD_YAW_LEFT", "EYE_HEAD_YAW_RIGHT", "EYE_HEAD_YAW_CENTER", "EYE_HEAD_PITCH_UP", "EYE_HEAD_PITCH_DOWN", "EYE_HEAD_PITCH_CENTER", "HEAD_TORSO_YAW_LEFT", "HEAD_TORSO_YAW_RIGHT", "HEAD_TORSO_YAW_CENTER", "HEAD_TORSO_PITCH_UP", "HEAD_TORSO_PITCH_DOWN", "HEAD_TORSO_PITCH_CENTER", "HEAD_ROLL_LEFT", "HEAD_ROLL_RIGHT", "HEAD_ROLL_CENTER", "TORSO_ROLL_LEFT", "TORSO_ROLL_RIGHT", "TORSO_ROLL_CENTER" ];
    var_7 = anim._id_4BD6["COMPONENTS"];
    var_8 = anim._id_4BD6["DIRECTIONS"];
    var_0 = "sp/anim_table/" + var_0 + ".csv";

    if ( _func_1B2( var_0 ) )
    {
        var_9 = tablelookup( var_0, 0, "NAME", 1 );

        foreach ( var_11 in var_7 )
        {
            var_12 = 1;

            foreach ( var_14 in var_8 )
            {
                if ( var_11 == "EYE" && ( var_14 == "roll_left" || var_14 == "roll_right" ) )
                    var_12++;
                else
                {
                    var_15["anim"] = var_1[var_11 + var_14][0];
                    var_15["root"] = var_1[var_11 + var_14][1];
                    var_15["anim_limit"] = var_1[var_11 + var_14][2];
                    var_15["limit"] = _func_0AD( tablelookup( var_0, 0, var_11 + "_LIMITS", var_12 ) );
                    var_15["acceleration"] = _func_0AD( tablelookup( var_0, 0, var_11 + "_ACCEL", var_12 ) );
                    var_15["dampening"] = _func_0AD( tablelookup( var_0, 0, var_11 + "_DAMPEN", var_12 ) );
                    anim._id_4BD6[var_9][var_11][var_14] = var_15;
                    var_12++;
                }
            }
        }

        foreach ( var_19 in var_5 )
            anim._id_4BD6[var_9][var_19] = _func_0AD( tablelookup( var_0, 0, var_19, 1 ) );

        foreach ( var_22 in var_6 )
            anim._id_4BD6[var_9][var_22] = [ _func_0AD( tablelookup( var_0, 0, var_22, 1 ) ), _func_0AD( tablelookup( var_0, 0, var_22, 2 ) ) ];
    }
    else
    {

    }
}

_id_41BE( var_0 )
{
    var_1 = anim._id_4BD6[self._id_4BD6._id_4BD9][var_0];
    return var_1;
}

main()
{
    self endon( "death" );
    self._id_4BD6 = spawnstruct();
    self._id_4BD6._id_4BE8 = undefined;
    self._id_4BD6._id_084D = 1.0;
    _id_A67B( 0 );
    _id_85B0( "headlook_tuning_default" );
    childthread _id_5EBA();
    childthread _id_17BD();

    while ( isdefined( self ) )
    {
        _id_A67B( 0.05 );
        var_0 = ( 0, 0, 0 );
        var_1 = self._id_4BD6._id_4BE8;

        if ( isplayer( var_1 ) || _func_0C1( var_1 ) )
            var_0 = var_1 geteye();
        else if ( _func_296( var_1 ) )
            var_0 = var_1;
        else
            var_0 = var_1.origin;

        _id_8467( var_0 );
    }
}

_id_A67B( var_0 )
{
    if ( isdefined( var_0 ) && var_0 > 0 )
        wait( var_0 );

    while ( !isdefined( self._id_4BD6._id_4BE8 ) )
        self waittillmatch( "headlook_command", "headtrack_on" );
}

_id_85B0( var_0 )
{
    if ( !isdefined( anim._id_4BD6 ) || !isdefined( anim._id_4BD6[var_0] ) )
        _id_5DE6( var_0 );

    self._id_4BD6._id_4BD9 = var_0;
}

_id_17BD()
{
    for (;;)
    {
        var_0 = _func_0A5( _id_41BE( "BLINK_MIN_TIME" ), _id_41BE( "BLINK_MAX_TIME" ) );
        _id_A67B( var_0 );
        _id_17BC();
    }
}

_id_17BC()
{
    var_0 = _id_41BE( "BLINK_DOWN_TIME" );
    var_1 = _id_41BE( "BLINK_UP_TIME" );

    if ( isdefined( self.headmodel ) && _func_38C( self.headmodel ) )
    {
        self _meth_8146( %headtracking_blink, 1.0, var_0, 1 );
        wait( _func_065( %headtracking_blink ) );
        self _meth_8146( %headtracking_blink, 0.0, var_1, 1 );
    }
    else
    {
        self _meth_8146( %headtracking_blink, 1.0, var_0, 1 );
        self _meth_8146( %blink, 1.0, var_0, 1 );
        wait( var_0 );
        self _meth_8146( %headtracking_blink, 0.0, var_1, 1 );
        self _meth_8146( %blink, 0.0, var_1, 1 );
        wait( var_1 );
    }
}

_id_4293( var_0, var_1, var_2 )
{
    var_3 = var_0 - var_1;
    var_4 = _func_234( var_3, var_2 );
    var_5 = length( ( var_4[1], var_4[2], 0 ) );
    var_6 = _func_1E3( var_4[0] * -1.0, var_5 );
    var_7 = _func_1E3( var_4[2] * -1.0, var_4[1] * -1.0 );
    var_8 = [ _func_0DD( var_6 ), _func_0DD( var_7 ) ];
    return var_8;
}

_id_43E5( var_0, var_1 )
{
    var_0 = vectornormalize( var_0 );
    var_2 = _func_1E3( var_0[0], var_0[1] );
    var_3 = clamp( var_0[2], -1.0, 1.0 );
    var_4 = _func_0A9( var_3 );
    var_1 = vectornormalize( var_1 );
    var_5 = _func_1E3( var_1[0], var_1[1] );
    var_3 = clamp( var_1[2], -1.0, 1.0 );
    var_6 = _func_0A9( var_3 );
    return [ var_6 - var_4, var_5 - var_2 ];
}

_id_4292( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0 - var_1;
    var_5 = vectornormalize( var_4 );
    var_6 = _func_234( var_5, var_3 );
    var_7 = var_2;
    [var_9, var_10] = _id_43E5( var_6, var_7 );
    var_11 = [ _func_0DD( var_9 ), _func_0DD( var_10 ) ];
    return var_11;
}

_id_8467( var_0 )
{
    var_1 = self gettagorigin( "j_head" );
    var_2 = self gettagorigin( "j_spine4" );
    var_3 = undefined;
    var_4 = undefined;

    if ( _func_0C1( self ) )
    {
        var_3 = self geteye();
        var_4 = anglestoforward( self _meth_8566() );
    }
    else
    {
        var_3 = self gettagorigin( "tag_eye" );
        var_4 = anglestoforward( self _meth_8181( "tag_eye" ) );
    }

    var_5 = [ 0, 0 ];
    var_6 = !common_scripts\utility::_id_562E( self._id_4BD6._id_399A );
    var_7 = !common_scripts\utility::_id_562E( self._id_4BD6._id_4BD5 );
    var_8 = !common_scripts\utility::_id_562E( self._id_4BD6._id_9AA3 );

    if ( var_6 )
    {
        var_5 = _id_4292( var_0, var_3, var_4, ( 0, 0, 0 ) );
        var_9 = 0;
        var_10 = 0;

        if ( randomint( 100 ) < _id_41BE( "EYE_JITTER_CHANCE" ) )
        {
            var_11 = _id_41BE( "EYE_JITTER_AMMOUNT" );
            var_10 = _func_0A5( -1 * var_11, var_11 );
            var_9 = _func_0A5( -1 * var_11, var_11 );
        }

        var_12 = _id_41BE( "EYE_PITCH_ADJUSTMENT" );
        _id_8466( "EYE", var_5[1] + var_10 );
        _id_846B( "EYE", var_5[0] * -1.0 + var_9 + var_12 );
    }

    var_13 = [ 0, 0 ];
    var_14 = 1;
    var_15 = 1;

    if ( var_7 )
    {
        var_16 = self _meth_8181( "J_Head" );
        var_17 = self._id_4BD6._id_0E84["HEAD"];
        var_18 = anim._id_4BD6[self._id_4BD6._id_4BD9]["HEAD"];

        if ( var_17["left"]["current"] > 0 )
            var_19 = self _meth_814B( var_18["left"]["anim"] ) * var_18["left"]["anim_limit"] * -1.0;
        else
            var_19 = self _meth_814B( var_18["right"]["anim"] ) * var_18["right"]["anim_limit"];

        if ( var_17["up"]["current"] > 0 )
            var_20 = self _meth_814B( var_18["up"]["anim"] ) * var_18["up"]["anim_limit"] * -1.0;
        else
            var_20 = self _meth_814B( var_18["down"]["anim"] ) * var_18["down"]["anim_limit"];

        var_16 = _func_110( var_16, ( 0, 0, var_19 ) );
        var_16 = _func_110( var_16, ( 0, var_20, 0 ) );
        var_13 = _id_4293( var_0, var_1, var_16 );
        var_21 = _id_41BE( "EYE_HEAD_YAW_LEFT" );
        var_22 = _id_41BE( "EYE_HEAD_YAW_RIGHT" );
        var_23 = _id_41BE( "EYE_HEAD_YAW_CENTER" );
        var_24 = _id_41BE( "EYE_HEAD_PITCH_UP" );
        var_25 = _id_41BE( "EYE_HEAD_PITCH_DOWN" );
        var_26 = _id_41BE( "EYE_HEAD_PITCH_CENTER" );
        var_27 = _id_41BE( "HEAD_PITCH_ADJUSTMENT" );
        var_14 = _func_22D( var_13[1], [ var_21, var_23, var_22 ] );
        var_15 = _func_22D( var_13[0] * -1.0, [ var_24, var_26, var_25 ] );
        _id_8466( "HEAD", var_13[1] * var_14 );
        _id_846B( "HEAD", var_13[0] * -1.0 * var_15 + var_27 );
        var_28 = _id_41BE( "HEAD_ROLL_LEFT" );
        var_29 = _id_41BE( "HEAD_ROLL_RIGHT" );
        var_30 = _id_41BE( "HEAD_ROLL_CENTER" );
        var_31 = _func_22D( var_13[1] * var_14, [ var_28, var_30, var_29 ] );

        if ( !isdefined( self._id_4BD6._id_4BE0 ) )
            _id_8468( "HEAD", var_13[1] * var_31 );
    }

    if ( var_8 )
    {
        var_32 = self _meth_8181( "J_Spine4" );
        var_33 = self._id_4BD6._id_0E84["SPINE"];
        var_34 = anim._id_4BD6[self._id_4BD6._id_4BD9]["SPINE"];

        if ( var_33["left"]["current"] > 0 )
            var_19 = self _meth_814B( var_34["left"]["anim"] ) * var_34["left"]["anim_limit"] * -1.0;
        else
            var_19 = self _meth_814B( var_34["right"]["anim"] ) * var_34["right"]["anim_limit"];

        if ( var_33["up"]["current"] > 0 )
            var_20 = self _meth_814B( var_34["up"]["anim"] ) * var_34["up"]["anim_limit"] * -1.0;
        else
            var_20 = self _meth_814B( var_34["down"]["anim"] ) * var_34["down"]["anim_limit"];

        var_32 = _func_110( var_32, ( 0, 0, var_19 ) );
        var_32 = _func_110( var_32, ( 0, var_20, 0 ) );
        var_35 = _id_4293( var_0, var_2, var_32 );
        var_36 = _id_41BE( "HEAD_TORSO_YAW_LEFT" );
        var_37 = _id_41BE( "HEAD_TORSO_YAW_RIGHT" );
        var_38 = _id_41BE( "HEAD_TORSO_YAW_CENTER" );
        var_39 = _id_41BE( "HEAD_TORSO_PITCH_UP" );
        var_40 = _id_41BE( "HEAD_TORSO_PITCH_DOWN" );
        var_41 = _id_41BE( "HEAD_TORSO_PITCH_CENTER" );
        var_42 = _func_22D( var_35[1], [ var_36, var_38, var_37 ] );
        var_43 = _func_22D( var_35[0] * -1.0, [ var_39, var_41, var_40 ] );
        var_44 = _id_41BE( "TORSO_PITCH_ADJUSTMENT" );
        _id_8466( "SPINE", var_35[1] * var_42 );
        _id_846B( "SPINE", var_35[0] * -1.0 * var_43 + var_44 );
        var_45 = _id_41BE( "TORSO_ROLL_LEFT" );
        var_46 = _id_41BE( "TORSO_ROLL_RIGHT" );
        var_47 = _id_41BE( "TORSO_ROLL_CENTER" );
        var_48 = _func_22D( var_35[1] * var_42, [ var_45, var_47, var_46 ] );

        if ( !isdefined( self._id_4BD6._id_90F8 ) )
            _id_8468( "SPINE", var_35[1] * var_48 );
    }
}

_id_8468( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return;

    if ( var_1 > 0 )
    {
        _id_8465( var_0, "roll_left", var_1, var_2 );
        _id_8465( var_0, "roll_right", 0, var_2 );
    }
    else if ( var_1 < 0 )
    {
        _id_8465( var_0, "roll_right", var_1, var_2 );
        _id_8465( var_0, "roll_left", 0, var_2 );
    }
    else
    {
        _id_8465( var_0, "roll_left", 0, var_2 );
        _id_8465( var_0, "roll_right", 0, var_2 );
    }
}

_id_8466( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return;

    if ( var_1 > 0 )
    {
        _id_8465( var_0, "left", var_1, var_2 );
        _id_8465( var_0, "right", 0, var_2 );
    }
    else if ( var_1 < 0 )
    {
        _id_8465( var_0, "right", var_1, var_2 );
        _id_8465( var_0, "left", 0, var_2 );
    }
    else
    {
        _id_8465( var_0, "left", 0, var_2 );
        _id_8465( var_0, "right", 0, var_2 );
    }
}

_id_846B( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return;

    if ( var_1 < 0 )
    {
        _id_8465( var_0, "down", var_1, var_2 );
        _id_8465( var_0, "up", 0, var_2 );
    }
    else if ( var_1 > 0 )
    {
        _id_8465( var_0, "up", var_1, var_2 );
        _id_8465( var_0, "down", 0, var_2 );
    }
    else
    {
        _id_8465( var_0, "up", 0, var_2 );
        _id_8465( var_0, "down", 0, var_2 );
    }
}

_id_8465( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_3 ) )
        self._id_4BD6._id_0E84[var_0][var_1]["current"] = _id_A9FF( var_2, anim._id_4BD6[self._id_4BD6._id_4BD9][var_0][var_1]["limit"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_0][var_1]["anim_limit"] );
    else
        self._id_4BD6._id_0E84[var_0][var_1]["desired"] = _id_A9FF( var_2, anim._id_4BD6[self._id_4BD6._id_4BD9][var_0][var_1]["limit"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_0][var_1]["anim_limit"] );
}

_id_A9FF( var_0, var_1, var_2 )
{
    var_0 = _func_0AE( var_0 );
    return clamp( var_0 / var_2, 0, var_1 / var_2 );
}

_id_5EBA()
{
    var_0 = anim._id_4BD6["COMPONENTS"];
    var_1 = anim._id_4BD6["DIRECTIONS"];

    foreach ( var_3 in var_0 )
    {
        foreach ( var_5 in var_1 )
        {
            self._id_4BD6._id_0E84[var_3][var_5]["current"] = 0.0;
            self._id_4BD6._id_0E84[var_3][var_5]["desired"] = 0.0;
        }
    }

    while ( isdefined( self._id_4BD6 ) )
    {
        if ( !isdefined( self._id_4BD6._id_4BE8 ) )
        {
            var_8 = _id_41BE( "NEUTRAL_RETURN_TIME" );

            foreach ( var_3 in var_0 )
            {
                foreach ( var_5 in var_1 )
                {
                    if ( self._id_4BD6._id_0E84[var_3][var_5]["current"] != 0 )
                    {
                        self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["anim"], 0, var_8, 1 );
                        self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["root"], 0, var_8, 1 );
                        self._id_4BD6._id_0E84[var_3][var_5]["current"] = 0;
                        self._id_4BD6._id_0E84[var_3][var_5]["desired"] = 0;
                    }
                }
            }

            _id_A67B( 0.05 );
            continue;
        }

        foreach ( var_3 in var_0 )
        {
            foreach ( var_5 in var_1 )
            {
                if ( self._id_4BD6._id_0E84[var_3][var_5]["current"] != self._id_4BD6._id_0E84[var_3][var_5]["desired"] )
                {
                    self._id_4BD6._id_0E84[var_3][var_5]["current"] = _func_2CA( self._id_4BD6._id_0E84[var_3][var_5]["current"], self._id_4BD6._id_0E84[var_3][var_5]["desired"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["acceleration"] * self._id_4BD6._id_084D );

                    if ( self._id_4BD6._id_0E84[var_3][var_5]["current"] < 0.001 )
                        self._id_4BD6._id_0E84[var_3][var_5]["current"] = 0;

                    self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["anim"], self._id_4BD6._id_0E84[var_3][var_5]["current"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["dampening"], 1 );
                    self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["root"], self._id_4BD6._id_0E84[var_3][var_5]["current"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_3][var_5]["dampening"], 1 );
                }
            }
        }

        self._id_4BD6._id_084D = _func_2CA( self._id_4BD6._id_084D, 1.0, clamp( _id_41BE( "SPEED_SCALE_DECAY" ), 0, 1.0 ) );
        waitframe();
    }
}
