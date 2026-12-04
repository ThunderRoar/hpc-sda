help([[GCC 13]])
whatis("Name: gcc")
whatis("Version: 13")

family("compiler")

local root = "/opt/lmod/software/gcc/13"
prepend_path("PATH", pathJoin(root, "bin"))
setenv("CC",  "gcc")
setenv("CXX", "g++")
setenv("FC",  "gfortran")
setenv("F77", "gfortran")
