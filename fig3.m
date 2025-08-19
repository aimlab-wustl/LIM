delta_E = 0:0.01:4;
v_thermal = 25;
num_iter = size(delta_E, 2);
R = [0.125, 0.25, 0.5, 1];
figure;
for i = 1:4
    E_0 = -log(0.5*(R(i)).*((exp(delta_E)+1)./((exp(delta_E)-1))));
    plot(delta_E*v_thermal, E_0*v_thermal); hold on
    hold on;
end
ylim([0 80]);