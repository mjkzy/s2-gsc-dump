// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_51FB()
{
    thread _id_14D1();
}

_id_14D1()
{
    self._id_29B1 = [];
    self._id_3785 = [];
    self._id_3786 = 0;
    thread _id_14D0();
    var_0 = spawnstruct();
    var_0.name = "prop_out_le";
    var_0._id_56C0 = 0;
    self._id_3785[self._id_3785.size] = var_0;
    var_0 = spawnstruct();
    var_0.name = "prop_in_le";
    var_0._id_56C0 = 0;
    self._id_3785[self._id_3785.size] = var_0;
    var_0 = spawnstruct();
    var_0.name = "prop_out_ri";
    var_0._id_56C0 = 0;
    self._id_3785[self._id_3785.size] = var_0;
    var_0 = spawnstruct();
    var_0.name = "prop_in_ri";
    var_0._id_56C0 = 0;
    self._id_3785[self._id_3785.size] = var_0;
    thread _id_14C9();
}

_id_14C9()
{
    self endon( "b17_shot_down" );
    thread _id_14DA();
    var_0 = common_scripts\utility::_id_44F5( "b17_dmg_impact" );
    var_1 = common_scripts\utility::_id_44F5( "b17_dmg_impact_notrail" );
    var_2 = 0;
    var_3 = 0.2;

    while ( !maps\mp\gametypes\_raid_bomber::b17_is_dead() )
    {
        self waittill( "damage", var_4, var_5, var_6, var_7, var_8 );

        if ( !isdefined( var_7 ) )
            continue;

        var_9 = 0;
        var_10 = [];

        foreach ( var_12 in level.players )
        {
            if ( isdefined( var_12.b17 ) && isalive( var_12 ) && self == var_12.b17 )
                var_10 = common_scripts\utility::_id_0F6F( var_10, var_12 );
        }

        if ( var_10.size > 0 && gettime() - var_2 > var_3 * 1000 )
        {
            _func_17F( 0.15, var_3, self.origin, 5000, var_10 );
            var_2 = gettime();
        }

        if ( randomint( 100 ) > 50 && !var_9 )
            var_14 = 1;
        else
            var_14 = 0;

        if ( var_14 && self._id_29B1.size < 4 )
        {
            var_15 = _id_0502::raid_spawn_tag_origin();
            var_15.fx = var_0;
            var_15.origin = var_7;
            var_15.angles = self _meth_8181( "body_animate_jnt" );
            var_15 _meth_8055( self, "body_animate_jnt" );
            self._id_29B1[self._id_29B1.size] = var_15;
            _func_147( var_15.fx, var_15, "tag_origin" );
        }
        else
            playfx( var_1, var_7, anglestoforward( self.angles ), anglestoup( self.angles ) );

        if ( 0 && self.health < self.maxhealth * 0.5 )
        {
            var_16 = _id_14D4( var_7 );

            if ( isdefined( var_16 ) && !var_16._id_56C0 )
                _id_14D6( var_16 );
        }
    }

    self notify( "b17_shot_down" );
}

_id_14C4( var_0 )
{
    var_1 = anglestoforward( self.angles );
    var_2 = anglestoright( self.angles );
    var_3 = self gettagorigin( "body_animate_jnt" );

    if ( isdefined( self._id_29B1 ) )
    {
        var_4 = common_scripts\utility::_id_44F5( "b17_dmg_impact" );
        var_5 = 0;

        foreach ( var_7 in self._id_29B1 )
        {
            var_8 = var_7.origin - var_3;

            if ( var_0 == "left" || var_0 == "right" )
            {
                var_9 = vectordot( var_8, var_2 );

                if ( var_0 == "left" && var_9 < 0 || var_0 == "right" && var_9 > 0 )
                {
                    _func_148( var_4, var_7, "tag_origin" );
                    var_5++;
                    continue;
                }
            }

            if ( var_0 == "tail" )
            {
                var_9 = vectordot( var_8, var_1 );

                if ( var_9 < 0 )
                {
                    _func_148( var_4, var_7, "tag_origin" );
                    var_5++;
                    continue;
                }
            }

            if ( var_0 == "all" )
            {
                _func_148( var_4, var_7, "tag_origin" );
                var_5++;
                continue;
            }
        }
    }

    if ( 0 && isdefined( self._id_3785 ) )
    {
        foreach ( var_12 in self._id_3785 )
        {
            if ( var_0 == "left" || var_0 == "right" )
            {
                var_8 = self gettagorigin( var_12.name ) - var_3;
                var_9 = vectordot( var_8, var_2 );

                if ( var_0 == "left" && var_9 < 0 || var_0 == "right" && var_9 > 0 )
                {
                    _id_14D2( var_12 );
                    continue;
                }

                if ( !var_12._id_56C0 )
                {
                    _id_14D6( var_12 );
                    continue;
                }
            }

            if ( var_0 == "all" )
            {
                _id_14D2( var_12 );
                continue;
            }
        }
    }
}

