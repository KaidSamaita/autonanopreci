 %material balance handler
 function expconditions = matbalance( orgcomp, aqorg, totfl)
            aqflow = (aqorg/100)*totfl;
            orgflow = totfl-aqflow;
            primorg = orgcomp/0.8;
            org2flow = (primorg/100)*orgflow;
            org1flow = orgflow-org2flow;
            expconditions = [ aqflow org1flow org2flow];
        end