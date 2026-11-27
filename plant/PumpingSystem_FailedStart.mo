model PumpingSystem_FailedStart
  extends Modelica.Fluid.Examples.PumpingSystem(PumpRPMGenerator(amplitude=0));
  annotation(experiment(StartTime=0, StopTime=675, Interval=0.02));
end PumpingSystem_FailedStart;
