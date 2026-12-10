function [vDeltaOut] = delta(vInput)

vDeltaOut = zeros(size(vInput));    % fill given array with zeros
n_zero = find(vInput == 0);         % find Index 0
vDeltaOut(n_zero) = 1;              % set 1 at Index 0

end