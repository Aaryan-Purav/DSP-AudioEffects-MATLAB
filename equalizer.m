function y = equalizer(x, Fs)
% EQUALIZER  Apply a simple 3-band equalizer using cascaded IIR filters.
%
% Syntax:
%   y = equalizer(x, Fs)
%
% Inputs:
%   x  : Input audio signal
%   Fs : Sampling frequency (Hz)
%
% Output:
%   y  : Equalized signal

x = x(:);

% Gain in dB for each band (you can tweak)
lowGain  = 4;    % boost bass
midGain  = -3;   % reduce mids
highGain = 2;    % slightly boost treble

% Low shelf filter (<500 Hz)
[bL, aL] = shelvingFilter('low', 500, Fs, lowGain);

% High shelf filter (>4000 Hz)
[bH, aH] = shelvingFilter('high', 4000, Fs, highGain);

% Peaking (band) filter (around 1500 Hz)
[bM, aM] = peakingFilter(1500, Fs, midGain, 1);

% Apply filters in cascade
y = filter(bL, aL, x);
y = filter(bM, aM, y);
y = filter(bH, aH, y);

% Normalize
y = y / max(abs(y) + eps);

end

% -------- Helper functions -------- %

function [b, a] = shelvingFilter(type, Fc, Fs, G)
    A = 10^(G/40);
    w0 = 2*pi*Fc/Fs;
    alpha = sin(w0)/2*sqrt((A+1/A)*(1/0.707 - 1)+2);
    cosw0 = cos(w0);

    if strcmpi(type,'low')
        b = A*[(A+1)-(A-1)*cosw0+2*sqrt(A)*alpha, 2*((A-1)-(A+1)*cosw0), (A+1)-(A-1)*cosw0-2*sqrt(A)*alpha];
        a = [(A+1)+(A-1)*cosw0+2*sqrt(A)*alpha, -2*((A-1)+(A+1)*cosw0), (A+1)+(A-1)*cosw0-2*sqrt(A)*alpha];
    elseif strcmpi(type,'high')
        b = A*[(A+1)+(A-1)*cosw0+2*sqrt(A)*alpha, -2*((A-1)+(A+1)*cosw0), (A+1)+(A-1)*cosw0-2*sqrt(A)*alpha];
        a = [(A+1)-(A-1)*cosw0+2*sqrt(A)*alpha, 2*((A-1)-(A+1)*cosw0), (A+1)-(A-1)*cosw0-2*sqrt(A)*alpha];
    end
end

function [b, a] = peakingFilter(Fc, Fs, G, Q)
    A = 10^(G/40);
    w0 = 2*pi*Fc/Fs;
    alpha = sin(w0)/(2*Q);

    b = [1 + alpha*A, -2*cos(w0), 1 - alpha*A];
    a = [1 + alpha/A, -2*cos(w0), 1 - alpha/A];
end
