function [vxe,vxo] = analyzeSignal(vn,vx)

vxFlip = flipud(vx(:));          % x[-n] (only valid on a symmetric grid)
vxe = 0.5 * (vx(:) + vxFlip);
vxo = 0.5 * (vx(:) - vxFlip);

end