%%%%checkOK20260609%%%%
function [ AveDeg ]= CalAverageDegree( NWlist, SpeGroups, FileName  ) 

TotalReactantsProducts=(NWlist(:,1:3)>0).*(  (2-NWlist(:,4))*ones(1,3)   );
AveDeg=sum(sum(TotalReactantsProducts))/size(SpeGroups,1);

writematrix(AveDeg,FileName);

end