%% Pitzer ion interaction equations model solver, for phosphoric acid in NaCl solutions 
% Based on Hershey, Fernandez & Millero (1989). Stored in the
% github.com/raphapietzsch/alkaline_lakes repository.

I = 1.126; % Example ionic strength, average of alkaline lakes of the world stored in the github.com/raphapietzsch/alkaline_lakes repository. 
m_Cl = 0.535; % Example molal concentration for Cl-, average of alkaline lakes of the world
m_Na = 0.706; % Example molal concentration for Na+, average of alkaline lakes of the world
m_H = 8.91e-09; % Example molal concentration for H+; based on "free ion" concentration calculated with GWB Spec8, average of alkaline lakes of the world
m_H2PO4 = 2.25e-04; % Example molal concentration for H2PO4-; based on "free ion" concentration calculated with GWB Spec8, average of alkaline lakes of the world
m_HPO4 = 4.33e-01; % Example molal concentration for HPO4--; based on "free ion" concentration calculated with GWB Spec8, average of alkaline lakes of the world
m_PO4 = 2.42e-01; % Example molal concentration for PO4---; based on "free ion" concentration calculated with GWB Spec8, average of alkaline lakes of the world
m_Mg = 0.0137;  % Example molal concentration for Mg++, average of alkaline lakes of the world

alpha1 = 2.0; % Commonly used value for alpha1 in Pitzer equations

%% (2.a) Table defining Pitzer parameters for salts
salts = {'HCl', 'NaCl', 'Na3PO4', 'Na2HPO4', 'NaH2PO4', 'MgCl2', 'Mg(H2PO4)2', 'MgHPO4'};
beta0_MX = [0.1775, 0.0765, 0.1781, -0.05828, -0.0533, 0.35235, -3.55, -17.5];
beta1_MX = [0.2945, 0.2664, 3.8513, 1.4655, 0.0396, 1.6815, 16.9, 27.4];
Cphi_MX = [0.0008, 0.00127, -0.05154, 0.02938, 0.00795, 0.00519, NaN, NaN];


% (2.b) Define interaction parameters
interactions = {'HNaCl', 'H2PO4ClNa', 'HPO4ClNa', 'PO4ClNa', 'HMgCl'};
Phi_ij = [0.036, 0.1, -0.105, -0.59, 0];
Psi_ijk = [-0.004, -0.028, -0.003, 0.110, 0];


% (2.c) Define lambda parameters
lambdaInteractions = {'H3PO4Na', 'H3PO4Cl', 'MgHPO4Na'};
lambda_ij = [0.075, 0, -0.124];


%% Calculate Debye-Huckel term:
fGammaValue = fGamma(I);

Z_M = [1, 1, 2]; % Charge of cation M, e.g., +1 for Na+ and for H+; +2 for Mg++
Z_X = [-1, -1, -2, -3]; % Charge of anion X, e.g., -1 for Cl- and for H2PO4, -2 for HPO4-- and -3 for PO4---.
 
m = [0.706, 0.535, 8.90e-09, 2.32e-04, 4.314e-01, 1.687e-01, 0.0137]; % Molal concentrations for the ions above
Z = [1, -1, 1, -1, -2, -3, 2]; % Corresponding charges for those ions

E_Value = CalculateE(m, Z);

%% Calculate interaction parameters using previously defined functions and parameters from the table
B_HCl = CalculateB_MX(beta0_MX(1), beta1_MX(1), I, alpha1); % Fill in arguments based on values from the table above
C_HCl = CalculateC_MX(Cphi_MX(1), Z_M(2), Z_X(1)); % Fill in arguments based on values from the table above
B_NaCl_prime = CalculateB_MX_prime(beta1_MX(2), I, alpha1); % Fill in arguments based on values from the table above
C_NaCl = CalculateC_MX(Cphi_MX(2), Z_M(1), Z_X(1)); % Fill in arguments based on values from the table above

gamma_H = CalculateGammaH(fGammaValue, m_Cl, m_Na, B_HCl, C_HCl, B_NaCl_prime, C_NaCl, Phi_ij(1), Psi_ijk(1), E_Value); % Phi_HNa, Psi_HNaCl


%%
gamma_H3PO4 = CalculateGammaH3PO4(m_Na, lambda_ij(1)); % lambda_H3PO4Na


