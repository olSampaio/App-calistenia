-- CreateTable
CREATE TABLE "sessao" (
    "id" SERIAL NOT NULL,
    "id_usuario" INTEGER NOT NULL,
    "id_treino" INTEGER,
    "data" DATE NOT NULL,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "sessao_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "sessao_id_usuario_data_idx" ON "sessao"("id_usuario", "data");

-- CreateIndex
CREATE INDEX "sessao_id_treino_idx" ON "sessao"("id_treino");

-- AddForeignKey
ALTER TABLE "sessao" ADD CONSTRAINT "sessao_id_usuario_fkey" FOREIGN KEY ("id_usuario") REFERENCES "usuario"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sessao" ADD CONSTRAINT "sessao_id_treino_fkey" FOREIGN KEY ("id_treino") REFERENCES "treino"("id") ON DELETE SET NULL ON UPDATE CASCADE;
