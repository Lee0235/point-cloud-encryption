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
    deSeq(i+blockSize+1:end) = subset;

end
