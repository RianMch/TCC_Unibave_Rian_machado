ALTER TABLE "Pedido" ADD COLUMN "tecnicoId" INTEGER;
UPDATE "Pedido" p SET "tecnicoId" = t."id" FROM "Tecnico" t WHERE t."pedidoId" = p."id";
ALTER TABLE "Tecnico" DROP CONSTRAINT "Tecnico_pedidoId_fkey";
DROP INDEX "Tecnico_pedidoId_key";
ALTER TABLE "Tecnico" DROP COLUMN "pedidoId";
ALTER TABLE "Pedido" ADD CONSTRAINT "Pedido_tecnicoId_fkey" FOREIGN KEY ("tecnicoId") REFERENCES "Tecnico"("id") ON DELETE SET NULL ON UPDATE CASCADE;
