%% 使用SHA-256函数生成密钥
function key = generate_key(pointcloudLocation)
x = hash(pointcloudLocation,'SHA-512');        %对3D模型哈希运算

k = zeros(1,numel(x));   

for i=1:numel(x)       %将16进制的摘要转换为十进制数
    k(i) = hex2dec(x(i));
end

key1 = sum(k(1:8))/(2^11);

k = uint8(k);
key2 = uint8(0);
for i=7:14
    key2 = double(bitxor(key2,k(i)));
end

key3 = uint8(0);
for i=11:17
    key3 = bitxor(key3,k(i));
end
key3 = double(bitxor(key2,key3));

key4 = uint8(0);
for i=14:20
    key4 = bitxor(key4,k(i));
end
key4 = double(bitxor(key4,key3));

key5 = uint8(0);
for i=17:23
    key5 = bitxor(key5,k(i));
end
key5 = double(bitxor(key5,key4));

key6 = uint8(0);
for i=20:26
    key6 = bitxor(key6,k(i));
end
key6 = double(bitxor(key6,key5));

key7 = uint8(0);
for i=23:29
    key7 = bitxor(key7,k(i));
end
key7 = double(bitxor(key7,key6));

key8 = uint8(0);
for i=26:32
    key8 = bitxor(key8,k(i));
end
key8 = double(bitxor(key8,key7));
key = zeros(1,8);
key = [key1,key2,key3,key4,key5,key6,key7,key8];

end