# JARVIS — Projeto de finanças pessoais

Este é o projeto local do aplicativo JARVIS que estamos desenvolvendo nesta conversa.

- **Aplicativo publicado:** https://candid-semifreddo-452d9f.netlify.app/jarvis.html
- **Plataforma:** aplicativo web instalável no iPhone pela tela inicial.
- **Hospedagem:** Netlify.
- **Contas e sincronização:** Supabase Auth e tabela com políticas RLS por usuário.

## Estrutura

- `jarvis-mobile-site/` — arquivos fonte do site (HTML, configuração pública, manifesto, service worker, ícones e esquema SQL).
- `jarvis-mobile-pwa.zip` — pacote atual para publicação no Netlify.

## O que o JARVIS já faz

- Resume entradas, despesas, gastos fixos e compras no cartão.
- Mantém entradas e despesas separadas por mês.
- Registra cartões, limites e compras, que também aparecem nas despesas.
- Acompanha aplicações e calcula projeções usando a taxa informada.
- Salva os dados na conta do usuário; o JARVIS não acessa contas bancárias.
- Mantém a sessão no iPhone e solicita novo login após sete dias sem atividade.

## Aparência e navegação recentes

- O saldo do mês aparece centralizado logo abaixo do título do resumo.
- Os nomes das seções do menu foram ampliados para o iPhone.
- A marca foi ampliada, centralizada e posicionada mais abaixo para evitar a área fosca do status do iOS.

## Publicação

Edite os arquivos em `jarvis-mobile-site/` e envie as alterações para a branch `main` deste repositório. O Netlify publica automaticamente `jarvis-mobile-site/` a cada push. O GitHub Actions também reconstrói `jarvis-mobile-pwa.zip` com os arquivos do site na raiz do pacote.

Ao alterar arquivos estáticos, incremente a versão do cache em `service-worker.js` para que os iPhones instalados recebam a atualização.

`jarvis-config.js` contém a URL do projeto e a chave publicável do Supabase. Não coloque nesse arquivo nem compartilhe a chave `service_role` ou uma senha do banco.
