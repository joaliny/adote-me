USE `adote-aqui`;

-- admin@adoteaqui 123456
-- adotante@adoteaqui 123456
-- protetor@adoteaqui 123456
-- ong@adoteaqui 123456

-- Variável da Senha: '123456'
SET @SENHA_HASH = 'pbkdf2:sha256:600000$PgWEPYgCt58LcR1Q$1d45bdfa649c0b13adc1d4c2eefc384e534fd2f773af94f631d66a00705aa400';

-- Variáveis de Imagens de Perfil (usando o caminho /static/fotos_perfil/)
SET @FOTO_ADOTANTE = '/static/imagens/fotos_perfil/perfil-adotante-01.jpeg';
SET @FOTO_PROTETOR = '/static/imagens/fotos_perfil/foto-protetor-01.png';
SET @FOTO_ONG = '/static/imagens/fotos_perfil/foto-ong.jpg';

-- 1. INSERÇÃO DE USUÁRIOS (ADOTANTE, PROTETOR, ONG)

INSERT IGNORE INTO usuarios (id, nome, email, senha, tipo, telefone, cpf, nome_organizacao, cnpj, foto_perfil_url, verificado, data_cadastro, cep, cidade, estado)
VALUES 
-- Usuário ID 1 (Admin) já existe pelo init_db.py
-- Adotante (ID 2)
(2, 'Henrique Adotante', 'adotante@adoteaqui', @SENHA_HASH, 'adotante', '(92) 99111-1111', '111.111.111-11', NULL, NULL, @FOTO_ADOTANTE, 1, NOW(), '69000-000', 'Manaus', 'AM'),

-- Protetor (ID 3)
(3, 'Joaliny Protetora', 'protetor@adoteaqui', @SENHA_HASH, 'protetor', '(92) 99222-2222', '222.222.222-22', NULL, NULL, @FOTO_PROTETOR, 1, NOW(), '69000-000', 'Manaus', 'AM'),

-- ONG (ID 4)
(4, 'ONG Ação Animal', 'ong@adoteaqui', @SENHA_HASH, 'protetor', '(92) 99333-3333', NULL, 'Ação Animal', '12.345.678/0001-90', @FOTO_ONG, 1, NOW(), '69000-000', 'Manaus', 'AM');

-- 2. INSERÇÃO DE PETS PERDIDOS (5 Pets)
-- Usamos os nomes de arquivos da pasta 'static/imagens/perdidos'
-- Usuario_id 2 é o Adotante (que perdeu o pet)

INSERT INTO pets_perdidos 
(usuario_id, nome, especie, raca, cor, porte, sexo, idade, data_desaparecimento, local_desaparecimento, descricao, contato_nome, contato_telefone, foto_path, status, data_criacao)
VALUES 
(2, 'Mel', 'Cachorro', 'Beagle', 'Tricolor', 'medio', 'femea', '2 anos', NOW() - INTERVAL 5 DAY, 'Praça da Matriz', 'É muito dócil, mas está sem coleira. Responde ao chamado.', 'Aline', '(92) 99111-1111', 'pet-perdido-1.jpg', 'perdido', NOW()),
(2, 'Felix', 'Gato', 'Siamês', 'Cinza/Branco', 'pequeno', 'macho', '4 anos', NOW() - INTERVAL 3 DAY, 'Rua do Comércio, Japiim', 'Gato castrado e assustado. Tem a ponta da orelha direita cortada.', 'Henrique', '(92) 99111-1111', 'pet-perdido-2.jpg', 'perdido', NOW()),
(2, 'Tobby', 'Cachorro', 'Pinscher', 'Caramelo', 'pequeno', 'macho', '3 anos', NOW() - INTERVAL 1 DAY, 'Ponta Negra - Próximo ao calçadão', 'É muito agitado e late para estranhos. Visto pela última vez com coleira verde.', 'Joaliny', '(92) 99111-1111', 'pet-perdido-3.jpg', 'perdido', NOW()),
(2, 'York', 'Cachorro', 'Yorkshire', 'Preto e Caramelo', 'pequeno', 'macho', '1 ano', NOW() - INTERVAL 7 DAY, 'Av. Darcy Vargas', 'Está em tratamento, precisa de medicação diária. OFEREÇO RECOMPENSA.', 'Rodrigo', '(92) 99111-1111', 'pet-perdido-4.jpg', 'perdido', NOW()),
(2, 'Snow', 'Gato', 'SRD', 'Branco', 'pequeno', 'femea', '6 meses', NOW() - INTERVAL 2 DAY, 'Rua dos Inocentes, Centro', 'Gatinha filhote, muito branca, fugiu pela janela.', 'Weslanny', '(92) 99111-1111', 'pet-perdido-5.jpg', 'perdido', NOW());
-- 3. INSERÇÃO DE PETS PARA ADOÇÃO (8 Pets)
-- Usamos os nomes de arquivos da pasta 'static/imagens/pets'
-- Vinculado ao Protetor (ID 3)
INSERT INTO pets (nome, especie, idade, descricao, imagem_url, porte, sexo, localizacao, historia, informacoes_saude, usuario_id)
VALUES 
('Luna', 'Gato', 1, 'Gata meiga, adora carinho e é muito brincalhona. Ideal para apartamento.', '/static/imagens/pets/pet-01.jpeg', 'pequeno', 'femea', 'Manaus', 'Resgatada da rua, superou um resfriado e agora está 100%.', 'Vacinada e castrada.', 3),
('Buddy', 'Cachorro', 3, 'Border Collie puro, muito inteligente, precisa de espaço para correr. Ótimo cão de guarda.', '/static/imagens/pets/pet-02.jpeg', 'grande', 'macho', 'Manaus', 'O dono anterior se mudou e não pode levá-lo. Já é treinado.', 'Vacinado e saudável.', 3),
('Pipoca', 'Gato', 5, 'Gato adulto e tranquilo. Perfeito para quem busca um companheiro calmo.', '/static/imagens/pets/pet-03.jpeg', 'pequeno', 'macho', 'Manaus', 'Gato abandonado em frente ao abrigo.', 'Castrado, FIV/FELV Negativo.', 4),
('Bolt', 'Cachorro', 1, 'Filhote de Golden, pura energia. Precisa de uma família ativa e paciente.', '/static/imagens/pets/pet-04.webp', 'medio', 'macho', 'Manaus', 'Veio de uma ninhada indesejada. Está aprendendo a conviver.', '1ª dose da vacina ok.', 3),
('Miau', 'Gato', 2, 'Gata com pelagem linda e olhos marcantes. Tímida no início, mas muito fiel.', '/static/imagens/pets/pet-05.jpg', 'pequeno', 'femea', 'Manaus', 'Encontrada em uma lixeira, resgatada pelo corpo de bombeiros.', 'Vacinada.', 3),
('Rex', 'Cachorro', 4, 'Beagle dócil, adora crianças e é um ótimo companheiro. Não gosta de ficar sozinho.', '/static/imagens/pets/pet-06.jpg', 'medio', 'macho', 'Manaus', 'Cachorro de família que perdeu a casa. Buscamos um novo lar.', 'Castrado.', 4),
('Garfield', 'Gato', 3, 'Gato laranja e gordinho, super tranquilo e preguiçoso. O nome já diz tudo.', '/static/imagens/pets/pet-07.webp', 'pequeno', 'macho', 'Manaus', 'Veio de um resgate com muitos animais.', 'Vacinado e castrado.', 3),
('Noite', 'Gato', 1, 'Gato preto, super carinhoso e desconfiado. Precisa de alguém com experiência.', '/static/imagens/pets/pet-08.jpeg', 'pequeno', 'macho', 'Manaus', 'Gato preto resgatado em obra, precisa de um lar calmo.', 'FIV/FELV Negativo.', 4);


