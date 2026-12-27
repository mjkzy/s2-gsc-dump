// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_91D7()
{
    thread _id_5EC6( "dynamic" );
}

_id_927A( var_0 )
{
    thread _id_5EC6( "player" );
    self _meth_810D( "headlook_command", var_0, 1, 0.2, 1 );
}

_id_93CF()
{
    if ( isdefined( self._id_4BD6 ) && isdefined( self._id_4BD6._id_5EC1 ) )
    {
        self._id_4BD6._id_5EC1 = 0;
        self notify( "end_headlook" );
        self._id_4BD6 = undefined;
    }
}

_id_20B7( var_0 )
{

}

_id_84CC( var_0, var_1, var_2 )
{
    if ( isdefined( self._id_4BD6 ) )
    {
        self._id_4BD6._id_5EC3 = var_0;
        self._id_4BD6._id_5EC4 = var_1;
        self._id_4BD6._id_5ECB = var_2;
    }
}

_id_84CD( var_0 )
{
    if ( isdefined( self._id_4BD6 ) )
    {
        _id_85AD( "position" );
        self._id_4BD6._id_4BE7 = var_0;
    }
}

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

_id_851A( var_0 )
{
    if ( _func_0C1( self ) || isdefined( self.type ) && self.type == "human" )
        self._id_4BD6._id_5ECC = var_0;
}

_id_85AD( var_0 )
{
    if ( var_0 == "player" )
    {
        self._id_4BD6._id_4BE4 = "player";
        self._id_4BD6._id_4BE5 = undefined;
        self._id_4BD6._id_6F20 = 0;
    }

    if ( var_0 == "position" )
    {
        self._id_4BD6._id_4BE4 = "position";
        self._id_4BD6._id_4BE5 = undefined;
        self._id_4BD6._id_6F20 = 0;
    }
}

_id_41BE( var_0 )
{
    var_1 = anim._id_4BD6[self._id_4BD6._id_4BD9][var_0];
    return var_1;
}

_id_9B8B( var_0 )
{
    var_0 waittill( "explode", var_1 );
    self._id_4BD6._id_9BA4 = common_scripts\utility::_id_0F93( self._id_4BD6._id_9BA4, var_0 );
    _id_851A( "stare" );
    self._id_4BD6._id_4BE4 = "position";
    self._id_4BD6._id_4BE7 = var_1;
    self._id_4BD6._id_4BD7 = 1;
    wait( _id_41BE( "EXPLOSION_WAIT_TIME" ) );
    self._id_4BD6._id_4BD7 = undefined;
}

_id_AA55()
{
    self endon( "death" );
    self _meth_8049( "bulletwhizby" );

    while ( isdefined( self._id_4BD6._id_352C ) )
    {
        self waittill( "ai_event", var_0, var_1, var_2 );

        if ( !self._id_4BD6._id_5EC1 || self._id_4BD6._id_6F20 )
        {
            waitframe();
            continue;
        }

        if ( !isdefined( self._id_4BD6._id_352C ) )
            return;

        if ( _func_0A3( 100 ) > _id_41BE( "WHIZBY_REACT_CHANCE" ) )
            continue;

        var_3 = _id_41BE( "WIZBY_SHAKE_NUM" );
        var_4 = _id_41BE( "WIZBY_SHAKE_STRENGTH" );
        var_5 = self gettagorigin( "j_head" );

        if ( var_1 == level.player && distance( var_2, var_5 ) < _id_41BE( "WIZBY_SHAKE_DISTANCE" ) )
            thread _id_4BE2( var_3, var_4 );

        thread _id_39A5( "scowl" );
        var_6 = _id_4292( var_2, var_5, anglestoright( self _meth_8181( "J_Spine4" ) ) * -1, ( 0, 0, 0 ) );
        var_7 = _id_41BE( "WHIZBY_FLINCH_AMMOUNT" );

        if ( _func_0AE( var_6[1] ) > _id_41BE( "WHIZBY_MIN_ANGLE" ) )
        {
            self._id_4BD6._id_4BE0 = 1;
            self._id_4BD6._id_90F8 = 1;
            _id_8468( "HEAD", var_6[1] * -1 * var_7, 1 );
            _id_8468( "SPINE", var_6[1] * -1 * var_7, 1 );
            wait( _id_41BE( "WHIZBY_FLINCH_TIME" ) );
            _id_8468( "HEAD", 0 );
            _id_8468( "SPINE", 0 );
            self._id_4BD6._id_4BE1 = undefined;
            self._id_4BD6._id_90F9 = undefined;
            continue;
        }

        self._id_4BD6._id_4BDC = var_7;
        self._id_4BD6._id_9AA7 = var_7;
        wait( _id_41BE( "WHIZBY_FLINCH_TIME" ) );
        self._id_4BD6._id_4BDC = 0;
        self._id_4BD6._id_9AA7 = 0;
    }

    self _meth_804A( "bulletwhizby" );
}

_id_2551( var_0, var_1 )
{
    var_2 = distance( var_0.origin, self.origin );
    var_3 = distance( var_1.origin, self.origin );
    var_4 = 1;
    var_5 = 1;

    for ( var_6 = 0; var_6 < self._id_4BD6._id_7AD0.size; var_6++ )
    {
        if ( var_0.origin == self._id_4BD6._id_7AD0[var_6] )
            var_4 = 2;

        if ( var_1.origin == self._id_4BD6._id_7AD0[var_6] )
            var_5 = 2;
    }

    return ( var_2 - var_0._id_78C8 ) * var_4 < ( var_3 - var_1._id_78C8 ) * var_5;
}

