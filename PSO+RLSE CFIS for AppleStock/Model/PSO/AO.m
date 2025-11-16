function [gBest, thenParm, yAll] = AO(tIter, H_train, Y_train, particleNum, baseVarFuzzyN)
    % 初始化參數
    parmDim = sum(baseVarFuzzyN) * 3;
    error = 0.001;
    maxFailCount = 10;  % 添加最大失敗次數
    failCount = 0;
    pCnsqParm = cell(particleNum, 1);
    
    % AOA 參數
    alpha = 5;              % 控制參數
    MOA_min = 0.2;
    MOA_max = 0.9;          % 稍微條整最大值
    epsilon = 1e-10;        % 防止除以 0
    
    % 初始化解 (population) - 使用更合適的範圍
    X = zeros(particleNum, parmDim);
    for i = 1:particleNum
        for d = 1:parmDim
            if mod(d,3) == 1  % sigma參數
                X(i,d) = 0.1 + 0.4*rand();  % 0.1-0.5範圍
            elseif mod(d,3) == 2  % mu參數
                X(i,d) = rand();  % 0-1範圍
            else  % lambda參數
                X(i,d) = -0.5 + rand();  % -0.5到0.5範圍
            end
        end
    end
    
    X_best = X;
    fitness = zeros(particleNum, 1);
    
    % 計算初始 fitness
    for i = 1:particleNum
        [Y_output, pCnsqParm{i}] = cFIS(H_train, Y_train, baseVarFuzzyN, X(i, :));
        fitness(i) = RMSE(Y_output, Y_train);
    end
    
    [gBestVal, idx] = min(fitness);
    gBest = X(idx, :);
    thenParm = pCnsqParm{idx};

    % 儲存歷史
    yAll = zeros(tIter, 1);
    
    for t = 1:tIter
        MOA = MOA_min + t * ((MOA_max - MOA_min) / tIter);
        MOP = 1 - (t^(alpha/2) / tIter^(alpha/2));  % 调整探索与利用的平衡
        
        for i = 1:particleNum
            r1 = rand;
            r2 = rand;
            r3 = rand;
            r4 = rand;
            X_new = X(i, :);
            
            for d = 1:parmDim
                if r1 > MOA  % exploration
                    if r2 < 0.5
                        X_new(d) = gBest(d) / (MOP + epsilon) * ((upper(d) - lower(d)) * r3 + lower(d));
                    else
                        X_new(d) = gBest(d) * MOP * ((upper(d) - lower(d)) * r3 + lower(d));
                    end
                else  % exploitation
                    if r4 < 0.5
                        X_new(d) = gBest(d) - MOP * ((upper(d) - lower(d)) * r3 + lower(d));
                    else
                        X_new(d) = gBest(d) + MOP * ((upper(d) - lower(d)) * r3 + lower(d));
                    end
                end
            end
            
            % 修正範圍 - 根據參數類型設定修正範圍
            for d = 1:parmDim
                if mod(d,3) == 1  % sigma參數
                    X_new(d) = max(X_new(d), 0.05);
                    X_new(d) = min(X_new(d), 0.5);
                elseif mod(d,3) == 2  % mu参数
                    X_new(d) = max(X_new(d), 0);
                    X_new(d) = min(X_new(d), 1);
                else  % lambda参数
                    X_new(d) = max(X_new(d), -0.5);
                    X_new(d) = min(X_new(d), 0.5);
                end
            end
            
            % 計算新 fitness
            [Y_output, pCnsqParm_new] = cFIS(H_train, Y_train, baseVarFuzzyN, X_new);
            fNew = RMSE(Y_output, Y_train);
            
            % 更新個體
            if fNew < fitness(i)
                X(i, :) = X_new;
                fitness(i) = fNew;
                pCnsqParm{i} = pCnsqParm_new;  % 更新参数
            end
        end
        
        % 更新全域最佳
        [minFit, minIdx] = min(fitness);
        if abs(gBestVal - minFit) < 1e-5
            failCount = failCount + 1;
        else
            failCount = 0;
        end
        
        if gBestVal > minFit
            gBestVal = minFit;
            gBest = X(minIdx, :);
            thenParm = pCnsqParm{minIdx};
        end
        
        yAll(t) = gBestVal;
        fprintf('%d %f\n', t, gBestVal);
        
        % 添加停止條件
        if gBestVal < error || failCount >= maxFailCount
            fprintf('算法在第 %d 次迭代停止，最佳误差: %f\n', t, gBestVal);
            break;
        end
    end
end

function val = upper(d)
    if mod(d,3) == 1  % sigma参数
        val = 0.5;
    elseif mod(d,3) == 2  % mu参数
        val = 1;
    else  % lambda参数
        val = 0.5;
    end
end

function val = lower(d)
    if mod(d,3) == 1  % sigma参数
        val = 0.05;
    elseif mod(d,3) == 2  % mu参数
        val = 0;
    else  % lambda参数
        val = -0.5;
    end
end
