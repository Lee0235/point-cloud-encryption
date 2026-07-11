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
    l = m - n*blockSize;    % l表示在不能整数分块下剩的小尾巴数量
    Vind = 1:blockSize:m;   % Vind是指EnSeq的位序。用于生成块索引头，用于置乱
    KeyStream = KeyStream(1:blockSize:m);
    
    [~, index] = sort(KeyStream);
    
    tmp = Vind(index);  % 重排后的索引头
    tag = find(tmp==Vind(end));
    tag = (tag-1)*blockSize+1;
    
    tmp(index) = Vind;  % 块索引头排列后
    
    deSeq = EnSeq;
    
    % 设置两个指针，i指示EnSeq的位置，步长为block
    % j指示tmp位置，步长为1

    i = 1;
    j = 1;
    % {
    % 要根据EnSeq 循环，因为它里边有个特殊的，会遇到小尾巴
    for i = 1:blockSize:n*blockSize
        if i==tag
            break
        else
        deSeq(i:i+blockSize-1) = EnSeq(tmp(j)-1:tmp(j)-1+blockSize-1);
        j = j+1;
        end        
    end
    %}
    deSeq(Vind(end):end) = EnSeq(i:i+l-1);
    
    k = i+l+1;
    j = j+1;
    for i = k:blockSize:n*blockSize
               deSeq(i:i+blockSize-1) = EnSeq(tmp(j)-1:tmp(j)-1+blockSize-1);
        j = j+1;       
    end
%     for j=1:tag-1
%         deSeq(i:i+blockSize-1) = EnSeq(tmp(j)-1:tmp(j)-1+blockSize-1);
%         i = i+blockSize;
%     end
%     i = i-1;
%     % 处理小尾巴    
%     deSeq(i+1:i+l) = EnSeq(tmp(tag)-1:tmp(tag)-1);
%     i = i+l+1;
%     if tag==length(tmp)
%         return
%     else
%     for j=tag+1:length(tmp)
%         deSeq(i:i+blockSize-1) = EnSeq(tmp(j):tmp(j)+blockSize-1);
%         i = i+blockSize;
%     end
%     end
    
end

end