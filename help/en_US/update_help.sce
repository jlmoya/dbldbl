// Copyright (C) 2010 - 2011 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

// Updates the .xml files by deleting existing files and 
// creating them again from the .sci with help_from_sci.


//
cwd = get_absolute_file_path("update_help.sce");
mprintf("Working dir = %s\n",cwd);
//
// Generate the library help
mprintf("Updating dbldbl\n");
helpdir = cwd;
funmat = [
  "dbldbl_new"
  "dbldbl_angle"
  "dbldbl_nthroot"
  "dbldbl_todec"
  ];
macrosdir = fullfile(cwd,"..","..","macros");
demosdir = [];
modulename = "dbldbl";
helptbx_helpupdate ( funmat , helpdir , macrosdir , demosdir , modulename , %t );

