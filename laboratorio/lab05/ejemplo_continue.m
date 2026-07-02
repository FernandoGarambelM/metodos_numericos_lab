% Ejemplo del uso de continue
for i = 1:10
    if mod(i,2) == 0
        continue;  % Si es par, salta al siguiente ciclo
    endif
    disp(["Número impar: ", num2str(i)]);
endfor

