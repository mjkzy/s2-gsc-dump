// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

init()
{
    level._id_3403["neutral"]["stand"]["idle"] = %s2_casual_idle;
    level._id_3403["neutral"]["stand"]["run"] = %unarmed_scared_run;
    level._id_3403["neutral"]["stand"]["death"] = %exposed_death;
    _id_02AF::_id_52C2();
}
