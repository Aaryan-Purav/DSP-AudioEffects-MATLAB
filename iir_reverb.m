function y = iir_reverb(x, Fs)
% IIR_REVERB  Apply a simple reverb effect using multiple IIR comb filters.
%
% Syntax:
%   y = iir_reverb(x, Fs)
%
% Inputs:
%   x  : Input signal
%   Fs : Sampling frequency (Hz)
%
% Output:
%   y  : Reverberated output

x = x(:);

% Define reverb parameters
delays = [0.0297, 0.0371, 0.0411, 0.0437];  % seconds
gains  = [0.7, 0.6, 0.65, 0.5];

% Initialize output
y = zeros(size(x));

for k = 1:length(delays)
    D = round(delays(k) * Fs);
    b = [1, zeros(1, D-1), 0];      % feedforward
    a = [1, zeros(1, D-1), -gains(k)]; % feedback
    y = y + filter(b, a, x);        % sum parallel comb filters
end

% Normalize output
y = y / max(abs(y) + eps);
end
