// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5321()
{
    level._id_79AE = spawnstruct();
    level._id_79AE._id_6948 = [];
    level._id_79AE._id_6E58 = [];
    level._id_695E = [];
    level._id_08D4 = [];
    level._id_08D1 = [];
    level._id_79AE._id_08DB = [];
    level._id_79AE.completedobjectives = [];
    level._id_79EE = [];
    level._id_79ED = [];
    level._id_7929 = [];
    level._id_79BE = [];
    level.raidhostageobjectivetrigger = [];
    level._id_79AF = [];
    level._id_3FCF = ::_id_73E7;
    level._id_3FD0 = ::_id_73E8;
    _id_533E();
    _id_5323();
}

_id_5323()
{
    var_0 = _id_0502::_id_2548( "captureObjective", ::_id_1FBB );
    var_1 = var_0 _id_0502::_id_2548( "trigger", ::_id_1FC2 );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_2 = var_0 _id_0502::_id_2548( "BorderVisualization_unoccupied", ::_id_1FB4 );
    var_3 = var_0 _id_0502::_id_2548( "BorderVisualization_blue", ::_id_1FB4 );
    var_4 = var_0 _id_0502::_id_2548( "BorderVisualization_enemy", ::_id_1FB4 );
    var_5 = var_0 _id_0502::_id_2548( "BorderVisualization_contested", ::_id_1FB4 );
    var_6 = var_0 _id_0502::_id_2548( "WorldVisualization_unoccupied", ::captureworldsetup );
    var_7 = var_0 _id_0502::_id_2548( "WorldVisualization_blue", ::captureworldsetup );
    var_8 = var_0 _id_0502::_id_2548( "WorldVisualization_enemy", ::captureworldsetup );
    var_9 = var_0 _id_0502::_id_2548( "WorldVisualization_contested", ::captureworldsetup );
    var_10 = var_0 _id_0502::_id_2548( "progress_mover", ::_id_6955 );
    var_10 _id_0502::_id_2548( "end", ::_id_6954 );
    var_11 = var_0 _id_0502::_id_2548( "zone_center_node", ::capturezonecenternodesetup );
    var_12 = _id_0502::_id_2548( "useHoldObjective", ::_id_A211 );
    var_1 = var_12 _id_0502::_id_2548( "trigger", ::_id_A216 );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_2 = var_12 _id_0502::_id_2548( "visuals" );
    var_10 = var_12 _id_0502::_id_2548( "progress_mover", ::_id_6955 );
    var_10 _id_0502::_id_2548( "end", ::_id_6954 );
    var_13 = var_12 _id_0502::_id_2548( "progress_animation", ::_id_692E );
    var_14 = var_13 _id_0502::_id_2548( "show_ent", ::_id_692F );
    var_15 = _id_0502::_id_2548( "useHoldBuildObjective", ::_id_A210 );
    var_1 = var_15 _id_0502::_id_2548( "build_trigger", ::_id_1D5D );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_16 = var_15 _id_0502::_id_2548( "build_object", ::_id_1D4F );
    var_17 = var_15 _id_0502::_id_2548( "build_object_remove", ::_id_1D55 );
    var_18 = var_15 _id_0502::_id_2548( "objective_model", ::_id_1D52 );
    var_19 = var_15 _id_0502::_id_2548( "nonobjective_model", ::_id_1D4E );
    var_20 = var_15 _id_0502::_id_2548( "remove_piece", ::_id_1D59 );
    var_13 = var_15 _id_0502::_id_2548( "progress_animation", ::_id_692E );
    var_14 = var_13 _id_0502::_id_2548( "show_ent", ::_id_692F );
    var_21 = _id_0502::_id_2548( "escortObjective", ::_id_3859 );
    var_22 = var_21 _id_0502::_id_2548( "vehicle", ::_id_386F );
    var_1 = var_22 _id_0502::_id_2548( "escort_trigger", ::_id_3872 );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_23 = var_22 _id_0502::_id_2548( "repair_trigger", ::_id_3869 );
    var_24 = var_22 _id_0502::_id_2548( "turret_trigger", ::_id_3873 );
    var_25 = var_22 _id_0502::_id_2548( "linkToVehicle", ::_id_385B );
    var_21 = _id_0502::_id_2548( "escortContinueObjective", ::_id_3855 );
    var_26 = _id_0502::_id_2548( "bombObjective", ::_id_18F7 );
    var_1 = var_26 _id_0502::_id_2548( "trigger", ::_id_190C );
    var_1 _id_0502::_id_2548( "bomb_model", ::_id_18F3 );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_1 _id_0502::_id_2548( "objective_model", ::_id_1902 );
    var_1 _id_0502::_id_2548( "nonobjective_model", ::_id_1901 );
    var_1 _id_0502::_id_2548( "killcam_ent", ::_id_1900 );
    var_27 = _id_0502::_id_2548( "multiBombObjective", ::_id_18F7 );
    var_1 = var_27 _id_0502::_id_2548( "trigger", ::multibombtrigger );
    var_1 _id_0502::_id_2548( "bomb_model", ::_id_18F3 );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_1 _id_0502::_id_2548( "objective_model", ::_id_1902 );
    var_1 _id_0502::_id_2548( "objective_model_destroyed", ::bombsiteobjectivemodeldestroyed );
    var_1 _id_0502::_id_2548( "nonobjective_model", ::_id_1901 );
    var_1 _id_0502::_id_2548( "killcam_ent", ::_id_1900 );
    var_28 = _id_0502::_id_2548( "defuseClusterObjective", ::_id_2C9D );
    var_29 = _id_0502::_id_2548( "flagsObjective", _id_04FD::flagsobjectiveinit );
    var_30 = _id_0502::_id_2548( "dominationObjective", _id_04FC::_id_3213 );
    var_31 = _id_0502::_id_2548( "blitzObjective", ::_id_17C5 );
    var_1 = var_31 _id_0502::_id_2548( "trigger", ::_id_17CF );
    var_1 _id_0502::_id_2548( "objective_icon" );
    var_2 = var_31 _id_0502::_id_2548( "visuals" );
    var_32 = _id_0502::_id_2548( "resupplyObjective", ::_id_7E08 );
    var_33 = var_32 _id_0502::_id_2548( "source", ::_id_7E0F );
    var_33 _id_0502::_id_2548( "objective_icon" );
    var_34 = var_33 _id_0502::_id_2548( "source_alt", ::_id_7E09 );
    var_35 = var_33 _id_0502::_id_2548( "drop", ::_id_7E0B );
    var_36 = var_35 _id_0502::_id_2548( "visuals" );
    var_37 = var_32 _id_0502::_id_2548( "source_pickup", ::_id_7E0D );
    var_38 = var_37 _id_0502::_id_2548( "icon", ::_id_7E0E );
    var_2 = var_37 _id_0502::_id_2548( "visuals" );
    var_39 = var_32 _id_0502::_id_2548( "destination", ::_id_7E05 );
    var_39 _id_0502::_id_2548( "objective_icon" );
    var_40 = var_39 _id_0502::_id_2548( "destination_alt", ::_id_7E03 );
    var_41 = _id_0502::_id_2548( "hostageObjective", ::hostageobjectiveinit );
    var_1 = var_41 _id_0502::_id_2548( "hostage_rescue_trigger", ::hostageobjectivetrigger );
    var_2 = var_1 _id_0502::_id_2548( "visuals" );
    var_42 = var_1 _id_0502::_id_2548( "objective_icon" );
    var_43 = var_41 _id_0502::_id_2548( "door_clip", ::hostagedoorclip );
    var_43 _id_0502::_id_2548( "door_trigger", ::hostagedoortriggeronce );
    var_43 _id_0502::_id_2548( "objective_icon" );
    var_43 _id_0502::_id_2548( "open_pos", _id_0502::_id_2080 );
    var_43 _id_0502::_id_2548( "close_pos", _id_0502::_id_2081 );
    var_1 = var_41 _id_0502::_id_2548( "hostage_building_trigger", ::hostagebuildingtrigger );
    var_1 = var_41 _id_0502::_id_2548( "hostage_room_trigger" );
    var_44 = _id_0502::_id_2548( "hotPotatoObjective", maps\mp\gametypes\_raid_objective_hot_potato::hotpotatoobjectiveinit );
    var_45 = var_44 _id_0502::_id_2548( "hotPotatoPickupZone", maps\mp\gametypes\_raid_objective_hot_potato::hotpotatopickupzonetrigger );
    var_46 = var_44 _id_0502::_id_2548( "hotPotatoCatchZone", maps\mp\gametypes\_raid_objective_hot_potato::hotpotatocatchtrigger );
    var_47 = var_46 _id_0502::_id_2548( "hotPotatoDeliverZone", maps\mp\gametypes\_raid_objective_hot_potato::hotpotatodelivertrigger );
    var_48 = _id_0502::_id_2548( "secureDropsObjective", maps\mp\gametypes\_raid_objective_securedrops::securedropsobjectiveinit );
    var_48 _id_0502::_id_2548( "drop_site", maps\mp\gametypes\_raid_objective_securedrops::securedropssite );
    initobjectivetypescont();
}

initobjectivetypescont()
{
    var_0 = _id_0502::_id_2548( "relayObjective", _id_04FB::_id_28AD );
    var_1 = var_0 _id_0502::_id_2548( "relayDeliveryZone", _id_04FB::_id_289E );
    var_2 = var_1 _id_0502::_id_2548( "relayPickupZone", _id_04FB::_id_28B5 );
    var_3 = var_2 _id_0502::_id_2548( "relayItem_Model", _id_04FB::_id_28B6 );
    var_4 = var_2 _id_0502::_id_2548( "objective_model", _id_04FB::_id_7C19 );
    var_5 = var_2 _id_0502::_id_2548( "nonobjective_model", _id_04FB::_id_7C18 );
    var_6 = _id_0502::_id_2548( "safeObjective", maps\mp\gametypes\_raid_objective_opensafe::safeobjectiveinit );
    var_7 = var_6 _id_0502::_id_2548( "safeDeliveryZone", maps\mp\gametypes\_raid_objective_opensafe::safedelivertrigger );
    var_8 = var_7 _id_0502::_id_2548( "safeContainerTrigger", maps\mp\gametypes\_raid_objective_opensafe::safecontainertrigger );
    var_9 = var_8 _id_0502::_id_2548( "safePickupZone", maps\mp\gametypes\_raid_objective_opensafe::safepickupzonetrigger );
    var_10 = var_9 _id_0502::_id_2548( "safeItem_Model", maps\mp\gametypes\_raid_objective_opensafe::saferelayitem );
    var_11 = var_9 _id_0502::_id_2548( "objective_model", maps\mp\gametypes\_raid_objective_opensafe::safe_relayobjectivemodel );
    var_12 = var_9 _id_0502::_id_2548( "nonobjective_model", maps\mp\gametypes\_raid_objective_opensafe::safe_relaynonobjectivemodel );
    var_13 = _id_0502::_id_2548( "defuseObjective", ::_id_2CA1 );
    var_14 = var_13 _id_0502::_id_2548( "trigger", ::_id_2CAA );
    var_14 _id_0502::_id_2548( "bomb_model", ::_id_2C94 );
    var_14 _id_0502::_id_2548( "objective_icon" );
    var_14 _id_0502::_id_2548( "objective_model", ::_id_2C97 );
    var_14 _id_0502::_id_2548( "nonobjective_model", ::_id_2C96 );
    var_15 = maps\mp\_utility::_id_4571();

    if ( var_15 == "mp_raid_d_day" || var_15 == "mp_raid_dlc2" || var_15 == "mp_raid_dlc3" )
        _id_04F5::_id_533B();
    else
        maps\mp\gametypes\_raid_damageobjective_raven::_id_533B();

    maps\mp\gametypes\_raid_objective_deathmatch::initraiddeathmatchobjectives();
    var_16 = _id_0502::_id_2548( "multipleObjective", ::_id_651D );
    var_17 = _id_0502::_id_2548( "airdrop_target", ::_id_692B );
    var_18 = _id_0502::_id_2548( "objective_zone", ::_id_6985 );
}

_id_6972( var_0 )
{
    level notify( "objectiveStart", var_0 );
    var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );
    level._id_79AE._id_08DB = common_scripts\utility::_id_0F6F( level._id_79AE._id_08DB, var_1 );
    var_1._id_6974 = gettime();
    common_scripts\utility::flag_set( _id_6973( var_0 ) );
    _id_0502::_id_697F( var_0 );
}

_id_6935( var_0 )
{
    level notify( "objectiveComplete", var_0 );
    var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );
    level._id_79AE._id_08DB = common_scripts\utility::_id_0F93( level._id_79AE._id_08DB, var_1 );
    level._id_79AE.completedobjectives = common_scripts\utility::_id_0F6F( level._id_79AE.completedobjectives, var_1 );
    var_1._id_693F = gettime();
    _id_0502::_id_697A( var_0 );
    common_scripts\utility::flag_set( _id_6937( var_0 ) );
    level._id_A239 = 0;
}

_id_5761( var_0 )
{
    return common_scripts\utility::_id_3C77( _id_6937( var_0 ) );
}

_id_6983( var_0 )
{
    if ( !common_scripts\utility::_id_3C77( _id_6973( var_0 ) ) )
        level waittillmatch( "objectiveStart", var_0 );
}

_id_6982( var_0 )
{
    if ( !common_scripts\utility::_id_3C77( _id_6937( var_0 ) ) )
        level waittillmatch( "objectiveComplete", var_0 );
}

_id_6973( var_0 )
{
    return "raid_obj_start_" + var_0;
}

_id_6937( var_0 )
{
    return "raid_obj_complete_" + var_0;
}

_id_6934( var_0 )
{
    self._id_695A = self.targetname;
    self._id_6956 = [];
    self._id_692D = [];
    self._id_6967 = [];
    self._id_6940 = ::_id_2BCF;
    var_1 = [ 5.0, 4.0, 3.0, 2.0, 1.0 ];
    _id_6961( "OvertimeDurationArray", var_1 );
    common_scripts\utility::flag_init( _id_6973( self._id_695A ) );
    common_scripts\utility::flag_init( _id_6937( self._id_695A ) );
    level._id_79AF[self._id_0165] = 1;
    _id_0502::_id_697C( self._id_695A );
}

_id_2BCF()
{
    var_0 = _id_0502::_id_207C( "objective_icon" );
    return var_0[0];
}

_id_6942( var_0 )
{
    var_0._id_695A = self.targetname;
    var_0._id_79AD = self;
}

_id_6955( var_0 )
{
    var_0._id_9255 = var_0.origin;
    var_0._id_9189 = var_0.angles;
    self._id_6956[self._id_6956.size] = var_0;
}

_id_6954( var_0 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_0._id_982E._id_4800 = var_0;
}

_id_6B5D( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        _id_6957();
    else
        _id_6958();
}

_id_6958()
{
    if ( self._id_A22B < 0 )
        var_0 = self._id_28D5 / _func_0AE( self._id_A22B );
    else
        var_0 = ( self._id_A23F - self._id_28D5 ) / self._id_A22B;

    var_1 = gettime() + var_0;

    foreach ( var_3 in self._id_79AD._id_6956 )
    {
        if ( isdefined( var_3._id_480D ) && var_3._id_480D == var_1 )
            continue;

        if ( self._id_A22B < 0 )
        {
            var_4 = var_3._id_9255;
            var_5 = var_3._id_9189;
        }
        else
        {
            var_4 = var_3._id_4800.origin;
            var_5 = var_3._id_4800.angles;
        }

        var_3._id_480D = var_1;

        if ( var_3.origin != var_4 )
            var_3 _meth_82B1( var_4, var_0 / 1000 );

        if ( _func_10F( var_3.angles, var_5 ) > 1 )
            var_3 _meth_82B8( var_5, var_0 / 1000 );
    }
}

_id_6957()
{
    foreach ( var_1 in self._id_79AD._id_6956 )
    {
        if ( !isdefined( var_1._id_480D ) )
            continue;

        var_1._id_480D = undefined;
        var_1 _meth_82B1( var_1.origin, 0.05 );
        var_1 _meth_82B8( var_1.angles, 0.05 );
    }
}

#using_animtree("raids");

_id_692E( var_0 )
{
    var_1["mp_raid_breakable_wall"] = "mp_raids_wall_full_repair";
    var_1["mp_raid_bridge_01_a"] = "mp_raids_bridge_assemble_a";
    var_1["mp_raid_bridge_01_b"] = "mp_raids_bridge_assemble_b";
    var_2["mp_raid_breakable_wall"] = %mp_raids_wall_full_repair;

    if ( isdefined( level.modeltoanimrefmapfunc ) )
        var_2 = [[ level.modeltoanimrefmapfunc ]]( var_2 );

    var_3["mp_raid_bridge_01_a"] = "mp_raids_bridge_idle_a";
    var_3["mp_raid_bridge_01_b"] = "mp_raids_bridge_idle_b";
    var_4 = [];
    var_4["mp_raid_bridge_01_a"] = 1;
    var_4["mp_raid_bridge_01_b"] = 1;
    var_5 = _id_45D1( self._id_695A, "modelNotetrackFuncs", [] );
    var_0._id_67B3 = var_5[var_0.model];
    var_0._id_8BF7 = [];
    var_0._id_9222 = common_scripts\utility::_id_562E( var_4[var_0.model] );

    if ( var_0._id_9222 )
        var_0 _meth_8052();

    var_0._id_692C = var_1[var_0.model];
    var_0._id_6932 = var_2[var_0.model];
    var_0._id_6969 = var_3[var_0.model];
    _func_162( var_0._id_692C );

    if ( isdefined( var_0._id_6969 ) )
        _func_162( var_0._id_6969 );

    self._id_692D[self._id_692D.size] = var_0;
}

_id_692F( var_0 )
{
    var_1 = var_0._id_982E;

    if ( var_1._id_9222 )
        var_0 _id_0502::_id_7997();

    var_2 = _func_117( var_0._id_8260 );

    if ( !isdefined( var_1._id_8BF7[var_2] ) )
        var_1._id_8BF7[var_2] = [];

    var_3 = var_1._id_8BF7[var_2].size;
    var_1._id_8BF7[var_2][var_3] = var_0;
}

_id_694D( var_0 )
{
    thread _id_694E( var_0 );
}

_id_694E( var_0 )
{
    var_0 endon( "stop_objectiveModelsAnimateOnBeginUse" );
    var_0 endon( "disconnect" );

    while ( isdefined( self._id_A248 ) && var_0 getcurrentweapon() != self._id_A248 )
    {
        waitframe();
        waittillframeend;
    }

    waittillframeend;
    _id_6951();
}

_id_694F( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        var_1 notify( "stop_objectiveModelsAnimateOnBeginUse" );

    if ( _id_04D1::_id_45D4( self ) == 0 )
        _id_6950();
    else
        _id_6951();
}

_id_6951()
{
    var_0 = self._id_28D5 / self._id_A23F;
    var_0 = var_0 * 0.9999;

    foreach ( var_2 in self._id_79AD._id_692D )
    {
        var_3 = _func_065( var_2._id_6932 );
        var_4 = _func_065( var_2._id_6932 ) * 1000;
        var_5 = var_4 / self._id_A23F * _id_04D1::_id_45D4( self );
        var_2 _id_6952( var_2._id_692C, var_0 * var_3, var_5 );
    }
}

_id_6950()
{
    foreach ( var_1 in self._id_79AD._id_692D )
    {
        if ( isdefined( var_1._id_6969 ) )
        {
            var_1 _id_6952( var_1._id_6969 );
            continue;
        }

        var_1 _meth_84CA( 1 );
    }
}

_id_6952( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0.0;

    if ( !isdefined( var_2 ) )
        var_2 = 1.0;

    self _meth_8276( var_0, "objective_anim", var_1, var_2 );
    thread _id_6930();
}

_id_6930()
{
    self notify( "objectiveAnimNotetracks" );
    self endon( "objectiveAnimNotetracks" );

    for (;;)
    {
        self waittill( "objective_anim", var_0 );
        thread _id_6931( var_0 );

        if ( var_0 == "end" )
            break;
    }
}

_id_6931( var_0 )
{
    var_1 = self;
    var_2 = 0;
    var_3 = strtok( var_0, " " );

    while ( var_2 < var_3.size )
    {
        var_4 = var_3[var_2];

        if ( isdefined( var_1._id_67B3 ) )
        {
            var_5 = [[ var_1._id_67B3 ]]( var_2, var_3 );

            if ( var_5 > 0 )
            {
                var_2 = var_2 + var_5;
                continue;
            }
        }

        switch ( var_4 )
        {
            case "hide_part":
                var_2++;
                var_4 = var_3[var_2];
                var_1 _meth_8050( var_4 );
                var_6 = var_1._id_8BF7[var_4];

                if ( isdefined( var_6 ) )
                {
                    foreach ( var_8 in var_6 )
                        var_8 _id_0502::_id_7997();
                }

                break;
            case "show_part":
                var_2++;
                var_4 = var_3[var_2];
                var_1 _meth_8053( var_4 );
                var_6 = var_1._id_8BF7[var_4];

                if ( isdefined( var_6 ) )
                {
                    foreach ( var_8 in var_6 )
                        var_8 _id_0502::_id_79C6();
                }

                break;
            case "end":
                break;
            default:
                break;
        }

        var_2++;
    }
}

_id_6981( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "active";

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( var_3 && isdefined( level._id_7919 ) )
        thread [[ level._id_7919 ]]( var_0, var_1, var_4 );

    if ( var_2 )
    {
        _id_79B1( var_0 );
        level._id_A239 = 0;
    }
}

_id_692B( var_0 )
{
    if ( !isdefined( self._id_0B82 ) )
        self._id_0B82 = [];

    if ( !isdefined( self._id_982E ) )
        return;

    self._id_0B82[self._id_0B82.size] = var_0;
    _id_0502::_id_697D( self._id_982E.targetname, var_0 );
}

_id_6985( var_0 )
{
    if ( !isdefined( self._id_982E ) )
        return;

    _id_0502::_id_697E( self._id_982E.targetname, var_0 );
}

_id_6965( var_0, var_1, var_2 )
{
    _id_6960( var_0, var_1, 0, var_2 );
}

_id_6963( var_0, var_1, var_2 )
{
    _id_6960( var_0, var_1, 1, var_2 );
}

_id_6966( var_0, var_1, var_2 )
{
    _id_6960( var_0, var_1, 2, var_2 );
}

_id_6962( var_0, var_1 )
{
    _id_6960( var_0, !!var_1, 3, [ 0, 1 ] );
}

_id_6961( var_0, var_1 )
{
    _id_6960( var_0, var_1, 4 );
}

_id_6964( var_0, var_1 )
{
    _id_6960( var_0, var_1, 5 );
}

_id_6960( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4.name = var_0;
    var_4.type = var_2;

    if ( !isdefined( var_3 ) )
        var_3 = [ var_1 ];
    else if ( !_func_0C0( var_3 ) )
        var_3 = [ var_3 ];

    if ( var_2 != 4 )
    {
        if ( !isdefined( common_scripts\utility::_id_0F7E( var_3, var_1 ) ) )
            var_3[var_3.size] = var_1;
    }

    var_4._id_7597 = var_3;
    var_4.value = _id_45D1( self._id_695A, var_0, var_1 );
    var_4._id_2BD8 = var_4.value;
    self._id_6967[var_0] = var_4;
}

_id_45D0( var_0 )
{
    var_1 = self._id_6967[var_0];
    var_2 = var_1.value;
    return var_2;
}

_id_45D1( var_0, var_1, var_2 )
{
    var_3 = level._id_79AE._id_6E58[var_0];

    if ( !isdefined( var_3 ) )
        return var_2;

    var_4 = var_3[var_1];

    if ( !isdefined( var_4 ) )
        return var_2;

    return var_4;
}

_id_86DA( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_79AE._id_6E58[var_0] ) )
        level._id_79AE._id_6E58[var_0] = [];

    level._id_79AE._id_6E58[var_0][var_1] = var_2;
}

_id_17C5( var_0 )
{
    _id_6934( self );
    _id_6965( "numCapturesTotal", 15, [ 5, 10, 15, 20, 25, 30 ] );
    _id_6965( "numCapturesCurrent", 0, [ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ] );
    _id_6963( "captureTimeSec", 0, undefined );
    _id_6962( "allowReversal", 0 );
    _id_6962( "restockAfterCap", 1 );
    _id_6963( "captureDelay", 1.5, [ 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5 ] );
    _id_6965( "captureCooldown", 0, [ 1, 2, 3, 4, 5 ] );
}

_id_17CF( var_0 )
{
    var_1 = _id_45CE( var_0 );
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, self._id_982D["visuals"], var_1, 0, 1 );
    _id_6942( var_2 );
    var_2 _id_04D1::_id_2F93();
    var_2._id_931A = "";
    var_2 _id_17C7( "enemyOwns" );
    var_2 _id_04D1::_id_86CD( 0 );
    var_2._id_6BBF = undefined;
    _id_6983( self.targetname );
    var_3 = _id_45D0( "captureTimeSec" );
    var_2 _id_04D1::_id_365D();
    var_2 _id_04D1::_id_8A5A( var_3 );
    var_2 _id_04D1::_id_8A59( &"MP_CAPTURING_OBJECTIVE" );
    var_2._id_59DD = 1;
    var_2._id_502A = "raidZoneProxBlitz";
    var_2._id_681A = 1;
    var_2._id_7765 = 0;
    var_2 _id_04D1::_id_8A60( "any" );
    var_2 _id_04D1::_id_86CD( 1 );
    var_2 _id_04D1::_id_1F49( 0 );
    var_2._id_76EB = 0;
    var_2._id_76E3 = 0;
    var_2._id_76E4 = 0;
    var_2._id_2652 = 0;
    self._id_17C3 = var_2;
    level._id_08D1 = var_2;
    level._id_695E[level._id_695E.size] = ::_id_1FBC;
    var_2 _id_0990( var_2._id_28D4 + var_2._id_6A1D, undefined, undefined, 1000, 1, 0, 1 );
    var_2 thread _id_17C9();
    thread _id_17C1( var_2 );
    _id_6982( self.targetname );
    self notify( "end_hud" );

    foreach ( var_5 in self._id_982D["visuals"] )
        var_5 delete();

    var_2 _id_7CCA();
    var_2 _id_04D1::_id_2D58();
}

_id_17C9()
{
    self endon( "deleted" );
    level endon( "game_ended" );

    for (;;)
    {
        self._id_9D65 waittill( "trigger", var_0 );

        if ( !isalive( var_0 ) )
            continue;

        if ( _func_1EF( var_0 ) )
            continue;

        if ( var_0.pers["team"] != game["attackers"] )
            continue;

        if ( self._id_2652 == 1 )
            continue;

        if ( !isdefined( var_0._id_1FC5 ) )
            var_0._id_1FC5 = 0;

        if ( var_0._id_1FC5 == 1 )
            continue;

        thread _id_17CA( var_0, self._id_79AD _id_45D0( "captureDelay" ) );
    }
}

