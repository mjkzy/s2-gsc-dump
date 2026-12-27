// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_mountain_dogfight_precache::main();
    maps\createart\mp_mountain_dogfight_art::main();
    maps\mp\mp_mountain_dogfight_fx::main();
    _id_0483::main();
    maps\mp\mp_mountain_dogfight_lighting::main();
    maps\mp\mp_mountain_dogfight_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_mountain_dogfight" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_mountain_dogfight_osp";
    level._id_6C5E = "mp_mountain_dogfight_osp";
    level._id_3445 = "mp_mountain_dogfight_drone";
    level._id_343A = "mp_mountain_dogfight_drone";
    level._id_A853 = "mp_mountain_dogfight_warbird";
    level._id_A852 = "mp_mountain_dogfight_warbird";
    level.dogfighthardboundary = "dogfight_boundary_hard";
    level.dogfightsoftboundary = "dogfight_boundary_soft";
    level.dogfightspawnmin = "dogfight_spawn_min";
    level.dogfightspawnmax = "dogfight_spawn_max";
    level.dogfightformationspawn = "dogfight_formation_spawn";
    level.dogfightusebottomflak = 0;
}
