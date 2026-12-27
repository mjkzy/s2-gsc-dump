// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_84F8();

    if ( level._id_01D4 && getdvar( "2695" ) != "true" )
        xbox_optimizations();
}

_id_84F8()
{
    setdvar( "2973", 0 );
    setdvar( "2664", 1 );
    setdvar( "5153", 1 );
}

xbox_optimizations()
{
    setdvar( "5153", 0 );
}
