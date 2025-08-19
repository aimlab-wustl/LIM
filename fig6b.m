clear;

gammas = logspace(-10,2,1999);
gammas = [0,gammas];
EAs = zeros(1, length(gammas));
EBs = zeros(1, length(gammas));

for i = 1:length(gammas)
    p = 16;
    delta = 2^-p;
    gamma = gammas(i);
    kT = 1.380649e-23*298;
    
    N = 1e5;
    n = 1:N;
    
    flops = 1e28;
    params = 1e17;
    
%     EB11 = (exp((delta*sqrt(n)).^-1)-1)./(exp((delta*sqrt(n)).^-1)+1);
%     EB11(isnan(EB11)) = 1;
% %     EB1 = sum(n.^(-(1+gamma)).*(log(2)+(1+gamma)*log(n)+log(EB11)));
%     EB1 = sum(exp(-(gamma*n)).*(log(2)+gamma*n+log(EB11)));
% 
% %     EB2 = sum(n.^(-(1+gamma)));
%     EB2 = sum(exp(-(gamma*n)));
%     EB_per_flop = EB1/EB2*kT;
% 
% %     EA_per_flop = kT/delta*(sum(1./(n.^(2+gamma)))/sum(1./(n.^(1+gamma))));
%     EA_per_flop = kT/delta*(sum(n.^-1.*exp(-gamma*n)))/sum(exp(-gamma*n));
% 
% %     EA = flops*EA_per_flop + params*kT*log(1/delta);
    % EA = flops*(kT/delta)*(zeta(2+gamma)/zeta(1+gamma))+params*kT*log(1/delta);
%     EB = flops*EB_per_flop + params*kT*log(1/delta);
% 
%     EAs(i) = EA;
    Etotal_zeta = flops*(kT/delta)*(zeta(1.5+gamma)/zeta(1+gamma))+params*kT*log(1/delta);
    Etotal = flops*kT/delta*(sum(1./(n.^(1.5+gamma)))/sum(1./(n.^(1+gamma)))) + params*kT*log(1/delta);
    EAs(i) = Etotal_zeta;
    EBs(i) = Etotal;
end
%%
figure(1);
% plot(gammas, EAs, 'Color','#04891e',"LineWidth",12); hold on
plot(gammas, EAs,'.', 'Color','#1e4c9c',"LineWidth",12); hold on
plot(gammas, EBs,'Color',"#1e4c9c","LineWidth",12);
xlim([1e-10,100]);
xticks([1e-10 1e-4 1e2]);
xticklabels([]);
ylim([1e2 1e13]);
yticks([1e2 1e7 1e12]);
yticklabels([]);
grid on
hold off







