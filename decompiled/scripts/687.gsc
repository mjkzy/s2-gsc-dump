// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52C2()
{
    if ( getdvar( "debug_drones" ) == "" )
        setdvar( "debug_drones", "0" );

    if ( !isdefined( level._id_5EBC ) )
        level._id_341C = 200;

    if ( !isdefined( level._id_6050 ) )
        level._id_6050 = [];

    if ( !isdefined( level._id_6050["allies"] ) )
        level._id_6050["allies"] = 99999;

    if ( !isdefined( level._id_6050["axis"] ) )
        level._id_6050["axis"] = 99999;

    if ( !isdefined( level._id_6050["team3"] ) )
        level._id_6050["team3"] = 99999;

    if ( !isdefined( level._id_6050["neutral"] ) )
        level._id_6050["neutral"] = 99999;

    if ( !isdefined( level._id_6050["corpses"] ) )
        level._id_6050["corpses"] = 32;

    if ( !isdefined( level._id_343C ) )
        level._id_343C = [];

    if ( !isdefined( level._id_343C["allies"] ) )
        level._id_343C["allies"] = _id_0321::_id_947A();

    if ( !isdefined( level._id_343C["axis"] ) )
        level._id_343C["axis"] = _id_0321::_id_947A();

    if ( !isdefined( level._id_343C["team3"] ) )
        level._id_343C["team3"] = _id_0321::_id_947A();

    if ( !isdefined( level._id_343C["neutral"] ) )
        level._id_343C["neutral"] = _id_0321::_id_947A();

    if ( !isdefined( level._id_343C["corpses"] ) )
        level._id_343C["corpses"] = [];

    level._id_3431 = ::_id_341A;
}

_id_341A()
{
    if ( level._id_343C[self.team]._id_0F6D.size >= level._id_6050[self.team] )
    {
        self delete();
        return;
    }

    thread _id_3407( self );

    if ( !isdefined( self._id_0794 ) )
        self._id_0794 = spawnstruct();

    level notify( "new_drone" );
    self _meth_82C3( 1 );
    self._id_0F48 = "soldier";
    _id_02B1::_id_3416();

    if ( isdefined( self._id_8174 ) )
        return;

    thread _id_3422();
    thread _id_340B();

    if ( isdefined( self.team ) && self.team == "axis" )
    {
        thread _id_0321::_id_401F();
        thread _id_02A7::_id_6377();
        self _meth_81B0();
    }

    if ( isdefined( self.target ) )
    {
        if ( !isdefined( self._id_8208 ) )
            thread _id_3423();
        else
            thread _id_3436();
    }

    if ( isdefined( self._id_81F2 ) && self._id_81F2 == 0 )
        return;

    thread _id_3417();
}

_id_3407( var_0 )
{
    _id_0321::_id_947D( level._id_343C[var_0.team], var_0 );
    var_1 = var_0.team;
    var_0 waittill( "death" );

    if ( isdefined( var_0 ) && isdefined( var_0._id_9479 ) )
        _id_0321::_id_947F( level._id_343C[var_1], var_0._id_9479 );
    else
        _id_0321::_id_9480( level._id_343C[var_1] );
}

