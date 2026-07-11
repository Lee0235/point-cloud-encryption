%%
% 假设你的数据存储在一个向量中
data = PtCloud1.Location;

% 计算数据的唯一值及其频率
[uniqueValues, ~, idx] = unique(data);
valueCounts = accumarray(idx, 1);

% 将频率转换为概率
probabilities = valueCounts / length(data);

% 计算信息熵
entropy = -sum(probabilities .* log2(probabilities));

% 显示结果
fprintf('信息熵为: %.4f\n', entropy);

%%
data = En_PtCloud;

% 计算数据的唯一值及其频率
[uniqueValues, ~, idx] = unique(data);
valueCounts = accumarray(idx, 1);

% 将频率转换为概率
probabilities = valueCounts / length(data);

% 计算信息熵
entropy = -sum(probabilities .* log2(probabilities));

% 显示结果
fprintf('信息熵为: %.4f\n', entropy);

%%
% 加载图像
img = PtCloud1.Location;


% 计算灰度直方图
histogram = hist(img,800);

% 计算每个灰度级的概率
totalPixels = sum(histogram);
probabilities = histogram / totalPixels;

% 清除概率为零的项，避免在计算对数时出错
probabilities = probabilities(probabilities > 0);

% 计算信息熵
entropy = -sum(probabilities .* log2(probabilities));

% 显示结果
fprintf('图像的信息熵为: %.4f\n', entropy);

%%
% 加载图像
img = En_PtCloud;

% 计算灰度直方图
histogram = hist(img,800);

% 计算每个灰度级的概率
totalPixels = sum(histogram);
probabilities = histogram / totalPixels;

% 清除概率为零的项，避免在计算对数时出错
probabilities = probabilities(probabilities > 0);

% 计算信息熵
entropy = -sum(probabilities .* log2(probabilities));

% 显示结果
fprintf('图像的信息熵为: %.4f\n', entropy);