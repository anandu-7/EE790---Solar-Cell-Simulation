%The different values of efficiency were calculated from ngpsice
%by inputting corresponding J01 and J02 values for all these temperatures

temp = [290,295,300, 305, 310, 315, 320];
n = [33.4,32.8,32.22,31.65,31.1,30.58,30.07];

% Fit a straight line: degree 1 polynomial
p = polyfit(temp, n, 1);
n_fit = polyval(p, temp);

plot(temp, n, 'o', 'MarkerSize', 8, 'DisplayName', 'Data'); hold on;
plot(temp, n_fit, '-r', 'LineWidth', 2, 'DisplayName', sprintf('Fit: y = %.4fx + %.2f', p(1), p(2)));
xlabel('Temperature (K)');
ylabel('Efficiency (%)');
legend show;
grid on;
title('Linear Fit to Efficiency vs Temperature');
fprintf('Slope = %.5f %% per K\n', p(1)); %slope
