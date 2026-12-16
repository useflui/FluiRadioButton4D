object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiRadioButton4D - Demo'
  ClientHeight = 760
  ClientWidth = 1080
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 16
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 160
    Height = 72
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 192
    Top = 30
    Width = 225
    Height = 28
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 435
    Top = 0
    Width = 645
    Height = 760
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlStatus: TPanel
      Left = 0
      Top = 720
      Width = 645
      Height = 40
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object LabelStatus: TLabel
        Left = 20
        Top = 11
        Width = 420
        Height = 16
        Caption = 'Selecione qualquer op'#231#227'o ou navegue com Tab + Setas do teclado.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object ScrollBoxPreview: TScrollBox
      Left = 0
      Top = 0
      Width = 645
      Height = 720
      Align = alClient
      BorderStyle = bsNone
      Color = 16316664
      ParentColor = False
      TabOrder = 1
      object lbPreviewTitle: TLabel
        Left = 24
        Top = 18
        Width = 230
        Height = 24
        Caption = 'Pr'#233'-visualiza'#231#227'o ao vivo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -18
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pnlCardGroup: TPanel
        Left = 24
        Top = 52
        Width = 590
        Height = 286
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object lbGroupSection: TLabel
          Left = 16
          Top = 14
          Width = 290
          Height = 19
          Caption = '1. TFluiRadioGroup - Forma de Pagamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1775640
          Font.Height = -14
          Font.Name = 'Google Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object LabelGroupResult: TLabel
          Left = 340
          Top = 16
          Width = 234
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'ItemIndex: 0 | Valor: pix'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 432645
          Font.Height = -12
          Font.Name = 'Google Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object pnlCardPlans: TPanel
        Left = 24
        Top = 352
        Width = 590
        Height = 244
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 1
        object lbPlansSection: TLabel
          Left = 16
          Top = 14
          Width = 310
          Height = 19
          Caption = '2. Choice Cards (rsCard) - Planos de Assinatura'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1775640
          Font.Height = -14
          Font.Name = 'Google Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object LabelPlanResult: TLabel
          Left = 360
          Top = 16
          Width = 214
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Plano ativo: pro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 15426341
          Font.Height = -12
          Font.Name = 'Google Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object pnlCardPillsSizes: TPanel
        Left = 24
        Top = 610
        Width = 590
        Height = 224
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 2
        object lbPillsSection: TLabel
          Left = 16
          Top = 14
          Width = 340
          Height = 19
          Caption = '3. Estilo Pill (rsPill), Tamanhos e Desabilitado'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1775640
          Font.Height = -14
          Font.Name = 'Google Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbSizesCaption: TLabel
          Left = 16
          Top = 94
          Width = 270
          Height = 16
          Caption = 'Tamanhos (rzSmall, rzMedium, rzLarge):'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8024433
          Font.Height = -12
          Font.Name = 'Google Sans'
          Font.Style = []
          ParentFont = False
        end
        object lbDisabledCaption: TLabel
          Left = 16
          Top = 156
          Width = 240
          Height = 16
          Caption = 'Estado Desabilitado (Enabled = False):'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8024433
          Font.Height = -12
          Font.Name = 'Google Sans'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 435
    Height = 668
    Anchors = [akLeft, akTop, akBottom]
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbBasic: TGroupBox
      Left = 14
      Top = 6
      Width = 400
      Height = 214
      Caption = ' Estilo e Dimens'#245'es '
      TabOrder = 0
      object lbStyle: TLabel
        Left = 14
        Top = 24
        Width = 110
        Height = 16
        Caption = 'Estilo (RadioStyle):'
      end
      object lbSize: TLabel
        Left = 208
        Top = 24
        Width = 125
        Height = 16
        Caption = 'Tamanho (RadioSize):'
      end
      object lbLabelPos: TLabel
        Left = 14
        Top = 76
        Width = 145
        Height = 16
        Caption = 'Posi'#231#227'o do R'#243'tulo:'
      end
      object lbRounding: TLabel
        Left = 14
        Top = 132
        Width = 150
        Height = 16
        Caption = 'Arredondamento: 10'
      end
      object lbPadding: TLabel
        Left = 208
        Top = 132
        Width = 150
        Height = 16
        Caption = 'Padding do Card: 14'
      end
      object cbbRadioStyle: TComboBox
        Left = 14
        Top = 44
        Width = 178
        Height = 24
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 0
        Text = 'rsCard'
        OnChange = AnyPropChange
        Items.Strings = (
          'rsDefault'
          'rsCard'
          'rsPill')
      end
      object cbbRadioSize: TComboBox
        Left = 208
        Top = 44
        Width = 178
        Height = 24
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 1
        Text = 'rzMedium'
        OnChange = AnyPropChange
        Items.Strings = (
          'rzSmall'
          'rzMedium'
          'rzLarge')
      end
      object cbbLabelPos: TComboBox
        Left = 14
        Top = 96
        Width = 372
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 2
        Text = 'rlpRight (R'#243'tulo '#224' Direita)'
        OnChange = AnyPropChange
        Items.Strings = (
          'rlpRight (R'#243'tulo '#224' Direita)'
          'rlpLeft (R'#243'tulo '#224' Esquerda)')
      end
      object tbarRounding: TTrackBar
        Left = 10
        Top = 154
        Width = 184
        Height = 32
        Max = 24
        Position = 10
        TabOrder = 3
        OnChange = AnyPropChange
      end
      object tbarPadding: TTrackBar
        Left = 204
        Top = 154
        Width = 184
        Height = 32
        Max = 24
        Min = 6
        Position = 14
        TabOrder = 4
        OnChange = AnyPropChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 228
      Width = 400
      Height = 216
      Caption = ' Cores e Indicador '
      TabOrder = 1
      object lbAccent: TLabel
        Left = 14
        Top = 24
        Width = 120
        Height = 16
        Caption = 'Cor de Destaque:'
      end
      object lbBorder: TLabel
        Left = 208
        Top = 24
        Width = 120
        Height = 16
        Caption = 'Cor da Borda:'
      end
      object lbCardBg: TLabel
        Left = 14
        Top = 76
        Width = 120
        Height = 16
        Caption = 'Fundo do Card:'
      end
      object lbCardSelBg: TLabel
        Left = 208
        Top = 76
        Width = 135
        Height = 16
        Caption = 'Card Selecionado:'
      end
      object cbAccentColor: TColorBox
        Left = 14
        Top = 44
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor, cbPrettyNames]
        Selected = 15426341
        TabOrder = 0
        OnChange = AnyPropChange
      end
      object cbBorderColor: TColorBox
        Left = 208
        Top = 44
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor, cbPrettyNames]
        Selected = 14210260
        TabOrder = 1
        OnChange = AnyPropChange
      end
      object cbCardColor: TColorBox
        Left = 14
        Top = 96
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor, cbPrettyNames]
        Selected = clWhite
        TabOrder = 2
        OnChange = AnyPropChange
      end
      object cbCardSelectedColor: TColorBox
        Left = 208
        Top = 96
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor, cbPrettyNames]
        Selected = 16774895
        TabOrder = 3
        OnChange = AnyPropChange
      end
      object chkFilled: TCheckBox
        Left = 14
        Top = 132
        Width = 360
        Height = 20
        Caption = 'Preenchido ao selecionar (FilledWhenChecked)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = AnyPropChange
      end
      object chkAnimate: TCheckBox
        Left = 14
        Top = 158
        Width = 360
        Height = 20
        Caption = 'Anima'#231#227'o suave 60fps (Animate)'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = AnyPropChange
      end
      object chkCardBold: TCheckBox
        Left = 14
        Top = 184
        Width = 360
        Height = 20
        Caption = 'T'#237'tulo em negrito no Card (CardBoldCaption)'
        Checked = True
        State = cbChecked
        TabOrder = 6
        OnClick = AnyPropChange
      end
    end
    object gbGroup: TGroupBox
      Left = 14
      Top = 452
      Width = 400
      Height = 202
      Caption = ' Layout do TFluiRadioGroup '
      TabOrder = 2
      object lbOrientation: TLabel
        Left = 14
        Top = 24
        Width = 100
        Height = 16
        Caption = 'Orienta'#231#227'o:'
      end
      object lbDensity: TLabel
        Left = 208
        Top = 24
        Width = 100
        Height = 16
        Caption = 'Densidade:'
      end
      object lbColumns: TLabel
        Left = 14
        Top = 76
        Width = 100
        Height = 16
        Caption = 'Colunas:'
      end
      object cbbOrientation: TComboBox
        Left = 14
        Top = 44
        Width = 178
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Text = 'roVertical'
        OnChange = AnyPropChange
        Items.Strings = (
          'roVertical'
          'roHorizontal')
      end
      object cbbDensity: TComboBox
        Left = 208
        Top = 44
        Width = 178
        Height = 24
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 1
        Text = 'rdDefault'
        OnChange = AnyPropChange
        Items.Strings = (
          'rdCompact'
          'rdDefault'
          'rdComfortable')
      end
      object cbbColumns: TComboBox
        Left = 14
        Top = 96
        Width = 178
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 2
        Text = '1 coluna'
        OnChange = AnyPropChange
        Items.Strings = (
          '1 coluna'
          '2 colunas'
          '3 colunas')
      end
      object chkShowFrame: TCheckBox
        Left = 14
        Top = 136
        Width = 360
        Height = 20
        Caption = 'Exibir moldura no grupo (ShowFrame)'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = AnyPropChange
      end
      object chkEnabled: TCheckBox
        Left = 14
        Top = 164
        Width = 360
        Height = 20
        Caption = 'Habilitado (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = AnyPropChange
      end
    end
  end
end
