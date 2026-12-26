unit NFe_ReformaTrib;

{
  Motor de calculo e geracao das secoes INI da Reforma Tributaria (IBS/CBS)
  para integracao com o ACBrMonitorPLUS (NF-e modelo 55 - vendas e devolucoes).

  Normativos atendidos:
  - NT 2025.002-RTC (estrutura geral IBS/CBS, CST, cClassTrib, IBSCBSTot, vNFTot)
  - NT 2026.005 v1.01 (Simples Nacional: tpRegimeIBSCBS, cAtivSN, gTribSN,
    gIBSSN, gCBSSN, regra hibrida CRT=2 sem Rejeicao 1104)

  NOTA IMPORTANTE PARA ATUALIZACAO DO ACBrMonitorPLUS:
  Os nomes das secoes e chaves INI estao centralizados nas constantes abaixo.
  Ao instalar a versao atualizada do ACBrMonitorPLUS (com NT 2026.005),
  confirme o arquivo de exemplo NFe.ini da versao instalada e, se alguma secao
  ou chave de gTribSN diferir, ajuste apenas as constantes desta unit.
}

interface

uses
  SysUtils, Classes, DB, Math, StrUtils;

const
  { Nomes de secoes e chaves INI do ACBrMonitorPLUS (NT 2025.002 + NT 2026.005) }
  INI_KEY_TP_REGIME_IBSCBS = 'tpRegimeIBSCBS';
  INI_KEY_CATIV_SN         = 'cAtivSN';
  INI_KEY_VNFTOT           = 'vNFTot';

  INI_SEC_IBSCBS           = 'IBSCBS%.3d';
  INI_SEC_GIBSCBS          = 'gIBSCBS%.3d';
  INI_SEC_GIBSUF           = 'gIBSUF%.3d';
  INI_SEC_GIBSMUN          = 'gIBSMun%.3d';
  INI_SEC_GCBS             = 'gCBS%.3d';

  { Secoes da NT 2026.005 (Simples Nacional - confirmar no NFe.ini do Monitor) }
  INI_SEC_GTRIBSN          = 'gTribSN%.3d';
  INI_SEC_GIBSSN           = 'gIBSSN%.3d';
  INI_SEC_GCBSSN           = 'gCBSSN%.3d';

  { Secoes de totais }
  INI_SEC_IBSCBSTOT        = 'IBSCBSTot';
  INI_SEC_GIBS_TOT         = 'gIBS';
  INI_SEC_GIBSUF_TOT       = 'gIBSUFTot';
  INI_SEC_GIBSMUN_TOT      = 'gIBSMunTot';
  INI_SEC_GCBS_TOT         = 'gCBSTot';
  INI_SEC_GTRIBSN_TOT      = 'gTribSNTot';

type
  TReformaEmpresa = record
    Ativa: Boolean;
    CRT: Integer;              // 1=SN, 2=SN Exc.Sublimite, 3=Normal, 4=MEI
    TpRegimeIBSCBS: Integer;   // 0=Omitir, 1=SN Regular, 2/3/4=Normal c/ opcao SN pendente
    AliqIBSSN: Double;         // pIBSSN (%)
    AliqCBSSN: Double;         // pCBSSN (%)
    AliqIBSUF: Double;         // pIBSUF (%)
    AliqIBSMun: Double;        // pIBSMun (%)
    AliqCBS: Double;           // pCBS (%)
    CAtivSNPadrao: string;     // '01', '02', '03', '04', '90'
    { Override opcional configurado na NATUOPER }
    NatCST: string;
    NatClassTrib: string;
    NatCAtivSN: string;
    NatRedIBS: Double;
    NatRedCBS: Double;
    NatIndGIBSCBS: Boolean;
    NatIndGRed: Boolean;
  end;

  TReformaItemResolvido = record
    CST: string;
    cClassTrib: string;
    cAtivSN: string;
    RedIBS: Double;
    RedCBS: Double;
    IndGIBSCBS: Boolean;
    IndGRed: Boolean;
  end;

  TReformaTotais = record
    TemItensIBSCBS: Boolean;
    TemGrupoRegular: Boolean;
    TemGrupoSN: Boolean;
    TemIBSSN: Boolean;
    TemCBSSN: Boolean;
    vBCIBSCBS: Currency;
    vIBSUF: Currency;
    vIBSMun: Currency;
    vIBS: Currency;
    vCBS: Currency;
    vIBSSN: Currency;
    vCBSSN: Currency;
  end;

