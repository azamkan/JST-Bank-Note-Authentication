clc; clear; close all; warning off;

% read
filename = 'BankNote_Authentication.xlsx';
sheet = 1;
xlRange = 'G138:K1237';
Data = xlsread(filename, sheet, xlRange);

data_train = Data(:,1:4)';
target_train = Data(:,5)';
[m,n] = size(data_train);

% cnf
net = newff(minmax(data_train), [200 1], {'logsig','logsig'}, 'traingdx');
net.performFcn = 'mse';
net.trainParam.goal = 0.001;
net.trainParam.show = 1;
net.trainParam.epochs = 500000;
net.trainParam.mc = 0.9;
net.trainParam.lr = 0.03;

% TRAINING
[net_output, tr, Y, E] = train(net, data_train, target_train);

error_MSE = (1/n) * sum(E.^2);

% Simpan hasil training
save netbank.mat net_output

% train
result_training = sim(net_output, data_train);
result_training_show = result_training;

% Klasifikasi biner
result_training(result_training >= 0.5) = 1;
result_training(result_training <  0.5) = 0;

result_training_class = result_training';

target_train_original = target_train';
total = length(target_train_original);

match = sum(result_training_class == target_train_original);
notmatch = total - match;
accuracy = (match / total) * 100;

% hasil test
disp('Match data : '), disp(match)
disp('Not-match data : '), disp(notmatch)
disp('Total data : '), disp(total)
fprintf('Akurasi Training : %.2f%%\n', accuracy);

figure, plotperform(tr)

figure,
plot(result_training_class,'bo-')
hold on
plot(target_train_original,'ro-')
hold off
grid on
title(strcat(['Output of Neural Network vs Target, MSE = ', num2str(error_MSE)]))
xlabel('Sample')
ylabel('Output')
legend('Output of Neural Network','Target','Location','Best')
