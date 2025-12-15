%% Third apparent (or stoichiometric) dissociation constant, K_3P 
% of the phosphoric acid.
% This function will compute Kstar_{3P} for the given ionic strength (I), 
% taking into the influence of I through multiple terms.


function Kstar_3P = CalculateKstar_3P(I)
    % Calculate Kstar_3P using the provided equation
    Kstar_3P = 12.35 - 2.0992 .* sqrt(I) + 0.9318 .* I - 0.1291 .* I^(3/2);
end