function CarregarReformaEmpresa(dsNota: TDataSet): TReformaEmpresa;
procedure ZerarTotaisReforma(var Tot: TReformaTotais);

function DeveInformarReforma(const Emp: TReformaEmpresa): Boolean;
function ExigeCAtivSN(const Emp: TReformaEmpresa): Boolean;
function UsaGrupoRegular(const Emp: TReformaEmpresa): Boolean;
function UsaCBSRegularZerada(const Emp: TReformaEmpresa): Boolean;
function UsaGrupoTribSN(const Emp: TReformaEmpresa): Boolean;
function UsaIBSSN(const Emp: TReformaEmpresa): Boolean;
function UsaCBSSN(const Emp: TReformaEmpresa): Boolean;

function ResolverReformaItem(const Emp: TReformaEmpresa; dsItem: TDataSet;
  EhDevolucao: Boolean): TReformaItemResolvido;

function ValidarReformaAntesEnvio(const Emp: TReformaEmpresa;
  dsItens: TDataSet; EhDevolucao: Boolean): string;

procedure ReformaEscreverEmitenteINI(var Arq: TextFile; const Emp: TReformaEmpresa);

procedure ReformaEscreverItemINI(var Arq: TextFile; NumItem: Integer;
  const Emp: TReformaEmpresa; const Item: TReformaItemResolvido;
  ValorBase: Currency; var Tot: TReformaTotais);

function ReformaCalcularVNFTot(ValorNotaTradicional: Currency;
  const Emp: TReformaEmpresa; const Tot: TReformaTotais): Currency;

procedure ReformaEscreverTotaisINI(var Arq: TextFile;
  const Emp: TReformaEmpresa; const Tot: TReformaTotais);

implementation

uses funcoes;

function FieldStr(DS: TDataSet; const Name: string; const DefaultVal: string = ''): string;
var
  F: TField;
begin
  F := DS.FindField(Name);
  if (F <> nil) and (not F.IsNull) then
    Result := Trim(F.AsString)
  else
    Result := DefaultVal;
end;

function FieldInt(DS: TDataSet; const Name: string; DefaultVal: Integer = 0): Integer;
var
  F: TField;
begin
  F := DS.FindField(Name);
  if (F <> nil) and (not F.IsNull) then
    Result := F.AsInteger
  else
    Result := DefaultVal;
end;

function FieldFloat(DS: TDataSet; const Name: string; DefaultVal: Double = 0): Double;
var
  F: TField;
begin
  F := DS.FindField(Name);
  if (F <> nil) and (not F.IsNull) then
    Result := F.AsFloat
  else
    Result := DefaultVal;
end;

function Arred2(Valor: Double): Currency;
begin
  Result := SimpleRoundTo(Valor, -2);
end;

function Fmt2(Valor: Currency): string;
begin
  Result := FloatToStrF(Valor, ffFixed, 18, 2);
end;

function Fmt4(Valor: Double): string;
begin
  Result := FloatToStrF(Valor, ffFixed, 18, 4);
end;

function CarregarReformaEmpresa(dsNota: TDataSet): TReformaEmpresa;
var
  SimplesFlag: string;
