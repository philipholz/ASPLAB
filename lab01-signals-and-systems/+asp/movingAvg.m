function [vOut] = movingAvg(vSignal, sampleLength)

    N = numel(vSignal);    
    vOut = zeros(size(vSignal));
    vBuffer = zeros(sampleLength, 1);

    for i = 1:N
        vBuffer = vSignal(i: min(i+sampleLength-1, N));
        vOut(i) = mean(vBuffer);
    end

% using N replaces the following: 
% sampleLength shrinks, when i > numel(vSignal) - sampleLength 
%   for i = (numel(vSignal) - sampleLength + 2):numel(vSignal)
%        vBuffer = vSignal(i:numel(vSignal));
%        vOut(i) = mean(vBuffer);
%    end

end