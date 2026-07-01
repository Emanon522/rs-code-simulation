function code = rs_encode(msg)

disp('开始RS编码...');

% 简化RS编码：直接加一个校验位
parity = mod(sum(msg), 8);
code = [msg parity];

disp('编码完成：');
disp(code);

end