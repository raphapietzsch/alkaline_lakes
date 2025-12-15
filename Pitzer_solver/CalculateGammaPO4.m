%% Function gamma_PO4:
% The equation for gamma_{PO4}​ calculates the activity coefficient for the
% phosphate ion (PO43−) in a solution containing sodium (Na+) and chloride
% (Cl−) ions. This equation includes a factor of 99 for the Debye-Hückel
% term fGamma, reflecting the cubed charge of the PO43− ion. It involves 
% interaction parameters B_{MX​}, C_{MX}​, their derivatives, and specific 
% ion interaction terms PHI_{ij}​ and PSI_{ijk}​.

% This function adjusts for the factor of 9 in the Debye-Hückel term and
% the interaction parameters. 


function gamma_PO4 = CalculateGammaPO4(fGamma, m_Na, m_Cl, B_NaPO4, C_NaPO4, B_NaCl_prime, C_NaCl, Phi_PO4Cl, Psi_PO4ClNa, E)
    % Calculate the interaction terms
    term1 = 2 .* m_Na .* (B_NaPO4 + E .* C_NaPO4); % Interaction term for NaPO4
    term2 = m_Na .* m_Cl .* (9 .* B_NaCl_prime + 3 .* C_NaCl); % Mixed interaction term for NaCl, adjusted for charge
    term3 = m_Cl .* (2 .* Phi_PO4Cl + m_Na .* Psi_PO4ClNa); % Specific ion interaction terms

    % Calculate gamma_PO4
    gamma_PO4 = exp(9 * fGamma + term1 + term2 + term3);
end