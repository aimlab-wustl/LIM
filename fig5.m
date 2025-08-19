% The script plots the trend for training different AI models

% Read in the two input CSV files
% file1 = readtable('artificial-intelligence-parameter-count.csv');
% file2 = readtable('artificial-intelligence-training-computation-by-researcher-affiliation.csv');
file = readtable('ai-training-computation-vs-parameters-by-domain.csv');
% First read the parameter entry in file1
a = file{:,"NumberOfParameters"};
b = file{:,"TrainingCompute_petaFLOP_"};
c = file{:,"year"};
N = length(a);

output = [];

for i = 1:N
    num_params = a(i);
    num_flops = b(i);
    if ~(isempty(num_params)) && ~(isempty(num_flops)) && ~isnan(num_flops) && ~isnan(num_params)
        if c(i) <= 2017
            output = [output; [i, num_params, num_flops, 1, year(i)]];
        else
            output = [output; [i, num_params, num_flops, 2, year(i)]];
        end
    end
end

Y = output(:, 3)*10^15;
X = output(:, 2);
[Y, ind] = sort(Y);
X = X(ind);
Y_ = fnval(spline1, log(Y));

model_E = [7.5, 85.7, 232, 24.1, 197, 1287, 451, 21588];%MWh
model_name = ["Evolved Transformer NAS", "T5", "Meena", "Gshard-600B", "Switch Transformer", "GPT-3", "LaMDA", "Llama 3.1-405B"];
model_flops = [2.91e21, 4.05e22, 1.12e23, 1.33e22, 8.22e22, 3.14e23, 3.55e23, 3.8e25];%FLOPs
model_params = [0.064, 11, 2.6, 619, 1500, 175, 137, 405];%B
model_year = [2018, 2019, 2019, 2020, 2020, 2020, 2022, 2024];

model_E = model_E * 3.6e9;
[model_flops, I] = sort(model_flops);
model_E = model_E(I);

Const = polyfit(log(model_flops),log(model_E), 1);
model_flops_fit = [model_flops, 1e28];
E_fit = exp(polyval(Const, log(model_flops_fit)));

figure; hold on;
set(gcf, 'Color', 'w');

yyaxis left
plot(Y,X,'.', MarkerSize=30, DisplayName='AI model', Color='#4d7de0');
ylabel('Number of Parameters', FontName='Arial', FontSize=22);
ylim([1 1e15]);

hold on;
yyaxis right
plot(model_flops, model_E, '.', MarkerSize=30, DisplayName='AI Energy', Color='#fc8d32');
xlabel('Number of FLOPs', FontName='Arial', FontSize=22);
ylabel('Energy (J)', FontName='Arial', FontSize=22);
ylim([1e9 1e18]);
xlim([1 1e30]);