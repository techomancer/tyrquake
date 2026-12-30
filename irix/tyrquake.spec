product tyrquake
    id "TyrQuake"
    image gl
        id "OpenGL Renderer"
        version 72
        subsys base default
            id "Base OpenGL"
            replaces tyrquake.gl.base 0 1000000000
            exp tyrquake.gl.base
        endsubsys
    endimage
    image data
        id "Data Files"
        version 72
        subsys base default
            id "Base Data"
            replaces tyrquake.data.base 0 1000000000
            exp tyrquake.data.base
        endsubsys
    endimage
endproduct