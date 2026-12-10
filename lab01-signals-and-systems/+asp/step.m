function [vStepOut] = step(vInput)

vStepOut = zeros(size(vInput));     % fill given array with zeros
vn_zero = find(vInput >= 0);        % find Index who are >= 0
vStepOut(vn_zero) = 1;              % set them to 1

end