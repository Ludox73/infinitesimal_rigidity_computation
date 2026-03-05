function v = Manda_in_H4(x)
%MANDA_IN_H4 prende un vettore in R4 e lo manda in H4, aggiungendo come 5a
%coordinata quella che serve per fargli avere norma -1
%   Detailed explanation goes here
v=zeros(1,5);
v(1:4)=x;
v(5)=sqrt(1+norm(x)^2);
end