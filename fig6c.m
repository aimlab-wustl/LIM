clear;
p = 16;
delta = 2^-p;
gamma = 10;
kT = 1.380649e-23*298;

E_cpu = 70e-12*p;
E_gpu = 0.64e-12;
E_memris = 13e-15*p;
E_fn = 1e-15*p;
E_landauer = log(1/delta)*kT;
sigma_g = 7.52e-4;
% E_meas = 5.04*kT*p;


% ALPHA = 1;
% BERT = 2;
% DALLE = 3;
% GPT4 = 4;
% LaMDA = 5;
% BRAIN = 6;
% 
% % Read in the two input CSV files
% file1 = readtable('artificial-intelligence-parameter-count.csv');
% file2 = readtable('artificial-intelligence-training-computation-by-researcher-affiliation.csv');
% 
% % First read the parameter entry in file1
% a = file1{:,"Parameters"};
% b = file2{:,"Training_computation_petaflop"};
% models = file2{:,"Entity"};
% year = file2{:,"year"};
% N = length(a);
% 
% 
% 
% output = [];
% 
% for i = 1:N
%     if strcmp(models(i), 'GPT-4') || strcmp(models(i), 'DALL-E') || strcmp(models(i), 'BERT-Large') || strcmp(models(i), 'AlphaGo Zero') || strcmp(models(i), 'LaMDA')
%         num_params = a(i);
%         if strcmp(models(i), 'GPT-4')
%             num_params = 1.7e12;
%         end
%         num_flops = str2double(b(i))*1e15;  
%         output = [output;[i, models(i), num_params, num_flops, year(i)]];
%     end
% end
% output = [output;[6, "Projection to Brain", 1e15, 1e27, 0]];

model_E = [85.7, 232, 24.1, 197, 1287, 451, 0]*3.6e9;%J
model_name = ["T5", "Meena", "Gshard-600B", "Switch Transformer", "GPT-3", "LaMDA", "Brain-scale"];
model_flops = [4.05e22, 1.12e23, 1.33e22, 8.22e22, 3.14e23, 3.55e23, 1e28];%FLOPs
model_params = [11, 2.6, 619, 1500, 175, 137, 1e8]*1e9;%B
model_year = [2018, 2019, 2019, 2020, 2020, 2020, 2022];
model_flops_per_param = model_flops./model_params;

% [model, col] = size(output);
hardware = 5;
energy_hardware = [E_gpu, E_memris, E_landauer];

% num_params = str2double(output(:, 3));
% num_flops = str2double(output(:, 4));

% energy = zeros(length(num_flops));

x_multi = [1,1,2,2];
y_multi = [1,2,1,2];

figure(123456); hold on;
set(gcf, 'Color', 'w');
% scatter3(num_params, num_flops, energy); hold on;

colors = ["#0072BD", "#D95319", "#EDB120", "#7E2F8E", "#7E2F8E", "#7E2F8E", "#7E2F8E"];

X = [];
Y = [];

% N = 1e3;
% C = 10;
% t = logspace(0, 2, 1e5);
% dt = [-t(1:length(t)-1)+t(2:length(t)), 0];
% R = @(t) t.^-log(t);
% e = @(t) t.^-1;
% E = @(R,e)-log((0.5*R).*((exp((e/delta))+1)./((exp((e/delta))-1))));
N = 1e5;
n = 1:N;


% EB11 = (exp((delta*n).^-1)-1)./(exp((delta*n).^-1)+1);
EB11 = (exp((delta*n).^-1)-1)./(exp((delta*n).^-1)+1);
EB11(isnan(EB11)) = 1;
EB1 = sum(n.^(-(1+gamma)).*log(2*n.^(1+gamma).*EB11));
E0 = log(2*n.^(1+gamma).*EB11);
EB2 = sum(n.^(-(1+gamma)));
EB_per_flop = EB1/EB2*kT;

EB_appx_per_flop = (kT*log(1/delta)+kT*gamma*(sum(log(n).*n.^(-1-gamma))/sum(n.^(-1-gamma))));

