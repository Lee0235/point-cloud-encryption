function  [r, R, En_PtCloud_int, A] = TruthTableEncry(PtCloud_int, x,y)
% 此加密过程为使用真值表对整数部分加密

% 使用密钥生成两个混沌序列，分别用作真值表生成和扩散矩阵
% 使用混沌系统生成扩散矩阵，并转换格式
% 用混沌系统生成真值表，控制扩散方式

% PtCloud_int：点云整数部分，大小m×3
% Key：Key是密钥，有产生真值表的密钥，产生扩散矩阵的密钥

%% 点云预处理
[m, n] = size(PtCloud_int);
PtCloud_int = double(PtCloud_int);

% r,R分别是最大值和最小值
r = min(PtCloud_int);
R = max(PtCloud_int);

% 根据点云的最大值，确定混沌序列的范围
% 混沌序列范围[0,A]
A = zeros(1,3);
for j=1:3   % 根据R的二进制，找出A
    i =1;
    while A(j)<R(j)
        A(j) = min(2^i-1);
        i = i+ 1;
    end
end

a=1.8; b=2.1; c=1.3;
x0 = 0.1; y0=0.2; z0=0.21;
% 生成混沌序列
output = MapSineHenon_fun(a, b, c, x0, y0, z0, m);
output= output';
output = mod(output,1);
% W = reshape(y(1:m*n), m, n);
% W = abs(floor(W.*A));
W = abs(floor(output.*A));      % 将系统范围限制在[0,A]内，此时整数

%%
% 扩散，此时数据类型为int
En_PtCloud_int = zeros(m,n);    % 初始化加密矩阵

% 生成符号矩阵
% X = Logistic_map(0.2, 3.788, m);
X = x(1:m);
sginarry = TruthTable(X);

% 使用符号矩阵控制点云和混沌异或
% 1则将两矩阵对应位置异或，0则将自适应异或

% {
% 单独处理第一行
for i=1:n
    if sginarry(1,i)==1
    En_PtCloud_int(1,i) = bitxor(PtCloud_int(1,i), W(1,i));
    elseif sginarry(1,i)==0
    En_PtCloud_int(1,i) = bitxor(bitxor(PtCloud_int(1,i), W(1,i)), W(m,i));
    end
end
% 处理剩下的行

for k=2:m
    for i =1:n
        if sginarry(k, i) ==1
        En_PtCloud_int(k,i)  = bitxor(bitxor(En_PtCloud_int(k-1, i), PtCloud_int(k,i)), W(k,i));
        elseif sginarry(k, i) == 0
%         En_PtCloud_int(k,i) = bitxor(bitxor(PtCloud_int(k,i), W(k,i)), W(k-1, i));
        En_PtCloud_int(k,i) = bitxor(bitxor(bitxor(PtCloud_int(k,i), W(k,i)), W(k-1, i)), En_PtCloud_int(k-1, i));
        end
    end
end
%}
%{
% 真值表只有一列时

% 单独处理第一行
% for i=1:n
%     if sginarry(1,i)==1
%     En_PtCloud_int(1,i) = bitxor(PtCloud_int(1,i), W(1,i));
%     elseif sginarry(1,i)==0
%     En_PtCloud_int(1,i) = bitxor(bitxor(PtCloud_int(1,i), W(1,i)), W(m,i));
%     end
% end
if sginarry(1)==1
    En_PtCloud_int(1,:) = bitxor(PtCloud_int(1,:), W(1,:));
else
    En_PtCloud_int(1,:) = bitxor(bitxor(PtCloud_int(1,:), W(1,:)), W(m,:));
end
for k=2:m
%     for i =1:n
        if sginarry(k) ==1
        En_PtCloud_int(k,:)  = bitxor(bitxor(En_PtCloud_int(k-1, :), PtCloud_int(k,:)), W(k,:));
        elseif sginarry(k) == 0
        En_PtCloud_int(k,:) = bitxor(bitxor(PtCloud_int(k,:), W(k,:)), W(k-1, :));
        end
%     end
end
%}

end