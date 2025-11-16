function [] = result_plot_lrnCurve(tIter, error)
    semilogy(1:tIter, error, "ro-");
end