_id_77BD( var_0, var_1 )
{
    for ( var_2 = var_0.size - 1; var_2 > 0; var_2-- )
        var_0[var_2] = var_0[var_2 - 1];

    var_0[0] = var_1;
    return var_0;
}

_id_A0D2()
{
    if ( !isdefined( self._id_4BD6._id_7AD0 ) )
    {
        self._id_4BD6._id_7AD0 = [];

        for ( var_0 = 0; var_0 < 3; var_0++ )
            self._id_4BD6._id_7AD0[var_0] = ( 0, 0, 0 );
    }

    var_1 = _id_41BE( "TRACK_STATIC_DISTANCE" );
    var_2 = _func_26A( level._id_4BD8, self.origin, var_1 );
    var_3 = self._id_4BD6._id_9BB0;

    if ( var_2.size > 1 )
    {
        var_4 = common_scripts\utility::_id_0FA5( var_2, ::_id_2551 );
        self._id_4BD6._id_9BB0 = var_4[0];
    }
    else
        self._id_4BD6._id_9BB0 = level.player;

    if ( var_3 != self._id_4BD6._id_9BB0 )
        self._id_4BD6._id_7AD0 = _id_77BD( self._id_4BD6._id_7AD0, self._id_4BD6._id_9BB0.origin );
}

_id_1922()
{
    var_0 = 0;
    _id_851A( "face" );
    _id_85AD( "position" );
    self._id_4BD6._id_084D = _id_41BE( "LOOK_RANDOM_SPEED_SCALE" );
    self._id_4BD6._id_4BE7 = _id_42E3( 1 );
    wait( _id_41BE( "BORED_MIN_TIME" ) );

    while ( randomint( 100 ) > _id_41BE( "BORED_RETURN_CHANCE" ) )
    {
        if ( self._id_4BD6._id_9BB0 != level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_1 = _func_1E2( _id_41BE( "TRACK_PLAYER_CLOSE_DISTANCE" ), 2 );
        var_2 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );

        if ( var_2 < var_1 )
        {
            _id_77BE( "look_at_player_close", ::_id_5EB6 );
            return 0;
        }

        if ( var_0 >= _id_41BE( "LOOK_RANDOM_TIME" ) )
        {
            self._id_4BD6._id_4BE7 = _id_42E3( 0 );
            var_0 = 0;
        }

        var_0 = var_0 + 1;
        wait 1;
    }

    self._id_4BD6._id_084D = _id_41BE( "LOOK_RANDOM_RETURN_SPEED_SCALE" );
    _id_77BE( "look_at_player_medium", ::_id_5EB7 );
    return 0;
}

_id_42E3( var_0 )
{
    if ( !var_0 )
    {
        var_1 = _id_41BE( "LOOK_RANDOM_CONE_PITCH_UP" );
        var_2 = _id_41BE( "LOOK_RANDOM_CONE_PITCH_DOWN" );
        var_3 = _id_41BE( "LOOK_RANDOM_CONE_YAW_LEFT" );
        var_4 = _id_41BE( "LOOK_RANDOM_CONE_YAW_RIGHT" );
    }
    else
    {
        var_1 = _id_41BE( "LOOK_RANDOM_CONE_INITIAL_PITCH_UP" );
        var_2 = _id_41BE( "LOOK_RANDOM_CONE_INITIAL_PITCH_DOWN" );
        var_3 = _id_41BE( "LOOK_RANDOM_CONE_INITIAL_YAW_LEFT" );
        var_4 = _id_41BE( "LOOK_RANDOM_CONE_INITIAL_YAW_RIGHT" );
    }

    var_5 = 0;
    var_6 = 0;

    if ( !var_0 )
        var_7 = self.origin + anglestoforward( self.angles ) * 10;
    else
        var_7 = self.origin + self._id_4BD6._id_5E3F * 10;

    if ( var_3 != 0 && var_4 != 0 )
        var_7 = _func_113( anglestoup( self.angles ), var_7 - self.origin, _func_0A5( -1 * var_3, var_4 ) ) + self.origin;

    if ( var_1 != 0 && var_2 != 0 )
        var_7 = _func_113( anglestoright( self.angles ), var_7 - self.origin, _func_0A5( -1 * var_2, var_1 ) ) + self.origin;

    var_8 = vectornormalize( var_7 - self.origin );
    var_9 = _func_0A5( _id_41BE( "LOOK_RANDOM_LENGTH_MIN" ), _id_41BE( "LOOK_RANDOM_LENGTH_MAX" ) );
    var_10 = self geteye();
    var_11 = var_10 + var_8 * var_9;
    return var_11;
}

