%% Function gamma_H:
% The equation calculates the activity coefficient gamma_H for the 
% hydrogen ion H+ in a solution containing sodium (Na) and  chloride (Cl) 
% ions. The equation incorporates several terms, including the Debye-
% Hückel term fGamma, interaction parameters B_{MX}​, C_{MX}​, and their 
% derivatives, as well as specific ion interaction terms PHI_{ij}​ and 
% PSI_{ijk}​.

% The functions to calculate fGamma, B_{MX}​, C_{MX}​, and their derivatives 
% must have already been defined, and the Pitzer parameters must be
% provided in a tabulated format and stored in a structured format as well. 

function gamma_H = CalculateGammaH(fGamma, m_Cl, m_Na, B_HCl, C_HCl, B_NaCl_prime, C_NaCl, Phi_HNa, Psi_HNaCl, E)
    % Calculate gamma_H using the provided equation
    % Note: B_HCl, C_HCl, B_NaCl_prime, and C_NaCl should be calculated using the respective functions for B, B', and C
    % E should be calculated using the E equation provided earlier
    
    % Calculate the terms in the equation
    term1 = 2 .* m_Cl .* (B_HCl + E .* C_HCl); % Interaction term for HCl
    term2 = m_Na .* m_Cl .* (B_NaCl_prime + C_NaCl); % Mixed interaction term for NaCl
    term3 = m_Na .* (2 .* Phi_HNa + m_Cl .* Psi_HNaCl); % Specific ion interaction terms

    % Calculate gamma_H
    gamma_H = exp(fGamma + term1 + term2 + term3);
end