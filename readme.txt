Double-Double toolbox

Purpose
-------

The goal of this toolbox is to provide a double-double implementation in 
Scilab.
These floating point numbers have a greater precision (but not a greater range) 
that doubles.

This module allows to run the following script:

z1 = dbldbl_new ( 2 )
z2 = dbldbl_new ( 2 )
z1 + z2
z1 * 3
3 * z1
z1 / 3

See the overview in the help provided with this toolbox.

Features
--------

 * dbldlb_new creates a new double-double number.

TODO
----

 * abs(dd)
 * dd < d, dd <= d, dd == d, dd > d, dd >= d (%DBLDBL_1_s, etc...)
 * d < dd, d <= dd, d == dd, d > dd, d >= dd (%s_1_DBLDBL, etc...)
 * x^y, with non-integer y by exp(x*log(y))

Dependencies
------------

 * This module depends on the apifun module.
 * This module depends on the helptbx module.

Author
------

2011 - Michael Baudin

Licence
-------

This toolbox is distributed under the CeCILL license.

Bibliography
------------
 * "Design, Implementation and Testing of Extended and Mixed Precision BLAS", Li et al, 2000

