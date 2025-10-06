function y = fir_echo(x, Fs, delay_ms, alpha)
% FIR_ECHO  Apply single echo effect using FIR tapped delay line.
%
% Syntax:
%   y = fir_echo(x, Fs, delay_ms, alpha)
%
% Inputs:
%   x         : Input signal (column vector)
%   Fs        : Sampling frequency (Hz)
%   delay_ms  : Echo delay in milliseconds
%   alpha     : Attenuation factor (0 < alpha < 1)
%
% Output:
%   y         : Output signal with echo

% Ensure x is a column vector
x = x(:);

% Convert delay to number of samples
D = round((delay_ms / 1000) * Fs);

% Create FIR filter impulse response (1 + delayed echo)
h = [1, zeros(1, D-1), alpha];

% Apply FIR filtering (convolution)
y = conv(x, h);

% Normalize to avoid clipping
y = y / max(abs(y) + eps);
end