%% Calculate interaction parameters using the respective functions and parameters from the table
B_NaH2PO4 = CalculateB_MX(beta0_MX(5), beta1_MX(5), I, alpha1); % Fill in arguments based on values from the table above
C_NaH2PO4 = CalculateC_MX(Cphi_MX(5), Z_M(1), Z_X(2)); % Fill in arguments based on values from the table above

gamma_H2PO4 = CalculateGammaH2PO4(fGammaValue, m_Na, m_Cl, B_NaH2PO4, C_NaH2PO4, B_NaCl_prime, C_NaCl, Phi_ij(2), Psi_ijk(2), E_Value); % Phi_H2PO4Cl, Psi_H2PO4ClNa


%% Calculate interaction parameters using the respective functions and parameters from the table
B_NaHPO4 = CalculateB_MX(beta0_MX(4), beta1_MX(4), I, alpha1); % Fill in arguments based on values from the table above
C_NaHPO4 = CalculateC_MX(Cphi_MX(4), Z_M(1), Z_X(3)); % Fill in arguments based on values from the table above

gamma_HPO4 = CalculateGammaHPO4(fGammaValue, m_Na, m_Cl, B_NaHPO4, C_NaHPO4, B_NaCl_prime, C_NaCl, Phi_ij(3), Psi_ijk(3), E_Value); % Phi_HPO4Cl, Psi_HPO4ClNa


%% Calculate interaction parameters using the respective functions and parameters from the table
B_NaPO4 = CalculateB_MX(beta0_MX(3), beta1_MX(3), I, alpha1); % Fill in arguments based on values from the table above
C_NaPO4 = CalculateC_MX(Cphi_MX(3), Z_M(1), Z_X(4)); % Fill in arguments based on values from the table above

gamma_PO4 = CalculateGammaPO4(fGammaValue, m_Na, m_Cl, B_NaPO4, C_NaPO4, B_NaCl_prime, C_NaCl, Phi_ij(4), Psi_ijk(4), E_Value); % Phi_PO4Cl, Psi_PO4ClNa


%%
pKstar_1P = CalculateKstar_1P(I);
pKstar_2P = CalculateKstar_2P(I);
pKstar_3P = CalculateKstar_3P(I);

Kstar_1P = 10^(-pKstar_1P);
Kstar_2P = 10^(-pKstar_2P);
Kstar_3P = 10^(-pKstar_3P);

K_1P = CalculateK_1P(Kstar_1P, gamma_H, gamma_H2PO4, gamma_H3PO4);
K_2P = CalculateK_2P(Kstar_2P, gamma_H, gamma_HPO4, gamma_H2PO4);
K_3P = CalculateK_3P(Kstar_3P, gamma_H, gamma_PO4, gamma_HPO4);


%% Display results
disp(['B_HCl: ', num2str(B_HCl)]);
disp(['C_HCl: ', num2str(C_HCl)]);
disp([' ']);
disp(['B_NaCl`: ', num2str(B_NaCl_prime)]);
disp([' ']);
disp(['C_NaCl: ', num2str(C_NaCl)]);
disp([' ']);
disp(['B_NaH2PO4: ', num2str(B_NaH2PO4)]);
disp(['C_NaH2PO4: ', num2str(C_NaH2PO4)]);
disp([' ']);
disp(['B_NaHPO4: ', num2str(B_NaHPO4)]);
disp(['C_NaHPO4: ', num2str(C_NaHPO4)]);
disp([' ']);
disp(['B_NaPO4: ', num2str(B_NaPO4)]);
disp(['C_NaPO4: ', num2str(C_NaPO4)]);
disp([' ']);
disp(['gammaH: ', num2str(gamma_H)]);
disp(['gammaH3PO4: ', num2str(gamma_H3PO4)]);
disp(['gammaH2PO4: ', num2str(gamma_H2PO4)]);
disp(['gammaHPO4: ', num2str(gamma_HPO4)]);
disp(['gammaPO4: ', num2str(gamma_PO4)]);
disp([' ']);
disp(['Kstar1P: ', num2str(Kstar_1P)]);
disp(['Kstar2P: ', num2str(Kstar_2P)]);
disp(['Kstar3P: ', num2str(Kstar_3P)]);
disp([' ']);
disp(['K1P: ', num2str(K_1P)]);
disp(['K2P: ', num2str(K_2P)]);
disp(['K3P: ', num2str(K_3P)]);








