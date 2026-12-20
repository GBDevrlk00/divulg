# GB Achados — Envio para o grupo do WhatsApp (área privada)

Site privado com **uma única função**: montar a mensagem e abrir o WhatsApp para você enviar ao seu grupo.
Sem vitrine, sem produtos, sem categorias, sem banners, sem cadastro de clientes. Tudo em `index.html` (JS puro).

```
index.html     login + gerador de mensagem
config.js      URL e chave pública do Supabase (já preenchidos)
schema.sql     banco mínimo (só a tabela admins) — quem já tinha o banco não precisa rodar
vercel.json / netlify.toml   rotas, cabeçalhos de segurança e "não indexar"
robots.txt     bloqueia buscadores
```

## Como funciona
1. Você entra com e-mail e senha. **Só entra quem está na tabela `admins`**; qualquer outra conta é desconectada na hora. Antes do login, nada da ferramenta aparece.
2. Escolha um modo (o mesmo sistema de antes):
   - **Colar mensagem**: cole/escreva o texto do seu jeito; o sistema separa título, descrição, preço, chamada, link e foto, mantendo a sua ordem e as suas palavras.
   - **Automático**: informe nome e preço (e, se quiser, o preço anterior confirmado); a mensagem é montada a partir dos **20 modelos prontos** (`mensagens_prontas_ofertas.txt`). “Gerar outra versão” passa para o próximo modelo. Sem preço anterior confirmado, a linha “De…” é apagada, como o próprio arquivo orienta.
   - **Manual**: edite todos os campos.
3. Confira a pré-visualização (balão do WhatsApp) e use:
   - **Abrir no WhatsApp**: abre com a mensagem pronta; você escolhe o **grupo** e confirma o envio.
   - **Compartilhar com foto** (celular): envia imagem + texto pelo compartilhamento do aparelho.
   - **Copiar mensagem**.
4. **Nova mensagem** limpa tudo. Nada é salvo em banco e nada é enviado automaticamente.

## Colocar no ar
1. Supabase › Authentication › Users › *Add user* (e-mail + senha, marque *Auto Confirm*).
2. Supabase › SQL Editor: rode o `schema.sql` (se o banco for novo) e depois o `insert into public.admins …` que está no fim do arquivo, com o seu e-mail.
3. Supabase › Authentication › Providers › Email › **desligue “Allow new users to sign up”** (assim ninguém cria conta por conta própria).
4. Suba a pasta no GitHub e conecte na Vercel ou Netlify (sem comando de build, diretório `.`).
5. Supabase › Authentication › URL Configuration: coloque o endereço do site em *Site URL*.

## Privacidade
- Página marcada como `noindex` (meta, cabeçalho `X-Robots-Tag` e `robots.txt`): não aparece no Google.
- Sem links para outras páginas e sem qualquer conteúdo público.
- O código da página é estático e carrega para quem abrir o endereço (só a tela de login aparece); o que protege o uso é o login. Se quiser uma camada extra, ative a proteção por senha do próprio provedor (Vercel/Netlify) ou mantenha o endereço só para você.
- A chave `service_role` **não é usada** e nunca deve ir para o site.
- O `connect-src https:` do CSP existe só para o botão “Compartilhar com foto” conseguir baixar a imagem.