_id_17CA( var_0, var_1 )
{
    self endon( "deleted" );
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "joined_team" );
    var_0 endon( "joined_spectators" );
    level endon( "game_ended" );
    level endon( "blitz_objective_cooldown_start" );
    var_2 = 0;
    var_3 = 0.05;
    var_0 thread _id_17CB();
    var_0._id_1FC5 = 1;

    for (;;)
    {
        if ( !var_0 istouching( self._id_9D65 ) )
        {
            var_0 notify( "raid_blitz_left_trigger" );
            break;
        }

        if ( !isdefined( var_0._id_17CC ) )
            var_0 thread _id_17CD();

        if ( var_1 == 0 )
        {
            var_2 = 1;
            break;
        }

        var_1 = var_1 - var_3;
        waitframe();
    }

    if ( var_2 )
    {
        level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_0 );
        var_0 notify( "raid_blitz_score" );
        thread _id_17CE( var_0, 0, self._id_79AD _id_45D0( "restockAfterCap" ) );
        self._id_79AD._id_6967["numCapturesCurrent"].value++;

        if ( self._id_79AD _id_45D0( "numCapturesCurrent" ) >= self._id_79AD _id_45D0( "numCapturesTotal" ) )
            _id_6935( self._id_695A );
        else
            _id_04F3::raidmusiconteam( "attackers", "stinger_pos", "stinger_neg" );

        if ( self._id_79AD _id_45D0( "captureCooldown" ) != 0 )
            thread _id_17C4( self._id_79AD _id_45D0( "captureCooldown" ) );
    }

    var_0._id_1FC5 = 0;
}

_id_17CB()
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    self endon( "raid_blitz_score" );

    if ( !isdefined( self._id_1FC5 ) )
        self._id_1FC5 = 0;

    self waittill( "death" );
    self._id_1FC5 = 0;
}

_id_17C4( var_0 )
{
    self endon( "deleted" );
    level endon( "game_ended" );
    self._id_2652 = 1;
    level notify( "blitz_objective_cooldown_start" );
    wait( var_0 );
    level notify( "blitz_objective_cooldown_end" );
    self._id_2652 = 0;
}

_id_17C7( var_0 )
{
    if ( self._id_931A == var_0 )
        return;

    self._id_931A = var_0;

    switch ( self._id_931A )
    {
        case "enemyOwns":
            _id_04D1::_id_0C30( "friendly" );
            _id_860B( "waypoint_hardpoint_neutral_map", "waypoint_hardpoint_ally_map" );
            break;
        case "unoccupied":
            _id_6957();
            _id_04D1::_id_0C30( "any" );
            _id_860B( "waypoint_hardpoint_neutral_map", "waypoint_hardpoint_ally_map" );
            break;
        case "taking":
            _id_04D1::_id_0C30( "any" );
            _id_860B( "waypoint_hardpoint_ally_map", "waypoint_hardpoint_enemy_map" );
            break;
        case "contested":
            _id_6957();
            _id_04D1::_id_0C30( "any" );
            _id_860B( "waypoint_hardpoint_contested_map", "waypoint_hardpoint_contested_map" );
            break;
        case "losing":
            _id_04D1::_id_0C30( "any" );
            _id_860B( "waypoint_hardpoint_enemy_map", "waypoint_hardpoint_ally_map" );
            break;
        default:
            break;
    }
}

_id_17CE( var_0, var_1, var_2 )
{
    var_3 = _id_050D::_id_44F9( game["attackers"] );

    foreach ( var_5 in var_3 )
    {
        if ( var_5._id_0165 == "axis_override" )
            var_3 = common_scripts\utility::_id_0F93( var_3, var_5 );
    }

    var_7 = common_scripts\utility::random( var_3 );
    wait( var_1 );
    thread [[ level._id_17C8 ]]( var_0.origin, var_0.angles, var_0 _meth_8178(), game["attackers"], var_0._id_267E );
    var_0 _id_17C6( var_7.origin, var_7.angles );
}

_id_17C6( var_0, var_1 )
{
    self endon( "disconnect" );
    var_2 = ( 0, 0, self _meth_82F8() );
    var_3 = spawn( "script_model", self.origin + var_2 );
    var_3.angles = self.angles;
    var_3.origin = self.origin + var_2;
    var_3 setmodel( "tag_player" );
    self _meth_81E2( var_3, "tag_player" );
    self setorigin( var_0 );
    self _meth_833E( var_1 );
    self _meth_8179( "stand" );
    self _meth_8003();
    self _meth_8322();
    _func_14D( common_scripts\utility::_id_44F5( "divisions_bayonet_charge" ), self, "j_head", self );
    var_3 _meth_82B1( var_0 + var_2, 3, 0, 1.5 );
    var_3 _meth_82B8( var_1, 3, 0, 1.5 );
    var_3 waittill( "movedone" );
    self _meth_81E3();
    _func_294( common_scripts\utility::_id_44F5( "divisions_bayonet_charge" ), self, "j_head", self );
    self _meth_8004();
    self _meth_8323();
    var_3 delete();
}

_id_17CD()
{
    self endon( "disconnect" );
    var_0 = 0.2;

    if ( isdefined( self._id_17CC ) )
        self notify( "cancelBlitzOverlayHide" );
    else
    {
        self._id_17CC = _func_19B( self );
        self._id_17CC.x = 0;
        self._id_17CC.y = 0;
        self._id_17CC.sort = -5;
        self._id_17CC._id_00C6 = "fullscreen";
        self._id_17CC._id_01CA = "fullscreen";
        self._id_17CC setshader( "overlay_raid_officer_orders", 640, 480 );
        self._id_17CC.hidewheninmenu = 1;
        self._id_17CC._id_0180 = 0;
        self._id_17CC.alpha = 0;
    }

    self._id_17CC fadeovertime( var_0 );
    self._id_17CC.alpha = 1;
    common_scripts\utility::_id_A70A( "death", "raid_blitz_score", "raid_blitz_left_trigger" );
    _id_17C0();
}

_id_17C0()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "cancelBlitzOverlayHide" );
    var_0 = 0.2;

    if ( !isdefined( self._id_17CC ) )
        return;

    self._id_17CC fadeovertime( var_0 );
    self._id_17CC.alpha = 0;
    wait( var_0 );

    if ( !isdefined( self._id_17CC ) )
        return;

    self._id_17CC destroy();
}

_id_4F5E( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    self destroy();
}

_id_17C1( var_0 )
{
    var_1 = _id_6939();
    var_1.label = &"RAIDS_CAPTURE_BAR";
    var_2 = _id_6938();
    var_3 = undefined;
    var_4 = undefined;
    var_5 = _id_45D0( "allowReversal" );

    if ( var_5 )
    {
        var_3 = maps\mp\gametypes\_hud_util::_id_282A( "white", 3, 15 );
        var_3 maps\mp\gametypes\_hud_util::setpoint( "LEFTTOP", undefined, 65, 190 );
        var_4 = maps\mp\gametypes\_hud_util::_id_282A( "white", 3, 15 );
        var_4 maps\mp\gametypes\_hud_util::setpoint( "LEFTTOP", undefined, 115, 190 );
    }

    _id_17C2( var_2, var_1 );
    var_0 _id_7CCA();
    var_2 maps\mp\gametypes\_hud_util::destroyelem();
    var_1 maps\mp\gametypes\_hud_util::destroyelem();

    if ( var_5 )
    {
        var_3 maps\mp\gametypes\_hud_util::destroyelem();
        var_4 maps\mp\gametypes\_hud_util::destroyelem();
    }
}

_id_17C2( var_0, var_1 )
{
    self endon( "end_hud" );

    for (;;)
    {
        var_2 = clamp( _id_45D0( "numCapturesCurrent" ) / _id_45D0( "numCapturesTotal" ), 0, 1 );
        _id_A177( var_1, var_2 );
        _id_A0E4( var_0, var_2 );
        waitframe();
    }
}

_id_7E08( var_0 )
{
    if ( !_id_694B() )
        level._effect["objective_resupply_death"] = loadfx( "vfx/test/raid/objective_resupply_death" );

    _id_6934( self );
    self._id_8F50 = [];
    self._id_2DAA = [];
    self._id_2DAB = [];
    _id_6963( "sourceUseTimeSec", 1.0, [ 0.0, 1.0, 2.0, 3.0, 4.0, 5.0 ] );
    _id_6963( "destUseTimeSec", 2.0, [ 0.0, 1.0, 2.0, 3.0, 4.0, 5.0 ] );
    _id_6963( "useCount", 10, [ 1, 2, 3, 4, 5, 10, 15, 20 ] );
    _id_6963( "pickUpResetTime", 20, [ 5, 10, 15, 20, 25, 30 ] );
    _id_6963( "pickUpHealth", 30, [ 0, 10, 20, 30, 40, 50 ] );
    _id_6962( "expendPickups", 0 );
    thread _id_7E07();
}

_id_7E07()
{
    _id_6983( self._id_695A );

    foreach ( var_1 in self._id_2DAB )
    {
        var_2 = _id_6939();

        switch ( var_1.label )
        {
            case "_a":
                var_2.label = &"RAIDS_RESUPPLY_BAR_FUEL_A";
                break;
            case "_b":
                var_2.label = &"RAIDS_RESUPPLY_BAR_FUEL_B";
                break;
            case "_c":
                var_2.label = &"RAIDS_RESUPPLY_BAR_FUEL_C";
                break;
            default:
                var_2.label = &"RAIDS_RESUPPLY_BAR_FUEL";
                break;
        }

        _id_A177( var_2, 0.0 );
        var_3 = _id_6938();
        var_1._id_4F78 = var_2;
        var_1._id_4F68 = var_3;
    }

    _id_6982( self._id_695A );
    wait 1;

    foreach ( var_1 in self._id_2DAB )
    {
        var_1._id_4F78 maps\mp\gametypes\_hud_util::destroyelem();
        var_1._id_4F68 maps\mp\gametypes\_hud_util::destroyelem();
    }
}

_id_7E0C( var_0 )
{
    var_0 _id_04D1::_id_860A( "friendly", "waypoint_take" );
    var_0 _id_04D1::_id_860E( "friendly", "waypoint_take" );
    var_0 _id_04D1::_id_860A( "enemy", "waypoint_defend" );
    var_0 _id_04D1::_id_860E( "enemy", "waypoint_defend" );
}

_id_7E0F( var_0 )
{
    var_0._id_8F4F = [];
    var_1 = _id_45CE( var_0 );
    var_2 = _id_7E0A( var_0, var_1 );
    var_2._id_7703 = var_2;
    var_0._id_7703 = var_2;
    var_2 _id_7E0C( var_2 );
    thread _id_7E10( var_2 );
}

_id_7E09( var_0 )
{
    var_1 = _id_7E0A( var_0 );
    var_1._id_7703 = var_0._id_982E._id_7703;
    thread _id_7E10( var_1 );
}

_id_7E0A( var_0, var_1 )
{
    var_2 = [];
    var_3 = !_id_4B7C( var_0 );
    var_4 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, !isdefined( var_1 ), 1 );
    self._id_8F50[self._id_8F50.size] = var_4;
    _id_6942( var_4 );
    var_5 = _id_45D0( "sourceUseTimeSec" );
    var_4 _id_04D1::_id_365D();
    var_4 _id_04D1::_id_8A5A( var_5 );
    var_4 _id_04D1::_id_8A57( &"RAIDS_RESUPPLY_USE_SOURCE" );
    var_4 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_SOURCE" );
    var_4 _id_04D1::_id_0C30( "friendly" );
    var_4._id_A23E = 14;
    var_4._id_6BBF = ::_id_6BCA;
    var_4 _id_04D1::_id_2F93();
    return var_4;
}

_id_7E10( var_0 )
{
    _id_6983( self._id_695A );
    var_0 _id_04D1::_id_365D();
    _id_6982( self._id_695A );
    var_0._id_9D65 delete();
    var_0 _id_04D1::_id_2D58();
}

_id_7E0B( var_0 )
{
    var_1 = var_0._id_982E;
    var_2 = _id_7E01( var_0, var_0._id_982D["visuals"] );
    var_2._id_8F54 = var_1;
    var_1._id_8F4F[var_1._id_8F4F.size] = var_2;
    thread _id_7E02( var_2 );
}

_id_7E02( var_0 )
{
    waittillframeend;

    foreach ( var_2 in self._id_2DAA )
        var_2 _id_09C2( var_2, var_0 );

    var_0 _id_04D1::_id_2F93();
    _id_6983( self._id_695A );
    var_0 _id_04D1::_id_365D();
    _id_6982( self._id_695A );

    if ( !isdefined( var_0._id_695A ) )
        var_0 _id_04D1::_id_2F93();
}

_id_7E01( var_0, var_1 )
{
    var_2 = _id_04D1::_id_27D6( game["attackers"], var_0, var_1, ( 0, 0, 0 ), 0, 1 );
    _id_6942( var_2 );
    var_2._id_0C33 = 1;
    var_2._id_6B62 = ::_id_6B65;
    var_2._id_6AEF = ::_id_6AF1;
    var_2._id_6B63 = ::_id_7E00;
    var_2._id_6BC2 = _id_04D1::_id_7E30;
    var_2._id_6B93 = ::_id_6B95;
    var_2._id_138A = _id_45D0( "pickUpResetTime" );
    var_2 _id_04D1::_id_8A57( &"RAIDS_RESUPPLY_USE_SOURCE" );
    var_2 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_SOURCE_PICKUP" );
    var_2 _id_04D1::_id_0C30( "friendly" );
    var_2 _id_6B95();

    foreach ( var_4 in var_2._id_A582 )
    {
        var_4 _meth_82C3( 1 );
        var_4 _meth_849F( 1 );
        var_4.damagecallback = ::_id_7E12;
        var_4._id_3FCA = var_2;
    }

    return var_2;
}

_id_7E0D( var_0 )
{
    var_1 = _id_7E01( var_0, var_0._id_982D["visuals"] );
    thread _id_7E02( var_1 );
}

_id_7E0E( var_0 )
{
    var_1 = _id_27DE( var_0._id_982E getentitynumber(), game["attackers"], var_0.origin, ( 0, 0, 0 ) );
    var_1 _id_04D1::_id_8A60( "none" );
    var_1 _id_04D1::_id_0C30( "friendly" );
    _id_7E0C( var_1 );
    _id_6983( self._id_695A );
    var_1 _id_04D1::_id_8A60( "any" );
    _id_6982( self._id_695A );
    var_1 _id_04D1::_id_2D58();
}

_id_6B65( var_0 )
{
    _id_7DFD( var_0 );
    var_0 iprintlnbold( &"RAIDS_RESUPPLY_USED_SOURCE" );
}

_id_6AF1( var_0 )
{
    _id_7DFE( var_0 );
    self._id_10F5 = 0;
}

_id_6B95()
{
    self._id_10F5 = 1;

    foreach ( var_1 in self._id_A582 )
    {
        var_1.maxhealth = self._id_79AD _id_45D0( "pickUpHealth" );
        var_1._id_006A = 0;
    }
}

_id_7E13( var_0 )
{
    self endon( "reset" );
    self endon( "pickup_object" );
    var_0 _meth_849F( 1 );
    var_0.damagecallback = ::_id_7E12;
}

_id_7E12( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( self._id_3FCA._id_10F5 )
        return;

    if ( isdefined( var_1 ) )
        var_1 _id_04C7::_id_A102( "standard" );

    self._id_006A = self._id_006A + var_2;

    if ( self._id_006A >= self.maxhealth )
    {
        var_12 = self.origin;
        self._id_3FCA _id_04D1::_id_7E30();
        playfx( common_scripts\utility::_id_44F5( "objective_resupply_death" ), var_12 );
        var_12 = var_12 + ( 0, 0, 5 );
        radiusdamage( var_12, 200, 150, 50, var_1 );
        _func_175( var_12, 300, 50, 2.0 );
    }
}

_id_7DFD( var_0 )
{
    var_0.carryicon = var_0 maps\mp\gametypes\_hud_util::createicon( "icon_raid_objective_resupply_carry", 50, 50 );
    var_0.carryicon maps\mp\gametypes\_hud_util::setpoint( "BOTTOM LEFT", "BOTTOM LEFT", 0, -90 );
}

_id_7DFE( var_0 )
{
    if ( isdefined( var_0.carryicon ) )
        var_0.carryicon maps\mp\gametypes\_hud_util::destroyelem();
}

_id_866E()
{
    _id_2DD1();
    return 1;
}

_id_7E00( var_0 )
{
    var_0 iprintlnbold( &"RAIDS_RESUPPLY_CANT_USE_SOURCE" );
}

_id_7E11( var_0 )
{
    var_0 iprintlnbold( &"RAIDS_RESUPPLY_SOURCE_USED_UP" );
}

_id_6BCA( var_0 )
{
    if ( isdefined( var_0._id_2016 ) )
    {
        _id_7E00( var_0 );
        return;
    }

    var_1 = self._id_7703;

    if ( var_1._id_9D65._id_8F4F.size )
    {
        var_2 = undefined;

        foreach ( var_4 in var_1._id_9D65._id_8F4F )
        {
            if ( !isdefined( var_4._id_2006 ) )
            {
                var_2 = var_4;
                break;
            }
        }

        if ( isdefined( var_2 ) )
            var_2 _id_04D1::_id_86F9( var_0 );
        else
        {
            _id_7E11( var_0 );
            return;
        }
    }
    else
    {
        _id_7E11( var_0 );
        return;
    }

    var_0 iprintlnbold( &"RAIDS_RESUPPLY_USED_SOURCE" );
}

_id_7E05( var_0 )
{
    if ( !isdefined( var_0._id_81E8 ) )
        var_0._id_81E8 = "";

    var_1 = _id_45CE( var_0 );
    var_2 = _id_7E04( var_0, var_1 );
    var_2._id_7703 = var_2;
    var_2.label = var_0._id_81E8;
    var_0._id_7703 = var_2;
    var_3 = 0;

    foreach ( var_6, var_5 in self._id_2DAB )
    {
        if ( common_scripts\utility::_id_55AF( var_5.label, var_2.label ) )
            break;

        var_3++;
    }

    self._id_2DAB = common_scripts\utility::_id_0F86( self._id_2DAB, var_2, var_3 );
    var_2 _id_04D1::_id_860A( "friendly", "waypoint_deliver" + var_2.label );
    var_2 _id_04D1::_id_860E( "friendly", "waypoint_deliver" + var_2.label );
    var_2 _id_04D1::_id_860A( "enemy", "waypoint_defend" + var_2.label );
    var_2 _id_04D1::_id_860E( "enemy", "waypoint_defend" + var_2.label );
    var_2._id_A202 = 0;
    thread _id_7E06( var_2 );
}

_id_7E03( var_0 )
{
    var_1 = _id_7E04( var_0 );
    var_1._id_7703 = var_0._id_982E._id_7703;
    thread _id_7E06( var_1 );
}

_id_7E04( var_0, var_1 )
{
    var_2 = [];
    var_3 = _id_04D1::_id_2837( game["attackers"], var_0, var_2, var_1, !isdefined( var_1 ), 1 );
    self._id_2DAA[self._id_2DAA.size] = var_3;
    _id_6942( var_3 );
    var_4 = _id_45D0( "destUseTimeSec" );
    var_3 _id_04D1::_id_365D();
    var_3 _id_04D1::_id_8A5A( var_4 );
    var_3 _id_04D1::_id_8A57( &"RAIDS_RESUPPLY_USE_DEST" );
    var_3 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_DEST" );
    var_3 _id_04D1::_id_86B5( [] );
    var_3 _id_04D1::_id_0C30( "friendly" );
    var_3._id_A23E = 15;
    var_3._id_6AC9 = ::_id_6ACA;
    var_3._id_6BBF = ::_id_6BC9;
    var_3 _id_04D1::_id_2F93();
    return var_3;
}

_id_7E06( var_0 )
{
    _id_6983( self._id_695A );
    var_0 _id_04D1::_id_365D();
    _id_6982( self._id_695A );
    var_0._id_9D65 delete();
    var_0 _id_04D1::_id_2D58();
}

_id_6ACA( var_0 )
{
    var_0 iprintlnbold( &"RAIDS_RESUPPLY_CANT_USE_DEST" );
}

_id_6BC9( var_0 )
{
    var_0 iprintlnbold( &"RAIDS_RESUPPLY_USED_DEST" );
    var_1 = self._id_7703;
    var_2 = var_1._id_79AD _id_45D0( "useCount" );
    var_3 = var_0._id_2016;
    var_0._id_2016 [[ var_0._id_2016._id_6BC2 ]]();

    if ( var_1._id_79AD _id_45D0( "expendPickups" ) )
    {
        var_3._id_8F54._id_8F4F = common_scripts\utility::_id_0F93( var_3._id_8F54._id_8F4F, var_3 );
        var_3 _id_04D1::_id_2D2F();
        maps\mp\_utility::_id_2D4F( var_3 );

        if ( var_3._id_8F54._id_8F4F.size <= 0 )
            var_3._id_8F54._id_7703 _id_04D1::_id_2F93();
    }

    var_1._id_A202++;
    var_4 = clamp( var_1._id_A202 / var_2, 0.0, 1.0 );
    _id_A177( var_1._id_4F78, var_4 );
    _id_A0E4( var_1._id_4F68, var_4 );

    if ( var_4 >= 1.0 )
    {
        _id_6935( var_1._id_695A );
        level._id_256A = var_1;
    }
}

_id_1FBB( var_0 )
{
    _id_6934( self );
    _id_6963( "captureTimeSec", _id_0501::_id_4647( "capture_time" ), [ 10, 15, 20, 30, 45, 60 ] );
    _id_6965( "allowReversal", _id_0501::_id_4648( "capture_reversable" ), [ 0, 1 ] );
    _id_6962( "isSkirmishPoint", 0 );
    _id_6965( "captureContestable", _id_0501::_id_4648( "capture_contestable" ), [ 1, 0 ] );
    _id_6962( "isProtectPoint", 0 );
}

_id_1FC2( var_0 )
{
    _id_6983( self.targetname );
    var_1 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_1 = self._id_81E1;

    self._id_57AA = 0;
    var_2 = _id_0502::_id_4518( "capture_defend", var_1 );
    var_3 = game["attackers"];

    if ( isdefined( self._id_8260 ) && self._id_8260 == "reverse_capture" )
    {
        self._id_57AA = 1;
        var_3 = game["defenders"];
        var_2 = 100;
    }

    var_4 = _id_45CE( var_0 );
    var_5 = [];
    var_6 = _id_04D1::_id_2837( var_3, var_0, var_5, var_4, 0, 1 );
    _id_6942( var_6 );

    if ( isdefined( var_1 ) )
        var_6._id_6515 = var_1;

    var_6._id_57AA = self._id_57AA;
    var_6 _id_04D1::_id_2F93();
    var_6._id_931A = "";
    var_6 _id_1FBD( "unoccupied" );
    var_6 _id_04D1::_id_86CD( 0 );
    var_6._id_6BBF = undefined;
    var_7 = _id_45D0( "captureTimeSec" );
    var_6._id_57D2 = _id_45D0( "isSkirmishPoint" );
    var_6.isprotectpoint = _id_45D0( "isProtectPoint" );
    var_6 _id_04D1::_id_365D();
    var_6 _id_04D1::_id_8A5A( var_7 );
    var_6 _id_04D1::_id_8A59( &"MP_CAPTURING_OBJECTIVE" );
    var_6._id_59DD = 1;
    var_6._id_502A = "raidZoneCaptureHP";
    var_6._id_681A = 1;
    var_6._id_7765 = 0;
    var_6 _id_04D1::_id_8A60( "any" );
    var_6 _id_04D1::_id_86CD( 1 );
    var_6 _id_04D1::_id_1F49( 1 );
    var_6._id_6BBF = ::_id_6ACC;

    if ( var_6._id_57D2 )
    {
        var_6._id_6BCB = ::_id_6BA3;
        var_6._id_6BBE = ::_id_8C94;
    }
    else if ( var_6.isprotectpoint )
    {
        var_6._id_6BCB = ::onprotectpointobjectiveuseupdate;
        var_6._id_6BBE = ::onprotectpointobjectiveupdateuserate;
        var_6._id_6AFA = ::onprotectpointenduse;
        var_6 _id_04D1::cancapwithoutclaim( 1 );

        if ( isdefined( level.commsguy ) )
            var_6.agenttoprotect = level.commsguy;
    }
    else
    {
        var_6._id_6BCB = ::_id_6ACD;
        var_6._id_6BBE = ::_id_6ACB;
    }

    var_6._id_76EB = 0;
    var_6._id_76E3 = 0;
    var_6._id_76E4 = 0;
    self._id_1FBA = var_6;
    var_0._id_1FBA = var_6;
    level._id_08D1[level._id_08D1.size] = var_6;

    if ( !common_scripts\utility::_id_0F79( level._id_695E, ::_id_1FBC ) )
        level._id_695E[level._id_695E.size] = ::_id_1FBC;

    if ( var_6.isprotectpoint && isdefined( var_6.agenttoprotect ) )
        var_6 _id_0990( var_6.agenttoprotect, undefined, ( 0, 0, 100 ), var_7 * 1000, var_2, 0, 1 );
    else
        var_6 _id_0990( var_6._id_28D4 + var_6._id_6A1D, undefined, undefined, var_7 * 1000, var_2, 0, 1 );

    var_6 thread _id_1FBE();
    _id_6982( self.targetname );
    level._id_08D1 = common_scripts\utility::_id_0F93( level._id_08D1, var_6 );

    if ( level._id_08D1.size == 0 )
        level._id_695E = common_scripts\utility::_id_0F93( level._id_695E, ::_id_1FBC );

    _id_04F7::_id_5A4F( var_0.origin, 750.0 );
    _id_04F7::_id_2F99( var_0.origin, 750.0 );
    self notify( "end_hud" );

    if ( isdefined( self._id_1921 ) )
    {
        foreach ( var_9 in self._id_1921 )
            var_9 delete();
    }

    var_6 _id_7CCA();
    var_6 _id_04D1::_id_2F93();
    var_6 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_6 _id_04D1::_id_2D58();
    var_0 delete();
}

