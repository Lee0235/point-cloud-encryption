function EnSeq = ScramblingInside(Seq, KeyStream, blockSize)
% 输入内容为列向量，将其转换为矩阵，使用循环对矩阵每一行进行排列
% 只有最后一个不能被分块

m = length(Seq);
n = floor(m/blockSize);
EnSeq = Seq;

Vind = 1:blockSize:m;   % Vind标识每一块的第一个元素的位置
% [~, index] = sort(KeyStream(1:blockSize:m));

if mod(m, blockSize)==0    
    for i=1:blockSize:m
      [~, subIndex] = sort(KeyStream(i:i+blockSize-1));
      subset = Seq(i:i+blockSize-1);
      EnSeq(i:i+blockSize-1) = subset(subIndex);
    end
else
    for i=1:blockSize:n*blockSize
      [~,subIndex] = sort(KeyStream(i:i+blockSize-1));
      subset = Seq(i:i+blockSize-1);
      EnSeq(i:i+blockSize-1) = subset(subIndex);
    end   
    % 单独处理最后一块
    [~, subIndex] = sort(KeyStream(i+blockSize+1:end));
    subset = Seq(i+blockSize+1:end);
    EnSeq(i+blockSize+1:end) = subset(subIndex);
end

end