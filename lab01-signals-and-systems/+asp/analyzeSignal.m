function [vxe,vxo] = analyzeSignal(vn,vx)

x_flipped = fliplr(vx);
vxe = 0.5 * (vx + conj(x_flipped));
vxo = 0.5 * (vx - conj(x_flipped));

end