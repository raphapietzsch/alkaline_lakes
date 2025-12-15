%% Second thermodynamic dissociation constant K_2P:
% The equation for K2P​ defines the thermodynamic equilibrium constant for 
% the dissociation reaction involving H2PO4 dissociating into H+ and 
% HPO42−​, corrected for the ionic strength of the solution. It relates the
% apparent equilibrium constant Kstar_2P​ to the activity coefficients of 
% the involved species (gamma_H​, gamma_HPO4​, and gamma_H2PO4​).

function K_2P = CalculateK_2P(Kstar_2P, gamma_H, gamma_HPO4, gamma_H2PO4)
    % Calculate K_2P using the provided equation
    K_2P = Kstar_2P .* gamma_H .* gamma_HPO4 ./ gamma_H2PO4;
end