_id_5C6E()
{
    _id_851A( "face" );
    _id_85AD( "position" );
    self._id_4BD6._id_4BE7 = self geteye() + anglestoforward( self.angles ) * 50;
    wait 2.0;
    self._id_4BD6._id_6F20 = 1;
    var_0 = 0;

    while ( !var_0 )
    {
        if ( self._id_4BD6._id_9BB0 != level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_1 = _func_1E2( _id_41BE( "TRACK_PLAYER_CLOSE_DISTANCE" ), 2 );
        var_2 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );

        if ( var_2 > var_1 )
        {
            _id_77BE( "look_at_player_medium", ::_id_5EB7 );
            return 0;
        }

        var_3 = _id_41BE( "TRACK_CLOSE_FOV" );
        var_0 = common_scripts\utility::within_fov( self.origin, self.angles, self._id_4BD6._id_9BB0.origin, _func_0A7( var_3 ) );
        wait 1;
    }

    self._id_4BD6._id_6F20 = 0;
    _id_77BE( "look_at_player_close", ::_id_5EB6 );
    return 0;
}

_id_5C6F()
{
    _id_851A( "face" );
    _id_85AD( "position" );
    self._id_4BD6._id_4BE7 = self geteye() + anglestoforward( self.angles ) * 50;
    wait 2.0;
    self._id_4BD6._id_6F20 = 1;
    var_0 = 0;

    while ( !var_0 )
    {
        if ( self._id_4BD6._id_9BB0 != level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_1 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );
        var_2 = _func_1E2( _id_41BE( "TRACK_PLAYER_DISTANCE" ), 2 );
        var_3 = _func_1E2( _id_41BE( "TRACK_PLAYER_CLOSE_DISTANCE" ), 2 );

        if ( var_1 < var_3 )
        {
            _id_77BE( "look_at_player_close", ::_id_5EB6 );
            return 0;
        }

        if ( var_1 > var_2 )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_4 = _id_41BE( "TRACK_FOV" );
        var_0 = common_scripts\utility::within_fov( self.origin, self.angles, self._id_4BD6._id_9BB0.origin, _func_0A7( var_4 ) );
        wait 1;
    }

    self._id_4BD6._id_6F20 = 0;
    _id_77BE( "look_at_player_medium", ::_id_5EB7 );
    return 0;
}

_id_5EB6()
{
    var_0 = -1;
    var_1 = 1;
    _id_851A( "face2" );
    _id_85AD( "player" );

    while ( var_0 < var_1 )
    {
        if ( self._id_4BD6._id_9BB0 != level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_2 = _id_41BE( "TRACK_CLOSE_FOV" );
        var_3 = common_scripts\utility::within_fov( self.origin, self.angles, self._id_4BD6._id_9BB0.origin, _func_0A7( var_2 ) );

        if ( !var_3 )
        {
            _id_77BE( "left_view_player_close", ::_id_5C6E );
            return 0;
        }

        var_1 = _func_1E2( _id_41BE( "TRACK_PLAYER_CLOSE_DISTANCE" ), 2 );
        var_0 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );
        wait 1;
    }

    _id_77BE( "look_at_player_medium", ::_id_5EB7 );
    return 0;
}

_id_5EB7()
{
    var_0 = 1;
    var_1 = 0;
    var_2 = -1;
    var_3 = 1;
    _id_851A( "face2" );
    _id_85AD( "player" );

    while ( var_2 < var_3 )
    {
        if ( self._id_4BD6._id_9BB0 != level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_4 = _func_1E2( _id_41BE( "TRACK_PLAYER_CLOSE_DISTANCE" ), 2 );
        var_3 = _func_1E2( _id_41BE( "TRACK_PLAYER_DISTANCE" ), 2 );
        var_5 = _id_41BE( "TRACK_FOV" );
        var_0 = common_scripts\utility::within_fov( self.origin, self.angles, self._id_4BD6._id_9BB0.origin, _func_0A7( var_5 ) );

        if ( !var_0 )
        {
            _id_77BE( "left_view_player_medium", ::_id_5C6F );
            return 0;
        }

        var_2 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );

        if ( var_2 < var_4 )
        {
            _id_77BE( "look_at_player_close", ::_id_5EB6 );
            return 0;
        }

        if ( var_1 > _id_41BE( "BORED_TIME" ) && randomint( 100 ) < _id_41BE( "BORED_CHANCE" ) )
        {
            _id_77BE( "bored", ::_id_1922 );
            return 0;
        }

        var_1++;
        wait 1;
    }

    _id_77BE( "base_lookat_state", ::_id_15ED );
    return 0;
}

_id_5EB9()
{
    _id_851A( "face" );
    _id_85AD( "position" );
    var_0 = -1;
    var_1 = 1;
    var_2 = 0;
    var_3 = self._id_4BD6._id_9BB0;
    var_4 = 0.1;

    while ( var_0 < var_1 && isdefined( self._id_4BD6._id_9BB0 ) )
    {
        if ( self._id_4BD6._id_9BB0 == level.player )
        {
            _id_77BE( "base_lookat_state", ::_id_15ED );
            return 0;
        }

        var_5 = _id_41BE( "TRACK_STATIC_FOV" );
        var_6 = common_scripts\utility::within_fov( self.origin, self.angles, self._id_4BD6._id_9BB0.origin, _func_0A7( var_5 ) );

        if ( !var_6 )
        {
            self._id_4BD6._id_6F20 = 1;
            var_2 = 0;
        }
        else
        {
            var_7 = _func_07F( self geteye(), self._id_4BD6._id_9BB0.origin, 0, undefined );

            if ( var_7 )
            {
                self._id_4BD6._id_6F20 = 0;
                var_2 = var_2 + var_4;
            }
            else
            {
                var_2 = 0;
                self._id_4BD6._id_6F20 = 1;
            }

            if ( var_2 > self._id_4BD6._id_9BB0._id_A9FE )
                self._id_4BD6._id_6F20 = 1;
        }

        if ( self._id_4BD6._id_9BB0 != var_3 )
        {
            var_2 = 0;
            var_3 = self._id_4BD6._id_9BB0;
        }

        var_0 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );
        var_1 = _func_1E2( _id_41BE( "TRACK_STATIC_DISTANCE" ), 2 );
        self._id_4BD6._id_4BE7 = self._id_4BD6._id_9BB0.origin;
        wait( var_4 );
    }

    _id_77BE( "base_lookat_state", ::_id_15ED );
    return 0;
}

