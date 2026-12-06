-- CreateTable
CREATE TABLE "treino" (
    "id" SERIAL NOT NULL,
    "nome" VARCHAR(100) NOT NULL,
    "qt_tempo_estimado" INTEGER,
    "id_usuario" INTEGER NOT NULL,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "treino_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "treino_id_usuario_idx" ON "treino"("id_usuario");

-- AddForeignKey
ALTER TABLE "treino" ADD CONSTRAINT "treino_id_usuario_fkey" FOREIGN KEY ("id_usuario") REFERENCES "usuario"("id") ON DELETE CASCADE ON UPDATE CASCADE;
