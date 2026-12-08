%%%%checkOK20260617%%%%
function [err_abs]= AnalysisOrderNum( NWlistA, SpeGroupsA, SpeciesA, NWlistD, SpeGroupsD, SpeciesD ,zc ) 

orderMat=[1,1,2,2,3,3;
          2,3,1,3,1,2;
          3,2,3,1,2,1];

MaxIter=10;

for IDa=1:1:size(orderMat,2)
  
    disp('start: additional investigation regarding the order and number of iterations');
    disp(orderMat(:,IDa)');
    pause(1.0);


    NWlistB=NWlistA;
    SpeGroupsB=SpeGroupsA;
    SpeciesB=SpeciesA;

    for IDite=1:1:MaxIter
        for IDb=1:1:size(orderMat,1)
            now_step='';
            switch orderMat(IDb,IDa)
            case 1
                now_step='iso';
            case 2
                now_step='sim';
            case 3
                now_step='ter';
            end
            [ NWlistB,SpeGroupsB, SpeciesB] ...
                = IterateMerge( NWlistB ,SpeGroupsB, SpeciesB,zc, now_step ,0) ;
        end    
    
        if (IDite>=2)%%%% check the consistency after two or more iterations %%%%
            err_abs=max(max(abs((NWlistB-NWlistD))))+...
                    max(max(abs((SpeGroupsB-SpeGroupsD))))+...
                    max(max(abs((SpeciesB-SpeciesD))))
            if (err_abs>0)
                disp('err: the order and number of iterations')
                pause
            end
        end

    end%for IDite=1:1:MaxIter

end%for IDa=1:1:size(orderMat,2)


disp('finish: additional investigation regarding the order and number of iterations');
end