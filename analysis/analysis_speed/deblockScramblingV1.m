function [dePtcloudInt, dePtcloudDecimal] = deblockScramblingV1( EnPtcloudInt,...
    EnPtcloudDecimal, blockSize, x, z)
% 解密，不需要去除数据
% 输入为n*3的矩阵

% 初始化
dePtcloudInt = EnPtcloudInt;
dePtcloudDecimal = EnPtcloudDecimal;
KeyStream = reshape(x, [], 3);

% 解整数部分，要对每一列进行
for i=1:3
dePtcloudInt(:,i) = deScramblingInter(EnPtcloudInt(:,i), KeyStream, blockSize);
dePtcloudInt(:,i) = deScramblingInside(dePtcloudInt(:,i), KeyStream, blockSize);
end

% 解小数部分
dePtcloudDecimal = deScramblingInter(EnPtcloudDecimal(:), z, blockSize);
dePtcloudDecimal = deScramblingInside(dePtcloudDecimal(:), z, blockSize);
%{
[VectorRowSize, ~] = size(EnPtcloudInt); % 统计行数
n = VectorRowSize/blockSize;           % 统计分块数

keyStream1 = x(1:blockSize*n);
keyStream2 = z(1:blockSize*n*3);
% 解置乱
dePtcloudInt = deScramblingInt(EnPtcloudInt, keyStream1, n, blockSize);
dePtcloudDecimal = deScramblingDecimal(EnPtcloudDecimal, keyStream2, 3*n, blockSize);
%}
end
%{
%% 解整数置乱
function dePtcloudInt = deScramblingInt(EnPtcloudInt, KeyStream, n, blockSize)
% 输入点云整数部分，n×3
% 对每一列分别分块置乱
[MSize, NSize] = size(EnPtcloudInt);
dePtcloudInt = zeros(MSize, NSize);   % 初始化输出加密矩阵
for i=1:3
    dePtcloudInt(:,i) = deScramblingInter(EnPtcloudInt(:,i), KeyStream, n, blockSize);
    % 解块内置乱
    dePtcloudInt(:,i) = deScramblingInside(dePtcloudInt(:,i), KeyStream, n, blockSize);
    % 解块间置乱    
end
end

%% 解小数置乱
function dePtcloudDecimal = deScramblingDecimal(EnPtcloudDecimal, KeyStream, n, blockSize)
% 输入点云小数部分，n×3
% 将其转换为一个列向量，从而解全局置乱
[MSize, NSize] = size(EnPtcloudDecimal);
EnPtcloudDecimal = EnPtcloudDecimal(:);

% 解置乱
EnPtcloudDecimal = deScramblingInter(EnPtcloudDecimal, KeyStream, n, blockSize);    % 解块内置乱
dePtcloudDecimal = deScramblingInside(EnPtcloudDecimal, KeyStream, n, blockSize);   % 解块间置乱
% 初始化解密输出矩阵
dePtcloudDecimal = reshape(dePtcloudDecimal, MSize, NSize);     % 转换为n*3的矩阵，输出
end
%}
%% 解块间排列
function deSeq = deScramblingInter(EnSeq, KeyStream, blockSize)
% Seq：1列
% 每间隔blockSize取一个行索引Vind
% 先对行索引进行置乱
% 再将紧跟行索引后的序列进行填充

% 要考虑的是能不能刚好对序列进行分块

[m, ~] = size(EnSeq);
if mod(m,blockSize)==0   % 刚好能整数分开
    n= m/blockSize; % n表示分块数
    Vind = 1:blockSize:m;   % 生成块索引头，用于置乱
    KeyStream = KeyStream(1:n:m);
    
    [~, index] = sort(KeyStream);
    
    tmp = Vind(index);
    tmp(index) = Vind;  % 块索引头排列后
    
    deSeq = EnSeq;
    i = 1;
    for j=1:length(tmp)
        deSeq(i:i+blockSize-1) = EnSeq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    
else % 不能刚好分开
    n = floor(m/blockSize); % n表示分块数
    l = m - n*blockSize;    % l表示在不能整数分块下省的小尾巴
    Vind = 1:blockSize:m;   % Vind是指EnSeq的位序。用于生成块索引头，用于置乱
    KeyStream = KeyStream(1:blockSize:m);
    
    [~, index] = sort(KeyStream);
    
    tmp(index) = Vind;  % 块索引头排列后
    
    deSeq = EnSeq;
    tag = find(tmp==Vind(end));
    
    % 设置两个指针，i指示EnSeq的位置，步长为block
    % j指示tmp位置，步长为1

    i = 1;
    for j=1:tag-1
        deSeq(i:i+blockSize-1) = EnSeq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    i = i-1;
    % 处理小尾巴    
    deSeq(i+1:i+l) = EnSeq(tmp(tag):tmp(tag)+l-1);
    i = i+l+1;
    if tag==length(tmp)
        return
    else
    for j=tag+1:length(tmp)
        deSeq(i:i+blockSize-1) = EnSeq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    end
    
end

end

%% 解块内排列
function deSeq = deScramblingInside(EnSeq, KeyStream, blockSize)
% 输入内容为列向量，将其转换为矩阵，使用循环对矩阵每一行进行排列
% 块内置乱，在不能完整分块的情况下也只是最后一块

m = length(EnSeq);

n = floor(m/blockSize);
deSeq = EnSeq;

if mod(m, blockSize)==0    
    for i=1:blockSize:m
      [~,subIndex] = sort(KeyStream(i:i+blockSize-1));
      subset = EnSeq(i:i+blockSize-1);
      subset(subIndex) = subset;
      deSeq(i:i+blockSize-1) = subset;
    end
else
    for i=1:blockSize:n*blockSize
      [~,subIndex] = sort(KeyStream(i:i+blockSize-1));
      subset = EnSeq(i:i+blockSize-1);
      subset(subIndex) = subset;
      deSeq(i:i+blockSize-1) = subset;
    end   
    % 单独处理最后一块
    [~, subIndex] = sort(KeyStream(i+blockSize+1:end));
    subset = EnSeq(i+blockSize+1:end);
    subset(subIndex) = subset;
    deSeq(i:i+blockSize) = subset;

end
end
