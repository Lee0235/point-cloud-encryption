function [MSE, psnrvalue] = psnr(image1,image2)
% image1和image2大小相等
% row=size(image1,1); % 图像的长
% col=size(image1,2); % 图像的宽
[m1, n] = size(image1);
[m2, n] = size(image2);
m = min(m2, m1);
image1=double(image1);
image2=double(image2);

% B=32;         % 编码一个像素所用二进制位数
% MAX=2^B-1;   % 图像的灰度级数
MAX1 = max(max(image1));
MAX2 = max(max(image2));
MAX = max(MAX1, MAX2);

MSE=sum(sum((image1(1:m,:)-image2(1:m,:)).^2))/(m*n);     % 均方差
psnrvalue=20*log10(MAX/sqrt(MSE));
end
