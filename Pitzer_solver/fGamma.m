%% Function fGamma:
% This equation describes the Debye-Hückel term for the activity 
% coefficient gamma, which is a function of the ionic strength I.
% It's used in the Pitzer model to account for the long-range 
% electrostatic interactions between ions in solution.

function result = fGamma(I)
    % Constants
    A_phi = 0.392; % Debye-Hückel parameter for water at 25°C, typically used in Pitzer models
    B_phi = 1.2; % Another constant in the Debye-Hückel equation

    % Debye-Huckel equation for fGamma
    result = -A_phi .* (sqrt(I) ./ (1 + B_phi .* sqrt(I)) + (2 ./ B_phi) .* log(1 + B_phi .* sqrt(I)));
end