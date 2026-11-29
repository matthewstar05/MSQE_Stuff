

clc
clearvars
close all
delete *.asv
FigFold = [pwd, '/figures/'];  % Folder for Figures


%% Parameters 
%%% output (CES - it is concave in each argument and supermodular)
% similar to Eeckhout and Kircher 2018 ECMA
p.alpha = 0.5; % share of firm
p.rho = 0.5; % elasticity of substitution <1
%%% Calibration 
% from our experiment
y1mean_emp = 5.588542;
y1var_emp = 2.612403;
%%% Distribution of s (worker types)
% normal distribution
p.mus = y1mean_emp; % since E(y) = E(s+e) = E(s)
p.sigmas = 1.2866; 
%%% Distribution of x (firm types)
% truncated normal distribution
p.mux = p.mus;
p.sigmax = p.sigmas;
%%% Distribution of e (signal error)
% normal distribution
p.sigmae = sqrt(y1var_emp-p.sigmas^2);
%%% Other 
p.kappa = p.sigmas^2/(p.sigmas^2+p.sigmae^2);
%%% Support of y = support of y1 (due to formulation of h)
boundy = 4e-4; % determines numerical cut-off point
bounds = 4e-4;
p.ymin = norminv(boundy,p.mus,sqrt(y1var_emp));
p.ymax = 2*p.mus-p.ymin;
%%% Grids 
p.num = 1000;   % Number of grid points for integration
ygrid = linspace(p.ymin,p.ymax,p.num);
p.shatmin = p.kappa.*p.ymin + (1-p.kappa).*p.mus;
p.shatmax = p.kappa.*p.ymax + (1-p.kappa).*p.mus;
shatgrid = linspace(p.shatmin,p.shatmax,p.num);
p.smin = max(norminv(bounds,p.mus,p.sigmas),0);
p.smax = 2*p.mus-p.smin;
sgrid = linspace(p.smin,p.smax,p.num);
%%% Probability of Using LLM
p.prob = 0.5; % probability of not using LLM
%%% LLM Transformation h
p.hmin = p.ymin;
p.hmax = p.ymax;
p.beta = 0.61;
p.y2star = p.beta.*p.hmin + (1-p.beta).*p.hmax; % cutoff


%% Sensitivity of Misallocation to p (Fig.5)
%%% value: imperfect information
VI = vifun_cdf_RS(shatgrid,sgrid, p);
%%% value: imperfect information with LLM
prgrid = linspace(0,1,30);
VCgrid = zeros(length(prgrid),1);
for i = 1:length(prgrid)
    p.prob = prgrid(i);
    VCgrid(i) = vcfun_cdf_RS(shatgrid,sgrid, p);
    fprintf('calculated %i \n',i)
end
sensit_vec = VI./VCgrid-1;


%%% figure: sensitivity to p
name = 'sensitivity to p';
figure('Name',name)
hold on
plot(prgrid,sensit_vec,'k','LineWidth',1.7);
yline(0)
fg = gcf; 
ax = gca; % get axis, write set(ax) to see which properties there are and how they can be changed
plts = ax.Children; % get the plots, write set(plts(1)) to see which properties there are and how they can be changed
% Title and Labels
xlabel('$p$');
ylabel('$V_I/V_L-1$');
set([ax.XLabel,ax.YLabel],'Fontsize',15,'interpreter','latex')
% save figure 
fg.Position = [0 0 6 5].*100; % Set Position plot at left hand corner (1,2) and Aspect Ratio (3,4)
filename = [FigFold,strrep(fg.Name,' ','_'),'.pdf'];
exportgraphics(gcf,filename,'BackgroundColor','none')


%% Calculate sensitivity to Gamma
clc
%%% fixing average p and deriving parameters 
mup = 0.5;
p.prob = 0.5;
p.gamma = 0;
p.p0 = mup - p.gamma*p.mus;
VC0 = vcfun_cdf_RS_psi(shatgrid,sgrid, p);
%%% while fixing mean p at 0.5
gamgrid = linspace(-0.1,0.11,30);
VCgridgam = zeros(length(gamgrid),1);
for i = 1:length(gamgrid)
    p.gamma = gamgrid(i);
    p.p0 = mup - p.gamma*p.mus;
    VCgridgam(i) = vcfun_cdf_RS_psi(shatgrid,sgrid, p);
    fprintf('calculated %i \n',i)
end

sensit_gam_vec = VCgridgam/VC0-1;
%%% Figure: sensitivity to gamma
figure('Name','sensitivity to gamma')
hold on
plot(-gamgrid,sensit_gam_vec,'k','LineWidth',1.7);
xline(0,'k--','LineWidth',0.5)
yline(0,'k--','LineWidth',0.5)
fg = gcf; 
ax = gca; % get axis, write set(ax) to see which properties there are and how they can be changed
plts = ax.Children; % get the plots, write set(plts(1)) to see which properties there are and how they can be changed
% Title and Labels
xlabel('$\gamma$');
ylabel('$V_L^\gamma/V_L^0-1$');
set([ax.XLabel,ax.YLabel],'Fontsize',15,'interpreter','latex')
% save figure 
fg.Position = [0 0 6 5].*100; % Set Position plot at left hand corner (1,2) and Aspect Ratio (3,4)
filename = [FigFold,strrep(fg.Name,' ','_'),'.pdf'];
exportgraphics(gcf,filename,'BackgroundColor','none')


