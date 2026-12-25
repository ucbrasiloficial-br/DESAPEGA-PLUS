# Desapega+ 1.1 — Flutter Android

Atualização visual e funcional demonstrativa do aplicativo Desapega+, mantendo Flutter e a identidade lavanda/branca.

## O que foi melhorado
- Stories demonstrativos no início, com visualizador e navegação entre perfis.
- Detalhes de produto ampliados: condição, descrição, categoria, localização, negociação, entrega e vendedor.
- Explorar com categorias em destaque, pesquisa por título/categoria/localização e ordenação por preço.
- Chat com lista de conversas e sala de mensagens demonstrativa, envio local de texto e cartão do produto relacionado.
- Perfil com edição local de nome, biografia e cidade, estatísticas, vitrine, favoritos e opções de conta.
- Refinamento de tipografia, cartões, espaçamentos, ícones, cores e componentes.
- Splash mantida em 9 segundos.

## Limites desta versão
Esta é uma versão demonstrativa local. Stories, conversas, anúncios, perfil, avaliações e números de comunidade usam dados locais/de exemplo. Mensagens não são sincronizadas entre aparelhos. Ainda não há autenticação Google real, upload de fotos, backend, pagamentos, entregas, notificações push ou moderação conectados. A área de seleção de imagens informa essa limitação em vez de fingir que o upload funciona.

## Compilar pelo GitHub Actions
1. Envie `desapega-plus-atualizado.zip` para a raiz do repositório.
2. Envie o arquivo `.github/workflows/build-apk.yml` para esse mesmo caminho no repositório (fora do ZIP, para o GitHub reconhecer o workflow).
3. Abra **Actions** e execute **Desapega+ Android APK**.
4. Ao terminar, baixe o artefato **Desapega-Plus-Android-APK**.

## Dependências
Somente Flutter SDK e bibliotecas padrão do Flutter; não é necessário adicionar pacotes externos para esta versão.
