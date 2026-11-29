USE DB_TestDeveloper;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

SELECT KaryawanID, BranchID, Dept_ID, PositionID
FROM dbo.Karyawan
WHERE Isactive = 1
  AND BranchID = 'BR003';
GO
