% Read Audio Files
[audioSignal, fs] = audioread('extracted_audio.mp3'); 

% Make sure the audio signal is mono (if stereo)
if size(audioSignal, 2) == 2
    audioSignal = mean(audioSignal, 2); % Convert to single channel
end

% Generate time vector
t = (0:length(audioSignal)-1) / fs;

% Draw a waveform
figure;
subplot(2, 1, 1);
plot(t, audioSignal);
xlabel('t(s)');
ylabel('Amplitude');
title('Audio time-domain waveform');
grid on;

% Fourier transform using the fft_PolyU function
[omega, spectrum] = fft_PolyU(t, audioSignal);

% Set the cutoff frequency
cutoff_freq = 1000; 
N = length(spectrum); 

% initialize the filter matrix H to a zero matrix
H = zeros(size(spectrum));

% Calculate the frequency domain index
cutoff_index = round(cutoff_freq / (fs / N));

% Set 1
for i = 1:N
    if abs(omega(i)) >= cutoff_freq
        H(i) = 1; % 高于截止频率的位置设置为 1
    end
end

% Through filtering
filtered_spectrum = spectrum .* H;

% Plot
figure;
subplot(2,1,1);
plot(omega,abs(filtered_spectrum));
xlabel('\omega (rad/s)');
ylabel('spectral amplitude');

subplot(2,1,2);
plot(omega,angle(filtered_spectrum));
xlabel('\omega (rad/s)');
ylabel('spectral phase (rad)');

% Inverse Fourier Transform using ifft_PolyU 
[t_filtered, signal_filtered] = ifft_PolyU(omega, filtered_spectrum);

% Output the filtered data
output_filename = 'highpass.mp4'; % 设置输出文件名
audiowrite(output_filename, real(signal_filtered), fs); % 写入音频文件
