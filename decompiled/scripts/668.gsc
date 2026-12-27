// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._effect["_breach_doorbreach_detpack"] = loadfx( "vfx/test/test_fx" );
    level._effect["_breach_doorbreach_kick"] = loadfx( "vfx/test/test_fx" );
    level.scr_sound["breach_wooden_door"] = "";
    level.scr_sound["breach_wood_door_kick"] = "wood_door_kick";
    common_scripts\utility::flag_init( "begin_the_breach" );
}

_id_1B8D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "breach_abort" );

    if ( isdefined( var_5 ) && var_5 == 0 )
        anim._id_3BC7["scripted"] = ::_id_1B86;

    self._id_3D5A = 0;
    self._id_2450 = undefined;
    self._id_0EB4 = undefined;
    self._id_1B92 = 0;
    self._id_1B94 = 0;
    self._id_1B95 = 0;
    self._id_8C6B = 0;
    self._id_7ABF = 0;
    self._id_0B3F = 0;
    self._id_0848 = 0;
    self._id_23DE = 0;
    self._id_4B63 = 1;
    self._id_4B68 = 0;
    self._id_4E04 = 0;
    var_6 = getentarray( self.targetname, "targetname" );
    var_7 = self.targetname;
    self._id_807C = "badplace_" + var_7;
    self._id_14F5 = _func_18E( "badplace_" + var_7, "targetname" );

    if ( isdefined( self._id_14F5 ) )
    {

    }

    self._id_1B98 = _func_18E( "trigger_" + var_7, "targetname" );

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( isdefined( self._id_1B98 ) )
    {
        switch ( self._id_1B98.classname )
        {
            case "trigger_use":
                self._id_9DBE = var_2;
                break;
            case "trigger_use_touch":
                self._id_9DBE = var_2;
                break;
            case "trigger_radius":
                break;
            case "trigger_multiple":
                break;
            default:
                break;
        }
    }

    switch ( var_1 )
    {
        case "explosive_breach_left":
            break;
        case "shotgunhinges_breach_left":
            break;
        case "flash_breach_no_door_right":
            self._id_4B63 = 0;
            self._id_4B68 = 1;
            break;
        default:
            break;
    }

    if ( self._id_4B63 == 1 )
    {
        self._id_3570 = _func_18E( self.script_exploder, "script_linkname" );

        if ( self._id_3570.classname == "script_model" )
        {
            self._id_0EB4 = spawn( "script_origin", self._id_3570.origin );
            self._id_0EB4.angles = self._id_3570.angles;
        }
        else if ( self._id_3570.classname == "script_brushmodel" )
        {
            self._id_0EB4 = _func_18E( self._id_3570.target, "targetname" );
            self._id_3570._id_A2B6 = anglestoforward( self._id_0EB4.angles );
        }

        self._id_0EB4.type = "Cover Right";
        self._id_359A = _func_18E( self._id_3570.script_exploder, "script_linkname" );
        self._id_505B = self._id_359A._id_8186;
    }
    else if ( self._id_4B63 == 0 )
        self._id_0EB4 = _func_18E( self.script_exploder, "script_linkname" );

    if ( self._id_4B68 == 1 )
    {
        self._id_4869 = _func_18E( "flashthrow_" + var_7, "targetname" );
        self._id_4865 = _func_18E( self._id_4869.target, "targetname" );
    }

    thread _id_1B80( var_0 );
    thread _id_1B82( var_0 );
    thread _id_1B88( var_1, var_4 );
    var_8 = 0;

    for ( var_9 = 0; var_9 < var_0.size; var_9++ )
    {
        if ( isdefined( var_0[var_9]._id_3C64 ) )
        {
            var_8++;
            self._id_2450 = var_0[var_9];
        }
    }

    if ( var_8 > 0 )
    {

    }
    else
        self._id_2450 = common_scripts\utility::_id_4461( self._id_0EB4.origin, var_0 );

    if ( var_0.size == 1 )
        self._id_8C6B = 1;

    for ( var_9 = 0; var_9 < var_0.size; var_9++ )
        var_0[var_9] thread _id_1B93( self, var_1, var_5 );

    while ( self._id_1B94 < var_0.size )
        waitframe();

    self notify( "ready_to_breach" );
    self._id_7ABF = 1;

    if ( isdefined( self._id_1B98 ) )
    {
        self._id_1B98 thread _id_1B8F( self );
        self waittill( "execute_the_breach" );
    }
    else
        self notify( "execute_the_breach" );

    common_scripts\utility::flag_set( "begin_the_breach" );
    self._id_0848 = 1;

    if ( isdefined( var_3 ) && var_3 == 1 )
    {
        var_10 = getentarray( "hostiles_" + var_7, "targetname" );
        self waittill( "spawn_hostiles" );
        _id_902F( var_10 );
        self._id_4E04 = 1;
    }

    if ( isdefined( self._id_14F5 ) )
        _func_01E( self._id_807C, -1, self._id_14F5.origin, self._id_14F5.radius, 200, "bad_guys" );

    var_11 = _func_0CB( "bad_guys" );
    var_12 = [];

    for ( var_9 = 0; var_9 < var_11.size; var_9++ )
    {
        if ( var_11[var_9] istouching( self ) )
            var_12[var_12.size] = var_11[var_9];
    }

    if ( var_12.size > 0 )
        common_scripts\utility::_id_0FB2( var_12, ::_id_1B85, self );

    while ( !self._id_0B3F )
        waitframe();

    self notify( "breach_complete" );

    if ( !var_12.size )
        return;

    while ( !self._id_23DE )
    {
        waitframe();

        for ( var_9 = 0; var_9 < var_12.size; var_9++ )
        {
            if ( !isalive( var_12[var_9] ) )
                var_12 = common_scripts\utility::_id_0F93( var_12, var_12[var_9] );

            if ( var_12.size == 0 )
                self._id_23DE = 1;
        }
    }
}

