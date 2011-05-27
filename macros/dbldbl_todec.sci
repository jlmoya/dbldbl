// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function b = dbldbl_todec ( a )
    // Convert to decimal
    //
    // Calling Sequence
    // str = dbldbl_todec ( a )
    //
    // Parameters
    // a : a double-double
    // str : a 1-by-1 matrix of strings, the decimal representation of a
    //
    // Description
    //   Converts the DD number A into string form in the string str, with 40 characters.
    //   The format is analogous to the Fortran E format.
    //
    // Examples
    // a = dbldbl_new ( 1.23456789123456789 , 1.2345678912345678e-16 );
    // str = dbldbl_todec ( a )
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
    apifun_checkrhs ( "dbldbl_todec" , rhs , 1:1 )
    apifun_checklhs ( "dbldbl_todec" , lhs , 0:1 )
    //
    // Check type
    apifun_checktype ( "dbldbl_todec" , a , "a" , 1 , "DBLDBL" )
    //
    dda = [a.high;a.low]
    b = dbldbl_ddoutc ( dda )
endfunction

