function AFC = getMaterialCurve(AFC, S)

[histogramValues, heights] = histcounts(S.Z, AFC.binsNumber);
histogramValues = histogramValues(end:-1:1);
AFC.heights = heights(end:-1:1);
% AFC.heights = AFC.heights + abs(min(AFC.heights));
materialRatio = [1, cumsum(histogramValues)];
AFC.materialRatio = materialRatio ./ max(materialRatio) .* 100;

end