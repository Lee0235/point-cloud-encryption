%% 计算距离
% D = pdist(X,Distance)
% D = pdist(X) 返回 X 中成对观测值之间的欧几里德距离。
% D = pdist(X,Distance) 使用 Distance 指定的方法返回距离。
% 'hamming'      Hamming 距离，即相异坐标所占的百分比。
% 'chebychev'	 Chebychev 距离（最大坐标差）。

%% 计算欧式距离
%{
% 假设计算矩阵ab的欧氏距离，则sqrt{(a-b)(a-b)^T}
% 则c = (a-b).^2     d = sqrt(sum(c(:)))
a = rand(5);
b = rand(5);
c = (a-b).^2;
d = sqrt(sum(c));   % sum是按列相加
fprintf('欧氏距离：%f',d)
%}

[m,n] = size(PtCloud1.Location);
s = (de_PtCloud(1:m,:) - PtCloud1.Location(1:m,:)).^2;
d = sqrt(sum(s'));
figure,plot(d)
set(0,'defaultfigurecolor','w')     % 设置背景为白色

%%
% 计算Hausdorff distance
% 调用函数HausdorffDistance
% a = rand(5);
% b = rand(5);
% [m, n] = size(a);
% d = zeros(m,n);
% for i=1:m*n
%     d(i)=HausdorffDistance(a(i), b(i));
% end
% disp('Hausdorff Distance:%f',d)

%% 计算相关性


