unit DelphiOpenIdKeycloak;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, REST.Types, Data.Bind.Components, Data.Bind.ObjectScope, REST.Client,
  Vcl.StdCtrls,System.JSON,Vcl.Clipbrd, IPPeerClient, Winapi.WebView2, Winapi.ActiveX, Vcl.Edge, System.IOUtils;

type
  TDelphiKeycloakMain = class(TForm)
    Button1: TButton;
    edtUsername: TEdit;
    edtPassword: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtWellKnown: TEdit;
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    edtClientId: TEdit;
    Label4: TLabel;
    memoToken: TMemo;
    CopyToken: TButton;
    Label5: TLabel;
    edtClientSecret: TEdit;
    edRealm: TEdit;
    Label3: TLabel;
    btnBrowserLogin: TButton;
    edgeViewer: TEdgeBrowser;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    procedure btnBrowserLoginClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CopyTokenClick(Sender: TObject);
    procedure edgeViewerNavigationStarting(Sender: TCustomEdgeBrowser; Args: TNavigationStartingEventArgs);
    procedure FormCreate(Sender: TObject);
  private
    const
      REDIRECT_URI = 'http://localhost:9000/callback';
      AUTH_PATH    = 'protocol/openid-connect/auth';
      TOKEN_PATH   = 'protocol/openid-connect/token';

    function GetBaseURL: string;
    procedure ExtractCodeAndGetToken(const AUrl: string);
    function GetJsonValue(const psField, psJson: string): string;
  public
    { Public declarations }
  end;

var
  DelphiKeycloakMain: TDelphiKeycloakMain;

implementation

{$R *.dfm}

function TDelphiKeycloakMain.GetBaseURL: string;
begin
  Result := Format('http://localhost:8080/realms/%s/', [edRealm.Text]);
end;

procedure TDelphiKeycloakMain.FormCreate(Sender: TObject);
begin
  edgeViewer.UserDataFolder := TPath.Combine(TPath.GetPublicPath, 'KeycloakDelphiCache');
  edgeViewer.CreateWebView;
end;

procedure TDelphiKeycloakMain.btnBrowserLoginClick(Sender: TObject);
begin
  if not edgeViewer.WebViewCreated then
  begin
    ShowMessage('Waiting for WebView2 engine initialization...');
    Exit;
  end;

  var LAuthURL := Format('%s%s?client_id=%s&response_type=code&scope=openid&redirect_uri=%s',
    [GetBaseURL, AUTH_PATH, edtClientId.Text, REDIRECT_URI]);

  edgeViewer.Navigate(LAuthURL);
end;

procedure TDelphiKeycloakMain.edgeViewerNavigationStarting(Sender: TCustomEdgeBrowser; Args: TNavigationStartingEventArgs);
begin
  var PWUrl: PWideChar;
  if Assigned(Args.ArgsInterface) and Succeeded(Args.ArgsInterface.Get_uri(PWUrl)) then
  try
    var LUrl := string(PWUrl);
    if LUrl.Contains(REDIRECT_URI) and LUrl.Contains('code=') then
    begin
      Args.ArgsInterface.Set_cancel(1);
      ExtractCodeAndGetToken(LUrl);
    end;
  finally
  end;
end;

procedure TDelphiKeycloakMain.ExtractCodeAndGetToken(const AUrl: string);
begin
  var LCode := AUrl.Split(['code='])[1].Split(['&'])[0];

  RESTRequest1.Params.Clear;
  RESTClient1.BaseURL := GetBaseURL + TOKEN_PATH;
  RESTRequest1.Method := rmPOST;

  RESTRequest1.AddParameter('grant_type', 'authorization_code');
  RESTRequest1.AddParameter('client_id', edtClientId.Text);
  RESTRequest1.AddParameter('code', LCode);
  RESTRequest1.AddParameter('redirect_uri', REDIRECT_URI);

  if not Trim(edtClientSecret.Text).IsEmpty then
    RESTRequest1.AddParameter('client_secret', edtClientSecret.Text);

  try
    RESTRequest1.Execute;
    memoToken.Lines.Text := RESTResponse1.Content;
    if RESTResponse1.StatusCode = 200 then
      ShowMessage('Autenticado via Browser com sucesso!')
    else
      ShowMessage('Keycloak error: ' + RESTResponse1.StatusText);
  except
    on E: Exception do ShowMessage('Conection error: ' + E.Message);
  end;
end;

procedure TDelphiKeycloakMain.Button1Click(Sender: TObject);
begin
  // Direct Grant (User/Pass)
  RESTRequest1.Params.Clear;
  RESTClient1.BaseURL := edtWellKnown.Text;
  RESTRequest1.Method := rmPOST;

  RESTRequest1.AddParameter('client_id', edtClientId.Text);
  RESTRequest1.AddParameter('grant_type', 'password');
  RESTRequest1.AddParameter('username', edtUsername.Text);
  RESTRequest1.AddParameter('password', edtPassword.Text);

  if not Trim(edtClientSecret.Text).IsEmpty then
    RESTRequest1.AddParameter('client_secret', edtClientSecret.Text);

  RESTRequest1.Execute;
  memoToken.Lines.Text := RESTResponse1.Content;
end;

procedure TDelphiKeycloakMain.CopyTokenClick(Sender: TObject);
begin
  Clipboard.AsText := GetJsonValue('access_token', memoToken.Text);
end;

function TDelphiKeycloakMain.GetJsonValue(const psField, psJson: string): string;
begin
  Result := EmptyStr;
  var LJsonValue := TJSONObject.ParseJSONValue(psJson);
  if Assigned(LJsonValue) then
  try
    LJsonValue.TryGetValue<string>(psField, Result);
  finally
    LJsonValue.Free;
  end;
end;

end.
