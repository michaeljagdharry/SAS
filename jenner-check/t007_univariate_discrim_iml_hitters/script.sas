/* EXAMPLE 5.16*/

DATA hitters;
  INPUT League $ Hits HmRun Runs Walks;
  DATALINES;
A 66  1  30  14
A 130 18 66  76
A 169 4  74  35
A 73  0  24  7
A 92  17 49  65
A 159 21 107 59
A 60  0  30  22
A 39  3  20  11
A 46  2  24  15
A 104 6  57  65
A 109 3  55  62
A 10  1  4   1
N 81  7  24  39
N 141 20 65  37
N 87  10 39  30
N 37  1  23  21
N 81  6  26  8
N 53  4  31  27
N 113 13 48  47
N 43  7  29  30
N 158 20 89  73
N 32  8  16  14
N 92  16 72  65
N 116 16 60  74
;
run;

*Testing Normality of the Variables;
title "QQPlots";
proc univariate data=hitters;
   qqplot Hits HmRun Runs Walks /normal(MU=EST SIGMA=EST);
  run;

*Testing Homogeneity of Covariance Matrices;
*(See section titled "Test of Homogeneity of Within Covariance Matrices");
proc discrim data=hitters pool=test;
class League;
var Hits HmRun Runs Walks;
run;

TITLE 'Hotelling T2 Test on Hitters';
PROC IML;
  USE hitters;
  READ ALL VAR {Hits HmRun Runs Walks} INTO X;
  X1 = X[1:12,];
  X2 = X[13:24,];
  RESET PRINT;
  N1 = NROW(X1);
  N2 = NROW(X2);
  X1BAR = 1/N1*X1`*J(N1,1);
  X2BAR = 1/N2*X2`*J(N2,1);
  S1 = 1/(N1-1)*X1`*(I(N1)-1/N1*J(N1))*X1;
  S2 = 1/(N2-1)*X2`*(I(N2)-1/N2*J(N2))*X2;
  Spl = 1/(N1+N2-2)*((N1-1)*S1+(N2-1)*S2);
  T2 = N1*N2/(N1+N2)*(X1BAR-X2BAR)`*INV(Spl)*(X1BAR-X2BAR);
RUN;
