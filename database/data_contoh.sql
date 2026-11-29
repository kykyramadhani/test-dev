USE DB_TestDeveloper;
GO

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET XACT_ABORT ON;
GO

INSERT INTO dbo.TblMaritalStatus (MaritalStatusID, MaritalStatusDescription)
SELECT v.ID, v.Descr
FROM (VALUES ('BK', 'Belum Kawin'), ('K', 'Kawin'), ('CH', 'Cerai Hidup'), ('CM', 'Cerai Mati')) v (ID, Descr)
WHERE NOT EXISTS (SELECT 1 FROM dbo.TblMaritalStatus t WHERE t.MaritalStatusID = v.ID);

INSERT INTO dbo.TblGenderType (GenderTypeID, GenderTypeDescription)
SELECT v.ID, v.Descr
FROM (VALUES ('L', 'Laki-laki'), ('P', 'Perempuan')) v (ID, Descr)
WHERE NOT EXISTS (SELECT 1 FROM dbo.TblGenderType t WHERE t.GenderTypeID = v.ID);

INSERT INTO dbo.TblPosition (PositionID, PositionDescription)
SELECT v.ID, v.Descr
FROM (VALUES (N'POS001', N'Direktur'), (N'POS002', N'Manager'), (N'POS003', N'Supervisor'),
             (N'POS004', N'Staff'), (N'POS005', N'Admin')) v (ID, Descr)
WHERE NOT EXISTS (SELECT 1 FROM dbo.TblPosition t WHERE t.PositionID = v.ID);

INSERT INTO dbo.TblOffice (OfficeID, OfficeDescription)
SELECT v.ID, v.Descr
FROM (VALUES (N'OFC01', N'Kantor Pusat'), (N'OFC02', N'Kantor Wilayah'), (N'OFC03', N'Kantor Cabang'),
             (N'OFC04', N'Kantor Kas')) v (ID, Descr)
WHERE NOT EXISTS (SELECT 1 FROM dbo.TblOffice t WHERE t.OfficeID = v.ID);

INSERT INTO dbo.Departments (dept_id, dept_parentid, dept_name)
SELECT v.ID, NULL, v.Nama
FROM (VALUES (N'DEP001', N'Direksi')) v (ID, Nama)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Departments t WHERE t.dept_id = v.ID);

INSERT INTO dbo.Departments (dept_id, dept_parentid, dept_name)
SELECT v.ID, v.Parent, v.Nama
FROM (VALUES (N'DEP010', N'DEP001', N'Operasional'), (N'DEP020', N'DEP001', N'Keuangan'),
             (N'DEP030', N'DEP001', N'Sumber Daya Manusia'), (N'DEP040', N'DEP001', N'Teknologi Informasi')) v (ID, Parent, Nama)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Departments t WHERE t.dept_id = v.ID);

INSERT INTO dbo.Departments (dept_id, dept_parentid, dept_name)
SELECT v.ID, v.Parent, v.Nama
FROM (VALUES (N'DEP011', N'DEP010', N'Layanan Nasabah'), (N'DEP021', N'DEP020', N'Akuntansi'),
             (N'DEP041', N'DEP040', N'Pengembangan Aplikasi'), (N'DEP042', N'DEP040', N'Infrastruktur')) v (ID, Parent, Nama)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Departments t WHERE t.dept_id = v.ID);

INSERT INTO dbo.TblPlafond (PlafondID, Amount, PlafondDescription)
SELECT v.ID, v.Amount, v.Descr
FROM (VALUES (N'PLF001', 5000000, N'Plafond Mikro'), (N'PLF002', 25000000, N'Plafond Kecil'),
             (N'PLF003', 100000000, N'Plafond Menengah'), (N'PLF004', 500000000, N'Plafond Besar')) v (ID, Amount, Descr)
WHERE NOT EXISTS (SELECT 1 FROM dbo.TblPlafond t WHERE t.PlafondID = v.ID);

INSERT INTO dbo.Branch (BranchID, BranchFullName, BranchAddress)
SELECT v.ID, v.Nama, v.Alamat
FROM (VALUES ('BR001', 'Cabang Jakarta Pusat', 'Jl. M.H. Thamrin No. 1, Jakarta'),
             ('BR002', 'Cabang Jakarta Selatan', 'Jl. Jend. Sudirman No. 25, Jakarta'),
             ('BR003', 'Cabang Bandung', 'Jl. Asia Afrika No. 10, Bandung'),
             ('BR004', 'Cabang Surabaya', 'Jl. Basuki Rahmat No. 7, Surabaya'),
             ('BR005', 'Cabang Semarang', 'Jl. Pemuda No. 12, Semarang'),
             ('BR006', 'Cabang Yogyakarta', 'Jl. Malioboro No. 5, Yogyakarta'),
             ('BR007', 'Cabang Medan', 'Jl. Gatot Subroto No. 30, Medan'),
             ('BR008', 'Cabang Makassar', 'Jl. Ahmad Yani No. 8, Makassar'),
             ('BR009', 'Cabang Denpasar', 'Jl. Teuku Umar No. 15, Denpasar'),
             ('BR010', 'Cabang Palembang', 'Jl. Sudirman No. 40, Palembang')) v (ID, Nama, Alamat)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Branch t WHERE t.BranchID = v.ID);
