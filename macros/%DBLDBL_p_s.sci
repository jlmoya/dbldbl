// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function b = %DBLDBL_p_s ( a , n )
    // Returns dda^n
    //
    // Calling Sequence
    // ddb = dda^n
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

    if ( floor(n) <> n ) then
      error(msprintf("%s: n is not integer.","%DBLDBL_p_s"))
    end

    dda(1) = a.high
    dda(2) = a.low
    ddb = dbldbl_ddnpwr ( dda, n )
    b = dbldbl_new(ddb(1),ddb(2))
endfunction