_id_1B84()
{
    while ( self._id_1B96 == 1 )
    {
        self waittillmatch( "single anim", "fire" );
        self._id_0794._id_5BDA = gettime();
    }
}

_id_1B93( var_0, var_1, var_2 )
{
    self._id_1B96 = 1;
    self._id_1B91 = undefined;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    self _meth_819E( 1 );
    thread _id_475B();
    var_0 endon( "breach_abort" );
    self._id_36B6 = "stop_idle_" + self getentitynumber();
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;

    if ( self == var_0._id_2450 )
        var_3 = "01";
    else
        var_3 = "02";

    if ( var_0._id_8C6B == 1 && var_1 == "explosive_breach_left" )
        var_3 = "02";

    switch ( var_1 )
    {
        case "explosive_breach_left":
            if ( isdefined( self._id_A1FB ) && self._id_A1FB == 0 )
                var_4 = "detcord_stack_left_start_no_approach_" + var_3;
            else
                var_4 = "detcord_stack_left_start_" + var_3;

            var_5 = "detcord_stack_leftidle_" + var_3;
            var_6 = "detcord_stack_leftbreach_" + var_3;
            break;
        case "shotgunhinges_breach_left":
            var_4 = "shotgunhinges_breach_left_stack_start_" + var_3;
            var_5 = "shotgunhinges_breach_left_stack_idle_" + var_3;
            var_6 = "shotgunhinges_breach_left_stack_breach_" + var_3;
            break;
        case "flash_breach_no_door_right":
            if ( var_0._id_8C6B == 1 )
            {
                var_4 = "flash_stack_right_start_single";
                var_5 = "flash_stack_right_idle_single";
                var_6 = "flash_stack_right_breach_single";
                var_7 = "flash_stack_right_flash_single";
            }
            else
            {
                var_4 = "flash_stack_right_start_" + var_3;
                var_5 = "flash_stack_right_idle_" + var_3;
                var_6 = "flash_stack_right_breach_" + var_3;
                var_7 = "flash_stack_right_flash_" + var_3;
            }

            break;
        default:
            break;
    }

    _id_1B8C( 64 );

    if ( !isdefined( self._id_A1FB ) || self._id_A1FB )
        var_0._id_0EB4 _id_0293::_id_0E0F( self, var_4 );
    else
    {
        self._id_016D = var_0._id_0EB4;
        var_0._id_0EB4 _id_0293::_id_0E10( self, var_4 );
    }

    var_0._id_0EB4 _id_0293::_id_0E07( self, var_4 );
    var_0._id_0EB4 thread _id_0293::_id_0E0D( self, var_5, self._id_36B6 );
    self._id_8695 = self.origin;
    var_0._id_1B94++;
    self._id_016D = undefined;
    var_0 waittill( "execute_the_breach" );

    if ( !var_0._id_3D5A && isdefined( var_7 ) )
    {
        var_0._id_0EB4 notify( self._id_36B6 );
        var_0._id_0EB4 thread _id_0293::_id_0E07( self, var_7 );
        wait 1;

        if ( var_3 == "02" || var_0._id_8C6B == 1 )
        {
            var_8 = "J_Mid_LE_1";
            self attach( "projectile_m84_flashbang_grenade", var_8 );
            var_9 = self._id_00B4;
            self._id_00B4 = "flash_grenade";
            self._id_00B2++;

            if ( var_3 == "02" )
                self waittillmatch( "single anim", "grenade_throw" );

            if ( var_0._id_8C6B == 1 && var_3 == "01" )
                self waittillmatch( "single anim", "fire" );

            self _meth_8040( var_0._id_4869.origin, var_0._id_4865.origin, level._id_505D );
            self detach( "projectile_m84_flashbang_grenade", var_8 );
            self._id_00B4 = var_9;
            self._id_00B2 = 0;
        }

        self waittillmatch( "single anim", "end" );
        var_0._id_0EB4 thread _id_0293::_id_0E0D( self, var_5, self._id_36B6 );
        wait 0.1;
    }

    var_0._id_0EB4 notify( self._id_36B6 );

    if ( var_2 == 0 )
        self._id_1B91 = 1;

    var_0._id_0EB4 thread _id_0293::_id_0E07( self, var_6 );

    if ( var_1 == "explosive_breach_left" )
    {
        if ( var_3 == "02" )
        {
            thread _id_2E48( var_0 );
            self waittillmatch( "single anim", "pull fuse" );
            wait 1;
            var_0 notify( "spawn_hostiles" );
            var_0 notify( "detpack_about_to_blow" );
            self waittillmatch( "single anim", "explosion" );
            var_0 notify( "detpack_detonated" );
            var_0._id_1B92 = 1;
            var_0._id_3570 thread _id_326F( "explosive", var_0 );
            var_0 notify( "play_breach_fx" );
        }
    }
    else if ( var_1 == "shotgunhinges_breach_left" )
    {
        if ( var_3 == "01" )
        {
            var_0 notify( "spawn_hostiles" );
            self waittillmatch( "single anim", "kick" );
            var_0._id_3570 thread _id_326F( "shotgun", var_0 );
            var_0 notify( "play_breach_fx" );
        }
    }
    else if ( var_1 == "flash_breach_no_door_right" )
    {

    }

    self waittillmatch( "single anim", "end" );
    self notify( "breach_complete" );

    if ( var_2 == 0 )
        self._id_1B91 = undefined;

    if ( isdefined( level._id_3EA7 ) )
        self thread [[ level._id_3EA7 ]]( var_0 );

    var_0._id_0B3F = 1;
    self _meth_819E( 0 );
    _id_1B89();

    while ( !var_0._id_23DE )
        waitframe();

    self._id_1B96 = 0;
}

