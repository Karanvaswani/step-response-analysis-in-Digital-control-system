clc;
clf;
n = 12;
P = [2.48 2.5 2.25];
Q = [1 .5 0.68];
hn = dimpulse(P,Q,n);
ns = 0:2:12;
results = [ ns' hn];
disp('The Impulse response sequence h(n) of first 12 samples: ')
disp('n  h(n)')
disp(results);
yzero = zeros(1, 12);
stem(nn, hn);
hold on;
plot(nn, yzero);
xlabel('Time index n')
ylabel('Amplitide [h(n)]')
