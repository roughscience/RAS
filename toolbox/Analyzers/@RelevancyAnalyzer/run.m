function RA = run(RA, options)

arguments
    RA RelevancyAnalyzer
    options.doBootstrap (1,1) logical = true
end

if options.doBootstrap
    RA = RA.bootstrap();

else
    if isempty(RA.bootstrapTable)
        error("The bootstrapTable property is empty.");

    end

end

RA = computerelevancy(RA);