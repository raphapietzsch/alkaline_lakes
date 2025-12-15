%% Function C_MX:
% The equation for C_{MX} involves the Pitzer parameter Cϕ_{MX} and the 
% charges of the ions Z_M and Z_X​. This term is used in the Pitzer model 
% to account for the short-range interactions between ion triplets in a 
% solution.

function C_MX = CalculateC_MX(Cphi_MX, Z_M, Z_X)
    % Calculate C_MX using the provided equation
    C_MX = Cphi_MX ./ (2 .* sqrt(abs(Z_M .* Z_X)));
end