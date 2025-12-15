%% Function gamma_{H2PO4}:
% The equation for gamma_{H2PO4} is similar in structure 
% to the one for gamma_H​ but applies to the dihydrogen phosphate ion 
% (H2PO4−). It includes the Debye-Hückel term fGamma, interaction 
% parameters B_{MX} and C_{MX}​, their derivatives, and specific ion 
% interaction terms PHI_{ij}​ and PSI_{ijk}​.

% It must take into account all these components. Assuming the other 
% necessary functions to calculate fGamma, B_{MX}​, C_{MX}​, B_{MX}′​, and E,
% as well as the Pitzer parameters for the relevant interactions, are all 
% already defined and solved, the function is defined as follows:​ 

function gamma_H2PO4 = CalculateGammaH2PO4(fGamma, m_Na, m_Cl, B_NaH2PO4, C_NaH2PO4, B_NaCl_prime, C_NaCl, Phi_H2PO4Cl, Psi_H2PO4ClNa, E)
    % Calculate the interaction terms
    term1 = 2 .* m_Na .* (B_NaH2PO4 + E .* C_NaH2PO4); % Interaction term for NaH2PO4
    term2 = m_Na .* m_Cl .* (B_NaCl_prime + C_NaCl); % Mixed interaction term for NaCl
    term3 = m_Cl .* (2 .* Phi_H2PO4Cl + m_Na .* Psi_H2PO4ClNa); % Specific ion interaction terms

    % Calculate gamma_H2PO4
    gamma_H2PO4 = exp(fGamma + term1 + term2 + term3);
end