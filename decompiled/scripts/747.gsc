// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7784( var_0, var_1 )
{
    if ( !isdefined( level._id_7785 ) )
        level._id_7785 = [];

    if ( !isdefined( level._id_7785[var_0] ) )
        level._id_7785[var_0] = [];

    if ( isdefined( level._id_7785[var_0][var_1] ) )
        return 1;

    level._id_7785[var_0][var_1] = 1;
    return 0;
}

_id_0960( var_0 )
{
    if ( _id_7784( var_0, "add_smoking_notetracks" ) )
        return;

    _id_0293::_id_09CC( var_0, "attach cig", ::_id_112C );
    _id_0293::_id_09CC( var_0, "detach cig", ::_id_2E39 );
    _id_0293::_id_09CC( var_0, "puff", ::_id_8CE5 );
    _id_0293::_id_09CC( var_0, "exhale", ::_id_8CDE );
    level._effect["cigar_glow"] = loadfx( "vfx/test/test_fx" );
    level._effect["cigar_glow_puff"] = loadfx( "vfx/test/test_fx" );
    level._effect["cigar_smoke_puff"] = loadfx( "vfx/test/test_fx" );
    level._effect["cigar_exhale"] = loadfx( "vfx/test/test_fx" );
    level._id_80CD["cigar"] = "prop_price_cigar";
}

_id_2E3C( var_0 )
{
    if ( isdefined( var_0._id_241F ) )
        var_0._id_241F delete();
}

_id_095E( var_0 )
{
    if ( _id_7784( var_0, "add_cellphone_notetracks" ) )
        return;

    _id_0293::_id_09CC( var_0, "attach clip left", ::_id_112E );
    _id_0293::_id_09CC( var_0, "detach clip left", ::_id_2E3C );
    level._id_80CD["clip"] = "weapon_ak47_clip";
}

