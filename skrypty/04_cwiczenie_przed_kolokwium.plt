set terminal pngcairo size 1000,700
set output 'wykresy/04_cwiczenie.png'

set title 'Kalibracja'
set xlabel 'x'
set ylabel 'y'

set grid
set key left top

fA(x) = aA*x + bA
aA = 1
bA = 0

fB(x) = aB*x + bB
aB = 1
bB = 0

fit fA(x) 'dane/kalibracja.dat' using 1:2 via aA,bA
fit fB(x) 'dane/kalibracja.dat' using 3:4 via aB,bB

plot 'dane/kalibracja.dat' using 1:2 \
     with points pt 7 lc rgb 'blue' title 'Pomiary A', \
     fA(x) with lines lc rgb 'blue' title 'Dopasowanie A', \
     'dane/kalibracja.dat' using 3:4 \
     with points pt 7 lc rgb 'red' title 'Pomiary B', \
     fB(x) with lines lc rgb 'red' title 'Dopasowanie B
