% 帮我找出如下MATLAB无法执行赋值，因为左侧的索引与右侧的大小不兼容的原因
% 密钥生成算法
%{
function Key = keygen(file)
h = hash(file,'SHA-256');   % 对文件执行哈希运算
% d = zeros(16,16);
for i=1:16
   d(i) = bin2dec(h(16*(i-1)+1:16*i));
end

for i = 1:8
   q(i) = bitxor(d(2*i-1), (d(2*i)));
end

for i=1:6
   k(i) = bitxor(bitxor(q(i),q(i+1)), q(i+2));
end
for i=7:18
   k(i) = bitxor(k(i-1),k(i-6) );
end

Key1 = k(13:16)/2^16;
for i = 17:18
    k(i) = k(i)/2^16*96 + 4;
end
Key = [Key1, k(17), k(18)];
end
%}

function KEY = keygen(file)
h = hash(file,'SHA-512');   % 对文件执行哈希运算
% d = zeros(16,16);
for i=1:32
    a(i) = bin2dec(h(16*(i-1)+1:16*i));
end

for i = 1:16
    q(i) = bitxor(a(2*i-1), (a(2*i)));
end

for i = 1:8
    d(i) = bitxor(q(2*i-1), (q(2*i)));
end

for i=1:6
    k(i) = bitxor(bitxor(d(i),d(i+1)), d(i+2));
end

for i=7:18
    k(i) = bitxor(k(i-1),k(i-6) );
end

key = zeros(1,6);
for i=1:3
    key(i) =  bitReconstruct(k(i+12), k(i+15));
end
for i=4:6
    key(i) =  bitReconstruct(k(i+12), k(i+9));
end

KEY = key/2^16;

save('KEY1.mat','KEY')
% Key1 = k(13:16)/2^16;
% for i = 17:18
%     k(i) = k(i)/2^16*96 + 4;
% end
% Key = [Key1, k(17), k(18)];
end

function C = bitReconstruct(A, B)
% 将两个16位的十进制数，重组为一个16位的十进制数
% 取A的高8位，B的低8位重组为一个新的数C

% 将整数转换为二进制字符串
bin_strA = dec2bin(A);
bin_strB = dec2bin(B);

% 取前8位二进制值
first_eight_bits = bin_strA(1:8);
% 取后8位二进制值
last_eight_bits = bin_strB(9:end);

% 将十进制数拼接成一个16位的二进制数，并转换为十进制数
C = bin2dec([first_eight_bits, last_eight_bits]);

end
