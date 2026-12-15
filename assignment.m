tmin = -5;
tmax = 5;
t = tmin:0.01:tmax;

% x(t)
ramp1 = -t .* (t >= 0);            
ramp2 = (t - 1) .* (t >= 1);          
unitstep1 = -1 * (t >= 1);            
unitstep2 = 1 * (t >= 2);             
ramp3 = (t - 2) .* (t >= 2);          
ramp4 = -(t - 3) .* (t >= 3);       

x = ramp1 + ramp2 + unitstep1 + unitstep2 + ramp3 + ramp4;

% h(t)
unitstep_h1 = 1 * (t >= 0);           
unitstep_h2 = 1 * (t >= 2);           
unitstep_h3 = -2 * (t >= 3);          

h = unitstep_h1 + unitstep_h2 + unitstep_h3;

subplot(2, 1, 1)
plot(t, x, 'linewidth', 2);
grid on

subplot(2, 1, 2)
plot(t, h, 'linewidth', 2);
grid on
