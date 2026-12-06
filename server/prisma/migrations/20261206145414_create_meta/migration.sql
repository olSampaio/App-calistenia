-- CreateTable
CREATE TABLE "meta" (
    "id" SERIAL NOT NULL,
    "id_treino" INTEGER NOT NULL,
    "id_exercicio" INTEGER NOT NULL,
    "ordem" INTEGER NOT NULL,
    "series" INTEGER NOT NULL,
    "repeticoes" INTEGER,
    "segundos" INTEGER,
    "carga" DECIMAL(5,2),

    CONSTRAINT "meta_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "meta_id_exercicio_idx" ON "meta"("id_exercicio");

-- CreateIndex
CREATE UNIQUE INDEX "meta_id_treino_ordem_key" ON "meta"("id_treino", "ordem");

-- AddForeignKey
ALTER TABLE "meta" ADD CONSTRAINT "meta_id_treino_fkey" FOREIGN KEY ("id_treino") REFERENCES "treino"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "meta" ADD CONSTRAINT "meta_id_exercicio_fkey" FOREIGN KEY ("id_exercicio") REFERENCES "exercicio"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