_id_1B86()
{
    if ( isdefined( self._id_1B91 ) )
        return;

    animscripts\notetracks::_id_3BD0();
}

_id_2E48( var_0 )
{
    thread _id_8F31( var_0 );
    self waittillmatch( "single anim", "attach prop right" );
    var_1 = "TAG_INHAND";
    self attach( "weapon_detcord", var_1 );
    self waittillmatch( "single anim", "detach prop right" );
    var_2 = self gettagorigin( var_1 );
    var_3 = self _meth_8181( var_1 );
    self detach( "weapon_detcord", var_1 );
    var_4 = spawn( "script_model", var_2 );
    var_4 setmodel( "weapon_detcord" );
    var_4.angles = var_3;
    var_0 waittill( "detpack_detonated" );
    radiusdamage( var_4.origin, 64, 50, 25 );
    var_4 delete();
}

_id_8F31( var_0 )
{
    self waittillmatch( "single anim", "sound effect" );
    thread common_scripts\utility::_id_71A9( "detpack_plant_arming", var_0._id_0EB4.origin );
}

_id_1B85( var_0 )
{
    self endon( "death" );
    var_0 endon( "breach_aborted" );
    var_0 waittill( "detpack_detonated" );

    if ( distance( self.origin, var_0._id_0EB4.origin ) <= level._id_2E6E )
    {
        level._id_94BA++;

        if ( level._id_94BA > 2 )
            level._id_94BA = 1;

        var_1 = "exposed_flashbang_v" + level._id_94BA;
        self._id_0013 = 1;
        _id_0293::_id_0E08( self, "gravity", var_1 );
        _id_1B89();
    }
}

_id_1B8F( var_0 )
{
    var_0 endon( "execute_the_breach" );
    var_0 endon( "breach_aborted" );
    thread _id_1B8E( var_0 );
    self waittill( "trigger" );
    var_0 notify( "execute_the_breach" );
}

_id_1B8E( var_0 )
{
    var_0 waittill( "execute_the_breach" );
    common_scripts\utility::_id_9D9F();

    if ( isdefined( var_0._id_356D ) )
        var_0._id_356D delete();
}

_id_1B80( var_0 )
{
    self endon( "breach_complete" );
    self waittill( "breach_abort" );
    self._id_23DE = 1;
    thread _id_1B82( var_0 );
}

