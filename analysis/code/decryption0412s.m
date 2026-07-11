function de_PtCloud = decryption(En_PtCloud)

blockSize = 2;

load('KEY1.mat')
load('key.mat')

[m,n] = size(En_PtCloud);
% 密钥生成
a=1.8; b=2.1; c=1.3;
x0 = 0.1; y0=0.2; z0=0.21;
output = MapSineHenon_fun(a, b, c, KEY(1), KEY(2), KEY(3), m*n+100);
x = output(1,:);
y = output(2,:);
z = output(3,:);
%% 解密
de_PtCloud_int = floor(En_PtCloud);
de_PtCloud_decimal = En_PtCloud - de_PtCloud_int;

de_PtCloud_int = AxisTranslation(de_PtCloud_int, x_min, y_min, z_min);

% 解扩散
de_PtCloud_int = de_TruthTableEncry0412s(de_PtCloud_int, x, y, A);
% 解置乱
[de_PtCloud_int, de_PtCloud_decimal] = deblockScrambling(de_PtCloud_int,...
    de_PtCloud_decimal, blockSize, x, z);

de_PtCloud_int = deAxisTranslation(de_PtCloud_int, x_min, y_min, z_min);
de_PtCloud = de_PtCloud_int + de_PtCloud_decimal;      % 合并整数和小数部分

pc = pointCloud(de_PtCloud);
figure,pcshow(pc)
% title('解密后的点云')

% setAxes()

% ptCloudOut_1 = pcdenoise(pc);   % 剔除异常点
% figure,pcshow(ptCloudOut_1)
% title('剔除异常点')
end

function setAxes
ax=gca;hold on;
box on
% ax.XGrid='on';
% ax.YGrid='on';
% ax.XMinorTick='on';
% ax.YMinorTick='on';
ax.LineWidth=1.5;
% ax.GridLineStyle='-.';
ax.FontName='Cambria';
ax.FontSize=12;
ax.GridAlpha=.03;
end
