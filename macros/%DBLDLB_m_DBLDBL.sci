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
    ddc = doubledouble_mul ( dda, ddb )
    c = compdiv_doubledouble(ddc(1),ddc(2))
endfunction

function ddc = doubledouble_mul( dda,  ddb)
// Compute double-double = double-double * double (ddc = dda * db). */
split = 2^27 + 1;
// Split dda[0] and db into two parts with at most 26 bits each,
// using the Dekker-Veltkamp method. */
con = dda[0] * split;
a11 = con - dda[0];
a11 = con - a11;
a21 = dda[0] - a11;
con = db * split;
b1 = con - db;
b1 = con - b1;
b2 = db - b1;
// Compute dda[0] * db using Dekker’s method. */
c11 = dda[0] * db;
c21 = (((a11 * b1 - c11) + a11 * b2) + a21 * b1) + a21 * b2;
c2 = dda[1] * db;
// Compute (c11, c21) + c2. */
t1 = c11 + c2;
t2 = (c2 - (t1 - c11)) + c21;
// Renormalize (t1, t2) */
ddc[0] = t1 + t2;
ddc[1] = t2 - (ddc[0] - t1);
endfunction

