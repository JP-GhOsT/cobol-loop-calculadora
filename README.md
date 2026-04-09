# README — cobol-calculadora

## 📌 Descrição

Programa em COBOL que funciona como uma **calculadora simples** no terminal.

O usuário informa:
1. O primeiro número
2. O tipo de operação (`+`, `-`, `*`, `/`)
3. O segundo número

O programa calcula o resultado e pergunta se o usuário deseja realizar outra conta, formando um **loop de execução**.

---

## 🧱 Conceitos de COBOL utilizados

- `WORKING-STORAGE SECTION`
- Declaração de variáveis com `PIC`
- `DISPLAY`
- `ACCEPT`
- `COMPUTE`
- Estrutura condicional `IF / ELSE`
- Desvio de fluxo com `GO TO`
- Loop de repetição

---

## 🧾 Variáveis utilizadas

| Variável  | Tipo              | Descrição                          |
|------------|-------------------|------------------------------------|
| A          | S9(9)V9(2)        | Primeiro número informado          |
| B          | S9(9)V9(2)        | Segundo número informado           |
| RESULTADO  | S9(9)V9(2)        | Resultado da operação              |
| SIMBOLO    | X(1)              | Operação escolhida pelo usuário   |
| SAIR       | X(1)              | Controle de repetição do programa |

---

## ▶️ Como funciona

1. Solicita o primeiro número
2. Solicita a operação matemática
3. Solicita o segundo número
4. Realiza o cálculo
5. Exibe o resultado
6. Pergunta se o usuário deseja continuar

---

## ▶️ Compilação (GnuCOBOL)

```bash
cobc -x cobol-calculadora.cbl
```

---

## ▶️ Execução

```bash
./cobol-calculadora
```

---

## 💬 Exemplo de execução

```bash
Insira um numero:
10
Insira + para adicao
Insira outro numero:
5
Resulta e 15
Deseja fazer outra conta?(s ou n)
```

---

## 🎯 Objetivo didático

Este programa foi desenvolvido para praticar:

- Entrada e saída de dados
- Operações matemáticas com `COMPUTE`
- Estruturas condicionais
- Organização em parágrafos
- Loop em COBOL

---

## 👤 Autor

Desenvolvido por **JP-Matsui**

---

## 📄 Licença

Este projeto é apenas para fins educacionais.

