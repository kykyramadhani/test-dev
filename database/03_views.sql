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

IF OBJECT_ID(N'dbo.vw_KaryawanLengkap', N'V') IS NOT NULL
    DROP VIEW dbo.vw_KaryawanLengkap;
GO

CREATE VIEW dbo.vw_KaryawanLengkap
AS
SELECT
    k.KaryawanID,
    CONCAT(
        LTRIM(RTRIM(d.FirstName)),
        CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
        CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
    ) AS NamaLengkap,
    d.EmailAddress,
    RTRIM(d.HP) AS HP,
    b.BranchFullName AS NamaCabang,
    RTRIM(dp.dept_name) AS NamaDepartemen,
    RTRIM(di.dept_name) AS NamaDepartemenInduk,
    RTRIM(o.OfficeDescription) AS NamaKantor,
    RTRIM(p.PositionDescription) AS NamaPosisi,
    g.GenderTypeDescription AS Gender,
    m.MaritalStatusDescription AS StatusPernikahan,
    CASE WHEN k.Isactive = 1 THEN 'Aktif' ELSE 'Nonaktif' END AS Status
FROM dbo.Karyawan AS k
INNER JOIN dbo.DetailKaryawan AS d ON d.KaryawanID = k.KaryawanID
INNER JOIN dbo.Branch AS b ON b.BranchID = k.BranchID
INNER JOIN dbo.Departments AS dp ON dp.dept_id = k.Dept_ID
LEFT JOIN dbo.Departments AS di ON di.dept_id = dp.dept_parentid
INNER JOIN dbo.TblOffice AS o ON o.OfficeID = k.OfficeID
INNER JOIN dbo.TblPosition AS p ON p.PositionID = k.PositionID
LEFT JOIN dbo.TblGenderType AS g ON g.GenderTypeID = d.Gender
LEFT JOIN dbo.TblMaritalStatus AS m ON m.MaritalStatusID = d.MaritalStatus;
GO

IF OBJECT_ID(N'dbo.vw_AnggotaPlafond', N'V') IS NOT NULL
    DROP VIEW dbo.vw_AnggotaPlafond;
GO

CREATE VIEW dbo.vw_AnggotaPlafond
AS
SELECT
    a.AnggotaID,
    a.KaryawanID,
    CONCAT(
        LTRIM(RTRIM(d.FirstName)),
        CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
        CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
    ) AS NamaLengkap,
    b.BranchFullName AS NamaCabang,
    RTRIM(pl.PlafondDescription) AS PlafondDescription,
    pl.Amount
FROM dbo.Anggota AS a
INNER JOIN dbo.DetailKaryawan AS d ON d.KaryawanID = a.KaryawanID
INNER JOIN dbo.Branch AS b ON b.BranchID = a.BranchID
INNER JOIN dbo.TblPlafond AS pl ON pl.PlafondID = a.Plafond
WHERE a.isValid = 1
  AND a.void = 0;
GO

IF OBJECT_ID(N'dbo.vw_JumlahKaryawanPerCabang', N'V') IS NOT NULL
    DROP VIEW dbo.vw_JumlahKaryawanPerCabang;
GO

CREATE VIEW dbo.vw_JumlahKaryawanPerCabang
WITH SCHEMABINDING
AS
SELECT
    b.BranchID,
    b.BranchFullName,
    COUNT_BIG(*) AS JumlahKaryawanAktif
FROM dbo.Karyawan AS k
INNER JOIN dbo.Branch AS b ON b.BranchID = k.BranchID
WHERE k.Isactive = 1
GROUP BY b.BranchID, b.BranchFullName;
GO

CREATE UNIQUE CLUSTERED INDEX UX_vw_JumlahKaryawanPerCabang_BranchID
    ON dbo.vw_JumlahKaryawanPerCabang (BranchID);
GO
