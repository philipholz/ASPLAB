function [vOut] = weightedMA(vSignal, sampleLength, vWeights)

    vWeights = vWeights(:); 

    if abs(sum(vWeights) - 1) > 1e-12
        error('sum of weights must be equal to 1!');
    end

    if max(abs(vWeights - flip(vWeights))) > 1e-12
        error('weigths array must be symmetrically')
    end

    if numel(vWeights) ~= sampleLength
        error('number of weights must be equal to sampleLength!');
    end

    N = numel(vSignal);   
    sHalf = floor(sampleLength/2);
    vOut = zeros(size(vSignal));
    vBuffer = zeros(sampleLength, 1);

    for i = sHalf+1 : N-sampleLength+sHalf+1
        vBuffer = vSignal(i-sHalf : i-sHalf+sampleLength-1);
        vOut(i) = sum(vBuffer .* vWeights);
    end

end