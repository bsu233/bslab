#!/bin/bash
cat>1.in<<EOD
parm /home/sichao/project/CVB3-VP4/VP4-MYR-opt/output/nc/VP4_MYR.parm7 [realparm]
parm /home/sichao/project/CVB3-VP4/VP4-MYR-opt/input/step3_input.pdb [refparm]
trajin /home/sichao/project/CVB3-VP4/VP4-MYR-opt/output/nc/VP4_MYR.nc 101 500 parm [realparm]
reference /home/sichao/project/CVB3-VP4/VP4-MYR-opt/input/step3_input.pdb parm [refparm] [refff]
rms :1-68&!@H= ref [refff] :1-68&!@H= #out RMSD_VP4_MYR1.dat 
atomicfluct out RMSF_VP4_MYR1.dat :1-68&!@H= byres
radgyr :1-68&!@H= out RoG_VP4_MYR1.dat nomax
surf  :1-68 out surf_VP4_MYR1.dat
distance  :1&!@H= :68&!@H=  out dis_VP4_MYR1.dat
run
EOD
cpptraj -i 1.in
rm 1.in
