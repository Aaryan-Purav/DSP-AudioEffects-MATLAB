function y = pitch_shift(x, Fs, shift_factor)
% PITCH_SHIFT  Change pitch by resampling (no time stretching).
%
% Syntax:
%   y = pitch_shift(x, Fs, shift_factor)
%
% Inputs:
%   x            : Input audio signal
%   Fs           : Sampling frequency (Hz)
%   shift_factor : Factor > 1 increases pitch, < 1 decreases
%
% Output:
%   y            : Pitch-shifted output (resampled to original length)

x = x(:);

% Resample signal to shift pitch
y_shifted = resample(x, round(100*shift_factor), 100);

% Trim or pad to match original length
Lx = length(x);
Ly = length(y_shifted);

if Ly > Lx
    y = y_shifted(1:Lx);
else
    y = [y_shifted; zeros(Lx - Ly, 1)];
end

% Normalize
y = y / max(abs(y) + eps);
end
