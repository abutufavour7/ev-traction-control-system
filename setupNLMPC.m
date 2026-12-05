nx = 2;
ny = 1;
nlobj = nlmpc(nx, ny, 'MV', 1, 'MD', [2 3 4 5]);
nlobj.Model.StateFcn = "wheelStateFcn";
nlobj.Model.OutputFcn = "wheelOutputFcn";
nlobj.Model.IsContinuousTime = true;

Ts = 0.05;
nlobj.Ts = Ts;
nlobj.PredictionHorizon = 15;
nlobj.ControlHorizon = 4;

nlobj.MV.Min = 0;
nlobj.MV.Max = 1000;        % raised from 400
nlobj.MV.RateMin = -100;
nlobj.MV.RateMax = 100;

nlobj.OV.ScaleFactor = 0.2;
nlobj.MV.ScaleFactor = 1000;   % update to match new Max

nlobj.Weights.OutputVariables = 1;
nlobj.Weights.ManipulatedVariablesRate = 0.1;

x0 = [0; 0];
u0 = 0;
md0 = [10 1.9 1 0.97];
validateFcns(nlobj, x0, u0, md0);