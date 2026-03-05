function R = Rifl_vett_hyp(P)
%RIFL_VETT_HYP Questa funzione prende un vettore in R^5 con norma -1
% (ossia un vettore in H^4) e restituisce l'isometria che corrispone allo
% specchiare per il piano che lo contiene ed e' ortogonale alla retta che
% congiunge l'origine di H^4 con esso.
P_real=P(1:4);
b=P(5);
origin=[0;0;0;0;1];
H=null(P_real');

% I find the isometry that translate P in the origin along the axis that
% passes through the origin and P

M=[H; zeros(1,3)];
L=[M, P, origin];
N=eye(5);
N(4:5,4:5)=[0, -1; 1, 2*b];

M=L*N*L^-1;

% I find the relflection centered in zero
L=[[H; zeros(1,3)], [P_real;0], origin];
R=L*diag([1,1,1,-1,1])*L^-1;

% The right composition is f

R= M^-1*R*M;

end

