%%
clear

a=2.8; b=2.1; c=1.3;
aa = MapSineHenon_funV1(a, b, c, 0.1, 0.321, 0.213, 65536);

aa = floor(mod(aa.*10^14,256));
% 定义数组
a1 = aa(1,:);
a2 = aa(2,:);
a3 = aa(3,:);
% {
% 置乱不通过的序列
output = MapSine_fun(2, 0.1, 65536);
[~,ind] = sort(output);
a1 = a1(ind);
%}
n = 8;
% 打开文件以写入
fileID = fopen('a1.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(a1)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(a1(i), n);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);

fileID = fopen('a2.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(a2)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(a2(i), n);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);

fileID = fopen('a3.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(a3)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(a3(i), n);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);

%%
output = MapSine_fun(2, 0.1, 65536);
aa = floor(mod(output.*10^14,256));
% 定义数组

fileID = fopen('aa.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(aa)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(aa(i), 8);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);

%%
output = MapHenon_fun(1.4, 0.3, 0.1, 0.1, 65523);

hh = floor(mod(output.*10^14,256));
hh1 = hh(1,:);
hh2 = hh(2,:);
% 定义数组

fileID = fopen('hh1.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(hh1)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(hh1(i), 8);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);

fileID = fopen('hh2.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(hh2)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(hh2(i), 8);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);
%%
a=1.8; b=2.1; c=1.3;
aa = MapSineHenon_funV1(a, b, c, 0.1, 0.321, 0.213, 65536*8);
X = aa(1,:);
cc = TruthTable(X);

fileID = fopen('cc.txt', 'w');
% 循环遍历数组并将每个元素转换为二进制字符串
for i = 1:length(cc)
    % 将每个元素转换为二进制字符串，8位表示
    binaryStr = dec2bin(cc(i), 1);
    
    % 写入文件
    fprintf(fileID, '%s\n', binaryStr);
end

% 关闭文件
fclose(fileID);