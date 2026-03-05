function A = Riflessione_ortogonale_Associata_vettore_positivo(x)
%RIFLESSIONE_ORTOGONALE_ASSOCIATA Prende un vettore in H4 e restituisce la
%matrice in O(4,1) che rappresenta la riflessione ortogonale
B=eye(5,5);
B(5,5)=-1;
n=norm(x)^2-2*x(5)^2;
A=eye(5,5)-2*(x*x')*B/n;

p=A*[0;0;0;0;1];
if p(5)<0
    A=B*A;
end
end