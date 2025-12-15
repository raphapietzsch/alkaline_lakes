%% Function E:
% The equation for E represents the sum of the absolute values of the 
% product of the molal concentration (m_i​) and the charge (Z_i​) of each 
% ion i in the solution, divided by 2. It is typically calculated based on
% the total composition of the solution, considering all ions present. The
% value of E reflects the cumulative effect of all ions in the solution
% and their electrostatic interactions.

function E = CalculateE(m, Z)
    % Calculates E
    % m is an array of molal concentrations for each ion
    % Z is an array of charges for each ion

    % Ensure m and Z are row vectors for consistent element-wise multiplication
    m = m(:)';
    Z = Z(:)';

    % Example: 
    % m = [0.1, 0.2]; % Example molal concentrations for two ions
    % Z = [1, -1]; % Corresponding charges for those ions
    % The above information must be provided in the script/code

    % Calculate the sum of |m_i * Z_i| for all ions
    sumProduct = sum(abs(m .* Z));

    % Divide by 2 to get E
    E = sumProduct ./ 2;
end