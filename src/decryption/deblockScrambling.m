function [dePtcloudInt, dePtcloudDecimal] = deblockScrambling( EnPtcloudInt,...
    EnPtcloudDecimal, blockSize, x, z)
% 解密，不需要去除数据
% 输入为n*3的矩阵

[VectorRowSize, ~] = size(EnPtcloudInt); % 统计行数
n = VectorRowSize/blockSize;           % 统计分块数

% 使用切比雪夫映射生成密钥流
%{
key1=0.2;
key2=0.3;
keyStream1 = zeros(1,blockSize*n);    % 用于整数部分置乱
keyStream1(1) = 0.2;
for i = 2:blockSize*n+1000
    keyStream1(i)=cos((key1+1)*acos(keyStream1(i-1)));
end
keyStream1 = keyStream1(1001:end);  % 舍弃前1000个

keyStream2 = zeros(1,blockSize*n);          % 用于小数部分置乱
keyStream2(1) = 0.21;
for i = 2:blockSize*n*3+1000
    keyStream2(i)=cos((key2+1)*acos(keyStream2(i-1)));
end
keyStream2 = keyStream2(1001:end);
%}

keyStream1 = x(1:blockSize*n);
keyStream2 = z(1:blockSize*n*3);
% 解置乱
dePtcloudInt = deScramblingInt(EnPtcloudInt, keyStream1, n, blockSize);
dePtcloudDecimal = deScramblingDecimal(EnPtcloudDecimal, keyStream2, 3*n, blockSize);
end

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
%% 解块内排列
function deSeq = deScramblingInside(EnSeq, KeyStream, n, blockSize)
% 输入内容为列向量，将其转换为矩阵，使用循环对矩阵每一行进行排列
EnSeq = reshape(EnSeq, n, blockSize);     % 将向量转换为矩阵，用于排列
deSeq = zeros(n, blockSize);              % 初始化解密输出矩阵

tmp = reshape(KeyStream, blockSize, n);   % sort是按列排序，故要将其转换为n*blockSize的转置
[~,index] = sort(tmp);
index = index';

% 进行块内排列，对每一行进行排列以解密
for i=1:n
    deSeq(i, index(i,:)) = EnSeq(i,:);
end
deSeq = deSeq(:);       % 重新换为列向量，输出
end

%% 解块间排列
function deSeq = deScramblingInter(EnSeq, KeyStream, n, blockSize)
% 输入内容为列向量，将其转换为矩阵，对矩阵列进行排列
EnSeq = reshape(EnSeq, n, blockSize);      % 将向量转换为矩阵，用于排列
deSeq = zeros(n, blockSize);              % 初始化解密输出矩阵

tmp =KeyStream(1:blockSize:end);           % 根据块大小在密钥流里取值，取列向量的数目用于排列
[~,index] = sort(tmp);

deSeq(index,:) = EnSeq; % 解密
deSeq = deSeq(:);       % 重新换为列向量，输出
end