-- 4. INSERÇÃO DE BLOG POSTS (3 Posts)
-- Usamos os nomes de arquivos da pasta 'static/imagens/blog'
-- Vinculado à ONG (ID 4)
INSERT INTO blog_posts (titulo, subtitulo, descricao, imagem_principal_url, autor_id, topico_id, data_postagem)
VALUES
('A Magia da Adoção de Cães Adultos', 'Eles são a melhor escolha para quem busca calma e lealdade.', 'Adotar um cão adulto traz muitas vantagens: ele costuma ter comportamento mais estável, conhecer comandos básicos e apresentar menos necessidade de supervisão constante que um filhote. Cães adultos geralmente revelam sua personalidade, o que facilita encontrar um companheiro cujo temperamento combine com sua rotina. Antes da adoção, vale fazer uma visita ao abrigo, conversar com os cuidadores sobre histórico de saúde e comportamento, e planejar uma adaptação gradual para que o animal se sinta seguro. Com paciência, carinho e uma rotina consistente de passeios e cuidados veterinários, cães adultos retribuem com muita lealdade e afeto.', '/static/imagens/blog/blog-01.jpg', 4, 2, NOW()),
('Como Preparar a Casa para um Gatinho', 'Um checklist essencial para a chegada do novo membro da família.', 'Preparar a casa antes da chegada do gatinho ajuda a reduzir o estresse e garante segurança. Comece escondendo fios elétricos, prendendo cortinas e bloqueando pequenas aberturas por onde ele possa fugir. Separe um cantinho com cama, caixa de areia, comida e água, além de brinquedos e um arranhador para promover comportamento adequado. Evite plantas tóxicas, produtos de limpeza acessíveis e pequenos objetos que possam ser engolidos. Ao introduzir o gatinho aos demais moradores ou animais, faça apresentações graduais e supervisionadas. Por fim, agende uma consulta ao veterinário para avaliação inicial e vacinação, e mantenha paciência enquanto o novo amigo explora e se adapta ao lar.', '/static/imagens/blog/blog-02.jpg', 4, 5, NOW() - INTERVAL 1 DAY),
('5 Mitos sobre Pets Resgatados', 'Quebre o preconceito e abra o coração.', 'Muitos mitos cercam animais resgatados e impedem adoções responsáveis. Entre os mais comuns estao a ideia de que sempre vao trazer problemas de comportamento ou que sao sempre doentes; na realidade, muitos passam por triagem veterinaria e recebem tratamento antes de serem colocados para adotantes. Outro mito e que animais resgatados nao se apegam: com rotina e afeto eles criam laços fortes e duradouros. Problemas comportamentais, quando existem, podem ser trabalhados com adestramento e socializacao. Por fim, adotar é um ato de responsabilidade que salva vidas e ainda traz grande recompensa emocional para quem abre o lar.', '/static/imagens/blog/blog-03.jpeg', 4, 2, NOW() - INTERVAL 3 DAY);

-- 5. INSERÇÃO DE ADOÇÕES (Para popular o Dashboard Admin)
-- Pet 'Luna' (ID 9) solicitado pelo Adotante (ID 2)
INSERT INTO adocoes (pet_id, usuario_id, nome, email, telefone, mensagem, status, data_solicitacao)
SELECT id, 2, 'Henrique Adotante', 'adotante@adoteaqui.com', '(92) 99111-1111', 'Gostaria de agendar uma visita para conhecer a Luna. Tenho experiência com gatos!', 'pendente', NOW()
FROM pets WHERE nome = 'Luna' LIMIT 1;