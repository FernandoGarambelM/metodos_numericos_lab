% Método de Bairstow para encontrar las raíces del polinomio
% f(x) = x^5 + 27x^4 + 269x^3 + 1197x^2 + 2250x + 1296

clear all;
clc;

% Coeficientes del polinomio (orden descendente)
a = [1, 27, 269, 1197, 2250, 1296];
n = length(a) - 1; % grado del polinomio

% Valores iniciales
p = 1.0;
q = 1.0;
tolerancia = 1e-6;
max_iter = 100;

fprintf('=== MÉTODO DE BAIRSTOW ===\n');
fprintf('Polinomio: f(x) = x^5 + 27x^4 + 269x^3 + 1197x^2 + 2250x + 1296\n');
fprintf('Aproximaciones iniciales: p0 = %.1f, q0 = %.1f\n\n', p, q);

% Función para realizar la división sintética y calcular b y c
function [b, c] = division_sintetica(a, p, q)
    n = length(a) - 1;
    b = zeros(1, n+1);
    c = zeros(1, n+1);
    
    % Calcular coeficientes b
    b(1) = a(1);
    if n >= 1
        b(2) = a(2) + p * b(1);
    end
    
    for i = 3:n+1
        b(i) = a(i) + p * b(i-1) + q * b(i-2);
    end
    
    % Calcular coeficientes c
    c(1) = b(1);
    if n >= 1
        c(2) = b(2) + p * c(1);
    end
    
    for i = 3:n
        c(i) = b(i) + p * c(i-1) + q * c(i-2);
    end
end