_id_340B()
{
    _id_3435();

    if ( !isdefined( self ) )
        return;

    var_0 = "stand";

    if ( isdefined( self._id_0EDC ) && isdefined( level._id_3403[self.team][self._id_0EDC] ) && isdefined( level._id_3403[self.team][self._id_0EDC]["death"] ) )
        var_0 = self._id_0EDC;

    var_1 = level._id_3403[self.team][var_0]["death"];

    if ( isdefined( self._id_2A9B ) )
        var_1 = self._id_2A9B;

    if ( _func_0C0( var_1 ) )
        var_1 = common_scripts\utility::random( var_1 );

    self notify( "death" );

    if ( isdefined( level._id_340A ) )
    {
        self thread [[ level._id_340A ]]( var_1 );
        return;
    }

    if ( !( isdefined( self._id_6737 ) && isdefined( self._id_8C85 ) ) )
    {
        if ( isdefined( self._id_6737 ) )
            _id_3429( var_1, "deathplant" );
        else if ( isdefined( self._id_8C85 ) )
        {
            self _meth_8028();
            _id_3429( var_1, "deathplant" );
        }
        else
        {
            _id_3429( var_1, "deathplant" );
            self _meth_8028();
        }
    }

    self _meth_82C2();
    thread _id_3433( 2 );

    if ( isdefined( self ) && isdefined( self._id_6705 ) )
        return;

    level._id_343C["corpses"][level._id_343C["corpses"].size] = self;

    if ( level._id_343C["corpses"].size >= level._id_6050["corpses"] )
    {
        level._id_343C["corpses"][0] delete();
        level._id_343C["corpses"] = common_scripts\utility::_id_0F9A( level._id_343C["corpses"], 0 );
    }

    wait 10;

    while ( isdefined( self ) )
    {
        if ( !common_scripts\utility::within_fov( level.player.origin, level.player.angles, self.origin, 0.5 ) )
        {
            var_2 = common_scripts\utility::_id_0F7E( level._id_343C["corpses"], self );

            if ( isdefined( var_2 ) )
                level._id_343C["corpses"] = common_scripts\utility::_id_0F9A( level._id_343C["corpses"], var_2 );

            self delete();
        }

        wait 5;
    }
}

_id_3422()
{
    self endon( "death" );

    for (;;)
    {
        while ( !isdefined( self._id_0068 ) || !self._id_0068 )
            waitframe();

        var_0 = self.health;
        self.health = 100000;

        while ( isdefined( self._id_0068 ) && self._id_0068 )
            waitframe();

        self.health = var_0;
        waitframe();
    }
}

_id_3435()
{
    self endon( "death" );

    while ( isdefined( self ) )
    {
        self waittill( "damage" );

        if ( isdefined( self._id_0068 ) && self._id_0068 )
        {
            self.health = 100000;
            continue;
        }

        if ( self.health <= 0 )
            break;
    }
}

_id_3433( var_0 )
{
    wait( var_0 );
}

#using_animtree("generic_human");

_id_3428( var_0, var_1 )
{
    if ( isdefined( self._id_341D ) )
        self [[ self._id_341E ]]( var_0, var_1 );
    else
    {
        self _meth_813D( %body, 0.2 );
        self _meth_813C();
        self _meth_810A( "drone_anim", var_0, %body, 1, 0.2, var_1 );
        self._id_3437 = var_0;
    }
}

_id_3429( var_0, var_1 )
{
    if ( self.type == "human" )
        self _meth_813D( %body, 0.2 );

    self _meth_813C();
    var_2 = "normal";

    if ( isdefined( var_1 ) )
        var_2 = "deathplant";

    var_3 = "drone_anim";
    self _meth_8139( var_3, self.origin, self.angles, var_0, var_2 );
    self waittillmatch( "drone_anim", "end" );
}

_id_3410()
{
    var_0 = undefined;

    if ( !isdefined( self ) )
        return;

    if ( !isdefined( self._id_01D0 ) )
        return;

    var_1 = _func_041( self._id_01D0 );
    var_2 = self._id_01D0;

    if ( isdefined( var_1 ) && var_1 != "" )
    {
        _id_0321::_id_2E38( self._id_01D0 );

        if ( isdefined( self._id_95B1 ) )
            var_0 = self._id_95B1;
        else
            var_0 = "tag_weapon_right";

        self detach( var_1, var_0 );
        var_3 = self gettagorigin( var_0 );
        var_4 = self _meth_8181( var_0 );
        var_5 = spawn( "weapon_" + var_2, ( 0, 0, 0 ) );
        var_5.angles = var_4;
        var_5.origin = var_3;
    }
}

_id_3411()
{
    if ( !isdefined( self ) )
        return;

    self waittill( "death" );
    _id_3410();
}

