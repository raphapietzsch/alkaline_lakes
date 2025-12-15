%% First thermodynamic dissociation constant K_1P:
% The equation for K1P​ defines the thermodynamic equilibrium constant for 
% the dissociation reaction involving H3PO4 dissociating into H+ and 
% H2​PO4−​, corrected for the ionic strength of the solution. It relates the
% apparent equilibrium constant Kstar_1P​ to the activity coefficients of 
% the involved species (gamma_H​, gamma_H2PO4​, and gamma_H3PO4​).

function K_1P = CalculateK_1P(Kstar_1P, gamma_H, gamma_H2PO4, gamma_H3PO4)
    % Calculate K_1P using the provided equation
    K_1P = Kstar_1P .* gamma_H .* gamma_H2PO4 ./ gamma_H3PO4;
end