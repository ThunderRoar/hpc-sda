help([[GCC 12]])
whatis("Name: gcc")
whatis("Version: 12")

family("compiler")

local root = "/opt/lmod/software/gcc/12"
prepend_path("PATH", pathJoin(root, "bin"))
setenv("CC",  "gcc")
setenv("CXX", "g++")
setenv("FC",  "gfortran")
setenv("F77", "gfortran")
