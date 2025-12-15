%% First apparent (or stoichiometric) dissociation constant, K_1P 
% of the phosphoric acid.
% This function will compute Kstar_{1P} for the given ionic strength (I), 
% taking into account both the square root and linear terms of I.

function Kstar_1P = CalculateKstar_1P(I)
    % Calculate Kstar_1P using the corrected equation
    Kstar_1P = 2.146 - 0.5136 .* sqrt(I) + 0.1606 .* I;
end