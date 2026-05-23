clear; clc

%Ritwika VPS, Jan 2025
% This script takes the recording day level burstiness measure tables and the rec level previous IEI correlation tables and estimates the Pearson's correlation (at the age group 
% level) for the LENA daylong data and the validation data. We choose to split both the Lday and validation data at the age level to be able to compute Pearson's correlation 
% coeffs without having to account for repeated measures (i.e., data from the same infant at diff ages). NOTE that the LENA daylong burstiness table has ages other than 3, 6, 9, 
% and 18 months, which we will filter out for.

%-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
%PLEASE CHANGE PATHS AND STRINGS IN FUNCTION CALL APPROPRIATELY
DataPath = '/Users/ritwikavps/Desktop/GoogleDriveFiles/research/IVFCRAndOtherWorkWithAnne/Pre_registration_followu/Data/ResultsTabs/DataDescriptionSummaries/';
%-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
cd(DataPath)

%Get rec level prev IEI betas
opts = detectImportOptions('RecLvlPrevStSizeAndRespBetas.csv');
opts = setvartype(opts, 'InfID','string'); %so taht the infant ID is read in as a string
IeiCorrTab = readtable('RecLvlPrevStSizeAndRespBetas.csv',opts);
IeiCorrTab = IeiCorrTab(IeiCorrTab.RespWin_Seconds == 1,:); %all response windows have the same prev iei corrs, so we can filter
%ERROR CHECK (somewhat redundant)!
if numel(unique(IeiCorrTab.RespWin_Seconds)) ~= 1
    error('There should only be one response window value after filtering')
end
IeiCorrTab = IeiCorrTab(:,{'InfAge_Months','InfID','PrevSt_Beta','ResponseType','DataType'}); %select required cols only
IeiCorrTab = renamevars(IeiCorrTab,'InfID', 'InfantID');
IeiCorrTab.InfID = IeiCorrTab.InfantID; %rename infant id column to match burstiness table so the tables can be joined

%data type strings and speaker types for burstiness table 
DataType_Burstiness = {'Lday','L5min','H5min','H5min_T_Ad'};
SpkrType_Burstiness = {'CHNSP','AN'};

%data type strings and speaker (response) types for prev iei corr table
DataType_IeiCorr = {'LENA','LENA5min','Hum-AllAd','HumChildDirAdOnly'};
RespType_IeiCorr = {'ANRespToCHNSP','CHNSPRespToAN'};

u_Ages = [3 6 9 18]'; %ages in months

Ctr = 0; %Initialise counter variable

%figure('Color',[1 1 1]); hold all
%xlim([-1 1]); ylim([-1 1]);

