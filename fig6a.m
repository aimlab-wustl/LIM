% e ~ t^-1
% R1 ~ t^-1.5        
% R2 ~ t^-8
% R3 ~ e^-t
% R4 ~ t^-log(t)

t = logspace(0, 2, 1e5);
x = logspace(0, 5, 1e5);
dt = [-t(1:length(t)-1)+t(2:length(t)), 0];
% e = t.^-1;
% e = cumsum(1 ./ t);
e = t.^-0.5;
sigma = 7.52e-4;
P = 16;
delta = 2^-P;
total_flops = 1e13;
Eexp = ((exp((e/delta)*sigma)-1)./(1+(exp((e/delta)*sigma))));
Eexp(isnan(Eexp)) = 1;
E = @(R,e)log((2./R).*Eexp);

gamma1 = 0.5;
gamma2 = 2;
gamma3 = 5;
gamma4 = 10;

R1 = t.^-(1+gamma1);
E1 = E(R1, e);
R2 = t.^-(1+gamma2);
E2 = E(R2, e);
R3 = t.^-(1+gamma3);
E3 = E(R3, e);
R4 = t.^-(1+gamma4);
E4 = E(R4, e);

E1(100000)
E2(100000)
E3(100000)
E4(100000)


% P1 = E(R1, e).*R1/sum(R1.*dt)*total_flops;
% P2 = E(R2, e).*R2/sum(R2.*dt)*total_flops;
% P3 = E(R3, e).*R3/sum(R3.*dt)*total_flops;
% P4 = E(R4, e).*R4/sum(R4.*dt)*total_flops;

P1 = e.*R1/sum(R1.*dt)*total_flops;
P2 = e.*R2/sum(R2.*dt)*total_flops;
P3 = e.*R3/sum(R3.*dt)*total_flops;
P4 = e.*R4/sum(R4.*dt)*total_flops;

figure(10010);
% set(gcf, 'Color', 'w');
ax = gca();
yyaxis left
plot(x, P1, Color='#345d82', LineStyle='-', LineWidth=12, DisplayName='Power R1,\epsilon1'); hold on
plot(x, P2, Color='#1e4c9c', LineStyle='-', LineWidth=12, DisplayName='Power R2,\epsilon1'); hold on
plot(x, P3, Color='#5795c7', LineStyle='-', LineWidth=12, DisplayName='Power R3,\epsilon1'); hold on
plot(x, P4, Color='#aed4e5', LineStyle='-', LineWidth=12, DisplayName='Power R1,\epsilon2'); hold on
hold off;
xlim([1, 1e5]);
ylim([1 1e15]);
xticks([1, 1e1, 1e2, 1e3, 1e4, 1e5]);
yticks([1, 1e5, 1e10, 1e15]);
xticklabels([]);
yticklabels([]);
grid on;
yyaxis right
plot(x, E(R1, e), Color='#345d82', LineStyle=':', LineWidth=12, DisplayName='Power R1,\epsilon1'); hold on
plot(x, E(R2, e), Color='#1e4c9c', LineStyle=':', LineWidth=12, DisplayName='Power R2,\epsilon1'); hold on
plot(x, E(R3, e), Color='#5795c7', LineStyle=':', LineWidth=12, DisplayName='Power R3,\epsilon1'); hold on
plot(x, E(R4, e), Color='#aed4e5', LineStyle=':', LineWidth=12, DisplayName='Power R1,\epsilon2'); hold on
ylim([0 1e2]);
yticks([0 33 67 100]);
yticklabels([]);
ax.YAxis(1).Color = [0 0 0];
ax.YAxis(2).Color = [0 0 0];
xlim([1, 1e5]);
xticks([1, 1e1, 1e2, 1e3, 1e4, 1e5]);
xticklabels([]);
% ylabel('Normalized Power', 'FontSize', 30);
% xlabel('Time(a.u.)', 'FontSize', 30);
% legend(FontName='Arial', FontSize=30, EdgeColor='None', Color='None');

%%
kT = 1.380649e-23*298;
t = logspace(0, 2, 1e5);
dt = [-t(1:length(t)-1)+t(2:length(t)), 0];
C = 10;
% e = t.^-1;
% e = cumsum(1 ./ t);
% sigma = 7.52e-4;
% % E = @(R,e)-log((R).*((exp((C*e))+1)./((exp((C*e))-1))));
% % E = @(R,e)-log((0.5*R).*((exp((e/delta))+1)./((exp((e/delta))-1))));
% Eexp = ((exp((e/delta))+1)./((exp((e/delta))-1)));
% Eexp(isnan(Eexp)) = 1;
% E = @(R,e)-log((0.5*R).*Eexp);
e = cumsum(1 ./ t);
sigma = 7.52e-4;
P = 16;
delta = 2^-P;
total_flops = 1e28;