begin
  FillChar(Result, SizeOf(Result), 0);

  SimplesFlag := FieldStr(dsNota, 'SIMPLES', 'S');
  if dsNota.FindField('CRT') <> nil then
    Result.CRT := FieldInt(dsNota, 'CRT', 1)
  else if SimplesFlag = 'S' then
    Result.CRT := 1
  else
    Result.CRT := 3;

  Result.TpRegimeIBSCBS := FieldInt(dsNota, 'TP_REGIME_IBSCBS', 0);
  Result.AliqIBSSN      := FieldFloat(dsNota, 'ALIQ_IBS_SN', 0);
  Result.AliqCBSSN      := FieldFloat(dsNota, 'ALIQ_CBS_SN', 0);
  Result.AliqIBSUF      := FieldFloat(dsNota, 'ALIQ_IBSUF', 0);
  Result.AliqIBSMun     := FieldFloat(dsNota, 'ALIQ_IBSMUN', 0);
  Result.AliqCBS        := FieldFloat(dsNota, 'ALIQ_CBS', 0);
  Result.CAtivSNPadrao  := FieldStr(dsNota, 'CATIV_SN_PADRAO', '01');
  if Result.CAtivSNPadrao = '' then
    Result.CAtivSNPadrao := '01';
  Result.Ativa          := (FieldStr(dsNota, 'USAR_REFORMA_TRIB', 'N') = 'S');

  Result.NatCST         := FieldStr(dsNota, 'NAT_CST_IBSCBS', '');
  Result.NatClassTrib   := FieldStr(dsNota, 'NAT_CCLASSTRIB', '');
  Result.NatCAtivSN     := FieldStr(dsNota, 'NAT_CATIVSN', '');
  Result.NatRedIBS      := FieldFloat(dsNota, 'NAT_RED_IBS', 0);
  Result.NatRedCBS      := FieldFloat(dsNota, 'NAT_RED_CBS', 0);
  Result.NatIndGIBSCBS  := (FieldStr(dsNota, 'NAT_IND_GIBSCBS', 'S') = 'S');
  Result.NatIndGRed     := (FieldStr(dsNota, 'NAT_IND_GRED', 'N') = 'S');
end;

procedure ZerarTotaisReforma(var Tot: TReformaTotais);
begin
  FillChar(Tot, SizeOf(Tot), 0);
end;

function DeveInformarReforma(const Emp: TReformaEmpresa): Boolean;
begin
  { CRT = 4 (MEI) e dispensado de destacar IBS e CBS pela LC 214/2025 e NT 2026.005 }
  Result := Emp.Ativa and (Emp.CRT <> 4);
end;

function ExigeCAtivSN(const Emp: TReformaEmpresa): Boolean;
begin
  Result := (Emp.CRT in [1, 2]) or
            ((Emp.CRT = 3) and (Emp.TpRegimeIBSCBS in [2, 3, 4]));
end;

function UsaGrupoRegular(const Emp: TReformaEmpresa): Boolean;
begin
  case Emp.CRT of
    1: Result := (Emp.TpRegimeIBSCBS = 1);
    2: Result := True; // sem regular usa IBS regular + CBS zerada; com regular=1 usa tudo
    3: Result := (Emp.TpRegimeIBSCBS <> 2);
  else
    Result := False;
  end;
end;

function UsaCBSRegularZerada(const Emp: TReformaEmpresa): Boolean;
begin
  { NT 2026.005: CRT=2 sem regime regular (ou CRT=3 com pendencia de excesso=3)
    informa gIBSUF e gIBSMun normalmente, mas gCBS deve ir com pCBS=0 e vCBS=0 }
  Result := ((Emp.CRT = 2) and (Emp.TpRegimeIBSCBS = 0)) or
            ((Emp.CRT = 3) and (Emp.TpRegimeIBSCBS = 3));
end;

function UsaGrupoTribSN(const Emp: TReformaEmpresa): Boolean;
begin
  case Emp.CRT of
    1: Result := (Emp.TpRegimeIBSCBS <> 1);
    2: Result := (Emp.TpRegimeIBSCBS <> 1);
    3: Result := (Emp.TpRegimeIBSCBS in [2, 3]);
  else
    Result := False;
  end;
end;

function UsaIBSSN(const Emp: TReformaEmpresa): Boolean;
begin
  { CRITICO (Rejeicao 1104): Em CRT=2 sem regime regular, gIBSSN NAO deve ser informado }
  Result := ((Emp.CRT = 1) and (Emp.TpRegimeIBSCBS <> 1)) or
            ((Emp.CRT = 3) and (Emp.TpRegimeIBSCBS = 2));
end;

function UsaCBSSN(const Emp: TReformaEmpresa): Boolean;
begin
  Result := UsaGrupoTribSN(Emp);
end;

