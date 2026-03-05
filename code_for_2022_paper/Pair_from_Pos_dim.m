function [a,b] = Pair_from_Pos_dim(pos,dim1)
%POS_TO_PAIR Summary of this function goes here
%   Detailed explanation goes here
a=floor((pos-1)/dim1)+1;
b=mod(pos-1,dim1)+1;
end

