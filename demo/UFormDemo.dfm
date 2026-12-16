object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiRadioButton4D — Demo Interativa (TFluiRadioButton & TFluiRadioGroup)'
  ClientHeight = 760
  ClientWidth = 1040
  Color = 16448250
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 17
  object PanelHeader: TPanel
    Left = 0
    Top = 0
    Width = 1040
    Height = 72
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object LabelTitle: TLabel
      Left = 24
      Top = 14
      Width = 228
      Height = 28
      Caption = 'FluiRadioButton4D'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1775640
      Font.Height = -21
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelSubtitle: TLabel
      Left = 24
      Top = 44
      Width = 650
      Height = 17
      Caption = 'TFluiRadioButton & TFluiRadioGroup — Pure VCL + GDI+ inspirado no UIAble Radio (setas navegam grupos)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8024433
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object PanelStatus: TPanel
    Left = 0
    Top = 720
    Width = 1040
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object LabelStatus: TLabel
      Left = 24
      Top = 11
      Width = 340
      Height = 17
      Caption = 'Selecione qualquer opcao ou use Tab + Setas do teclado.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 15426341
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object ScrollBoxMain: TScrollBox
    Left = 0
    Top = 72
    Width = 1040
    Height = 648
    Align = alClient
    BorderStyle = bsNone
    Color = 16448250
    ParentColor = False
    TabOrder = 2
    object PanelSectionCards: TPanel
      Left = 24
      Top = 16
      Width = 984
      Height = 152
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object LabelCardsTitle: TLabel
        Left = 18
        Top = 14
        Width = 320
        Height = 20
        Caption = '1. Choice Cards (rsCard) — Planos de Assinatura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LabelPlanResult: TLabel
        Left = 720
        Top = 16
        Width = 240
        Height = 17
        Alignment = taRightJustify
        Caption = 'Plano ativo: Pro (pro)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object PanelSectionDefault: TPanel
      Left = 24
      Top = 184
      Width = 482
      Height = 224
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object LabelDefaultTitle: TLabel
        Left = 18
        Top = 14
        Width = 285
        Height = 20
        Caption = '2. Estilo Padrao (rsDefault) + Opcoes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object CheckFilled: TCheckBox
        Left = 18
        Top = 188
        Width = 155
        Height = 20
        Caption = 'FilledWhenChecked'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = CheckDefaultOptionsClick
      end
      object CheckLabelLeft: TCheckBox
        Left = 182
        Top = 188
        Width = 145
        Height = 20
        Caption = 'Label a Esquerda'
        TabOrder = 1
        OnClick = CheckDefaultOptionsClick
      end
      object CheckAnimate: TCheckBox
        Left = 340
        Top = 188
        Width = 125
        Height = 20
        Caption = 'Animacao 60fps'
        Checked = True
        State = cbChecked
        TabOrder = 2
        OnClick = CheckDefaultOptionsClick
      end
    end
    object PanelSectionPillsSizes: TPanel
      Left = 526
      Top = 184
      Width = 482
      Height = 224
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object LabelPillsTitle: TLabel
        Left = 18
        Top = 14
        Width = 280
        Height = 20
        Caption = '3. Estilo Pill (rsPill), Tamanhos e Disabled'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LabelSizesCaption: TLabel
        Left = 18
        Top = 94
        Width = 260
        Height = 17
        Caption = 'Tamanhos (rzSmall, rzMedium, rzLarge):'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object LabelDisabledCaption: TLabel
        Left = 18
        Top = 158
        Width = 220
        Height = 17
        Caption = 'Estado Desabilitado (Enabled = False):'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object PanelSectionGroup: TPanel
      Left = 24
      Top = 424
      Width = 984
      Height = 356
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 3
      object LabelGroupTitle: TLabel
        Left = 18
        Top = 14
        Width = 340
        Height = 20
        Caption = '4. TFluiRadioGroup — Playground Interativo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LabelGroupStyle: TLabel
        Left = 18
        Top = 46
        Width = 38
        Height = 17
        Caption = 'Estilo:'
      end
      object ComboGroupStyle: TComboBox
        Left = 64
        Top = 42
        Width = 115
        Height = 25
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 0
        Text = 'rsCard'
        OnChange = ComboGroupOptionsChange
        Items.Strings = (
          'rsDefault'
          'rsCard'
          'rsPill')
      end
      object LabelGroupOrientation: TLabel
        Left = 196
        Top = 46
        Width = 68
        Height = 17
        Caption = 'Orientacao:'
      end
      object ComboGroupOrientation: TComboBox
        Left = 270
        Top = 42
        Width = 120
        Height = 25
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 1
        Text = 'roHorizontal'
        OnChange = ComboGroupOptionsChange
        Items.Strings = (
          'roVertical'
          'roHorizontal')
      end
      object LabelGroupDensity: TLabel
        Left = 408
        Top = 46
        Width = 68
        Height = 17
        Caption = 'Densidade:'
      end
      object ComboGroupDensity: TComboBox
        Left = 482
        Top = 42
        Width = 130
        Height = 25
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 2
        Text = 'rdDefault'
        OnChange = ComboGroupOptionsChange
        Items.Strings = (
          'rdCompact'
          'rdDefault'
          'rdComfortable')
      end
      object LabelGroupColumns: TLabel
        Left = 630
        Top = 46
        Width = 54
        Height = 17
        Caption = 'Colunas:'
      end
      object ComboGroupColumns: TComboBox
        Left = 690
        Top = 42
        Width = 65
        Height = 25
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 3
        Text = '1'
        OnChange = ComboGroupOptionsChange
        Items.Strings = (
          '1'
          '2'
          '3')
      end
      object CheckGroupEnabled: TCheckBox
        Left = 774
        Top = 45
        Width = 85
        Height = 20
        Caption = 'Enabled'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = ComboGroupOptionsChange
      end
      object LabelGroupResult: TLabel
        Left = 774
        Top = 16
        Width = 190
        Height = 17
        Alignment = taRightJustify
        Caption = 'SelectedValue: pix'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 432645
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
end
