// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    setdvar( "r_sunshadowscale", 1 );
    setdvar( "5153", 1 );

    if ( level._id_01D4 && getdvar( "2695" ) != "true" )
        xbox_optimizations();
}

xbox_optimizations()
{
    setdvar( "5153", 0 );
    setdvar( "5156", 1 );
    setdvar( "r_sunshadowscale", 0.7 );
}
