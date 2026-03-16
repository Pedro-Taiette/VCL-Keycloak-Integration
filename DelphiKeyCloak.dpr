program DelphiKeyCloak;

uses
  Vcl.Forms,
  DelphiOpenIdKeyCloak in 'DelphiOpenIdKeyCloak.pas' {DelphiKeycloakMain};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDelphiKeycloakMain, DelphiKeycloakMain);
  Application.Run;
end.
