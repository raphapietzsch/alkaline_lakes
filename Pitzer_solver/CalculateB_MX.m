%% Function B_{MX}:
% This equation calculates the interaction parameter B_{MX}​ in the Pitzer 
% model for a binary electrolyte MX. It involves the Pitzer parameters 
% βMX(0)​ and βMX(1)​, the ionic strength I, and the parameter α1​, which is 
% often set to a constant value (e.g., 2.0) in Pitzer equations.

function B_MX = CalculateB_MX(beta0_MX, beta1_MX, I, alpha1)
    % Calculate B_MX using the provided equation
    B_MX = beta0_MX + (2 * beta1_MX ./ (alpha1^2 .* I)) .* (1 - (1 + alpha1 .* sqrt(I)) .* exp(-alpha1 .* sqrt(I)));
end
