%% 初始化
%{
close all
clear
addpath('..\数据')
% 读取txt文件
data = load('StGallenCathedral_station6_rgb_intensity-reduced.txt');
% 提取坐标和颜色
xyz = data(1:10:end, 1:3);
% rgb = data(:,5:7);
% 创建pointCloud对象
% ptCloud = pointCloud(xyz,'Color',rgb);
PtCloud1 = pointCloud(xyz);
figure, pcshow(PtCloud1)    % 显示原点云
title('原图')
% ptCloud.Color = uint8(rgb);
%}
% {
clear
clc 
close all

addpath(genpath('../../src'))
addpath('../../data', '../../chaotic_analysis')
ptcloud = pcread('ajaccio_2.ply');  % 读取数据
PtCloud1 = pointCloud(ptcloud.Location(1:50:end,:));  %稀疏化
figure, pcshow(PtCloud1)    % 显示原点云
title('原图')
clear ptcloud

tic
En_PtCloud = encryption0417(PtCloud1);
toc

de_PtCloud = decryption0417(En_PtCloud);
