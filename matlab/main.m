clc;
clear;
close all;

disp('RS码仿真开始');

% =========================
% 参数设置
% =========================
msg_len = 5;          % 信息长度
M = 8;                % GF(8)
SNR = 0:2:10;         % 信噪比（用于BER曲线）
BER = zeros(size(SNR));

N = 100;              % 每个SNR下仿真次数

% =========================
% SNR循环
% =========================
for s = 1:length(SNR)

    total_errors = 0;

    for i = 1:N

        % ===== 1. 生成随机信息 =====
        msg = randi([0 7], 1, msg_len);
        disp('原始数据：');
        disp(msg);

        % ===== 2. RS编码 =====
        code = rs_encode(msg);

        % ===== 3. 信道（模拟错误）=====
        rx = code;

        % 根据SNR控制错误概率（简化模型）
        p = 10^(-SNR(s)/10);   % 错误概率

        for k = 1:length(rx)
            if rand < p
                rx(k) = mod(rx(k) + randi([1 7]), 8);
            end
        end

        % ===== 4. RS解码 =====
        msg_hat = rs_decode(rx);

        % ===== 5. 误码统计 =====
        total_errors = total_errors + sum(msg ~= msg_hat);

    end

    % ===== 6. BER计算 =====
    BER(s) = total_errors / (N * msg_len);

    disp(['SNR = ', num2str(SNR(s)), ...
        ' , BER = ', num2str(BER(s))]);

end

% =========================
% 绘图
% =========================
figure;
plot(SNR, BER, '-o');
xlabel('SNR (dB)');
ylabel('BER');
title('RS Coding Performance');
grid on;

disp('仿真结束');

% ====== 拓展功能：有噪 vs 无噪对比 ======

msg = randi([0 7], 1, 5);
code = rs_encode(msg);

% 无噪情况
rx1 = code;
msg_hat1 = rs_decode(rx1);
err1 = sum(msg ~= msg_hat1);

% 加噪情况
rx2 = code;
rx2(randi(length(rx2))) = mod(rx2(randi(length(rx2))) + 1, 8);
msg_hat2 = rs_decode(rx2);
err2 = sum(msg ~= msg_hat2);

disp(['无噪误码数: ', num2str(err1)]);
disp(['有噪误码数: ', num2str(err2)]);