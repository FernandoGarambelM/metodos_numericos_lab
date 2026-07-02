% main.m
a = [1296, 2250, 1197, 269, 27, 1];  % Coeficientes del polinomio
r0 = 1; q0 = 1; 
tol = 1e-6; maxiter = 100;

disp("Raíces aproximadas:")
disp(bairstow(a, r0, q0, tol, maxiter))

