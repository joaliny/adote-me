# 🐾 Adote-Aqui - Site para Adoção de Pets
Sistema web completo para conectar animais que precisam de um lar com pessoas dispostas a adotar com responsabilidade.

# 🎯 O Que é o Adote-Aqui? 
O Adote-Aqui é uma plataforma web que facilita o processo de adoção de animais, conectando:

* 🏠 Pessoas interessadas em adotar um pet
* 🏢 Protetores e ONGs que resgatam animais
* 🐕 Animais que precisam de um lar amoroso


# 🚀 Pré-requisitos Básicos

✅ Python 3.11+
✅ Servidor MySQL (via XAMPP, WAMP ou Laragon)
✅ Git 

# 📥 Instalação Rápida (Passo a Passo)

1. 📋 Clone o Projeto
```bash
git clone https://github.com/joaliny/adote-me.git
cd adote-me
```
3. 🏠 Crie um Ambiente Virtual (Protege seu Sistema)

```bash
python -m venv venv
venv\Scripts\activate
```

# 3. 📦 Instale as Dependências
```bash
pip install -r requirements.txt
```

# 4. ⚙️ Configura o Arquivo .env
Crie um arquivo `.env` na raiz do projeto e configure suas credenciais (com suas configurações):
```env
    # Configurações do Banco de Dados
    MYSQL_HOST=127.0.0.1
    MYSQL_PORT=3306
    MYSQL_USER=root
    MYSQL_PASSWORD=
    MYSQL_DB=adote_aqui

    # Chave Secreta do Flask
    FLASK_SECRET_KEY=sua-chave-secreta-aqui

    # Configurações do E-mail (Gmail)
    EMAIL_SISTEMA=seuemail@gmail.com
    SENHA_EMAIL=sua-senha-de-app-aqui

    # IMPORTANTE: Use uma Senha de App do Google, não a senha da conta.
```
    

# 4. ⚙️ Configure o Banco de Dados
Este comando cria o banco de dados, tabelas e usuários:

```bash
python init_db.py
```

# 5. ⚙️ Arquivo BD-dados ficiticios 
Este cria dados de usuários e pets para fins de demonstração do site.

```bash
python init_db.py
```

# 6. 🎉 Execute o Sistema!
```bash
python app.py
```

# 7. 🌐 Acesse no Navegador
```
http://localhost:5000
```

# 📝 Link para cadastrar usuário Administrador
```
http://localhost:5000/primeiro-admin
```

# 🔧 Funcionalidades Principais

* ✅ Busca inteligente - Filtre por espécie, idade, localização
* ✅ Sistema seguro - Senhas criptografadas
* ✅ Interface responsiva - Funciona no celular e computador
* ✅ Processo de adoção - Do cadastro até o contato


# 📁 Estrutura do Projeto

```text
adote-me/
├── venv/                       # Ambiente virtual Python (Dependências do projeto)
├── .env                        # Configurações de Banco de Dados, E-mail e APIs (NÃO COMPARTILHE!)
├── .gitignore                  # Arquivos e pastas a serem ignorados (venv, logs, cache)
├── app.py                      # Aplicação principal (rotas, lógica, autenticação)
├── init_db.py                  # Script para inicialização e criação do esquema do banco de dados
├── requirements.txt            # Lista de dependências Python (Flask, PyMySQL, etc.)
├── bd-dados ficticios.sql      # Script SQL para popular o banco de dados com dados de demonstração
├── templates/                  # Páginas HTML (Jinja2)
│   ├── base.html               # Layout principal (Header, Footer, Navegação)
│   ├── home.html               # Página inicial e Carrossel Hero
│   ├── login.html              # Página de Login
│   ├── cadastro_user.html      # Cadastro de usuários (Adotante/Protetor)
│   ├── minha-conta.html        # Página de edição de perfil
│   ├── admin_*.html            # Páginas do Dashboard Administrativo
│   ├── blog.html               # Listagem de posts do Blog
│   └── ... (Outras páginas)
└── static/                     # Arquivos estáticos (CSS, JS, Imagens)
    ├── css/                    # Estilos CSS (base.css, home.css, blog.css, login.css, etc.)
    ├── js/                     # Scripts Javascript
    └── imagens/                # Arquivos de imagem
        ├── fotos_perfil/       # Avatares de usuários e ONGs
        ├── pets/               # Fotos de pets disponíveis para adoção
        ├── perdidos/           # Fotos de pets perdidos divulgados
        ├── blog/               # Imagens de capa para posts do blog
        ├── logo-adote-me.png   # Logo principal
        └── pata-de-cachorro.png# Favicon

# 🛠️ Para Desenvolvedores

🔄 Comandos Úteis
```bash
# Desenvolvimento
python app.py                   # Roda o servidor
python init_db.py               # Recria o banco (cuidado!)

# Git
git status                      # Verifica mudanças
git add .                       # Prepara arquivos
git commit -m "mensagem"        # Salva mudanças
git push                        # Envia para GitHub
```

# 🌐 URLs Principais
Páginas	URL e	Descrição

| Ícone | Rota | Descrição | Permissão |
| :---: | :--- | :--- | :---: |
| 🏠 | `/` e `/home` | Página principal do site. | Público |
| 🐕 | `/adotar` | Lista de pets disponíveis para adoção (com filtros). | Público |
| 🔎 | `/pets-perdidos` | Visualização de todos os pets perdidos na comunidade. | Público |
| 📝 | `/blog` | Artigos e dicas sobre pets e adoção. | Público |
| ℹ️ | `/sobre` | Informações sobre o projeto e a equipe (TCC). | Público |
| --- | --- | --- | --- |
| 👤 | `/minha-conta` | Visualizar e editar perfil e foto. | Logado |
| ❤️ | `/meus-favoritos` | Lista de pets favoritados. | Logado |
| 📢 | `/divulgar-perdido` | Formulário para postar um pet perdido. | Logado |
| ➕ | `/blog/novo` | Criação de novos posts no blog. | Protetor/Admin |
| 🛠️ | `/admin` | Painel de administração (Dashboard e Gerenciamento). | Admin |

* Erro: "Can't connect to MySQL"
```bash
Verifique se o MySQL está rodando
Confirme usuário/senha no .env
```

* Erro: "Port already in use"

```bash
# Use outra porta
python app.py --port 5001
```

# 🤝 Como Contribuir: Quer ajudar a melhorar o Adote-me? Siga estes passos:

🐙 Faça um Fork do projeto

🌿 Crie uma Branch: git checkout -b minha-melhoria

💾 Salve as Mudanças: git commit -m 'Adicionei nova funcionalidade'

📤 Envie: git push origin minha-melhoria

🔃 Abra um Pull Request

# 📞 Suporte e Dúvidas
Encontrou algum problema?

📚 Verifique esta documentação

🐛 Procure em Issues

❓ Crie uma Nova Issue

📄 Licença
Este projeto está sob a licença MIT. Veja o arquivo LICENSE para detalhes.

# 🎉 Próximos Passos
Agora que seu sistema está rodando:

🧪 Teste todas as funcionalidades

👥 Cadastre alguns usuários de exemplo

🐕 Adicione alguns pets

📱 Teste em diferentes dispositivos

Divirta-se ajudando animais a encontrarem um lar! 🐾💕
