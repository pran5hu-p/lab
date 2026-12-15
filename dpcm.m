dpcm 
clc; clear; close all;

t = 0:0.01:1;
x = sin(2*pi*5*t);
cb = linspace(-1,1,16);

e = zeros(size(x));
q = zeros(size(x));
idx = zeros(size(x));

for i = 2:length(x)
    e(i) = x(i)-x(i-1);
    [~,k] = min(abs(cb-e(i)));
    q(i) = cb(k);
    idx(i) = k;
end

subplot(4,1,1);
plot(t,x); title('Message Signal'); grid on;

subplot(4,1,2);
plot(t,e); title('Difference Signal'); grid on;

subplot(4,1,3);
stairs(t,q); title('Quantized Signal'); grid on;

subplot(4,1,4);
stem(t,idx); title('Encoded DPCM Indices'); grid on;