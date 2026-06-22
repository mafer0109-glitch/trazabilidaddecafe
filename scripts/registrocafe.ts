import { network } from "hardhat";
import { keccak256, stringToHex } from "viem";

const { viem } = await network.create();

console.log("Desplegando contrato RegistroTrazabilidadCafe...");

const registroCafe =
  await viem.deployContract("RegistroTrazabilidadCafe");

console.log(
  "Contrato desplegado en:",
  registroCafe.address
);

/* ==========================================
   DATOS DEL LOTE
========================================== */

const codigoLote = "NANGORA-2026-0001";

const productor = "Cafe de Altura Nangora";
const finca = "Finca Herlindita";
const ubicacion = "Loja - Malacatos - Nangora";

/* ==========================================
   HASH DEL LOTE
========================================== */

const loteHash =
  keccak256(
    stringToHex(codigoLote)
  );

console.log("Codigo del lote:", codigoLote);
console.log("Hash del lote:", loteHash);

/* ==========================================
   REGISTRAR LOTE
========================================== */

console.log(
  "Registrando lote de cafe en blockchain..."
);

const tx =
  await registroCafe.write.registrarLote([
    loteHash,
    codigoLote,
    productor,
    finca,
    ubicacion
  ]);

console.log("Transaccion enviada:", tx);

/* ==========================================
   VERIFICAR LOTE
========================================== */

const existe =
  await registroCafe.read.verificarLote([
    loteHash
  ]) as boolean;

console.log("Resultado de verificacion:");
console.log("Existe:", existe);

/* ==========================================
   OBTENER DATOS COMPLETOS
========================================== */

const lote =
  await registroCafe.read.obtenerLote([
    loteHash
  ]) as [
    string,
    string,
    string,
    string,
    string,
    bigint,
    number,
    string,
    string,
    boolean
  ];

console.log("Datos guardados en blockchain:");

console.log("loteHash:", lote[0]);
console.log("codigoLote:", lote[1]);
console.log("productor:", lote[2]);
console.log("finca:", lote[3]);
console.log("ubicacion:", lote[4]);
console.log("fechaRegistro:", lote[5].toString());
console.log("estadoActual:", lote[6]);
console.log("certificadoHash:", lote[7]);
console.log("qrHash:", lote[8]);
console.log("existe:", lote[9]);