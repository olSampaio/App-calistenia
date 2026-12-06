-- CreateTable
CREATE TABLE "serie" (
    "id" SERIAL NOT NULL,
    "id_sessao" INTEGER NOT NULL,
    "id_exercicio" INTEGER NOT NULL,
    "numero" INTEGER NOT NULL,
    "repeticoes" INTEGER,
    "segundos" INTEGER,
    "carga" DECIMAL(5,2),

    CONSTRAINT "serie_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "serie_id_exercicio_idx" ON "serie"("id_exercicio");

-- CreateIndex
CREATE UNIQUE INDEX "serie_id_sessao_id_exercicio_numero_key" ON "serie"("id_sessao", "id_exercicio", "numero");

-- AddForeignKey
ALTER TABLE "serie" ADD CONSTRAINT "serie_id_sessao_fkey" FOREIGN KEY ("id_sessao") REFERENCES "sessao"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "serie" ADD CONSTRAINT "serie_id_exercicio_fkey" FOREIGN KEY ("id_exercicio") REFERENCES "exercicio"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
