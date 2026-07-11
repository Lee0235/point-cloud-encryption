%% 
clc, clear, close all
addpath('..\data\')

ptCloud_origin = pcread('ajaccio_2.ply');
pt = ptCloud_origin.Location(1:100:end,1:3);
pptcloud = pointCloud(pt,'Color',ptCloud_origin.Color);
ptCloud_origin = pptcloud;
%-------------------------------
figure(1)
tic
pcshow(ptCloud_origin); 
xlabel('x'),ylabel('y'),zlabel('z')
toc
disp(['读取时间',num2str(toc)]);
%{
%% -------------生成密钥和混沌序�?-------------

key = generate_key(ptCloud_origin.Location);

u = zeros(1,4);
x0 = zeros(1,4);

for i=1:4
    u(i) = 1.29+4*((key(i)/2+key(i+3)/2))/2^8;
    x0(i) = ((key(i)/2+key(i+3)/2))/2^8;
end
[msize,~] = size(ptCloud_origin.Location);
DK = sineLogistic(u(1),x0(1),msize*3); 
P1 = sineLogistic(u(2),x0(2),msize); 
P2 = sineLogistic(u(3),x0(3),msize); 
P3 = sineLogistic(u(4),x0(4),msize); 

ptCloud_xyz=ptCloud_origin.Location;
DK = reshape(int32(floor(DK.*10^8)),msize,3);
% EncryptionTime = zeros(1,10);
%}
%% ����
En_PtCloud = encryption(pptcloud);
plyEnptCloud=pointCloud(En_PtCloud,'Color',ptCloud_origin.Color);
figure,pcshow(plyEnptCloud)
%% ����
de_PtCloud = decryption(En_PtCloud);

DeptCloud = pointCloud(de_PtCloud,'Color',ptCloud_origin.Color);     %将扩散后的�?写入点云图像
figure,pcshow(DeptCloud)
%}
%% 添加噪声后解�?
% 多次添加统计均�?
%{
noiseLevel = 0.0001;
Table_noise_attack = zeros(6,3);
tmp = zeros(10,2);

for i=1:6
    for k=1:10
    noisyData = noise(EnptCloud, noiseLevel);
    [Time,deEnptCloud1] = deEncryption_time(P1,P2,P3,DK,noisyData);
    [MSE, psnrvalue] = psnr(deEnptCloud1,pt);
    tmp(k,1) = MSE;
    tmp(k,2) = psnrvalue;
    end
%     noiseLevel = noiseLevel+0.0001;
    menan_MSE = mean(tmp(:,1));
    mean_psnrvalue = mean(tmp(:,2));

    Table_noise_attack(i,:) = [noiseLevel, menan_MSE, mean_psnrvalue];
    noiseLevel = noiseLevel+0.0002;
end

DeptCloud = pointCloud(deEnptCloud1,'Color',ptCloud_origin.Color);     %将扩散后的�?写入点云图像
figure,pcshow(DeptCloud)
%}
% 显示噪声攻击结果
noiseLevel = 0.0001;
Table_noise_attack = zeros(6,3);
% tmp = zeros(10,2);

for i=1:6
    noisyData = noise(En_PtCloud, noiseLevel);
    de_PtCloud = decryption(noisyData);
    [MSE, psnrvalue] = psnr(de_PtCloud,pt);
%     noiseLevel = noiseLevel+0.0001;

    Table_noise_attack(i,:) = [noiseLevel, MSE, psnrvalue];
    noiseLevel = noiseLevel+0.0002;
    
    
DeptCloud = pointCloud(de_PtCloud);     %将扩散后的�?写入点云图像
figure,pcshow(DeptCloud)
end

% DeptCloud = pointCloud(deEnptCloud1,'Color',ptCloud_origin.Color);     %将扩散后的�?写入点云图像
% figure,pcshow(DeptCloud)
% figure,plot(Table_noise_attack(:,1),Table_noise_attack(:,3))
% hold on
% plot(Table_noise_attack(:,1),Table_noise_attack(:,2))