% Eexp = (1-(exp((e/delta)*sigma))./(1+(exp((e/delta)*sigma))));
% Eexp(isnan(Eexp)) = 1;
% E = @(R,e)log((2./R).*Eexp);
% 
% R1 = t.^-(1+gamma1);
% E1 = E(R1, e);
% R2 = t.^-(1+gamma2);
% E2 = E(R2, e);
% R3 = t.^-(1+gamma3);
% E3 = E(R3, e);
% R4 = t.^-(1+gamma4);
% E4 = E(R4, e);
% 
% 
% P1 = E(R1, e).*R1/sum(R1.*dt)*total_flops;
% P2 = E(R2, e).*R2/sum(R2.*dt)*total_flops;
% P3 = E(R3, e).*R3/sum(R3.*dt)*total_flops;
% P4 = E(R4, e).*R4/sum(R4.*dt)*total_flops;
N = 1e5;
n = 1:N;
% sigma_g = 1;
% E1 = total_flops*kT/delta*(sum(1./(n.^(1+gamma1).*(1./sqrt(n))))/sum(1./(n.^(1+gamma1))));
% E2 = total_flops*kT/delta*(sum(1./(n.^(1+gamma2).*(1./sqrt(n))))/sum(1./(n.^(1+gamma2))));
% E3 = total_flops*kT/delta*(sum(1./(n.^(1+gamma3).*(1./sqrt(n))))/sum(1./(n.^(1+gamma3))));
% E4 = total_flops*kT/delta*(sum(1./(n.^(1+gamma4).*(1./sqrt(n))))/sum(1./(n.^(1+gamma4))));

E1 = total_flops*kT/delta*(sum(1./(n.^(1.5+gamma1)))/sum(1./(n.^(1+gamma1))));
E2 = total_flops*kT/delta*(sum(1./(n.^(1.5+gamma2)))/sum(1./(n.^(1+gamma2))));
E3 = total_flops*kT/delta*(sum(1./(n.^(1.5+gamma3)))/sum(1./(n.^(1+gamma3))));
E4 = total_flops*kT/delta*(sum(1./(n.^(1.5+gamma4)))/sum(1./(n.^(1+gamma4))));

X = categorical(1:1);
% X = reordercats(X, string(X));
E_total = [E1, E2, E3, E4];
figure(10086);
set(gcf, 'Color', 'w');
% plot(t, P11, Color='#cf3d3e', LineStyle='-', LineWidth=5, DisplayName='Power R1,\epsilon1'); hold on
% plot(t, P21, Color='#403990', LineStyle='-', LineWidth=5, DisplayName='Power R2,\epsilon1'); hold on
% plot(t, P31, Color='#FC8D32', LineStyle='-', LineWidth=5, DisplayName='Power R3,\epsilon1'); hold on
% plot(t, P12, Color='#cf3d3e', LineStyle='--', LineWidth=7, DisplayName='Power R1,\epsilon2'); hold on
% plot(t, P22, Color='#403990', LineStyle='--', LineWidth=7, DisplayName='Power R2,\epsilon2'); hold on

% plot(t, P13, Color='#FC8D32', LineStyle='--', LineWidth=7, DisplayName='Power R3,\epsilon2'); hold on
b = bar(X,E_total,1);
b(1).FaceColor = '#345d82';
b(2).FaceColor = '#1e4c9c';
b(3).FaceColor = '#5795c7';
b(4).FaceColor = '#aed4e5';

b(1).EdgeColor = 'none';
b(2).EdgeColor = 'none';
b(3).EdgeColor = 'none';
b(4).EdgeColor = 'none';

% xlim([0, 1e5]);
ylim([1 3e12]);
xticks([]);
yticks([0, 1e12, 2e12, 3e12]);
% xticklabels([]);
yticklabels([]);
xticklabels([]);
grid on;
% % b = bar(rand(10,1));
% % b.FaceColor = 'flat';
% b.CData(2,:) = [.5 0 .5];
% ylabel('Energy/Update(kT)', 'FontSize', 40);
% xlabel('Time(a.u.)', 'FontSize', 30);
% legend(FontName='Arial', FontSize=30, EdgeColor='None', Color='None');