_id_1FBC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    foreach ( var_12 in level._id_08D1 )
    {
        if ( var_1 istouching( var_12._id_9D65 ) )
        {
            if ( var_1.team == game["attackers"] )
            {
                var_1 thread _id_047A::_id_5A82( var_10, var_9, var_4 );
                var_1._id_62A1["assaultObjective"] = var_12;
            }

            if ( var_1.team == game["defenders"] )
            {
                var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
                var_1._id_62A1["defendObjective"] = var_12;
            }

            continue;
        }

        if ( var_10 istouching( var_12._id_9D65 ) )
        {
            var_1 thread maps\mp\gametypes\_missions::_id_80BB( var_4, var_3 );

            if ( var_10.team == game["attackers"] )
            {
                var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
                var_1._id_62A1["defendObjective"] = var_12;
            }

            if ( var_10.team == game["defenders"] )
            {
                var_1 thread _id_047A::_id_10BA( var_10, var_9, var_4 );
                var_1._id_62A1["assaultObjective"] = var_12;
            }
        }
    }
}

_id_6ACC( var_0 )
{
    var_1 = var_0;
    var_2 = undefined;

    foreach ( var_4 in self._id_9AC3[game["attackers"]] )
    {
        var_4.player thread _id_7935();
        var_0 notify( "ch_capture", self );

        if ( !isdefined( var_2 ) || var_4.starttime < var_2 )
        {
            var_1 = var_4.player;
            var_2 = var_4.starttime;
        }
    }

    level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_1 );
    _id_6935( self._id_695A );
}

_id_7935()
{
    maps\mp\_utility::incplayerstat( "pointscaptured", 1 );
    maps\mp\_utility::incpersstat( "captures", 1 );
    maps\mp\gametypes\_persistence::statsetchild( "round", "captures", self.pers["captures"] );
    level thread maps\mp\gametypes\_rank::_id_1457( "capture", self );
    maps\mp\gametypes\_missions::processchallenge( "ch_heroics_destroyer" );
}

_id_6ACB()
{
    var_0 = game["attackers"];
    var_1 = game["defenders"];
    var_2 = self._id_79AD _id_45D0( "captureContestable" );
    var_3 = self._id_79AD _id_45D0( "allowReversal" );

    if ( isdefined( self._id_57AA ) && self._id_57AA )
    {
        var_0 = game["defenders"];
        var_1 = game["attackers"];
    }

    var_4 = self._id_689F[var_0];
    var_5 = self._id_689F[var_1];
    var_6[0] = 0;
    var_6[1] = 1;
    var_6[2] = 1.5;
    var_6[3] = 1.75;
    var_6[4] = 2.0;
    var_6[5] = 2.1;
    var_6[6] = 2.2;
    var_6[7] = 2.3;
    var_6[8] = 2.4;
    var_6[9] = 2.5;
    var_7[0] = 0;
    var_7[1] = -0.25;
    var_7[2] = -0.5;
    var_7[3] = -0.75;
    var_7[4] = -1.0;

    if ( !var_2 && var_4 )
        var_5 = 0;

    self._id_A22B = 0;
    self._id_915C = var_4 && var_5;

    if ( var_4 && !var_5 )
        self._id_A22B = var_6[int( _func_0AF( int( var_4 ), var_6.size - 1 ) )];

    if ( !var_4 && var_5 )
    {
        if ( isdefined( self._id_7766 ) && self._id_28D5 == self._id_7766 || self._id_28D5 == 0 )
            self._id_A22B = 0;
        else
            self._id_A22B = var_7[int( _func_0AF( int( var_5 ), var_7.size - 1 ) )];
    }

    _id_1FBF( var_4, var_5 );
    self._id_76EB = self._id_A22B;
    self._id_76E3 = var_4;
    self._id_76E4 = var_5;
}

_id_1FBF( var_0, var_1 )
{
    var_2 = self._id_A23F - self._id_28D5;

    if ( var_2 <= 0 )
        return;

    var_3 = game["attackers"];
    var_4 = game["defenders"];

    if ( isdefined( self._id_57AA ) && self._id_57AA )
    {
        var_3 = game["defenders"];
        var_4 = game["attackers"];
    }

    if ( self._id_A22B != self._id_76EB || self._id_76E3 != var_0 || self._id_76E4 != var_1 )
    {
        if ( self._id_A22B <= 0 )
        {
            if ( var_0 > 0 && var_1 > 0 )
                _id_1FBD( "contested" );
            else if ( var_1 > 0 )
                _id_1FBD( "losing" );
            else
                _id_1FBD( "unoccupied" );
        }
        else
            _id_1FBD( "taking" );
    }
}

_id_8C94()
{
    var_0[0] = 0;
    var_0[1] = 1;
    var_0[2] = 1.5;
    var_0[3] = 1.75;
    var_0[4] = 2.0;
    var_0[5] = 2.1;
    var_0[6] = 2.2;
    var_0[7] = 2.3;
    var_0[8] = 2.4;
    var_0[9] = 2.5;
    var_1[0] = 0;
    var_1[1] = 0.25;
    var_1[2] = 0.5;
    var_1[3] = 0.75;
    var_1[4] = 1.0;
    var_1[5] = 1.1;
    var_1[6] = 1.2;
    var_1[7] = 1.3;
    var_1[8] = 1.4;
    var_1[9] = 1.5;
    var_2 = game["attackers"];
    var_3 = maps\mp\_utility::getotherteam( var_2 );
    var_4 = self._id_689F[var_2];
    var_5 = self._id_689F[var_3];

    if ( level.gameended )
        self._id_A22B = 0;

    if ( var_5 > 0 && var_4 > 0 )
    {
        if ( var_4 >= var_5 )
            self._id_A22B = ( var_4 - var_5 ) / var_5 * 1 + 0.25;
        else
            self._id_A22B = ( var_5 - var_4 ) / var_4 * -0.5;
    }
    else if ( var_5 == 0 )
        self._id_A22B = var_0[var_4];
    else if ( var_4 == 0 )
        self._id_A22B = -1 * var_1[var_5];

    _id_8C93();
    self._id_76EB = self._id_A22B;
    self._id_76E3 = var_4;
    self._id_76E4 = var_5;
}

_id_8C93()
{
    var_0 = self._id_A23F - self._id_28D5;

    if ( var_0 <= 0 )
        return;

    if ( self._id_A22B == 0 )
        _id_1FBD( "unoccupied" );
    else if ( self._id_A22B > 0 )
        _id_1FBD( "taking" );
    else
        _id_1FBD( "losing" );
}

_id_6BA3( var_0, var_1, var_2 )
{
    self._id_4D04 = 0;

    if ( self._id_230F != self._id_6DB2 && self._id_5B82 == self._id_230F )
    {
        self._id_28D5 = 0;
        _id_6957();
    }
    else
        _id_6B5D( var_0, var_1, var_2 );
}

_id_6ACD( var_0, var_1, var_2 )
{
    self._id_4D04 = 0;
    var_3 = undefined;
    var_4 = self._id_79AD _id_45D0( "allowReversal" );

    if ( var_4 )
    {
        if ( self._id_7765 == 0 && var_1 >= 0.33 )
        {
            self._id_7765 = 0.33;
            self._id_7766 = self._id_28D5;
        }
        else if ( self._id_7765 == 0.33 && var_1 >= 0.66 )
        {
            self._id_7765 = 0.66;
            self._id_7766 = self._id_28D5;
        }

        if ( self._id_7765 == 0.33 && var_1 < 0.33 )
        {
            self._id_28D5 = self._id_7766;
            self._id_4D04 = 1;
            var_2 = 0;
            var_3 = 1;
        }
        else if ( self._id_7765 == 0.66 && var_1 < 0.66 )
        {
            self._id_28D5 = self._id_7766;
            self._id_4D04 = 1;
            var_2 = 0;
            var_3 = 1;
        }
    }
    else if ( self._id_7765 < self._id_28D5 )
        self._id_7765 = self._id_28D5;
    else
    {
        self._id_28D5 = self._id_7765;
        self._id_4D04 = 1;
        var_2 = 0;
    }

    if ( self._id_28D5 + var_2 <= 0 )
    {
        self._id_28D5 = 0;
        _id_6957();
    }
    else if ( var_2 <= 0 )
    {
        _id_6957();

        if ( common_scripts\utility::_id_562E( var_3 ) )
            _id_04D1::_id_A18F();
    }
    else
        _id_6B5D( var_0, var_1, var_2 );
}

onprotectpointobjectiveupdateuserate()
{
    var_0 = game["attackers"];
    var_1 = game["defenders"];

    if ( !common_scripts\utility::_id_3C77( "commAgentDamaged" ) && self._id_76EB == 0 && self._id_230F == var_0 )
        self notify( "hostilesNeutralized" );

    if ( level.cappointagentactive && common_scripts\utility::_id_3C77( "capturePointShouldProgress" ) )
    {
        self._id_A22B = 1;
        _id_1FBF( 1, 0 );
    }
    else
    {
        self._id_A22B = 0;
        _id_1FBF( 0, 0 );
    }

    self._id_76EB = self._id_A22B;
}

onprotectpointobjectiveuseupdate( var_0, var_1, var_2 )
{
    var_3 = game["attackers"];
    var_4 = game["defenders"];
    self._id_4D04 = 0;
    var_5 = undefined;

    if ( self._id_7765 < self._id_28D5 )
        self._id_7765 = self._id_28D5;
    else
    {
        self._id_28D5 = self._id_7765;
        self._id_4D04 = 1;
        var_2 = 0;
    }

    if ( self._id_28D5 + var_2 <= 0 )
    {
        self._id_28D5 = 0;
        _id_6957();
    }
    else if ( var_2 <= 0 )
    {
        _id_6957();

        if ( self._id_689F[var_3] == 0 || self._id_689F[var_4] == 0 )
            _id_04D1::_id_A18F();
    }
    else
        _id_6B5D( var_0, var_1, var_2 );
}

onprotectpointenduse( var_0, var_1, var_2 )
{
    if ( level.cappointagentactive && common_scripts\utility::_id_3C77( "capturePointShouldProgress" ) )
        thread maintainprotectpointprogress();
}

maintainprotectpointprogress()
{
    self._id_28D5 = self._id_28D5 + 50 * self._id_A22B;

    if ( self._id_28D5 <= 0 )
    {
        self._id_28D5 = self._id_28D5 * -1;
        self._id_5B82 = self._id_230F;
        onprotectpointobjectiveupdateuserate();
    }

    if ( isdefined( self._id_6BCB ) )
        onprotectpointobjectiveuseupdate( self._id_230F, self._id_28D5 / self._id_A23F, 50 * self._id_A22B / self._id_A23F );

    waitframe();

    while ( level.cappointagentactive && common_scripts\utility::_id_3C77( "capturePointShouldProgress" ) && self._id_230F == "none" )
    {
        self._id_28D5 = self._id_28D5 + 50 * self._id_A22B;

        if ( self._id_28D5 <= 0 )
        {
            self._id_28D5 = self._id_28D5 * -1;
            self._id_5B82 = self._id_230F;
            onprotectpointobjectiveupdateuserate();
        }

        if ( isdefined( self._id_6BCB ) )
            onprotectpointobjectiveuseupdate( self._id_230F, self._id_28D5 / self._id_A23F, 50 * self._id_A22B / self._id_A23F );

        waitframe();
    }
}

_id_1FBE()
{
    self endon( "deleted" );
    var_0 = 0;
    var_1 = 0;
    var_2 = game["attackers"];
    var_3 = game["defenders"];

    if ( isdefined( self._id_57AA ) && self._id_57AA )
    {
        var_2 = game["defenders"];
        var_3 = game["attackers"];
    }

    var_4 = 4;
    var_5 = gettime();
    var_6 = [];

    for (;;)
    {
        var_7 = self._id_689F[var_2];
        var_8 = self._id_689F[var_3];

        if ( var_7 && var_8 && self._id_79AD _id_45D0( "captureContestable" ) )
        {
            _id_6981( self._id_695A );
            var_6 = [];
        }
        else if ( var_7 )
        {
            var_9 = "capturing";

            if ( var_0 == 0 || var_1 != 0 )
                var_9 = "start_capture";

            _id_6981( self._id_695A, var_9 );
            var_10 = [];

            foreach ( var_12 in self._id_9AC3[game["attackers"]] )
            {
                var_13 = var_12.player;

                if ( isdefined( var_6 ) && var_6.size > 0 && common_scripts\utility::_id_0F79( var_6, var_13 ) )
                {
                    if ( !isdefined( var_13.capturing_objective_time ) )
                        var_13.capturing_objective_time = 0;

                    var_13.capturing_objective_time = var_13.capturing_objective_time + ( gettime() - var_5 );

                    if ( var_13.capturing_objective_time >= var_4 * 1000 )
                    {
                        if ( var_13 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
                            _id_0502::raidawardsecuringobjectiveevent( var_13 );

                        var_13.capturing_objective_time = 0;
                    }
                }

                var_10[var_10.size] = var_13;
            }

            var_6 = var_10;
        }
        else
            var_6 = [];

        var_5 = gettime();
        var_0 = var_7;
        var_1 = var_8;
        waitframe();
    }
}

_id_1FBD( var_0 )
{
    self._id_931A = var_0;
    var_1 = undefined;

    if ( isdefined( self._id_6515 ) )
        var_1 = self._id_6515;

    switch ( self._id_931A )
    {
        case "enemyOwns":
            _id_04D1::_id_0C30( "friendly" );
            var_2 = _id_0502::_id_4518( "capture_defend_enemy", var_1 );
            _id_860A( var_2, var_1 );
            _id_8614( var_2 );
            break;
        case "unoccupied":
            _id_6957();
            _id_04D1::_id_0C30( "any" );
            var_2 = _id_0502::_id_4518( "capture_defend", var_1 );
            _id_860A( var_2, var_1 );
            _id_8614( var_2 );
            break;
        case "taking":
            _id_04D1::_id_0C30( "any" );
            var_2 = _id_0502::_id_4518( "taking_losing", var_1 );
            _id_860A( var_2, var_1 );
            _id_8617( "taking", var_2 );
            break;
        case "contested":
            _id_6957();
            _id_04D1::_id_0C30( "any" );
            var_2 = _id_0502::_id_4518( "contested_contested_hp", var_1 );
            _id_860A( var_2, var_1 );
            _id_8614( var_2 );
            break;
        case "losing":
            _id_04D1::_id_0C30( "any" );
            var_2 = _id_0502::_id_4518( "capture_defend_enemy", var_1 );
            _id_860A( var_2, var_1 );

            if ( common_scripts\utility::_id_562E( self._id_57D2 ) || self._id_79AD _id_45D0( "allowReversal" ) && self._id_A22B )
                _id_8617( "losing", var_2 );
            else
                _id_8614( var_2 );

            break;
        default:
            break;
    }

    _id_1FB5( var_0 );
    captureworldvisualization( var_0 );
}

_id_73E7( var_0 )
{
    if ( var_0 _id_4B4D() && ( isdefined( var_0._id_502A ) && ( var_0._id_502A == "raidZoneCaptureHP" || var_0._id_502A == "raidEscortTrigger" || var_0._id_502A == "raidZoneCaptureTwar" ) || common_scripts\utility::_id_562E( var_0.snapicon ) ) )
        var_0 _id_8CFD( self );
}

_id_73E8( var_0 )
{
    if ( !isdefined( self ) )
        return;

    if ( var_0 _id_4B4D() && ( isdefined( var_0._id_502A ) && ( var_0._id_502A == "raidZoneCaptureHP" || var_0._id_502A == "raidEscortTrigger" || var_0._id_502A == "raidZoneCaptureTwar" ) || common_scripts\utility::_id_562E( var_0.snapicon ) ) )
        var_0 _id_A088( self );
}

capturezonecenternodesetup( var_0 )
{
    self.zonecenternode = var_0;
}

_id_1FB4( var_0 )
{
    _id_0502::_id_2548( var_0._id_0165 );

    if ( !isdefined( self._id_1921 ) )
        self._id_1921 = [];

    if ( getdvarint( "trailer_disable_borders", 0 ) > 0 )
    {
        var_0.origin = var_0.origin + ( 0, 0, -1000 );
        var_0 _meth_805C();
        return;
    }

    var_1 = game["attackers"];
    var_2 = game["defenders"];

    switch ( var_0._id_0165 )
    {
        case "BorderVisualization_unoccupied":
            self._id_1921["unoccupied"] = var_0;
            self._id_1921["unoccupied"] thread _id_0502::_id_8C21( var_1 );
            break;
        case "BorderVisualization_blue":
            self._id_1921["friendly"] = var_0;
            self._id_1921["friendly"] thread _id_0502::_id_8C21( var_2 );
            break;
        case "BorderVisualization_enemy":
            self._id_1921["enemy"] = var_0;
            var_0 _meth_805C();
            break;
        case "BorderVisualization_contested":
            self._id_1921["contested"] = var_0;
            var_0 _meth_805C();
            break;
    }
}

_id_1FB5( var_0 )
{
    if ( !isdefined( self._id_79AD._id_1921 ) )
        return;

    foreach ( var_2 in self._id_79AD._id_1921 )
    {
        var_2 _meth_805C();
        var_2 notify( "clear" );
    }

    var_4 = game["attackers"];
    var_5 = game["defenders"];

    switch ( var_0 )
    {
        case "enemyOwns":
            self._id_79AD._id_1921["enemy"] thread _id_0502::_id_8C21( var_4 );
            self._id_79AD._id_1921["friendly"] thread _id_0502::_id_8C21( var_5 );
            break;
        case "unoccupied":
            self._id_79AD._id_1921["unoccupied"] thread _id_0502::_id_8C21( var_4 );
            self._id_79AD._id_1921["friendly"] thread _id_0502::_id_8C21( var_5 );
            break;
        case "taking":
            self._id_79AD._id_1921["friendly"] thread _id_0502::_id_8C21( var_4 );
            self._id_79AD._id_1921["enemy"] thread _id_0502::_id_8C21( var_5 );
            break;
        case "contested":
            self._id_79AD._id_1921["contested"] _meth_805B();
            break;
        case "losing":
            self._id_79AD._id_1921["enemy"] thread _id_0502::_id_8C21( var_4 );
            self._id_79AD._id_1921["friendly"] thread _id_0502::_id_8C21( var_5 );
            break;
        default:
            break;
    }
}

captureworldsetup( var_0 )
{
    _id_0502::_id_2548( var_0._id_0165 );

    if ( !isdefined( self.worldvisualizations ) )
        self.worldvisualizations = [];

    if ( !isdefined( self.worldvisualizationsunoccupied ) )
        self.worldvisualizationsunoccupied = [];

    if ( !isdefined( self.worldvisualizationsfriendly ) )
        self.worldvisualizationsfriendly = [];

    if ( !isdefined( self.worldvisualizationsenemy ) )
        self.worldvisualizationsenemy = [];

    if ( !isdefined( self.worldvisualizationscontested ) )
        self.worldvisualizationscontested = [];

    if ( getdvarint( "trailer_disable_borders", 0 ) > 0 )
    {
        var_0.origin = var_0.origin + ( 0, 0, -1000 );
        var_0 _meth_805C();
        return;
    }

    var_1 = game["attackers"];
    var_2 = game["defenders"];

    switch ( var_0._id_0165 )
    {
        case "WorldVisualization_unoccupied":
            self.worldvisualizationsunoccupied = common_scripts\utility::_id_0F6F( self.worldvisualizationsunoccupied, var_0 );
            self.worldvisualizations["unoccupied"] = self.worldvisualizationsunoccupied;
            common_scripts\utility::_id_0FB2( self.worldvisualizations["unoccupied"], _id_0502::_id_8C21, var_1 );
            break;
        case "WorldVisualization_blue":
            self.worldvisualizationsfriendly = common_scripts\utility::_id_0F6F( self.worldvisualizationsfriendly, var_0 );
            self.worldvisualizations["friendly"] = self.worldvisualizationsfriendly;
            common_scripts\utility::_id_0FB2( self.worldvisualizations["friendly"], _id_0502::_id_8C21, var_2 );
            break;
        case "WorldVisualization_enemy":
            self.worldvisualizationsenemy = common_scripts\utility::_id_0F6F( self.worldvisualizationsenemy, var_0 );
            self.worldvisualizations["enemy"] = self.worldvisualizationsenemy;
            common_scripts\utility::_id_0F71( self.worldvisualizations["enemy"], ::_meth_805C );
            break;
        case "WorldVisualization_contested":
            self.worldvisualizationscontested = common_scripts\utility::_id_0F6F( self.worldvisualizationscontested, var_0 );
            self.worldvisualizations["contested"] = self.worldvisualizationscontested;
            common_scripts\utility::_id_0F71( self.worldvisualizations["contested"], ::_meth_805C );
            break;
    }
}

captureworldvisualization( var_0 )
{
    if ( !isdefined( self._id_79AD.worldvisualizations ) )
        return;

    foreach ( var_2 in self._id_79AD.worldvisualizations )
    {
        foreach ( var_4 in var_2 )
        {
            var_4 _meth_805C();
            var_4 notify( "clear" );
        }
    }

    var_7 = game["attackers"];
    var_8 = game["defenders"];

    switch ( var_0 )
    {
        case "enemyOwns":
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["enemy"], _id_0502::_id_8C21, var_7 );
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["friendly"], _id_0502::_id_8C21, var_8 );
            break;
        case "unoccupied":
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["unoccupied"], _id_0502::_id_8C21, var_7 );
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["friendly"], _id_0502::_id_8C21, var_8 );
            break;
        case "taking":
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["friendly"], _id_0502::_id_8C21, var_7 );
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["enemy"], _id_0502::_id_8C21, var_8 );
            break;
        case "contested":
            common_scripts\utility::_id_0F71( self._id_79AD.worldvisualizations["contested"], ::_meth_805B );
            break;
        case "losing":
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["enemy"], _id_0502::_id_8C21, var_7 );
            common_scripts\utility::_id_0FB2( self._id_79AD.worldvisualizations["friendly"], _id_0502::_id_8C21, var_8 );
            break;
        default:
            break;
    }
}

_id_A211( var_0 )
{
    _id_6934( var_0 );
    _id_6963( "useTime", 10.0, [ 3.0, 5.0, 10.0, 15.0, 20.0 ] );
}

_id_A216( var_0 )
{
    level._id_79EE[level._id_79EE.size] = var_0;
    var_1 = _id_45CE( var_0 );
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, self._id_982D["visuals"], var_1, 0, 1 );
    _id_6942( var_2 );
    var_2 _id_04D1::_id_2F93();
    var_2 _id_04D1::_id_86CD( 0 );
    _id_6983( self.targetname );
    var_2 _id_04D1::_id_365D();
    var_2 _id_04D1::_id_0C30( "friendly" );
    var_2 _id_04D1::_id_8A5A( _id_45D0( "useTime" ) );
    var_2 _id_04D1::_id_8A59( &"MP_CAPTURING_OBJECTIVE" );
    var_2._id_5F95 = 1;
    var_2 _id_04D1::_id_8A60( "any" );
    var_2 _id_04D1::_id_86CD( 1 );
    var_2 _id_860B( "waypoint_capture", "waypoint_defend" );
    var_2._id_A23E = 7;
    var_2._id_6BBF = ::_id_6BC7;
    var_2._id_6ABC = ::_id_6BC5;
    var_2._id_6AFA = ::_id_6BC6;
    _id_6982( self.targetname );

    foreach ( var_4 in self._id_982D["visuals"] )
        var_4 delete();

    var_2 _id_04D1::_id_2F93();
    var_2 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_2 _id_04D1::_id_2D58();
}

_id_6BC7( var_0 )
{
    _id_6935( self._id_695A );
}

_id_6BC5( var_0 )
{
    _id_6958();
    _id_694D( var_0 );
    _id_79B2( self._id_79AD._id_695A );
}

_id_6BC6( var_0, var_1, var_2 )
{
    if ( !var_2 )
        _id_6957();

    _id_694F( var_0, var_1, var_2 );
    _id_79B3( self._id_79AD._id_695A );
}

_id_A210( var_0 )
{
    _id_6934( var_0 );
    _id_6963( "useTime", _id_0501::_id_4647( "useHoldBuild_useTime" ), [ 5, 10, 15, 20 ] );
    self._id_982D["build_trigger"][0]._id_3C65 = 1;
}

_id_1D5D( var_0 )
{
    level._id_79ED[level._id_79ED.size] = var_0;
    var_0 common_scripts\utility::_id_9D9F();
    _id_6983( self.targetname );
    waittillframeend;
    var_1 = 0.0;
    var_2 = 1.0;

    if ( self.targetname == "bridge_1" )
        var_2 = 0.5;
    else if ( self.targetname == "bridge_2" )
        var_1 = 0.5;

    self._id_5B3A = 0;
    var_3 = _id_45CE( var_0 );
    var_4 = ( 0, 0, 60 );
    var_0 common_scripts\utility::_id_9DA3();
    var_5 = "war_hammer_assemble_mp";
    var_6 = _id_04D1::_id_2837( game["attackers"], var_0, [], var_4, !common_scripts\utility::_id_562E( var_0._id_3C65 ), 1 );
    var_6 _id_04D1::_id_8A57( &"RAIDS_REPAIR_USE" );
    var_6._id_5F95 = 1;
    var_6 _id_04D1::_id_0C30( "friendly" );
    var_6 _id_04D1::_id_8A60( "any" );
    var_6._id_A248 = var_5;
    var_6._id_A23C = 0;
    var_6._id_A23E = 7;
    var_6._id_681A = 1;
    var_6._id_113F = 0;
    var_6._id_7894 = 1;
    var_0._id_1D4F = var_6;
    var_7 = [];
    var_8 = 1;
    var_9 = self._id_982D["build_trigger"];

    foreach ( var_11 in var_9 )
    {
        if ( !isdefined( var_11._id_1D4F ) )
        {
            var_8 = 0;
            break;
        }

        var_7[var_7.size] = var_11._id_1D4F;
    }

    var_13 = undefined;

    if ( var_8 )
    {
        var_14 = _id_45D0( "useTime" );
        var_13 = _id_04D1::_id_A226( var_7 );
        var_13._id_5F95 = 1;
        var_13 _id_04D1::_id_8A5A( var_14 );
        var_13 _id_04D1::_id_8A59( &"RAIDS_REPAIR_USE_BAR" );
        var_13._id_6ABC = ::_id_1D5F;
        var_13._id_6AFA = ::_id_1D60;
        var_13._id_6BBF = ::_id_1D5E;
        var_13._id_A22C = ::_id_1D64;
        var_13._id_A212 = ::_id_1D63;
        var_13._id_1D58 = self;
        var_13._id_502A = "raidConstruct";
        var_13._id_A23E = 7;
        var_13._id_681A = 1;
        var_13._id_A248 = var_5;
        var_13._id_A23C = 0;
        _id_6942( var_13 );
        var_15 = ( 0, 0, 0 );

        foreach ( var_17 in var_7 )
            var_15 = var_15 + var_17._id_28D4;

        var_15 = var_15 * ( 1.0 / var_7.size ) + var_4;
        var_13 _id_1D53( "not_building" );
        var_13 _id_0990( var_15, undefined, undefined, var_14 * 1000, 11, 0, 1, var_1, var_2, 0, [ 0.5 ] );
        var_13 thread _id_1D54();
        self._id_601F = var_13;
        thread _id_2384( var_13 );
    }

    _id_6982( self.targetname );

    foreach ( var_20 in self._id_692D )
    {
        var_20 _meth_8054();

        foreach ( var_22 in var_20._id_8BF7 )
        {
            foreach ( var_24 in var_22 )
                var_24 _id_0502::_id_79C6();
        }
    }

    self notify( "end_hud" );
    var_6 _id_04D1::_id_2F93();
    var_6 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_6 _id_04D1::_id_2D58();
    var_0 delete();
}

