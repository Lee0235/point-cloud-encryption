function EnSeq = ScramblingInter(Seq, KeyStream, blockSize)
% Seq：1列
% 每间隔blockSize取一个行索引Vind
% 先对行索引进行置乱
% 再将紧跟行索引后的序列进行填充

% 要考虑的是能不能刚好对序列进行分块

[m, ~] = size(Seq);
if mod(m,blockSize)==0   % 刚好能整数分开
    n= m/blockSize; % n表示分块数
    Vind = 1:blockSize:m;   % 生成块索引头，用于置乱
    KeyStream = KeyStream(1:n:m);
    
    [~, index] = sort(KeyStream);
    
    tmp = Vind(index);  % 块索引头排列后
    
    EnSeq = Seq;
    i = 1;
    for j=1:length(tmp)
        EnSeq(i:i+blockSize-1) = Seq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    
    
else % 不能刚好分开
    n = floor(m/blockSize); % n表示分块数
    l = m - n*blockSize;    % l表示在不能整数分块下省的小尾巴
    Vind = 1:blockSize:m;   % 生成块索引头，用于置乱
    KeyStream = KeyStream(1:blockSize:m);
    
    [~, index] = sort(KeyStream);
    
    tmp = Vind(index);  % 块索引头排列后
    
    EnSeq = Seq;
    tag = find(tmp==Vind(end));
    
    % 设置两个指针，i指示EnSeq的位置，步长为block
    % j指示tmp位置，步长为1

    i = 1;
    for j=1:tag-1
        EnSeq(i:i+blockSize-1) = Seq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    i = i-1;
    % 处理小尾巴    
    EnSeq(i+1:i+l) = Seq(tmp(tag):tmp(tag)+l-1);
    i = i+l+1;
    if tag==length(tmp)
        return
    else
    for j=tag+1:length(tmp)
        EnSeq(i:i+blockSize-1) = Seq(tmp(j):tmp(j)+blockSize-1);
        i = i+blockSize;
    end
    end
    
end

end