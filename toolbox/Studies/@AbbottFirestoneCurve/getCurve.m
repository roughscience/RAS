function AFC = getCurve(AFC, S)

AFC = AFC.getMaterialCurve(S);

ftype = fittype('smoothingspline');
AFC.fitSmc = fit(AFC.materialRatio.', AFC.heights.', ftype);

ftype = fittype('poly1');
mask = AFC.materialRatio >= (100 - AFC.EquivalenceLineWidth) ./ 2 ...
    & AFC.materialRatio <= 100 - ((100 - AFC.EquivalenceLineWidth) ./ 2);
fitSmc2 = fit(AFC.materialRatio(mask).', AFC.heights(mask).', ftype);
AFC.slope = fitSmc2.p1;
AFC.intercept = fitSmc2.p2;
AFC.yupper = fitSmc2(0);
AFC.ylower = fitSmc2(100);

ftype = fittype('smoothingspline');
AFC.fitSmr = fit(AFC.heights.', AFC.materialRatio.', ftype);

% slope_min = NaN;
% istart = 1;
% istart_final = 1;
% 
% % Interpolation function for bin_centers(cumsum)
% % AFC.smc_fit = interp1(materialRatio, height, 0:100);
% ftype = fittype('smoothingspline');
% AFC.fitSmc = fit(AFC.materialRatio.', AFC.heights.', ftype);
% ftype = fittype('poly1');
% mask = AFC.materialRatio >= AFC.EquivalenceLineWidth ...
%     & AFC.materialRatio <= 100 - AFC.EquivalenceLineWidth;
% fitSmc2 = fit(AFC.materialRatio(mask).', AFC.heights(mask).', ftype);
% AFC.slope2 = fitSmc2.p1;
% AFC.intercept2 = fitSmc2.p2;
% 
% % while true
% %     if AFC.materialRatio(istart) > 100 - AFC.EquivalenceLineWidth
% %         break;
% %     end
% % 
% %     slope = AFC.fitSmc(AFC.materialRatio(istart) ...
% %         + AFC.EquivalenceLineWidth) ...
% %         - AFC.heights(istart) ./ AFC.EquivalenceLineWidth;
% % 
% %     if isnan(slope_min)
% %         slope_min = slope;
% % 
% %     elseif slope > slope_min
% %         slope_min = slope;
% %         istart_final = istart;
% % 
% %     end
% % 
% %     istart = istart + 1;
% % 
% % end
% % 
% % AFC.slope = slope_min;
% % 
% % AFC.intercept = AFC.heights(istart_final) ...
% %     - slope_min * AFC.materialRatio(istart_final);
% 
% AFC.yupper = AFC.intercept2;
% AFC.ylower = slope_min * 100 + AFC.intercept;
% AFC.ylower = AFC.fitSmc(100);
% %             AFC.smr_fit = interp1(height, materialRatio); % To look at
% ftype = fittype('poly1');
% AFC.fitSmr = fit(AFC.heights.', AFC.materialRatio.', ftype);
% % AFC.heights = height;
% % AFC.materialRatio = materialRatio;
% 
% end