_id_1D54()
{
    level endon( "game_ended" );
    self endon( "disabled" );
    var_0 = _id_04D1::_id_45D4( self );

    for (;;)
    {
        waittillframeend;
        var_1 = _id_04D1::_id_45D4( self );

        if ( var_1 != var_0 )
        {
            if ( var_1 > 0 )
                _id_1D53( "building" );
            else
                _id_1D53( "not_building" );

            var_0 = var_1;
        }

        waitframe();
    }
}

_id_2384( var_0 )
{
    level endon( "game_ended" );
    self waittill( "end_hud" );
    waittillframeend;
    var_0 _id_7CCA();
}

_id_1D63( var_0 )
{
    _id_8CFD( var_0 );
}

_id_1D5F( var_0 )
{
    var_0._id_581C = 1;
    var_0._id_1D5B = gettime();
    var_0 thread _id_0502::raidawardbuildxpevent();
    _id_694D( var_0 );
    thread _id_1D61( var_0 );
}

_id_1D61( var_0 )
{
    if ( self._id_54F6.size > 0 )
        return;

    self endon( "stop_percent_update" );
    var_1 = self._id_1D58;

    for (;;)
    {
        _id_6981( var_1._id_695A );
        waitframe();
        var_2 = int( self._id_28D5 / self._id_A23F * 100 );

        if ( var_2 >= var_1._id_5B3A + 5 )
        {
            var_1._id_5B3A = var_1._id_5B3A + 5;
            var_1 notify( "trigger", var_1._id_5B3A + "_percent", var_0 );
        }

        if ( self._id_28D5 / self._id_A23F >= 1.0 )
            break;
    }
}

_id_1D60( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
    {
        var_1._id_581C = 0;
        _id_A088( var_1 );
    }

    _id_694F( var_0, var_1, var_2 );

    if ( self._id_54F6.size > 0 )
        return;

    if ( self._id_28D5 / self._id_A23F < 1.0 )
        self notify( "stop_percent_update" );
}

_id_1D64( var_0 )
{
    var_1[0] = 0;
    var_1[1] = 1;
    var_1[2] = 1.25;
    var_1[3] = 1.5;
    var_1[4] = 1.75;
    var_1[5] = 2.0;
    var_1[6] = 2.1;
    var_1[7] = 2.2;
    var_1[8] = 2.3;
    var_1[9] = 2.4;
    var_2 = 0;

    foreach ( var_5, var_4 in self._id_6E79._id_A22B )
    {
        if ( var_4 > 0.0 )
            var_2++;
    }

    if ( !var_2 )
        return 1.0;

    var_4 = var_1[int( _func_0AF( int( var_2 ), var_1.size - 1 ) )];
    return var_4 / var_2;
}

_id_1D5E( var_0 )
{
    self._id_1D58 notify( "built" );
    _id_0502::_id_7921( var_0 );
    _id_6935( self._id_1D58.targetname );
    var_1 = var_0;
    var_2 = var_0._id_1D5B;

    foreach ( var_4 in level.players )
    {
        if ( common_scripts\utility::_id_562E( var_4._id_581C ) )
        {
            _id_0502::_id_7921( var_4 );

            if ( !isdefined( var_2 ) || var_4._id_1D5B < var_2 )
            {
                var_1 = var_4;
                var_2 = var_4._id_1D5B;
            }
        }
    }

    level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_1 );
}

_id_1D4F( var_0 )
{
    var_0 _id_0502::_id_7997();
    _id_6983( self.targetname );
    var_0 _id_0502::_id_79C6();
    _id_6982( self.targetname );
    var_0 delete();
}

_id_1D55( var_0 )
{
    var_0 _id_0502::_id_7997();
    _id_6983( self.targetname );
    var_0 _id_0502::_id_79C6();
    thread _id_1D51( var_0 );
    thread _id_1D50( var_0 );
    var_0 waittill( "objectFinished" );
    var_0 delete();
}

_id_1D51( var_0 )
{
    var_0 endon( "objectFinished" );

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == var_0._id_8260 || var_1 == "100_percent" )
        {
            var_0 _id_0502::_id_7997();
            break;
        }
    }

    var_0 notify( "objectFinished" );
}

_id_1D50( var_0 )
{
    var_0 endon( "objectFinished" );
    _id_6982( self.targetname );
    var_0 notify( "objectFinished" );
}

_id_1D59( var_0 )
{
    var_1 = var_0._id_003B == "script_brushmodel";

    if ( var_1 )
        var_0 _meth_805F();

    thread _id_1D51( var_0 );
    thread _id_1D50( var_0 );
    var_0 waittill( "objectFinished" );
    var_0 delete();
}

_id_1D53( var_0 )
{
    self._id_931A = var_0;

    switch ( self._id_931A )
    {
        case "not_building":
            _id_8614( 11 );

            foreach ( var_2 in self._id_21F7 )
            {
                if ( common_scripts\utility::_id_562E( var_2._id_9D65._id_3C65 ) )
                    var_2 _id_860D( 11 );
            }

            break;
        case "building":
            _id_8617( "build", 12 );

            foreach ( var_2 in self._id_21F7 )
            {
                if ( common_scripts\utility::_id_562E( var_2._id_9D65._id_3C65 ) )
                    var_2 _id_860D( 12 );
            }

            break;
        default:
            break;
    }
}

_id_1D52( var_0 )
{
    var_0 _meth_805C();
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["attackers"] );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_1D4E( var_0 )
{
    var_0 _meth_805C();
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["defenders"] );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_3859( var_0 )
{
    self._id_664C = 0;
    self._id_3DEB = 0;
    self._id_17D9 = 0;
    self._id_17DD = 1;
    self._id_17DE = undefined;
    self._id_17DB = 0;
    self._id_17DA = undefined;
    self._id_6921 = 1;
    self._id_6920 = 0;
    self._id_6911 = 0;
    self._id_6906 = 0;
    self._id_1197 = 0;
    self._id_2C7E = 0;
    self._id_9263 = 1;
    self._id_931A = "";
    self._id_932E = 0;
    self._id_4B70 = 0;
    self._id_4C32 = [];
    self._id_21DB = [];
    self.currentcheckpoint = 0;
    _id_6934( var_0 );
    self._id_6940 = ::_id_3863;
    var_1 = [ 1.0, 2.0, 3.0, 4.0, 5.0, 10.0, 20.0 ];
    _id_6963( "speed", _id_0501::_id_4647( "escort_forwardSpeed" ), var_1 );
    _id_6963( "speedReverse", _id_0501::_id_4647( "escort_rollbackSpeed" ), var_1 );
    _id_6963( "accel", 3.0, var_1 );
    _id_6963( "decel", 3.0, var_1 );
    _id_6963( "accelPreObjective", 5.0, var_1 );
    _id_6963( "decelPreObjective", 20.0, var_1 );
    _id_6963( "repairTime", 15 );
    _id_6965( "escort_contestable", _id_0501::_id_4648( "escort_contestable" ), [ 1, 0 ] );
    _id_6965( "escort_turretActive", _id_0501::_id_4648( "escort_turretActive" ), [ 1, 0 ] );
    thread _id_3847();
}

_id_3863()
{
    var_0 = _id_0502::_id_207C( "escort_trigger" );
    return var_0[0];
}

_id_3855( var_0 )
{
    self._id_664C = 0;
    self._id_3DEB = 1;
    self._id_17D9 = 0;
    self._id_17DD = 1;
    self._id_17DE = undefined;
    self._id_17DB = 0;
    self._id_17DA = undefined;
    self._id_6921 = 1;
    self._id_6920 = 0;
    self._id_6911 = 0;
    self._id_6906 = 0;
    self._id_1196 = 0;
    self._id_1197 = 0;
    self._id_2C7D = 0;
    self._id_2C7E = 0;
    self._id_9263 = 1;
    self._id_931A = "";
    self._id_932E = 0;
    self._id_4B70 = 0;
    self._id_4C32 = [];
    self._id_21DB = [];
    self.currentcheckpoint = 0;
    _id_6934( var_0 );
    self._id_6940 = ::_id_3856;
    var_1 = [ 1.0, 2.0, 3.0, 4.0, 5.0, 10.0, 20.0 ];
    _id_6963( "speed", _id_0501::_id_4647( "escort_forwardSpeed" ), var_1 );
    _id_6963( "speedReverse", _id_0501::_id_4647( "escort_rollbackSpeed" ), var_1 );
    _id_6963( "accel", 3.0, var_1 );
    _id_6963( "decel", 3.0, var_1 );
    _id_6963( "accelPreObjective", 5.0, var_1 );
    _id_6963( "decelPreObjective", 20.0, var_1 );
    _id_6963( "repairTime", 15 );
    _id_6965( "escort_contestable", _id_0501::_id_4648( "escort_contestable" ), [ 1, 0 ] );
    _id_6965( "escort_turretActive", _id_0501::_id_4648( "escort_turretActive" ), [ 1, 0 ] );

    while ( !isdefined( level._id_3836 ) )
        waitframe();

    self._id_A2C8 = level._id_3836;
    self._id_A2C8.target = self.target;
    self._id_A2C8._id_693E = undefined;
    _id_385A( self._id_A2C8 );
    _id_6983( self._id_695A );
    self._id_A2C8._id_01C7 = "forward";
    self._id_A2C8._id_01C1 = "forward";
    self._id_A2C8 _meth_827C( self._id_A2C8._id_92ED );
    thread _id_3847();
    waitframe();
    thread _id_3872( self._id_A2C8._id_3850 );
}

_id_3856()
{
    var_0 = _id_0502::_id_207C( "objective_zone" );
    return var_0[0];
}

_id_3848()
{
    self endon( "teleportToObjectiveStart" );
    _id_6983( self._id_695A );
}

tanknotify( var_0 )
{
    level._id_79C2._id_97C0[var_0] = 1;
    self notify( var_0 );
}

_id_383B()
{
    self endon( "teleportToObjectiveStart" );
    var_0 = 1;

    if ( isdefined( level._id_79C2._id_97C0 ) && common_scripts\utility::_id_562E( level._id_79C2._id_97C0[self._id_5CB6] ) )
        var_0 = 0;

    if ( var_0 )
        level waittill( self._id_5CB6 );
}

_id_383D( var_0 )
{
    _id_6935( self._id_695A );

    if ( !common_scripts\utility::_id_562E( var_0 ) )
    {
        var_1 = undefined;
        var_2 = undefined;

        foreach ( var_4 in self._id_383C._id_9AC3[game["attackers"]] )
        {
            if ( !isdefined( var_4.player ) )
                continue;

            _id_0502::_id_7924( var_4.player );

            if ( !isdefined( var_2 ) || var_4.starttime < var_2 )
            {
                var_1 = var_4.player;
                var_2 = var_4.starttime;
            }
        }

        level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_1 );
    }
}

_id_3844( var_0 )
{
    if ( !isdefined( self._id_383C ) )
        return 0;

    if ( var_0 == game["attackers"] && !maps\mp\_utility::gameflag( "finished_intro_vignette_" + game["attackers"] ) )
        return 0;

    return self._id_383C._id_689F[var_0];
}

_id_3843( var_0 )
{
    if ( !isdefined( self._id_73B6 ) )
    {
        self._id_73B6["attackers"] = spawnstruct();
        self._id_73B6["attackers"].time = -1;
        self._id_73B6["defenders"] = spawnstruct();
        self._id_73B6["defenders"].time = -1;
    }

    var_1 = self._id_73B6[var_0];

    if ( var_1.time == gettime() )
        return var_1._id_7DF9;

    self._id_73B6[var_0].time = gettime();
    var_2 = game[var_0];
    var_3 = anglestoforward( self._id_A2C8.angles );

    if ( var_0 == "defenders" )
        var_3 = var_3 * -1;

    foreach ( var_5 in self._id_4C32 )
    {
        if ( !var_5._id_2599 )
            continue;

        if ( !isdefined( var_5._id_9D65 ) )
            continue;

        var_6 = var_5._id_9D65.origin - self._id_A2C8.origin;

        if ( vectordot( var_3, var_6 ) < 0 )
            continue;

        foreach ( var_8 in self._id_383C._id_9AC3[var_2] )
        {
            if ( !isdefined( var_8.player ) )
                continue;

            if ( var_8.player istouching( var_5._id_9D65 ) )
            {
                self._id_73B6[var_0]._id_7DF9 = 1;
                return 1;
            }
        }
    }

    self._id_73B6[var_0]._id_7DF9 = 0;
    return 0;
}

_id_3841()
{
    if ( self._id_17DD || isdefined( self._id_17DE ) )
        return 1;

    if ( _id_3842() )
        return 1;

    return 0;
}

_id_3842()
{
    if ( isdefined( self._id_17DE ) && common_scripts\utility::_id_562E( self._id_17DE._id_17DF ) )
        return 1;

    if ( _id_3843( "defenders" ) )
        return 1;

    return 0;
}

_id_383F()
{
    if ( self._id_17DB || isdefined( self._id_17DA ) )
        return 1;

    if ( _id_3840() )
        return 1;

    return 0;
}

_id_3840( var_0 )
{
    if ( isdefined( self._id_17DA ) && common_scripts\utility::_id_562E( self._id_17DA._id_17DF ) )
        return 1;

    if ( !common_scripts\utility::_id_562E( var_0 ) && _id_3843( "attackers" ) )
        return 1;

    return 0;
}

_id_3847()
{
    waittillframeend;
    self._id_A2C8._id_92ED notify( "trigger", self._id_A2C8 );
    thread _id_3846();
    var_0 = 1.0;
    var_1 = 4;
    var_2 = 1;
    var_3 = undefined;
    var_4 = gettime();
    var_5 = [];

    while ( var_2 )
    {
        waitframe();
        var_6 = _id_3844( game["attackers"] );
        var_7 = _id_3844( game["defenders"] );

        if ( var_6 )
            self._id_1197 = gettime();

        if ( var_7 )
            self._id_2C7E = gettime();

        var_8 = self._id_6920 && common_scripts\utility::_id_3C77( _id_6973( self._id_695A ) );

        if ( _id_5761( self._id_695A ) )
        {
            _id_3845( "stop" );
            return;
        }

        if ( level.gameended )
        {
            _id_3845( "stop" );
            return;
        }

        if ( self._id_6921 )
        {
            _id_3845( "stop" );
            _id_3848();
            self._id_6921 = 0;
            continue;
        }

        if ( isdefined( self._id_5CB6 ) )
        {
            _id_3845( "stop" );
            _id_383B();
            self._id_5CB6 = undefined;
            continue;
        }

        if ( self._id_664C )
        {
            _id_3845( "needs_repair" );
            continue;
        }

        if ( self._id_3DEB )
        {
            _id_3845( "forward" );

            if ( var_8 && var_6 )
                _id_6981( self._id_695A, "forward", 1, 0 );

            continue;
        }

        if ( self._id_6906 )
        {
            var_2 = 0;
            _id_3845( "stop" );
            _id_383D( 1 );
            continue;
        }

        if ( isdefined( level.hostmigrationtimer ) )
        {
            _id_3845( "stop" );

            if ( var_8 && var_6 )
                _id_6981( self._id_695A, undefined, 1, 0 );

            continue;
        }

        if ( !var_8 )
            continue;

        var_9 = undefined;
        var_10 = undefined;
        var_11 = 0;
        var_12 = _id_45D0( "speedReverse" ) > 0 || !maps\mp\_utility::gameflag( "finished_intro_vignette_" + game["attackers"] );

        if ( !var_6 && !var_7 )
        {
            if ( _id_3841() && var_12 )
                var_9 = "blocked_reverse";
            else if ( gettime() - self._id_1197 > var_0 * 1000 && var_12 )
                var_9 = "reverse";
            else
                var_9 = "stop";
        }
        else if ( var_6 && var_7 && _id_45D0( "escort_contestable" ) )
        {
            var_9 = "stop";
            var_10 = "contest";
            var_11 = 1;
        }
        else if ( var_7 && !var_6 )
        {
            if ( _id_3841() && var_12 )
                var_9 = "blocked_reverse";
            else if ( gettime() - self._id_1197 > var_0 * 1000 && var_12 )
                var_9 = "reverse";
            else
                var_9 = "stop";
        }
        else
        {
            if ( self._id_6911 )
            {
                var_2 = 0;
                var_9 = "stop";
                _id_383D();
                self._id_383C _id_8619( self._id_A2C8._id_693E );
            }
            else if ( _id_383F() )
            {
                var_9 = "blocked_forward";

                if ( _id_3840( 1 ) )
                    var_10 = "blocked_forward_scripted";
            }
            else if ( self._id_A2C8._id_01C7 == "reverse" && self._id_A2C8 _meth_8283() > 0 )
                var_9 = "stop";
            else
            {
                var_9 = "forward";

                if ( isdefined( var_3 ) && var_3 == "blocked_forward_scripted" )
                    var_10 = "unblocked_scripted";
            }

            var_11 = 1;
        }

        if ( !isdefined( var_10 ) )
            var_10 = var_9;

        _id_3845( var_9 );
        _id_6981( self._id_695A, var_10, var_11, 1, self._id_383C._id_2947 );

        if ( var_9 == "forward" )
        {
            var_13 = [];

            foreach ( var_15 in self._id_383C._id_9AC3[game["attackers"]] )
            {
                var_16 = var_15.player;
                var_17 = var_15.starttime;

                if ( isdefined( var_5 ) && var_5.size > 0 && common_scripts\utility::_id_0F79( var_5, var_16 ) )
                {
                    if ( !isdefined( var_16.escorting_tank_time ) )
                        var_16.escorting_tank_time = 0;

                    var_16.escorting_tank_time = var_16.escorting_tank_time + ( gettime() - var_4 );

                    if ( var_16.escorting_tank_time >= var_1 * 1000 )
                    {
                        if ( var_16 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
                            _id_0502::raidawardtankescortevent( var_16 );

                        var_16.escorting_tank_time = 0;
                    }
                }

                var_13[var_13.size] = var_16;
            }

            var_5 = var_13;
        }
        else
            var_5 = [];

        var_4 = gettime();
        var_3 = var_10;
    }
}

_id_3846()
{
    _id_6983( self._id_695A );

    if ( isdefined( self._id_A2C8 ) && common_scripts\utility::_id_562E( self._id_A2C8.dontteleport ) )
        return;

    if ( !self._id_6920 )
    {
        self notify( "teleportToObjectiveStart" );
        level notify( "escortVehicleTeleportToObjectiveStart" );
        self._id_A2C8._id_6975 notify( "trigger", self._id_A2C8 );
        waitframe();
        waitframe();
        self._id_A2C8 _meth_827A( self._id_A2C8._id_6975 );
    }
}

_id_3845( var_0 )
{
    if ( self._id_931A == var_0 )
        return;

    var_1 = self._id_931A;

    switch ( var_1 )
    {
        case "needs_repair":
            if ( isdefined( self._id_7D0B ) )
                self._id_7D0B delete();

            break;
        default:
            break;
    }

    self._id_931A = var_0;
    self._id_932E = gettime();

    switch ( var_0 )
    {
        case "needs_repair":
            self._id_7D0B = _func_14B( common_scripts\utility::_id_44F5( "needs_repair" ), self._id_A2C8.origin + ( 0, 0, 120 ) );
            _func_14C( self._id_7D0B );
            _id_3870( self._id_A2C8 );
            break;
        case "blocked_reverse":
        case "stop":
        case "blocked_forward":
            _id_3870( self._id_A2C8 );
            break;
        case "reverse":
            _id_386A( self._id_A2C8 );
            break;
        case "forward":
            if ( self._id_9263 )
            {
                self._id_A2C8._id_01C7 = "forward";
                self._id_A2C8._id_01C1 = "forward";
                self._id_A2C8 _meth_827C();
                self._id_9263 = 0;
            }

            _id_3857( self._id_A2C8 );
            break;
        default:
            break;
    }
}

_id_386F( var_0 )
{
    var_1 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_1._id_01C8 = var_0._id_01C8;
    var_1 _meth_80B3();
    var_1 _meth_82C3( 0 );
    var_1.target = var_0.target;
    var_1._id_A045 = _id_0504::_id_A3FE;
    var_1._id_A3EF = 1;
    var_1 _meth_867B( 1 );
    var_1 thread _id_0502::_id_2FC4();
    var_1._id_4881 = 1;
    var_1._id_37D8 = var_1 getentitynumber();
    var_1._id_0112 = self;
    var_1.team = var_0._id_82B2;
    _id_0502::_id_09FF( var_1 );
    _id_0504::_id_794B( var_1 );
    self._id_A2C8 = var_1;
    self._id_5DC0 = self._id_A2C8;
    _id_385A( var_1 );
    waittillframeend;
    var_1 _meth_827A( var_1._id_92ED );
    thread _id_3871( var_1 );
    _id_6983( self._id_695A );

    if ( isdefined( var_1._id_9EDD ) && var_1 _meth_8221() )
        var_1 thread _id_0504::_id_795E( 0 );
}

_id_3872( var_0 )
{
    var_0 _meth_83EF();

    if ( !var_0 _meth_806F() )
    {
        var_0 _meth_8070();
        var_0 _meth_8055( self._id_A2C8 );
    }

    self._id_A2C8._id_3850 = var_0;
    var_1 = _id_45CE( var_0 );

    if ( isdefined( var_0._id_501D ) )
        var_1 = var_0._id_501D;

    var_0._id_501D = var_1;
    _id_6983( self._id_695A );
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, [], var_1, 0, 1 );
    var_2._id_502A = "raidEscortTrigger";
    _id_6942( var_2 );
    var_2._id_681A = 1;
    var_2 _id_04D1::_id_0C30( "any" );
    var_2 _id_04D1::_id_8A60( "any" );
    self._id_383C = var_2;
    self._id_A2C8._id_383C = var_2;
    thread _id_3849( var_2 );
    level._id_08D4[level._id_08D4.size] = var_2;

    if ( !common_scripts\utility::_id_0F79( level._id_695E, ::_id_384A ) )
        level._id_695E[level._id_695E.size] = ::_id_384A;

    _id_6982( self._id_695A );
    level._id_08D4 = common_scripts\utility::_id_0F93( level._id_08D4, var_2 );

    if ( level._id_08D4.size == 0 )
        level._id_695E = common_scripts\utility::_id_0F93( level._id_695E, ::_id_384A );

    waittillframeend;
    self notify( "end_hud" );
}

_id_384A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    foreach ( var_12 in level._id_08D4 )
    {
        if ( var_1 istouching( var_12._id_9D65 ) || var_10 istouching( var_12._id_9D65 ) )
        {
            var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
            var_1._id_62A1["defendObjective"] = var_12;

            if ( var_10 istouching( var_12._id_9D65 ) )
                var_1 thread maps\mp\gametypes\_missions::_id_80BB( var_4, var_3 );
        }
    }
}

_id_3849( var_0 )
{
    var_1 = self._id_A2C8._id_36DA;
    var_2 = 0;
    var_3 = 0;
    var_4 = self._id_21DB[var_2];
    var_5 = 0;
    var_6 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_6 = self._id_81E1;

    while ( !var_5 )
    {
        if ( common_scripts\utility::_id_562E( self._id_1809 ) )
            break;

        if ( self._id_664C )
        {
            if ( var_0 _id_4B4D() )
                var_0 _id_7CCA();

            var_0 _id_04D1::_id_0C30( "none" );
            var_0 _id_04D1::_id_8A60( "none" );
            self waittill( "repaired" );
            continue;
        }

        if ( !var_0 _id_4B4D() )
            _id_27E6( var_0, self._id_A2C8 );

        var_0 _id_04D1::_id_0C30( "friendly" );
        var_0 _id_04D1::_id_8A60( "any" );
        var_0 _id_3FCD( self._id_A2C8 );
        var_7 = 0;

        if ( var_0._id_21DE.size )
            var_8 = var_0._id_21DE[0];
        else
        {
            var_4 = var_1;
            var_8 = 1.0;
        }

        var_9 = 0;
        var_10 = undefined;
        self._id_5024 = "";

        while ( !self._id_664C )
        {
            if ( common_scripts\utility::_id_562E( self._id_1809 ) )
                break;

            var_11 = self._id_A2C8._id_291C;

            if ( var_11 == var_4 )
            {
                var_3 = var_4._id_6EDA;
                var_7 = var_0._id_21DE[var_2];
                var_2++;

                if ( var_2 < var_0._id_21DE.size )
                {
                    var_4 = self._id_21DB[var_2];
                    var_8 = var_0._id_21DE[var_2];
                }
                else
                {
                    var_4 = var_1;
                    var_8 = 1.0;
                }

                var_10 = self._id_A2C8._id_291C;
                var_9 = 1;
            }

            var_12 = var_11._id_6EDA - var_3;

            if ( var_11._id_6968 )
            {
                var_13 = _id_3851( var_11 );
                var_12 = var_12 + _func_0E1( self._id_A2C8.origin, var_13 );
            }

            var_14 = var_4._id_6EDA - var_3;
            var_5 = common_scripts\utility::_id_3C77( _id_6937( self._id_695A ) );
            var_15 = common_scripts\utility::_id_98E7( var_5, 1.0, 0.99 );
            var_16 = self._id_6EDA;
            var_17 = ( var_12 + var_3 ) / var_16;
            var_0._id_2947 = clamp( var_17, 0, var_15 );
            var_18 = _id_3844( game["attackers"] );
            var_19 = _id_3844( game["defenders"] );

            if ( var_18 && var_19 && _id_45D0( "escort_contestable" ) )
                var_20 = "contested";
            else if ( self._id_931A == "blocked_forward" && _id_3840() )
                var_20 = "blocked";
            else if ( self._id_931A == "blocked_reverse" && _id_3842() )
                var_20 = "blocked";
            else if ( var_18 && ( !var_19 || !_id_45D0( "escort_contestable" ) ) )
                var_20 = "forward";
            else if ( var_19 )
                var_20 = "enemy";
            else
                var_20 = "normal";

            _id_9542( self, var_17, 250 );

            if ( var_20 != self._id_5024 || var_9 )
            {
                switch ( var_20 )
                {
                    case "normal":
                    default:
                        var_21 = _id_0502::_id_4518( "escort_halt", var_6 );
                        var_0 _id_860A( var_21, var_6 );
                        var_0 _id_3FCD( self._id_A2C8 );
                        var_0 _id_8617( "escort", var_21, var_7, var_8, var_10 );
                        break;
                    case "forward":
                        var_21 = _id_0502::_id_4518( "escorting_halt", var_6 );
                        var_0 _id_860A( var_21, var_6 );
                        var_0 _id_3FCD( self._id_A2C8 );
                        var_0 _id_8617( "escort", var_21, var_7, var_8, var_10 );
                        break;
                    case "contested":
                        var_21 = _id_0502::_id_4518( "contested_contested", var_6 );
                        var_0 _id_860A( var_21, var_6 );
                        var_0 _id_3FCD( self._id_A2C8 );
                        var_0 _id_8617( "escort", var_21, var_7, var_8, var_10 );
                        break;
                    case "enemy":
                        var_21 = _id_0502::_id_4518( "escort_defenders_touch", var_6 );
                        var_0 _id_860A( var_21, var_6 );
                        var_0 _id_3FCD( self._id_A2C8 );
                        var_0 _id_8617( "escort", var_21, var_7, var_8, var_10 );
                        break;
                    case "blocked":
                        var_21 = _id_0502::_id_4518( "escort_blocked", var_6 );
                        var_0 _id_860A( var_21, var_6 );
                        var_0 _id_3FCD( self._id_A2C8 );
                        var_0 _id_8617( "escort", var_21, var_7, var_8, var_10 );
                        break;
                }

                self._id_5024 = var_20;
            }

            var_9 = 0;
            var_10 = undefined;

            if ( var_5 )
                break;

            maps\mp\gametypes\_hostmigration::_id_A782();
            waitframe();
            waittillframeend;
        }
    }

    var_0 _id_04D1::_id_2D58();
}

