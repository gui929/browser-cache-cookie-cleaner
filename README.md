## 🎯 Objetivo
Este utilitário foi desenvolvido com o objetivo de permitir que os próprios colaboradores realizem a limpeza de **cache** e **cookies** dos navegadores, reduzindo problemas comuns de acesso a sistemas e evitando a abertura de chamados para a equipe de TI.

---

## 🧩 Problema que o script resolve
Em algumas situações, os navegadores armazenam dados locais (cache e cookies) que podem causar:

- Lentidão em sistemas web  
- Erros de carregamento de páginas  
- Problemas de autenticação (login)  
- Informações desatualizadas  

Este script automatiza a limpeza desses dados de forma simples e rápida.

---

## ⚙️ Funcionalidades

### 🔹 1. Limpeza de Cache
Remove arquivos temporários armazenados pelos navegadores:
- Google Chrome  
- Microsoft Edge  
- Mozilla Firefox  

💡 Impacto:
- Melhora desempenho  
- Corrige falhas visuais e carregamento  

---

### 🔹 2. Limpeza de Cookies
Remove os cookies de todos os sites acessados.

⚠️ Atenção:
- O usuário será deslogado de todos os sistemas e sites  

💡 Impacto:
- Resolve problemas de login  
- Corrige sessões corrompidas  

---

## 🖥️ Interface do Usuário

```
[1] Limpar CACHE dos navegadores
[2] Limpar COOKIES (todos os sites)
[0] Sair
```

---

## 🔄 Fluxo de Execução

### 1. Inicialização
- Define título e cor do terminal  
- Configura diretório e arquivo de log  
- Cria pasta de log caso não exista  

### 2. Menu Principal
- Exibe opções  
- Captura a escolha do usuário  
- Direciona para a ação correspondente  

### 3. Fechamento de Navegadores
Encerra processos:
- chrome.exe  
- msedge.exe  
- firefox.exe  

### 4. Animação de Processamento
Simula uma barra de progresso para melhor experiência do usuário  

### 5. Registro de Log
Registra:
- Data e hora  
- Usuário  
- Nome da máquina  
- Tipo de ação  

Exemplo:
```
[25/03/2026 14:32:10] Usuario: joao.silva | PC: PC-123 | Acao: Limpeza de CACHE
```

---

## 🧹 Detalhamento Técnico

### 🔸 Cache

Chrome e Edge:
- Cache  
- Code Cache  
- GPUCache  

Firefox:
- cache2  

### 🍪 Cookies

Chrome e Edge:
- Network\Cookies  

Firefox:
- cookies.sqlite  

---

## 📝 Boas Práticas

- Utilizar cache como primeira tentativa  
- Utilizar cookies apenas quando necessário  
- Fechar sistemas antes de executar  

---

## 🔐 Permissões Necessárias

- Acesso ao %LOCALAPPDATA%  

---

## 📊 Benefícios

- Redução de chamados  
- Padronização  
- Rastreabilidade via logs  
- Autonomia do usuário  

---