_id_342E( var_0 )
{
    if ( isdefined( anim._id_0F4A[var_0] ) )
    {
        var_1 = anim._id_0F4A[var_0]["idle"]["stand"][0];
        var_1 = common_scripts\utility::_id_0F73( var_1, anim._id_0F4A[var_0]["idle"]["stand"][1] );
        var_2 = anim._id_0F4A[var_0]["idle"]["stand"][0][0];
        self._id_3404 = var_2;
        self._id_3405 = var_1;
        self._id_3418 = 1;
        self._id_3419 = ::_id_3406;
        thread _id_3417( undefined, undefined );
    }
}

_id_3406()
{
    self endon( "death" );
    var_0 = 10;

    if ( !isdefined( self._id_3405 ) || !_func_0C0( self._id_3405 ) )
        return;

    self _meth_813D( %body, 0.2 );
    self _meth_813C();
    var_1 = 1;
    animscripts\face::_id_7498( undefined, "idle", undefined );

    for (;;)
    {
        var_2 = common_scripts\utility::random( self._id_3405 );

        if ( randomint( 100 ) < var_0 || var_1 )
        {
            self _meth_810A( "drone_anim", var_2, %body, 1, 0.2, 1 );
            var_1 = 0;
        }

        self waittillmatch( "drone_anim", "end" );
        self _meth_810A( "drone_anim", self._id_3404, %body, 1, 0.2, 1 );
    }
}

_id_3417( var_0, var_1 )
{
    if ( isdefined( self._id_3418 ) )
        [[ self._id_3419 ]]();
    else if ( isdefined( var_0 ) && isdefined( var_0["script_noteworthy"] ) && isdefined( level._id_3403[self.team][var_0["script_noteworthy"]] ) )
        thread _id_3412( var_0["script_noteworthy"], var_0, var_1 );
    else
    {
        if ( isdefined( self._id_5055 ) )
        {
            _id_3428( self._id_5055, 1 );
            return;
        }

        _id_3428( level._id_3403[self.team]["stand"]["idle"], 1 );
    }
}

_id_3415( var_0, var_1 )
{
    var_2 = var_1["script_noteworthy"];

    if ( !isdefined( level._id_3403[self.team][var_2]["arrival"] ) )
        return var_0;

    var_3 = _func_083( level._id_3403[self.team][var_2]["arrival"], 0, 1 );
    var_3 = length( var_3 );
    var_0 = var_0 - var_3;
    return var_0;
}

_id_3412( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    self endon( "stop_drone_fighting" );
    self._id_0EDC = var_0;
    self._id_A9E9 = undefined;
    var_4 = _func_0A4( 1, 7 );

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( self.team == "axis" )
    {
        if ( var_4 == 1 )
            self._id_A9E9 = "wpn_drone_distant_smg_a";
        else if ( var_4 == 2 )
            self._id_A9E9 = "wpn_drone_distant_smg_b";
        else if ( var_4 == 3 )
            self._id_A9E9 = "wpn_drone_distant_smg_c";
        else if ( var_4 == 4 )
            self._id_A9E9 = "wpn_drone_distant_rifle_a";
        else if ( var_4 == 5 )
            self._id_A9E9 = "wpn_drone_distant_rifle_b";
        else
            self._id_A9E9 = "wpn_drone_distant_rifle_c";
    }
    else if ( var_4 == 1 )
        self._id_A9E9 = "wpn_drone_mid_smg_a";
    else if ( var_4 == 2 )
        self._id_A9E9 = "wpn_drone_mid_smg_b";
    else if ( var_4 == 3 )
        self._id_A9E9 = "wpn_drone_mid_smg_c";
    else if ( var_4 == 4 )
        self._id_A9E9 = "wpn_drone_mid_rifle_a";
    else if ( var_4 == 5 )
        self._id_A9E9 = "wpn_drone_mid_rifle_b";
    else
        self._id_A9E9 = "wpn_drone_mid_rifle_c";

    self.angles = ( 0, self.angles[1], self.angles[2] );

    if ( var_0 == "coverprone" )
        self _meth_82B1( self.origin + ( 0, 0, 8 ), 0.05 );

    self._id_6737 = 1;
    var_5 = level._id_3403[self.team][var_0];
    self._id_2A9B = var_5["death"];

    while ( isdefined( self ) )
    {
        if ( !var_3 && common_scripts\utility::_id_24A6() )
        {
            _id_3429( var_5["idle"][randomint( var_5["idle"].size )] );
            var_3 = 1;
        }

        if ( var_3 || common_scripts\utility::_id_24A6() && !isdefined( self._id_00CA ) )
        {
            var_3 = 0;
            var_6 = 1;

            if ( isdefined( var_5["pop_up_chance"] ) )
                var_6 = var_5["pop_up_chance"];

            var_6 = var_6 * 100;
            var_7 = 1;

            if ( _func_0A3( 100 ) >= var_6 )
                var_7 = 0;

            if ( var_7 == 1 )
            {
                _id_3429( var_5["hide_2_aim"] );
                wait( _func_065( var_5["hide_2_aim"] ) - 0.5 );
            }

            if ( isdefined( var_5["fire"] ) )
            {
                if ( var_0 == "coverprone" && var_7 == 1 )
                    thread _id_3428( var_5["fire_exposed"], 1 );
                else
                    thread _id_3428( var_5["fire"], 1 );

                _id_3413();
            }
            else
                _id_342F();

            if ( var_7 == 1 )
                _id_3429( var_5["aim_2_hide"] );

            _id_3429( var_5["reload"] );
        }
    }
}