for i_datatype = 1:numel(DataType_IeiCorr) %go through data types

    IeiCorrTab_CurrDataType = IeiCorrTab(strcmp(IeiCorrTab.DataType,DataType_IeiCorr{i_datatype}),:); %subset prev iei correlation tab for data type
    %ERROR CHECK (somewhat redundant)!
    if numel(unique(IeiCorrTab_CurrDataType.DataType)) ~= 1
        error('There should only be one data type after filtering')
    end
    
    %Get rec level burstiness table (read in the correct sheet for the current data ty[e).
    opts = detectImportOptions('RecLvlBurstinessMeasure.xlsx','Sheet',DataType_Burstiness{i_datatype}); %opts makes sure that we are reading in the correct sheet
    opts = setvartype(opts, 'InfantID','string');
    BurstinessTab_CurrDataType = readtable('RecLvlBurstinessMeasure.xlsx',opts);
    BurstinessTab_CurrDataType = BurstinessTab_CurrDataType(:,{'BurstinessQt','SpeakerType','InfantID','InfantAgeMonths','NumIeis'}); %select required cols only

    %go through unique ages as well as the speaker type cuz we want to compare each speaker type x age combo.
    for i_age = 1:numel(u_Ages)
        for i_spkr = 1:numel(SpkrType_Burstiness)

            Ctr = Ctr + 1;

            %filter for age and speaker (or response) type
            IeiCorr_AgeSpkrTab = IeiCorrTab_CurrDataType(strcmp(IeiCorrTab_CurrDataType.ResponseType,RespType_IeiCorr{i_spkr}) ...
                                                                    & IeiCorrTab_CurrDataType.InfAge_Months == u_Ages(i_age),:); %iei correlation tab
            Burstiness_AgeSpkrTab = BurstinessTab_CurrDataType(strcmp(BurstinessTab_CurrDataType.SpeakerType,SpkrType_Burstiness{i_spkr}) ...
                                                                    & BurstinessTab_CurrDataType.InfantAgeMonths == u_Ages(i_age),:); %burstiness measure tab

            %ERROR CHECKS (somewhat redundant)!
            if ~strcmp(unique(IeiCorr_AgeSpkrTab.ResponseType),RespType_IeiCorr{i_spkr}) || (unique(IeiCorr_AgeSpkrTab.InfAge_Months) ~= u_Ages(i_age))
                error('Response type or infant age are not as expected for iei correlation tab; filtering error. CHECK')
            end

            if ~strcmp(unique(Burstiness_AgeSpkrTab.SpeakerType),SpkrType_Burstiness{i_spkr}) || (unique(Burstiness_AgeSpkrTab.InfantAgeMonths) ~= u_Ages(i_age))
                error('Speaker type or infant age are not as expected for burstiness tab; filtering error. CHECK')
            end

            if (numel(IeiCorr_AgeSpkrTab.InfantID) ~= numel(unique(IeiCorr_AgeSpkrTab.InfantID))) || ...
                    (numel(Burstiness_AgeSpkrTab.InfantID) ~= numel(unique(Burstiness_AgeSpkrTab.InfantID)))
                error('There should not be more than one instance of the same infant ID in the burstiness or iei correlation table *after* filtering by age and speaker type.')
            end

            %join the tables: outerjoin joins based on the common column(s) (infant ID, in this case) such that if T1 has elements that T2 does not have, the combined table will 
            % have the row for T1 (including the infant ID) and the corresponding cols from T2 will be NaN.
            CombinedTab = outerjoin(IeiCorr_AgeSpkrTab,Burstiness_AgeSpkrTab);
            CombinedTab = CombinedTab(~isnan(CombinedTab.BurstinessQt) & ~isnan(CombinedTab.PrevSt_Beta),:); %Remove rows that have NaN values ofr the prev IEI corr or the 
            % burstiness measure

            %plot(CombinedTab.PrevSt_Beta,CombinedTab.BurstinessQt,'r.')

            %get correlation coeff and other details
            [CorrMat,CorrPvalMat,CorrCI_LwrMat,CorrCI_UppMat] = corrcoef(CombinedTab.PrevSt_Beta,CombinedTab.BurstinessQt,'Alpha',0.01,'Rows','complete');

            %Put everything together for table
            PearCor(Ctr,1) = CorrMat(1,2); 
            PearCorPval(Ctr,1) = CorrPvalMat(1,2);
            PearCorCI_99_9_L(Ctr,1) = CorrCI_LwrMat(1,2);
            PearCorCI_99_9_U(Ctr,1) = CorrCI_UppMat(1,2);
            DataType{Ctr,1} = DataType_Burstiness{i_datatype};
            SpeakerType{Ctr,1} = SpkrType_Burstiness{i_spkr};
            InfantAge_Months(Ctr,1) = u_Ages(i_age);
            NumRecs(Ctr,1) = height(CombinedTab);
        end
    end
end

%create and write output table
IeiCorr_x_BurstinessMeas_CorrTab = table(PearCor,PearCorPval,PearCorCI_99_9_L,PearCorCI_99_9_U,DataType,SpeakerType,InfantAge_Months,NumRecs);
IeiCorr_x_BurstinessMeas_CorrTab = sortrows(IeiCorr_x_BurstinessMeas_CorrTab,{'DataType','SpeakerType','InfantAge_Months'});
writetable(IeiCorr_x_BurstinessMeas_CorrTab,'IeiCorr_x_BurstinessMeasPearsonCorrByAgeSpkrAndDataType.csv')





