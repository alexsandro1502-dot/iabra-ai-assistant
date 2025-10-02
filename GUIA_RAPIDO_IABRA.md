# 🚀 GUIA RÁPIDO - IABRA

## ⚡ **ACESSO RÁPIDO**

### **Iniciar Sistema:**
```bash
# Duplo clique em:
IABRA - Iniciar IA.bat

# Ou via terminal:
docker-compose -f docker-compose-final.yml up -d
```

### **Acessar Interface:**
🌐 **URL:** `http://localhost:3000`
🤖 **Modelo:** Selecione `iabra:latest`

---

## 🔧 **COMANDOS ESSENCIAIS**

### **Status do Sistema:**
```bash
docker ps                                    # Ver containers
docker logs iabra-custom --tail 20         # Logs da interface
docker exec iabra-ollama ollama list       # Modelos disponíveis
```

### **Reiniciar Sistema:**
```bash
docker restart iabra-custom iabra-ollama   # Restart rápido
timeout 30                                  # Aguardar 30s
```

### **Parar/Iniciar:**
```bash
docker-compose -f docker-compose-final.yml down    # Parar
docker-compose -f docker-compose-final.yml up -d   # Iniciar
```

---

## 🆘 **PROBLEMAS COMUNS**

| Problema | Solução Rápida |
|----------|----------------|
| Interface não carrega | `docker restart iabra-custom` |
| Modelo não aparece | Selecionar `iabra:latest` no dropdown |
| Muito lento | `docker restart iabra-custom` + aguardar 30s |
| Porta ocupada | `docker-compose down` + `docker-compose up -d` |

---

## 💡 **DICAS RÁPIDAS**

✅ **Melhor Performance:** Feche outros programas pesados
✅ **Modelo Rápido:** Use `llama3.2:1b` para respostas mais rápidas
✅ **Teste Terminal:** `docker exec iabra-ollama ollama run iabra "teste"`
✅ **Reset Completo:** `docker-compose down` + `docker system prune -f` + `docker-compose up -d`

---

## 📱 **CONTATOS RÁPIDOS**

- 📖 **Manual Completo:** `MANUAL_IABRA.md`
- 🌐 **Interface:** `http://localhost:3000`
- 🐳 **Docker:** `docker ps` para status

**Pronto para programar! 🎯**