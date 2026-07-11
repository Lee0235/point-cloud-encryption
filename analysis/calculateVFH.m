%%
function vfhDescriptor = calculateVFH(pointCloud)
    % pointCloud: nx3 matrix where each row is a 3D point (x, y, z)

    % 1. Calculate the centroid of the point cloud
    centroid = mean(pointCloud, 1);

    % 2. Subtract the centroid from all points to move the cloud to the origin
    centeredPointCloud = pointCloud - repmat(centroid, size(pointCloud, 1), 1);

    % 3. Compute the spherical coordinates (radius, theta, phi) for each point
    radius = sqrt(sum(centeredPointCloud.^2, 2));
    theta = atan2(centeredPointCloud(:,2), centeredPointCloud(:,1)); % Azimuth angle
    phi = atan2(sqrt(sum(centeredPointCloud(:,1:2).^2, 2)), centeredPointCloud(:,3)); % Polar angle

    % 4. Normalize angles
    theta = mod(theta + 2*pi, 2*pi);
    phi = mod(phi + pi, 2*pi) - pi;

    % 5. Define bins for the histograms
    numBinsTheta = 12;
    numBinsPhi = 8;
    numBinsRadius = 6;
    binsTheta = linspace(0, 2*pi, numBinsTheta+1);
    binsPhi = linspace(-pi, pi, numBinsPhi+1);
    binsRadius = linspace(0, max(radius), numBinsRadius+1);

    % 6. Compute histograms
    [histTheta, ~] = histcounts(theta, binsTheta);
    [histPhi, ~] = histcounts(phi, binsPhi);
    [histRadius, ~] = histcounts(radius, binsRadius);

    % 7. Concatenate histograms and normalize
    vfhDescriptor = [histTheta; histPhi; histRadius];
    vfhDescriptor = vfhDescriptor / sum(vfhDescriptor);

    vfhDescriptor = vfhDescriptor / sum(vfhDescriptor); % 归一化，确保总和为1

    % 返回VFH描述符
    return;
end

% 调用函数计算VFH
vfh = calculateVFH(pointCloud);

% 绘制VFH直方图
figure;
imagesc(reshape(vfh, [numBinsTheta+1, numBinsPhi+1, numBinsRadius+1]));
colormap(gray);
title('VFH Descriptor');
xlabel('Theta Bins');
ylabel('Phi Bins');
zlabel('Radius Bins');
colorbar;