function ResolverReformaItem(const Emp: TReformaEmpresa; dsItem: TDataSet;
  EhDevolucao: Boolean): TReformaItemResolvido;
begin
  FillChar(Result, SizeOf(Result), 0);

  { Precedencia: NATUOPER (se preenchido) -> PRODUTOS -> fallback padrao }
  if Emp.NatClassTrib <> '' then
   begin
     Result.cClassTrib := Emp.NatClassTrib;
     if Emp.NatCST <> '' then
       Result.CST := Emp.NatCST
     else
       Result.CST := Copy(Emp.NatClassTrib, 1, 3);
     Result.RedIBS     := Emp.NatRedIBS;
     Result.RedCBS     := Emp.NatRedCBS;
     Result.IndGIBSCBS := Emp.NatIndGIBSCBS;
     Result.IndGRed    := Emp.NatIndGRed or (Result.RedIBS > 0) or (Result.RedCBS > 0);
   end else
   begin
     Result.cClassTrib := FieldStr(dsItem, 'CCLASSTRIB', '000001');
     Result.CST        := FieldStr(dsItem, 'CST_IBSCBS', '');
     if Result.CST = '' then
       Result.CST := Copy(Result.cClassTrib, 1, 3);
     Result.RedIBS     := FieldFloat(dsItem, 'RED_IBS', 0);
     Result.RedCBS     := FieldFloat(dsItem, 'RED_CBS', 0);
     Result.IndGIBSCBS := (FieldStr(dsItem, 'IND_GIBSCBS', 'S') = 'S');
     Result.IndGRed    := (FieldStr(dsItem, 'IND_GRED', 'N') = 'S') or
                          (Result.RedIBS > 0) or (Result.RedCBS > 0);
   end;

  { Seguranca extra para CSTs desonerados sem grupo de calculo }
  if MatchStr(Result.CST, ['400', '410', '550']) then
    Result.IndGIBSCBS := False;

  { Resolucao de cAtivSN }
  if Emp.NatCAtivSN <> '' then
    Result.cAtivSN := Emp.NatCAtivSN
  else if EhDevolucao then
    Result.cAtivSN := '90' // devolucao nao configura receita tributavel no Simples
  else
   begin
     Result.cAtivSN := FieldStr(dsItem, 'CATIVSN', '');
     if Result.cAtivSN = '' then
       Result.cAtivSN := Emp.CAtivSNPadrao;
   end;
end;

function ValidarReformaAntesEnvio(const Emp: TReformaEmpresa;
  dsItens: TDataSet; EhDevolucao: Boolean): string;
var
  ItemRes: TReformaItemResolvido;
  CodProd, NcmVal: Integer;
  DescProd: string;
