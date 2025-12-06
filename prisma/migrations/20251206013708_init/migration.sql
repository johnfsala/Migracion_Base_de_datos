/*
  Warnings:

  - The primary key for the `rol` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `descripcion` on the `rol` table. All the data in the column will be lost.
  - You are about to drop the column `id` on the `rol` table. All the data in the column will be lost.
  - You are about to drop the column `nombre` on the `rol` table. All the data in the column will be lost.
  - The primary key for the `usuario` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `contrasena` on the `usuario` table. All the data in the column will be lost.
  - You are about to drop the column `correo` on the `usuario` table. All the data in the column will be lost.
  - You are about to drop the column `id` on the `usuario` table. All the data in the column will be lost.
  - You are about to drop the column `nombre` on the `usuario` table. All the data in the column will be lost.
  - You are about to drop the column `rolId` on the `usuario` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[Nombre]` on the table `Rol` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[Correo]` on the table `Usuario` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `Id_Rol` to the `Rol` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Nombre` to the `Rol` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Contrasena` to the `Usuario` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Correo` to the `Usuario` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Id_Usuario` to the `Usuario` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Nombre` to the `Usuario` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Rol_Id` to the `Usuario` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE `usuario` DROP FOREIGN KEY `Usuario_rolId_fkey`;

-- DropIndex
DROP INDEX `Usuario_correo_key` ON `usuario`;

-- DropIndex
DROP INDEX `Usuario_rolId_fkey` ON `usuario`;

-- AlterTable
ALTER TABLE `rol` DROP PRIMARY KEY,
    DROP COLUMN `descripcion`,
    DROP COLUMN `id`,
    DROP COLUMN `nombre`,
    ADD COLUMN `Descripcion` VARCHAR(191) NULL,
    ADD COLUMN `Id_Rol` INTEGER NOT NULL AUTO_INCREMENT,
    ADD COLUMN `Nombre` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`Id_Rol`);

-- AlterTable
ALTER TABLE `usuario` DROP PRIMARY KEY,
    DROP COLUMN `contrasena`,
    DROP COLUMN `correo`,
    DROP COLUMN `id`,
    DROP COLUMN `nombre`,
    DROP COLUMN `rolId`,
    ADD COLUMN `Contrasena` VARCHAR(191) NOT NULL,
    ADD COLUMN `Correo` VARCHAR(191) NOT NULL,
    ADD COLUMN `Id_Usuario` INTEGER NOT NULL AUTO_INCREMENT,
    ADD COLUMN `Nombre` VARCHAR(191) NOT NULL,
    ADD COLUMN `Rol_Id` INTEGER NOT NULL,
    ADD PRIMARY KEY (`Id_Usuario`);

-- CreateTable
CREATE TABLE `Tipo_Incidencia` (
    `Id_Tipo` INTEGER NOT NULL AUTO_INCREMENT,
    `Nombre` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `Tipo_Incidencia_Nombre_key`(`Nombre`),
    PRIMARY KEY (`Id_Tipo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Equipo` (
    `Id_Equipo` INTEGER NOT NULL AUTO_INCREMENT,
    `Nombre` VARCHAR(191) NOT NULL,
    `Tipo` VARCHAR(191) NOT NULL,
    `Marca` VARCHAR(191) NULL,
    `Modelo` VARCHAR(191) NULL,
    `Serie` VARCHAR(191) NULL,
    `Ubicacion` VARCHAR(191) NULL,
    `Estado` ENUM('Operativo', 'En_reparacion', 'Fuera_de_servicio') NOT NULL DEFAULT 'Operativo',

    UNIQUE INDEX `Equipo_Serie_key`(`Serie`),
    PRIMARY KEY (`Id_Equipo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Incidencias` (
    `Id_Incidencia` INTEGER NOT NULL AUTO_INCREMENT,
    `Fecha` DATETIME(3) NOT NULL,
    `Descripcion` VARCHAR(191) NOT NULL,
    `Tipo_Id` INTEGER NOT NULL,
    `Prioridad` ENUM('Alta', 'Media', 'Baja') NOT NULL DEFAULT 'Media',
    `Estado` ENUM('Abierta', 'En_Proceso', 'Resuelta', 'Cerrada') NOT NULL DEFAULT 'Abierta',
    `Usuario_Id` INTEGER NOT NULL,
    `Responsable_Id` INTEGER NULL,
    `Equipo_Id` INTEGER NULL,
    `Fecha_Creacion` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Fecha_Cierre` DATETIME(3) NULL,

    PRIMARY KEY (`Id_Incidencia`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Historial_Incidencia` (
    `Id_Historial` INTEGER NOT NULL AUTO_INCREMENT,
    `Incidencia_Id` INTEGER NOT NULL,
    `Fecha_Cambio` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Estado_Anterior` ENUM('Abierta', 'En_Proceso', 'Resuelta', 'Cerrada') NULL,
    `Estado_Nuevo` ENUM('Abierta', 'En_Proceso', 'Resuelta', 'Cerrada') NULL,
    `Comentario` VARCHAR(191) NULL,
    `Modificado_Por` INTEGER NOT NULL,

    PRIMARY KEY (`Id_Historial`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Archivos` (
    `Id_Archivo` INTEGER NOT NULL AUTO_INCREMENT,
    `Incidencia_Id` INTEGER NOT NULL,
    `Nombre` VARCHAR(191) NOT NULL,
    `Ruta` VARCHAR(191) NOT NULL,
    `Tipo` VARCHAR(191) NULL,
    `Fecha_Subida` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Subido_Por` INTEGER NOT NULL,

    PRIMARY KEY (`Id_Archivo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Diagnostico` (
    `Id_Diagnostico` INTEGER NOT NULL AUTO_INCREMENT,
    `Incidencia_Id` INTEGER NOT NULL,
    `Descripcion` VARCHAR(191) NOT NULL,
    `Solucion` VARCHAR(191) NULL,
    `Fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Tecnico_Id` INTEGER NOT NULL,

    PRIMARY KEY (`Id_Diagnostico`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Notificaciones` (
    `Id_Notificacion` INTEGER NOT NULL AUTO_INCREMENT,
    `Usuario_Id` INTEGER NOT NULL,
    `Incidencia_Id` INTEGER NULL,
    `Mensaje` VARCHAR(191) NOT NULL,
    `Fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Leida` BOOLEAN NOT NULL DEFAULT false,

    PRIMARY KEY (`Id_Notificacion`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Soporte` (
    `Id_Soporte` INTEGER NOT NULL AUTO_INCREMENT,
    `Usuario_Id` INTEGER NOT NULL,
    `Tipo` VARCHAR(191) NOT NULL,
    `Descripcion` VARCHAR(191) NOT NULL,
    `Fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `Estado` ENUM('Abierta', 'En_Proceso', 'Cerrada') NOT NULL DEFAULT 'Abierta',

    PRIMARY KEY (`Id_Soporte`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE UNIQUE INDEX `Rol_Nombre_key` ON `Rol`(`Nombre`);

-- CreateIndex
CREATE UNIQUE INDEX `Usuario_Correo_key` ON `Usuario`(`Correo`);

-- AddForeignKey
ALTER TABLE `Usuario` ADD CONSTRAINT `Usuario_Rol_Id_fkey` FOREIGN KEY (`Rol_Id`) REFERENCES `Rol`(`Id_Rol`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Incidencias` ADD CONSTRAINT `Incidencias_Tipo_Id_fkey` FOREIGN KEY (`Tipo_Id`) REFERENCES `Tipo_Incidencia`(`Id_Tipo`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Incidencias` ADD CONSTRAINT `Incidencias_Usuario_Id_fkey` FOREIGN KEY (`Usuario_Id`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Incidencias` ADD CONSTRAINT `Incidencias_Responsable_Id_fkey` FOREIGN KEY (`Responsable_Id`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Incidencias` ADD CONSTRAINT `Incidencias_Equipo_Id_fkey` FOREIGN KEY (`Equipo_Id`) REFERENCES `Equipo`(`Id_Equipo`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Historial_Incidencia` ADD CONSTRAINT `Historial_Incidencia_Incidencia_Id_fkey` FOREIGN KEY (`Incidencia_Id`) REFERENCES `Incidencias`(`Id_Incidencia`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Historial_Incidencia` ADD CONSTRAINT `Historial_Incidencia_Modificado_Por_fkey` FOREIGN KEY (`Modificado_Por`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Archivos` ADD CONSTRAINT `Archivos_Incidencia_Id_fkey` FOREIGN KEY (`Incidencia_Id`) REFERENCES `Incidencias`(`Id_Incidencia`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Archivos` ADD CONSTRAINT `Archivos_Subido_Por_fkey` FOREIGN KEY (`Subido_Por`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Diagnostico` ADD CONSTRAINT `Diagnostico_Incidencia_Id_fkey` FOREIGN KEY (`Incidencia_Id`) REFERENCES `Incidencias`(`Id_Incidencia`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Diagnostico` ADD CONSTRAINT `Diagnostico_Tecnico_Id_fkey` FOREIGN KEY (`Tecnico_Id`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Notificaciones` ADD CONSTRAINT `Notificaciones_Usuario_Id_fkey` FOREIGN KEY (`Usuario_Id`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Notificaciones` ADD CONSTRAINT `Notificaciones_Incidencia_Id_fkey` FOREIGN KEY (`Incidencia_Id`) REFERENCES `Incidencias`(`Id_Incidencia`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Soporte` ADD CONSTRAINT `Soporte_Usuario_Id_fkey` FOREIGN KEY (`Usuario_Id`) REFERENCES `Usuario`(`Id_Usuario`) ON DELETE RESTRICT ON UPDATE CASCADE;
