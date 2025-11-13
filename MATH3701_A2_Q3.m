clear all;

theta=[0,pi,pi/2];
inputs = -5:0.01:5;
[u,v] = meshgrid(inputs,inputs);
% [u,theta,v] = meshgrid(inputs,theta_vals,inputs);

for n = 1:length(theta)
    x(n,:,:) = sin(theta(n))*cosh(v).*cos(u) + cos(theta(n))*sinh(v).*sin(u);
    y(n,:,:) = sin(theta(n))*cosh(v).*sin(u) - cos(theta(n))*sinh(v).*cos(u);
    z(n,:,:) = v*sin(theta(n)) + u*cos(theta(n));
end

for n = 1:length(theta)
    figure
    xs = squeeze(x(n,:,:));
    ys = squeeze(y(n,:,:));
    zs = squeeze(z(n,:,:));
    surf(xs,ys,zs,'EdgeColor','none')
    %
    xlim([-4,4])
    ylim([-4,4])
    zlim([-4,4])
    %}
    title(['Surface plot for \theta = ', num2str(theta(n))])
end