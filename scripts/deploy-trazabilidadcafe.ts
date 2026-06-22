import { network } from "hardhat";

const { viem } = await network.create();

console.log("Desplegando contrato RegistroTrazabilidadCafe...");

const registroTrazabilidad = await viem.deployContract(
  "RegistroTrazabilidadCafe"
);

console.log("Contrato desplegado correctamente");
console.log(
  "Direccion del contrato:",
  registroTrazabilidad.address
);