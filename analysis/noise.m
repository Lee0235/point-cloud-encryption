%%
function noisyData = noise(EnptCloud, noiseLevel)
data = EnptCloud;

snr = 10;
noisyData = awgn(data, snr, 'measured');

% noiseLevel = 0.01;
noisyData = data + noiseLevel*(rand(size(data))-0.5);
end
