%General Mission Analysis Tool(GMAT) Script
%Created: 2025-05-06 06:59:05


%----------------------------------------
%---------- Spacecraft
%----------------------------------------

Create Spacecraft ELHAM;
ELHAM.DateFormat = UTCGregorian;
ELHAM.Epoch = '06 May 2025 11:59:28.000';
ELHAM.CoordinateSystem = EarthMJ2000Eq;
ELHAM.DisplayStateType = Keplerian;
ELHAM.SMA = 7000;
ELHAM.ECC = 0;
ELHAM.INC = 0;
ELHAM.RAAN = 0;
ELHAM.AOP = 0;
ELHAM.TA = 0;
ELHAM.DryMass = 850;
ELHAM.Cd = 2.2;
ELHAM.Cr = 1.8;
ELHAM.DragArea = 15;
ELHAM.SRPArea = 1;
ELHAM.SPADDragScaleFactor = 1;
ELHAM.SPADSRPScaleFactor = 1;
ELHAM.AtmosDensityScaleFactor = 1;
ELHAM.ExtendedMassPropertiesModel = 'None';
ELHAM.NAIFId = -10000001;
ELHAM.NAIFIdReferenceFrame = -9000001;
ELHAM.OrbitColor = Red;
ELHAM.TargetColor = Teal;
ELHAM.OrbitErrorCovariance = [ 1e+70 0 0 0 0 0 ; 0 1e+70 0 0 0 0 ; 0 0 1e+70 0 0 0 ; 0 0 0 1e+70 0 0 ; 0 0 0 0 1e+70 0 ; 0 0 0 0 0 1e+70 ];
ELHAM.CdSigma = 1e+70;
ELHAM.CrSigma = 1e+70;
ELHAM.Id = 'SatId';
ELHAM.Attitude = CoordinateSystemFixed;
ELHAM.SPADSRPInterpolationMethod = Bilinear;
ELHAM.SPADSRPScaleFactorSigma = 1e+70;
ELHAM.SPADDragInterpolationMethod = Bilinear;
ELHAM.SPADDragScaleFactorSigma = 1e+70;
ELHAM.AtmosDensityScaleFactorSigma = 1e+70;
ELHAM.ModelFile = 'aura.3ds';
ELHAM.ModelOffsetX = 0;
ELHAM.ModelOffsetY = 0;
ELHAM.ModelOffsetZ = 0;
ELHAM.ModelRotationX = 0;
ELHAM.ModelRotationY = 0;
ELHAM.ModelRotationZ = 0;
ELHAM.ModelScale = 1;
ELHAM.AttitudeDisplayStateType = 'Quaternion';
ELHAM.AttitudeRateDisplayStateType = 'AngularVelocity';
ELHAM.AttitudeCoordinateSystem = EarthMJ2000Eq;
ELHAM.EulerAngleSequence = '321';

%----------------------------------------
%---------- ForceModels
%----------------------------------------

Create ForceModel DefaultProp_ForceModel;
DefaultProp_ForceModel.CentralBody = Earth;
DefaultProp_ForceModel.PrimaryBodies = {Earth};
DefaultProp_ForceModel.Drag = None;
DefaultProp_ForceModel.SRP = Off;
DefaultProp_ForceModel.RelativisticCorrection = Off;
DefaultProp_ForceModel.ErrorControl = RSSStep;
DefaultProp_ForceModel.GravityField.Earth.Degree = 4;
DefaultProp_ForceModel.GravityField.Earth.Order = 4;
DefaultProp_ForceModel.GravityField.Earth.StmLimit = 100;
DefaultProp_ForceModel.GravityField.Earth.PotentialFile = 'JGM2.cof';
DefaultProp_ForceModel.GravityField.Earth.TideModel = 'None';

%----------------------------------------
%---------- Propagators
%----------------------------------------

Create Propagator DefaultProp;
DefaultProp.FM = DefaultProp_ForceModel;
DefaultProp.Type = RungeKutta89;
DefaultProp.InitialStepSize = 60;
DefaultProp.Accuracy = 9.999999999999999e-12;
DefaultProp.MinStep = 0.001;
DefaultProp.MaxStep = 2700;
DefaultProp.MaxStepAttempts = 50;
DefaultProp.StopIfAccuracyIsViolated = true;

%----------------------------------------
%---------- Burns
%----------------------------------------

Create ImpulsiveBurn Dva;
Dva.CoordinateSystem = Local;
Dva.Origin = Earth;
Dva.Axes = VNB;
Dva.Element1 = 3;
Dva.Element2 = 0;
Dva.Element3 = 0;
Dva.DecrementMass = false;
Dva.Isp = 300;
Dva.GravitationalAccel = 9.81;