_id_15ED()
{
    self endon( "death" );
    var_0 = -1;
    _id_851A( "face" );
    _id_85AD( "player" );

    for (;;)
    {
        var_1 = _func_1E2( _id_41BE( "TRACK_PLAYER_DISTANCE" ), 2 );
        var_2 = _func_1E2( _id_41BE( "TRACK_STATIC_DISTANCE" ), 2 );
        var_0 = _func_211( self._id_4BD6._id_9BB0.origin, self.origin );

        if ( self._id_4BD6._id_9BB0 == level.player && var_0 < var_1 )
        {
            self._id_4BD6._id_6F20 = 0;
            _id_77BE( "look_at_player_medium", ::_id_5EB7 );
            return 0;
        }
        else if ( self._id_4BD6._id_9BB0 != level.player && var_0 < var_2 )
        {
            self._id_4BD6._id_6F20 = 0;
            _id_77BE( "look_at_static_pos", ::_id_5EB9 );
            return 0;
        }
        else
            self._id_4BD6._id_6F20 = 1;

        wait 1;
    }

    return 0;
}

_id_352D()
{
    self endon( "death" );
    self._id_4BD6._id_9BA4 = [];
    self._id_4BD6._id_352C = 1;
    self._id_4BD6._id_9BB1 = thisthread;
    childthread _id_AA55();
    self._id_4BD6._id_9BB0 = level.player;
    _id_77BE( "base_lookat_state", ::_id_15ED );
    var_0 = 0.5;

    while ( isdefined( self._id_4BD6._id_352C ) )
    {
        var_1 = _func_211( level.player.origin, self.origin );
        var_2 = _func_1E2( _id_41BE( "TRACK_DISABLE_DISTANCE" ), 2 );
        self._id_4BD6._id_5EC1 = !( var_1 > var_2 );

        if ( !self._id_4BD6._id_5EC1 )
        {
            wait( var_0 );
            continue;
        }

        var_3 = _func_1E2( _id_41BE( "TRACK_REDUCED_DISTANCE" ), 2 );

        if ( var_1 > var_3 )
        {
            self._id_4BD6._id_5EC0 = 1.0;
            self._id_4BD6._id_5ECE = 1.0;
            self._id_4BD6._id_5ECD = 1.2;
        }
        else
        {
            self._id_4BD6._id_5EC0 = 0.05;
            self._id_4BD6._id_5ECE = 0.05;
            self._id_4BD6._id_5ECD = 0.05;
        }

        _id_A0D2();

        if ( !isdefined( self._id_4BD6._id_9BB0 ) )
        {
            wait( var_0 );
            continue;
        }

        wait( var_0 );
    }
}

_id_9327( var_0, var_1 )
{
    waitframe();
    self endon( "end_" + var_0 );
    self endon( "death" );
    self notify( "state_callback_info", thisthread );
    self notify( "state_start", var_0 );

    while ( [[ var_1 ]]() )
        waitframe();

    self notify( "state_end", var_0 );
}

_id_77B9( var_0, var_1 )
{
    childthread _id_9327( var_0, var_1 );
    self waittill( "state_callback_info", var_2 );
    return var_2;
}

_id_77BE( var_0, var_1 )
{
    thread _id_9327( var_0, var_1 );
    self waittill( "state_callback_info", var_2 );
    return var_2;
}

_id_5DE5()
{
    if ( !isdefined( level._id_4BD8 ) && isdefined( level._id_947C ) )
    {
        level._id_4BD8 = common_scripts\utility::_id_46B7( "headlook_point", "targetname" );

        for ( var_0 = 0; var_0 < level._id_4BD8.size; var_0++ )
        {
            if ( !isdefined( level._id_4BD8[var_0]._id_A9FE ) )
            {
                if ( isdefined( level._id_4BD8[var_0]._id_8260 ) )
                    level._id_4BD8[var_0]._id_A9FE = _func_0AD( level._id_4BD8[var_0]._id_8260 );
                else
                    level._id_4BD8[var_0]._id_A9FE = 1;
            }

            if ( !isdefined( level._id_4BD8[var_0]._id_78C8 ) )
            {
                if ( isdefined( level._id_4BD8[var_0].radius ) )
                {
                    level._id_4BD8[var_0]._id_78C8 = level._id_4BD8[var_0].radius;
                    continue;
                }

                level._id_4BD8[var_0]._id_78C8 = 1;
            }
        }
    }
}

