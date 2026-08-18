%compute ni

%compute J01 and J02

q = 1.6e-19;
Eg_top = 1.8 ; 
K = 8.62e-5; %eV/K
Nc = 1e19; %cm-3
Nv = 1e19;
T = 300; %For temp dependence , change this ..
ni = sqrt(Nc*Nv)*exp(-Eg_top/(2*K*T));
fprintf('Ni = %e cm-3\n',ni);
K1 = 6e7;
K2 = 6e-10; %cm-3
W = 4e-5;
J01 = q * K1 * ni * W;
J02 = q * K2 * ni^2 * W;
fprintf("J01 = %e A/cm2 \n",J01);
fprintf("J02 = %e A/cm2 \n",J02);

%for 10 diff temperatures.
T_range = [290,295,300,305,310,315,320];
ni_array = zeros(size(T_range));
J01_array = zeros(size(T_range)); %mA/cm2
J02_array = zeros(size(T_range)); %mA/cm2

for i = 1 : length(T_range)
    Ti = T_range(i);
    ni = sqrt(Nc*Nv)*exp(-Eg_top/(2*K*Ti));
    J01 = q * K1 * ni * W;
    J02 = q * K2 * ni^2 * W;

    ni_array(i) = ni;
    J01_array(i) = J01; 
    J02_array(i) = J02;
end