Create ImpulsiveBurn Dvb;
Dvb.CoordinateSystem = Local;
Dvb.Origin = Earth;
Dvb.Axes = VNB;
Dvb.Element1 = 0.7701;
Dvb.Element2 = 0;
Dvb.Element3 = 0;
Dvb.DecrementMass = false;
Dvb.Isp = 300;
Dvb.GravitationalAccel = 9.81;

Create ImpulsiveBurn Dvc;
Dvc.CoordinateSystem = Local;
Dvc.Origin = Earth;
Dvc.Axes = VNB;
Dvc.Element1 = -0.3;
Dvc.Element2 = 0;
Dvc.Element3 = 0;
Dvc.DecrementMass = false;
Dvc.Isp = 300;
Dvc.GravitationalAccel = 9.81;

%----------------------------------------
%---------- Subscribers
%----------------------------------------

Create OrbitView DefaultOrbitView;
DefaultOrbitView.SolverIterations = Current;
DefaultOrbitView.UpperLeft = [ 0.002941176470588235 0 ];
DefaultOrbitView.Size = [ 0.5 0.4498714652956298 ];
DefaultOrbitView.RelativeZOrder = 229;
DefaultOrbitView.Maximized = true;
DefaultOrbitView.Add = {ELHAM, Earth};
DefaultOrbitView.CoordinateSystem = EarthMJ2000Eq;
DefaultOrbitView.DrawObject = [ true true ];
DefaultOrbitView.DataCollectFrequency = 1;
DefaultOrbitView.UpdatePlotFrequency = 50;
DefaultOrbitView.NumPointsToRedraw = 0;
DefaultOrbitView.ShowPlot = true;
DefaultOrbitView.MaxPlotPoints = 20000;
DefaultOrbitView.ShowLabels = true;
DefaultOrbitView.ViewPointReference = Earth;
DefaultOrbitView.ViewPointVector = [ 30000 0 0 ];
DefaultOrbitView.ViewDirection = Earth;
DefaultOrbitView.ViewScaleFactor = 1;
DefaultOrbitView.ViewUpCoordinateSystem = EarthMJ2000Eq;
DefaultOrbitView.ViewUpAxis = Z;
DefaultOrbitView.EclipticPlane = Off;
DefaultOrbitView.XYPlane = On;
DefaultOrbitView.WireFrame = Off;
DefaultOrbitView.Axes = On;
DefaultOrbitView.Grid = Off;
DefaultOrbitView.SunLine = Off;
DefaultOrbitView.UseInitialView = On;
DefaultOrbitView.StarCount = 7000;
DefaultOrbitView.EnableStars = On;
DefaultOrbitView.EnableConstellations = On;

Create GroundTrackPlot DefaultGroundTrackPlot;
DefaultGroundTrackPlot.SolverIterations = Current;
DefaultGroundTrackPlot.UpperLeft = [ 0.002941176470588235 0.455012853470437 ];
DefaultGroundTrackPlot.Size = [ 0.5 0.4498714652956298 ];
DefaultGroundTrackPlot.RelativeZOrder = 233;
DefaultGroundTrackPlot.Maximized = true;
DefaultGroundTrackPlot.Add = {ELHAM};
DefaultGroundTrackPlot.DataCollectFrequency = 1;
DefaultGroundTrackPlot.UpdatePlotFrequency = 50;
DefaultGroundTrackPlot.NumPointsToRedraw = 0;
DefaultGroundTrackPlot.ShowPlot = true;
DefaultGroundTrackPlot.MaxPlotPoints = 20000;
DefaultGroundTrackPlot.CentralBody = Earth;
DefaultGroundTrackPlot.TextureMap = 'ModifiedBlueMarble.jpg';


%----------------------------------------
%---------- Mission Sequence
%----------------------------------------

BeginMissionSequence;
Propagate 'parking orbit' DefaultProp(ELHAM) {ELHAM.ElapsedSecs = 5828.5, OrbitColor = [34 137 221]};
Maneuver 'Dva' Dva(ELHAM);
Propagate 'bielliptic hohmann transfer1' DefaultProp(ELHAM) {ELHAM.Earth.Apoapsis, OrbitColor = [255 0 0]};
Maneuver 'Dvb' Dvb(ELHAM);
Propagate 'bielliptic hohmann transfer2' DefaultProp(ELHAM) {ELHAM.Earth.VelPeriapsis = 0.0, OrbitColor = [145 193 62]};
