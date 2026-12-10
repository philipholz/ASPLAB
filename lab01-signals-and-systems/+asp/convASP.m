function [vconOut] = convASP(vInput1, vInput2)
%CONVASP  Convolution of two finite-length sequences.
%
%   vconOut = convASP(vInput1, vInput2) returns the linear convolution
%   of the two input vectors.

    vInput1 = vInput1(:); 
    vInput2 = vInput2(:);
    size1 = numel(vInput1);
    size2 = numel(vInput2);
    sizeOut = size1+size2-1;
    vconOut = zeros(sizeOut, 1);
    
    for i = 1:sizeOut
        for j = 1:size1
            m = i - j + 1;
            if m >= 1 && m <= size2
                vconOut(i) = vconOut(i) + vInput1(j) * vInput2(m);
            end
        end
    end

    vconOut = vconOut.';

end