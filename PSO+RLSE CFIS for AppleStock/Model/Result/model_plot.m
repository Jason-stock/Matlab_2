function [] = model_plot(Tr,Ts,Loss, minOpen, maxOpen, minClose, maxClose)
%learning curve繪製
Y_predict_train = Tr(:,1);
Y_train = Tr(:,2);
Y_predict_test = Ts(:,1);
Y_test = Ts(:,2);

figure;
result_plot_lrnCurve(length(Loss), Loss);
title('Learning Curve');

figure;
error_train = Y_predict_train-Y_train;
error_test = Y_predict_test-Y_test;
result_plot_error(1:500, real(error_train), 1:498, real(error_test ));
title('Function approximation error');


Y_predict_train_open = real(Y_predict_train)*(maxOpen-minOpen)+minOpen;
Y_train_open = real(Y_train)*(maxOpen-minOpen)+minOpen;
Y_predict_train_close = imag(Y_predict_train)*(maxClose-minClose)+minClose;
Y_train_close = imag(Y_train)*(maxClose-minClose)+minClose;

Y_predict_test_open = real(Y_predict_test)*(maxOpen-minOpen)+minOpen;
Y_test_open = real(Y_test)*(maxOpen-minOpen)+minOpen;
Y_predict_test_close = imag(Y_predict_test)*(maxClose-minClose)+minClose;
Y_test_close = imag(Y_test)*(maxClose-minClose)+minClose;


%函數圖形繪製-實部
figure;
result_plot_graph(1:500, Y_train_open, Y_predict_train_open);
title("Graph of training - open price");

figure;
result_plot_graph(1:498, Y_test_open, Y_predict_test_open);
title("Graph of testing - open price");


%函數圖形繪製-虛部
figure;
result_plot_graph(1:500, Y_train_close, Y_predict_train_close);
title("Graph of training - close price");

figure;
result_plot_graph(1:498, Y_test_close, Y_predict_test_close);
title("Graph of testing - close price");
end

