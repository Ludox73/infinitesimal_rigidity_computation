A = sym( [
    1/2  -1/2   1/2   1/2   0;
    1/2   1/2  -1/2   1/2   0;
    1/2  -1/2  -1/2  -1/2   0;
    1/2   1/2   1/2  -1/2   0;
    0     0     0     0     1
]);

B = sym( [
   -7/2   3/2   3/2   3/2   3*sqrt(2);
   -3/2   1/2   1/2  -1/2   sqrt(2);
    3/2   1/2  -1/2  -1/2  -sqrt(2);
    3/2  -1/2   1/2  -1/2  -sqrt(2);
   -3*sqrt(2)  sqrt(2)  sqrt(2)  sqrt(2)  5
]);

J = sym(diag([1,1,1,1,-1]));

syms D_1 [5,5]
syms D_2 [5,5]

eq_tangency_D_1 = simplify(D_1.' * J * A + (J*A)' * D_1);
eq_tangency_D_2 = simplify(D_2.' * J * B + (J*B)' * D_2);

Am = inv(A);
Bm = inv(B);

D_Am = - Am * D_1 * Am;
D_Bm = - Bm * D_2 * Bm;


eq_relation = simplify(D_Am*Am*Bm*Bm*A*Bm*Bm*Am*Am*B + ...
Am*D_Am*Bm*Bm*A*Bm*Bm*Am*Am*B + ...
Am*Am*D_Bm*Bm*A*Bm*Bm*Am*Am*B + ...
Am*Am*Bm*D_Bm*A*Bm*Bm*Am*Am*B + ...
Am*Am*Bm*Bm*D_1*Bm*Bm*Am*Am*B + ...
Am*Am*Bm*Bm*A*D_Bm*Bm*Am*Am*B + ...
Am*Am*Bm*Bm*A*Bm*D_Bm*Am*Am*B + ...
Am*Am*Bm*Bm*A*Bm*Bm*D_Am*Am*B + ...
Am*Am*Bm*Bm*A*Bm*Bm*Am*D_Am*B + ...
Am*Am*Bm*Bm*A*Bm*Bm*Am*Am*D_2);


system = sym(zeros(25*3, 2*5*5));

eq_matrices = [eq_tangency_D_1; eq_tangency_D_2; eq_relation];
equations = reshape(eq_matrices.',1,[]);

var_matrices = [D_1; D_2];
variables = reshape(var_matrices.',1,[]);


for index_equation = 1:75
    for index_variable = 1:50
        c= coeffs(equations(index_equation), variables(index_variable), "All");
        if length(c)==2
            system(index_equation, index_variable) = c(1);
        end
    end
end

% Finally we compute the dimension of the infinitesimal deformations as the
% dimension of the kernel of these equations minus the dimension of the 
% deformations given by conjugation (it is 10 because of Proposition 14) 

dimension_infinitesimal_rigidity = 50-10-rank(system)