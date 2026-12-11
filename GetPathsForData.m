function [BasePath,OriginalLENADataPath,TempWavFilePath] = GetPathsForData()

% RV, Nov 2026
% This function reads in the necessary paths for the scripts (written in response to data editor's comments).
% MAKE SURE TO EDIT BELOW PER INSTRUCTIONS:
    % - For BasePath: FIRST edit the text in the BaseDataPathConfig.txt file to point to where your Data_ForBurstinessPaper folder is. Make sure to end with 
    %                 the forward slash ('/'; or the separator for your file system, as appropriate, keeping in mind how MATLAB and R read those in) 
    %                 as indicated in the .txt file, but do not use single or double quotes (also as indicated in the .txt file).
    %                 THEN, edit the path string inside fileread() for 'BasePath = fileread()' below to point to where BaseDataPathConfig.txt is located. 
    %                 Based on the directory organisation provided, this .txt file *should* be in a parent folder which has all the code and data
    %                 as indicated in 'Metadata_CodeAndFiles.xlsx' or its .pdf counterpart.
    %                 NOTE that Data_ForBurstinessPaper is effectively the working data directory for this project (except for the LENA files (e.g., .its
    %                 and .wav), as well as human listener annotation .eaf files. These are not shared publicly), see Metadata_CodeAndFiles.xlsx or its 
    %                 .pdf counterpart for details.
    % - For OriginalLENADataPath: FIRST edit the text in the LENADataPathConfig.text file to point to where your LENA files (e.g., .its, .wav) are. Make 
    %                             sure to end with the forward slash ('/'; or the separator for your file system, as appropriate, keeping in mind how 
    %                             MATLAB and R read those in) as indicated in the .txt file, but do not use single or double quotes (also as indicated 
    %                             in the .txt file).
    %                             THEN, edit the path string inside fileread() for 'OriginalLENADataPath = fileread()' below to point to where 
    %                             LENADataPathConfig.text is located. Note that .its files for this project are not shared publicly, so the relevant 
    %                             script ('A1_CopyItsFilestoFolder.m') is only shared for completeness. Should you have access to .its files 
    %                             through HomeBank, the data organisation is likely different than what was internally used for the Burstiness paper.
    %                             In the internal project org, LENA files are organised into folders by infant, and these infant-level folders are then under
    %                             a single LENA folder. The way A1_CopyItsFilestoFolder.m is written, the path text in LENADataPathConfig.txt 
    %                             should point to this parent LENA folder. As such, you may have to also edit 'A1_CopyItsFilestoFolder.m' according to  
    %                             how .its files are organised OR download the .its files directly into a single folder corresponding to 'A1_ItsFiles'. 
    %                             See also 'Metadata_CodeAndFiles.xlsx' or its .pdf counterpart for details on how data in this project is organised
    % - For TempWavFilePath: FIRST create a new directory 'TempWavFiles'. This is for processing the segments and recorderpauses files to get the time
    %                        series files that are sort of the backbone data file for this project (A5_GetTSBatchProcess.m). 
    %                        HOWEVER, some of the files required to run A5_GetTSBatchProcess.m are not shared publicly, and the script itself is only
    %                        only shared for completeness. If you do have access to the files through HomeBank or otherwise want to run this script, 
    %                        you can just create TempWaveFiles wherever is convenient to you. This is a folder for temporary short .wav clips 
    %                        to be stored during processing and these short .wav clips are deleted before A5_GetTSBatchProcess.m finishes execution (see
    %                        the script for details).
    %                        THEN, edit the path in TempWavFilePath = <path> accordingly. Make SURE to enclose in quotes and end with the '/' as shown 
    %                        (use whatever separator is appropriate for your OS, keeping in mind how MATLAB might read those in).

%BasePath = fileread(fullfile('~/Downloads/BurstinessPaperReplication/Data_ForBurstinessPaper/BaseDataPathConfig.txt'));
%OriginalLENADataPath = fileread(fullfile('~/Downloads/BurstinessPaperReplication/Data_ForBurstinessPaper/LENADataPathConfig.txt''));
TempWavFilePath = '~/Downloads/TempWavFiles/'; 

BasePath = fileread(fullfile(['~/Desktop/GoogleDriveFiles/research/IVFCRAndOtherWorkWithAnne/Pre_registration_followu/' ...
    'CodeForGitHub_COPY_Nov2026_EDITTHISONLY/BaseDataPathConfig.txt']));

OriginalLENADataPath = fileread(fullfile(['~/Desktop/GoogleDriveFiles/research/IVFCRAndOtherWorkWithAnne/Pre_registration_followu/' ...
    'CodeForGitHub_COPY_Nov2026_EDITTHISONLY/LENADataPathConfig.txt']));


