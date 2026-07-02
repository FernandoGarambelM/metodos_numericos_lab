% Verificación de las dos soluciones diferentes
clear all;
clc;

% Coeficientes del polinomio original
a_original = [1, 27, 269, 1197, 2250, 1296];

fprintf('=== VERIFICACIÓN DE SOLUCIONES CONFLICTIVAS ===\n');
fprintf('Polinomio original: f(x) = x^5 + 27x^4 + 269x^3 + 1197x^2 + 2250x + 1296\n\n');

%% SOLUCIÓN 1: La que obtuvimos (Octave)
fprintf('--- SOLUCIÓN 1: Octave/Nuestro script ---\n');
raices_octave = [-9, -8, -6, -3, -1];
fprintf('Raíces: -9, -8, -6, -3, -1\n');
fprintf('Factorización: f(x) = (x+1)(x+3)(x+6)(x+8)(x+9)\n');

% Verificar evaluando el polinomio en cada raíz
fprintf('Verificación evaluando f(x) en cada raíz:\n');
for i = 1:length(raices_octave)
    x = raices_octave(i);
    valor = x^5 + 27*x^4 + 269*x^3 + 1197*x^2 + 2250*x + 1296;
    fprintf('f(%d) = %.2e\n', x, valor);
end

% Verificar multiplicando los factores
factores1 = conv(conv(conv(conv([1 1], [1 3]), [1 6]), [1 8]), [1 9]);
fprintf('Coeficientes de (x+1)(x+3)(x+6)(x+8)(x+9): ');
for i = 1:length(factores1)
    fprintf('%g ', factores1(i));
end
fprintf('\n');

fprintf('¿Coinciden con el original? ');
if isequal(a_original, factores1)
    fprintf('SÍ ✓\n');
else
    fprintf('NO ✗\n');
end

%% SOLUCIÓN 2: La propuesta alternativa
fprintf('\n--- SOLUCIÓN 2: Propuesta alternativa ---\n');
fprintf('Raíces: -6, 5+√34, 5-√34, (11+√217)/2, (11-√217)/2\n');

% Calcular las raíces numéricas
raiz1_alt = -6;
raiz2_alt = 5 + sqrt(34);
raiz3_alt = 5 - sqrt(34);
raiz4_alt = (11 + sqrt(217))/2;
raiz5_alt = (11 - sqrt(217))/2;

raices_alternativa = [raiz1_alt, raiz2_alt, raiz3_alt, raiz4_alt, raiz5_alt];

fprintf('Raíces numéricas: ');
for i = 1:length(raices_alternativa)
    fprintf('%.6f ', raices_alternativa(i));
end
fprintf('\n');

% Verificar evaluando el polinomio en cada raíz
fprintf('Verificación evaluando f(x) en cada raíz:\n');
for i = 1:length(raices_alternativa)
    x = raices_alternativa(i);
    valor = x^5 + 27*x^4 + 269*x^3 + 1197*x^2 + 2250*x + 1296;
    fprintf('f(%.6f) = %.2e\n', x, valor);
end

% Verificar multiplicando los factores propuestos
% f(x) = (x+6)(x²-10x-9)(x²-11x-24)
factor1 = [1, 6];                    % (x+6)
factor2 = [1, -10, -9];              % (x²-10x-9)
factor3 = [1, -11, -24];             % (x²-11x-24)

factores2_temp = conv(factor1, factor2);
factores2 = conv(factores2_temp, factor3);

fprintf('Coeficientes de (x+6)(x²-10x-9)(x²-11x-24): ');
for i = 1:length(factores2)
    fprintf('%g ', factores2(i));
end
fprintf('\n');

fprintf('¿Coinciden con el original? ');
if isequal(a_original, factores2)
    fprintf('SÍ ✓\n');
else
    fprintf('NO ✗\n');
end

%% VERIFICACIÓN CRUZADA
fprintf('\n=== ANÁLISIS FINAL ===\n');
fprintf('Coeficientes originales:     ');
for i = 1:length(a_original)
    fprintf('%6g ', a_original(i));
end
fprintf('\n');

fprintf('Solución 1 - Factorización:  ');
for i = 1:length(factores1)
    fprintf('%6g ', factores1(i));
end
fprintf('\n');

fprintf('Solución 2 - Factorización:  ');
for i = 1:length(factores2)
    fprintf('%6g ', factores2(i));
end
fprintf('\n');

% Diferencias
diff1 = a_original - factores1;
diff2 = a_original - factores2;

fprintf('\nDiferencias Solución 1:      ');
for i = 1:length(diff1)
    fprintf('%6.0e ', diff1(i));
end
fprintf('\n');

fprintf('Diferencias Solución 2:      ');
for i = 1:length(diff2)
    fprintf('%6.0e ', diff2(i));
end
fprintf('\n');

%% CONCLUSIÓN
fprintf('\n=== CONCLUSIÓN ===\n');
error1 = norm(diff1);
error2 = norm(diff2);

fprintf('Error total Solución 1: %.2e\n', error1);
fprintf('Error total Solución 2: %.2e\n', error2);

if error1 < 1e-10
    fprintf('✓ Solución 1 es CORRECTA (error despreciable)\n');
else
    fprintf('✗ Solución 1 tiene errores significativos\n');
end

if error2 < 1e-10
    fprintf('✓ Solución 2 es CORRECTA (error despreciable)\n');
else
    fprintf('✗ Solución 2 tiene errores significativos\n');
end

%% VERIFICACIÓN ADICIONAL: ¿Es posible que sean el mismo polinomio?
fprintf('\n=== VERIFICACIÓN ADICIONAL ===\n');
fprintf('¿Podrían ser representaciones del mismo polinomio?\n');

% Ordenar las raíces para comparar
raices1_ord = sort(raices_octave);
raices2_ord = sort(raices_alternativa);

fprintf('Raíces Solución 1 (ordenadas): ');
for i = 1:length(raices1_ord)
    fprintf('%.6f ', raices1_ord(i));
end
fprintf('\n');

fprintf('Raíces Solución 2 (ordenadas): ');
for i = 1:length(raices2_ord)
    fprintf('%.6f ', raices2_ord(i));
end
fprintf('\n');

% Comparar si las raíces son similares (dentro de tolerancia)
tolerancia_comp = 1e-10;
son_similares = true;
for i = 1:length(raices1_ord)
    if abs(raices1_ord(i) - raices2_ord(i)) > tolerancia_comp
        son_similares = false;
        break;
    end
end

if son_similares
    fprintf('✓ Las raíces son prácticamente idénticas\n');
else
    fprintf('✗ Las raíces son diferentes\n');
    fprintf('Diferencias en las raíces:\n');
    for i = 1:length(raices1_ord)
        diff_raiz = abs(raices1_ord(i) - raices2_ord(i));
        fprintf('  Raíz %d: diferencia = %.6f\n', i, diff_raiz);
    end
end