GO

IF OBJECT_ID('tempdb..#Angka') IS NOT NULL
    DROP TABLE #Angka;

SELECT TOP (10000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
INTO #Angka
FROM sys.all_objects a
CROSS JOIN sys.all_objects b;

BEGIN TRAN;

INSERT INTO dbo.Karyawan (KaryawanID, BranchID, Isactive, Dept_ID, OfficeID, PositionID)
SELECT
    'KRY' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6),
    'BR' + RIGHT('000' + CAST((a.n % 10) + 1 AS varchar(3)), 3),
    CASE WHEN a.n % 7 = 0 THEN 0 ELSE 1 END,
    CHOOSE(((a.n / 10) % 8) + 1, N'DEP010', N'DEP011', N'DEP020', N'DEP021', N'DEP030', N'DEP040', N'DEP041', N'DEP042'),
    CHOOSE(((a.n / 10) % 4) + 1, N'OFC01', N'OFC02', N'OFC03', N'OFC04'),
    CHOOSE(((a.n / 10) % 20) + 1, N'POS002', N'POS003', N'POS003', N'POS004', N'POS004', N'POS004', N'POS004', N'POS004',
                           N'POS004', N'POS004', N'POS004', N'POS005', N'POS005', N'POS005', N'POS005', N'POS004',
                           N'POS004', N'POS004', N'POS003', N'POS005')
FROM #Angka a
WHERE NOT EXISTS (SELECT 1 FROM dbo.Karyawan k WHERE k.KaryawanID = 'KRY' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6));

INSERT INTO dbo.DetailKaryawan
    (KaryawanID, FirstName, MiddleName, LastName, EmailAddress, Phone, BirthDate, BirthPlace, MaritalStatus, Gender, Other, HP)
SELECT
    'KRY' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6),
    CHOOSE(((a.n / 10) % 10) + 1, 'Budi', 'Siti', 'Agus', 'Dewi', 'Andi', 'Rina', 'Joko', 'Sri', 'Rizky', 'Putri'),
    CASE WHEN a.n % 3 = 0 THEN NULL ELSE CHOOSE((a.n % 5) + 1, 'Adi', 'Nur', 'Eka', 'Dwi', 'Tri') END,
    CHOOSE((a.n % 7) + 1, 'Santoso', 'Wijaya', 'Pratama', 'Lestari', 'Hidayat', 'Saputra', 'Kurniawan'),
    'kry' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6) + '@contoh.co.id',
    '021' + RIGHT('0000000' + CAST(a.n AS varchar(7)), 7),
    DATEADD(DAY, -(a.n % 9000), CAST('2002-12-31' AS datetime)),
    CHOOSE((a.n % 5) + 1, N'Jakarta', N'Bandung', N'Surabaya', N'Medan', N'Yogyakarta'),
    CHOOSE((a.n % 4) + 1, 'BK', 'K', 'K', 'CH'),
    CASE WHEN a.n % 2 = 0 THEN 'L' ELSE 'P' END,
    NULL,
    N'0812' + RIGHT(N'00000000' + CAST(a.n AS nvarchar(8)), 8)
FROM #Angka a
WHERE NOT EXISTS (SELECT 1 FROM dbo.DetailKaryawan d WHERE d.KaryawanID = 'KRY' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6));

INSERT INTO dbo.Anggota (AnggotaID, BranchID, KaryawanID, Plafond, isValid, void)
SELECT
    'AGT' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6),
    k.BranchID,
    k.KaryawanID,
    CHOOSE(((a.n / 10) % 4) + 1, N'PLF001', N'PLF002', N'PLF003', N'PLF004'),
    CASE WHEN a.n % 9 = 0 THEN 0 ELSE 1 END,
    CASE WHEN a.n % 23 = 0 THEN 1 ELSE 0 END
FROM #Angka a
INNER JOIN dbo.Karyawan k ON k.KaryawanID = 'KRY' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6)
WHERE a.n <= 3000
  AND NOT EXISTS (SELECT 1 FROM dbo.Anggota g WHERE g.AnggotaID = 'AGT' + RIGHT('000000' + CAST(a.n AS varchar(6)), 6));

COMMIT TRAN;

DROP TABLE #Angka;
GO

UPDATE STATISTICS dbo.Karyawan WITH FULLSCAN;
GO
