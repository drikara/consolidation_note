-- CreateEnum
CREATE TYPE "Role" AS ENUM ('USER', 'WFM', 'ADMIN', 'METIER', 'DRH', 'EPC');

-- CreateEnum
CREATE TYPE "Type_Epreuve" AS ENUM ('COMMUNE', 'SPECIFIQUE');

-- CreateTable
CREATE TABLE "Metier" (
    "idMetier" SERIAL NOT NULL,
    "nom" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),
    "deletedBy" VARCHAR(255),

    CONSTRAINT "Metier_pkey" PRIMARY KEY ("idMetier")
);

-- CreateTable
CREATE TABLE "Candidat" (
    "idCandidat" SERIAL NOT NULL,
    "nom" VARCHAR(200) NOT NULL,
    "prenoms" VARCHAR(200) NOT NULL,
    "dernierDiplome" VARCHAR(200) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "numeroTelephone" VARCHAR(255) NOT NULL,
    "lieuHabitation" VARCHAR(255) NOT NULL,
    "idMetier" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),
    "deletedBy" VARCHAR(255),

    CONSTRAINT "Candidat_pkey" PRIMARY KEY ("idCandidat")
);

-- CreateTable
CREATE TABLE "MembreDuJury" (
    "idMembreJury" SERIAL NOT NULL,
    "nom" VARCHAR(200) NOT NULL,
    "prenoms" VARCHAR(200) NOT NULL,
    "presence" BOOLEAN NOT NULL DEFAULT false,
    "email" VARCHAR(255) NOT NULL,
    "role" "Role" NOT NULL DEFAULT 'USER',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),
    "deletedBy" VARCHAR(255),

    CONSTRAINT "MembreDuJury_pkey" PRIMARY KEY ("idMembreJury")
);

-- CreateTable
CREATE TABLE "Epreuve" (
    "idEpreuve" SERIAL NOT NULL,
    "nom" VARCHAR(200) NOT NULL,
    "typeEpreuve" "Type_Epreuve" NOT NULL DEFAULT 'COMMUNE',
    "description" TEXT,
    "noteMaximale" DOUBLE PRECISION DEFAULT 20,
    "coefficient" DOUBLE PRECISION DEFAULT 1,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),
    "deletedBy" VARCHAR(255),

    CONSTRAINT "Epreuve_pkey" PRIMARY KEY ("idEpreuve")
);

-- CreateTable
CREATE TABLE "SessionRecrutement" (
    "idSessionRecrutement" SERIAL NOT NULL,
    "nomRecrutement" VARCHAR(200) NOT NULL,
    "date" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "statut" VARCHAR(50) DEFAULT 'EN_COURS',
    "nombrePostes" INTEGER,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),
    "deletedBy" VARCHAR(255),

    CONSTRAINT "SessionRecrutement_pkey" PRIMARY KEY ("idSessionRecrutement")
);

-- CreateTable
CREATE TABLE "NoteCommune" (
    "idNoteCommune" SERIAL NOT NULL,
    "idSessionRecrutement" INTEGER NOT NULL,
    "idEpreuve" INTEGER NOT NULL,
    "idCandidat" INTEGER NOT NULL,
    "resultatNote" DOUBLE PRECISION NOT NULL,
    "motsParMinutes" INTEGER,
    "pourcentagePrecision" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),

    CONSTRAINT "NoteCommune_pkey" PRIMARY KEY ("idNoteCommune")
);

-- CreateTable
CREATE TABLE "FaceAFace" (
    "idFaceAFace" SERIAL NOT NULL,
    "idSessionRecrutement" INTEGER NOT NULL,
    "idCandidat" INTEGER NOT NULL,
    "idMembreJury" INTEGER NOT NULL,
    "date" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "noteAttribue" DOUBLE PRECISION NOT NULL,
    "commentaire" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),

    CONSTRAINT "FaceAFace_pkey" PRIMARY KEY ("idFaceAFace")
);

-- CreateTable
CREATE TABLE "NoteSpecifique" (
    "idNoteSpecifique" SERIAL NOT NULL,
    "idCandidat" INTEGER NOT NULL,
    "idSessionRecrutement" INTEGER NOT NULL,
    "idEpreuve" INTEGER NOT NULL,
    "resultatNote" DOUBLE PRECISION NOT NULL,
    "commentaire" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),

    CONSTRAINT "NoteSpecifique_pkey" PRIMARY KEY ("idNoteSpecifique")
);

