// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt


function b = dbldbl_ddoutc ( a )
    //   Converts the DD number A into character form in the string array B(1:40).
    //   The format is analogous to the Fortran E format.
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

    //   This routine is called by DDOUT, but it may be directly called by the user
    //   if desired for custom output.

    ln = 40
    digits = ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9"]

    f = [10; 0]

    ib = zeros(1,ln)

    //   Determine exact power of ten for exponent.

    if (a(1) <> 0) then
        t1 = log10 (abs (a(1)))
        if (t1 >= 0) then
            nx = int(t1)
        else
            nx = int(t1 - 1)
        end
        s0 = dbldbl_ddnpwr (f, nx)
        s1 = dbldbl_dddivdd (a, s0)
        if (s1(1) < 0) then
            s1 = - s1
        end

        //   If we didn't quite get it exactly right, multiply or divide by 10 to fix.
        
        i = 0
        // 100 continue
        while ( %t )

            i = i + 1
            if (s1(1) < 1) then
                nx = nx - 1
                s0 = dbldbl_ddmuld (s1, 10)
                s1 = s0
                if (i <= 3) then
                    // goto 100
                    continue
                else
                    break
                end
            elseif (s1(1) >= 10) then
                nx = nx + 1
                s0 = dbldbl_dddivd (s1, 10)
                s1 = s0
                // goto 100
                continue
            else
                break
            end
        end
    else
        nx = 0
        s1 = [0; 0]
    end

    //   Compute digits.

    for i = 1: ln - 8
        ii = floor(s1(1))
        ib(i) = ii
        f(1) = ii
        s0 = dbldbl_ddsub (s1, f )
        s1 = dbldbl_ddmuld (s0, 10 )
    end

    //   Fix negative digits.
    for i = ln - 8: -1 : 2
        if (ib(i) < 0) then
            ib(i) = ib(i) + 10
            ib(i-1) = ib(i-1) - 1
        end
    end

    if (ib(1) < 0) then
        error(msprintf("%s: Negative leading digit.","dbldbl_ddoutc"))
    end

    //   Round.

    if (ib(ln-8) >= 5) then
        ib(ln-9) = ib(ln-9) + 1

        for i = ln - 9: -1: 2
            if (ib(i) == 10) then
                ib(i) = 0
                ib(i-1) = ib(i-1) + 1
            end
        end

        if (ib(1) == 10) then
            ib(1) = 1
            nx = nx + 1
        end
    end

    //   Insert digit characters in ib.

    b(1) = ' '
    b(2) = ' '
    if (a(1) >= 0) then
        b(3) = ' '
    else
        b(3) = '-'
    end
    ii = floor(ib(1))
    b(4) = digits(ii+1:ii+1)
    b(5) = '.'
    b(ln) = ' '

    for i = 2: ln - 9
        ii = floor(ib(i))
        b(i+4) = digits(ii+1:ii+1)
    end

    //   Insert exponent.

    // 190  continue

    // write (ca, '(i4)') nx
    ca = dbldbl_dddigout (nx, 4)
    b(ln-4) = 'E'
    ii = 0

    for i = 1: 4
        if (ca(i) <> ' ') then
            ii = ii + 1
            b(ln-4+ii) = ca(i)
        end
    end

    for i = ii + 1: 4
        b(ln-4+i) = ' '
    end
    
    // Make one single string
    b = strcat(stripblanks(b),"")
endfunction

function ca = dbldbl_dddigout (a, n)
    digits = ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9"]

    ca = ' '
    is = dbldbl_copysign (1.d0, a)
    d1 = abs (a)

    set_i = %t

    for i = n : -1 : 1
        d2 = floor (d1 / 10.d0)
        k = floor(1.d0 + (d1 - 10.d0 * d2))
        d1 = d2
        ca(i) = digits(k)
        if (d1 == 0.d0) then
            set_i = %f
            break
            //goto 100
        end
    end

    if ( set_i ) then
        i = 0
    end

    // 100 continue

    if (is < 0 & i > 1) then
        ca(i-1) = '-'
    elseif (i == 0 | is < 0 & i == 1) then
        ca = ['*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*' '*']
    end

endfunction

function r = dbldbl_copysign(x,y)
    // Returns r with the magnitude of x and the sign of y.
    //
    // Calling Sequence
    // r = dbldbl_copysign(x,y)
    //
    // Parameters
    // x : a matrix of complex doubles
    // y : a matrix of complex doubles
    // r : a matrix of complex doubles, the magnitude of x and the sign of y.
    //
    // Description
    // If y is positive or negative zero, the sign of r is positive.
    //
    // Examples
    //    x = [-5 -4 0 4 5]
    //    y = [-1 0 1 2 3]
    //    r = dbldbl_copysign(x,y)
    //    expected = [-5 4 0 4 5]
    //
    // Bibliography
    //  ISO/IEC 9899 - Programming languages - C, http://www.open-std.org/jtc1/sc22/wg14/www/docs/n1256.pdf
    //
    // Authors
    // Copyright (C) 2010 - Michael Baudin

    [lhs,rhs]=argn()
    if ( rhs<>2 ) then
        errmsg = sprintf(gettext("%s: Unexpected number of arguments : %d provided while %d to %d are expected."),..
        "dbldbl_copysign",rhs,1,1)
        error(errmsg)
    end
    if ( size(x) <> size(y) ) then
        errmsg = sprintf(gettext("%s: Size of x and y are different."),..
        "dbldbl_copysign")
        error(errmsg)
    end
    r = zeros(x)
    k = find(y<>0)
    r(k) = abs(x(k)).*sign(y(k))
    k = find(y==0)
    r(k) = abs(x(k))
endfunction

