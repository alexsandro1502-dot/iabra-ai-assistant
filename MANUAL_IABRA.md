# 🤖 MANUAL COMPLETO DA IABRA
## Assistente de Programação Inteligente

---

## 📋 **ÍNDICE**

1. [Sobre a IABRA](#sobre-a-iabra)
2. [Instalação e Configuração](#instalação-e-configuração)
3. [Como Usar a Interface](#como-usar-a-interface)
4. [Comandos e Funcionalidades](#comandos-e-funcionalidades)
5. [Troubleshooting](#troubleshooting)
6. [Comandos Úteis](#comandos-úteis)
7. [Dicas de Performance](#dicas-de-performance)

---

## 🎯 **SOBRE A IABRA**

### **O que é a IABRA?**
A IABRA é um assistente de programação inteligente baseado no modelo Llama 3.2, especializado em:
- ✅ Desenvolvimento de software
- ✅ Análise e correção de código
- ✅ Arquitetura de sistemas
- ✅ Debugging e otimização
- ✅ Documentação técnica
- ✅ Boas práticas de programação

### **Características Principais:**
- 🚀 **Modelo Personalizado**: Baseado no Llama 3.2 (2GB)
- 🔧 **Especialização**: Focado em programação e desenvolvimento
- 🌐 **Interface Web**: Acesso via navegador em `http://localhost:3000`
- 🐳 **Docker**: Execução em containers isolados
- 🔓 **Sem Autenticação**: Acesso direto e rápido

---

## ⚙️ **INSTALAÇÃO E CONFIGURAÇÃO**

### **Pré-requisitos:**
- Windows 10/11
- Docker Desktop instalado
- 8GB+ de RAM recomendado
- 10GB+ de espaço livre

### **Arquivos Necessários:**
```
Desktop/
├── docker-compose-final.yml    # Configuração principal
├── Modelfile                   # Definição do modelo IABRA
├── IABRA - Iniciar IA.bat     # Script de inicialização
└── MANUAL_IABRA.md            # Este manual
```

### **Instalação Rápida:**

#### **1. Iniciar Sistema:**
```bash
# Duplo clique no arquivo:
IABRA - Iniciar IA.bat
```

#### **2. Ou via Terminal:**
```bash
cd "C:\Users\USER\Desktop"
docker-compose -f docker-compose-final.yml up -d
```

#### **3. Aguardar Inicialização:**
- ⏱️ Primeira vez: ~5-10 minutos
- ⏱️ Próximas vezes: ~30 segundos

#### **4. Verificar Status:**
```bash
docker ps
```

### **Configuração Automática:**
O sistema já vem pré-configurado com:
- ✅ Autenticação desabilitada
- ✅ Modelo IABRA como padrão
- ✅ Interface otimizada
- ✅ Porta 3000 mapeada

---

## 🖥️ **COMO USAR A INTERFACE**

### **Acessar a Interface:**
1. Abra o navegador
2. Acesse: `http://localhost:3000`
3. A interface carregará automaticamente

### **Selecionando o Modelo:**
1. No dropdown superior, selecione: **`iabra:latest`**
2. O modelo IABRA será ativado
3. Pronto para uso!

### **Fazendo Perguntas:**
```
Exemplo de prompts eficazes:

✅ "Analise este código Python e sugira melhorias"
✅ "Como implementar autenticação JWT em Node.js?"
✅ "Explique o padrão MVC com exemplos práticos"
✅ "Debugue este erro de SQL"
✅ "Crie uma API REST em FastAPI"
```

### **Interface - Elementos Principais:**
- 🔄 **Dropdown Modelo**: Selecionar `iabra:latest`
- 💬 **Chat**: Área de conversação
- ⚙️ **Configurações**: Ajustes de temperatura, tokens, etc.
- 📁 **Histórico**: Conversas anteriores
- 🔄 **Regenerar**: Gerar nova resposta

---

## 🛠️ **COMANDOS E FUNCIONALIDADES**

### **Comandos Docker Essenciais:**

#### **Iniciar Sistema:**
```bash
docker-compose -f docker-compose-final.yml up -d
```

#### **Parar Sistema:**
```bash
docker-compose -f docker-compose-final.yml down
```

#### **Verificar Status:**
```bash
docker ps
docker logs iabra-custom
docker logs iabra-ollama
```

#### **Reiniciar Containers:**
```bash
docker restart iabra-custom
docker restart iabra-ollama
```

### **Comandos do Modelo:**

#### **Listar Modelos:**
```bash
docker exec iabra-ollama ollama list
```

#### **Testar Modelo via Terminal:**
```bash
docker exec iabra-ollama ollama run iabra "Sua pergunta aqui"
```

#### **Baixar Novos Modelos:**
```bash
docker exec iabra-ollama ollama pull llama3.2:1b
docker exec iabra-ollama ollama pull codellama:7b
```

### **Funcionalidades Avançadas:**

#### **Criar Modelo Personalizado:**
1. Edite o arquivo `Modelfile`
2. Execute:
```bash
docker cp Modelfile iabra-ollama:/tmp/Modelfile
docker exec iabra-ollama ollama create meu-modelo /tmp/Modelfile
```

#### **Backup de Conversas:**
```bash
docker exec iabra-custom ls /app/backend/data
```

---

## 🔧 **TROUBLESHOOTING**

### **Problemas Comuns:**

#### **❌ Interface não carrega:**
```bash
# Verificar containers
docker ps

# Reiniciar se necessário
docker restart iabra-custom

# Aguardar 30 segundos
timeout 30
```

#### **❌ Modelo não aparece:**
```bash
# Verificar modelos disponíveis
docker exec iabra-ollama ollama list

# Recriar modelo se necessário
docker cp Modelfile iabra-ollama:/tmp/Modelfile
docker exec iabra-ollama ollama create iabra /tmp/Modelfile
```

#### **❌ Respostas muito lentas:**
```bash
# Usar modelo menor (mais rápido)
docker exec iabra-ollama ollama pull llama3.2:1b

# Ou reiniciar sistema
docker-compose -f docker-compose-final.yml restart
```

#### **❌ Erro de porta ocupada:**
```bash
# Verificar o que está usando a porta 3000
netstat -ano | findstr :3000

# Parar processo se necessário
taskkill /PID [número_do_processo] /F
```

#### **❌ Container "unhealthy":**
```bash
# Verificar logs
docker logs iabra-custom --tail 50

# Reiniciar container
docker restart iabra-custom
```

### **Logs e Diagnóstico:**
```bash
# Logs detalhados
docker logs iabra-custom --tail 100
docker logs iabra-ollama --tail 100

# Status dos containers
docker stats

# Uso de recursos
docker system df
```

---

## 📚 **COMANDOS ÚTEIS**

### **Gerenciamento Rápido:**
```bash
# Status completo
docker ps && docker exec iabra-ollama ollama list

# Restart completo
docker-compose -f docker-compose-final.yml restart

# Limpeza do sistema
docker system prune -f

# Backup da configuração
copy docker-compose-final.yml docker-compose-backup.yml
```

### **Scripts de Automação:**

#### **Verificação de Saúde:**
```bash
@echo off
echo Verificando IABRA...
docker ps | findstr iabra
curl -I http://localhost:3000
echo Sistema verificado!
pause
```

#### **Restart Rápido:**
```bash
@echo off
echo Reiniciando IABRA...
docker restart iabra-custom iabra-ollama
timeout 30
echo Sistema reiniciado!
pause
```

---

## ⚡ **DICAS DE PERFORMANCE**

### **Otimização de Recursos:**
1. **Feche programas desnecessários** antes de usar
2. **Use modelos menores** para respostas mais rápidas:
   - `llama3.2:1b` - Muito rápido, boa qualidade
   - `llama3.2:3b` - Balanceado
   - `iabra:latest` - Melhor qualidade, mais lento

3. **Reinicie periodicamente** os containers:
   ```bash
   docker restart iabra-custom
   ```

### **Configurações Recomendadas:**
- **Temperature**: 0.7 (criatividade balanceada)
- **Max Tokens**: 2048 (respostas completas)
- **Top P**: 0.9 (diversidade controlada)

### **Monitoramento:**
```bash
# Uso de recursos
docker stats --no-stream

# Espaço em disco
docker system df

# Limpeza automática
docker system prune -f --volumes
```

---

## 🎯 **EXEMPLOS DE USO**

### **Análise de Código:**
```
Prompt: "Analise este código Python e sugira melhorias de performance e legibilidade"
[Cole seu código aqui]
```

### **Debugging:**
```
Prompt: "Estou recebendo este erro: [erro]. Como resolver?"
```

### **Arquitetura:**
```
Prompt: "Como estruturar uma aplicação web com React + Node.js + MongoDB?"
```

### **Code Review:**
```
Prompt: "Faça um code review deste módulo, focando em segurança e boas práticas"
```

---

## 📞 **SUPORTE**

### **Verificação Rápida:**
1. ✅ Containers rodando: `docker ps`
2. ✅ Interface acessível: `http://localhost:3000`
3. ✅ Modelo disponível: `docker exec iabra-ollama ollama list`
4. ✅ Sem erros nos logs: `docker logs iabra-custom`

### **Reset Completo:**
```bash
# Parar tudo
docker-compose -f docker-compose-final.yml down

# Limpar cache
docker system prune -f

# Reiniciar
docker-compose -f docker-compose-final.yml up -d

# Aguardar inicialização
timeout 60
```

---

## 🚀 **CONCLUSÃO**

A IABRA está pronta para ser seu assistente de programação! 

**Acesso rápido:** `http://localhost:3000`
**Modelo:** Selecione `iabra:latest`
**Suporte:** Use este manual para resolver problemas

**Bom desenvolvimento! 🎯**

---

*Manual criado em: $(Get-Date)*
*Versão: 1.0*
*Sistema: IABRA - Assistente de Programação*