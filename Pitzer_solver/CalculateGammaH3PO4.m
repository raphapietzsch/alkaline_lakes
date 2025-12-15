%% Function gamma_H3PO4:
% The given equation calculates the activity coefficient gamma_{H3PO4}​ for
% phosphoric acid (H3PO4) in a solution containing sodium ions (Na+). The
% term lambda_{H3PO4Na}​ represents an interaction parameter between 
% H3PO4 and Na+.

% It is defined as a function that takes the molal concentration of sodium
% m_{Na} and the interaction parameter lambda_{H3PO4Na}​​ as inputs and 
% returns lambda_{H3PO4Na}​​. Assuming lambda_{H3PO4Na}​​ is already provided 
% from a table of parameters, the function is as follows:

function gamma_H3PO4 = CalculateGammaH3PO4(m_Na, lambda_H3PO4Na)
    % Calculate gamma_H3PO4 using the provided equation
    gamma_H3PO4 = exp(2 .* m_Na .* lambda_H3PO4Na);
end
