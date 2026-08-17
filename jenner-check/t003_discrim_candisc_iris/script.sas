data iris; *Load Data;
  input species SepalLength SepalWidth PetalLength PetalWidth;
  datalines;
1 5.1 3.5 1.4 0.2
1 4.9 3 1.4 0.2
1 4.7 3.2 1.3 0.2
1 4.6 3.1 1.5 0.2
1 5 3.6 1.4 0.2
1 5.4 3.9 1.7 0.4
1 4.6 3.4 1.4 0.3
1 4.4 2.9 1.4 0.2
2 7 3.2 4.7 1.4
2 6.4 3.2 4.5 1.5
2 6.9 3.1 4.9 1.5
2 5.5 2.3 4 1.3
2 6.5 2.8 4.6 1.5
2 4.9 2.4 3.3 1
2 6.6 2.9 4.6 1.3
2 5.2 2.7 3.9 1.4
3 6.3 3.3 6 2.5
3 7.1 3 5.9 2.1
3 6.3 2.9 5.6 1.8
3 6.5 3 5.8 2.2
3 7.6 3 6.6 2.1
3 4.9 2.5 4.5 1.7
3 7.3 2.9 6.3 1.8
3 6.7 2.5 5.8 1.8
;
run;
*Species Labels:
1 = Setosa
2 = Versicolor
3 = Virginica;
data test;
 input species SepalLength SepalWidth PetalLength PetalWidth;
 datalines;
1 4.4 3 1.3 0.2
1 4.8 3 1.4 0.1
1 5 3.4 1.5 0.2
1 5.5 3.5 1.3 0.2
1 4.9 3.1 1.5 0.1
2 5.7 2.8 4.5 1.3
2 6 2.7 5.1 1.6
2 5.9 3.2 4.8 1.8
2 5.7 3 4.2 1.2
2 6.3 3.3 4.7 1.6
3 6.4 3.1 5.5 1.8
3 6.4 2.8 5.6 2.2
3 6.3 3.4 5.6 2.4
3 6 2.2 5 1.5
3 5.8 2.7 5.1 1.9
;
run;

proc discrim data=iris pool=test crossvalidate testdata=test;
*pool=no : means we are assuming different covariance matrices per group and therefore are using QDA;
*pool=yes: means we are assuming equal     covariance matrices per group and therefore are using LDA;
*pool=test: means we are using Bartlett's test to check for equal covariance matrices, then performing QDA or LDA based on the result.

*METHOD=NORMAL | NPAR
determines the method to use in deriving the classification criterion.
When you specify METHOD=NORMAL, a parametric method based on a multivariate normal distribution within each class is used to derive a linear or quadratic discriminant function.
The default is METHOD=NORMAL. When you specify METHOD=NPAR, a nonparametric method is used and you must also specify either the K= or R= option.;

class species;
var SepalLength SepalWidth PetalLength PetalWidth;
title 'Discriminant Analysis of Iris Data';
run;

proc discrim data=iris method=npar k=5 crossvalidate noclassify testdata=test;
*k=5, 10, or 15 all yield the same cross validation and test error rates;
class species;
var SepalLength SepalWidth PetalLength PetalWidth;
title 'Discriminant Analysis of Iris Data';
run;

proc candisc data=iris out=iris_cand; class species; run;
proc print data=iris_cand; run;