begin
  Result := '';

  if not (Emp.CRT in [1, 2, 3, 4]) then
   begin
     Result := Format('CRT invalido (%d) no Perfil da Empresa. Use 1, 2, 3 ou 4.', [Emp.CRT]);
     Exit;
   end;

  { Valida compatibilidade CRT x tpRegimeIBSCBS (NT 2026.005) }
  if (Emp.CRT in [1, 2]) and (not (Emp.TpRegimeIBSCBS in [0, 1])) then
   begin
     Result := Format('Para CRT=%d, tpRegimeIBSCBS deve ficar vazio (padrao) ou igual a 1 (Regime Regular).', [Emp.CRT]);
     Exit;
   end;
  if (Emp.CRT = 3) and (not (Emp.TpRegimeIBSCBS in [0, 2, 3, 4])) then
   begin
     Result := 'Para CRT=3, tpRegimeIBSCBS deve ficar vazio ou igual a 2, 3 ou 4.';
     Exit;
   end;
  if (Emp.CRT = 4) and (Emp.TpRegimeIBSCBS <> 0) then
   begin
     Result := 'Para CRT=4 (MEI), tpRegimeIBSCBS deve ficar em branco.';
     Exit;
   end;

  if not DeveInformarReforma(Emp) then
    Exit;

  dsItens.First;
  while not dsItens.EOF do
   begin
     if FieldStr(dsItens, 'PS', 'P') = 'P' then
      begin
        CodProd  := FieldInt(dsItens, 'CODIGO', 0);
        DescProd := FieldStr(dsItens, 'DESCRICAO1', '');
        NcmVal   := FieldInt(dsItens, 'NCM', 0);

        if NcmVal <= 0 then
         begin
           Result := Format('Produto %d (%s) sem NCM valido cadastrado.', [CodProd, DescProd]);
           Exit;
         end;

        ItemRes := ResolverReformaItem(Emp, dsItens, EhDevolucao);

        if (Length(LimpaNumStr(ItemRes.CST)) <> 3) or
           (Length(LimpaNumStr(ItemRes.cClassTrib)) <> 6) then
         begin
           Result := Format('Produto %d (%s): CST IBS/CBS ("%s") ou cClassTrib ("%s") invalido.',
             [CodProd, DescProd, ItemRes.CST, ItemRes.cClassTrib]);
           Exit;
         end;

        if Copy(ItemRes.cClassTrib, 1, 3) <> ItemRes.CST then
         begin
           Result := Format('Produto %d (%s): CST "%s" incompativel com cClassTrib "%s" (os 3 primeiros digitos devem coincidir).',
             [CodProd, DescProd, ItemRes.CST, ItemRes.cClassTrib]);
           Exit;
         end;

        if ExigeCAtivSN(Emp) and
           (not MatchStr(ItemRes.cAtivSN, ['01', '02', '03', '04', '90'])) then
         begin
           Result := Format('Produto %d (%s): cAtivSN "%s" invalido. Use 01, 02, 03, 04 ou 90.',
             [CodProd, DescProd, ItemRes.cAtivSN]);
           Exit;
         end;
      end;
     dsItens.Next;
   end;
  dsItens.First;
end;

procedure ReformaEscreverEmitenteINI(var Arq: TextFile; const Emp: TReformaEmpresa);
begin
  Writeln(Arq, 'CRT=' + IntToStr(Emp.CRT));
  if DeveInformarReforma(Emp) and (Emp.TpRegimeIBSCBS > 0) then
    Writeln(Arq, INI_KEY_TP_REGIME_IBSCBS + '=' + IntToStr(Emp.TpRegimeIBSCBS));
end;

procedure ReformaEscreverItemINI(var Arq: TextFile; NumItem: Integer;
  const Emp: TReformaEmpresa; const Item: TReformaItemResolvido;
  ValorBase: Currency; var Tot: TReformaTotais);
var
  pIBSUF, pIBSMun, pCBS: Double;
  pEfetIBSUF, pEfetIBSMun, pEfetCBS: Double;
  vIBSUF, vIBSMun, vIBS, vCBS: Currency;
  pIBSSN, pCBSSN: Double;
  vIBSSN, vCBSSN: Currency;
