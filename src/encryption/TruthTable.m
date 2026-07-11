function sginarry = TruthTable(X)
% 生成真值表，将传入的混沌序列X转化为n×3的01代码
X = X.*10^14;
sginarry = dec2bin((mod(X,511))')-'0';
sginarry_1 = xor(sginarry(:,1),and(xor(sginarry(:,1),sginarry(:,3)),...
    xor(sginarry(:,2),sginarry(:,3))));
sginarry_2 = xor(sginarry(:,4),and(xor(sginarry(:,4),sginarry(:,6)),...
    xor(sginarry(:,5),sginarry(:,6))));
sginarry_3 = xor(sginarry(:,7),and(xor(sginarry(:,7),sginarry(:,9)),...
    xor(sginarry(:,8),sginarry(:,9))));

sginarry = [sginarry_1 sginarry_2 sginarry_3];
end