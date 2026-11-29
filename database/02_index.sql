USE DB_TestDeveloper;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET NUMERIC_ROUNDABORT OFF;
GO

/*
nonclustered index pada setiap kolom fk di Karyawan (BranchID, Dept_ID, OfficeID, PositionID).
sql server tidak membuat index otomatis untuk fk, sehingga tanpa index ini join ke Branch, Departments,
TblOffice, dan TblPosition serta filter per kolom akan menghasilkan clustered index scan.
index ini juga mempercepat validasi fk (ON DELETE NO ACTION) saat baris di tabel induk dihapus,
karena pengecekan referensi cukup melalui index seek.
*/
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Karyawan_BranchID' AND object_id = OBJECT_ID(N'dbo.Karyawan'))
    CREATE NONCLUSTERED INDEX IX_Karyawan_BranchID ON dbo.Karyawan (BranchID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Karyawan_Dept_ID' AND object_id = OBJECT_ID(N'dbo.Karyawan'))
    CREATE NONCLUSTERED INDEX IX_Karyawan_Dept_ID ON dbo.Karyawan (Dept_ID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Karyawan_OfficeID' AND object_id = OBJECT_ID(N'dbo.Karyawan'))
    CREATE NONCLUSTERED INDEX IX_Karyawan_OfficeID ON dbo.Karyawan (OfficeID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Karyawan_PositionID' AND object_id = OBJECT_ID(N'dbo.Karyawan'))
    CREATE NONCLUSTERED INDEX IX_Karyawan_PositionID ON dbo.Karyawan (PositionID);
GO

/*
composite index (Isactive, BranchID) untuk menu daftar karyawan aktif per cabang
dengan predikat equality WHERE Isactive = 1 AND BranchID = @BranchID. kedua kolom menjadi key
sehingga optimizer melakukan index seek langsung ke range baris yang sesuai.
Dept_ID dan PositionID disimpan di leaf level via INCLUDE agar index bersifat covering
(KaryawanID ikut terbawa sebagai clustered key), sehingga tidak ada key lookup ke clustered index.
*/
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Karyawan_Isactive_BranchID' AND object_id = OBJECT_ID(N'dbo.Karyawan'))
    CREATE NONCLUSTERED INDEX IX_Karyawan_Isactive_BranchID
        ON dbo.Karyawan (Isactive, BranchID)
        INCLUDE (Dept_ID, PositionID);
GO

/*
unique filtered index untuk menjamin keunikan EmailAddress pada kolom yang nullable.
unique constraint biasa memperlakukan NULL sebagai satu nilai, sehingga hanya satu baris yang boleh NULL.
dengan filter WHERE EmailAddress IS NOT NULL, keunikan hanya ditegakkan pada baris yang memiliki email,
ukuran index lebih kecil, dan lookup DetailKaryawan berdasarkan EmailAddress dapat menggunakan index seek.
*/
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'UX_DetailKaryawan_EmailAddress' AND object_id = OBJECT_ID(N'dbo.DetailKaryawan'))
    CREATE UNIQUE NONCLUSTERED INDEX UX_DetailKaryawan_EmailAddress
        ON dbo.DetailKaryawan (EmailAddress)
        WHERE EmailAddress IS NOT NULL;
GO

/*
nonclustered index pada Anggota.KaryawanID untuk mendukung join Anggota ke Karyawan dan pengecekan
referensi sebelum karyawan dihapus (usp_Karyawan_Delete, error 50001).
Plafond, isValid, dan void di-INCLUDE karena selalu dibaca bersama predikat isValid = 1 AND void = 0
dan join ke TblPlafond, sehingga query tersebut ter-cover penuh tanpa key lookup.
*/
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Anggota_KaryawanID' AND object_id = OBJECT_ID(N'dbo.Anggota'))
    CREATE NONCLUSTERED INDEX IX_Anggota_KaryawanID
        ON dbo.Anggota (KaryawanID)
        INCLUDE (Plafond, isValid, void);
GO