begin
  if not DeveInformarReforma(Emp) then
    Exit;

  if ValorBase < 0 then
    ValorBase := 0;

  Tot.TemItensIBSCBS := True;

  Writeln(Arq, Format('[' + INI_SEC_IBSCBS + ']', [NumItem]));
  Writeln(Arq, 'CST=' + Item.CST);
  Writeln(Arq, 'cClassTrib=' + Item.cClassTrib);

  { Se CST nao exige grupo de calculo (ex: 400 isencao, 410 imunidade/nao incidencia) }
  if not Item.IndGIBSCBS then
    Exit;

  Tot.vBCIBSCBS := Tot.vBCIBSCBS + ValorBase;

  { 1. Grupo regular gIBSCBS (CRT 3 normal, CRT 1/2 optante regular, ou CRT 2 sem regular p/ IBS) }
  if UsaGrupoRegular(Emp) then
   begin
     Tot.TemGrupoRegular := True;

     pIBSUF  := Emp.AliqIBSUF;
     pIBSMun := Emp.AliqIBSMun;
     if UsaCBSRegularZerada(Emp) then
       pCBS := 0
     else
       pCBS := Emp.AliqCBS;

     if Item.IndGRed and (Item.RedIBS > 0) then
      begin
        pEfetIBSUF  := SimpleRoundTo(pIBSUF  * (1 - (Item.RedIBS / 100.0)), -4);
        pEfetIBSMun := SimpleRoundTo(pIBSMun * (1 - (Item.RedIBS / 100.0)), -4);
      end else
      begin
        pEfetIBSUF  := pIBSUF;
        pEfetIBSMun := pIBSMun;
      end;

     if Item.IndGRed and (Item.RedCBS > 0) then
       pEfetCBS := SimpleRoundTo(pCBS * (1 - (Item.RedCBS / 100.0)), -4)
     else
       pEfetCBS := pCBS;

     vIBSUF  := Arred2(ValorBase * (pEfetIBSUF  / 100.0));
     vIBSMun := Arred2(ValorBase * (pEfetIBSMun / 100.0));
     vIBS    := vIBSUF + vIBSMun;
     vCBS    := Arred2(ValorBase * (pEfetCBS    / 100.0));

     Tot.vIBSUF  := Tot.vIBSUF  + vIBSUF;
     Tot.vIBSMun := Tot.vIBSMun + vIBSMun;
     Tot.vIBS    := Tot.vIBS    + vIBS;
     Tot.vCBS    := Tot.vCBS    + vCBS;

     Writeln(Arq, Format('[' + INI_SEC_GIBSCBS + ']', [NumItem]));
     Writeln(Arq, 'vBC=' + Fmt2(ValorBase));
     Writeln(Arq, 'vIBS=' + Fmt2(vIBS));

     Writeln(Arq, Format('[' + INI_SEC_GIBSUF + ']', [NumItem]));
     Writeln(Arq, 'pIBSUF=' + Fmt4(pIBSUF));
     if Item.IndGRed and (Item.RedIBS > 0) then
      begin
        Writeln(Arq, 'pRedAliq=' + Fmt4(Item.RedIBS));
        Writeln(Arq, 'pAliqEfet=' + Fmt4(pEfetIBSUF));
      end;
     Writeln(Arq, 'vIBSUF=' + Fmt2(vIBSUF));

     Writeln(Arq, Format('[' + INI_SEC_GIBSMUN + ']', [NumItem]));
     Writeln(Arq, 'pIBSMun=' + Fmt4(pIBSMun));
     if Item.IndGRed and (Item.RedIBS > 0) then
      begin
        Writeln(Arq, 'pRedAliq=' + Fmt4(Item.RedIBS));
        Writeln(Arq, 'pAliqEfet=' + Fmt4(pEfetIBSMun));
      end;
     Writeln(Arq, 'vIBSMun=' + Fmt2(vIBSMun));

     Writeln(Arq, Format('[' + INI_SEC_GCBS + ']', [NumItem]));
     Writeln(Arq, 'pCBS=' + Fmt4(pCBS));
     if (not UsaCBSRegularZerada(Emp)) and Item.IndGRed and (Item.RedCBS > 0) then
      begin
        Writeln(Arq, 'pRedAliq=' + Fmt4(Item.RedCBS));
        Writeln(Arq, 'pAliqEfet=' + Fmt4(pEfetCBS));
      end;
     Writeln(Arq, 'vCBS=' + Fmt2(vCBS));
   end;

  { 2. Grupo Simples Nacional gTribSN (NT 2026.005) }
  if UsaGrupoTribSN(Emp) then
   begin
     Tot.TemGrupoSN := True;

     Writeln(Arq, Format('[' + INI_SEC_GTRIBSN + ']', [NumItem]));
     Writeln(Arq, 'vBC=' + Fmt2(ValorBase));

     { gIBSSN: somente CRT=1 puro (ou CRT=3 pendencia=2). NUNCA em CRT=2! }
     if UsaIBSSN(Emp) then
      begin
        Tot.TemIBSSN := True;
        pIBSSN := Emp.AliqIBSSN;
        if Item.IndGRed and (Item.RedIBS > 0) then
          pIBSSN := SimpleRoundTo(pIBSSN * (1 - (Item.RedIBS / 100.0)), -4);
        vIBSSN := Arred2(ValorBase * (pIBSSN / 100.0));
        Tot.vIBSSN := Tot.vIBSSN + vIBSSN;

        Writeln(Arq, Format('[' + INI_SEC_GIBSSN + ']', [NumItem]));
        Writeln(Arq, 'pIBSSN=' + Fmt4(pIBSSN));
        Writeln(Arq, 'vIBSSN=' + Fmt2(vIBSSN));
      end;

     { gCBSSN: CRT=1 puro e CRT=2 sem regime regular }
     if UsaCBSSN(Emp) then
      begin
        Tot.TemCBSSN := True;
        pCBSSN := Emp.AliqCBSSN;
        if Item.IndGRed and (Item.RedCBS > 0) then
          pCBSSN := SimpleRoundTo(pCBSSN * (1 - (Item.RedCBS / 100.0)), -4);
        vCBSSN := Arred2(ValorBase * (pCBSSN / 100.0));
        Tot.vCBSSN := Tot.vCBSSN + vCBSSN;

        Writeln(Arq, Format('[' + INI_SEC_GCBSSN + ']', [NumItem]));
        Writeln(Arq, 'pCBSSN=' + Fmt4(pCBSSN));
        Writeln(Arq, 'vCBSSN=' + Fmt2(vCBSSN));
      end;
   end;
