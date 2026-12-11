This directory contains code written to generate most of the figures presented in the Burstiness paper (some figures are generated using scripts in `A2_DataSummaryAnalyses`. The `README` in the relevant directory highlights these instances). Executable scripts with the prefix `SI_Rev` were written to generate additional plots in response to reviewer comments on the Burstiness paper.

`Fig1_MainTxt_AndAssociatedSIFigs.m` generates Supplementary Figs. S25-S28. In a previous version, some of these figures were part of Fig. 1 in the main text, ergo the name of the file. 

`Fig2_MainTxt_PrevStSiBeta.m` generates Fig. 2 in the main text. Requires `DrawLineAndPatchForCI.m` and `GetPrevStSiEffFig.m`.

`Fig3_MainTxtAndAssociatedSuppFigs_RespBeta.m` generates Fig 3 in the main text + Supplementary Figs. S32 and S33. Requires `GetRespBetaFigs.m` and `GetRespBetaFigs_SI.m`.

`SI_FigS1_DataSummary_AgeDistributionPlots.m` generates supplementary figure S1.

`SI_FigS2_LdaySegsDurAndNumsSummarywErrBars_ChnAd0IviMerged.m` generates supplementary figure S2.

`SI_FigS3_ValdataSegsDurAndNumsSummarywErrBars_ChnAd0IviMerged.m` generates supplementary figure S3.

`SI_FigS4_DataSummary_TotVocNumsAndDur.m` generates supplementary figure S4.

`SI_FigS5_S7_LdayDurAndNumsRecDayTotsSummary_ChnAd0IviMerged.m` generates supplementary figures S5 and S7.

`SI_FigS6_S8_ValDataDurAndNumsRecDayTotsSummary_ChnAd0IviMerged.m` generates supplementary figures S6 and S8.

`SI_FigsS21_S22_RelSummaryTabAndPlots.m` generates supplementary figures S21 and S22. 

`SI_IEiAndDurDistPlots_LENA.m` generates supplementary figures S9, S11, S13, and S15. Requires `GetUttDurations.m`.

`SI_IEiAndDurDistPlots_ValData.m` generates supplementary figures S10, S12, S14, and S16. Requires `GetUttDurations.m`.

`SI_Rev_BurstinessPlots.m` generates supplementary figure S17. 

`SI_Rev_HierarchicalClusteringDemoPlots.m` generates supplementary figure S18.

`SI_Rev_Prev2IEICtrlFigs.m` generates supplementary figure S34.

`SI_Rev_RespEffFigs_Prev1vs2IEI.m` generates supplementary figures S35 and S36.

For more specific details, please read comments and other notes in the files before executing them.
