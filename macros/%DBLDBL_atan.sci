// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function a = %DBLDBL_atan ( varargin )
    // Computes atan
    //
    // Calling Sequence
    // dda = atan(x)
    // dda = atan(y,x)
    //
    //
    // Bibliography
    //  "Design, Implementation and Testing of Extended and Mixed Precision BLAS", Li et al, 2000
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
    if ( rhs == 1 ) then
      x = varargin(1)
      error(msprintf(gettext("%s: Not implemented yet.\n"),"dbldbl_atan"))
    else
      y = varargin(1)
      x = varargin(2)
      a = dbldbl_angle(x,y)
    end
endfunction


