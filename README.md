
```
🌱 Sistema de Registro de Trazabilidad de Café en Blockchain

## 📌 Descripción del proyecto

Este proyecto implementa un sistema de trazabilidad para café de altura utilizando tecnología blockchain y contratos inteligentes en Solidity.  

Permite registrar y seguir el ciclo de vida de un lote de café desde la cosecha hasta su comercialización, garantizando transparencia, inmutabilidad y confianza en la cadena de suministro.

El sistema está contenedorizado con Docker para facilitar su despliegue y puede integrarse con entornos en la nube como AWS.

---

## 🎯 Objetivo

- Implementar trazabilidad completa de lotes de café.
- Registrar cada etapa del proceso productivo en blockchain.
- Garantizar integridad y transparencia de los datos.
- Facilitar despliegue mediante Docker.
- Preparar el sistema para integración en nube (AWS).

---

## 🏗️ Arquitectura del sistema

El sistema está compuesto por:

- 📜 Smart Contracts en Solidity (RegistroTrazabilidad.sol)
- ⚙️ Hardhat como entorno de desarrollo blockchain
- 🧪 Red local de Ethereum para pruebas
- 🐳 Docker para contenerización del sistema
- ☁️ Preparación para despliegue en AWS

---

## 🔧 Tecnologías utilizadas

- Solidity ^0.8.x  
- Hardhat  
- Node.js  
- Ethereum (Red local / testnet)  
- Viem / Ethers.js  
- Docker  

---

## 📁 Estructura del proyecto

```bash
/contracts
  └── RegistroTrazabilidad.sol
/scripts
  └── deploy.js
/test
  └── pruebas del contrato

Dockerfile
hardhat.config.js
package.json
README.md
