// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function c = %DBLDBL_s_DBLDBL ( a , b )
    // Subtract a double-double to a double-double
    //
    // Calling Sequence
    // ddc = dda - ddb
    //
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

    dda(1)= a.high
    dda(2)= a.low
    ddb(1)= -b.high
    ddb(2)= -b.low
    ddc = dbldbl_ddadd ( dda, ddb )
    c = dbldbl_new(ddc(1),ddc(2))
endfunction


