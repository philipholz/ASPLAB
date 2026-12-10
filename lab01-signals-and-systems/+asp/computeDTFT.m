function [vX] = computeDTFT(vn, vx, vw)

mE = exp(-j * vw(:) * vn(:).');
vX = mE * vx(:);

end