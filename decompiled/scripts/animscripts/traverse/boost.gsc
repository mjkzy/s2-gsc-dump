// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7641()
{
    level._effect["boost_dust_npc"] = loadfx( "vfx/smoke/jetpack_exhaust_npc" );
    level._effect["boost_dust_impact_ground"] = loadfx( "vfx/smoke/jetpack_ground_impact_runner" );
}

#using_animtree("generic_human");

_id_7EB7( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3["traverseAnim"] = var_0;
    var_3["traverseNotetrackFunc"] = ::_id_6698;

    if ( isdefined( var_2 ) && var_2 == "landassist" )
        var_3["traverseNotetrackFunc"] = ::_id_6699;

    self._id_563D = 1;

    if ( isdefined( self ) && isalive( self ) && isdefined( var_1 ) && var_1 )
    {
        _id_0363::_id_8D74( "boost_land_npc" );
        self _meth_810A( "boostJumpLand", %boost_jump_land_2_run_b, %body, 1, 0.2, 1 );
        animscripts\shared::_id_3222( "boostJumpLand", ::_id_6698 );
    }

    self._id_563D = undefined;
}

_id_6699( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "boost_begin":
            break;
        case "land_assist":
            thread _id_5AF4( self );
            break;
        case "assist_thrusters":
            thread _id_5AF4( self );
            break;
        case "boost_end":
            break;
        case "distort_begin":
            break;
        default:
            break;
    }
}

_id_6698( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "boost_begin":
            thread _id_6695();
            break;
        case "boost_end":
            thread _id_6696();
            break;
        default:
            break;
    }
}

_id_6695()
{
    _id_0363::_id_8D74( "boost_jump_npc" );

    if ( !common_scripts\utility::_id_3798( "boost_end" ) )
        common_scripts\utility::_id_3799( "boost_end" );

    thread _id_6697();
    _func_147( common_scripts\utility::_id_44F5( "boost_dust_npc" ), self, "J_SpineLower" );
    common_scripts\utility::_id_379C( "boost_end" );
    _func_148( common_scripts\utility::_id_44F5( "boost_dust_npc" ), self, "J_SpineLower" );
    common_scripts\utility::_id_3796( "boost_end" );
}

_id_6696()
{
    common_scripts\utility::_id_379A( "boost_end" );
}

_id_6697()
{
    var_0 = self.origin + ( 0, 0, 64 );
    var_1 = self.origin - ( 0, 0, 150 );
    var_2 = bullettrace( var_0, var_1, 0, undefined );
    var_3 = common_scripts\utility::_id_44F5( "boost_dust_impact_ground" );
    var_0 = var_2["position"];
    var_4 = vectortoangles( var_2["normal"] );
    var_4 = var_4 + ( 90, 0, 0 );
    var_5 = anglestoforward( var_4 );
    var_6 = anglestoup( var_4 );
    playfx( var_3, var_0, var_6, var_5 );
}

_id_5AF4( var_0 )
{
    _func_147( common_scripts\utility::_id_44F5( "landass_exhaust_smk_lf_npc" ), var_0, "J_MainRoot" );
    _func_147( common_scripts\utility::_id_44F5( "landass_exhaust_smk_rt_npc" ), var_0, "J_MainRoot" );
    var_0 _id_0363::_id_8D74( "boost_land_assist_npc" );
}

_id_5AF5( var_0 )
{
    _func_147( common_scripts\utility::_id_44F5( "landass_exhaust_smk_lf_npc" ), var_0, "J_MainRoot" );
    _func_147( common_scripts\utility::_id_44F5( "landass_exhaust_smk_rt_npc" ), var_0, "J_MainRoot" );
    var_0 _id_0363::_id_8D74( "boost_land_assist_npc" );
    waitframe();
    var_1 = _func_080( var_0.origin, var_0.origin + ( 0, 0, -5120 ) );
    var_2 = anglestoforward( var_0.angles );
    playfx( common_scripts\utility::_id_44F5( "landass_impact_smk_rnr" ), var_1, var_2 );
    wait 0.35;
    var_1 = _func_080( var_0.origin, var_0.origin + ( 0, 0, -5120 ) );
    playfx( common_scripts\utility::_id_44F5( "landass_impact_smk_rnr" ), var_1, var_2 );
    var_0 _id_0363::_id_8D74( "boost_land_assist_npc_ground" );
}

_id_4B00( var_0, var_1 )
{
    if ( var_0 == "assist_thrusters" )
        _id_5AF4( self );
    else if ( var_0 == "assist_thrusters_2" )
        _id_5AF4( self );
    else if ( var_0 == "fx_start" )
        _id_5AF5( self );
    else
    {

    }
}
