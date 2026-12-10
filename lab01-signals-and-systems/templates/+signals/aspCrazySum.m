function [sSum,sCrazy] = aspCrazySum(sNumberOne,sNumberTwo)

sSum = sNumberOne + sNumberTwo;
sN = 20;
vn_1 = 1:2:sN;
vn_2 = ones(sN,1);
vn_3 = zeros(sN,1);

sCrazy = vn_1*vn_1';
end