_id_9542( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0._id_5C02 ) )
        var_0._id_5C02 = gettime();

    if ( !isdefined( var_0._id_6F3C ) )
        var_0._id_6F3C = 0.0;

    if ( gettime() < var_0._id_5C02 + var_2 )
        return;

    _id_0502::_id_2D53( "dropped_weapon", var_0._id_A2C8.origin, 220 );
    _id_0502::_id_2D53( "care_package", var_0._id_A2C8.origin, 210 );

    if ( var_1 == var_0._id_6F3C )
        return;

    var_0._id_6F3C = var_1;
    var_3 = [ "bouncingbetty", "bouncingbetty_mp", "bouncingbetty_sp" ];
    _id_0502::_id_9541( var_0._id_A2C8, var_3 );
    var_0._id_5C02 = gettime();
}

_id_27E6( var_0, var_1 )
{
    var_2 = [];

    foreach ( var_4 in self._id_21DB )
        var_2[var_2.size] = var_4._id_6EDA / self._id_6EDA;

    var_6 = var_0._id_9D65.origin + var_0._id_6A1D;
    var_7 = var_6 - var_1.origin;
    var_0 _id_0990( var_1, undefined, var_7, 30000, 5, 0, 0, 0.0, var_2[0], 0, var_2, self._id_A2C8, self._id_A2C8._id_92ED, self._id_A2C8._id_291C );
    var_0._id_21DE = var_2;
    waittillframeend;

    foreach ( var_10, var_9 in self._id_4C32 )
        thread _id_A111( var_9, var_10 + var_2.size, var_0._id_50A9 );

    thread _id_237F( var_0 );
}

_id_A111( var_0, var_1, var_2 )
{
    var_2 endon( "image_timer_removed" );
    var_2 endon( "death" );
    var_3 = ( var_0._id_17E3._id_6EDA + var_0._id_17E6._id_6EDA ) / 2.0;
    var_4 = var_3 / self._id_6EDA;

    if ( var_1 == 0 )
        var_2._id_0030 = var_4;
    else if ( var_1 == 1 )
        var_2._id_0031 = var_4;
    else if ( var_1 == 2 )
        var_2._id_0032 = var_4;
    else if ( var_1 == 3 )
        var_2._id_0033 = var_4;
    else if ( var_1 == 4 )
        var_2._id_0034 = var_4;

    var_5 = !var_0._id_2599;

    for (;;)
    {
        if ( var_5 != var_0._id_2599 )
        {
            var_6 = common_scripts\utility::_id_98E7( var_0._id_2599, 1, 2 );

            if ( var_1 == 0 )
                var_2._id_0035 = var_6;
            else if ( var_1 == 1 )
                var_2._id_0036 = var_6;
            else if ( var_1 == 2 )
                var_2._id_0037 = var_6;
            else if ( var_1 == 3 )
                var_2._id_0038 = var_6;
            else if ( var_1 == 4 )
                var_2._id_0039 = var_6;

            var_2._id_0061 = gettime();
            var_5 = var_0._id_2599;
        }

        waitframe();
    }
}

_id_237F( var_0 )
{
    _id_6982( self._id_695A );

    if ( isdefined( self._id_651B ) )
    {
        var_0 _id_860F();
        _id_6982( self._id_6E78 );
    }

    var_0 _id_7CCA();
}

_id_3869( var_0 )
{
    level._id_79BE[level._id_79BE.size] = var_0;
    var_0 _meth_83EF();
    var_0 _meth_8070();
    var_1 = 0;

    if ( !isdefined( self._id_7D0E ) )
    {
        var_1 = 1;
        self._id_7D0E = [];
    }

    _id_6983( self._id_695A );
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, [], undefined, 0, 1 );
    _id_6942( var_2 );
    var_2._id_A23E = 7;

    if ( var_1 )
    {
        var_2 _id_860B( "waypoint_repair_neutral_map", "waypoint_repair_enemy_map" );
        self._id_6211 = var_2;
    }

    var_2._id_A248 = "war_wrench_assemble_mp";
    var_2._id_681A = 1;
    var_2._id_113F = 0;
    var_2._id_7894 = 1;
    self._id_7D0E[self._id_7D0E.size] = var_2;
    var_0 _meth_8055( self._id_A2C8 );

    if ( var_1 )
        thread _id_3868();

    thread _id_384E( var_2 );
    _id_6982( self._id_695A );
    self._id_7D0F _id_7CCA();
    var_2 _id_04D1::_id_2D58();
}

_id_3868()
{
    waittillframeend;
    var_0 = _id_04D1::_id_A226( self._id_7D0E );
    var_0._id_5F95 = 1;
    var_0 _id_04D1::_id_8A5A( _id_45D0( "repairTime" ) );
    var_0 _id_04D1::_id_8A59( &"RAIDS_REPAIR_USE_BAR" );
    var_0._id_6BBF = ::_id_3865;
    var_0._id_6ABC = ::_id_6B06;
    var_0._id_6AFA = ::_id_6B07;
    var_0._id_502A = "raidRepair";
    var_0._id_A23E = 7;
    var_0._id_79AD = self;
    var_0._id_681A = 1;
    self._id_7D0F = var_0;
    self._id_7D0E[0] endon( "deleted" );

    for (;;)
    {
        if ( self._id_664C )
        {
            self waittill( "repaired" );
            continue;
        }

        self waittill( "break_down" );
        var_0._id_28D5 = 0;
    }
}

_id_6B06( var_0 )
{
    _id_79B2( self._id_79AD._id_695A );
    self._id_79AD._id_6211 _id_860B( "waypoint_repair_ally_map", "waypoint_repair_enemy_map" );
    _id_8CFD( var_0 );
}

_id_6B07( var_0, var_1, var_2 )
{
    _id_79B3( self._id_79AD._id_695A );
    self._id_79AD._id_6211 _id_860B( "waypoint_repair_neutral_map", "waypoint_repair_enemy_map" );

    if ( self._id_54F6.size == 0 && self._id_28D5 / self._id_A23F < 1.0 )
    {
        _id_8614( 6 );
        _id_A088( var_1 );
    }
}

_id_384C()
{
    var_0 = _id_6939( 10 );
    var_0.label = &"RAIDS_REPAIR_BAR";
    var_1 = _id_6938( 10 );
    var_2 = _id_45D0( "repairTime" );
    self._id_7D0F _id_0990( self._id_7D0E[0]._id_9D65, undefined, undefined, var_2 * 1000, 71, 0, 1 );
    _id_384D( var_1, var_0 );
    self._id_7D0F _id_7CCA();
    var_1 maps\mp\gametypes\_hud_util::destroyelem();
    var_0 maps\mp\gametypes\_hud_util::destroyelem();
}

_id_384D( var_0, var_1 )
{
    self endon( "end_hud" );
    self endon( "repaired" );
    var_2 = _id_04D1::_id_45D4( self._id_7D0F );

    for (;;)
    {
        var_3 = _id_04D1::_id_45D4( self._id_7D0F );

        if ( var_3 == 0 )
            self._id_7D0F _id_8614( 6 );
        else if ( var_3 != var_2 )
            self._id_7D0F _id_8617( "build", 12 );

        var_4 = clamp( self._id_7D0F._id_28D5 / self._id_7D0F._id_A23F, 0, 1 );
        _id_A177( var_1, var_4 );
        _id_A0E4( var_0, var_4 );
        waitframe();
    }
}

_id_384E( var_0 )
{
    var_0 endon( "deleted" );
    var_1 = var_0._id_9D65;

    for (;;)
    {
        if ( self._id_664C )
        {
            var_0 _id_04D1::_id_0C30( "friendly" );
            var_0 _id_04D1::_id_8A60( "any" );
            var_0 _id_04D1::_id_8A57( &"RAIDS_REPAIR_USE" );
            var_0._id_9D65 _meth_80CD( "HINT_NOICON" );
            var_0 _id_3FCD( self._id_A2C8 );
            var_1 makeusable();
            self waittill( "repaired" );
            continue;
        }

        var_0 _id_04D1::_id_0C30( "none" );
        var_0 _id_04D1::_id_8A60( "none" );
        var_0 _id_04D1::_id_8A57( "" );
        var_1 _meth_80B3();
        self waittill( "break_down" );
    }
}

_id_3865( var_0 )
{
    self._id_79AD _id_3867();
}

_id_3867()
{
    self._id_664C = 0;
    self notify( "repaired" );
}

_id_3852()
{
    self._id_3DEB = 0;
    self._id_664C = 1;
    self notify( "break_down" );
}

_id_385B( var_0 )
{
    var_1 = self._id_A2C8;
    var_0 _meth_8055( var_1 );
    var_0 thread _id_0502::_id_2D1D();
}

_id_385A( var_0 )
{
    var_1 = 0;
    var_2 = 0;
    var_0._id_92ED = _func_1DB( var_0.target, "targetname" );
    var_0._id_6975 = var_0._id_92ED;
    var_0._id_291C = var_0._id_92ED;
    var_3 = var_0._id_92ED;

    for ( var_4 = undefined; isdefined( var_3 ); var_3 = _func_1DB( var_3.target, "targetname" ) )
    {
        var_3._id_0112 = self;
        thread _id_385E( var_0, var_3, ::_id_385F );

        if ( !isdefined( var_3.target ) )
            break;

        var_4 = var_3;
    }

    self._id_6920 = var_0._id_6975 == var_0._id_92ED;
    var_5 = 0;
    var_3 = var_0._id_92ED;

    for ( var_4 = undefined; isdefined( var_3 ); var_4._id_66C9 = var_3 )
    {
        if ( !var_5 )
            var_5 = var_3 == var_0._id_6975;

        var_3._id_0A3E = var_5;

        if ( _id_575D( var_3 ) )
            var_3._id_6C42 = _id_3858( var_3 );

        if ( isdefined( var_4 ) )
        {
            var_3._id_0139 = var_4;
            var_4._id_6EDB = _func_0E1( _id_3851( var_4 ), _id_3851( var_3 ) );
            var_1 = var_1 + var_4._id_6EDB;

            if ( var_4._id_6968 )
                var_2 = var_2 + var_4._id_6EDB;

            var_3._id_6968 = var_4._id_6968;
        }
        else
            var_3._id_6968 = var_5;

        var_3._id_17E5 = 0;
        thread _id_3862( var_0, var_3 );
        thread _id_385E( var_0, var_3, ::_id_3860 );
        var_3._id_6EDC = var_1;
        var_3._id_6EDA = var_2;
        var_6 = _id_0502::_id_4713( var_3 );
        var_3.vehiclenodenum = var_6;

        if ( isdefined( var_4 ) )
            var_7 = _id_0502::_id_4713( var_4 );

        if ( var_3._id_17E5 && var_3._id_6EDA > 0 )
            self._id_21DB[self._id_21DB.size] = var_3;

        var_4 = var_3;

        if ( !isdefined( var_3.target ) )
            break;

        var_3 = _func_1DB( var_3.target, "targetname" );
    }

    var_0._id_36DA = var_4;
    var_0._id_21DB = self._id_21DB;

    if ( !isdefined( var_0._id_693E ) )
        var_0._id_693E = var_0._id_36DA;

    self._id_6EDC = var_1;
    self._id_6EDA = var_2;
    thread _id_3861( var_0, var_0._id_92ED );
    thread _id_385D( var_0, var_0._id_36DA );
    thread _id_3864( var_0, var_0._id_693E );
}

_id_3851( var_0 )
{
    if ( isdefined( var_0._id_6C42 ) )
        return var_0._id_6C42;

    return var_0.origin;
}

_id_3858( var_0 )
{
    var_1 = _func_1DB( var_0.targetname, "target" );
    var_2 = _func_1DB( var_0.target, "targetname" );
    [var_4, var_5] = _id_0502::_id_7771( var_0.origin, _id_3851( var_1 ), _id_3851( var_2 ) );
    return var_4;
}

_id_385E( var_0, var_1, var_2 )
{
    var_3 = [];

    if ( isdefined( var_1._id_0165 ) )
        var_3 = strtok( var_1._id_0165, " " );

    foreach ( var_5 in var_3 )
        self thread [[ var_2 ]]( var_0, var_1, var_5 );
}

_id_3862( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != var_0 )
            continue;

        var_3 = var_0._id_291C;

        if ( isdefined( var_1._id_0139 ) && var_0._id_01C1 == "reverse" )
            var_0._id_291C = var_1._id_0139;
        else
            var_0._id_291C = var_1;

        thread escortvehiclenodeupdateprogressbar( var_0, var_1, var_3 );
    }
}

escortvehiclenodeupdateprogressbar( var_0, var_1, var_2 )
{
    self notify( "escortVehicleNodeUpdateCurrentNode" );
    self endon( "escortVehicleNodeUpdateCurrentNode" );
    waitframe();
    var_3 = isdefined( common_scripts\utility::_id_0F7E( var_0._id_21DB, var_0._id_291C ) ) && var_0._id_01C1 != "reverse";
    var_4 = isdefined( self._id_17DE ) && isdefined( common_scripts\utility::_id_0F7E( var_0._id_21DB, self._id_17DE ) );
    var_5 = var_2 != var_0._id_291C;
    var_6 = var_1 == var_0._id_693E;
    var_7 = common_scripts\utility::_id_3C77( _id_6937( self._id_695A ) );

    if ( isdefined( var_0._id_383C ) && var_5 && !var_3 && !var_4 && ( !var_6 || var_7 ) )
        var_0._id_383C _id_8619( var_0._id_291C );
}

_id_385F( var_0, var_1, var_2 )
{
    switch ( var_2 )
    {
        case "objective_start_wait":
            var_0._id_6975 = var_1;
            self._id_6921 = var_0._id_92ED == var_1;
            break;
        case "objective_end":
            var_0._id_693E = var_1;
            break;
        case "force_drive_start_once":
        case "force_drive_start":
            var_1._id_3DEB = 1;
            break;
        case "force_drive_end":
            var_1._id_3DEB = 0;
            break;
        case "blocker_reverse":
            if ( !isdefined( var_1._id_0164 ) || var_1._id_0164 == "" )
                var_1._id_17E5 = 1;

            break;
        default:
            break;
    }
}

_id_385C( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_1 waittill( "disabled" );

    if ( var_2 == "blocker_forward" )
    {
        if ( isdefined( self._id_17DA ) && self._id_17DA == var_1 )
            self._id_17DA = undefined;
    }
    else if ( var_2 == "blocker_reverse" )
    {
        if ( isdefined( self._id_17DE ) && self._id_17DE == var_1 )
            self._id_17DE = undefined;
    }
}

_id_3866( var_0, var_1 )
{
    var_0._id_21DD = 1;
    self.currentcheckpoint++;

    foreach ( var_3 in self._id_383C._id_9AC3[game["attackers"]] )
    {
        var_4 = var_3.player;

        if ( var_4 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
            _id_0502::raidawardtankescortcheckpointevent( var_4 );
    }

    _id_04F3::raidmusiconteam( "attackers", "vehicle_checkpoint_pos", "vehicle_checkpoint_neg" );
    level notify( "escortVehicleReachedCheckpoint", self, var_1 );
}

escortvehiclereachedfinalcheckpoint()
{
    if ( !game["switchedsides"] )
        return;

    if ( !isdefined( level._id_696E ) )
        return;

    if ( level._id_696E.size < 1 )
        return;

    var_0 = level._id_696E[level._id_696E.size - 1];

    if ( level._id_696E.size > 1 && var_0 == "end" )
        var_0 = level._id_696E[level._id_696E.size - 2];

    if ( !common_scripts\utility::_id_3C77( _id_6973( var_0 ) ) )
        return;

    _func_246( 1 );
}

_id_3860( var_0, var_1, var_2 )
{
    switch ( var_2 )
    {
        case "repair":
        case "repair_once":
        case "objective_start_wait":
            var_1._id_6968 = var_1._id_0A3E;
            break;
        case "force_drive_start":
        case "objective_end":
            var_1._id_6968 = 0;
            break;
        case "force_drive_end":
            var_1._id_6968 = var_1._id_0A3E;
            break;
        case "blocker_reverse":
            if ( !isdefined( var_1._id_0164 ) || var_1._id_0164 == "" )
                var_1._id_17E5 = var_1._id_0A3E;

            break;
        default:
            break;
    }

    escortvehiclenodeprocesswait( var_0, var_1, var_2 );
}

escortvehiclenodeprocesswait( var_0, var_1, var_2 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_3 );

        if ( var_3 != var_0 )
            continue;

        switch ( var_2 )
        {
            case "repair_once":
                _id_3852();
                return;
            case "repair":
                _id_3852();
                break;
            case "force_drive_start":
                self._id_3DEB = 1;
                break;
            case "force_drive_start_once":
                self._id_3DEB = 1;
                return;
            case "force_drive_end":
                self._id_3DEB = 0;
                break;
            case "blocker_forward":
                waittillframeend;

                if ( common_scripts\utility::_id_562E( var_1._id_2F74 ) )
                    break;

                var_4 = var_0 _meth_8283();

                if ( var_4 == 0 )
                {
                    self._id_17DB = 1;
                    self._id_17DA = undefined;
                }
                else if ( var_0._id_01C1 == "forward" )
                {
                    self._id_17DA = var_1;
                    thread _id_385C( var_0, var_1, var_2 );
                }
                else
                    self._id_17DA = undefined;

                break;
            case "blocker_reverse":
                waittillframeend;

                if ( common_scripts\utility::_id_562E( var_1._id_2F74 ) )
                    break;

                var_4 = var_0 _meth_8283();

                if ( var_4 == 0 )
                {
                    self._id_17DD = self._id_931A != "forward";
                    self._id_17DE = undefined;
                }
                else if ( var_0._id_01C1 == "reverse" )
                {
                    self._id_17DE = var_1;
                    thread _id_385C( var_0, var_1, var_2 );
                }
                else
                {
                    if ( !isdefined( self._id_17DE ) || !common_scripts\utility::_id_562E( self._id_17DE._id_17DF ) )
                        self._id_17DD = self._id_931A != "forward";

                    self._id_17DE = undefined;

                    if ( !common_scripts\utility::_id_562E( var_1._id_21DD ) && isdefined( common_scripts\utility::_id_0F7E( self._id_21DB, var_1 ) ) )
                    {
                        _id_3866( var_1, self._id_A2C8 );
                        var_5 = self._id_21DB.size > 0 && self._id_21DB[self._id_21DB.size - 1] == var_1;

                        if ( var_5 )
                            escortvehiclereachedfinalcheckpoint();
                    }
                }

                break;
            case "level_notify":
                level notify( var_1._id_8260 );
                break;
            case "trigger_targets":
                var_6 = getentarray( var_1.target, "targetname" );
                var_7 = common_scripts\utility::_id_46B7( var_1.target, "targetname" );
                var_8 = common_scripts\utility::_id_0F73( var_6, var_7 );

                foreach ( var_10 in var_8 )
                {
                    if ( isdefined( var_1._id_8260 ) )
                    {
                        var_10 notify( "trigger", var_1._id_8260 );
                        continue;
                    }

                    var_10 notify( "trigger" );
                }

                break;
            case "objective_start_wait":
                self._id_6921 = !common_scripts\utility::_id_3C77( _id_6973( self._id_695A ) );
                self._id_6920 = 1;
                return;
            case "level_notify_wait":
                self._id_5CB6 = var_1._id_8260;
                return;
            case "break_objects":
                level thread _id_3853( var_1._id_8260 );
                return;
            case "tank_push":
                level notify( "tank_push" );
                return;
            default:
                break;
        }

        if ( common_scripts\utility::_id_9467( var_2, "vehicleScriptedFunc" ) )
        {
            var_12 = strtok( var_2, "_" );
            var_13 = var_12[1];

            if ( isdefined( level._id_A3FB ) && isdefined( level._id_A3FB[var_13] ) )
                var_0 thread [[ level._id_A3FB[var_13] ]]( var_1._id_8260, var_1.script_exploder );
        }
    }
}

_id_3861( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != var_0 )
            continue;

        _id_3857( var_0 );
        self._id_17DC = 1;
        self._id_9263 = 1;
    }
}

_id_3864( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != var_0 )
            continue;

        self._id_6911 = !self._id_6911;
    }
}

_id_385D( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != var_0 )
            continue;

        break;
    }
}

_id_3857( var_0 )
{
    if ( self._id_6920 )
        var_0 _meth_8280( _id_45D0( "speed" ), _id_45D0( "accel" ), _id_45D0( "decel" ) );
    else
        var_0 _meth_8293( _id_45D0( "accel" ) );

    var_0._id_01C7 = "forward";
    var_0._id_01C1 = "forward";
    self._id_17DD = 0;
}

_id_386A( var_0 )
{
    if ( self._id_6920 )
        var_0 _meth_8280( _id_45D0( "speedReverse" ), _id_45D0( "accel" ), _id_45D0( "decel" ) );
    else
        var_0 _meth_8293( _id_45D0( "accelPreObjective" ) );

    var_0._id_01C7 = "reverse";
    var_0._id_01C1 = "reverse";
    self._id_17DB = 0;
}

_id_3870( var_0 )
{
    if ( !maps\mp\_utility::gameflag( "finished_intro_vignette_" + game["attackers"] ) )
        var_0 _meth_8280( 0, _id_45D0( "accelPreObjective" ), _id_45D0( "decelPreObjective" ) );
    else if ( self._id_6920 )
        var_0 _meth_8280( 0, _id_45D0( "accel" ), _id_45D0( "decel" ) );
    else
        var_0 _meth_8280( 0, _id_45D0( "accelPreObjective" ), _id_45D0( "decelPreObjective" ) );
}

_id_3871( var_0 )
{
    var_1 = common_scripts\utility::_id_46B7( "tank_target", "script_noteworthy" );

    if ( !var_1.size )
        return;

    foreach ( var_3 in var_1 )
        var_3._id_4D3B = isdefined( var_3._id_8260 ) && var_3._id_8260 == "high_priority";

    _id_6983( self._id_695A );

    while ( var_1.size > 0 )
    {
        if ( !common_scripts\utility::_id_562E( var_0._id_9734 ) )
        {
            var_1 = common_scripts\utility::array_randomize( var_1 );
            var_5 = undefined;
            var_6 = 0;

            foreach ( var_3 in var_1 )
            {
                if ( _id_583D( var_3, var_0 ) )
                {
                    var_5 = var_3;

                    if ( var_3._id_4D3B )
                        break;
                }
            }

            if ( isdefined( var_5 ) )
            {
                _id_386C( var_5, var_0 );
                wait 2;
            }
        }

        wait 1;
    }
}

_id_386C( var_0, var_1 )
{
    self endon( "stopRandomTankTargeting" );
    var_1._id_9734 = 1;
    var_1 _meth_825B( var_0.origin );

    for (;;)
    {
        if ( !_id_583D( var_0, var_1 ) )
        {
            var_1 _meth_825D();
            var_1._id_9734 = 0;
            return;
        }

        if ( var_1 _id_0503::_id_57FA( var_0.origin ) )
            break;

        wait 0.1;
    }

    wait 0.5;
    _id_0503::_id_3C22( var_1 );
    _id_386D( var_0, var_1 );
    wait 1;
    var_1 _meth_825D();
    var_1._id_9734 = 0;
}

_id_386D( var_0, var_1 )
{
    var_0._id_2DC4 = 1;
    var_2 = getentarray( var_0.target, "targetname" );
    var_3 = common_scripts\utility::_id_46B7( var_0.target, "targetname" );
    var_4 = common_scripts\utility::_id_0F73( var_2, var_3 );

    foreach ( var_6 in var_4 )
    {
        if ( !isdefined( var_6._id_0165 ) )
            continue;

        thread _id_386E( var_0, var_1, var_6, var_6._id_0165 );
    }
}

_id_386E( var_0, var_1, var_2, var_3 )
{
    switch ( var_2._id_0165 )
    {
        case "fx":
            var_4["concrete"] = "concrete_impact_large_chunks";
            var_4["car_explode"] = "veh_opel_blitz_explo_1_rnr";
            playfx( common_scripts\utility::_id_44F5( var_4[var_2._id_8260] ), var_2.origin, anglestoforward( var_2.angles ) );
            break;
        case "model_destroy":
            var_5 = [];
            var_5["ger_trans_opel_blitz_cannon_static"] = "ger_trans_opel_blitz_static_exploded";
            var_5["ger_trans_opel_blitz_static"] = "ger_trans_opel_blitz_static_exploded";
            var_6["ger_trans_opel_blitz_cannon_static"] = ( 0, -90, 0 );
            var_6["ger_trans_opel_blitz_static"] = ( 0, -90, 0 );
            var_7 = var_6[var_2.model];
            var_2 setmodel( var_5[var_2.model] );

            if ( isdefined( var_7 ) )
                var_2.angles = var_2.angles + var_7;

            break;
        case "delete":
            var_2 delete();
            break;
        case "physics_launch":
            var_8 = var_0.origin - var_1.origin;
            var_8 = ( var_8[0], var_8[1], 0.0 );
            var_8 = vectornormalize( var_8 );
            var_8 = ( var_8[0], var_8[1], 1.0 );
            var_9 = ( _func_0A3( 1.0 ), _func_0A3( 1.0 ), _func_0A3( 1.0 ) );
            var_9 = vectornormalize( var_8 );
            var_2 _meth_83C9( var_8 * 1000, var_9 * 10000 );
            break;
        case "move_gravity":
            var_10 = common_scripts\utility::_id_46B5( var_2.target, "targetname" );
            var_11 = var_2._id_817A;

            if ( !isdefined( var_11 ) )
                var_11 = 1;

            var_12 = _func_214( var_2.origin, var_10.origin, ( 0, 0, -800 ), var_11 );
            var_2 _meth_82B5( var_12, var_11 );
            var_2 _meth_82B8( var_10.angles, var_11, 0, var_11 );
            break;
        default:
            break;
    }
}

