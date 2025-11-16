function [ifParm, cnsqParm, baseVarFuzzyN, lossAll] = optimizer(H_train, Y_train, tIter)
addpath("C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\LossFunc","C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\FIS","C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\PSO");
particleNum = 60;
baseVarFuzzyN = [2;2;2;2];
[ifParm, cnsqParm, lossAll] = PSO(tIter, H_train, Y_train, particleNum, baseVarFuzzyN);

rmpath("C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\LossFunc","C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\FIS","C:\Users\Jason\Matlab2\PSO+RLSE CFIS for AppleStock\Model\PSO");
end