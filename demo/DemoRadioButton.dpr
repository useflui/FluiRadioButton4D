program DemoRadioButton;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

{$R 'DemoRadioButton.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiRadioButton4D - Demo Interativa';
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
