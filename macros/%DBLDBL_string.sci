// Copyright (C) 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt





//
// %DBLDBL_string --
//   Returns the string containing the double-double
//
function str = %DBLDBL_string ( this )
  str = []
  k = 1
  str(k) = msprintf("Double-double:")
  k = k + 1
  str(k) = msprintf("==============")
  k = k + 1
  str(k) = msprintf("High: %s\n", _tostring(this.high))
  k = k + 1
  str(k) = msprintf("Low: %s\n", _tostring(this.low))
  k = k + 1
endfunction

function s = _tostring ( x )
  if ( x==[] ) then
    s = "[]"
  else
    n = size ( x , "*" )
    if ( n == 1 ) then
      s = string(x)
    else
      s = "["+strcat(string(x)," ")+"]"
    end
  end
endfunction


