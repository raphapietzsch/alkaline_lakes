%% Function B_MX_prime:
% This equation calculates the derivative of the interaction parameter 
% B_{MX}​, denoted as B_{MX}′​, with respect to the ionic strength I. It's 
% another component in the Pitzer model that helps account for the 
% variation of interaction parameters with ionic strength. The equation 
% involves βMX(1)​, I, and α1​, similar to the B_MX equation but with a 
% different expression.

function B_MX_prime = CalculateB_MX_prime(beta1_MX, I, alpha1)
    % Calculate B_MX_prime using the provided equation
    B_MX_prime = (2 * beta1_MX ./ (alpha1^2 .* I^2)) .* (-1 + (1 + alpha1 .* sqrt(I) + (alpha1^2) .* I) .* exp(-alpha1 .* sqrt(I)));
end