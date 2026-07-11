function d = HausdorffDistance(A, B)
% 豪斯多夫距离讲解https://zhuanlan.zhihu.com/p/351921396
% Hausdorff distance是描述两组点集之间相似程度的一种量度
% 计算A中每个元素ai到B的距离，di=[]
% 选取di最小值置为dmini，然后取dmini的最大值

[m1, n1] = size(A);
[m2, n2] = size(B);
m = min(m1, m2);
n = min(n1,n2);

tmp = zeros(m,1);
d = zeros(1,m);

% for i=1:n
    parfor j=1:m
        tmp = A(j, 1) -B(:,1);
        d(j) = min(tmp);
    end

% end
end