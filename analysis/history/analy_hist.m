%% 直方图分析
% 配色请参照https://zhuanlan.zhihu.com/p/596041185

function analy_hist(En_PtCloud, PtCloud1, num)
% 绘制密文直方图，并保存对应变量
% En_PtCloud,：密文
% PtCloud1：明文
% num：直方图数量
% num = 1000;
% 绘制密文直方图，并保存
figure, hold on
k=1;
for i=1:3
    subplot(2,3,k)    
%     @h(k) = hist(En_PtCloud(:,i),num);
    
    set(gca,'LineWidth',1)
    title(['密文第' num2str(i) '列直方图'])
    [counts,centers] = hist(En_PtCloud(:,i),num);
    saveChist4mat(counts, centers, i)
    k = k+1;
end

% 绘制明文直方图，并保存
for i=1:3
    subplot(2,3,k)
    k = k+1;
    hist(PtCloud1.Location(:,i),num);
    set(gca,'LineWidth',1)
%     set(gcf,'FaceColor', [1,0.2,0.2])
    title(['明文第' num2str(i) '列直方图'])
    [counts,centers] = hist(PtCloud1.Location(:,i),num);
    savePhist4mat(counts, centers, i)
end

end

%% 保存密文直方图数据
function saveChist4mat(counts, centers, i)
% 将直方图数据保存为mat，以备用于origin分析
counts = counts';
centers = centers';
hist2 = [centers counts];
save(['analysisData\hist\密文第' num2str(i) '.mat'], 'hist2')
end

%% 保存明文直方图数据
function savePhist4mat(counts, centers, i)
% 将直方图数据保存为mat，以备用于origin分析
counts = counts';
centers = centers';
hist2 = [centers counts];
% save c2.mat hist2
save(['analysisData\hist\明文第' num2str(i) '.mat'], 'hist2')
end