% Función principal del método de Bairstow
function [todas_raices] = bairstow(a, p_inicial, q_inicial, tol, max_iter)
    todas_raices = [];
    coeff = a;
    
    while length(coeff) > 3
        p = p_inicial;
        q = q_inicial;
        
        fprintf('\n--- Buscando factor cuadrático ---\n');
        fprintf('Polinomio actual de grado %d\n', length(coeff)-1);
        fprintf('Coeficientes: ');
        for i = 1:length(coeff)
            fprintf('%.4f ', coeff(i));
        end
        fprintf('\n\n');
        
        for iter = 1:max_iter
            [b, c] = division_sintetica(coeff, p, q);
            
            bn = b(end);
            bn1 = b(end-1);
            
            % Sistema de ecuaciones lineales para delta_p y delta_q
            if length(c) >= 2
                cn1 = c(end-1);
                cn2 = c(end-2);
            else
                cn1 = 0;
                cn2 = 0;
            end
            
            % Determinante del sistema
            det = cn2^2 - cn1^2 + q * cn2;
            
            if abs(det) < 1e-15
                fprintf('Error: Determinante muy pequeño en iteración %d\n', iter);
                break;
            end
            
            % Resolver el sistema usando la regla de Cramer
            delta_p = (bn1 * cn2 - bn * cn1) / det;
            delta_q = (bn * cn2 - bn1 * cn1) / det;
            
            % Actualizar p y q
            p_new = p + delta_p;
            q_new = q + delta_q;
            
            fprintf('Iteración %2d: p = %10.6f, q = %10.6f, Δp = %10.6f, Δq = %10.6f\n', ...
                    iter, p_new, q_new, delta_p, delta_q);
            
            % Verificar convergencia
            if abs(delta_p) < tol && abs(delta_q) < tol
                fprintf('Convergencia alcanzada en iteración %d\n', iter);
                
                % Resolver ecuación cuadrática x^2 + px + q = 0
                discriminante = p_new^2 - 4*q_new;
                
                if discriminante >= 0
                    raiz1 = (-p_new + sqrt(discriminante)) / 2;
                    raiz2 = (-p_new - sqrt(discriminante)) / 2;
                    fprintf('Raíces reales: %.6f, %.6f\n', raiz1, raiz2);
                else
                    parte_real = -p_new / 2;
                    parte_imag = sqrt(-discriminante) / 2;
                    fprintf('Raíces complejas: %.6f + %.6fi, %.6f - %.6fi\n', ...
                            parte_real, parte_imag, parte_real, parte_imag);
                    raiz1 = parte_real + 1i * parte_imag;
                    raiz2 = parte_real - 1i * parte_imag;
                end
                
                todas_raices = [todas_raices, raiz1, raiz2];
                
                % Deflación: usar coeficientes b (sin los dos últimos)
                coeff = b(1:end-2);
                break;
            end
            
            p = p_new;
            q = q_new;
        end
        
        if iter == max_iter
            fprintf('\n¡ADVERTENCIA! No se alcanzó convergencia después de %d iteraciones\n', max_iter);
            fprintf('Valores finales: p = %.6f, q = %.6f\n', p, q);
            fprintf('Últimos incrementos: Δp = %.6f, Δq = %.6f\n', delta_p, delta_q);
            
            % Intentar con diferentes valores iniciales
            fprintf('\n--- Intentando con valores iniciales diferentes ---\n');
            
            % Probar diferentes combinaciones de valores iniciales
            valores_prueba = [-1, -0.5, 0.5, 2, -2, 1.5, -1.5];
            convergido = false;
            
            for ip = 1:length(valores_prueba)
                for iq = 1:length(valores_prueba)
                    p_test = valores_prueba(ip);
                    q_test = valores_prueba(iq);
                    
                    fprintf('Probando p0 = %.1f, q0 = %.1f\n', p_test, q_test);
                    
                    p = p_test;
                    q = q_test;
                    
                    % Intentar convergencia con estos nuevos valores
                    for iter2 = 1:max_iter
                        [b, c] = division_sintetica(coeff, p, q);
                        
                        bn = b(end);
                        bn1 = b(end-1);
                        
                        if length(c) >= 2
                            cn1 = c(end-1);
                            cn2 = c(end-2);
                        else
                            cn1 = 0;
                            cn2 = 0;
                        end
                        
                        det = cn2^2 - cn1^2 + q * cn2;
                        
                        if abs(det) < 1e-15
                            break;
                        end
                        
                        delta_p = (bn1 * cn2 - bn * cn1) / det;
                        delta_q = (bn * cn2 - bn1 * cn1) / det;
                        
                        p = p + delta_p;
                        q = q + delta_q;
                        
                        if abs(delta_p) < tol && abs(delta_q) < tol
                            fprintf('¡CONVERGENCIA ALCANZADA! con p0 = %.1f, q0 = %.1f\n', p_test, q_test);
                            fprintf('Iteraciones adicionales necesarias: %d\n', iter2);
                            convergido = true;
                            
                            % Resolver ecuación cuadrática
                            discriminante = p^2 - 4*q;
                            
                            if discriminante >= 0
                                raiz1 = (-p + sqrt(discriminante)) / 2;
                                raiz2 = (-p - sqrt(discriminante)) / 2;
                                fprintf('Raíces reales: %.6f, %.6f\n', raiz1, raiz2);
                            else
                                parte_real = -p / 2;
                                parte_imag = sqrt(-discriminante) / 2;
                                fprintf('Raíces complejas: %.6f + %.6fi, %.6f - %.6fi\n', ...
                                        parte_real, parte_imag, parte_real, parte_imag);
                                raiz1 = parte_real + 1i * parte_imag;
                                raiz2 = parte_real - 1i * parte_imag;
                            end
                            
                            todas_raices = [todas_raices, raiz1, raiz2];
                            coeff = b(1:end-2);
                            break;
                        end
                    end
                    
                    if convergido
                        break;
                    end
                end
                if convergido
                    break;
                end
            end
            
            if ~convergido
                fprintf('\n¡ERROR CRÍTICO!\n');
                fprintf('No se pudo encontrar convergencia incluso con diferentes valores iniciales.\n');
                fprintf('Posibles causas:\n');
                fprintf('1. El polinomio puede tener raíces muy cercanas o múltiples\n');
                fprintf('2. Problemas de condicionamiento numérico\n');
                fprintf('3. Se necesita mayor precisión o más iteraciones\n\n');
                
                fprintf('RECOMENDACIONES:\n');
                fprintf('1. Aumentar el número máximo de iteraciones\n');
                fprintf('2. Usar mayor precisión (tolerancia menor)\n');
                fprintf('3. Intentar factorización por otros métodos\n');
                fprintf('4. Verificar si hay errores en los coeficientes del polinomio\n');
                
                % Como último recurso, usar el método incorporado de Octave
                fprintf('\n--- SOLUCIÓN ALTERNATIVA: Método incorporado ---\n');
                raices_octave = roots(a);
                fprintf('Raíces encontradas por el método incorporado de Octave:\n');
                for i = 1:length(raices_octave)
                    if isreal(raices_octave(i))
                        fprintf('Raíz %d: %.6f\n', i, real(raices_octave(i)));
                    else
                        fprintf('Raíz %d: %.6f + %.6fi\n', i, real(raices_octave(i)), imag(raices_octave(i)));
                    end
                end
                todas_raices = [todas_raices, raices_octave'];
                return;
            end
            break;
        end
    end
    
    % Manejar los coeficientes restantes
    if length(coeff) == 3
        % Ecuación cuadrática restante: coeff(1)x^2 + coeff(2)x + coeff(3) = 0
        fprintf('\n--- Resolviendo ecuación cuadrática restante ---\n');
        fprintf('%.4fx^2 + %.4fx + %.4f = 0\n', coeff(1), coeff(2), coeff(3));
        
        a_quad = coeff(1);
        b_quad = coeff(2);
        c_quad = coeff(3);
        
        discriminante = b_quad^2 - 4*a_quad*c_quad;
        
        if discriminante >= 0
            raiz1 = (-b_quad + sqrt(discriminante)) / (2*a_quad);
            raiz2 = (-b_quad - sqrt(discriminante)) / (2*a_quad);
            fprintf('Raíces reales: %.6f, %.6f\n', raiz1, raiz2);
        else
            parte_real = -b_quad / (2*a_quad);
            parte_imag = sqrt(-discriminante) / (2*a_quad);
            fprintf('Raíces complejas: %.6f + %.6fi, %.6f - %.6fi\n', ...
                    parte_real, parte_imag, parte_real, parte_imag);
            raiz1 = parte_real + 1i * parte_imag;
            raiz2 = parte_real - 1i * parte_imag;
        end
        
        todas_raices = [todas_raices, raiz1, raiz2];
        
    elseif length(coeff) == 2
        % Ecuación linear restante: coeff(1)x + coeff(2) = 0
        fprintf('\n--- Resolviendo ecuación linear restante ---\n');
        fprintf('%.4fx + %.4f = 0\n', coeff(1), coeff(2));
        
        raiz = -coeff(2) / coeff(1);
        fprintf('Raíz: %.6f\n', raiz);
        todas_raices = [todas_raices, raiz];
    end
end

% Ejecutar el método
raices = bairstow(a, p, q, tolerancia, max_iter);

% Mostrar resultados finales
fprintf('\n=== RESULTADOS FINALES ===\n');
fprintf('Todas las raíces del polinomio:\n');
for i = 1:length(raices)
    if isreal(raices(i))
        fprintf('Raíz %d: %.6f\n', i, real(raices(i)));
    else
        fprintf('Raíz %d: %.6f + %.6fi\n', i, real(raices(i)), imag(raices(i)));
    end
end

% Verificación: evaluar el polinomio en cada raíz
fprintf('\n=== VERIFICACIÓN ===\n');
fprintf('Evaluando f(x) en cada raíz:\n');
for i = 1:length(raices)
    x = raices(i);
    valor = x^5 + 27*x^4 + 269*x^3 + 1197*x^2 + 2250*x + 1296;
    if isreal(valor) && abs(imag(valor)) < 1e-10
        valor = real(valor);
    end
    
    if isreal(raices(i))
        fprintf('f(%.6f) = %.2e\n', real(raices(i)), valor);
    else
        fprintf('f(%.6f + %.6fi) = %.2e\n', real(raices(i)), imag(raices(i)), valor);
    end
end