_id_112E( var_0 )
{
    var_0 notify( "new_prop_rotation" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 _meth_8055( var_0, "tag_inhand", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 setmodel( _id_0321::_id_458F( "clip" ) );
    var_0._id_241F = var_1;
    thread _id_7780( var_1, var_0 );
}

_id_090A( var_0 )
{
    if ( _id_7784( var_0, "add_cellphone_notetracks" ) )
        return;

    _id_0293::_id_09CC( var_0, "attach phone", ::_id_1133 );
    _id_0293::_id_09CC( var_0, "detach phone", ::_id_2E3E );
    level._id_80CD["cellphone"] = "com_cellphone_off";
}

_id_1133( var_0 )
{
    var_0 notify( "new_phone_rotation" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 _meth_8055( var_0, "tag_inhand", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 setmodel( _id_0321::_id_458F( "cellphone" ) );
    var_0._id_6F87 = var_1;
    thread _id_7780( var_1, var_0 );
}

_id_2E3E( var_0 )
{
    if ( isdefined( var_0._id_6F87 ) )
        var_0._id_6F87 delete();
}

_id_112C( var_0 )
{
    var_0 notify( "new_cigar_rotation" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 _meth_8055( var_0, "tag_inhand", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 setmodel( _id_0321::_id_458F( "cigar" ) );
    _func_147( common_scripts\utility::_id_44F5( "cigar_glow" ), var_1, "tag_cigarglow" );
    var_0._id_22E5 = var_1;
    thread _id_7781( var_1, var_0 );
}

_id_2E39( var_0 )
{
    if ( isdefined( var_0._id_22E5 ) )
        var_0._id_22E5 thread _id_777F();
}

_id_7780( var_0, var_1 )
{
    var_1 notify( "new_prop_rotation" + var_0.model );
    var_1 endon( "new_prop_rotation" + var_0.model );
    var_0 endon( "death" );
    var_1 _id_0321::_id_0924( "new_prop_rotation" + var_0.model );
    var_0 _id_0321::_id_0924( "death" );
    _id_0321::_id_098B( _id_0321::_id_A745, "stop_loop" );
    var_1 _id_0321::_id_098B( _id_0321::_id_A745, "death" );
    _id_0321::_id_30FE();
    var_0 delete();
}

_id_7781( var_0, var_1 )
{
    var_1 notify( "new_prop_rotation" + var_0.model );
    var_1 endon( "new_prop_rotation" + var_0.model );
    var_0 endon( "death" );
    var_1 _id_0321::_id_0924( "new_prop_rotation" + var_0.model );
    var_0 _id_0321::_id_0924( "death" );
    _id_0321::_id_098B( _id_0321::_id_A745, "stop_loop" );
    var_1 _id_0321::_id_098B( _id_0321::_id_A745, "death" );
    _id_0321::_id_30FE();
    var_0 thread _id_777F();
}

_id_777F()
{
    self endon( "death" );

    if ( !isdefined( self ) )
        return;

    if ( isdefined( self._id_22E4 ) && self._id_22E4 )
        return;

    self._id_22E4 = 1;
    _func_148( common_scripts\utility::_id_44F5( "cigar_glow" ), self, "tag_cigarglow" );
    var_0 = 3;
    var_1 = anglestoforward( self.angles );
    self _meth_8057();
    self _meth_82B5( var_1 * 100, var_0 );
    self _meth_82C0( ( 400, 0, 0 ), var_0, 0, var_0 );
    wait( var_0 );
    self delete();
}

_id_8CE5( var_0 )
{
    if ( !isdefined( var_0._id_22E5 ) )
        return;

    var_0 endon( "death" );
    var_0._id_22E5 endon( "death" );
    _func_147( common_scripts\utility::_id_44F5( "cigar_glow_puff" ), var_0._id_22E5, "tag_cigarglow" );
    wait 1;
    _func_147( common_scripts\utility::_id_44F5( "cigar_smoke_puff" ), var_0, "tag_eye" );
}

_id_8CDE( var_0 )
{
    if ( !isdefined( var_0._id_22E5 ) )
        return;

    _func_147( common_scripts\utility::_id_44F5( "cigar_exhale" ), var_0, "tag_eye" );
}

_id_474F()
{
    var_0 = [];
    var_0[var_0.size] = "J_MainRoot";
    var_0[var_0.size] = "J_CoatFront_LE";
    var_0[var_0.size] = "J_Hip_LE";
    var_0[var_0.size] = "J_CoatRear_RI";
    var_0[var_0.size] = "J_CoatRear_LE";
    var_0[var_0.size] = "J_CoatFront_RI";
    var_0[var_0.size] = "J_Cheek_RI";
    var_0[var_0.size] = "J_Brow_LE";
    var_0[var_0.size] = "J_Shoulder_RI";
    var_0[var_0.size] = "J_Head";
    var_0[var_0.size] = "J_ShoulderRaise_LE";
    var_0[var_0.size] = "J_Neck";
    var_0[var_0.size] = "J_Clavicle_RI";
    var_0[var_0.size] = "J_Ball_LE";
    var_0[var_0.size] = "J_Knee_Bulge_LE";
    var_0[var_0.size] = "J_Ankle_RI";
    var_0[var_0.size] = "J_Ankle_LE";
    var_0[var_0.size] = "J_SpineUpper";
    var_0[var_0.size] = "J_Knee_RI";
    var_0[var_0.size] = "J_Knee_LE";
    var_0[var_0.size] = "J_HipTwist_RI";
    var_0[var_0.size] = "J_HipTwist_LE";
    var_0[var_0.size] = "J_SpineLower";
    var_0[var_0.size] = "J_Hip_RI";
    var_0[var_0.size] = "J_Elbow_LE";
    var_0[var_0.size] = "J_Wrist_RI";
    self endon( "death" );

    for (;;)
    {
        while ( self._id_0108 != "run" )
        {
            wait 0.2;
            continue;
        }

        _func_147( level._effect["ghillie_leaves"], self, common_scripts\utility::random( var_0 ) );
        wait( _func_0A5( 0.1, 2.5 ) );
    }
}

_id_112D()
{
    _id_112C( self );
}
