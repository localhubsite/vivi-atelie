-- ══════════════════════════════════════════════════════════════════
-- VIVI ATELIE - SCRIPT DE CRIACAO DO BANCO SUPABASE
-- ══════════════════════════════════════════════════════════════════
-- Execute este script no SQL Editor do Supabase (supabase.com)
-- Menu: SQL Editor > New Query > Cole e execute
-- ══════════════════════════════════════════════════════════════════

-- 1. CATALOGO DE PRODUTOS
CREATE TABLE IF NOT EXISTS vivi_catalogo (
  id SERIAL PRIMARY KEY,
  nome TEXT NOT NULL,
  categoria TEXT NOT NULL,
  categoria_label TEXT,
  preco DECIMAL(10,2),
  preco_texto TEXT,
  descricao TEXT,
  emoji TEXT DEFAULT '🎀',
  foto_url TEXT,
  visivel_site BOOLEAN DEFAULT true,
  status TEXT DEFAULT 'ativo',
  ordem INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. ENCOMENDAS (manuais do hub)
CREATE TABLE IF NOT EXISTS vivi_encomendas (
  id SERIAL PRIMARY KEY,
  cliente TEXT NOT NULL,
  telefone TEXT,
  produto TEXT NOT NULL,
  valor DECIMAL(10,2) DEFAULT 0,
  prazo DATE,
  status TEXT DEFAULT 'Pendente',
  obs TEXT,
  origem TEXT DEFAULT 'manual',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. PEDIDOS DO SITE
CREATE TABLE IF NOT EXISTS vivi_pedidos_site (
  id SERIAL PRIMARY KEY,
  cliente TEXT NOT NULL,
  telefone TEXT NOT NULL,
  produto_nome TEXT,
  produto_id INT REFERENCES vivi_catalogo(id),
  mensagem TEXT,
  status TEXT DEFAULT 'Novo',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. ANALYTICS
CREATE TABLE IF NOT EXISTS vivi_analytics (
  id SERIAL PRIMARY KEY,
  tipo TEXT NOT NULL,
  referencia TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ══════════════════════════════════════════════════════════════════
-- ROW LEVEL SECURITY (RLS)
-- ══════════════════════════════════════════════════════════════════
ALTER TABLE vivi_catalogo ENABLE ROW LEVEL SECURITY;
ALTER TABLE vivi_encomendas ENABLE ROW LEVEL SECURITY;
ALTER TABLE vivi_pedidos_site ENABLE ROW LEVEL SECURITY;
ALTER TABLE vivi_analytics ENABLE ROW LEVEL SECURITY;

-- Politicas: acesso publico total (anon key)
-- Catalogo
CREATE POLICY "vivi_catalogo_select" ON vivi_catalogo FOR SELECT USING (true);
CREATE POLICY "vivi_catalogo_insert" ON vivi_catalogo FOR INSERT WITH CHECK (true);
CREATE POLICY "vivi_catalogo_update" ON vivi_catalogo FOR UPDATE USING (true);
CREATE POLICY "vivi_catalogo_delete" ON vivi_catalogo FOR DELETE USING (true);

-- Encomendas
CREATE POLICY "vivi_encomendas_select" ON vivi_encomendas FOR SELECT USING (true);
CREATE POLICY "vivi_encomendas_insert" ON vivi_encomendas FOR INSERT WITH CHECK (true);
CREATE POLICY "vivi_encomendas_update" ON vivi_encomendas FOR UPDATE USING (true);
CREATE POLICY "vivi_encomendas_delete" ON vivi_encomendas FOR DELETE USING (true);

-- Pedidos do Site
CREATE POLICY "vivi_pedidos_select" ON vivi_pedidos_site FOR SELECT USING (true);
CREATE POLICY "vivi_pedidos_insert" ON vivi_pedidos_site FOR INSERT WITH CHECK (true);
CREATE POLICY "vivi_pedidos_update" ON vivi_pedidos_site FOR UPDATE USING (true);
CREATE POLICY "vivi_pedidos_delete" ON vivi_pedidos_site FOR DELETE USING (true);

-- Analytics
CREATE POLICY "vivi_analytics_select" ON vivi_analytics FOR SELECT USING (true);
CREATE POLICY "vivi_analytics_insert" ON vivi_analytics FOR INSERT WITH CHECK (true);
CREATE POLICY "vivi_analytics_update" ON vivi_analytics FOR UPDATE USING (true);
CREATE POLICY "vivi_analytics_delete" ON vivi_analytics FOR DELETE USING (true);

-- ══════════════════════════════════════════════════════════════════
-- DADOS INICIAIS - CATALOGO
-- ══════════════════════════════════════════════════════════════════
INSERT INTO vivi_catalogo (nome, categoria, categoria_label, preco, preco_texto, descricao, emoji, visivel_site, status) VALUES
('Bico de Pato com Laço', 'lacos', 'Laços & Bicos', 10.00, 'R$ 10,00', 'Artesanal, diversas cores e estampas.', '🎀', true, 'ativo'),
('Laço Triplo / Pom Pom', 'lacos', 'Laços & Bicos', 15.00, 'R$ 15,00', 'Sob encomenda, colorido e delicado.', '🌸', true, 'ativo'),
('Bico de Pato 3 Camadas', 'lacos', 'Laços & Bicos', 15.00, 'R$ 15,00', 'Sofisticado, várias cores disponíveis.', '🖤', true, 'ativo'),
('Faixinha Personalizada', 'faixas', 'Faixinhas Bebê', 45.00, 'R$ 45,00', 'Nome ou tema à escolha. 0 a 2 anos.', '👶', true, 'ativo'),
('Kit Faixinhas Delicadas', 'faixas', 'Faixinhas Bebê', 29.99, 'R$ 29,99', 'Sortidas em cores suaves.', '🌈', true, 'ativo'),
('Kit 5 Faixinhas Gorgorão', 'faixas', 'Faixinhas Bebê', 29.99, 'R$ 29,99', 'Fita gorgorão, cores variadas.', '🎁', true, 'ativo'),
('Tiara Flor Pom Pom', 'tiaras', 'Tiaras & Arcos', 18.00, 'R$ 18,00', 'Flor artesanal, para festinhas.', '🌺', true, 'ativo'),
('Tiara Pérola Furtacor', 'tiaras', 'Tiaras & Arcos', 15.00, 'R$ 15,00', 'Elegante, para adultas.', '💎', true, 'ativo'),
('Tiara Mini Laços', 'tiaras', 'Tiaras & Arcos', 18.00, 'R$ 18,00', 'Fofura para crianças e adultas.', '🌟', true, 'ativo'),
('Fantasia Temática Infantil', 'roupas', 'Roupas & Fantasias', NULL, 'Sob consulta', 'Feita sob medida para festas.', '🎭', true, 'ativo'),
('Look Mãe e Filha', 'roupas', 'Roupas & Fantasias', NULL, 'Sob consulta', 'Conjunto combinado personalizado.', '👩‍👧', true, 'ativo'),
('Conserto de Roupas', 'roupas', 'Roupas & Fantasias', NULL, 'Sob consulta', 'Ajustes e reparos. Hora marcada.', '✂️', true, 'ativo');

-- ══════════════════════════════════════════════════════════════════
-- DADOS INICIAIS - ENCOMENDAS DE EXEMPLO
-- ══════════════════════════════════════════════════════════════════
INSERT INTO vivi_encomendas (cliente, telefone, produto, valor, prazo, status, obs, origem) VALUES
('Ana Paula S.', '47991234567', 'Kit Faixinhas (5 unid.) rosa', 29.99, '2025-08-10', 'Pronto', 'Cor rosa bebê', 'manual'),
('Fernanda L.', '47998765432', 'Look Mãe e Filha – azul marinho', 0, '2025-08-15', 'Pronto', 'Medidas enviadas pelo WPP', 'manual'),
('Carla M.', '47999887766', 'Bico de Pato com Laço (x3)', 30, '2025-08-08', 'Em produção', 'Cores: vermelho, preto, branco', 'manual'),
('Juliana R.', '47992233445', 'Faixinha Personalizada – Maria', 45, '2025-08-20', 'Pendente', 'Nome bordado', 'manual'),
('Patrícia O.', '47995544332', 'Tiara Mini Laços x2', 36, '2025-07-30', 'Entregue', 'Entregue pelos Correios', 'manual');

-- ══════════════════════════════════════════════════════════════════
-- PRONTO! Agora copie a URL e ANON KEY do seu projeto:
-- Settings > API > Project URL  (ex: https://xxxxx.supabase.co)
-- Settings > API > anon public  (ex: eyJhbG...)
-- Cole nos arquivos HTML onde diz [PREENCHER_URL_SUPABASE] e [PREENCHER_ANON_KEY]
-- ══════════════════════════════════════════════════════════════════
