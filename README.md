<center>
<h1> Matrix Digital - Verificador Potência de 2 </h1>
</center>

## Contextualização e Objetivos de Aprendizado

&nbsp;&nbsp;&nbsp;&nbsp;O projeto Matrix Digital consiste no desenvolvimento e na documentação técnica de um software nativo de baixo nível para a arquitetura de processadores x86-64, projetado especificamente para operar no ecossistema Windows. O objetivo central do trabalho é construir um algoritmo puramente estruturado em linguagem Assembly utilizando o montador NASM, capaz de interagir de forma dinâmica com o usuário através de chamadas do sistema operacional para capturar um número inteiro e validar, por meio de um loop iterativo exponencial e instruções de desvio condicional, se este valor pertence à sequência geométrica das potências de base 2.

&nbsp;&nbsp;&nbsp;&nbsp;Cabe ressaltar que este projeto foi integralmente desenvolvido com fins estritamente acadêmicos e pedagógicos. Trata-se de um trabalho focado no estudo aprofundado dos mecanismos físicos de hardware, detalhando o funcionamento dos registradores da CPU, o alinhamento estrito da pilha de execução conforme a convenção de chamadas da Microsoft, o mapeamento de segmentos protegidos de memória RAM e a criação de uma documentação científica de engenharia de software dividida em páginas, estabelecendo um contraponto prático entre o desempenho bruto do código de máquina e as camadas de abstração das linguagens modernas.

## Guia de Compilação, Linkagem e Execução no Ambiente Windows

&nbsp;&nbsp;&nbsp;&nbsp;A transformação de um código-fonte escrito em linguagem Assembly (`.asm`) para um arquivo binário executável final (`.exe`) no ecossistema Windows requer um processo de duas etapas distintas e complementares: a montagem e a linkagem. Para este projeto, o ambiente de desenvolvimento utilizado baseia-se no **MSYS2**, utilizando o subsistema **UCRT64** (Universal C Runtime), que fornece as ferramentas de baixo nível necessárias para interagir com as bibliotecas nativas do sistema operacional. O fluxo de comandos detalhado a seguir descreve como o código-fonte do *Matrix Digital* é processado, traduzido e acoplado às rotinas do núcleo do Windows.

### Processo de Montagem com o NASM

&nbsp;&nbsp;&nbsp;&nbsp;A primeira fase consiste em submeter o arquivo de texto puro contendo as mnemônicas ao **NASM (Netwide Assembler)**. O objetivo desta etapa não é gerar o programa final, mas sim traduzir a lógica estruturada em instruções binárias intermediárias conhecidas como código objeto. Para realizar este procedimento, utiliza-se o seguinte comando no terminal:

```bash
nasm -f win64 -o MatrixDigital.obj MatrixDigital.asm
```

&nbsp;&nbsp;&nbsp;&nbsp;A diretiva -f win64 instrui formalmente o montador a estruturar o arquivo de saída utilizando o formato de objeto específico para a arquitetura do Windows de 64 bits (conhecido como COFF - Common Object File Format). O parâmetro -o MatrixDigital.obj define o nome do arquivo binário intermediário resultante, enquanto MatrixDigital.asm aponta para o código-fonte original. Neste estágio, o arquivo .obj gerado já contém as instruções de máquina, porém ele ainda é incapaz de ser executado, pois as referências a funções externas como printf, scanf e ExitProcess encontram-se em um estado "aberto" (não resolvidas), aguardando o mapeamento de seus endereços de memória reais.

### Processo de Linkagem com o GNU Linker (ld)  

&nbsp;&nbsp;&nbsp;&nbsp;A segunda e crucial etapa é a linkagem, executada pelo utilitário ld (GNU Linker). O papel do linkador é inspecionar o arquivo objeto intermediário, interceptar todas as chamadas a funções externas que importamos ao longo do código e costurá-las com os binários pré-compilados do próprio sistema operacional Windows e do compilador C. O comando complexo para consolidar o executável é estruturado da seguinte forma:

