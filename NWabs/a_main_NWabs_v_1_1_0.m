%%%%20260617checkOK%%%%
%%%%20241210checkOK%%%%
%%%%%%%%
clear all
close all
format short

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Remark:
%The stoichiometric coefficients in the Formose reaction are simply defined.
%All coefficients of NWlist(:,1:3) are 1.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Remark:
%Stoichiometric consistent condition is not needed to be checked in the
%Formose reaction because each group in SpeGroups contain the same number
%of Carbons.
% This is sufficient for the stoichiometric consistent condition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

zc=zc20230112;

mkdir(zc.FolderName);

%%%%20260617mod%%%%
NWlist0= readmatrix(zc.DataName);
%%%%20260617mod%%%%

[ SpeGroups ]= ArrangeGroups( reshape(NWlist0(:,1:3),[],1) );
SaveNW( NWlist0,SpeGroups, 'ori_graph',zc ) ;

[ SpeGroups ]= ArrangeGroups( reshape(NWlist0(:,1:3),[],1) );
[ NWlistA, Species ]= ArrangeNWlist( NWlist0, SpeGroups ); 
SaveNW( NWlistA,SpeGroups, 'graphA',zc ) ;


%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
SpeGroupsA=SpeGroups;
SpeciesA=Species;
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%

[ NWlistB,SpeGroups, Species]= IterateMerge( NWlistA ,SpeGroups, Species,zc, 'iso',1 ) 
[ NWlistC,SpeGroups, Species]= IterateMerge( NWlistB ,SpeGroups, Species,zc, 'sim',1 )
[ NWlistD,SpeGroups, Species]= IterateMerge( NWlistC ,SpeGroups, Species,zc, 'ter',1 ) 

SaveNW( NWlistD,SpeGroups, 'abs_graph',zc ) ;


%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
[ err_abs ]= AnalysisOrderNum( NWlistA, SpeGroupsA, SpeciesA, NWlistD, SpeGroups, Species ,zc );
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%
%%%% 202606added %%%%%%%% 202606added %%%%%%%% 202606added %%%%


disp('finished')
return