# JARVIS pelo WhatsApp — preparação da integração

## Estado atual

O JARVIS ainda não recebe mensagens do WhatsApp. A primeira etapa depende de criar uma conta Meta Business e habilitar a WhatsApp Business Platform (Cloud API). O app atual guarda os dados financeiros por usuário no Supabase; o webhook precisa vincular cada número de WhatsApp a uma conta JARVIS antes de registrar qualquer lançamento.

## Fluxo proposto

1. A pessoa entra no JARVIS, escolhe **Conectar WhatsApp** e confirma um código de uso único enviado pelo próprio app.
2. Ela envia uma mensagem, foto de recibo ou áudio para o número oficial do JARVIS.
3. Um webhook HTTPS recebe o evento da Meta, valida a assinatura e deduplica o ID da mensagem.
4. O backend identifica a conta vinculada ao número, baixa a mídia usando credenciais guardadas no servidor e extrai descrição, valor, data e categoria.
5. O JARVIS responde com um resumo. Quando faltar dado ou houver baixa confiança, pergunta antes de registrar.
6. A despesa aprovada é gravada no registro daquela pessoa no Supabase e aparece no resumo e relatório do mês.

## Componentes necessários

- Conta Meta Business, aplicativo Meta com WhatsApp habilitado, número comercial e acesso à Cloud API.
- Endpoint público HTTPS para os pedidos de verificação e notificações do webhook.
- Segredos de servidor para o token de verificação, token de acesso da Meta e credencial do provedor de IA usado para transcrição e leitura de recibos. Nenhum desses segredos pode entrar no HTML, no ZIP público ou no JavaScript do navegador.
- Tabelas protegidas por RLS para vínculos de telefone e deduplicação de mensagens. A associação deve ser feita por código temporário, nunca só pelo número informado em uma mensagem.
- Rotina de remoção de arquivos de áudio/imagem após o processamento e política clara de retenção e consentimento.

## Regras para os lançamentos

- Não inferir uma despesa sem valor ou sem confirmação suficiente; perguntar o que falta.
- Responder com a prévia (por exemplo, “Despesa de R$ 5,00 em Mercado, hoje”) e aceitar corrigir ou cancelar.
- Não tratar o texto da mensagem, o OCR ou a transcrição como comandos administrativos.
- Manter IDs de mensagens processadas para que reenvios do webhook não dupliquem despesas.
- Restringir cada gravação à conta JARVIS vinculada e preservar o isolamento entre usuários.

## Sequência de implantação

1. Criar e verificar a conta Meta Business e o número que será usado pelo JARVIS.
2. Configurar a Cloud API e os webhooks de mensagens recebidas; a Meta exige um endpoint HTTPS e a configuração de verificação de webhook.
3. Definir o provedor de transcrição/OCR, seus custos e os segredos de servidor.
4. Implementar e testar o vínculo de conta, processamento idempotente, confirmação de lançamento e respostas de erro.
5. Fazer um piloto com números de teste e validar exclusão de mídia, privacidade, mensagens repetidas e tentativa de vincular o número errado.
6. Só então divulgar o contato do JARVIS aos usuários.

A documentação oficial da Meta descreve [Webhooks para contas do WhatsApp Business](https://developers.facebook.com/docs/graph-api/webhooks/getting-started/webhooks-for-whatsapp/) e a [WhatsApp Business Platform](https://developers.facebook.com/documentation/business-messaging/whatsapp/overview). O número e as credenciais ainda não existem, então este projeto não anuncia um contato que não está ativo.