```bash
ld -o MatrixDigital.exe MatrixDigital.obj "C:\msys64\ucrt64\lib\libkernel32.a" "C:\msys64\ucrt64\lib\libmsvcrt.a"
```

&nbsp;&nbsp;&nbsp;&nbsp;Neste comando, a flag -o MatrixDigital.exe define o nome do software final consolidado. Em seguida, injetamos o nosso arquivo objeto MatrixDigital.obj e passamos os caminhos absolutos de duas bibliotecas estáticas fundamentais do ecossistema Windows fornecidas pelo MSYS2:

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;**libkernel32.a:** É a biblioteca que encapsula a API principal do núcleo do Windows. É ela quem resolve a função ExitProcess, permitindo que o nosso programa devolva o controle dos registradores e encerre a execução limpando o processo da memória RAM sem gerar falhas de segmentação.

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;**libmsvcrt.a:** É a biblioteca de tempo de execução do Microsoft Visual C (Microsoft C Runtime). Ela é a responsável direta por fornecer os códigos internos e os algoritmos que fazem o printf projetar os caracteres na tela do prompt e o scanf capturar as interrupções do teclado.

### Execução do Software

&nbsp;&nbsp;&nbsp;&nbsp;Após o linkador mapear todos os endereços e consolidar as amarras do software com o sistema operacional, o arquivo MatrixDigital.exe estará pronto para execução nativa. Para rodar o programa a partir do terminal configurado, basta disparar o comando de chamada local:

```bash
MatrixDigital.exe
```

&nbsp;&nbsp;&nbsp;&nbsp;Ao ser inicializado, o Windows alocará o segmento de dados estáticos, configurará o ponteiro de pilha e disparará a execução a partir do rótulo main, exibindo o cabeçalho estilizado e iniciando a verificação matemática de potências de base 2 estudada neste projeto.

## Fundamentos Aprofundados da Linguagem Assembly e Arquitetura de Computadores

&nbsp;&nbsp;&nbsp;&nbsp;A linguagem Assembly (ou linguagem de montagem) representa a primeira camada de abstração legível por seres humanos acima do código de máquina puro, que é constituído estritamente por sequências binárias de tensões elétricas altas e baixas (0s e 1s). Ao contrário das linguagens de alto nível modernas, que priorizam a portabilidade entre plataformas e a produtividade do desenvolvedor através de ecossistemas complexos, o Assembly possui uma filosofia de simetria quase linear com a arquitetura do hardware subjacente. Isso significa que o desenvolvimento nesta linguagem não se baseia em conceitos genéricos de engenharia de software, mas sim no mapeamento explícito dos componentes físicos da Unidade Central de Processamento (CPU), exigindo do programador o conhecimento milimétrico sobre registradores, barramentos de dados, sinalizadores de estado (flags) e gerenciamento manual da memória RAM.

&nbsp;&nbsp;&nbsp;&nbsp;Para compreender o fluxo de execução do programa, é fundamental discernir a relação entre mnemônicas e códigos de operação, comumente chamados de *opcodes*. As mnemônicas são os identificadores textuais padronizados que utilizamos no código-fonte (como `MOV` para movimentação, `CMP` para comparação e `IMUL` para multiplicação). Quando o código-fonte é submetido ao processo de montagem através do NASM (Netwide Assembler), o montador não realiza otimizações sintáticas complexas ou inferências de tipo; ele simplesmente traduz cada mnemônica e seus respectivos operandos diretamente para os opcodes hexadecimais correspondentes especificados pelo fabricante do chip. Esses opcodes são os padrões numéricos exatos que ativam as trilhas de controle internas e os circuitos combinacionais da Unidade Lógica e Aritmética (ULA), resultando em uma execução de software com o menor índice de latência física e overhead computacional que a engenharia de hardware permite alcançar.

## A Arquitetura x86-64 e as Implicações da Convenção de Chamadas do Windows

