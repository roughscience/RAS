# RAS: Roughness Analysis System

The Roughness Analysis System (RAS) is a MATLAB toolbox dedicated to the analysis of surface and profile topographies. Especially, this toolbox provides a framework for the development of new algorithms related to surface topography.


## Should I use this toolbox ?

If you aim to analyze surface topographies or to development new algorithms, RAS will be of interest.

However, this toolbox does not provide a graphical interface (GUI).

## How to use this toolbox ?

This toolbox contains multiple toolsets for the analysis of maps.

### Map processing

'''matlab

    A = Surface("Abrasion.sur");
    A = A.removeform(3).fill().removeform(3);

    [SELP, SEHP] = A.gaussianfilter(20:20:120);
    
    SE = Series();
    SE = SE.push(SELP);
    SE = SE.push(SEHP);

    results = SE.roughnessparameters();
    writetable(results, 'out.csv', 'delimiter', ';');

'''