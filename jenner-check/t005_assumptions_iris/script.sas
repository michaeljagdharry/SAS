data iris; *Load Data;
  input species SL SW PL PW;
  datalines;
1 5.1 3.5 1.4 0.2
1 4.9 3 1.4 0.2
1 4.7 3.2 1.3 0.2
1 4.6 3.1 1.5 0.2
1 5 3.6 1.4 0.2
1 5.4 3.9 1.7 0.4
1 4.6 3.4 1.4 0.3
1 5 3.4 1.5 0.2
2 7 3.2 4.7 1.4
2 6.4 3.2 4.5 1.5
2 6.9 3.1 4.9 1.5
2 5.5 2.3 4 1.3
2 6.5 2.8 4.6 1.5
2 5.7 2.8 4.5 1.3
2 6.3 3.3 4.7 1.6
2 4.9 2.4 3.3 1
3 6.3 3.3 6 2.5
3 5.8 2.7 5.1 1.9
3 7.1 3 5.9 2.1
3 6.3 2.9 5.6 1.8
3 6.5 3 5.8 2.2
3 7.6 3 6.6 2.1
3 4.9 2.5 4.5 1.7
3 7.3 2.9 6.3 1.8
;
  run;
*Species Labels:
1 = Setosa
2 = Versicolor
3 = Viriginica;

PROC GLM; *Collecting residual data;
  CLASS species;
  MODEL SL SW PL PW = species;
  *MANOVA H=species/PRINTE PRINTH;
RUN;
proc print;
run;

*Assessing normality of populations via QQPlots;
proc univariate data=iris;
   qqplot SL SW PL PW/ normal(MU=EST SIGMA=EST);
  run;

*Assessing independence of the four measurements;
proc sgscatter data=iris;
  title "Scatterplot Matrix for Iris Data";
  matrix SL SW PL PW;
run;

*Testing Homogeneity of Covariance Matrices;
*(See section titled "Test of Homogeneity of Within Covariance Matrices");
proc discrim data=iris pool=test;
class species;
var SL SW PL PW;
run;
