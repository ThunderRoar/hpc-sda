help([[GCC 14]])
whatis("Name: gcc")
whatis("Version: 14")

family("compiler")

local root = "/opt/lmod/software/gcc/14"
prepend_path("PATH", pathJoin(root, "bin"))
setenv("CC",  "gcc")
setenv("CXX", "g++")
setenv("FC",  "gfortran")
setenv("F77", "gfortran")
