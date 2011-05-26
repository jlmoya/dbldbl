// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function c = %DBLDBL_a_DBLDBL ( a , b )
    // Adds a double-double to a double-double
    //
    // Calling Sequence
    // c = a + b
    //
    //
    // Bibliography
    //  "Design, Implementation and Testing of Extended and Mixed Precision BLAS", Li et al, 2000
    //
    // Authors
    // Copyright (C) 2011 - Michael Baudin

    dda(1)= a.high
    dda(2)= a.low
    ddb(1)= b.high
    ddb(2)= b.low
    ddc = doubledouble_add ( dda, ddb )
    c = compdiv_doubledouble(ddc(1),ddc(2))
endfunction

function ddc = doubledouble_add ( dda, ddb )
    // Compute double-double = double-double + double-double
    // (ddc = dda + ddb).
    // dda(1) represents high-order word, dda(2) represents low-order word. */
    // Add two high-order words. */
    s1 = dda(1) + ddb(1);
    bv = s1 - dda(1);
    s2 = ((ddb(1) - bv) + (dda(1) - (s1 - bv)));
    // Add two low-order words. */
    t1 = dda(2) + ddb(2);
    bv = t1 - dda(2);
    t2 = ((ddb(2) - bv) + (dda(2) - (t1 - bv)));
    s2 = s2 + t1;
    // Renormalize (s1, s2) to (t1, s2) */
    t1 = s1 + s2;
    s2 = s2 - (t1 - s1);
    t2 = t2 + s2;
    // Renormalize (t1, t2) */
    ddc(1) = t1 + t2;
    ddc(2) = t2 - (ddc(1) - t1);
endfunction

