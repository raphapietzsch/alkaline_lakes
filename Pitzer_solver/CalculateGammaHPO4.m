%% Function gamma_HPO4:
% The equation for gamma_{HPO4}​ calculates the activity coefficient for 
% the hydrogen phosphate ion (HPO42−) in a solution containing sodium 
% (Na+) and chloride (Cl−) ions. This equation includes a factor of 4 for 
% the Debye-Hückel term fGamma, which accounts for the squared charge of 
% the HPO42− ion, and it involves interaction parameters B_{MX}​, C_{MX}, 
% their derivatives, and specific ion interaction terms PHI_{ij​} and 
% PSI_{ijk​}.

% It is defined in a similar way to the other "gamma_{}" functions for 
% hydrogen, hydrogen diphosphate and phosphate ions, but making sure to 
% adjust for the factor of 4 in the Debye-Hückel term and the
% interaction parameters:

function gamma_HPO4 = CalculateGammaHPO4(fGamma, m_Na, m_Cl, B_NaHPO4, C_NaHPO4, B_NaCl_prime, C_NaCl, Phi_HPO4Cl, Psi_HPO4ClNa, E)
    % Calculate the interaction terms
    term1 = 2 .* m_Na .* (B_NaHPO4 + E .* C_NaHPO4); % Interaction term for NaHPO4
    term2 = m_Na .* m_Cl * (4 .* B_NaCl_prime + 2 .* C_NaCl); % Mixed interaction term for NaCl, adjusted for charge
    term3 = m_Cl .* (2 .* Phi_HPO4Cl + m_Na .* Psi_HPO4ClNa); % Specific ion interaction terms

    % Calculate gamma_HPO4
    gamma_HPO4 = exp(4 * fGamma + term1 + term2 + term3);
end
