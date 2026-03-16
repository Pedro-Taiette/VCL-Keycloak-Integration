object DelphiKeycloakMain: TDelphiKeycloakMain
  Left = 0
  Top = 0
  Caption = 'Token from keycloak'
  ClientHeight = 900
  ClientWidth = 1800
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 178
    Height = 900
    Align = alLeft
    Caption = 'Keycloak Settings'
    TabOrder = 0
    ExplicitLeft = -4
    object Label1: TLabel
      Left = 16
      Top = 75
      Width = 22
      Height = 13
      Caption = 'User'
    end
    object Label2: TLabel
      Left = 16
      Top = 126
      Width = 46
      Height = 13
      Caption = 'Password'
    end
    object Label3: TLabel
      Left = 16
      Top = 29
      Width = 29
      Height = 13
      Caption = 'Realm'
    end
    object Label4: TLabel
      Left = 16
      Top = 180
      Width = 41
      Height = 13
      Caption = 'Client ID'
    end
    object Label5: TLabel
      Left = 16
      Top = 234
      Width = 61
      Height = 13
      Caption = 'Client Secret'
    end
    object Button1: TButton
      Left = 16
      Top = 295
      Width = 75
      Height = 25
      Caption = 'Get Token'
      TabOrder = 0
      OnClick = Button1Click
    end
    object edRealm: TEdit
      Left = 16
      Top = 48
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object edtClientId: TEdit
      Left = 16
      Top = 199
      Width = 121
      Height = 21
      TabOrder = 2
    end
    object edtClientSecret: TEdit
      Left = 16
      Top = 252
      Width = 121
      Height = 21
      TabOrder = 3
    end
    object edtPassword: TEdit
      Left = 16
      Top = 145
      Width = 121
      Height = 21
      PasswordChar = '*'
      TabOrder = 4
    end
    object edtUsername: TEdit
      Left = 16
      Top = 94
      Width = 121
      Height = 21
      TabOrder = 5
    end
  end
  object GroupBox2: TGroupBox
    Left = 178
    Top = 0
    Width = 479
    Height = 900
    Align = alLeft
    Caption = 'Keycloak JWT'
    TabOrder = 1
    ExplicitHeight = 905
    object edtWellKnown: TEdit
      Left = 2
      Top = 15
      Width = 475
      Height = 21
      Align = alTop
      TabOrder = 1
      Text = 
        'http://localhost:8080/realms/:REALM_NAME/protocol/openid-connect' +
        '/token'
      ExplicitLeft = 6
      ExplicitTop = 26
      ExplicitWidth = 729
    end
    object memoToken: TMemo
      Left = 2
      Top = 36
      Width = 475
      Height = 837
      Align = alClient
      TabOrder = 2
      ExplicitLeft = 48
      ExplicitTop = 133
      ExplicitWidth = 729
      ExplicitHeight = 772
    end
    object CopyToken: TButton
      Left = 2
      Top = 873
      Width = 475
      Height = 25
      Align = alBottom
      Caption = 'Copy'
      TabOrder = 0
      OnClick = CopyTokenClick
      ExplicitLeft = 200
      ExplicitTop = 878
      ExplicitWidth = 717
    end
  end
  object GroupBox3: TGroupBox
    Left = 657
    Top = 0
    Width = 1143
    Height = 900
    Align = alClient
    Caption = 'Keycloak login screen'
    TabOrder = 2
    ExplicitLeft = 952
    ExplicitTop = 344
    ExplicitWidth = 185
    ExplicitHeight = 105
    object edgeViewer: TEdgeBrowser
      Left = 2
      Top = 15
      Width = 1139
      Height = 858
      Align = alClient
      TabOrder = 1
      AllowSingleSignOnUsingOSPrimaryAccount = False
      TargetCompatibleBrowserVersion = '117.0.2045.28'
      UserDataFolder = '%LOCALAPPDATA%\bds.exe.WebView2'
      OnNavigationStarting = edgeViewerNavigationStarting
      ExplicitLeft = -15
      ExplicitTop = -111
      ExplicitWidth = 896
      ExplicitHeight = 768
    end
    object btnBrowserLogin: TButton
      Left = 2
      Top = 873
      Width = 1139
      Height = 25
      Align = alBottom
      Caption = 'Browser Login'
      TabOrder = 0
      OnClick = btnBrowserLoginClick
      ExplicitLeft = 6
      ExplicitTop = 864
      ExplicitWidth = 97
    end
  end
  object RESTClient1: TRESTClient
    BaseURL = 'http://localhost:8080'
    Params = <>
    SynchronizedEvents = False
    Left = 24
    Top = 324
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 64
    Top = 324
  end
  object RESTResponse1: TRESTResponse
    Left = 104
    Top = 324
  end
end