_id_14C7( var_0 )
{
    wait( var_0 );
    thread _id_14C4( "right" );
}

_id_14C6( var_0 )
{
    wait( var_0 );
    thread _id_14C4( "left" );
}

_id_14C8( var_0 )
{
    wait( var_0 );
    thread _id_14C4( "tail" );
}

_id_14C5( var_0 )
{
    wait( var_0 );
    thread _id_14C4( "all" );
}

_id_14D0()
{
    self waittill( "b17_remove" );

    if ( isdefined( self._id_29B1 ) )
    {
        foreach ( var_1 in self._id_29B1 )
        {
            _func_148( var_1.fx, var_1, "tag_origin" );
            var_1 delete();
        }
    }

    if ( isdefined( self._id_3785 ) )
    {
        foreach ( var_4 in self._id_3785 )
        {
            if ( isdefined( var_4._id_95A6 ) )
            {
                _func_148( var_4._id_95A6.fx, var_4._id_95A6, "tag_origin" );
                var_4._id_95A6 delete();
            }
        }
    }
}

b17_check_health_and_remove_fx()
{
    if ( self.health < self.maxhealth * 0.5 )
        return;

    thread _id_14C5( 0 );
}

_id_14D4( var_0 )
{
    var_1 = undefined;
    var_2 = 300;

    foreach ( var_4 in self._id_3785 )
    {
        var_5 = distance( var_0, self gettagorigin( var_4.name ) );

        if ( var_5 < var_2 )
        {
            if ( !isdefined( var_1 ) )
                var_1 = var_4;

            if ( var_5 < distance( var_0, self gettagorigin( var_1.name ) ) )
                var_1 = var_4;
        }
    }

    return var_1;
}

_id_14D6( var_0 )
{
    var_1 = _id_0502::raid_spawn_tag_origin();
    var_1.origin = self gettagorigin( var_0.name );
    var_1.angles = self _meth_8181( "body_animate_jnt" );
    var_1.fx = common_scripts\utility::_id_44F5( "b17_dmg_engine" );
    var_1 _meth_8055( self, "body_animate_jnt" );
    var_0._id_95A6 = var_1;
    var_0._id_56C0 = 1;
    self._id_3786++;
    _func_147( var_0._id_95A6.fx, var_0._id_95A6, "tag_origin" );
    var_2 = var_1 _id_02F2::_id_8004( "bulge_b17_fire_lp" );
}

_id_14D2( var_0 )
{
    if ( !isdefined( var_0._id_95A6 ) )
        return;

    _func_148( var_0._id_95A6.fx, var_0._id_95A6, "tag_origin" );
    var_0._id_56C0 = 0;
    self._id_3786--;
    self _meth_8614();
}

_id_9193()
{
    var_0 = [ "blg_b17_lp_1", "blg_b17_lp_2" ];
    var_1 = "blg_b17_int_lp";

    if ( _id_02EF::_id_56DB( self ) == 0 )
        return;

    if ( !isdefined( level.players ) || level.players.size == 0 )
    {
        level waittill( "connected", var_2 );
        var_2 waittill( "spawned_player" );
    }

    waitframe();

    if ( isdefined( self._id_5F03 ) == 0 )
    {
        var_3 = _id_02EF::_id_42DD( var_0, "b17_engine_aliases", 1 );
        self._id_5F04 = "stop_engine_loop_" + self getentitynumber();
        self._id_5F03 = _id_02F2::_id_8004( var_3, self._id_5F04, 0, 1.5, 1, ( 0, 0, 200 ) );
        self._id_5F03 = _id_02F2::_id_8004( var_1, self._id_5F04, 0, 1.5, 1, ( 0, 0, 200 ) );
    }
}

_id_14DA()
{
    if ( _id_02EF::_id_56DB( self ) == 0 )
        return;

    self endon( "b17_shot_down" );
    level endon( "dogfight_done" );
    self endon( "b17_death_sound" );
    self endon( "death" );
    thread _id_9193();
}
