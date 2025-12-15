%% Third thermodynamic dissociation constant K_3P:
% The equation for K3P​ defines the thermodynamic equilibrium constant for 
% the dissociation reaction involving HPO4 dissociating into H+ and 
% PO43−​, corrected for the ionic strength of the solution. It relates the
% apparent equilibrium constant Kstar_3P​ to the activity coefficients of 
% the involved species (gamma_H​, gamma_PO4​, and gamma_HPO4​). 

function K_3P = CalculateK_3P(Kstar_3P, gamma_H, gamma_PO4, gamma_HPO4)
    % Calculate K_3P using the provided equation
    K_3P = Kstar_3P .* gamma_H .* gamma_PO4 ./ gamma_HPO4;
end