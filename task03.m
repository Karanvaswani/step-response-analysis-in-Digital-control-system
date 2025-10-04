% Setting up the numerator and denominator of a transfer function
n = [1]; % numerator coefficients
d = [1, 1, 0]; % denominator coefficients

% Converting the continuous-time transfer function to a discrete-time transfer function using the zero-order hold (ZOH) method with a sampling time of 1 second
sys = tf(n, d); % Creating the continuous-time transfer function
sysz = c2d(sys, 1, 'zoh'); % Converting to discrete-time transfer function with ZOH method and a sampling time of 1 second
sysc = feedback(sys, 1); % Creating the closed-loop continuous-time transfer function
syscz = feedback(sysz, 1); % Creating the closed-loop discrete-time transfer function

% Plotting the step response of the closed-loop discrete-time transfer function for different sampling times
step(syscz, 'b'); % Plotting the step response of syscz in blue
hold on; % Setting the hold on command to superimpose multiple plots on the same figure

sysz1 = c2d(sys, 0.5, 'zoh'); % Converting to discrete-time transfer function with ZOH method and a sampling time of 0.5 seconds
syscz2 = feedback(sysz1, 1); % Creating the closed-loop discrete-time transfer function for sysz1
step(syscz2, 'g'); % Plotting the step response of syscz2 in green
hold on;

sysz2 = c2d(sys, 0.1, 'zoh'); % Converting to discrete-time transfer function with ZOH method and a sampling time of 0.1 seconds
syscz3 = feedback(sysz2, 1); % Creating the closed-loop discrete-time transfer function for sysz2
step(syscz3, 'm'); % Plotting the step response of syscz3 in magenta
hold on;