_id_583D( var_0, var_1 )
{
    if ( common_scripts\utility::_id_562E( var_0._id_2DC4 ) )
        return 0;

    if ( !common_scripts\utility::_id_562E( var_0._id_4D3B ) && isdefined( var_1._id_9EDD ) && var_1 _meth_8221() && isdefined( var_1._id_9EDD _meth_80E2() ) )
        return 0;

    if ( isdefined( var_0._id_8172 ) )
    {
        var_2 = anglestoforward( var_0.angles );
        var_3 = var_1.origin - var_0.origin;
        var_3 = vectornormalize( var_3 );

        if ( vectordot( var_2, var_3 ) < var_0._id_8172 )
            return 0;
    }

    if ( isdefined( var_0._id_8276 ) )
    {
        var_4 = distance( var_1.origin, var_0.origin );

        if ( var_4 > var_0._id_8276 )
            return 0;
    }

    return 1;
}

_id_3854( var_0 )
{
    var_1 = strtok( var_0._id_8260, " " );
    var_2 = _func_0AD( var_1[0] );
    var_3 = _func_0AD( var_1[1] );
    var_4 = _func_0AD( var_0._id_0165 );
    var_5 = getentarray( var_0.target, "targetname" );

    foreach ( var_7 in var_5 )
    {
        if ( var_7.classname == "script_model" )
            continue;

        if ( var_7.classname == "script_brushmodel" )
            var_7 delete();
    }
}

_id_3853( var_0 )
{
    if ( isdefined( level._id_1BB7 ) )
    {
        level thread [[ level._id_1BB7 ]]( var_0 );
        return;
    }

    var_1 = common_scripts\utility::_id_46B7( var_0, "targetname" );

    foreach ( var_3 in var_1 )
        level thread _id_3854( var_3 );
}

_id_3873( var_0 )
{
    if ( _id_45D0( "escort_turretActive" ) )
        _id_3874( var_0, game["attackers"] );
}

_id_3874( var_0, var_1 )
{
    if ( var_0.classname != "script_model" )
    {
        var_0 _meth_8070();
        var_0 _meth_83EF();
    }

    self._id_4B70 = 1;

    if ( !isdefined( self._id_A2C8 ) || !isdefined( self._id_A2C8._id_9EDD ) )
        return;

    var_0 _meth_8055( self._id_A2C8 );
    self._id_A2C8._id_9FA1 = var_0;
    _id_386B( var_0 );
    _id_0502::_id_9FA2( var_0, var_1, self._id_A2C8._id_9EDD );
}

_id_575D( var_0 )
{
    return var_0._id_018A < 0;
}

_id_386B( var_0 )
{
    self._id_7798 = var_0;
}

_id_18F7( var_0 )
{
    _id_6934( var_0 );
    _id_6963( "plantTime", _id_0501::_id_4647( "bomb_plantTime" ), [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );
    _id_6963( "fuseTime", _id_0501::_id_4647( "bomb_timer" ), [ 15, 30, 45, 60 ] );
    _id_6963( "defuseTime", _id_0501::_id_4647( "bomb_defuseTime" ), [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );
    _id_6964( "onBombExplodeFunc", undefined );
    _id_6964( "onMultiBombExplodeFunc", undefined );
    _id_6964( "disableMultipleScoreEvents", 0 );
}

multibombtrigger( var_0 )
{
    _id_190C( var_0, 1 );
}

_id_190C( var_0, var_1 )
{
    if ( isdefined( var_1 ) && var_1 )
    {
        self.ismultibomb = 1;
        self.numbombsplanted = 0;

        if ( isdefined( var_0._id_8140 ) )
            self.numbombsrequired = var_0._id_8140;
        else
            self.numbombsrequired = 3;
    }
    else
        self.ismultibomb = 0;

    level._id_7929[level._id_7929.size] = var_0;
    var_0 _id_0502::_id_7997();
    _id_6983( self._id_695A );
    waittillframeend;
    var_0 _id_0502::_id_79C6();
    var_2 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_2 = self._id_81E1;

    self._id_18F9 = 0;
    var_3 = _id_0502::_id_4518( "target_defend", var_2 );
    var_4 = _id_45CE( var_0 );
    var_5 = _id_04D1::_id_2837( game["attackers"], var_0, [], var_4, 0, 1 );
    _id_6942( var_5 );

    if ( isdefined( var_2 ) )
        var_5._id_6515 = var_2;

    var_6 = _id_45D0( "fuseTime" );
    var_5 _id_04D1::_id_8A60( "any" );
    var_5 _id_0990( var_5._id_28D4 + var_5._id_6A1D, undefined, undefined, var_6 * 1000, var_3, 0, 1 );

    if ( isdefined( level.bomb_entries ) )
        level.bomb_entries = common_scripts\utility::_id_0972( level.bomb_entries, var_5 );

    thread _id_190D( var_0, var_5 );
    _id_6982( self._id_695A );
    self._id_18F9 = 0;
    self notify( "end_think" );
    self notify( "end_hud" );
    var_5 _id_04D1::_id_2F93();

    if ( isdefined( level.bomb_entries ) )
    {
        var_5 _id_8614();
        var_5 _id_860F();
    }
    else
        var_5 _id_7CCA();

    var_5 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_5 _id_04D1::_id_2D58();
}

_id_190D( var_0, var_1 )
{
    self endon( "end_think" );
    var_2 = undefined;

    if ( isdefined( var_1._id_6515 ) )
        var_2 = var_1._id_6515;

    for (;;)
    {
        var_1 _id_04D1::_id_0C30( "friendly" );
        var_1 _id_04D1::_id_8A57( &"RAIDS_USE_PLACE_EXPLOSIVE" );
        var_1 _id_04D1::_id_8A59( &"RAIDS_USING_PLACE_EXPLOSIVE" );
        var_1 _id_04D1::_id_8A5A( _id_45D0( "plantTime" ) );
        var_3 = _id_0502::_id_4518( "target_defend", var_2 );
        var_1 _id_860A( var_3, var_2 );
        var_1 _id_8616( var_3 );
        var_1._id_502A = "raidPlantExplosive";
        var_1._id_6BBF = ::_id_18F9;
        var_1._id_6ABC = ::_id_6AC6;
        var_1._id_6AFA = ::_id_6AC7;
        var_1._id_A248 = "search_dstry_bomb_mp";
        var_1._id_A23C = 0;
        var_1._id_A23E = 9;
        var_1._id_113F = 0;
        var_1._id_7894 = 1;
        var_0._id_18F6 = var_1;
        self waittill( "bomb_planted", var_4 );
        level notify( "bomb_planted" );
        self._id_18F9 = 1;
        _id_79B2( self._id_695A );
        thread _id_1909( var_0, var_4 );
        var_1 _id_04D1::_id_0C30( "enemy" );
        var_1 _id_04D1::_id_8A57( &"RAIDS_USE_DEFUSE" );
        var_1 _id_04D1::_id_8A59( &"RAIDS_USING_DEFUSE" );
        var_1 _id_04D1::_id_8A5A( _id_45D0( "defuseTime" ) );
        var_3 = _id_0502::_id_4518( "defend_defuse", var_2 );
        var_1 _id_860A( var_3, var_2 );
        var_1 _id_8617( "bomb", var_3 );
        var_1._id_502A = "raidDefuseExplosive";
        var_1._id_6BBF = ::_id_18D3;
        var_1._id_6ABC = ::_id_6AC4;
        var_1._id_6AFA = ::_id_6AC5;
        var_1._id_A248 = "search_dstry_bomb_defuse_mp";
        var_1._id_A23C = 0;
        var_1._id_A23E = 10;
        var_1._id_113F = 0;
        var_1._id_7894 = 1;
        var_0._id_18F6 = var_1;
        var_5 = common_scripts\utility::_id_A717( "bomb_defused", "multi_bomb_explode" );
        var_6 = var_5[0];

        if ( var_6 == "bomb_defused" )
            level notify( "bomb_defused" );

        self._id_18F9 = 0;
        _id_79B3( self._id_695A );
    }
}

_id_6AC6( var_0 )
{
    _id_79B2( self._id_695A );
    var_0._id_581C = 1;
    var_1 = undefined;

    if ( isdefined( self._id_6515 ) )
        var_1 = self._id_6515;

    var_2 = _id_0502::_id_4518( "planting_defend", var_1 );
    _id_860A( var_2, var_1 );
    _id_8613( var_2 );
    _id_8CFD( var_0 );
}

_id_6AC7( var_0, var_1, var_2 )
{
    self._id_79AD notify( "bomb_planting_end", var_1 );
    _id_79B3( self._id_79AD._id_695A );

    if ( isdefined( var_1 ) )
        var_1._id_581C = 0;

    if ( !var_2 )
    {
        var_3 = undefined;

        if ( isdefined( self._id_6515 ) )
            var_3 = self._id_6515;

        var_4 = _id_0502::_id_4518( "target_defend", var_3 );
        _id_860A( var_4, var_3 );
        _id_8613( var_4 );
    }

    if ( isdefined( var_1 ) )
        _id_A088( var_1 );
}

_id_6AC4( var_0 )
{
    self._id_79AD notify( "bomb_defusing", var_0 );
    var_0._id_581C = 1;
    var_1 = undefined;

    if ( isdefined( self._id_6515 ) )
        var_1 = self._id_6515;

    var_2 = _id_0502::_id_4518( "defend_defusing", var_1 );
    _id_860A( var_2, var_1 );
    _id_8613( var_2 );
    _id_8CFD( var_0 );
}

_id_6AC5( var_0, var_1, var_2 )
{
    var_1._id_581C = 0;

    if ( _id_5761( self._id_695A ) )
        return;

    if ( !var_2 )
    {
        var_3 = undefined;

        if ( isdefined( self._id_6515 ) )
            var_3 = self._id_6515;

        var_4 = _id_0502::_id_4518( "defend_defuse", var_3 );
        _id_860A( var_4, var_3 );
        _id_8613( var_4 );
        self._id_79AD notify( "bomb_defuse_fail", var_1 );
    }

    _id_A088( var_1 );
}

_id_18F9( var_0 )
{
    self._id_79AD notify( "bomb_planted", var_0 );

    if ( isdefined( self._id_79AD.ismultibomb ) && self._id_79AD.ismultibomb )
        var_1 = 1;
    else
        var_1 = 0;

    var_0 thread _id_047A::_id_18FC( undefined, var_1 );
}

_id_18D3( var_0 )
{
    self._id_79AD notify( "bomb_defused", var_0 );
    var_0 thread _id_047A::_id_18D4( "defuse" );
}

_id_1909( var_0, var_1 )
{
    _id_190A( _id_45D0( "fuseTime" ), var_0, var_1 );
}

_id_190A( var_0, var_1, var_2 )
{
    self endon( "bomb_defused" );
    self endon( "end_think" );
    self._id_2CA0 = gettime() + var_0 * 1000;
    var_3 = var_1._id_982D["bomb_model"][0];

    if ( isdefined( var_3 ) )
        var_4 = var_3.origin;
    else
        var_4 = var_1.origin;

    var_5 = 0;

    while ( self._id_2CA0 > gettime() )
    {
        if ( var_5 != 0 )
            _id_04F3::_id_79CB( "dynamite_timer_tick", var_4 );
        else
            _id_04F3::_id_79CB( "dynamite_timer_tock", var_4 );

        var_5 = ( var_5 + 1 ) % 2;
        var_6 = ( self._id_2CA0 - gettime() ) / 1000;
        var_7 = 0.05;

        if ( var_6 > 5.0 )
            var_7 = 1.0;
        else if ( var_6 > 3.5 )
            var_7 = 0.5;
        else if ( var_6 > 1.25 )
            var_7 = 0.25;

        maps\mp\gametypes\_hostmigration::_id_A783( var_7 );

        if ( isdefined( level.hostmigrationtimer ) )
        {
            var_8 = maps\mp\gametypes\_hostmigration::_id_A782();
            self._id_2CA0 = self._id_2CA0 + var_8;
        }
    }

    maps\mp\gametypes\_hostmigration::_id_A782();

    if ( self.ismultibomb )
    {
        self.numbombsplanted++;

        if ( self.numbombsplanted >= self.numbombsrequired )
            _id_18ED( var_1, var_2, 1 );
        else
        {
            _id_18ED( var_1, var_2, 0 );
            self notify( "multi_bomb_explode" );
        }

        if ( !isdefined( level.bomb_entries ) )
            var_1._id_18F6 _id_04FA::set_image_timer_num_sections( self.numbombsplanted );
    }
    else
        _id_18ED( var_1, var_2, 1 );

    _id_79B3( self._id_695A );

    if ( self.ismultibomb && self.numbombsplanted >= self.numbombsrequired || !self.ismultibomb )
        _id_6935( self._id_695A );
}

_id_18F3( var_0 )
{
    var_1 = _id_0502::_id_207E( "trigger" );

    if ( var_1 _id_0502::_id_207D( "killcam_ent" ).size < 1 )
        var_1 thread _id_1904( var_0 );

    var_0 _id_0502::_id_7997();
    _id_6983( self._id_695A );
    thread _id_18F4( var_0 );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_1900( var_0 )
{
    var_1 = _id_0502::_id_207E( "trigger" );
    var_1._id_5A2C = spawn( "script_model", var_0.origin );
    var_1._id_5A2C _meth_834D( "explosive" );
}

_id_1904( var_0 )
{
    var_1 = spawn( "script_origin", var_0.origin );
    var_1.angles = var_0.angles;
    var_1 _meth_82BA( -45, 0.05 );
    waitframe();
    var_2 = var_0.origin + ( 0, 0, 5 );
    var_3 = var_0.origin + anglestoforward( var_1.angles ) * 100 + ( 0, 0, 96 );
    var_4 = bullettrace( var_2, var_3, 0, var_0 );
    self._id_5A2C = spawn( "script_model", var_4["position"] );
    self._id_5A2C _meth_834D( "explosive" );
    var_1 delete();
}

_id_18F4( var_0 )
{
    self endon( "end_think" );

    for (;;)
    {
        var_0 _id_0502::_id_7997();
        self waittill( "bomb_planted" );
        _id_6981( self._id_695A, "bomb_planted", 0 );
        var_0 _id_0502::_id_79C6();
        var_1 = "";

        for (;;)
        {
            var_2 = common_scripts\utility::_id_A717( "bomb_explode", "bomb_defused", "bomb_defusing", "bomb_defuse_fail" );
            var_1 = var_2[0];
            var_3 = var_2[1];

            if ( var_1 == "bomb_defusing" && isdefined( var_3 ) )
                var_0 _meth_8006( var_3 );

            if ( var_1 == "bomb_defuse_fail" && isdefined( var_3 ) )
                var_0 _meth_8005( var_3 );

            if ( var_1 == "bomb_explode" || var_1 == "bomb_defused" )
                break;
        }

        if ( var_1 == "bomb_defused" )
            continue;

        break;
    }
}

_id_1902( var_0 )
{
    var_0 _meth_805C();
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["attackers"] );
    thread _id_A0E6( var_0, game["defenders"], game["attackers"] );
    _id_6982( self._id_695A );
    var_0 delete();
}

bombsiteobjectivemodeldestroyed( var_0 )
{
    var_0 _meth_805C();
    _id_6983( self._id_695A );
    var_0 _meth_805C();
    _id_6982( self._id_695A );
    _func_147( level._effect["objective_exposion"], var_0, "TAG_ORIGIN" );
    var_0 _meth_805B();
}

_id_1901( var_0 )
{
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["defenders"] );
    thread _id_A0E6( var_0, game["attackers"], game["defenders"] );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_A0E6( var_0, var_1, var_2 )
{
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( "bomb_planted" );
        var_0 thread _id_0502::_id_8C21( var_1 );
        self waittill( "bomb_defused" );
        var_0 thread _id_0502::_id_8C21( var_2 );
    }
}

_id_18ED( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( isdefined( self.ismultibomb ) && self.ismultibomb )
    {
        var_3 = _id_45D0( "onMultiBombExplodeFunc" );

        if ( isdefined( var_3 ) )
            [[ var_3 ]]( self );
    }

    var_4 = _id_45D0( "onBombExplodeFunc" );

    if ( isdefined( var_4 ) )
        [[ var_4 ]]( var_0, var_1 );

    var_5 = 400;
    var_6 = 200;
    var_7 = 40;
    var_0 thread _id_2CDE( 0.5, var_0.origin, var_5, var_6, var_7, var_1, "MOD_EXPLOSIVE", "bomb_site_mp" );
    var_8 = var_0._id_982D["bomb_model"][0];

    if ( isdefined( var_8 ) )
        var_9 = var_8.origin;
    else
        var_9 = var_0.origin;

    _id_04F3::_id_79CB( "mp_war_bomb_explo", var_9 );
    var_10 = _func_0A3( 360 );
    var_11 = var_9 + ( 0, 0, 50 );
    thread _id_2CD7( 0.2, var_11, var_9 );
    thread _id_2CDA( 1, var_11 );

    if ( isdefined( var_1 ) )
        thread _id_2CD8( 1.5, var_1 );

    if ( var_2 )
    {
        level._id_18EE = 1;
        self notify( "bomb_explode" );
    }
    else
        level.anybombexploded = 1;
}

_id_2CD8( var_0, var_1 )
{
    level endon( "game_ended" );
    var_1 endon( "disconnect" );
    wait( var_0 );

    if ( !_id_45D0( "disableMultipleScoreEvents" ) || !common_scripts\utility::_id_562E( level.firstbombexploded ) )
    {
        var_1 _id_047A::_id_18D6();

        if ( _id_45D0( "disableMultipleScoreEvents" ) )
            level.firstbombexploded = 1;
    }

    level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_1 );
}

_id_2CD7( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    wait( var_0 );
    _func_175( var_1, 200, 100, 3 );
    _func_1BB( "grenade_rumble", var_2 );

    if ( isdefined( level.custom_earthquake_scale ) )
        _func_17F( level.custom_earthquake_scale, level.custom_earthquake_duration, var_2, 2000 );
    else
        _func_17F( 0.75, 2.0, var_2, 2000 );
}

_id_2CDE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    level endon( "game_ended" );

    if ( maps\mp\_utility::_id_4571() != "mp_raid_dlc3" )
        wait( var_0 );

    if ( isdefined( var_5 ) )
        self _meth_81D5( var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
    else
        self _meth_81D5( var_1, var_2, var_3, var_4, undefined, var_6, var_7 );
}

_id_2CDA( var_0, var_1 )
{
    level endon( "game_ended" );
    wait( var_0 );
    _id_04F7::_id_5A4F( var_1, 750.0 );
    _id_04F7::_id_2F99( var_1, 750.0 );

    if ( level._id_79AE._id_08DB.size > 0 )
        _id_0502::_id_8628( level._id_79AE._id_08DB[0]._id_695A );
}

