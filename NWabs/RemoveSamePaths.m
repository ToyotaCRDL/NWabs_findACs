%%%%20260617checkOK%%%%
%%%%20241210checkOK%%%%
%%%%checkOK20230119%%%%
function [ NWlist  ]= RemoveSamePaths( NWlist_in ) 

NWlist=NWlist_in;


for IDa =1:1:size(NWlist,1)
for IDb =IDa+1:1:size(NWlist,1)
    if (  max(abs(NWlist(IDa,1:3)-NWlist(IDb,1:3) )) ==0 && min( NWlist(IDa,4),NWlist(IDb,4) ) >=0 )
       NWlist(IDa,4) = min( NWlist(IDa,4),  NWlist(IDb,4) );
       NWlist(IDb,4) = -1;
    end
end
end
NWlist=NWlist( find( NWlist(:,4)>=0 )  , :);


%%%% 202606 added %%%% 202606 added %%%% 
%% This code removes same paths such as %%
%% NWlist(IDa,:)=[0, X, Y, 0] i.e. X <-> Y %%
%% NWlist(IDb,:)=[0, X, Y, 0] i.e. Y <-> X %%
for IDa =1:1:size(NWlist,1)
for IDb =IDa+1:1:size(NWlist,1)
    if (NWlist(IDa,4)==0 && NWlist(IDb,4)==0 )%%if both paths are bidirectional%% 
    if (NWlist(IDa,1)==0 && NWlist(IDb,1)==0 )%%if both paths have single reactant%% 
    
        if ( NWlist(IDa,2)==NWlist(IDb,3) && NWlist(IDa,3)==NWlist(IDb,2) )
           NWlist(IDa,4) = 0;
           NWlist(IDb,4) = -1;
        end

    end
    end
end
end
NWlist=NWlist( find( NWlist(:,4)>=0 )  , :);
%%%% 202606 added %%%% 202606 added %%%% 


end