% Valores de paso (h) dados en la tabla
h_vals = [0.5; 0.1; 0.05; 0.01; 0.005; 0.001];

% Punto de evaluación
x = 2;

% Valor exacto de f'(2) y f''(2) usando doble precisión estándar (aprox. 16 dígitos)
exact_val = exp(x);

% Inicializar vectores para almacenar los errores
err_d1_6 = zeros(length(h_vals), 1);
err_d1_8 = zeros(length(h_vals), 1);
err_d2_6 = zeros(length(h_vals), 1);
err_d2_8 = zeros(length(h_vals), 1);

% Bucle para calcular aproximaciones y errores con diferentes h
for i = 1:length(h_vals)
    h = h_vals(i);

    % ==========================================
    % CÁLCULOS CON 6 DÍGITOS
    % ==========================================
    digits(6); % Forzar la precisión a 6 dígitos significativos

    % Evaluar la función con vpa
    f_plus_6  = vpa(exp(x + h));
    f_minus_6 = vpa(exp(x - h));
    f_x_6     = vpa(exp(x));
    h_vpa_6   = vpa(h);

    % Aproximaciones usando diferencias centrales
    df1_6 = (f_plus_6 - f_minus_6) / (2 * h_vpa_6);
    df2_6 = (f_plus_6 - 2*f_x_6 + f_minus_6) / (h_vpa_6^2);

    % Calcular error absoluto y convertir a double para la tabla
    err_d1_6(i) = abs(double(df1_6) - exact_val);
    err_d2_6(i) = abs(double(df2_6) - exact_val);

    % ==========================================
    % CÁLCULOS CON 8 DÍGITOS
    % ==========================================
    digits(8); % Forzar la precisión a 8 dígitos significativos

    % Evaluar la función con vpa
    f_plus_8  = vpa(exp(x + h));
    f_minus_8 = vpa(exp(x - h));
    f_x_8     = vpa(exp(x));
    h_vpa_8   = vpa(h);

    % Aproximaciones usando diferencias centrales
    df1_8 = (f_plus_8 - f_minus_8) / (2 * h_vpa_8);
    df2_8 = (f_plus_8 - 2*f_x_8 + f_minus_8) / (h_vpa_8^2);

    % Calcular error absoluto
    err_d1_8(i) = abs(double(df1_8) - exact_val);
    err_d2_8(i) = abs(double(df2_8) - exact_val);
end

% Restaurar la precisión por defecto de MATLAB (generalmente 32)
digits(32); 

% ==========================================
% MOSTRAR RESULTADOS EN TABLAS
% ==========================================

fprintf('\n=== TABLA DE ERRORES PARA LA PRIMERA DERIVADA f''(2) ===\n');
Tabla_Primera_Derivada = table(h_vals, err_d1_6, err_d1_8, ...
    'VariableNames', {'h', 'Error_6_Digitos', 'Error_8_Digitos'});
disp(Tabla_Primera_Derivada);

fprintf('\n=== TABLA DE ERRORES PARA LA SEGUNDA DERIVADA f''''(2) ===\n');
Tabla_Segunda_Derivada = table(h_vals, err_d2_6, err_d2_8, ...
    'VariableNames', {'h', 'Error_6_Digitos', 'Error_8_Digitos'});
disp(Tabla_Segunda_Derivada);