-- CreateTable
CREATE TABLE "NoteConsolidationFinale" (
    "idConsolidation" SERIAL NOT NULL,
    "idSession" INTEGER NOT NULL,
    "idCandidat" INTEGER NOT NULL,
    "moyenneFaceAFace" DOUBLE PRECISION NOT NULL,
    "estElimineFaceAFace" BOOLEAN NOT NULL,
    "resultatExcel" DOUBLE PRECISION NOT NULL,
    "resultatDictee" DOUBLE PRECISION NOT NULL,
    "resultatRapiditeSaisieMots" INTEGER,
    "resultatRapiditeSaisiePrecision" DOUBLE PRECISION,
    "estElimineAutresCriteres" BOOLEAN NOT NULL,
    "noteGlobaleSpecifique" DOUBLE PRECISION NOT NULL,
    "decisionFinale" VARCHAR(100) NOT NULL,
    "notifieDrh" BOOLEAN NOT NULL DEFAULT false,
    "dateConsolidation" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "commentaire" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" VARCHAR(255),
    "updatedBy" VARCHAR(255),

    CONSTRAINT "NoteConsolidationFinale_pkey" PRIMARY KEY ("idConsolidation")
);

-- CreateIndex
CREATE UNIQUE INDEX "Candidat_email_key" ON "Candidat"("email");

-- CreateIndex
CREATE UNIQUE INDEX "MembreDuJury_email_key" ON "MembreDuJury"("email");

-- CreateIndex
CREATE UNIQUE INDEX "NoteCommune_idSessionRecrutement_idEpreuve_idCandidat_key" ON "NoteCommune"("idSessionRecrutement", "idEpreuve", "idCandidat");

-- CreateIndex
CREATE UNIQUE INDEX "FaceAFace_idSessionRecrutement_idCandidat_idMembreJury_key" ON "FaceAFace"("idSessionRecrutement", "idCandidat", "idMembreJury");

-- CreateIndex
CREATE UNIQUE INDEX "NoteSpecifique_idSessionRecrutement_idEpreuve_idCandidat_key" ON "NoteSpecifique"("idSessionRecrutement", "idEpreuve", "idCandidat");

-- CreateIndex
CREATE UNIQUE INDEX "NoteConsolidationFinale_idSession_idCandidat_key" ON "NoteConsolidationFinale"("idSession", "idCandidat");

-- AddForeignKey
ALTER TABLE "Candidat" ADD CONSTRAINT "Candidat_idMetier_fkey" FOREIGN KEY ("idMetier") REFERENCES "Metier"("idMetier") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteCommune" ADD CONSTRAINT "NoteCommune_idSessionRecrutement_fkey" FOREIGN KEY ("idSessionRecrutement") REFERENCES "SessionRecrutement"("idSessionRecrutement") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteCommune" ADD CONSTRAINT "NoteCommune_idEpreuve_fkey" FOREIGN KEY ("idEpreuve") REFERENCES "Epreuve"("idEpreuve") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteCommune" ADD CONSTRAINT "NoteCommune_idCandidat_fkey" FOREIGN KEY ("idCandidat") REFERENCES "Candidat"("idCandidat") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FaceAFace" ADD CONSTRAINT "FaceAFace_idSessionRecrutement_fkey" FOREIGN KEY ("idSessionRecrutement") REFERENCES "SessionRecrutement"("idSessionRecrutement") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FaceAFace" ADD CONSTRAINT "FaceAFace_idCandidat_fkey" FOREIGN KEY ("idCandidat") REFERENCES "Candidat"("idCandidat") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FaceAFace" ADD CONSTRAINT "FaceAFace_idMembreJury_fkey" FOREIGN KEY ("idMembreJury") REFERENCES "MembreDuJury"("idMembreJury") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteSpecifique" ADD CONSTRAINT "NoteSpecifique_idSessionRecrutement_fkey" FOREIGN KEY ("idSessionRecrutement") REFERENCES "SessionRecrutement"("idSessionRecrutement") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteSpecifique" ADD CONSTRAINT "NoteSpecifique_idEpreuve_fkey" FOREIGN KEY ("idEpreuve") REFERENCES "Epreuve"("idEpreuve") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteSpecifique" ADD CONSTRAINT "NoteSpecifique_idCandidat_fkey" FOREIGN KEY ("idCandidat") REFERENCES "Candidat"("idCandidat") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteConsolidationFinale" ADD CONSTRAINT "NoteConsolidationFinale_idSession_fkey" FOREIGN KEY ("idSession") REFERENCES "SessionRecrutement"("idSessionRecrutement") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NoteConsolidationFinale" ADD CONSTRAINT "NoteConsolidationFinale_idCandidat_fkey" FOREIGN KEY ("idCandidat") REFERENCES "Candidat"("idCandidat") ON DELETE RESTRICT ON UPDATE CASCADE;
