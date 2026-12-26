# Adequação da NF-e à Reforma Tributária (2027) — Guia de Continuação no Windows

Documento de registro de tudo o que já foi implementado nos fontes e do passo a passo para compilar, configurar o ACBrMonitorPLUS, importar a tabela `cClassTrib` e testar em homologação no ambiente Windows (**Delphi XE + Firebird 3.x + ACBrMonitorPLUS**).

---

## 1. Resumo do que já foi implementado

### Normativos cobertos
* **NT 2025.002-RTC:** estrutura geral IBS/CBS na NF-e modelo 55 (`CST`, `cClassTrib`, `gIBSCBS`, `gIBSUF`, `gIBSMun`, `gCBS`, `IBSCBSTot`, `vNFTot`).
* **NT 2026.005 (v1.00 / v1.01):** regras específicas do Simples Nacional (`tpRegimeIBSCBS`, `cAtivSN`, `gTribSN`, `gIBSSN`, `gCBSSN`, incluindo a regra híbrida de `CRT = 2` sem `gIBSSN` para evitar Rejeição 1104).
* **Escopo:** todos os perfis (`CRT = 1, 2, 3 e 4` + `tpRegimeIBSCBS`), operações de **venda (`finNFe = 1`)** e **devolução (`finNFe = 4`)**, e **tabela oficial completa de `cClassTrib`**.

### Arquivos criados
| Arquivo | Finalidade |
| :--- | :--- |
| `SQL/0477.SQL` | Migração Firebird: tabela `CLASSTRIB` + carga mínima inicial, novos campos em `SISCONFIG`, `PRODUTOS` e `NATUOPER`, atualização das procedures `REL_NOTAPRO`, `REL_NOTACORPO` e `REL_NOTAITENS`, e nova procedure `SITTRIBU_REFORMA` (lote). |
| `classtrib/classtrib.pas` e `.dfm` | Tela de cadastro/consulta de `cClassTrib` (herdada de `TformCadModelo`) com botão **Importar Tabela SVRS (CSV / JSON)...** para importar o arquivo oficial completo da SVRS. |
| `nfe/NFe_ReformaTrib.pas` | Motor isolado com constantes `.INI`, validações pré-envio, precedência `NATUOPER → PRODUTOS → SISCONFIG`, cálculo com arredondamento por item (`SimpleRoundTo`) e geração das seções `.INI` da Reforma para todos os CRTs. |

### Arquivos alterados
| Arquivo | Alteração |
| :--- | :--- |
| `SERVIDOR/BASE/uModulo.pas` e `.dfm` | Adicionados `qyClassTrib`/`pvClassTrib`, `qmTributarioReforma`/`pmTributarioReforma` e novos campos persistentes em `qcPerfil`, `pyPerfil`, `qyProdutos` e `qyNatuoper`. |
| `enterprise.dpr` e `enterprise.dproj` | Registradas as units `classtrib\classtrib.pas` (`formClassTrib`) e `nfe\NFe_ReformaTrib.pas`. |
| `principal/principal.pas` e `.dfm` | Adicionada ação `actClassTrib` (`dxBarButton101` — "ClassTrib (IBS/CBS)") no menu ao lado de `NCM`, compartilhando a permissão fiscal de `actNCM` (`Tag = 9924`). |
| `perfil/perfil.pas` e `.dfm` | Nova aba **Reforma Trib.** com `CRT`, `tpRegimeIBSCBS`, alíquotas SN (`pIBSSN`, `pCBSSN`) e regulares (`pIBSUF`, `pIBSMun`, `pCBS`), `cAtivSN` padrão e checkbox `Ativar Reforma Tributária (IBS/CBS) na emissão de NF-e`. |
| `produto/produtos.pas` e `.dfm` | Novos campos `CST IBS/CBS`, `cClassTrib` (com lookup clicável abrindo `formClassTrib`) e combo `Ativ. SN` (`01`, `02`, `03`, `04`, `90`), com defaults no `NewRecord`. |
| `produto/tributario.pas` e `.dfm` | Atualização em lote separada por checkboxes: **Atualizar ICMS / Sit. Tributária** e **Atualizar Reforma Tributária (IBS/CBS)** com lookup em `formClassTrib` e validação `CST` × `cClassTrib`. |
| `natureza/natuoper.pas` e `.dfm` | Campos opcionais de override (`CST_IBSCBS`, `CCLASSTRIB`, `CATIVSN`) — em branco usa o produto; preenchido sobrepõe (útil para devoluções/remessas). |
| `nfe/NFe_gerar.pas` | Validação da Reforma **antes** de consumir número de NF-e (`GetID('NOTAFISCAL')`), NCM formatado com 8 dígitos (zeros à esquerda), `indPres` ajustado, `CRT`/`tpRegimeIBSCBS`, `cAtivSN`, `[IBSCBSNNN]`, `vNFTot` e `[IBSCBSTot]`. |
| `nfe/NFe_cancelar.pas` | Corrigido caminho legado `C:\ACBrNFeMonitor\ENTNFE.TXT` / `sainfe.txt` para `C:\ACBrMonitorPLUS\ENT.TXT` / `SAI.TXT`. |