% EA_per_flop = kT/delta*(sigma_g*sum(1./(n.^(1+gamma).*cumsum(1./n)))/sum(1./(n.^(1+gamma))));
EA_per_flop = kT/delta*(sum(1./(n.^(1.5+gamma)))/sum(1./(n.^(1+gamma))));

for i = 1:7
%     model_name = strcat(num2str(output(i, 4)),' FLOPs', output(i, 3));
    X = [X, model_name(i)];
%     R_ = R(t);
%     e_ = e(t);
%     E0 = E(R_, e_);
%     Rmax = model_flops_per_param(i)/sum(R_.*dt);
%     EB = model_params(i)*(kT*Rmax*sum(E0.*R_.*dt)+E0(length(E0)));
%     EA = model_params(i)*(kT*Rmax*sum(e_.*R_.*dt)+E0(length(E0)));
    EA = model_flops(i)*EA_per_flop + model_params(i)*kT*log(1/delta);
    EB = model_flops(i)*EB_per_flop + model_params(i)*kT*log(1/delta);
    EB_appx = model_flops(i)*EB_appx_per_flop + model_params(i)*kT*log(1/delta);
    EReported = model_E(i);
    EGPU = model_flops(i)*energy_hardware(1)+model_params(i)*p*energy_hardware(1);
    ECIM = model_flops(i)*energy_hardware(2)+model_params(i)*p*energy_hardware(2);
    Y = [Y; [model_E(i), EGPU, ECIM, EA,  energy_hardware(end)*model_flops(i)]];
    % Y = [Y; [model_E(i), EGPU, ECIM, energy_hardware(end)*model_flops(i), EB]];

end

X = categorical(X);
X = reordercats(X, string(X));
b = bar(X, Y, 1);

b(1).FaceColor = "#992224";
b(2).FaceColor = "#f27873";
b(3).FaceColor = "#f0c284";
b(4).FaceColor = "#04891e";
b(5).FaceColor = "#79cb9b";
% b(6).FaceColor = "#bfe293";
% b(7).FaceColor = "#6c9585";

% ylabel('Energy (J)');
% set(b, {'DisplayName'}, {'Reported Energy', 'GPU','RRAM CIM','LIMa', 'Const', 'LIMb_{exact}', 'LIMb_{appx}'}');
% set(b, 'ShowBaseLine', 'off');
% legend;
hold off
grid on

ylim([1 1e16]);
xticks([]);
yticks([1 1e5 1e10 1e15 ]);
% xticklabels([]);
yticklabels([]);
xticklabels([]);

% for i = 1:model
%     for j = 1:hardware
%         x = repelem(num_params(i), 500)./x_multi(j);
%         y = repelem(num_flops(i), 500)./y_multi(j);
%         energy_per_flop = energy_hardware(j);
%         if j == 4
%             energy = energy_per_flop*num_params(i);
%         else
%             energy = energy_per_flop*num_flops(i);
%         end
% %         z = logspace(-20, log10(energy), 500);
% %         plot3(x, y, z, LineWidth=8, Color=colors(j)); hold on;
%     end
% end
% % energy_x = repelem(num_params(BRAIN), 500);
% % energy_y = repelem(num_flops(BRAIN), 500);
% % energy = linspace(0, 1, 500);
% % plot3(energy_x, energy_y, energy);
% % energy_x = repelem(num_params(BRAIN), 500)/2;
% % energy_y = repelem(num_flops(BRAIN), 500)/2;
% % energy = linspace(0, 0.5, 500);
% % plot3(energy_x, energy_y, energy);
% % 
% % energy_x = repelem(num_params(GPT4), 500);
% % energy_y = repelem(num_flops(GPT4), 500);
% % energy = linspace(0, 1, 500);
% % plot3(energy_x, energy_y, energy);
% % energy_x = repelem(num_params(GPT4), 500)/2;
% % energy_y = repelem(num_flops(GPT4), 500)/2;
% % energy = linspace(0, 0.5, 500);
% % plot3(energy_x, energy_y, energy);
% 
% zlim([0, inf]);
% xlim([0, inf]);
% ylim([0, inf]);
% xlabel('Number of Parameters');
% ylabel('Number of FLOPs');
% zlabel('Energy');
% view(3);




