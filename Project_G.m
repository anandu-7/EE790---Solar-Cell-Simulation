
filename = 'astmg173.xls';
data = xlsread(filename);

col1 = data(:,1);
col3 = data(:,3);

%Calculating G
h = 6.626 * 10^-34;
c = 3*10^8;
q = 1.6e-19;

lambda_min = 280;
lambda_g = 690;
%divide all the col3 values by energy and integrate from lambda_min to
%lambda g;
valid_indices = (col1 >= lambda_min) &(col1 <= lambda_g);
lambda_nm = col1(valid_indices) * 10^-9;
energy = h*c ./lambda_nm;

normalized_col3 = col3(valid_indices) ./ energy;
integral = trapz(col1(valid_indices),normalized_col3);
fprintf('Integral :%e\n',integral); %the output unit is in m-2s-1 ,
fprintf('Current: %e mA/cm2\n', q * integral * 0.1);

% figure;
% plot(col1, col3, '--', 'DisplayName', 'Column 3 vs. Column 1');
% xlabel('Column 1 (X-axis)');
% ylabel('Column 3 (Y-axis)');
% title('Plot of Column 3 vs. Column 1');
% grid on;
% legend show;






