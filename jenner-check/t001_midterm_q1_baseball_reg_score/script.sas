data baseball;
  input firstname $ homeruns doubles strikeouts at_bats;
datalines;
Alfonso 22 19 98 373
Bobby 18 15 135 479
Carlos 32 22 132 470
Derek 19 12 33 302
Eddie 17 14 130 453
Frank 39 27 112 557
Gary 14 17 55 367
Hank 9 13 79 349
Ivan 24 40 148 635
Jose 17 16 98 480
Kirk 29 28 128 478
Luis 34 16 106 435
Mike 44 21 110 513
Nick 22 18 108 515
Omar 33 35 75 543
Paul 25 30 105 588
Quinn 27 12 57 337
Rick 35 30 107 623
Sam 44 30 79 492
Tony 44 39 118 618
Alfonso 36 22 120 414
Vic 44 31 129 531
Walt 39 16 151 513
Xavier 36 26 189 639
Yogi 26 14 43 399
;
run;

data baseball2 alfonso;
set baseball;
if firstname='Alfonso' then output alfonso;
else output baseball2;
run;

proc reg data=baseball2 outest=RegOut;
   model homeruns=doubles strikeouts at_bats;
run;

proc score data=alfonso score=RegOut out=RScoreP type=parms;
   var homeruns doubles strikeouts at_bats ;
run;

proc score data=alfonso score=RegOut out=NewPred type=parms
           nostd predict;
   var homeruns doubles strikeouts at_bats;
run;

proc print data=NewPred;
run;
