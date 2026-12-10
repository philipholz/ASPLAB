function [vOut] = movingMedian(vSignal, sampleLength)

    N = numel(vSignal);   
    sHalf = floor(sampleLength/2);
    vOut = zeros(size(vSignal));
    vBuffer = zeros(sampleLength, 1);

    for i = 1:N
        vBuffer = vSignal(max(1, i-sHalf) : min(i+sHalf, N));
        vOut(i) = median(vBuffer);
    end

end