_id_2C9D( var_0 )
{
    _id_6934( var_0 );
    _id_6963( "plantTime", 3.0, [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );
    _id_6963( "defuseTime", 3.0, [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );
    _id_6964( "onBombExplodeFunc", undefined );
    self._id_1903 = [];
    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    var_2 = getentarray( self.target, "targetname" );
    self._id_1903 = common_scripts\utility::_id_0F73( var_1, var_2 );

    foreach ( var_4 in self._id_1903 )
        var_4 thread _id_2CA7( self );

    thread _id_2C9E();
}

_id_2C9E()
{
    self endon( "end_think" );
    _id_6983( self._id_695A );

    foreach ( var_1 in self._id_1903 )
        var_1 notify( "objStart" );

    var_3 = _id_6939();
    var_3.label = &"RAIDS_RESUPPLY_BAR_FUEL_A";
    var_4 = _id_6938();
    _id_A177( var_3, 0.0 );
    var_5 = 0;

    for (;;)
    {
        common_scripts\utility::_id_A70A( "bomb_defused", "bomb_planted" );
        var_6 = 0;

        foreach ( var_1 in self._id_1903 )
        {
            if ( common_scripts\utility::_id_562E( var_1._id_56C1 ) )
                var_6++;
        }

        var_9 = clamp( var_6 / self._id_1903.size, 0.0, 1.0 );
        _id_A177( var_3, var_9 );
        _id_A0E4( var_4, var_9 );

        if ( var_6 == self._id_1903.size )
        {
            _id_6935( self._id_695A );
            wait 1;
            var_3 maps\mp\gametypes\_hud_util::destroyelem();
            var_4 maps\mp\gametypes\_hud_util::destroyelem();
            return;
        }
    }
}

_id_2CA7( var_0 )
{
    self._id_2459 = var_0;
    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    var_2 = getentarray( self.target, "targetname" );
    self._id_982D = common_scripts\utility::_id_0F73( var_1, var_2 );

    foreach ( var_4 in self._id_982D )
    {
        switch ( var_4._id_0165 )
        {
            case "bomb_model":
                break;
            case "objective_icon":
                break;
            case "objective_model":
                break;
            case "nonobjective_model":
                break;
        }
    }

    _id_6983( self._id_2459._id_695A );
    var_6 = _id_45CE( self );
    var_7 = _id_04D1::_id_2837( game["attackers"], self, [], var_6, 0, 1 );
    var_7._id_79AD = self;
    var_7 _id_04D1::_id_8A60( "any" );
    var_7 _id_0990( var_7._id_28D4 + var_7._id_6A1D, undefined, undefined, 1000, 8, 0, 1 );
    thread _id_2CA8( self, var_7 );
    _id_6982( self._id_2459._id_695A );
    self notify( "end_think" );
    self notify( "end_hud" );
    var_7 _id_04D1::_id_2F93();
    var_7 _id_7CCA();
    var_7 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_7 _id_04D1::_id_2D58();
}

_id_2CA8( var_0, var_1 )
{
    self endon( "end_think" );
    var_0._id_56C1 = 0;

    for (;;)
    {
        var_1 _id_04D1::_id_0C30( "friendly" );
        var_1 _id_04D1::_id_8A57( &"RAIDS_USE_DEFUSE" );
        var_1 _id_04D1::_id_8A59( &"RAIDS_USING_DEFUSE" );
        var_1 _id_04D1::_id_8A5A( self._id_2459 _id_45D0( "defuseTime" ) );
        var_1 _id_860D( 19 );
        var_1 _id_8614( 19 );
        var_1._id_502A = "raidDefuseExplosive";
        var_1._id_6BBF = ::_id_18D3;
        var_1._id_6ABC = ::_id_2C99;
        var_1._id_6AFA = ::_id_2C9A;
        var_1._id_A248 = "war_dynamite_disarm_mp";
        var_1._id_A23E = 10;
        var_1._id_113F = 0;
        var_0._id_18F6 = var_1;
        self waittill( "bomb_defused" );
        var_0._id_56C1 = 1;
        self._id_2459 notify( "bomb_defused" );
        var_1 _id_04D1::_id_0C30( "enemy" );
        var_1 _id_04D1::_id_8A57( &"RAIDS_USE_PLACE_EXPLOSIVE" );
        var_1 _id_04D1::_id_8A59( &"RAIDS_USING_PLACE_EXPLOSIVE" );
        var_1 _id_04D1::_id_8A5A( self._id_2459 _id_45D0( "plantTime" ) );
        var_1 _id_860D( 18 );
        var_1 _id_8614( 18 );
        var_1._id_502A = "raidPlantExplosive";
        var_1._id_6BBF = ::_id_18F9;
        var_1._id_6ABC = ::_id_2C9B;
        var_1._id_6AFA = ::_id_2C9C;
        var_1._id_A248 = "war_dynamite_mp";
        var_1._id_A23E = 9;
        var_1._id_113F = 0;
        var_1._id_7894 = 1;
        var_0._id_18F6 = var_1;
        self waittill( "bomb_planted", var_2 );
        var_0._id_56C1 = 0;
        self._id_2459 notify( "bomb_planted" );
    }
}

_id_2C9B( var_0 )
{
    _id_79B2( self._id_695A );
    var_0._id_581C = 1;
    _id_860D( 20 );
    _id_8616( 20 );
    _id_8CFD( var_0 );
}

_id_2C9C( var_0, var_1, var_2 )
{
    self._id_79AD notify( "bomb_planting_end", var_1 );
    _id_79B3( self._id_79AD._id_695A );
    var_1._id_581C = 0;

    if ( !var_2 )
    {
        _id_860D( 18 );
        _id_8616( 18 );
    }

    _id_A088( var_1 );
}

_id_2C99( var_0 )
{
    self._id_79AD notify( "bomb_defusing", var_0 );
    var_0._id_581C = 1;
    _id_860D( 21 );
    _id_8617( "bomb", 21 );
    _id_8CFD( var_0 );
}

_id_2C9A( var_0, var_1, var_2 )
{
    var_1._id_581C = 0;

    if ( !var_2 )
    {
        _id_860D( 19 );
        _id_8617( "bomb", 19 );
    }

    _id_A088( var_1 );
}

_id_2CA1( var_0 )
{
    _id_6934( var_0 );
    _id_6963( "defuseTime", 3.0, [ 1.0, 2.0, 3.0, 5.0, 7.5, 10 ] );

    if ( !isdefined( level._id_693C ) )
    {
        level._id_693C = spawnstruct();
        level._id_693C._id_9AB2 = 1;
        level._id_693C._id_6888 = 0;
        level._id_693C._id_7767 = _id_6939();
        level._id_693C._id_7767.label = &"RAIDS_DEFUSES";
        level._id_693C._id_7767 setvalue( level._id_693C._id_6888 );
        level._id_693C._id_7764 = _id_6938();
        level._id_693C._id_7767.alpha = 0;
        level._id_693C._id_7764.alpha = 0;
        level._id_693C._id_7764._id_1586.alpha = 0;
    }
    else
        level._id_693C._id_9AB2++;
}

_id_2CAA( var_0 )
{
    level._id_7929[level._id_7929.size] = var_0;
    _id_6983( self._id_695A );
    waittillframeend;

    if ( level._id_693C._id_7764.alpha == 0 )
    {
        level._id_693C._id_7767.alpha = 1;
        level._id_693C._id_7764.alpha = 1;
        level._id_693C._id_7764._id_1586.alpha = 1;
    }

    var_1 = _id_45CE( var_0 );
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, [], var_1, 0, 1 );
    _id_6942( var_2 );
    var_3 = _id_45D0( "defuseTime" );
    var_2 _id_04D1::_id_8A60( "any" );
    var_2 _id_0990( var_2._id_28D4 + var_2._id_6A1D, undefined, undefined, var_3 * 1000, 19, 0, 1, undefined, undefined, 1 );
    thread _id_2CAB( var_0, var_2 );
    _id_6982( self._id_695A );
    self notify( "end_think" );
    self notify( "end_hud" );
    var_2 _id_04D1::_id_2F93();
    var_2 _id_7CCA();
    var_2 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_2 _id_04D1::_id_2D58();
}

_id_2CAB( var_0, var_1 )
{
    self endon( "end_think" );

    for (;;)
    {
        self._id_18F9 = 1;
        thread _id_2C98( var_0 );
        var_1 _id_04D1::_id_0C30( "friendly" );
        var_1 _id_04D1::_id_8A57( &"RAIDS_USE_DEFUSE" );
        var_1 _id_04D1::_id_8A59( &"RAIDS_USING_DEFUSE" );
        var_1 _id_04D1::_id_8A5A( _id_45D0( "defuseTime" ) );
        var_1 _id_860D( 19 );
        var_1 _id_8614( 19 );
        var_1._id_502A = "raidDefuseExplosive";
        var_1._id_6BBF = ::_id_2CA4;
        var_1._id_6ABC = ::_id_2CA2;
        var_1._id_6AFA = ::_id_2CA3;
        var_1._id_A248 = "war_dynamite_disarm_mp";
        var_1._id_A23E = 10;
        var_1._id_113F = 0;
        var_0._id_18F6 = var_1;
        self waittill( "bomb_defused" );
        level._id_693C._id_6888++;
        var_2 = clamp( level._id_693C._id_6888 / level._id_693C._id_9AB2, 0.0, 1.0 );
        _id_A0E4( level._id_693C._id_7764, var_2 );
        level._id_693C._id_7767 setvalue( level._id_693C._id_6888 );

        if ( level._id_693C._id_6888 >= level._id_693C._id_9AB2 )
            thread _id_2C93();
        else
            _id_6981( self._id_695A, "defuse", 0 );

        self._id_18F9 = 0;
        break;
    }

    _id_6935( self._id_695A );
}

_id_2C93()
{
    wait 1;
    level._id_693C._id_7767 maps\mp\gametypes\_hud_util::destroyelem();
    level._id_693C._id_7764 maps\mp\gametypes\_hud_util::destroyelem();
    level._id_693C = undefined;
}

_id_2CA2( var_0 )
{
    self._id_79AD notify( "bomb_defusing", var_0 );
    var_0._id_581C = 1;
    _id_79B2( self._id_79AD._id_695A );
    _id_860D( 21 );
    _id_8614( 21 );
    _id_8CFD( var_0 );
}

_id_2CA3( var_0, var_1, var_2 )
{
    var_1._id_581C = 0;
    _id_79B3( self._id_79AD._id_695A );

    if ( !var_2 )
    {
        _id_860D( 19 );
        _id_8614( 19 );
    }

    _id_A088( var_1 );
}

_id_2CA4( var_0 )
{
    self._id_79AD notify( "bomb_defused", var_0 );
    var_0 thread _id_047A::_id_18D4( "defuse" );
}

_id_2C98( var_0 )
{
    self endon( "bomb_defused" );
    self endon( "end_think" );
    var_1 = var_0._id_982D["bomb_model"][0];

    if ( isdefined( var_1 ) )
        var_2 = var_1.origin;
    else
        var_2 = var_0.origin;

    var_3 = 0;

    for (;;)
    {
        if ( var_3 != 0 )
            _id_04F3::_id_79CB( "dynamite_timer_tick", var_2 );
        else
            _id_04F3::_id_79CB( "dynamite_timer_tock", var_2 );

        var_3 = ( var_3 + 1 ) % 2;
        var_4 = maps\mp\gametypes\_gamelogic::_id_46E5() / 1000;
        var_5 = 0.15;

        if ( var_4 > 60.0 )
            var_5 = 1.0;
        else if ( var_4 > 30 )
            var_5 = 0.5;
        else if ( var_4 > 10 )
            var_5 = 0.3;

        wait( var_5 );
    }
}

_id_2C94( var_0 )
{
    var_0 _id_0502::_id_7997();
    _id_6983( self._id_695A );
    var_0 _id_0502::_id_79C6();
    thread _id_18F4( var_0 );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_2C95( var_0 )
{
    self endon( "end_think" );

    for (;;)
    {
        var_0 setmodel( "par_dynamite_01" );
        self waittill( "bomb_defused" );
        break;
    }
}

_id_2C97( var_0 )
{
    var_0 _meth_805C();
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["attackers"] );
    _id_6982( self._id_695A );
    var_0 delete();
}

_id_2C96( var_0 )
{
    _id_6983( self._id_695A );
    var_0 thread _id_0502::_id_8C21( game["defenders"] );
    _id_6982( self._id_695A );
    var_0 notify( "clear" );
    var_0 _meth_805B();
}

hostageobjectiveinit( var_0 )
{
    _id_6934( var_0 );
    var_1 = [ 0.5, 1.0, 2.0, 3.0, 5.0, 10.0, 15.0, 20.0 ];
    _id_6963( "hostageRescueTime", _id_0501::_id_4647( "hostage_untieUseTime" ), var_1 );
    _id_6963( "firstDoorUseOpenTime", _id_0501::_id_4647( "hostage_doorUseTime" ), var_1 );
    _id_6963( "doorUseOpenTime", 0.25, var_1 );
    _id_6963( "doorUseCloseTime", 0.25, var_1 );
    _id_6963( "doorMoveTime", 0.4, [ 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ] );
    _id_6965( "hostageAnimationSet", 2 );

    if ( isdefined( level.raidhostagecount ) == 0 )
        level.raidhostagecount = 0;

    self.numhostages = 0;
    self.hostageinuse = 0;
    self.hostageoriginarray = [];
    self._id_3290 = [];
    self.doorunlocked = 0;
    self.numhostagesstart = self._id_982D["hostage_rescue_trigger"].size;
    _id_6983( self._id_695A );
    var_2 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_2 = self._id_81E1;

    var_3 = self._id_982D["door_clip"][0]._id_982D["objective_icon"][0].origin;
    var_4 = _id_0502::_id_4518( "rescue_hostage", var_2 );
    self._id_A23F = 1000 * ( self.numhostagesstart + 1 );
    var_5 = var_3 - self.origin;
    _id_0990( self.origin, undefined, var_5, self._id_A23F, var_4, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, 3 );
    _id_8615( 0 );
    var_6 = _id_27DE( self._id_81E8, game["attackers"], var_3 );
    var_6 _id_04D1::_id_8A60( "any" );
    var_6 _id_860D( var_4 );
    self._id_2563 = var_6;
    thread handlehostageicon();
    hostageluabarcleanup();
}

hostageluabarcleanup()
{
    _id_6982( self._id_695A );

    if ( isdefined( self._id_651B ) )
        _id_6982( self._id_6E78 );

    _id_7CCA();
}

hostageobjectivetrigger( var_0 )
{
    var_1 = [];
    var_2 = _id_04D1::_id_2837( game["attackers"], var_0, var_1, undefined, 1 );
    _id_6942( var_2 );
    var_2 _id_04D1::_id_2F93();
    var_2 _id_04D1::_id_86CD( 0 );
    var_0._id_3290 = [];
    level.raidhostagecount++;
    self.numhostages++;
    var_3 = var_0._id_982D["objective_icon"][0].origin;
    self.hostageoriginarray[self.hostageoriginarray.size] = var_3;
    _id_6983( self._id_695A );
    var_2 _id_04D1::_id_365D();
    var_2 _id_04D1::_id_0C30( "friendly" );
    var_2 _id_04D1::_id_8A5A( _id_45D0( "hostageRescueTime" ) );
    var_2 _id_04D1::_id_8A59( &"MP_CAPTURING_OBJECTIVE" );
    var_2 _id_04D1::_id_8A57( &"RAIDS_USE_HOSTAGE" );
    var_2 _id_04D1::_id_8A60( "any" );
    var_2 _id_04D1::_id_86CD( 1 );
    var_2._id_A23E = 18;
    var_2._id_6BBF = ::onusehostageobjectiveuse;
    var_2._id_6ABC = ::onusehostagebeginuse;
    var_2._id_6AFA = ::onusehostageenduse;
    var_2._id_113F = 0;
    var_2._id_A248 = "war_rope_untie_mp";
    var_4 = var_2._id_9D65._id_982D["visuals"][0];
    var_2.hostagevisual = spawnanimatedhostage( var_4.origin, var_4.angles, self );
    hostageobjectivetriggerusewait( var_2 );
    self.hostageoriginarray = common_scripts\utility::_id_0F93( self.hostageoriginarray, var_3 );
    self notify( "hostage_use" );
    var_2 _id_04D1::_id_2F93();
    var_2 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_2 _id_04D1::_id_2D58();
    var_0 delete();
}

hostagebuildingtrigger( var_0 )
{
    level.raidhostageobjectivetrigger[level.raidhostageobjectivetrigger.size] = var_0;

    if ( isdefined( self._id_651B ) )
        _id_6982( self._id_6E78 );
    else
        _id_6982( self._id_695A );

    _id_04F7::_id_5A4F( var_0.origin, 750.0 );
    _id_04F7::_id_2F99( var_0.origin, 750.0 );
}

watchhostagetrigger( var_0 )
{
    for (;;)
    {
        var_0.touchingattacker = undefined;

        foreach ( var_2 in level.players )
        {
            if ( var_2.team == game["attackers"] )
            {
                if ( !isalive( var_2 ) )
                    continue;

                if ( var_2 istouching( var_0 ) )
                {
                    var_0.touchingattacker = var_2;
                    break;
                }
            }
        }

        waitframe();
    }
}

handlehostagecontesticon( var_0 )
{
    self endon( "hostage_icon_death" );
    var_1 = self._id_982D["hostage_building_trigger"][0];
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_5 = self._id_81E1;

    childthread watchhostagetrigger( var_1 );

    for (;;)
    {
        if ( isdefined( var_1.touchingattacker ) && !var_2 && !var_3 )
        {
            if ( !self.doorunlocked )
            {
                var_6 = _id_0502::_id_4518( "rescue_contest", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
            }
            else
            {
                var_6 = _id_0502::_id_4518( "rescue_contest", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
            }

            var_2 = 1;
        }
        else if ( !isdefined( var_1.touchingattacker ) && var_2 && !var_3 )
        {
            if ( !self.doorunlocked )
            {
                var_6 = _id_0502::_id_4518( "rescue_hostage", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
            }
            else
            {
                var_6 = _id_0502::_id_4518( "rescue_hostage", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
            }

            var_2 = 0;
        }

        if ( common_scripts\utility::_id_562E( self.doorinuse ) || common_scripts\utility::_id_562E( self.hostageinuse ) )
        {
            if ( !var_3 )
            {
                var_6 = _id_0502::_id_4518( "rescuing_contest", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
                var_3 = 1;
            }
        }
        else if ( var_3 && !var_2 && !common_scripts\utility::_id_562E( self.doorinuse ) )
        {
            var_6 = _id_0502::_id_4518( "rescue_hostage", var_5 );
            _id_8613( var_6 );
            self._id_2563 _id_860A( var_6 );
            var_3 = 0;
        }
        else if ( var_3 )
        {
            var_3 = 0;
            var_2 = 0;
        }

        if ( var_3 )
            self._id_5024 = "inUse";
        else if ( var_2 )
            self._id_5024 = "contested";
        else
        {
            self._id_5024 = "none";

            if ( gettime() - var_4 < 150 )
            {
                var_6 = _id_0502::_id_4518( "rescue_hostage", var_5 );
                _id_8613( var_6 );
                self._id_2563 _id_860A( var_6 );
            }
        }

        if ( isdefined( var_1.touchingattacker ) )
            var_4 = gettime();

        waitframe();
    }
}

handlehostageicon()
{
    self endon( "hostage_icon_death" );
    _id_6983( self._id_695A );
    var_0 = undefined;
    var_1 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_1 = self._id_81E1;

    foreach ( var_3 in self._id_3290 )
    {
        if ( var_3._id_6BE1 )
            continue;

        if ( !isdefined( var_0 ) )
        {
            var_0 = var_3;
            continue;
        }

        if ( var_3._id_81E1 < var_0._id_81E1 )
            var_0 = var_3;
    }

    thread handlehostagecontesticon();
    thread watchhostagedeleteicon();

    while ( !self.doorunlocked )
        self waittill( "door_use" );

    hostageobjectiveseticonlocation( self._id_2563, hostageiconloc() );
    self._id_50A9._id_500F.origin = hostageiconloc();

    for (;;)
        self waittill( "hostage_use" );
}

watchhostagedeleteicon()
{
    self endon( "game_ended" );
    _id_6982( self._id_695A );
    self notify( "hostage_icon_death" );
    var_0 = undefined;

    if ( common_scripts\utility::_id_562E( self._id_651B ) )
        var_0 = self._id_81E1;

    var_1 = _id_0502::_id_4518( "rescue_hostage", var_0 );
    _id_8613( var_1 );
    self._id_2563 _id_04D1::_id_2D58();
}

hostageiconloc()
{
    var_0 = undefined;

    foreach ( var_2 in self.hostageoriginarray )
    {
        if ( !isdefined( var_0 ) )
            var_0 = var_2;

        if ( var_0 != var_2 )
            var_0 = ( var_2 + var_0 ) / 2;
    }

    return var_0;
}

hostageobjectiveseticon( var_0, var_1, var_2 )
{
    var_3 = self._id_81E8;
    var_0 _id_04D1::_id_860A( "friendly", var_1 + var_3 );
    var_0 _id_04D1::_id_860A( "enemy", var_2 + var_3 );
    var_0 _id_04D1::_id_860E( "friendly", var_1 + var_3 );
    var_0 _id_04D1::_id_860E( "enemy", var_2 + var_3 );
}

hostageobjectiveseticonlocation( var_0, var_1 )
{
    if ( isdefined( var_0._id_698A ) )
        _func_1D2( var_0._id_698A, var_1 );

    if ( isdefined( var_0._id_698B ) )
        _func_1D2( var_0._id_698B, var_1 );

    if ( isdefined( var_0._id_698C ) )
        _func_1D2( var_0._id_698C, var_1 );

    if ( isdefined( var_0._id_6996 ) )
    {
        foreach ( var_3 in var_0._id_6996 )
            var_3 _id_04EC::_id_A145( var_1 );
    }
}

hostageobjectivetriggerusewait( var_0 )
{
    var_0 endon( "used" );
    _id_6982( self._id_695A );
}

onusehostageobjectiveuse( var_0 )
{
    self notify( "used" );
    level.raidhostagecount--;
    self._id_79AD.numhostages--;
    var_1 = self._id_79AD._id_81E8;
    level notify( "hostage" + var_1 + "_rescued" );
    _id_0502::raidawardhostagereleasedevent( var_0 );
    self.hostagevisual notify( "hostage_update", "RELEASE" );
    self.hostageused = 1;
    self._id_79AD _id_8615( ( self._id_79AD.numhostagesstart - self._id_79AD.numhostages + 1 ) * 1000 );
    var_2 = "rescue" + var_1;

    if ( self._id_79AD.numhostages <= 0 )
        var_2 = "both" + var_1;

    if ( level.raidhostagecount <= 0 )
        _id_6981( self._id_695A, var_2, 0, 0 );
    else
        _id_6981( self._id_695A, var_2, 0 );

    if ( self._id_79AD.numhostages <= 0 )
    {
        level notify( "hostage" + var_1 + "_complete" );
        self._id_79AD _id_860F();
        _id_6935( self._id_79AD._id_695A );
    }
}

onusehostagebeginuse( var_0 )
{
    self._id_79AD.hostageinuse++;
    self._id_79AD notify( "hostage_use" );
    _id_79B2( self._id_79AD._id_695A );
    self.hostagevisual notify( "hostage_update", "INTERACT" );

    if ( isdefined( level.onhostagebeginuse ) )
        self thread [[ level.onhostagebeginuse ]]( var_0 );
}

onusehostageenduse( var_0, var_1, var_2 )
{
    self._id_79AD.hostageinuse--;

    if ( !var_2 )
        self.hostagevisual notify( "hostage_update", "IDLE" );

    self._id_79AD notify( "hostage_use" );
    _id_79B3( self._id_79AD._id_695A );

    if ( isdefined( level.onhostageenduse ) )
        self thread [[ level.onhostageenduse ]]( var_1, var_2 );
}

hostagedoorclip( var_0 )
{
    var_1 = var_0 _id_0502::_id_207C( "visuals" );
    self._id_3290[self._id_3290.size] = var_0;
    var_0._id_9DC2 = [];
    var_2 = _id_45CE( var_0 );
    var_0.iconorigin = var_2 + var_0.origin;

    if ( !isdefined( var_0._id_81E1 ) )
        var_0._id_81E1 = 0;

    thread hostagedoorshutdown( var_0 );
    var_0._id_6BE1 = 0;

    for (;;)
    {
        var_0 waittill( "trigger", var_3, var_4 );

        switch ( var_3 )
        {
            case "open":
                var_5 = _id_45D0( "doorMoveTime" );

                if ( isdefined( var_1[0]._id_8260 ) && var_1[0]._id_8260 != "" )
                    var_1[0] _meth_8278( var_1[0]._id_8260, "OPEN_DOOR" );

                _id_0502::_id_64D5( var_0, "open_pos", var_5 );
                hostagedoorconnectpathsforvisuals( var_1 );
                wait( var_5 );
                hostagedoordisconnectpathsforvisuals( var_1 );
                break;
            case "close":
                var_5 = _id_45D0( "doorMoveTime" );
                _id_0502::_id_64D5( var_0, "close_pos", var_5 );
                hostagedoorconnectpathsforvisuals( var_1 );
                wait( var_5 );
                hostagedoordisconnectpathsforvisuals( var_1 );
                break;
            default:
                break;
        }
    }
}

hostagedoorconnectpathsforvisuals( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in var_0 )
        {
            if ( var_2 _id_0502::_id_56D3() )
                var_2 _meth_8060();
        }
    }
}

hostagedoordisconnectpathsforvisuals( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in var_0 )
        {
            if ( var_2 _id_0502::_id_56D3() )
                var_2 _meth_805F();
        }
    }
}

hostagedoortriggeronce( var_0 )
{
    hostagedoortrigger( var_0, 1 );
}

hostagedoortriggermulti( var_0 )
{
    hostagedoortrigger( var_0, 0 );
}

hostagedoortrigger( var_0, var_1 )
{
    var_0 endon( "death" );
    var_2 = var_0._id_982E;
    var_2._id_9DC2[var_2._id_9DC2.size] = var_0;

    if ( var_1 )
    {
        var_0 _meth_8070();
        _id_0502::_id_2084( var_0 );
    }

    _id_6983( self._id_695A );
    thread hostagedoorbeginuse( var_2, var_0 );
    thread hostagedoorenduse( var_2, var_0 );
    var_3 = _id_45D0( "firstDoorUseOpenTime" );
    var_4 = 1;

    for (;;)
    {
        var_5 = _id_45D0( "doorUseOpenTime" );

        if ( common_scripts\utility::_id_562E( var_4 ) )
        {
            _id_0502::_id_79E1( var_0, &"RAIDS_USE_OPEN", var_3, 16 );
            var_0._id_A240 _id_04D1::_id_86EC( game["attackers"] );
            var_0._id_A240 _id_04D1::_id_0C30( "friendly" );
            var_0._id_A240._id_113F = 0;
            var_0._id_A240._id_A248 = "war_generic_open_mp";
        }
        else
        {
            _id_0502::_id_79E1( var_0, &"RAIDS_USE_OPEN", var_5, 16 );
            var_0._id_A240 _id_04D1::_id_86EC( game["attackers"] );
            var_0._id_A240 _id_04D1::_id_0C30( "any" );
            var_0._id_A240._id_113F = 0;
            var_0._id_A240._id_A248 = "war_generic_open_mp";
        }

        var_0 waittill( "used", var_6 );

        if ( common_scripts\utility::_id_562E( var_4 ) )
        {
            var_4 = 0;
            _id_0502::raidawardhostagedoorbreachevent( var_6 );
            self.doorunlocked = 1;
            var_7 = self._id_81E8;
            var_8 = "opened" + var_7;
            _id_8615( ( self.numhostagesstart - self.numhostages + 1 ) * 1000 );
            _id_6981( self._id_695A, var_8, 0 );
        }

        var_2 notify( "trigger", "open", var_6 );
        var_2._id_6BE1 = 1;
        var_2 notify( "open" );

        if ( var_1 )
        {
            self notify( "end_doors" );
            return;
        }

        var_0 _meth_80CE( "" );
        var_9 = _id_45D0( "doorMoveTime" );
        wait( var_9 );
        var_10 = _id_45D0( "doorUseCloseTime" );
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_CLOSE", var_10, 17 );
        var_0._id_A240 _id_04D1::_id_86EC( game["attackers"] );
        var_0._id_A240 _id_04D1::_id_0C30( "any" );
        var_0 waittill( "used", var_6 );
        var_2 notify( "trigger", "close", var_6 );
        var_2._id_6BE1 = 0;
        var_2 notify( "close" );
        var_0 _meth_80CE( "" );
        var_9 = _id_45D0( "doorMoveTime" );
        wait( var_9 );
    }
}

hostagedoorbeginuse( var_0, var_1 )
{
    var_1 endon( "death" );

    for (;;)
    {
        var_1 waittill( "beginUse", var_2 );
        self.doorinuse = 1;
        self notify( "door_use" );
        _id_79B2( self._id_695A );

        if ( isdefined( level.onhostagedoorbeginuse ) )
            self thread [[ level.onhostagedoorbeginuse ]]( var_0, var_1 );
    }
}

hostagedoorenduse( var_0, var_1 )
{
    var_1 endon( "death" );

    for (;;)
    {
        var_1 waittill( "endUse", var_2, var_3 );
        self.doorinuse = 0;
        self notify( "door_use" );
        _id_79B3( self._id_695A );

        if ( isdefined( level.onhostagedoorenduse ) )
            self thread [[ level.onhostagedoorenduse ]]( var_0, var_1 );
    }
}

hostagedoorshutdown( var_0 )
{
    var_0 endon( "death" );
    self waittill( "end_doors" );
    var_0 notify( "trigger", "open" );

    foreach ( var_2 in var_0._id_9DC2 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        hostagedoorgameobjectshutdown( var_2._id_A240 );
    }
}

hostagedoorgameobjectshutdown( var_0 )
{
    var_1 = var_0._id_9D65;
    var_0 _id_04D1::_id_2F93();
    var_0 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_0 _id_04D1::_id_2D58();
    var_1 delete();
}

spawnanimatedhostage( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = ( 0, 0, 0 );

    var_3 = [ "mp_raids_pow_stand_idle01", "mp_raids_pow_stand_interact01", "mp_raids_pow_stand_release01" ];
    var_4 = [ "mp_raids_pow_sit_idle01", "mp_raids_pow_sit_interact01", "mp_raids_pow_sit_release01" ];
    var_5 = [ "mp_raids_pow_kneel_idle01", "mp_raids_pow_kneel_interact01", "mp_raids_pow_kneel_release01" ];
    var_6 = [];
    var_6[0] = var_3;
    var_6[1] = var_4;
    var_6[2] = var_5;
    var_7 = spawnstruct();
    var_8 = [ "mp_raid_aachen_hostage_m_01", "mp_raid_aachen_hostage_f_01" ];
    var_9 = [ "mp_raid_aachen_hostage_m_01_fade", "mp_raid_aachen_hostage_f_01_fade" ];
    var_10 = [ "mp_raids_pow_rope_idle01", "mp_raids_pow_rope_interact01", "mp_raids_pow_rope_release01" ];
    var_11 = [ "mp_raids_pow_frope_idle01", "mp_raids_pow_frope_interact01", "mp_raids_pow_frope_release01" ];
    var_12 = [ var_10, var_11 ];
    var_13 = randomint( 2 );
    var_7.bodymodel = spawn( "script_model", var_0 );
    var_7.bodymodel.bodymodelnormal = var_8[var_13];
    var_7.bodymodel.bodymodelfade = var_9[var_13];
    var_7.bodymodel setmodel( var_7.bodymodel.bodymodelnormal );
    var_7.bodymodel.angles = var_1;
    var_7.ropemodel = spawn( "script_model", var_0 );
    var_7.ropemodel setmodel( "npc_gen_tarp_rope" );
    var_7.ropemodel.angles = var_1;
    var_7.ropeanims = var_12[var_13];

    switch ( var_2 _id_45D0( "hostageAnimationSet" ) )
    {
        case 0:
            var_7._id_0EAB = var_3;
            break;
        case 1:
            var_7._id_0EAB = var_4;
            break;
        case 2:
            var_7._id_0EAB = var_5;
            break;
        case 3:
            var_7._id_0EAB = common_scripts\utility::random( var_6 );
            break;
        default:
            var_7._id_0EAB = var_3;
            break;
    }

    var_7.bodymodel _meth_8276( var_7._id_0EAB[0] );
    var_7.ropemodel _meth_8276( var_7.ropeanims[0] );
    var_7.gamestate = "IDLE";
    var_7 thread animatedhostageupdate();
    var_7.bodymodel thread hostagenotetracks();
    var_7.bodymodel thread hostagehidedurringvignette();
    var_7 thread syncanimationdelay();
    return var_7;
}

syncanimationdelay()
{
    wait 5;
    self notify( "hostage_update", "IDLE" );
}

animatedhostageupdate()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "deleted" );

    for (;;)
    {
        self waittill( "hostage_update", var_0 );

        if ( isdefined( var_0 ) && var_0 != self.gamestate )
            self.gamestate = var_0;

        self.bodymodel _meth_84CA( 1 );

        switch ( self.gamestate )
        {
            case "IDLE":
                self.bodymodel _meth_8276( self._id_0EAB[0] );
                self.ropemodel _meth_8276( self.ropeanims[0] );
                break;
            case "INTERACT":
                self.bodymodel _meth_8276( self._id_0EAB[1], "hostage_notetrack" );
                self.ropemodel _meth_8276( self.ropeanims[1] );
                break;
            case "RELEASE":
                self.bodymodel notify( "stop_notetracks" );
                self.bodymodel _meth_8276( self._id_0EAB[2] );
                self.ropemodel _meth_8276( self.ropeanims[2] );
                wait 4;
                self.bodymodel setmodel( self.bodymodel.bodymodelfade );
                self.bodymodel _meth_8450( 1.0, 0.0, 0.5 );
                wait 1;
                self.bodymodel delete();
                break;
        }
    }
}

