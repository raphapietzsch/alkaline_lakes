%% Second apparent (or stoichiometric) dissociation constant, K_2P 
% of the phosphoric acid.
% This function will compute Kstar_{2P} for the given ionic strength (I), 
% taking into the influence of I through multiple terms.

function Kstar_2P = CalculateKstar_2P(I)
    % Calculate Kstar_2P using the provided equation
    Kstar_2P = 7.198 - 1.4040 .* sqrt(I) + 0.6168 .* I - 0.08114 .* I^(3/2);
end