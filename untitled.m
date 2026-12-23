m = 6e-2;
m_p = 17e-3;
L = 0.25;
g = 9.81;
k_f = 4e-3;
b_theta = 1e-3;

I = (1/3) * m * L^2;
u_e = sqrt((m_p * g) / k_f);
theta_e = pi / 2;


%last part
K=2;
k_f_nom = 0.004;
u_0 = sqrt(m_p * g / k_f_nom); 
kf_vals = [0.8 * k_f_nom, k_f_nom, 1.2 * k_f_nom];
labels  = {'k_f = 0.0032 (-20%)', 'k_f = 0.0040 (Nominal)', 'k_f = 0.0048 (+20%)'};
colors  = {'b', 'k', 'r'};
figure;
hold on;
grid on;

t = 0:0.01:20;

for i = 1:3
    k_f = kf_vals(i);
    num = 2 * k_f * L * u_0;
    den = [I, b_theta, 0];
    G = tf(num, den);
    
    T = G / (1 + K * G);
    
    [y, t_out] = step(T, t);
    y_total = y + pi/2;
    
    plot(t_out, y_total, 'Color', colors{i}, 'LineWidth', 1.5, 'DisplayName', labels{i});
end

title('Effect of \pm20% variation in k_f (with fixed \omega_{m0})');
xlabel('Time (s)');
ylabel('\theta (rad)');
legend('show', 'Location', 'best');