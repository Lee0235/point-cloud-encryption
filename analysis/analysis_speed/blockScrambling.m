function [EnPtcloudInt, EnPtcloudDecimal] = blockScrambling( PtcloudInt,...
    PtCloudDecimal, blockSize, x, z)
% 输入
% 在单独列排列的基础上进行补充，补l+8个元素，从原数据里补充
% 这样解密之后就不用去除了

% 填充为可以整数分块的大小
[VectorRowSize, ~] = size(PtcloudInt); % 统计行数
n = ceil(VectorRowSize/blockSize);        % 统计分块数
fillNumber = StatisticalFillNumber(n, blockSize, VectorRowSize);
[FillingInt, FillingDecimal] = fillarry(fillNumber);  % n = n+1

PtcloudInt = [PtcloudInt; FillingInt];
PtCloudDecimal = [PtCloudDecimal; FillingDecimal];

% 生成填充后的数目大小，（VectorRowSize+fillNumber）*3==blockSize*(n+1)
keyStream1 = x(1:blockSize*(n+1));
keyStream2 = z(1:blockSize*(n+1)*3);
%{
keyStream1 = zeros(1,blockSize*(n+1));    % 用于整数部分置乱
keyStream1(1) = 0.2;
for i = 2:blockSize*(n+1)+1000
    keyStream1(i)=cos((key1+1)*acos(keyStream1(i-1)));
end
keyStream1 = keyStream1(1001:end);  % 舍弃前1000个
% }
key2 = 0.3;
keyStream2 = zeros(1,blockSize*(n+1));          % 用于小数部分置乱
keyStream2(1) = 0.21;
for i = 2:blockSize*(n+1)*3+1000
    keyStream2(i)=cos((key2+1)*acos(keyStream2(i-1)));
end
keyStream2 = keyStream2(1001:end);
%}

% 置乱
EnPtcloudInt = ScramblingInt(PtcloudInt, keyStream1, n+1, blockSize);            % 整数部分置乱
EnPtcloudDecimal = ScramblingDecimal(PtCloudDecimal, keyStream2, 3*(n+1), blockSize);   % 小数部分置乱

end

%% 计算需要填充的数目
function fillNumber = StatisticalFillNumber(n, blockSize, vectorSize)
% 根据分块大小和点云的列数目，统计每一列需要填充的数目

% 如果每一列能刚好整数倍的分块，就在填充blocksize个，否则计算填充数目
if n*blockSize ~= vectorSize             % 如果向量不不能被整数倍分块，填充数据
    l = abs(vectorSize - n*blockSize);       % 最后剩余的部分
    fillNumber = blockSize + l;       % 填充数目
else
    fillNumber = blockSize;
end
end

%% 根据填充数目进行填充
function [FillingInt, FillingDecimal] = fillarry(fillNumber)
% 返回填充数组
FillingInt = zeros(fillNumber,3);      % 填充元素
FillingDecimal = zeros(fillNumber,3);  % 填充元素
end

%% 整数置乱
function EnPtcloudInt = ScramblingInt(PtcloudInt, KeyStream, n, blockSize)
% 输入点云整数部分，n×3
% 对每一列分别分块置乱
[MSize, NSize] = size(PtcloudInt);
EnPtcloudInt = zeros(MSize, NSize);   % 初始化输出加密矩阵 
for i=1:3
    EnPtcloudInt(:,i) = ScramblingInside(PtcloudInt(:,i), KeyStream, n, blockSize);
    % 块间置乱
    EnPtcloudInt(:,i) = ScramblingInter(EnPtcloudInt(:,i), KeyStream, n, blockSize);
    % 块内置乱
end
end

%% 小数置乱
function EnPtcloudDecimal = ScramblingDecimal(PtcloudDecimal, KeyStream, n, blockSize)
% 输入点云小数部分，n×3
% 将其转换为一个列向量，从而进行全局置乱
[MSize, NSize] = size(PtcloudDecimal);
PtcloudDecimal = PtcloudDecimal(:);

% 置乱
EnPtcloudDecimal = ScramblingInside(PtcloudDecimal, KeyStream, n, blockSize);   % 块间置乱
EnPtcloudDecimal = ScramblingInter(EnPtcloudDecimal, KeyStream, n, blockSize);    % 块内置乱

EnPtcloudDecimal = reshape(EnPtcloudDecimal, MSize, NSize);   % 转换为n*3的矩阵，输出
end

%% 块内排列
function EnSeq = ScramblingInside(Seq, KeyStream, n, blockSize)
% 输入内容为列向量，将其转换为矩阵，使用循环对矩阵每一行进行排列
EnSeq = reshape(Seq, n, blockSize);     % 将向量转换为矩阵，用于排列
tmp = reshape(KeyStream, blockSize, n);  % sort是按列排序，故要将其转换为n*blockSize的转置
[~,index] = sort(tmp);
index = index';
if blockSize~=1
% 进行块内排列，对每以行进行排列
for i=1:n
    EnSeq(i,:) = EnSeq(i, index(i,:));
end
EnSeq = EnSeq(:);       % 重新换为列向量，输出

else
    for i=1:n
    EnSeq(i) = EnSeq(i);
    end
end
end

%% 块间排列
function EnSeq = ScramblingInter(Seq, KeyStream, n, blockSize)
% 输入内容为列向量，将其转换为矩阵，对矩阵每一列进行排列
EnSeq = reshape(Seq, n, blockSize);     % 将向量转换为矩阵，用于排列
tmp =KeyStream(1:blockSize:end);           % 根据块大小在密钥流里取值，取列向量的数目用于排列
[~,index] = sort(tmp);
EnSeq = EnSeq(index,:);                   % 块间置乱
EnSeq = EnSeq(:);       % 重新换为列向量，输出
end