hostagenotetracks()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "deleted" );
    self endon( "stop_notetracks" );

    for (;;)
    {
        self waittill( "hostage_notetrack", var_0 );
        var_1 = getsubstr( self.model, 23, 24 );

        if ( var_0 == "struggle" )
        {
            switch ( var_1 )
            {
                case "f":
                    _id_04F3::_id_79CF( "ob1_struggle_female", self, "j_head" );
                    break;
                case "m":
                    _id_04F3::_id_79CF( "ob1_struggle_male", self, "j_head" );
                    break;
            }
        }
    }
}

hostagehidedurringvignette()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "deleted" );

    for (;;)
    {
        level waittill( "axis_vingnette_start" );
        _id_0502::_id_7997();
        level waittill( "axis_vingnette_end" );
        _id_0502::_id_79C6();
    }
}

_id_651D( var_0 )
{
    var_1 = 10;
    _id_6934( var_0 );
    self._id_6940 = ::_id_651C;
    var_2 = common_scripts\utility::_id_46B7( var_0.script_exploder, "script_linkname" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        var_5._id_651B = 1;
        var_6 = int( var_5._id_81E1 );
        var_3[var_6] = var_5;
    }

    var_8 = [];

    for ( var_9 = 0; var_9 < var_1; var_9++ )
    {
        if ( isdefined( var_3[var_9] ) )
            var_8[var_8.size] = var_3[var_9];
    }

    var_11 = [];

    for ( var_12 = 1; var_12 <= var_8.size; var_12++ )
        var_11[var_11.size] = var_12;

    if ( isdefined( var_0._id_8140 ) )
        var_13 = int( _func_0AF( var_0._id_8140, var_8.size ) );
    else
        var_13 = 1;

    _id_6965( "completionQuota", var_13, var_11 );
    _id_6966( "centerObjectiveName", "" );
    self._id_94CE = var_8;
    thread _id_651E( var_8 );
}

_id_651C()
{
    if ( !isdefined( self._id_94CE ) )
        return undefined;

    var_0 = _id_45D0( "centerObjectiveName" );
    var_1 = undefined;

    if ( var_0 != "" )
    {
        foreach ( var_3 in self._id_94CE )
        {
            if ( var_3.targetname == var_0 )
            {
                var_1 = var_3;
                break;
            }
        }

        if ( !isdefined( var_1 ) )
            var_1 = common_scripts\utility::random( self._id_94CE );
    }
    else
        var_1 = common_scripts\utility::random( self._id_94CE );

    return var_1 [[ var_1._id_6940 ]]();
}

_id_651E( var_0 )
{
    _id_6983( self.targetname );

    for ( var_1 = var_0.size - 1; var_1 >= 0; var_1-- )
    {
        var_2 = var_0[var_1];
        var_2._id_6E78 = self._id_695A;
        _id_6972( var_2._id_695A );
    }

    _id_651F( var_0 );
    waitframe();
    _id_6935( self._id_695A );
    waitframe();

    for ( var_1 = var_0.size - 1; var_1 >= 0; var_1-- )
    {
        var_2 = var_0[var_1];

        if ( !_id_5761( var_2._id_695A ) )
            _id_6935( var_2._id_695A );
    }
}

_id_651F( var_0 )
{
    level endon( _id_6937( self._id_695A ) );

    for (;;)
    {
        level waittill( "objectiveComplete" );
        var_1 = 0;

        foreach ( var_3 in var_0 )
        {
            if ( _id_5761( var_3._id_695A ) )
                var_1++;
        }

        if ( var_1 >= _id_45D0( "completionQuota" ) )
            break;
    }
}

_id_3FCD( var_0 )
{
    _func_181( self._id_698A, var_0 );
    _func_181( self._id_698B, var_0 );
    _func_181( self._id_698C, var_0 );

    if ( isdefined( self._id_6996 ) )
    {
        self._id_6996["allies"] _meth_80C0( var_0 );
        self._id_6996["axis"] _meth_80C0( var_0 );
        self._id_6996["broadcaster"] _meth_80C0( var_0 );
    }
}

_id_860A( var_0, var_1 )
{
    _id_860D( var_0 );
}

_id_860B( var_0, var_1 )
{
    _id_860C( var_0, var_1 );
}

_id_860C( var_0, var_1 )
{
    _id_04D1::_id_860A( "friendly", var_0 );
    _id_04D1::_id_860A( "enemy", var_1 );
}

_id_860D( var_0 )
{
    _id_04D1::_id_860A( "friendly", var_0, 1 );
    _id_04D1::_id_860A( "enemy", var_0, 1 );
}

_id_0990( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 )
{
    if ( isdefined( var_12 ) && isdefined( var_13 ) )
        _id_04FA::_id_0986( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 );
    else
        _id_04FA::_id_0934( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_14 );
}

_id_7CCA()
{
    _id_04FA::_id_7C95();
}

_id_8614( var_0, var_1 )
{
    _id_04FA::_id_6F1A( var_0, var_1 );
}

_id_4B4D()
{
    return _id_04FA::_id_50AC();
}

_id_8615( var_0, var_1, var_2, var_3 )
{
    _id_04FA::_id_6F1C( var_0, var_1, var_2, var_3 );
}

_id_8617( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    _id_04FA::_id_7DFB( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
}

_id_8613( var_0 )
{
    _id_04FA::_id_84E6( var_0 );
}

_id_8616( var_0 )
{
    _id_04FA::_id_7D38( var_0 );
}

_id_8619( var_0 )
{
    _id_04FA::_id_50AD( var_0 );
}

_id_8618( var_0, var_1, var_2 )
{
    _id_04FA::_id_5DC1( var_0, var_1, var_2 );
}

_id_064D( var_0, var_1 )
{
    self notify( "_hide3DIcons" );
    self endon( "_hide3DIcons" );
    self endon( "image_timer_removed" );

    foreach ( var_3 in level.players )
    {
        if ( !isdefined( var_1 ) || var_3.team == var_1 )
        {
            var_0 _meth_86A7( var_3, 0 );
            continue;
        }

        var_0 _meth_86A7( var_3, 1 );
    }

    for (;;)
    {
        level waittill( "connected", var_3 );

        if ( !isdefined( var_1 ) || isdefined( var_3.team ) && var_3.team == var_1 )
            var_0 _meth_86A7( var_3, 0 );
    }
}

_id_071A( var_0 )
{
    self notify( "_hide3DIcons" );

    foreach ( var_2 in level.players )
        var_0 _meth_86A7( var_2, 1 );
}

_id_860F( var_0 )
{
    if ( !_id_04FA::_id_50AC() )
        return;

    thread _id_064D( self._id_50A9 );

    if ( common_scripts\utility::_id_562E( var_0 ) )
    {
        self._id_50A9._id_500F _id_0502::_id_8C20();
        self._id_50A9._id_500F _meth_805C();
    }
}

_id_8610( var_0, var_1 )
{
    if ( !_id_04FA::_id_50AC() )
        return;

    self._id_50A9 _meth_86A7( var_0, 0 );

    if ( common_scripts\utility::_id_562E( var_1 ) )
        self._id_50A9._id_500F _meth_8006( var_0 );
}

set3diconsshowtoplayer( var_0, var_1 )
{
    if ( !_id_04FA::_id_50AC() )
        return;

    self._id_50A9 _meth_86A7( var_0, 1 );

    if ( common_scripts\utility::_id_562E( var_1 ) )
        self._id_50A9._id_500F _meth_8005( var_0 );
}

_id_8612( var_0, var_1 )
{
    if ( !_id_04FA::_id_50AC() )
        return;

    thread _id_064D( self._id_50A9, maps\mp\_utility::getotherteam( var_0 ) );

    if ( common_scripts\utility::_id_562E( var_1 ) )
        self._id_50A9._id_500F thread _id_0502::_id_8C21( var_0 );
}

_id_8611( var_0 )
{
    if ( !_id_04FA::_id_50AC() )
        return;

    _id_071A( self._id_50A9 );

    if ( common_scripts\utility::_id_562E( var_0 ) )
        self._id_50A9._id_500F _id_0502::_id_8C20();
}

_id_8CFD( var_0 )
{
    _id_04FA::_id_1130( var_0, 1 );
}

_id_A088( var_0 )
{
    _id_04FA::_id_1130( var_0, 0 );
}

_id_27DE( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4.type = "compassObject";
    var_4._id_28D4 = var_2;
    var_4._id_6DB2 = var_1;
    var_4._id_9DC4 = "none";
    var_4._id_37D8 = var_0;

    if ( !isdefined( var_3 ) )
        var_3 = ( 0, 0, 0 );

    var_4._id_6A1D = var_3;
    var_4._id_2562 = [];
    var_4._id_698A = _id_04D1::_id_45A9();
    var_4._id_698B = _id_04D1::_id_45A9();
    var_4._id_698C = _id_04D1::_id_45A9();
    _func_1CE( var_4._id_698A, "invisible", var_4._id_28D4 );
    _func_1CE( var_4._id_698B, "invisible", var_4._id_28D4 );
    _func_1CE( var_4._id_698C, "invisible", var_4._id_28D4 );
    _func_183( var_4._id_698A, "allies" );
    _func_183( var_4._id_698B, "axis" );
    _func_29F( var_4._id_698C );
    var_4._id_5412 = "none";
    var_4._id_59DD = 0;
    var_4._id_AA8A = [];
    var_4._id_AA89 = [];
    var_4._id_A560 = "none";
    return var_4;
}

_id_4B7C( var_0 )
{
    return isdefined( var_0._id_982D["objective_icon"] ) && var_0._id_982D["objective_icon"].size;
}

_id_45CE( var_0 )
{
    if ( !_id_4B7C( var_0 ) )
        return ( 0, 0, 0 );

    return var_0._id_982D["objective_icon"][0].origin - var_0.origin;
}

_id_6939( var_0 )
{
    var_1 = maps\mp\gametypes\_hud_util::_id_2829( "default", 1.0 );
    var_1 _id_6970( 15, var_0 );
    return var_1;
}

_id_6938( var_0 )
{
    var_1 = maps\mp\gametypes\_hud_util::_id_2828( ( 1, 1, 1 ), 150, 15 );
    var_1 _id_6970( 20, var_0 );
    return var_1;
}

_id_6970( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    self._id_6944 = var_0;
    level._id_79AE._id_6948[level._id_79AE._id_6948.size] = self;
    level._id_79AE thread _id_068D( self, var_0, var_1 );
    level._id_79AE thread _id_068C( self );
}

_id_068D( var_0, var_1, var_2 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_3 = 175;

        for ( var_4 = 0; var_4 < self._id_6948.size; var_4++ )
        {
            var_5 = self._id_6948[var_4];

            if ( var_5 == var_0 )
                break;

            var_3 = var_3 + var_5._id_6944;
        }

        var_0 maps\mp\gametypes\_hud_util::setpoint( "LEFTTOP", undefined, 15 + var_2, var_3 );
        var_0 waittill( "updateSetPoint" );
    }
}

_id_068C( var_0 )
{
    var_0 waittill( "death" );
    var_1 = [];
    var_2 = 0;

    for ( var_3 = 0; var_3 < self._id_6948.size; var_3++ )
    {
        var_4 = self._id_6948[var_3];

        if ( var_4 == var_0 )
        {
            var_2 = 1;
            continue;
        }

        if ( var_2 )
            var_4 notify( "updateSetPoint" );

        var_1[var_1.size] = var_4;
    }

    self._id_6948 = var_1;
}

_id_A0E4( var_0, var_1 )
{
    var_2 = 1;

    if ( var_1 > 0.5 )
        var_2 = 1 - 2 * ( var_1 - 0.5 );

    var_3 = 1;

    if ( var_1 < 0.5 )
        var_3 = var_1 / 0.5;

    var_4 = 0;
    var_0 maps\mp\gametypes\_hud_util::_id_A0E3( var_1 );
    var_0._id_1586.color = ( var_2, var_3, var_4 );
}

_id_A177( var_0, var_1 )
{
    var_2 = int( var_1 * 100 );
    var_0 setvalue( var_2 );
}

_id_694B()
{
    return common_scripts\utility::_id_562E( level._id_79AF[self._id_0165] );
}

_id_09C2( var_0, var_1 )
{
    var_0._id_59E8[var_0._id_59E8.size] = var_1;
}

_id_7CE4( var_0, var_1 )
{
    var_0._id_59E8 = common_scripts\utility::_id_0F93( var_0._id_59E8, var_1 );
}

_id_2810( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_2006 = var_0;
    var_1._id_866E = ::_id_866E;
    var_1._id_6BC2 = ::_id_2DD1;
    _id_7DFD( var_0 );
    var_0._id_2011 = 1;
    var_0._id_2012 = "objective_resupply_death";
    var_1._id_79AD = self;
    return var_1;
}

_id_2DD1()
{
    if ( isdefined( self._id_2006 ) )
    {
        var_0 = self._id_2006;
        var_0._id_2016 = undefined;
        var_0._id_2011 = 0;
        var_0._id_2012 = undefined;
        _id_7DFE( var_0 );
    }

    foreach ( var_2 in self._id_79AD._id_2DAA )
        self._id_79AD _id_7CE4( var_2, self );
}

_id_533E()
{
    level._id_79AE._id_6CCF = [];
    _id_79BB();
}

_id_79B1( var_0 )
{
    _id_79BB();

    if ( _id_79B7() )
        level._id_79AE._id_6CCF[var_0] = level._id_79AE._id_6CD2 + _id_79BA();
    else
        level._id_79AE._id_6CCF[var_0] = gettime();

    level._id_79AE._id_6CCF[var_0] = level._id_79AE._id_6CCF[var_0] + _id_4642() * 1000;
}

_id_79B2( var_0 )
{
    thread _id_79B4( var_0 );
}

_id_79B4( var_0 )
{
    self endon( "raidOvertimeEnableHoldEnd_" + var_0 );
    level endon( "raidOvertimeEnableHoldEnd_" + var_0 );

    for (;;)
    {
        _id_6981( var_0 );
        waitframe();
    }
}

_id_79B3( var_0 )
{
    self notify( "raidOvertimeEnableHoldEnd_" + var_0 );
}

_id_79B7()
{
    var_0 = _id_79B8();
    return var_0 >= _id_79BA();
}

_id_79B8()
{
    if ( isdefined( level._id_79AE._id_6CD2 ) )
        return gettime() - level._id_79AE._id_6CD2;

    return 0;
}

_id_79B9()
{
    return 180.0;
}

_id_79BA()
{
    return int( _id_79B9() * 1000 );
}

_id_79BB()
{
    var_0 = _id_79B8();
    var_1 = var_0 / 1000;
    var_2 = [ 5.0, 4.0, 3.0, 2.0, 1.0 ];

    if ( isdefined( self._id_6967 ) && isdefined( self._id_6967["OvertimeDurationArray"] ) )
    {
        var_2 = _id_45D0( "OvertimeDurationArray" );

        if ( !_func_0C0( var_2 ) && var_2.size != 5 )
            var_2 = [ 5.0, 4.0, 3.0, 2.0, 1.0 ];
    }

    if ( var_1 < 60.0 || _id_79B7() )
        var_3 = var_2[0];
    else if ( var_1 < 70.0 )
        var_3 = var_2[1];
    else if ( var_1 < 80.0 )
        var_3 = var_2[2];
    else if ( var_1 < 90.0 )
        var_3 = var_2[3];
    else
        var_3 = var_2[4];

    level._id_79AE._id_6CD0 = var_3;
}

_id_4642()
{
    return level._id_79AE._id_6CD0;
}

_id_4645()
{
    var_0 = gettime();

    foreach ( var_3, var_2 in level._id_79AE._id_6CCF )
    {
        if ( var_2 > var_0 )
            var_0 = var_2;
    }

    return int( var_0 );
}

_id_4644()
{
    var_0 = _id_4645();
    var_0 = ( var_0 - gettime() ) / 1000;

    if ( var_0 <= 0 )
        var_0 = 0;

    return var_0;
}

_id_4643()
{
    var_0 = _id_4645();
    var_0 = var_0 - gettime();

    if ( var_0 <= 0 )
        var_0 = 0;

    return var_0;
}

_id_79B0()
{
    var_0 = _id_4644();

    if ( var_0 <= 0 )
        return 0;

    _id_79B1( "minOvertime" );
    level._id_99F5 = 1;
    level._id_79AE._id_6CD2 = gettime();
    level notify( "start_overtime" );
    level thread _id_79B5();

    while ( maps\mp\gametypes\_gamelogic::_id_46E5() <= 0 && _id_4644() > 0 )
        waitframe();

    level notify( "stop_overtime" );
    _func_032( "ui_war_overtime_starttime", 0 );
    _func_032( "ui_war_overtime_endtime", 0 );
    _func_032( "ui_war_overtime_maxed", 0 );
    level._id_99F5 = 0;
    var_1 = maps\mp\gametypes\_gamelogic::_id_46E5() > 0;

    if ( var_1 && level._id_79C2._id_09DE )
    {
        var_2 = gettime() - level._id_79AE._id_6CD2;
        var_2 = var_2 / 1000;
        var_2 = var_2 / 60;
        maps\mp\gametypes\raid::_id_09DB( var_2 );
    }

    level._id_79AE._id_6CD2 = undefined;
    _id_79BB();
    return maps\mp\gametypes\_gamelogic::_id_46E5() > 0;
}

_id_79B5()
{
    _id_79B6();
}

_id_79B6()
{
    level endon( "stop_overtime" );

    for (;;)
    {
        waittillframeend;
        var_0 = _id_4644();
        var_1 = _id_4645();
        var_2 = clamp( var_0 / _id_4642(), 0.0, 1.0 );

        if ( var_2 != 1 )
        {
            var_3 = _id_4643();
            _func_032( "ui_war_overtime_starttime", var_1 - int( _id_4642() * 1000 ) );
            _func_032( "ui_war_overtime_endtime", var_1 );
            _func_032( "ui_war_overtime_maxed", _id_79B7() );
        }
        else
        {
            _func_032( "ui_war_overtime_starttime", 1 );
            _func_032( "ui_war_overtime_endtime", 0 );
            _func_032( "ui_war_overtime_maxed", 0 );
        }

        waitframe();
    }
}

raidovertimeisactive()
{
    return maps\mp\gametypes\_gamelogic::_id_46E5() <= 0 && _id_4644() > 0;
}

_id_3838()
{
    var_0 = _id_6939();
    var_0.label = &"RAIDS_ESCORT_BAR";
    var_1 = _id_6938();
    var_2 = [];

    foreach ( var_4 in self._id_21DB )
    {
        var_5 = maps\mp\gametypes\_hud_util::_id_282A( "white", 1, 15 );
        var_5 maps\mp\gametypes\_hud_util::setparent( var_1 );
        var_6 = var_4._id_6EDA / self._id_6EDA;
        var_7 = var_1._id_01D2 * var_6;
        var_5 maps\mp\gametypes\_hud_util::setpoint( "CENTER", "LEFT", var_7, 0 );
        thread _id_3839( var_5, var_4 );
        var_2[var_2.size] = var_5;
    }

    _id_383A( var_1, var_0 );
    wait 1;
    var_1 maps\mp\gametypes\_hud_util::destroyelem();
    var_0 maps\mp\gametypes\_hud_util::destroyelem();

    foreach ( var_10 in var_2 )
        var_10 maps\mp\gametypes\_hud_util::destroyelem();
}

_id_3839( var_0, var_1 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != self._id_A2C8 )
            continue;

        var_3 = 0.1;
        var_4 = var_0._id_01D2;
        var_5 = var_0._id_00BD;
        var_0 scaleovertime( var_3, int( 3 * var_4 ), int( 3 * var_5 ) );
        wait( var_3 );
        var_0 scaleovertime( var_3, int( 2 * var_4 ), var_5 );
        break;
    }
}

_id_383A( var_0, var_1 )
{
    self endon( "end_hud" );
    var_2 = var_0._id_1586.alpha;
    var_3 = var_0.alpha;
    var_4 = var_1.alpha;
    var_5 = 0.25;

    for (;;)
    {
        if ( self._id_664C )
        {
            var_0.alpha = var_5;
            var_0._id_1586.alpha = var_5;
            var_1.alpha = var_5;
        }
        else
        {
            var_0.alpha = var_3;
            var_0._id_1586.alpha = var_2;
            var_1.alpha = var_4;
            var_1.label = &"RAIDS_ESCORT_BAR";
            var_6 = self._id_A2C8._id_36DA;
            var_7 = var_6._id_6EDA;
            var_8 = self._id_A2C8._id_291C;
            var_9 = var_8._id_6EDA;

            if ( var_8._id_6968 )
            {
                var_10 = _id_3851( var_8 );
                var_9 = var_9 + _func_0E1( self._id_A2C8.origin, var_10 );
            }

            var_11 = clamp( var_9 / var_7, 0, 1 );
            _id_A177( var_1, var_11 );
            _id_A0E4( var_0, var_11 );
        }

        waitframe();
    }
}

_id_1FB7( var_0 )
{
    var_1 = _id_6939();
    var_1.label = &"RAIDS_CAPTURE_BAR";
    var_2 = _id_6938();
    var_3 = undefined;
    var_4 = undefined;
    var_5 = _id_45D0( "allowReversal" );

    if ( var_5 )
    {
        var_3 = maps\mp\gametypes\_hud_util::_id_282A( "white", 3, 15 );
        var_3 maps\mp\gametypes\_hud_util::setpoint( "LEFTTOP", undefined, 65, 190 );
        var_4 = maps\mp\gametypes\_hud_util::_id_282A( "white", 3, 15 );
        var_4 maps\mp\gametypes\_hud_util::setpoint( "LEFTTOP", undefined, 115, 190 );
    }

    _id_1FB8( var_2, var_1 );
    var_0 _id_04FA::_id_7C95();
    var_2 maps\mp\gametypes\_hud_util::destroyelem();
    var_1 maps\mp\gametypes\_hud_util::destroyelem();

    if ( var_5 )
    {
        var_3 maps\mp\gametypes\_hud_util::destroyelem();
        var_4 maps\mp\gametypes\_hud_util::destroyelem();
    }
}

_id_1FB8( var_0, var_1 )
{
    self endon( "end_hud" );

    for (;;)
    {
        var_2 = clamp( self._id_1FBA._id_28D5 / self._id_1FBA._id_A23F, 0, 1 );
        _id_A177( var_1, var_2 );
        _id_A0E4( var_0, var_2 );
        waitframe();
    }
}

_id_1D48( var_0, var_1 )
{
    var_2 = _id_6939();
    var_2.label = &"RAIDS_BUILD_BAR";
    var_3 = _id_6938();
    var_4 = undefined;
    var_5 = undefined;

    if ( var_0 > 0.0 )
    {
        var_4 = maps\mp\gametypes\_hud_util::_id_282A( "white", 1, 15 );
        var_4.x = var_3._id_01D2 * var_0 + var_3.x;
        var_4.y = var_3.y;
    }

    if ( var_1 < 1.0 )
    {
        var_5 = maps\mp\gametypes\_hud_util::_id_282A( "white", 1, 15 );
        var_5.x = var_3._id_01D2 * var_1 + var_3.x;
        var_5.y = var_3.y;
    }

    _id_1D4A( var_3, var_2, var_0, var_1 );

    if ( isdefined( var_5 ) )
        var_5 thread _id_1D49();

    var_3 maps\mp\gametypes\_hud_util::destroyelem();
    var_2 maps\mp\gametypes\_hud_util::destroyelem();

    if ( isdefined( var_4 ) )
        var_4 maps\mp\gametypes\_hud_util::destroyelem();

    waittillframeend;
    self._id_601F _id_04FA::_id_7C95();
}

_id_1D49()
{
    var_0 = 0.5;
    var_1 = self._id_01D2;
    var_2 = self._id_00BD;
    self fadeovertime( var_0 );
    self.alpha = 0.0;
    self scaleovertime( var_0, int( 3 * var_1 ), int( 3 * var_2 ) );
    self _meth_8080( var_0 );
    self.x = self.x - self._id_01D2;
    self.y = self.y - self._id_00BD;
    wait( var_0 );
    maps\mp\gametypes\_hud_util::destroyelem();
}

_id_1D4A( var_0, var_1, var_2, var_3 )
{
    self endon( "end_hud" );

    for (;;)
    {
        var_4 = clamp( self._id_601F._id_28D5 / self._id_601F._id_A23F, 0, 1 );
        var_4 = var_2 + ( var_3 - var_2 ) * var_4;
        _id_A177( var_1, var_4 );
        _id_A0E4( var_0, var_4 );
        waitframe();
    }
}

_id_18EF( var_0 )
{
    var_1 = _id_6939();
    var_2 = _id_6938();
    var_3 = _id_45D0( "fuseTime" );
    var_0 _id_04FA::_id_0934( var_0._id_28D4 + var_0._id_6A1D, undefined, undefined, var_3 * 1000, 8, 0, undefined, undefined, undefined, 1 );
    _id_18F1( var_2, var_1, var_0 );
    var_1 maps\mp\gametypes\_hud_util::destroyelem();
    var_2 maps\mp\gametypes\_hud_util::destroyelem();
    var_0 _id_04FA::_id_7C95();
}

_id_18F1( var_0, var_1, var_2 )
{
    self endon( "end_hud" );

    for (;;)
    {
        var_1.label = &"RAIDS_BOMB_NOT_PLANTED_BAR";
        var_1 settext( "" );
        _id_A0E4( var_0, 0.0 );
        self waittill( "bomb_planted" );
        var_2 _id_04FA::_id_7DFB( "bomb", 9 );
        _id_18F0( var_0, var_1 );
        var_2 _id_04FA::_id_7D38( 8 );
    }
}

_id_18F0( var_0, var_1 )
{
    self endon( "bomb_defused" );
    self endon( "bomb_explode" );
    var_2 = _id_45D0( "fuseTime" );
    var_1.label = &"RAIDS_BOMB_PLANTED_BAR";
    var_1 settimer( var_2 );
    var_3 = var_2 * 1000;
    var_4 = gettime() + var_3;

    for (;;)
    {
        var_5 = clamp( 1.0 - ( var_4 - gettime() ) / var_3, 0, 1 );
        _id_A0E4( var_0, var_5 );
        waitframe();
    }
}
