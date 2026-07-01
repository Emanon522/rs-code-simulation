function msg_hat = rs_decode(rx)

disp('开始RS解码...');

% 简化版：直接去掉最后1位（校验位）
msg_hat = rx(1:end-1);

disp('解码完成：');
disp(msg_hat);

end