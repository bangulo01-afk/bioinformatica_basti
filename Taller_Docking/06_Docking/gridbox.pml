load ../04_Receptor/BmorOR4.pdb, receptor

hide everything
show cartoon, receptor
color cyan, receptor
bg_color white

select pocket1, receptor and chain A and resi 97+157+161+164+165+219+222+223+226+227+329+332+333+336

show sticks, pocket1
color orange, pocket1

python
from pymol.cgo import BEGIN, END, LINES, COLOR, VERTEX, LINEWIDTH
from pymol import cmd
from itertools import product

center = [12.2882, -7.1407, -3.0086]
size = [24, 24, 24]

corners = list(product([-1,1], repeat=3))

obj = [LINEWIDTH, 3.0, BEGIN, LINES, COLOR, 0.85, 0.1, 0.1]

for i, a in enumerate(corners):
    for b in corners[i+1:]:
        if sum(x != y for x,y in zip(a,b)) == 1:
            for p in (a,b):
                obj.extend([VERTEX] + [
                    center[k] + p[k]*size[k]/2
                    for k in range(3)
                ])

obj.append(END)
cmd.load_cgo(obj, "GridBox")
python end

orient receptor
zoom all, 3
set ray_shadows, off
set antialias, 2

save ../07_PyMOL/GridBox.pse
png ../08_Figuras/GridBox.png, width=2000, height=1500, dpi=300, ray=1
