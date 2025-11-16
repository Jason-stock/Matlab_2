function [ifParm, cnsqParm, baseVarFuzzyN, lossAll] = optimizer01(H_train, Y_train, tIter)
addpath("C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\LossFunc","C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\FIS","C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\PSO");
particleNum = 60;
baseVarFuzzyN = [2,2,2,2];
[ifParm, cnsqParm, lossAll] = AO(tIter, H_train, Y_train, particleNum, baseVarFuzzyN);

rmpath("C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\LossFunc","C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\FIS","C:\Users\Jason\Matlab2\AO+RLSE CFIS for AppleStock\Model\PSO");
end