&nbsp;&nbsp;&nbsp;&nbsp;Este projeto foi projetado especificamente sob o paradigma da arquitetura x86-64 (também referenciada como AMD64 ou Intel 64), uma extensão de 64 bits da clássica arquitetura x86 de barramento CISC (Complex Instruction Set Computer). A transição para os 64 bits expandiu o espaço de endereçamento virtual e introduziu registradores de uso geral substancialmente maiores (denominados com o prefixo 'R', como `RAX`, `RCX`, `RDX`), operando paralelamente com suas subdivisões legadas de 32 bits (prefixo 'E', como `EAX`). No entanto, escrever código em Assembly nativo exige submissão estrita às interfaces de aplicação binária (ABI) do sistema operacional alvo. No caso do ecossistema Microsoft Windows, o código deve respeitar rigorosamente a *Microsoft x64 Calling Convention*, um conjunto de protocolos que dita como as funções se comunicam, como os argumentos são distribuídos e como a integridade da pilha de execução deve ser preservada ao longo do ciclo de vida do processo.

&nbsp;&nbsp;&nbsp;&nbsp;Dentre as regras impostas pela convenção de chamadas da Microsoft, destaca-se a obrigatoriedade da passagem de argumentos via registradores para as primeiras quatro variáveis de uma função externa, utilizando a ordem canônica imutável: `RCX`, `RDX`, `R8` e `R9`. No código deste projeto, isso se evidencia no momento em que os ponteiros das strings de texto e das variáveis numéricas são carregados em `RCX` e `RDX` antes do disparo das instruções `CALL` direcionadas ao `printf` e `scanf`. Adicionalmente, a convenção do Windows determina a alocação compulsória do *Shadow Space* (também conhecido como *Home Space*), que consiste na reserva explícita de 32 bytes na pilha do sistema (`sub rsp, 32`) imediatamente antes da invocação de subrotinas externas. Este espaço flutuante não serve para passar parâmetros visíveis, mas sim para fornecer uma área de escape segura onde as funções compiladas do Windows podem descarregar temporariamente os registradores de argumentos caso precisem deles para computações internas, prevenindo a corrupção catastrófica de dados no fluxo principal do programa.

---

### Referências Bibliográficas

&nbsp;&nbsp;&nbsp;&nbsp;Se você deseja se aprofundar nos conceitos de arquitetura de computadores, gerenciamento de registradores, organização de pipelines e lógica de baixo nível que fundamentam o desenvolvimento deste projeto, as seguintes obras científicas são as principais referências mundiais na área:

1. **PATTERSON, David A.; HENNESSY, John L.** *Arquitetura de Computadores: Uma Abordagem Quantitativa*. 5. ed. Rio de Janeiro: Elsevier, 2014.  
   *(Obra clássica utilizada mundialmente em engenharia de computação para compreender a fundo o design de processadores modernos, barramentos de memória e a otimização quantitativa da execução de instruções pelas unidades de controle).*

2. **TANENBAUM, Andrew S.** *Organização Estruturada de Computadores*. 6. ed. São Paulo: Pearson, 2013.  
   *(Uma referência fundamental para a compreensão didática e técnica das camadas estruturais dos computadores, detalhando os níveis desde os portões lógicos digitais e microarquitetura até o nível da linguagem de montagem propriamente dita).*

3. **STALLINGS, William.** *Arquitetura e Organização de Computadores*. 10. ed. São Paulo: Pearson, 2017.  
   *(Este livro apresenta um mapeamento exaustivo sobre a organização interna da CPU, o funcionamento de conjuntos de instruções CISC/RISC, alocação de memória cache e a lógica operacional por trás dos ciclos de busca e execução do hardware).*

4. **INTEL CORPORATION.** *Intel® 64 and IA-32 Architectures Software Developer’s Manual*.  
   *(O conjunto oficial de manuais e especificações técnicas editado pela Intel. É o documento definitivo e mandatório para engenheiros de sistemas que programam diretamente em Assembly x86/x64, detalhando o comportamento físico de cada opcode, interrupção e registrador da CPU).*
