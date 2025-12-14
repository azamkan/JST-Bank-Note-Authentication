clc; clear; close all;

load netbank.mat

filename = 'BankNote_Authentication.xlsx';
sheet = 1;
xlRange = 'G1238:K1373';
Data = xlsread(filename, sheet, xlRange);

data_test = Data(:,1:4)'; 
target_test = Data(:,5)';
[m,n] = size(data_test);

result_test = sim(net_output, data_test);
result_test_show = result_test;

result_test(result_test >= 0.5) = 1;
result_test(result_test <  0.5) = 0;

result_test = result_test';
target_test_original = target_test';

error_value = result_test_show' - target_test_original;
error_MSE = (1/n) * sum(error_value.^2);

match = sum(result_test == target_test_original);
notmatch = length(target_test_original) - match;
accuracy = (match / length(target_test_original)) * 100;

fprintf('Match data     : %d\n', match);
fprintf('Not-match data : %d\n', notmatch);
fprintf('Total data     : %d\n', length(target_test_original));
fprintf('Akurasi Testing: %.2f%%\n', accuracy);

figure,
plot(result_test,'bo-')
hold on
plot(target_test_original,'ro-')
hold off
grid on
title(strcat(['Output of Neural Network vs Target, MSE = ', num2str(error_MSE)]))
xlabel('Sample')
ylabel('Output')
legend('Output of Neural Network','Target','Location','Best')