end;

function ReformaCalcularVNFTot(ValorNotaTradicional: Currency;
  const Emp: TReformaEmpresa; const Tot: TReformaTotais): Currency;
begin
  { Em 2027, tributos do Simples Nacional (gTribSN) sao por dentro do DAS e nao
    somam no total da NF; no Regime Regular, IBS e CBS por fora compoem vNFTot
    conforme regra da NT 2025.002-RTC }
  if Tot.TemGrupoRegular then
    Result := ValorNotaTradicional + Tot.vIBS + Tot.vCBS
  else
    Result := ValorNotaTradicional;
end;

procedure ReformaEscreverTotaisINI(var Arq: TextFile;
  const Emp: TReformaEmpresa; const Tot: TReformaTotais);
begin
  if (not DeveInformarReforma(Emp)) or (not Tot.TemItensIBSCBS) then
    Exit;

  Writeln(Arq, '[' + INI_SEC_IBSCBSTOT + ']');
  Writeln(Arq, 'vBCIBSCBS=' + Fmt2(Tot.vBCIBSCBS));

  if Tot.TemGrupoRegular then
   begin
     Writeln(Arq, '[' + INI_SEC_GIBS_TOT + ']');
     Writeln(Arq, 'vIBS=' + Fmt2(Tot.vIBS));
     Writeln(Arq, 'vCredPres=' + Fmt2(0));
     Writeln(Arq, 'vCredPresCondSus=' + Fmt2(0));

     Writeln(Arq, '[' + INI_SEC_GIBSUF_TOT + ']');
     Writeln(Arq, 'vDif=' + Fmt2(0));
     Writeln(Arq, 'vDevTrib=' + Fmt2(0));
     Writeln(Arq, 'vIBSUF=' + Fmt2(Tot.vIBSUF));

     Writeln(Arq, '[' + INI_SEC_GIBSMUN_TOT + ']');
     Writeln(Arq, 'vDif=' + Fmt2(0));
     Writeln(Arq, 'vDevTrib=' + Fmt2(0));
     Writeln(Arq, 'vIBSMun=' + Fmt2(Tot.vIBSMun));

     Writeln(Arq, '[' + INI_SEC_GCBS_TOT + ']');
     Writeln(Arq, 'vDif=' + Fmt2(0));
     Writeln(Arq, 'vDevTrib=' + Fmt2(0));
     Writeln(Arq, 'vCBS=' + Fmt2(Tot.vCBS));
     Writeln(Arq, 'vCredPres=' + Fmt2(0));
     Writeln(Arq, 'vCredPresCondSus=' + Fmt2(0));
   end;

  if Tot.TemGrupoSN then
   begin
     Writeln(Arq, '[' + INI_SEC_GTRIBSN_TOT + ']');
     if Tot.TemIBSSN then
       Writeln(Arq, 'vIBSSN=' + Fmt2(Tot.vIBSSN));
     if Tot.TemCBSSN then
       Writeln(Arq, 'vCBSSN=' + Fmt2(Tot.vCBSSN));
   end;
end;

end.