_id_1B82( var_0 )
{
    while ( !self._id_23DE )
        waitframe();

    if ( isdefined( self._id_14F5 ) )
        _func_01D( self._id_807C );

    while ( !self._id_23DE )
        waitframe();

    common_scripts\utility::_id_0FB2( var_0, ::_id_1B81, self );
}

_id_1B81( var_0 )
{
    self endon( "death" );
    _id_1B89();
    _id_1B8A();
    var_0._id_0EB4 notify( self._id_36B6 );
    self notify( "stop_infinite_ammo" );
    self _meth_819E( 0 );
}

_id_1B88( var_0, var_1 )
{
    self endon( "breach_aborted" );
    self endon( "breach_complete" );

    switch ( var_0 )
    {
        case "explosive_breach_left":
            self waittill( "play_breach_fx" );
            common_scripts\_exploder::exploder( self._id_505B );
            thread common_scripts\utility::_id_71A9( level.scr_sound["breach_wooden_door"], self._id_359A.origin );

            if ( var_1 )
                playfx( level._effect["_breach_doorbreach_detpack"], self._id_359A.origin, anglestoforward( self._id_359A.angles ) );

            break;
        case "shotgunhinges_breach_left":
            self waittill( "play_breach_fx" );
            common_scripts\_exploder::exploder( self._id_505B );

            if ( var_1 )
                playfx( level._effect["_breach_doorbreach_kick"], self._id_359A.origin, anglestoforward( self._id_359A.angles ) );

            break;
        case "flash_breach_no_door_right":
            break;
        default:
            break;
    }
}

_id_906F( var_0 )
{
    var_1 = var_0 _meth_808D();
    _id_0321::_id_8FA3( var_1 );
    return var_1;
}

_id_902F( var_0 )
{
    var_1 = [];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = _id_906F( var_0[var_2] );
        var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_475B()
{
    self endon( "death" );
    self endon( "stop_infinite_ammo" );

    while ( isdefined( self._id_01D0 ) )
    {
        if ( isdefined( self._id_01D0 ) && self._id_01D0 == "none" )
            break;

        self._id_1D83 = _func_1A3( self._id_01D0 );
        wait 0.5;
    }
}

_id_326F( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( var_2 == 1 )
        self playsound( level.scr_sound["breach_wood_door_kick"] );

    switch ( var_0 )
    {
        case "explosive":
            thread _id_325E( var_1._id_0EB4 );
            _id_3258();
            self playsound( level.scr_sound["breach_wooden_door"] );
            _func_17F( 0.4, 1, self.origin, 1000 );
            radiusdamage( self.origin, 56, level._id_607F, level._id_61BF );
            break;
        case "shotgun":
            thread _id_325E( var_1._id_0EB4 );
            _id_3258();
            self playsound( level.scr_sound["breach_wooden_door"] );
            break;
    }
}

_id_3258()
{
    if ( self.classname == "script_brushmodel" )
        self _meth_8060();
    else
    {
        var_0 = _func_18E( self.target, "targetname" );
        var_0 _meth_805C();
        var_0 _meth_82C2();
        var_0 _meth_8060();
    }
}

_id_325E( var_0 )
{
    var_1 = undefined;

    if ( self.classname == "script_model" )
        var_1 = anglestoforward( self.angles );
    else if ( self.classname == "script_brushmodel" )
        var_1 = self._id_A2B6;
    else
    {

    }

    var_2 = ( var_1[0] * 20, var_1[1] * 20, var_1[2] * 20 );
    self _meth_82B1( self.origin + var_2, 0.5, 0, 0.5 );
    var_3 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_3.angles = var_0.angles;
    var_3.origin = ( self.origin[0], self.origin[1], var_0.origin[2] );
    self _meth_8055( var_3 );
    var_3 _meth_82B9( 90, 0.45, 0.4 );
    wait 0.45;
    var_3 _meth_82B9( -4, 0.2, 0, 0.2 );
    wait 0.2;
    var_3 _meth_82B9( 4, 0.15, 0.15 );
    wait 0.15;
    self _meth_8057();
    var_3 delete();
}

_id_1B8C( var_0 )
{
    if ( !isdefined( self._id_6A35 ) )
        self._id_6A35 = self._id_00AE;

    self._id_00AE = var_0;
}

_id_1B8A()
{
    if ( isdefined( self._id_6A35 ) )
        self._id_00AE = self._id_6A35;

    self._id_6A35 = undefined;
}

_id_1B8B( var_0 )
{
    if ( !isdefined( self._id_6A29 ) )
        self._id_6A29 = self._id_0EC4;

    self._id_0EC4 = var_0;
}

_id_1B89()
{
    if ( isdefined( self._id_6A29 ) )
        self._id_0EC4 = self._id_6A29;

    self._id_6A29 = undefined;
}
