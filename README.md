# Validação de Dados com SQL para QA 🔍

Este repositório contém um script prático de SQL focado na validação de dados, desenvolvido como parte do meu estudo contínuo em Ciência da Computação e Engenharia de Qualidade (QA).

## 🎯 Objetivo do Projeto
Demonstrar como a garantia de qualidade vai além da validação de interface (frontend). Este script serve para auditar a base de dados e garantir que as regras de negócio estão a funcionar corretamente por trás dos panos após a execução de testes automatizados (como Cypress ou Postman).

## 🛠️ Cenário de Teste (E-commerce)
O código simula a validação de um fluxo de compras de uma loja virtual, confirmando se o sistema associou corretamente os produtos ao utilizador certo.

O ciclo de testes do script aborda:
1. **Setup / Massa de Dados (INSERT):** Injeção de utilizadores e pedidos fictícios para preparar o cenário.
2. **Validação de Regras de Negócio (INNER JOIN):** Cruzamento de tabelas para comprovar a integridade dos dados e o sucesso da operação.
3. **Teardown (DELETE):** Limpeza total dos dados gerados para não poluir o ambiente de testes da empresa.

## 🚀 Conceitos Aplicados
* Linguagem SQL (Operações CRUD)
* Relacionamento de Tabelas (INNER JOIN)
* Boas práticas de arquitetura de testes (Setup e Teardown)
