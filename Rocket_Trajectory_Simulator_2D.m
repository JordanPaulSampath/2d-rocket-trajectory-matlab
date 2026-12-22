% 2D Rocket Trajectory Simulator: Ideal vs. Atmospheric Drag
clc; clear; close all;

% --- 1. Rocket & Environment Parameters ---
v0 = 250;          % Launch speed (m/s)
theta = 45;        % Launch angle (degrees)
g = 9.81;          % Gravity (m/s^2)
rho = 1.225;       % Air density at sea level (kg/m^3)
Cd = 0.35;         % Drag coefficient (dimensionless)
A = 0.05;          % Cross-sectional area (m^2)
m = 15;            % Rocket mass (kg)
dt = 0.05;         % Time step (seconds)

% --- 2. Ideal Trajectory (No Air Drag) ---
t_ideal = 0:dt:60;
x_ideal = v0 * cosd(theta) * t_ideal;
y_ideal = v0 * sind(theta) * t_ideal - 0.5 * g * t_ideal.^2;

% Filter points above ground
valid = y_ideal >= 0;
x_ideal = x_ideal(valid);
y_ideal = y_ideal(valid);

% --- 3. Realistic Trajectory (With Quadratic Air Drag) ---
x_drag = 0; 
y_drag = 0;
vx = v0 * cosd(theta);
vy = v0 * sind(theta);

% Arrays to store path history
X_path = [x_drag];
Y_path = [y_drag];

while y_drag >= 0
    v = sqrt(vx^2 + vy^2);                 % Total speed
    Fd = 0.5 * rho * v^2 * Cd * A;         % Drag force magnitude

    % Acceleration components (Drag opposes velocity)
    ax = -(Fd / m) * (vx / v);
    ay = -g - (Fd / m) * (vy / v);

    % Update velocity and position
    vx = vx + ax * dt;
    vy = vy + ay * dt;
    x_drag = x_drag + vx * dt;
    y_drag = y_drag + vy * dt;

    % Save step if still in air
    if y_drag >= 0
        X_path(end+1) = x_drag;
        Y_path(end+1) = y_drag;
    end
end

% --- 4. Print Flight Telemetry to Command Window ---
fprintf('=== FLIGHT TELEMETRY SUMMARY (%d deg Launch) ===\n', theta);
fprintf('Ideal Max Altitude:     %.2f m\n', max(y_ideal));
fprintf('Realistic Max Altitude: %.2f m\n', max(Y_path));
fprintf('Ideal Downrange:        %.2f m\n', max(x_ideal));
fprintf('Realistic Downrange:    %.2f m\n', max(X_path));
fprintf('Range Lost to Drag:     %.2f %%\n', ((max(x_ideal) - max(X_path)) / max(x_ideal)) * 100);

% --- 5. Plot Comparison & Save Image ---
figure('Color', 'w');
plot(x_ideal, y_ideal, '--b', 'LineWidth', 1.8, 'DisplayName', 'Ideal (Vacuum)');
hold on;
plot(X_path, Y_path, '-r', 'LineWidth', 2, 'DisplayName', 'With Air Drag');

title(['2D Rocket Trajectory: Ideal vs. Atmospheric Drag (\theta = ' num2str(theta) '^\circ)']);
xlabel('Downrange Distance (m)');
ylabel('Altitude (m)');
legend('Location', 'northeast');
grid on;

saveas(gcf, 'trajectory_comparison.png');
