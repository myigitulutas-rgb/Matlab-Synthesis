function xx = key2noteENV(X, keynum, dur)
fs = 11025;
tt = 0:(1/fs):dur;
freq = 440*2^((keynum - 49)/12);

N = length(tt);
Na = round(N * 0.1);
Nd = round(N * 0.05);
Nr = round(N * 0.15);
Ns = N - Na - Nd - Nr;

env = [linspace( 0, 1 , Na ), linspace( 1, 0.8 , Nd) , linspace( 0.8 , 0.7 , Ns ) , linspace( 0.7 , 0 , Nr)] ;


%
%ta = 0.1*dur;                          % attack time (short)
%env = zeros(size(tt));
%i1 = tt < ta;                          % fade-in portion
%env(i1)  = tt(i1)/ta;                  % linear rise 0 -> 1
%env(~i1) = exp(-4*(tt(~i1)-ta)/(dur-ta));   % slow exponential fade-out
%
xx = real(X*exp(1i*2*pi*freq*tt) + 0.25*X*exp(1i*2*pi*2*freq*tt) + 0.1*X*exp(1i*2*pi*3*freq*tt)) .* env;
end