---

## 2. Passo a Passo para Continuar no Windows

### Passo 1 — Atualizar o Banco de Dados Firebird (Base de Testes)
1. Faça backup (`.fbk` ou cópia do `.fdb`) da base de testes antes de rodar o script.
2. Execute `SQL\0477.SQL` no Firebird 3.x (via IBExpert, FlameRobin ou `isql`).
3. Confira se finalizou sem erros e valide:
   ```sql
   SELECT MAX(NUMERO) FROM SCRIPTVER;          -- deve retornar 477
   SELECT COUNT(*) FROM CLASSTRIB;             -- deve retornar 6 (carga mínima inicial)
   SELECT FIRST 1 CRT, USAR_REFORMA_TRIB FROM SISCONFIG;
   SELECT FIRST 1 CST_IBSCBS, CCLASSTRIB, CATIVSN FROM PRODUTOS;
   ```
   > **Nota:** `SQL\0477.SQL` adiciona os campos em `PRODUTOS` com `DEFAULT ... NOT NULL` justamente para não disparar as triggers legadas (`VERIFICA_BARRA_UPD`, etc.) em registros antigos.

---

### Passo 2 — Compilar Servidor e Cliente no Delphi XE
1. Abra `e2.groupproj` no Delphi XE.
2. **Compile primeiro o servidor** (projeto em `SERVIDOR\`), pois `uModulo.pas`/`.dfm` recebeu os novos providers e fields.
3. **Compile o cliente** (`enterprise.dproj`).
4. Caso o Delphi XE sinalize algum ajuste menor (ex.: `uses` de skin/componente ou aviso de propriedade de DFM), corrija e salve.
5. Abra rapidamente no Form Designer apenas para conferência visual (alinhamento/largura dos labels):
   * `classtrib\classtrib.dfm`
   * `perfil\perfil.dfm` (aba **Reforma Trib.**)
   * `produto\produtos.dfm` (linha inferior da aba principal, ao lado de `Tributos (%)`)
   * `produto\tributario.dfm`
   * `natureza\natuoper.dfm`

---

### Passo 3 — Importar a Tabela Oficial Completa de `cClassTrib` (SVRS)
1. Acesse o Portal da Conformidade Fácil (SVRS):
   * `https://dfe-portal.svrs.rs.gov.br/CFF/ClassificacaoTributaria`
2. Baixe a tabela oficial completa em **CSV** ou **JSON** (caso baixe em `.xlsx`, abra no Excel/LibreOffice e salve como **CSV UTF-8**).
3. Abra o Enterprise compilado, acesse o menu **ClassTrib (IBS/CBS)** (ao lado de **NCM**) e clique em **Importar Tabela SVRS (CSV / JSON)...**.
4. Selecione o arquivo baixado e confirme a mensagem com o total de registros inseridos/atualizados.
5. Verifique na grade alguns códigos conhecidos (`000001`, códigos `200xxx` com redução de alíquota, `400xxx`, `410001`, `410002`, `410999`).

---

### Passo 4 — Atualizar e Configurar o ACBrMonitorPLUS
1. Baixe e instale a versão mais recente do **ACBrMonitorPLUS** (versão com suporte à **NT 2025.002-RTC** e **NT 2026.005 v1.01**).
2. Atualize a pasta **`Schemas\NFe`** do ACBrMonitorPLUS com os arquivos `.xsd` mais recentes da Reforma Tributária.
3. Configure o ACBrMonitorPLUS em **Ambiente de Homologação** e verifique a opção de geração de grupos da NT 2026.005 (`GerargIBSCBSEgTribSN = fggPelasRegrasNT` ou equivalente na aba DF-e / NF-e).
4. **Conferência crítica do contrato `.INI`:** abra o manual/exemplo `NFe.ini` da versão instalada do ACBrMonitorPLUS e compare com as constantes no topo de `nfe\NFe_ReformaTrib.pas`:
   ```pascal
   INI_KEY_TP_REGIME_IBSCBS = 'tpRegimeIBSCBS';
   INI_KEY_CATIV_SN         = 'cAtivSN';
   INI_KEY_VNFTOT           = 'vNFTot';

   INI_SEC_IBSCBS           = 'IBSCBS%.3d';
   INI_SEC_GIBSCBS          = 'gIBSCBS%.3d';
   INI_SEC_GIBSUF           = 'gIBSUF%.3d';
   INI_SEC_GIBSMUN          = 'gIBSMun%.3d';
   INI_SEC_GCBS             = 'gCBS%.3d';

   INI_SEC_GTRIBSN          = 'gTribSN%.3d';
   INI_SEC_GIBSSN           = 'gIBSSN%.3d';
   INI_SEC_GCBSSN           = 'gCBSSN%.3d';

   INI_SEC_IBSCBSTOT        = 'IBSCBSTot';
   INI_SEC_GIBS_TOT         = 'gIBS';
   INI_SEC_GIBSUF_TOT       = 'gIBSUFTot';
   INI_SEC_GIBSMUN_TOT      = 'gIBSMunTot';
   INI_SEC_GCBS_TOT         = 'gCBSTot';
   INI_SEC_GTRIBSN_TOT      = 'gTribSNTot';
   ```
   > Se a versão instalada do ACBrMonitorPLUS usar outro nome para alguma seção ou chave (por exemplo, `pIBSSN`/`vIBSSN` direto em `[gTribSN001]` sem subseção `[gIBSSN001]`, ou outro nome para o totalizador do Simples), basta ajustar somente em `nfe\NFe_ReformaTrib.pas`.

---

### Passo 5 — Configurar o Perfil da Empresa para Testes
No menu **Perfil**, aba **Reforma Trib.**, configure os parâmetros conforme o cenário em teste:
* `CRT`: `1` (Simples Nacional), `2` (Simples Excesso de Sublimite), `3` (Regime Normal) ou `4` (MEI).
* `Regime IBS/CBS (tpRegimeIBSCBS)`:
  * Deixe **vazio** para Simples "puro" (DAS), CRT 2 sem regime regular, CRT 3 normal ou MEI.
  * Informe **`1`** para Simples Nacional (CRT 1 ou 2) que optou pelo **Regime Regular** de IBS/CBS.
  * Informe **`2`, `3` ou `4`** apenas para CRT 3 com pedido de opção pelo Simples pendente.
* `Alíq. IBS Simples (%)` e `Alíq. CBS Simples (%)`: alíquotas efetivas informadas pela contabilidade.
* `Alíq. IBS UF (%)`, `Alíq. IBS Mun. (%)` e `Alíq. CBS Regular (%)`: usadas no Regime Regular e na parcela de IBS do CRT 2.
* `Ativ. SN Padrão`: `01` (revenda/indústria Anexo I).
* Marque **Ativar Reforma Tributária (IBS/CBS) na emissão de NF-e**.

---

### Passo 6 — Checklist de Testes em Homologação (SEFAZ)
Emita notas em homologação e inspecione tanto o `C:\ACBrMonitorPLUS\ENT.TXT` gerado quanto o XML autorizado (e o `cStat=100`):

- [ ] **1. CRT 1 (Simples puro) — Venda interna (`CST 000 / 000001`, `cAtivSN 01`):** sem `tpRegimeIBSCBS`, sem `gIBSCBS`, com `gTribSN` (`gIBSSN` + `gCBSSN`).
- [ ] **2. CRT 1 (Simples puro) — Venda interestadual p/ consumidor final:** CSOSN + DIFAL + `gTribSN` sem rejeição.
- [ ] **3. CRT 1 — Produto com ST (`CSOSN 500`):** ICMS CSOSN 500 + IBS/CBS corretos.
- [ ] **4. Venda com desconto + frete + outras despesas rateadas:** validar que `vBC` por item e `[IBSCBSTot]` + `vNFTot` batem no centavo.
- [ ] **5. CRT 1 + `tpRegimeIBSCBS = 1` (Simples Regime Regular):** com `cAtivSN`, com `gIBSCBS` completo, **sem** `gTribSN`.
- [ ] **6. CRT 2 sem regime regular (Excesso Sublimite):** com `cAtivSN`, `gIBSUF`/`gIBSMun`, `gCBS` zerado e `gTribSN` **somente com `gCBSSN`** (confirmar ausência de **Rejeição 1104**).
- [ ] **7. CRT 2 + `tpRegimeIBSCBS = 1`:** `gIBSCBS` completo, sem `gTribSN`.
- [ ] **8. CRT 3 (Regime Normal):** sem `cAtivSN`, com `gIBSCBS` completo.
- [ ] **9. CRT 4 (MEI):** sem `cAtivSN`, sem `[IBSCBSNNN]`, sem `[IBSCBSTot]`.
- [ ] **10. Item com redução (`CST 200`) e item isento/não tributado (`CST 400`/`410`):** validar `pRedAliq`/`pAliqEfet` no CST 200 e ausência de subgrupos de cálculo no CST 400/410.
- [ ] **11. Devolução (`finNFe = 4`) com chave referenciada:** validar `NFRef001`, `indPres=0`, `cAtivSN=90` (ou override da `NATUOPER`) e autorização na SEFAZ.

---

### Passo 7 — Virada para Produção (Prazos e Rollout)
* **Prazos normativos:**
  * **Regime Regular (CRT 3, CRT 2, ou CRT 1 com `tpRegimeIBSCBS = 1`):** início na virada de **janeiro/2027**.
  * **Simples Nacional "puro" (CRT 1 dentro do DAS):** obrigatoriedade a partir de **1º de março de 2027** (Ato Conjunto RFB/CGIBS nº 27/2026).
* **Ordem recomendada de implantação por cliente:**
  1. Atualizar **ACBrMonitorPLUS + Schemas** na máquina emissora.
  2. Rodar `SQL\0477.SQL` na base de produção (após backup) e atualizar executáveis do servidor e cliente.
  3. Importar a tabela completa `CLASSTRIB` da SVRS.
  4. Revisar/classificar os produtos em massa usando a tela **Tributário** (atualização em lote) junto com a contabilidade do cliente.
  5. Configurar as naturezas de devolução/remessa em **Natureza de Operação** (quando precisarem de `CST`/`cClassTrib`/`cAtivSN` específicos).
  6. Preencher as alíquotas mensais no **Perfil** e marcar **Ativar Reforma Tributária (IBS/CBS) na emissão de NF-e**.

---

## 3. Pontos de Atenção Rápida para Troubleshooting
* **Erro de schema (`Element ... unexpected`):** quase sempre pasta `Schemas\NFe` do ACBrMonitorPLUS desatualizada.
* **Rejeição família 1000/1100:** conferir o XML gerado na pasta de saída do ACBrMonitorPLUS e comparar as tags geradas com as constantes em `nfe\NFe_ReformaTrib.pas`.
* **Diferença de centavos em totais:** o cálculo já arredonda cada item para 2 casas antes de acumular; se houver divergência em `vNFTot`, revisar `ReformaCalcularVNFTot` em `nfe\NFe_ReformaTrib.pas`.
* **Produtos sem NCM ou com `CST`/`cClassTrib` inconsistente:** a validação prévia em `ValidarReformaAntesEnvio` bloqueia antes de gastar numeração de NF-e e exibe exatamente qual produto precisa ser corrigido.
