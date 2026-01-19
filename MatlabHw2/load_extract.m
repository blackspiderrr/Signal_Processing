[y, FS] = audioread("moonlight-sonata-classical-piano-241539.mp3");

startTime = 10; % 开始时间（秒）
endTime = startTime + 10; % 结束时间（秒）
y_t = y(FS*startTime + 1 : FS*endTime); 

audiowrite("extracted_audio.mp3", y_t, FS);
