import { prisma } from "../src/lib/prisma.js";

type TipoMedicao = "REPETICOES" | "TEMPO" | "CARGA_REPETICOES";
type ExercicioSeed = { nome: string; tipo: TipoMedicao };

// Cada lista é uma cadeia de progressão, do mais fácil para o mais difícil
const cadeias: ExercicioSeed[][] = [
  // Empurrar
  [
    { nome: "Flexão inclinada", tipo: "REPETICOES" },
    { nome: "Flexão", tipo: "REPETICOES" },
    { nome: "Flexão diamante", tipo: "REPETICOES" },
    { nome: "Flexão arqueiro", tipo: "REPETICOES" },
    { nome: "Flexão com um braço", tipo: "REPETICOES" },
  ],
  // Pernas
  [
    { nome: "Agachamento", tipo: "REPETICOES" },
    { nome: "Agachamento búlgaro", tipo: "REPETICOES" },
    { nome: "Pistol squat assistido", tipo: "REPETICOES" },
    { nome: "Pistol squat", tipo: "REPETICOES" },
  ],
  // Puxar
  [
    { nome: "Ativação de escápula na barra", tipo: "REPETICOES" },
    { nome: "Remada australiana", tipo: "REPETICOES" },
    { nome: "Barra negativa", tipo: "REPETICOES" },
    { nome: "Barra supinada", tipo: "REPETICOES" },
    { nome: "Barra pronada", tipo: "REPETICOES" },
    { nome: "Muscle-up", tipo: "REPETICOES" },
  ],
  // Paralelas
  [
    { nome: "Mergulho no banco", tipo: "REPETICOES" },
    { nome: "Mergulho nas paralelas", tipo: "REPETICOES" },
    { nome: "Mergulho com peso", tipo: "CARGA_REPETICOES" },
  ],
  // Ombros e parada de mão
  [
    { nome: "Flexão pike", tipo: "REPETICOES" },
    { nome: "Parada de mão na parede", tipo: "TEMPO" },
    { nome: "Parada de mão livre", tipo: "TEMPO" },
  ],
  // Core
  [{ nome: "Prancha", tipo: "TEMPO" }],
  [
    { nome: "Elevação de joelhos na barra", tipo: "REPETICOES" },
    { nome: "Elevação de pernas na barra", tipo: "REPETICOES" },
  ],
  [{ nome: "L-sit", tipo: "TEMPO" }],
];

async function main() {
  // 1ª passada: cria (ou atualiza) cada exercício
  for (const cadeia of cadeias) {
    for (const exercicio of cadeia) {
      await prisma.exercicio.upsert({
        where: { nome: exercicio.nome },
        update: { tipoMedicao: exercicio.tipo },
        create: { nome: exercicio.nome, tipoMedicao: exercicio.tipo },
      });
    }
  }

  // 2ª passada: liga cada exercício ao próximo da cadeia
  for (const cadeia of cadeias) {
    for (let i = 0; i < cadeia.length; i++) {
      const atual = cadeia[i];
      const proximo = i + 1 < cadeia.length ? cadeia[i + 1] : undefined;

      await prisma.exercicio.update({
        where: { nome: atual.nome },
        data: {
          proximaProgressao: proximo
            ? { connect: { nome: proximo.nome } }
            : { disconnect: true },
        },
      });
    }
  }

  const total = await prisma.exercicio.count();
  console.log(`Seed concluído: ${total} exercícios no banco.`);
}

main()
  .catch((erro) => {
    console.error(erro);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });