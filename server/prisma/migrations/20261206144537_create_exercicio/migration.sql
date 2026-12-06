-- CreateEnum
CREATE TYPE "tipo_medicao" AS ENUM ('REPETICOES', 'TEMPO', 'CARGA_REPETICOES');

-- CreateTable
CREATE TABLE "exercicio" (
    "id" SERIAL NOT NULL,
    "nome" VARCHAR(100) NOT NULL,
    "tipo_medicao" "tipo_medicao" NOT NULL,
    "id_proxima_progressao" INTEGER,

    CONSTRAINT "exercicio_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "exercicio_nome_key" ON "exercicio"("nome");

-- AddForeignKey
ALTER TABLE "exercicio" ADD CONSTRAINT "exercicio_id_proxima_progressao_fkey" FOREIGN KEY ("id_proxima_progressao") REFERENCES "exercicio"("id") ON DELETE SET NULL ON UPDATE CASCADE;