_id_3413()
{
    self endon( "death" );
    _id_342F();
    wait( _func_0A5( 0.3, 0.55 ) );
    var_0 = _func_0A4( 2, 6 );

    for ( var_1 = 1; var_1 <= var_0; var_1++ )
    {
        wait( _func_0A5( 0.3, 0.55 ) );
        _id_342F();
    }
}

_id_342F()
{
    self endon( "death" );
    self notify( "firing" );
    self endon( "firing" );

    if ( isdefined( self._id_3239 ) )
        return;

    _id_3430();
    var_0 = %exposed_crouch_shoot_auto_v2;
    self _meth_8140( var_0, 1, 0.2, 1.0 );
    common_scripts\utility::_id_2CBE( 0.25, ::_meth_813D, var_0, 0 );
}

_id_3430()
{
    var_0 = common_scripts\utility::_id_44F5( "pdrone_flash_wv" );

    if ( self.team == "allies" )
        var_0 = common_scripts\utility::_id_44F5( "pdrone_flash_wv" );

    if ( isdefined( self._id_65D3 ) )
        var_0 = common_scripts\utility::_id_44F5( self._id_65D3 );

    if ( !isdefined( self._id_671C ) )
        thread _id_342B( self._id_A9E9 );

    _func_147( var_0, self, "tag_flash" );
}

_id_342B( var_0 )
{
    self playsound( var_0 );
}

_id_3436()
{
    self endon( "death" );
    self waittill( "move" );
    thread _id_3423();
}

_id_409E( var_0 )
{
    var_1 = 170;
    var_2 = 1;
    var_3 = _func_065( var_0 );
    var_4 = _func_083( var_0, 0, 1 );
    var_5 = length( var_4 );

    if ( var_3 > 0 && var_5 > 0 )
    {
        var_1 = var_5 / var_3;
        var_2 = 0;
    }

    if ( isdefined( self._id_342D ) )
        var_1 = self._id_342D;

    var_6 = spawnstruct();
    var_6._id_0E4A = var_2;
    var_6._id_7F72 = var_1;
    var_6._id_0E8B = var_3;
    return var_6;
}

