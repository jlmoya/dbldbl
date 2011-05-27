// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function a = dbldbl_angle ( ddx , ddy )
    // Computes the angle at point (x,y).
    //
    // Calling Sequence
    // a = dbldbl_angle(x,y)
    //
    // Parameters
    // x : a double-double, the first point
    // y : a double-double, the second point
    // a : a double-double, the angle
    //
    // Description
    //   This computes the DD angle A subtended by the DD pair (X, Y) considered as
    //   a point in the x-y plane.  This is more useful than an arctan or arcsin
    //   routine, since it places the result correctly in the full circle, i.e.
    //   -Pi < A <= Pi.
    //
    // Examples
    // x = dbldbl_new ( 3 )
    // y = dbldbl_new ( 2 )
    // a = dbldbl_angle ( x , y )
    //
    // Bibliography
    //  "Design, Implementation and Testing of Extended and Mixed Precision BLAS", Li et al, 2000
    //  "A Fortran-90 double-double precision library", David Bailey, http://www.nersc.gov/∼dhbailey/mpdist/mpdist.html.
    //
    // Authors
    // Copyright (C) 2011 - Michael Baudin

    // Load Internals lib if it's not already loaded
    // =========================================================================
    if ~ exists("dbldblinternalslib") then
        path = dbldbl_getpath (  )
        load(fullfile(path,"macros","internals","lib"));
    end

    [lhs,rhs]=argn()
    apifun_checkrhs ( "dbldbl_angle" , rhs , 2:2 )
    apifun_checklhs ( "dbldbl_angle" , lhs , 0:1 )
    //
    // Check type
    apifun_checktype ( "dbldbl_angle" , ddx , "x" , 1 , "DBLDBL" )
    apifun_checktype ( "dbldbl_angle" , ddy , "y" , 2 , "DBLDBL" )
    //
    ddx = [x.high;x.low]
    ddy = [y.high;y.low]
    dda = dbldbl_ddangle ( ddx, ddy )
    a = dbldbl_new(dda(1),dda(2))
endfunction

