#RV
##This script takes data tables with current and previous IVIs, for each recording day at different rersponse window thresholds, and gets the
#beta values for previous step size effect and response effect at the corpus level. This is done for LENA day-long data, human-listener labelled 5 min sections, and corresponding LENA 5
#min sections

#load required librarues
library(lme4); library(lmerTest); library(pracma); library(sjmisc); library(tidyverse); library(this.path); library(performance) #to compute Rsq for lmer
#ref: A general and simple method for obtaining R2 from generalized linear mixed-effects models. Nakagawa and Holger 

#source necessary functions
source(this.path::here('GetLmerCoeffsForResponseBetas_w_OptlPrevStSizeCtrl.R'))

FilePattern <- '.*IviOnly.csv' #this is the string to pick out relevant files (See user-deifned fn WriteOpToFile_RespEffBetas for details)
CILvl <- 99.9 #specify desired confidence interval in the form of a percent value. That is, for 95% confidence intervals, CILvl = 95 (correponding to 
# a p-value alpha threshold = 0.05) and so on and so forth
CIStr <- gsub('\\.','_',strcat(as.character(CILvl),'prc')) #convert the CILvl to a string, add 'prc' to signify percent, then sub the decimal point ('.')

BaseDataPath <- readLines(this.path::here('../BaseDataPathConfig.txt'),warn = FALSE)
WriteOpPath <- str_c(BaseDataPath,'ResultsTabs/ResponseAnalyses/')
#-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
#LENA day-long files
WorkingDir_LENA <- str_c(BaseDataPath,'ResultsTabs/ResponseAnalyses/ResponseEffect_w_CurrPrevStSizeControl_LENA/')
DataType_LENA <- 'LENA'

#LENA 5 min matched files
WorkingDir_LENA5min <- str_c(BaseDataPath,'ResultsTabs/ResponseAnalyses/ResponseEffect_w_CurrPrevStSizeControl_LENA5min/')
DataType_LENA5min <- 'LENA5min'

#human listener labelled files: all adult utterances
WorkingDir_Hum_AllAd <- str_c(BaseDataPath,'ResultsTabs/ResponseAnalyses/ResponseEffect_w_CurrPrevStSizeControl_H/')
DataType_Hum_AllAd <- 'Hum-AllAd'

#human listener labelled files with child directed AN utterances only
WorkingDir_Hum_ChildDirAd <- str_c(BaseDataPath,'ResultsTabs/ResponseAnalyses/ResponseEffect_w_CurrPrevStSizeControl_H_ChildDirANOnly/')
DataType_Hum_ChildDirAd <- 'HumChildDirAdOnly'

#put together lists for working directories and data types
WorkingDir <- c(WorkingDir_LENA,  WorkingDir_LENA5min,  WorkingDir_Hum_AllAd,   WorkingDir_Hum_ChildDirAd)
DataType <- c(DataType_LENA,      DataType_LENA5min,    DataType_Hum_AllAd,     DataType_Hum_ChildDirAd)

for (PrevStSiCtrlorNo in c('wCtrl','woCtrl')){ #
  if (strcmp(PrevStSiCtrlorNo,'wCtrl')){
    CtrlTxtInSinkFileName = '_W_'
  } else if (strcmp(PrevStSiCtrlorNo,'woCtrl')){
    CtrlTxtInSinkFileName = '_No'
  }
  SinkFileName = paste(WriteOpPath,'RespEff',CtrlTxtInSinkFileName,'PrevStSizCtrl_VarsScaleLog_CorpusLvl_IviOnly_CI',CIStr,'_ModelResultsDetails.txt',sep='')
  #print(PrevStSiCtrlorNo)
  #print(SinkFileName)
  sink(SinkFileName)
  WriteOpToFile_RespEffBetas(WorkingDir,FilePattern,DataType,WriteOpPath,PrevStSiCtrlorNo,CILvl)
  sink() #close sink
}