_id_3414()
{
    var_0 = _id_45FE( self.target, self.origin );
    var_1 = var_0[var_0.size - 2]["target"];
    var_2 = _func_0B5( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
    {
        var_3 = _func_1F5( var_0[var_0.size - 1]["origin"], var_0[var_0.size - 1]["origin"] );
        var_2 = var_3[var_3.size - 1];
    }

    return var_2;
}

_id_3423()
{
    self endon( "death" );
    self endon( "drone_stop" );
    waitframe();
    var_0 = _id_45FE( self.target, self.origin );
    var_1 = level._id_3403[self.team]["stand"]["run"];

    if ( isdefined( self._id_7F7E ) )
        var_1 = self._id_7F7E;

    var_2 = _id_409E( var_1 );
    var_3 = var_2._id_7F72;
    var_4 = var_2._id_0E4A;

    if ( isdefined( self._id_3424 ) )
    {
        var_2 = [[ self._id_3424 ]]();

        if ( isdefined( var_2 ) )
        {
            var_1 = var_2._id_7F7E;
            var_3 = var_2._id_7F72;
            var_4 = var_2._id_0E4A;
        }

        var_2 = undefined;
    }

    if ( !var_4 )
        thread _id_3426( var_3 );

    _id_3428( var_1, self._id_64BA );
    var_5 = 0.5;
    var_6 = 0;
    self._id_92CA = 1;
    self._id_28CA = var_0[var_6];
    var_7 = 0;
    var_8 = undefined;

    for (;;)
    {
        if ( !isdefined( var_0[var_6] ) )
            break;

        var_9 = var_0[var_6]["vec"];
        var_10 = self.origin - var_0[var_6]["origin"];
        var_11 = vectordot( vectornormalize( var_9 ), var_10 );

        if ( !isdefined( var_0[var_6]["dist"] ) )
            break;

        var_12 = var_11 + level._id_341C;

        while ( var_12 > var_0[var_6]["dist"] )
        {
            var_12 = var_12 - var_0[var_6]["dist"];
            var_6++;

            if ( isdefined( var_8 ) )
            {
                if ( var_6 == 0 )
                {

                }

                if ( !isdefined( self._id_16FF ) )
                    self._id_16FF = self._id_3437;

                var_13 = level._id_3403[self.team]["stairs"][var_8];
                _id_3428( var_13, self._id_64BA );
                var_7 = 1;
            }

            if ( !isdefined( var_0[var_6]["dist"] ) )
            {
                self _meth_82B8( vectortoangles( var_0[var_0.size - 1]["vec"] ), var_5 );
                var_14 = distance( self.origin, var_0[var_0.size - 1]["origin"] );
                var_15 = var_14 / ( var_3 * self._id_64BA );
                var_16 = var_0[var_0.size - 1]["origin"] + ( 0, 0, 100 );
                var_17 = var_0[var_0.size - 1]["origin"] - ( 0, 0, 100 );
                var_18 = _func_080( var_16, var_17 );

                if ( getdvar( "debug_drones" ) == "1" )
                {
                    thread common_scripts\utility::_id_33BA( var_16, var_17, 1, 1, 1, var_5 );
                    thread common_scripts\utility::_id_33BA( self.origin, var_18, 0, 0, 1, var_5 );
                }

                self _meth_82B1( var_18, var_15 );
                wait( var_15 );
                self notify( "goal" );
                thread _id_214D();
                thread _id_3417( var_0[var_0.size - 1], var_18 );
                return;
            }

            if ( !isdefined( var_0[var_6] ) )
            {
                self notify( "goal" );
                thread _id_3417();
                return;
            }
        }

        if ( isdefined( self._id_3424 ) )
        {
            var_2 = [[ self._id_3424 ]]();

            if ( isdefined( var_2 ) )
            {
                if ( var_2._id_7F7E != var_1 )
                {
                    var_1 = var_2._id_7F7E;
                    var_3 = var_2._id_7F72;
                    var_4 = var_2._id_0E4A;

                    if ( !var_4 )
                        thread _id_3426( var_3 );
                    else
                        self notify( "drone_move_z" );

                    _id_3428( var_1, self._id_64BA );
                }
            }
        }

        self._id_28CA = var_0[var_6];
        var_19 = var_0[var_6]["vec"] * var_12;
        var_19 = var_19 + var_0[var_6]["origin"];
        var_20 = var_19;
        var_16 = var_20 + ( 0, 0, 100 );
        var_17 = var_20 - ( 0, 0, 100 );
        var_20 = _func_080( var_16, var_17 );

        if ( !var_4 )
            self._id_341B = var_20;

        if ( getdvar( "debug_drones" ) == "1" )
        {
            thread common_scripts\utility::_id_33BA( var_16, var_17, 1, 1, 1, var_5 );
            thread _id_33C5( var_20, 1, 0, 0, 16, var_5 );
        }

        var_21 = vectortoangles( var_20 - self.origin );
        self _meth_82B8( ( 0, var_21[1], 0 ), var_5 );
        var_22 = var_3 * var_5 * self._id_64BA;
        var_23 = vectornormalize( var_20 - self.origin );
        var_19 = var_23 * var_22;
        var_19 = var_19 + self.origin;

        if ( getdvar( "debug_drones" ) == "1" )
            thread common_scripts\utility::_id_33BA( self.origin, var_19, 0, 0, 1, var_5 );

        self _meth_82B1( var_19, var_5 );
        wait( var_5 );

        if ( isdefined( self._id_28CA["script_noteworthy"] ) && ( self._id_28CA["script_noteworthy"] == "stairs_start_up" || self._id_28CA["script_noteworthy"] == "stairs_start_down" ) )
        {
            var_24 = strtok( self._id_28CA["script_noteworthy"], "_" );
            var_8 = var_24[2];
        }
        else if ( var_7 == 1 )
        {
            if ( isdefined( self._id_28CA["script_noteworthy"] ) && self._id_28CA["script_noteworthy"] == "stairs_end" )
            {
                var_25 = self._id_16FF;
                _id_3428( var_25, self._id_64BA );
                var_7 = 0;
                var_8 = undefined;
            }
        }
    }

    thread _id_3417();
}

_id_3426( var_0 )
{
    self endon( "death" );
    self endon( "drone_stop" );
    self notify( "drone_move_z" );
    self endon( "drone_move_z" );
    var_1 = 0.05;

    for (;;)
    {
        if ( isdefined( self._id_341B ) && var_0 > 0 )
        {
            var_2 = self._id_341B[2] - self.origin[2];
            var_3 = _func_0E1( self._id_341B, self.origin );
            var_4 = var_3 / var_0;

            if ( var_4 > 0 && var_2 != 0 )
            {
                var_5 = _func_0AE( var_2 ) / var_4;
                var_6 = var_5 * var_1;

                if ( var_2 >= var_6 )
                    self.origin = ( self.origin[0], self.origin[1], self.origin[2] + var_6 );
                else if ( var_2 <= var_6 * -1 )
                    self.origin = ( self.origin[0], self.origin[1], self.origin[2] - var_6 );
            }
        }

        wait( var_1 );
    }
}

_id_4376( var_0 )
{
    return getentarray( var_0, "targetname" );
}

_id_4378( var_0 )
{
    return _func_0B6( var_0, "targetname" );
}

_id_437A( var_0 )
{
    return common_scripts\utility::_id_46B7( var_0, "targetname" );
}

_id_45FE( var_0, var_1 )
{
    var_2 = [];
    var_2[0]["origin"] = var_1;
    var_2[0]["dist"] = 0;
    var_3 = undefined;
    var_3 = var_0;
    var_4["entity"] = ::_id_4376;
    var_4["node"] = ::_id_4378;
    var_4["struct"] = ::_id_437A;
    var_5 = undefined;
    var_6 = [[ var_4["entity"] ]]( var_3 );
    var_7 = [[ var_4["node"] ]]( var_3 );
    var_8 = [[ var_4["struct"] ]]( var_3 );

    if ( var_6.size )
        var_5 = "entity";
    else if ( var_7.size )
        var_5 = "node";
    else if ( var_8.size )
        var_5 = "struct";

    var_9 = var_2.size;

    for (;;)
    {
        var_10 = [[ var_4[var_5] ]]( var_3 );
        var_11 = common_scripts\utility::random( var_10 );

        if ( !isdefined( var_11 ) )
            break;

        var_9 = var_2.size;
        var_12 = var_11.origin;

        if ( isdefined( var_11.radius ) )
        {
            if ( !isdefined( self._id_343B ) )
                self._id_343B = -1 + _func_0A3( 2 );

            if ( !isdefined( var_11.angles ) )
                var_11.angles = ( 0, 0, 0 );

            var_13 = anglestoforward( var_11.angles );
            var_14 = anglestoright( var_11.angles );
            var_15 = anglestoup( var_11.angles );
            var_16 = ( 0, self._id_343B * var_11.radius, 0 );
            var_12 = var_12 + var_13 * var_16[0];
            var_12 = var_12 + var_14 * var_16[1];
            var_12 = var_12 + var_15 * var_16[2];
        }

        var_2[var_9]["origin"] = var_12;
        var_2[var_9]["target"] = var_11.target;

        if ( isdefined( self.script_delay ) )
            var_2[var_9]["delay"] = var_11.script_delay;

        if ( isdefined( var_11._id_81A3 ) )
            var_2[var_9]["script_flag_wait"] = var_11._id_81A3;

        if ( isdefined( var_11._id_8154 ) )
            var_2[var_9]["script_delay_min"] = var_11._id_8154;

        if ( isdefined( var_11._id_8153 ) )
            var_2[var_9]["script_delay_max"] = var_11._id_8153;

        if ( isdefined( self._id_8260 ) && self._id_8260 == "use_last_node_angles" && isdefined( var_11.angles ) )
            var_2[var_9]["angles"] = var_11.angles;

        if ( isdefined( var_11._id_0165 ) )
            var_2[var_9]["script_noteworthy"] = var_11._id_0165;

        if ( isdefined( var_11._id_0164 ) )
            var_2[var_9]["script_linkname"] = var_11._id_0164;

        var_2[var_9 - 1]["dist"] = distance( var_2[var_9]["origin"], var_2[var_9 - 1]["origin"] );
        var_2[var_9 - 1]["vec"] = vectornormalize( var_2[var_9]["origin"] - var_2[var_9 - 1]["origin"] );

        if ( !isdefined( var_2[var_9 - 1]["target"] ) )
            var_2[var_9 - 1]["target"] = var_11.targetname;

        if ( !isdefined( var_2[var_9 - 1]["script_noteworthy"] ) && isdefined( var_11._id_0165 ) )
            var_2[var_9 - 1]["script_noteworthy"] = var_11._id_0165;

        if ( !isdefined( var_2[var_9 - 1]["script_linkname"] ) && isdefined( var_11._id_0164 ) )
            var_2[var_9 - 1]["script_linkname"] = var_11._id_0164;

        if ( !isdefined( var_11.target ) )
            break;

        var_3 = var_11.target;
    }

    if ( isdefined( self._id_8260 ) && self._id_8260 == "use_last_node_angles" && isdefined( var_2[var_9]["angles"] ) )
        var_2[var_9]["vec"] = anglestoforward( var_2[var_9]["angles"] );
    else
        var_2[var_9]["vec"] = var_2[var_9 - 1]["vec"];

    var_11 = undefined;
    return var_2;
}

_id_33C5( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = var_0 + ( var_4, 0, 0 );
    var_7 = var_0 - ( var_4, 0, 0 );
    thread common_scripts\utility::_id_33BA( var_6, var_7, var_1, var_2, var_3, var_5 );
    var_6 = var_0 + ( 0, var_4, 0 );
    var_7 = var_0 - ( 0, var_4, 0 );
    thread common_scripts\utility::_id_33BA( var_6, var_7, var_1, var_2, var_3, var_5 );
    var_6 = var_0 + ( 0, 0, var_4 );
    var_7 = var_0 - ( 0, 0, var_4 );
    thread common_scripts\utility::_id_33BA( var_6, var_7, var_1, var_2, var_3, var_5 );
}

_id_214D()
{
    if ( !isdefined( self ) )
        return;

    if ( !isdefined( self._id_0165 ) )
        return;

    switch ( self._id_0165 )
    {
        case "delete_on_goal":
            if ( isdefined( self._id_5F6E ) )
                _id_0321::_id_93D8();

            self delete();
            break;
        case "die_on_goal":
            self _meth_805A();
            break;
    }
}