_id_5EC6( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    self endon( "end_headlook" );
    self._id_4BD6 = spawnstruct();

    if ( isdefined( var_3 ) )
        _id_5DE6( var_3 );
    else
        _id_5DE6( "headlook_tuning_default" );

    _id_5DE5();

    if ( isdefined( self._id_4BD6._id_4BE4 ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = "position";

    self._id_4BD6._id_5EC1 = 1;
    self._id_4BD6._id_6F20 = 0;
    self._id_4BD6._id_4BE4 = var_0;
    self._id_4BD6._id_4BE5 = var_1;
    self._id_4BD6._id_4BE7 = level.player.origin;

    if ( isdefined( var_3 ) )
        _id_85B0( var_3 );
    else
        _id_85B0( "headlook_tuning_default" );

    if ( isdefined( var_2 ) )
        self._id_4BD6._id_4BD9 = var_2;

    if ( !isdefined( self._id_4BD6._id_5EC2 ) )
        self._id_4BD6._id_5EC2 = ( 0, 0, 0 );

    if ( !isdefined( self._id_4BD6._id_4BE6 ) )
        self._id_4BD6._id_4BE6 = ( 0, 0, 0 );

    if ( !isdefined( self._id_4BD6._id_4BE3 ) )
        self._id_4BD6._id_4BE3 = 0;

    if ( !isdefined( self._id_4BD6._id_4BE9 ) )
        self._id_4BD6._id_4BE9 = 0;

    if ( !isdefined( self._id_4BD6._id_4BDD ) )
        self._id_4BD6._id_4BDD = 0;

    if ( !isdefined( self._id_4BD6._id_9AA8 ) )
        self._id_4BD6._id_9AA8 = 0;

    if ( !isdefined( self._id_4BD6._id_9AA7 ) )
        self._id_4BD6._id_9AA7 = 0;

    if ( !isdefined( self._id_4BD6._id_084D ) )
        self._id_4BD6._id_084D = 1.0;

    self._id_4BD6._id_5EC0 = 0.05;
    self._id_4BD6._id_5EC3 = 1;
    self._id_4BD6._id_5EC4 = 1;
    self._id_4BD6._id_5ECB = 1;
    _id_851A( "face" );

    if ( !isdefined( self._id_4BD6._id_53B9 ) )
        childthread _id_5EC5();

    if ( !isdefined( self._id_4BD6._id_5EBA ) )
        childthread _id_5EBA();

    if ( self._id_4BD6._id_4BE4 == "player" )
        _id_851A( "face2" );

    if ( self._id_4BD6._id_4BE4 == "dynamic" )
    {
        if ( !isdefined( self._id_4BD6._id_9BB1 ) )
            childthread _id_352D();
    }

    if ( self._id_4BD6._id_4BE4 == "position" )
        _id_851A( "face" );

    if ( !isdefined( self._id_4BD6._id_17BD ) )
        childthread _id_17BD();

    if ( !isdefined( self._id_4BD6._id_2604 ) )
        childthread _id_5EBF();

    while ( isdefined( self ) )
    {
        if ( !self._id_4BD6._id_5EC1 || self._id_4BD6._id_6F20 )
        {
            waitframe();
            continue;
        }

        var_4 = ( 0, 0, 0 );

        if ( self._id_4BD6._id_4BE4 == "player" )
            var_4 = level.player geteye();

        if ( isdefined( self._id_4BD6._id_4BE5 ) && self._id_4BD6._id_4BE4 == "object" )
            var_4 = self._id_4BD6._id_4BE5.origin;

        if ( self._id_4BD6._id_4BE4 == "position" && isdefined( self._id_4BD6._id_4BE7 ) )
            var_4 = self._id_4BD6._id_4BE7;

        _id_8467( var_4 );
        wait( self._id_4BD6._id_5EC0 );
    }
}

_id_5EBF()
{
    self._id_4BD6._id_2604 = thisthread;

    while ( isdefined( self._id_4BD6 ) )
    {
        self waittill( "headlook_command", var_0 );

        switch ( var_0 )
        {
            case "headtrack_on":
                self._id_4BD6._id_5EC1 = 1;
                break;
            case "headtrack_off":
                self._id_4BD6._id_5EC1 = 0;
                break;
            default:
                break;
        }
    }
}

_id_85B0( var_0 )
{
    if ( !isdefined( anim._id_4BD6[var_0] ) )
        _id_5DE6( var_0 );

    self._id_4BD6._id_4BD9 = var_0;
}

_id_17BD()
{
    self endon( "death" );
    self._id_4BD6._id_17BD = thisthread;
    self._id_4BD6._id_2F1E = 0;

    for (;;)
    {
        if ( !self._id_4BD6._id_5EC1 || self._id_4BD6._id_6F20 || self._id_4BD6._id_2F1E )
        {
            waitframe();
            continue;
        }

        _id_17BC();
        wait( _func_0A5( _id_41BE( "BLINK_MIN_TIME" ), _id_41BE( "BLINK_MAX_TIME" ) ) );
    }
}

_id_4BE2( var_0, var_1, var_2 )
{
    var_3 = _id_41BE( "SHAKE_TIME" );

    for ( var_4 = 0; var_4 < var_0; var_4++ )
    {
        if ( isdefined( var_1 ) )
            self._id_4BD6._id_4BE9 = var_1;

        if ( isdefined( var_2 ) )
            self._id_4BD6._id_4BDD = var_2;

        wait( var_3 );

        if ( isdefined( var_1 ) )
            self._id_4BD6._id_4BE9 = -1 * var_1;

        if ( isdefined( var_2 ) )
            self._id_4BD6._id_4BDD = -1 * var_2;

        wait( var_3 );
    }

    if ( isdefined( var_1 ) )
        self._id_4BD6._id_4BE9 = 0;

    if ( isdefined( var_2 ) )
        self._id_4BD6._id_4BDD = 0;
}

_id_39A5( var_0 )
{
    var_1["disgust"] = %headtracking_face_disgust;
    var_1["scowl"] = %headtracking_face_scowl;
    var_1["smirk"] = %headtracking_face_smirk;
    var_2 = 1.0;
    var_3 = 1.6;
    var_4 = 1.2;
    self endon( "death" );

    if ( !isdefined( self._id_4BD6._id_31FE ) )
        self._id_4BD6._id_31FE = 0;

    if ( !self._id_4BD6._id_31FE )
    {
        self._id_4BD6._id_2F1E = 1;
        self._id_4BD6._id_31FE = 1;
        self _meth_8146( var_1[var_0], 1.0, var_3, 1 );
        wait( var_3 );
        wait( var_2 );
        self _meth_8146( var_1[var_0], 0.0, var_4, -1 );
        wait( var_4 );
        self._id_4BD6._id_2F1E = 0;
        self._id_4BD6._id_31FE = 0;
    }
}

_id_17BC()
{
    self endon( "death" );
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

_id_5EC5()
{
    self._id_4BD6._id_5ECD = 0.2;

    if ( self _meth_8445( "jnt_eyeball_r" ) == -1 )
    {
        self._id_4BD6._id_5EC3 = 0;

        if ( _func_0C3( self ) )
            self._id_4BD6._id_3995 = self geteye();
        else
            self._id_4BD6._id_3995 = self gettagorigin( "TAG_EYE" );
    }
    else
        self._id_4BD6._id_3995 = self gettagorigin( "jnt_eyeball_r" );

    if ( self _meth_8445( "j_head" ) == -1 )
    {
        self._id_4BD6._id_5EC4 = 0;
        self._id_4BD6._id_4BDB = self.origin;
    }
    else
        self._id_4BD6._id_4BDB = self gettagorigin( "j_head" );

    if ( self _meth_8445( "J_Spine4" ) == -1 )
    {
        self._id_4BD6._id_5ECB = 0;
        self._id_4BD6._id_90F7 = self.origin;
    }
    else
        self._id_4BD6._id_90F7 = self gettagorigin( "J_Spine4" );

    self._id_4BD6._id_5E3F = ( 1, 0, 0 );
    self._id_4BD6._id_53B9 = thisthread;

    while ( isdefined( self._id_4BD6 ) )
    {
        if ( !self._id_4BD6._id_5EC1 || self._id_4BD6._id_6F20 )
        {
            waitframe();
            continue;
        }

        if ( self._id_4BD6._id_5EC3 )
            self._id_4BD6._id_3995 = self gettagorigin( "jnt_eyeball_r" );

        if ( self._id_4BD6._id_5EC4 )
            self._id_4BD6._id_4BDB = self gettagorigin( "j_head" );

        if ( self._id_4BD6._id_5ECB )
            self._id_4BD6._id_90F7 = self gettagorigin( "J_Spine4" );

        if ( self _meth_8445( "jnt_helmet_t" ) != -1 )
            self._id_4BD6._id_5E3F = anglestoforward( self _meth_8181( "jnt_helmet_t" ) );
        else if ( self _meth_8445( "jnt_bridge" ) != -1 )
            self._id_4BD6._id_5E3F = anglestoforward( self _meth_8181( "jnt_bridge" ) );
        else
            self._id_4BD6._id_5E3F = anglestoforward( self _meth_8181( "tag_eye" ) );

        wait( self._id_4BD6._id_5ECD );
    }
}

_id_8467( var_0 )
{
    var_1 = self._id_4BD6._id_3995;
    var_2 = self._id_4BD6._id_4BDB;
    var_3 = self._id_4BD6._id_90F7;
    var_4 = self._id_4BD6._id_5E3F;
    var_5 = [ 0, 0 ];

    if ( self._id_4BD6._id_5EC3 )
    {
        var_5 = _id_4292( var_0, var_1, var_4, ( 0, 0, 0 ) );
        var_6 = 0;
        var_7 = 0;

        if ( self._id_4BD6._id_5ECC == "face" && randomint( 100 ) < _id_41BE( "EYE_JITTER_CHANCE" ) )
        {
            var_8 = _id_41BE( "EYE_JITTER_AMMOUNT" );
            var_7 = _func_0A5( -1 * var_8, var_8 );
            var_6 = _func_0A5( -1 * var_8, var_8 );
        }

        var_9 = _id_41BE( "EYE_PITCH_ADJUSTMENT" );
        _id_8466( "EYE", var_5[1] + var_7 );
        _id_846B( "EYE", var_5[0] * -1.0 + var_6 + var_9 );

        if ( self._id_4BD6._id_5ECC == "face2" )
        {
            if ( self._id_4BD6._id_4BE6 == var_0 )
                self._id_4BD6._id_4BE3++;
            else
                self._id_4BD6._id_4BE3 = 0;

            self._id_4BD6._id_4BE6 = var_0;

            if ( self._id_4BD6._id_5EC2 != ( 0, 0, 0 ) && _func_0A3( 100 ) < _id_41BE( "EYE_DRIFT_REFOCUS_CHANCE" ) || self._id_4BD6._id_4BE3 == 0 )
                self._id_4BD6._id_5EC2 = ( 0, 0, 0 );

            if ( self._id_4BD6._id_5EC2 == ( 0, 0, 0 ) && self._id_4BD6._id_4BE3 > _id_41BE( "EYE_DRIFT_COUNT" ) )
            {
                if ( _func_0A3( 100 ) < _id_41BE( "EYE_DRIFT_CHANCE" ) )
                {
                    var_10 = _id_41BE( "EYE_DRIFT_AMMOUNT_YAW_LEFT" );
                    var_11 = _id_41BE( "EYE_DRIFT_AMMOUNT_YAW_RIGHT" );
                    var_12 = _id_41BE( "EYE_DRIFT_AMMOUNT_PITCH_UP" );
                    var_13 = _id_41BE( "EYE_DRIFT_AMMOUNT_PITCH_DOWN" );
                    var_7 = _func_0A5( -1 * var_10, var_11 );
                    var_6 = _func_0A5( -1 * var_13, var_12 );
                    self._id_4BD6._id_5EC2 = ( var_6, var_7, 0 );

                    if ( _func_0A3( 100 ) < _id_41BE( "EYE_DRIFT_BLINK_CHANCE" ) )
                        thread _id_17BC();
                }
            }

            _id_8466( "EYE", var_5[1] + self._id_4BD6._id_5EC2[1] );
            _id_846B( "EYE", var_5[0] * -1.0 + self._id_4BD6._id_5EC2[0] + var_9 );
            var_5[1] = var_5[1] + self._id_4BD6._id_5EC2[1];
            var_5[0] = var_5[0] + ( self._id_4BD6._id_5EC2[0] + var_9 );
        }
    }

    var_14 = [ 0, 0 ];
    var_15 = 1;
    var_16 = 1;

    if ( self._id_4BD6._id_5EC4 )
    {
        var_17 = self _meth_8181( "J_Head" );
        var_18 = self._id_4BD6._id_0E84["HEAD"];
        var_19 = anim._id_4BD6[self._id_4BD6._id_4BD9]["HEAD"];

        if ( var_18["left"]["current"] > 0 )
            var_20 = self _meth_814B( var_19["left"]["anim"] ) * var_19["left"]["anim_limit"] * -1.0;
        else
            var_20 = self _meth_814B( var_19["right"]["anim"] ) * var_19["right"]["anim_limit"];

        if ( var_18["up"]["current"] > 0 )
            var_21 = self _meth_814B( var_19["up"]["anim"] ) * var_19["up"]["anim_limit"] * -1.0;
        else
            var_21 = self _meth_814B( var_19["down"]["anim"] ) * var_19["down"]["anim_limit"];

        var_17 = _func_110( var_17, ( 0, 0, var_20 ) );
        var_17 = _func_110( var_17, ( 0, var_21, 0 ) );
        var_14 = _id_4293( var_0, var_2, var_17 );
        var_22 = _id_41BE( "EYE_HEAD_YAW_LEFT" );
        var_23 = _id_41BE( "EYE_HEAD_YAW_RIGHT" );
        var_24 = _id_41BE( "EYE_HEAD_YAW_CENTER" );
        var_25 = _id_41BE( "EYE_HEAD_PITCH_UP" );
        var_26 = _id_41BE( "EYE_HEAD_PITCH_DOWN" );
        var_27 = _id_41BE( "EYE_HEAD_PITCH_CENTER" );
        var_28 = _id_41BE( "HEAD_PITCH_ADJUSTMENT" );
        var_15 = _func_22D( var_14[1], [ var_22, var_24, var_23 ] );
        var_16 = _func_22D( var_14[0] * -1.0, [ var_25, var_27, var_26 ] );
        _id_8466( "HEAD", var_14[1] * var_15 + self._id_4BD6._id_4BE9 );
        _id_846B( "HEAD", var_14[0] * -1.0 * var_16 + var_28 + self._id_4BD6._id_4BDD );
        var_29 = _id_41BE( "HEAD_ROLL_LEFT" );
        var_30 = _id_41BE( "HEAD_ROLL_RIGHT" );
        var_31 = _id_41BE( "HEAD_ROLL_CENTER" );
        var_32 = _func_22D( var_14[1] * var_15, [ var_29, var_31, var_30 ] );

        if ( !isdefined( self._id_4BD6._id_4BE0 ) )
            _id_8468( "HEAD", var_14[1] * var_32 );
    }

    if ( self._id_4BD6._id_5ECB )
    {
        var_33 = self _meth_8181( "J_Spine4" );
        var_34 = self._id_4BD6._id_0E84["SPINE"];
        var_35 = anim._id_4BD6[self._id_4BD6._id_4BD9]["SPINE"];

        if ( var_34["left"]["current"] > 0 )
            var_20 = self _meth_814B( var_35["left"]["anim"] ) * var_35["left"]["anim_limit"] * -1.0;
        else
            var_20 = self _meth_814B( var_35["right"]["anim"] ) * var_35["right"]["anim_limit"];

        if ( var_34["up"]["current"] > 0 )
            var_21 = self _meth_814B( var_35["up"]["anim"] ) * var_35["up"]["anim_limit"] * -1.0;
        else
            var_21 = self _meth_814B( var_35["down"]["anim"] ) * var_35["down"]["anim_limit"];

        var_33 = _func_110( var_33, ( 0, 0, var_20 ) );
        var_33 = _func_110( var_33, ( 0, var_21, 0 ) );
        var_36 = _id_4293( var_0, var_3, var_33 );
        var_37 = _id_41BE( "HEAD_TORSO_YAW_LEFT" );
        var_38 = _id_41BE( "HEAD_TORSO_YAW_RIGHT" );
        var_39 = _id_41BE( "HEAD_TORSO_YAW_CENTER" );
        var_40 = _id_41BE( "HEAD_TORSO_PITCH_UP" );
        var_41 = _id_41BE( "HEAD_TORSO_PITCH_DOWN" );
        var_42 = _id_41BE( "HEAD_TORSO_PITCH_CENTER" );
        var_43 = _func_22D( var_36[1], [ var_37, var_39, var_38 ] );
        var_44 = _func_22D( var_36[0] * -1.0, [ var_40, var_42, var_41 ] );
        var_45 = _id_41BE( "TORSO_PITCH_ADJUSTMENT" );
        _id_8466( "SPINE", var_36[1] * var_43 + self._id_4BD6._id_9AA8 );
        _id_846B( "SPINE", var_36[0] * -1.0 * var_44 + var_45 + self._id_4BD6._id_9AA7 );
        var_46 = _id_41BE( "TORSO_ROLL_LEFT" );
        var_47 = _id_41BE( "TORSO_ROLL_RIGHT" );
        var_48 = _id_41BE( "TORSO_ROLL_CENTER" );
        var_49 = _func_22D( var_36[1] * var_43, [ var_46, var_48, var_47 ] );

        if ( !isdefined( self._id_4BD6._id_90F8 ) )
            _id_8468( "SPINE", var_36[1] * var_49 );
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
    self endon( "death" );
    self._id_4BD6._id_5EBA = thisthread;
    var_0 = anim._id_4BD6["COMPONENTS"];
    var_1 = anim._id_4BD6["DIRECTIONS"];
    var_2 = 0.001;

    foreach ( var_4 in var_0 )
    {
        foreach ( var_6 in var_1 )
        {
            self._id_4BD6._id_0E84[var_4][var_6]["current"] = 0.0;
            self._id_4BD6._id_0E84[var_4][var_6]["desired"] = 0.0;
        }
    }

    var_9 = 0;
    self._id_4BD6._id_5ECE = 0.05;

    while ( isdefined( self._id_4BD6 ) )
    {
        if ( !self._id_4BD6._id_5EC1 || self._id_4BD6._id_6F20 )
        {
            var_10 = _id_41BE( "NEUTRAL_RETURN_TIME" );

            if ( !var_9 )
            {
                foreach ( var_4 in var_0 )
                {
                    foreach ( var_6 in var_1 )
                    {
                        if ( self._id_4BD6._id_0E84[var_4][var_6]["current"] != 0 )
                        {
                            self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["anim"], 0, var_10, 1 );
                            self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["root"], 0, var_10, 1 );
                            self._id_4BD6._id_0E84[var_4][var_6]["current"] = 0;
                            self._id_4BD6._id_0E84[var_4][var_6]["desired"] = 0;
                        }
                    }
                }

                var_9 = 1;
            }

            waitframe();
            continue;
        }

        var_9 = 0;

        foreach ( var_4 in var_0 )
        {
            foreach ( var_6 in var_1 )
            {
                if ( self._id_4BD6._id_0E84[var_4][var_6]["current"] != self._id_4BD6._id_0E84[var_4][var_6]["desired"] )
                {
                    self._id_4BD6._id_0E84[var_4][var_6]["current"] = _func_2CA( self._id_4BD6._id_0E84[var_4][var_6]["current"], self._id_4BD6._id_0E84[var_4][var_6]["desired"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["acceleration"] * self._id_4BD6._id_084D );

                    if ( self._id_4BD6._id_0E84[var_4][var_6]["current"] < var_2 )
                        self._id_4BD6._id_0E84[var_4][var_6]["current"] = 0;

                    self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["anim"], self._id_4BD6._id_0E84[var_4][var_6]["current"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["dampening"], 1 );
                    self _meth_8146( anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["root"], self._id_4BD6._id_0E84[var_4][var_6]["current"], anim._id_4BD6[self._id_4BD6._id_4BD9][var_4][var_6]["dampening"], 1 );
                }
            }
        }

        self._id_4BD6._id_084D = _func_2CA( self._id_4BD6._id_084D, 1.0, clamp( _id_41BE( "SPEED_SCALE_DECAY" ), 0, 1.0 ) );
        wait( self._id_4BD6._id_5ECE );
    }
}
