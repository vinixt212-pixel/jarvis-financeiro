# JARVIS no iPhone

**Link público do JARVIS:** https://candid-semifreddo-452d9f.netlify.app/

O app está publicado e configurado para iPhone. Cada pessoa pode abrir o link, criar sua própria conta com e-mail e senha e guardar seus dados separados. A sessão permanece neste iPhone e pede login novamente depois de 7 dias sem atividade.

## Instalar no iPhone

1. Abra o link acima no Safari do iPhone.
2. Toque em **Compartilhar → Adicionar à Tela de Início**.
3. Abra o ícone JARVIS na tela inicial.
4. Escolha **Criar conta com e-mail**, informe seu e-mail e senha e toque em **Criar minha conta**.

## Configuração concluída

- Projeto Supabase gratuito `JARVIS`, na região South America (São Paulo).
- Tabela e políticas de Row Level Security aplicadas. Cada conta acessa somente seus próprios dados.
- Cadastro por e-mail e senha sem confirmação por e-mail. O Supabase não verifica se a pessoa controla o endereço informado.
- Site público hospedado no endereço `netlify.app`; não é necessário comprar domínio.

## Atualizar ou republicar

Os arquivos do site estão na pasta `jarvis-mobile-site` e no ZIP `jarvis-mobile-pwa.zip`. Para publicar uma atualização, envie novamente a pasta pelo [Netlify Drop](https://app.netlify.com/drop) ou pelo painel do projeto Netlify.

**Nunca compartilhe uma chave `service_role` ou senha do banco.** O app usa apenas a chave publicável, protegida pelas políticas RLS.

## Limites

- Organizado para iPhone e Safari, não para Android.
- Não importa transações nem conecta ao Open Finance.
