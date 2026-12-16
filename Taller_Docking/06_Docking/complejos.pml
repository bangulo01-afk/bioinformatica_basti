reinitialize

load ../04_Receptor/BmorOR4.pdb, receptor
load bombykol_best.sdf, bombykol
load bombykal_best.sdf, bombykal

hide everything
bg_color white
set ray_opaque_background, 1
set ray_shadows, 0
set antialias, 2
set orthoscopic, 1

show cartoon, receptor
color palecyan, receptor
set cartoon_transparency, 0.55

select residuos, receptor and chain A and resi 97+157+161+164+165+219+222+223+226+227+329+332+333+336

show sticks, residuos
color gray70, residuos and elem C
color blue, residuos and elem N
color red, residuos and elem O
color yellow, residuos and elem S

set stick_radius, 0.14, receptor

show sticks, bombykol or bombykal
set stick_radius, 0.26, bombykol or bombykal

color forest, bombykol and elem C
color orange, bombykal and elem C
color red, (bombykol or bombykal) and elem O

hide everything, hydro

select importantes, receptor and chain A and resi 165+226+329+337

show sticks, importantes
color gray70, importantes and elem C
color blue, importantes and elem N
color red, importantes and elem O

hide everything, hydro

label importantes and name CA, "%s%s" % (resn,resi)

set label_color, black
set label_size, 18
set label_outline_color, white

orient residuos
zoom (bombykol or bombykal or importantes), 5

disable bombykal

distance contacto_ARG329, (bombykol and elem O), (receptor and chain A and resi 329 and name NH2), 3.5

distance contacto_PHE165, (bombykol and elem O), (receptor and chain A and resi 165 and name O), 3.5

set dash_color, black
set dash_width, 3
set dash_gap, 0.25

save ../07_PyMOL/Bombykol.pse
png ../08_Figuras/BmorOR4_Bombykol.png, width=2000, height=1500, dpi=300, ray=1

disable contacto_ARG329
disable contacto_PHE165
disable bombykol
enable bombykal

save ../07_PyMOL/Bombykal.pse
png ../08_Figuras/BmorOR4_Bombykal.png, width=2000, height=1500, dpi=300, ray=1

enable bombykol
enable bombykal

save ../07_PyMOL/Superposicion.pse
png ../08_Figuras/Superposicion.png, width=2000, height=1500, dpi=300, ray=1

