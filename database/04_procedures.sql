USE DB_TestDeveloper;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.usp_TblMaritalStatus_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblMaritalStatus_GetList;
GO

CREATE PROCEDURE dbo.usp_TblMaritalStatus_GetList
    @MaritalStatusID varchar(10) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @MaritalStatusID = NULLIF(LTRIM(RTRIM(@MaritalStatusID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), '');

        SELECT MaritalStatusID, MaritalStatusDescription, ModifiedDate
        FROM dbo.TblMaritalStatus
        WHERE (@MaritalStatusID IS NULL OR MaritalStatusID = @MaritalStatusID)
          AND (@Search IS NULL
               OR MaritalStatusID LIKE '%' + @Search + '%'
               OR MaritalStatusDescription LIKE '%' + @Search + '%')
        ORDER BY MaritalStatusID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblMaritalStatus_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblMaritalStatus_Insert;
GO

CREATE PROCEDURE dbo.usp_TblMaritalStatus_Insert
    @MaritalStatusID varchar(10),
    @MaritalStatusDescription varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @MaritalStatusID = NULLIF(LTRIM(RTRIM(@MaritalStatusID)), '');
        SET @MaritalStatusDescription = NULLIF(LTRIM(RTRIM(@MaritalStatusDescription)), '');

        IF @MaritalStatusID IS NULL
            THROW 50005, N'ID status pernikahan wajib diisi.', 1;

        IF @MaritalStatusDescription IS NULL
            THROW 50005, N'Deskripsi status pernikahan wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.TblMaritalStatus WHERE MaritalStatusID = @MaritalStatusID)
            THROW 50002, N'ID status pernikahan sudah ada.', 1;

        INSERT INTO dbo.TblMaritalStatus (MaritalStatusID, MaritalStatusDescription)
        VALUES (@MaritalStatusID, @MaritalStatusDescription);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblMaritalStatus_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblMaritalStatus_Update;
GO

CREATE PROCEDURE dbo.usp_TblMaritalStatus_Update
    @MaritalStatusID varchar(10),
    @MaritalStatusDescription varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @MaritalStatusDescription = NULLIF(LTRIM(RTRIM(@MaritalStatusDescription)), '');

        IF NOT EXISTS (SELECT 1 FROM dbo.TblMaritalStatus WHERE MaritalStatusID = @MaritalStatusID)
            THROW 50003, N'Status pernikahan tidak ditemukan.', 1;

        IF @MaritalStatusDescription IS NULL
            THROW 50005, N'Deskripsi status pernikahan wajib diisi.', 1;

        UPDATE dbo.TblMaritalStatus
        SET MaritalStatusDescription = @MaritalStatusDescription,
            ModifiedDate = GETDATE()
        WHERE MaritalStatusID = @MaritalStatusID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblMaritalStatus_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblMaritalStatus_Delete;
GO

CREATE PROCEDURE dbo.usp_TblMaritalStatus_Delete
    @MaritalStatusID varchar(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TblMaritalStatus WHERE MaritalStatusID = @MaritalStatusID)
            THROW 50003, N'Status pernikahan tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE MaritalStatus = @MaritalStatusID)
            THROW 50004, N'Status pernikahan masih dipakai di data karyawan.', 1;

        DELETE FROM dbo.TblMaritalStatus
        WHERE MaritalStatusID = @MaritalStatusID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblGenderType_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblGenderType_GetList;
GO

CREATE PROCEDURE dbo.usp_TblGenderType_GetList
    @GenderTypeID varchar(10) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @GenderTypeID = NULLIF(LTRIM(RTRIM(@GenderTypeID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), '');

        SELECT GenderTypeID, GenderTypeDescription, ModifiedDate
        FROM dbo.TblGenderType
        WHERE (@GenderTypeID IS NULL OR GenderTypeID = @GenderTypeID)
          AND (@Search IS NULL
               OR GenderTypeID LIKE '%' + @Search + '%'
               OR GenderTypeDescription LIKE '%' + @Search + '%')
        ORDER BY GenderTypeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblGenderType_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblGenderType_Insert;
GO

CREATE PROCEDURE dbo.usp_TblGenderType_Insert
    @GenderTypeID varchar(10),
    @GenderTypeDescription varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @GenderTypeID = NULLIF(LTRIM(RTRIM(@GenderTypeID)), '');
        SET @GenderTypeDescription = NULLIF(LTRIM(RTRIM(@GenderTypeDescription)), '');

        IF @GenderTypeID IS NULL
            THROW 50005, N'ID gender wajib diisi.', 1;

        IF @GenderTypeDescription IS NULL
            THROW 50005, N'Deskripsi gender wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.TblGenderType WHERE GenderTypeID = @GenderTypeID)
            THROW 50002, N'ID gender sudah ada.', 1;

        INSERT INTO dbo.TblGenderType (GenderTypeID, GenderTypeDescription)
        VALUES (@GenderTypeID, @GenderTypeDescription);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblGenderType_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblGenderType_Update;
GO

CREATE PROCEDURE dbo.usp_TblGenderType_Update
    @GenderTypeID varchar(10),
    @GenderTypeDescription varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @GenderTypeDescription = NULLIF(LTRIM(RTRIM(@GenderTypeDescription)), '');

        IF NOT EXISTS (SELECT 1 FROM dbo.TblGenderType WHERE GenderTypeID = @GenderTypeID)
            THROW 50003, N'Gender tidak ditemukan.', 1;

        IF @GenderTypeDescription IS NULL
            THROW 50005, N'Deskripsi gender wajib diisi.', 1;

        UPDATE dbo.TblGenderType
        SET GenderTypeDescription = @GenderTypeDescription,
            ModifiedDate = GETDATE()
        WHERE GenderTypeID = @GenderTypeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblGenderType_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblGenderType_Delete;
GO

CREATE PROCEDURE dbo.usp_TblGenderType_Delete
    @GenderTypeID varchar(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TblGenderType WHERE GenderTypeID = @GenderTypeID)
            THROW 50003, N'Gender tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE Gender = @GenderTypeID)
            THROW 50004, N'Gender masih dipakai di data karyawan.', 1;

        DELETE FROM dbo.TblGenderType
        WHERE GenderTypeID = @GenderTypeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPosition_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPosition_GetList;
GO

CREATE PROCEDURE dbo.usp_TblPosition_GetList
    @PositionID nvarchar(16) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PositionID = NULLIF(LTRIM(RTRIM(@PositionID)), N'');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            RTRIM(PositionID) AS PositionID,
            RTRIM(PositionDescription) AS PositionDescription,
            ModifiedDate
        FROM dbo.TblPosition
        WHERE (@PositionID IS NULL OR PositionID = @PositionID)
          AND (@Search IS NULL
               OR PositionID LIKE N'%' + @Search + N'%'
               OR PositionDescription LIKE N'%' + @Search + N'%')
        ORDER BY PositionID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPosition_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPosition_Insert;
GO

CREATE PROCEDURE dbo.usp_TblPosition_Insert
    @PositionID nvarchar(16),
    @PositionDescription nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PositionID = NULLIF(LTRIM(RTRIM(@PositionID)), N'');
        SET @PositionDescription = NULLIF(LTRIM(RTRIM(@PositionDescription)), N'');

        IF @PositionID IS NULL
            THROW 50005, N'ID posisi wajib diisi.', 1;

        IF @PositionDescription IS NULL
            THROW 50005, N'Deskripsi posisi wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.TblPosition WHERE PositionID = @PositionID)
            THROW 50002, N'ID posisi sudah ada.', 1;

        INSERT INTO dbo.TblPosition (PositionID, PositionDescription)
        VALUES (@PositionID, @PositionDescription);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPosition_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPosition_Update;
GO

CREATE PROCEDURE dbo.usp_TblPosition_Update
    @PositionID nvarchar(16),
    @PositionDescription nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PositionDescription = NULLIF(LTRIM(RTRIM(@PositionDescription)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.TblPosition WHERE PositionID = @PositionID)
            THROW 50003, N'Posisi tidak ditemukan.', 1;

        IF @PositionDescription IS NULL
            THROW 50005, N'Deskripsi posisi wajib diisi.', 1;

        UPDATE dbo.TblPosition
        SET PositionDescription = @PositionDescription,
            ModifiedDate = GETDATE()
        WHERE PositionID = @PositionID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPosition_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPosition_Delete;
GO

CREATE PROCEDURE dbo.usp_TblPosition_Delete
    @PositionID nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TblPosition WHERE PositionID = @PositionID)
            THROW 50003, N'Posisi tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Karyawan WHERE PositionID = @PositionID)
            THROW 50004, N'Posisi masih dipakai oleh data karyawan.', 1;

        DELETE FROM dbo.TblPosition
        WHERE PositionID = @PositionID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblOffice_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblOffice_GetList;
GO

CREATE PROCEDURE dbo.usp_TblOffice_GetList
    @OfficeID nvarchar(8) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @OfficeID = NULLIF(LTRIM(RTRIM(@OfficeID)), N'');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            RTRIM(OfficeID) AS OfficeID,
            RTRIM(OfficeDescription) AS OfficeDescription,
            ModifiedDate
        FROM dbo.TblOffice
        WHERE (@OfficeID IS NULL OR OfficeID = @OfficeID)
          AND (@Search IS NULL
               OR OfficeID LIKE N'%' + @Search + N'%'
               OR OfficeDescription LIKE N'%' + @Search + N'%')
        ORDER BY OfficeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblOffice_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblOffice_Insert;
GO

CREATE PROCEDURE dbo.usp_TblOffice_Insert
    @OfficeID nvarchar(8),
    @OfficeDescription nvarchar(120)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @OfficeID = NULLIF(LTRIM(RTRIM(@OfficeID)), N'');
        SET @OfficeDescription = NULLIF(LTRIM(RTRIM(@OfficeDescription)), N'');

        IF @OfficeID IS NULL
            THROW 50005, N'ID kantor wajib diisi.', 1;

        IF @OfficeDescription IS NULL
            THROW 50005, N'Deskripsi kantor wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.TblOffice WHERE OfficeID = @OfficeID)
            THROW 50002, N'ID kantor sudah ada.', 1;

        INSERT INTO dbo.TblOffice (OfficeID, OfficeDescription)
        VALUES (@OfficeID, @OfficeDescription);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblOffice_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblOffice_Update;
GO

CREATE PROCEDURE dbo.usp_TblOffice_Update
    @OfficeID nvarchar(8),
    @OfficeDescription nvarchar(120)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @OfficeDescription = NULLIF(LTRIM(RTRIM(@OfficeDescription)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.TblOffice WHERE OfficeID = @OfficeID)
            THROW 50003, N'Kantor tidak ditemukan.', 1;

        IF @OfficeDescription IS NULL
            THROW 50005, N'Deskripsi kantor wajib diisi.', 1;

        UPDATE dbo.TblOffice
        SET OfficeDescription = @OfficeDescription,
            ModifiedDate = GETDATE()
        WHERE OfficeID = @OfficeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblOffice_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblOffice_Delete;
GO

CREATE PROCEDURE dbo.usp_TblOffice_Delete
    @OfficeID nvarchar(8)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TblOffice WHERE OfficeID = @OfficeID)
            THROW 50003, N'Kantor tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Karyawan WHERE OfficeID = @OfficeID)
            THROW 50004, N'Kantor masih dipakai oleh data karyawan.', 1;

        DELETE FROM dbo.TblOffice
        WHERE OfficeID = @OfficeID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Departments_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Departments_GetList;
GO

CREATE PROCEDURE dbo.usp_Departments_GetList
    @dept_id nvarchar(16) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @dept_id = NULLIF(LTRIM(RTRIM(@dept_id)), N'');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            RTRIM(d.dept_id) AS dept_id,
            RTRIM(d.dept_parentid) AS dept_parentid,
            RTRIM(d.dept_name) AS dept_name,
            RTRIM(p.dept_name) AS dept_parentname
        FROM dbo.Departments AS d
        LEFT JOIN dbo.Departments AS p ON p.dept_id = d.dept_parentid
        WHERE (@dept_id IS NULL OR d.dept_id = @dept_id)
          AND (@Search IS NULL
               OR d.dept_id LIKE N'%' + @Search + N'%'
               OR d.dept_name LIKE N'%' + @Search + N'%')
        ORDER BY d.dept_id;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Departments_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Departments_Insert;
GO

CREATE PROCEDURE dbo.usp_Departments_Insert
    @dept_id nvarchar(16),
    @dept_parentid nvarchar(16) = NULL,
    @dept_name nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @dept_id = NULLIF(LTRIM(RTRIM(@dept_id)), N'');
        SET @dept_parentid = NULLIF(LTRIM(RTRIM(@dept_parentid)), N'');
        SET @dept_name = NULLIF(LTRIM(RTRIM(@dept_name)), N'');

        IF @dept_id IS NULL
            THROW 50005, N'ID departemen wajib diisi.', 1;

        IF @dept_name IS NULL
            THROW 50005, N'Nama departemen wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_id)
            THROW 50002, N'ID departemen sudah ada.', 1;

        IF @dept_parentid = @dept_id
            THROW 50005, N'Departemen induk tidak boleh sama dengan departemen itu sendiri.', 1;

        IF @dept_parentid IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_parentid)
            THROW 50005, N'Departemen induk tidak ditemukan.', 1;

        INSERT INTO dbo.Departments (dept_id, dept_parentid, dept_name)
        VALUES (@dept_id, @dept_parentid, @dept_name);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Departments_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Departments_Update;
GO

CREATE PROCEDURE dbo.usp_Departments_Update
    @dept_id nvarchar(16),
    @dept_parentid nvarchar(16) = NULL,
    @dept_name nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        DECLARE @Ancestor nvarchar(16);
        DECLARE @Depth int = 0;

        SET @dept_parentid = NULLIF(LTRIM(RTRIM(@dept_parentid)), N'');
        SET @dept_name = NULLIF(LTRIM(RTRIM(@dept_name)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_id)
            THROW 50003, N'Departemen tidak ditemukan.', 1;

        IF @dept_name IS NULL
            THROW 50005, N'Nama departemen wajib diisi.', 1;

        IF @dept_parentid = @dept_id
            THROW 50005, N'Departemen induk tidak boleh sama dengan departemen itu sendiri.', 1;

        IF @dept_parentid IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_parentid)
            THROW 50005, N'Departemen induk tidak ditemukan.', 1;

        SET @Ancestor = @dept_parentid;

        WHILE @Ancestor IS NOT NULL AND @Depth < 100
        BEGIN
            IF @Ancestor = @dept_id
                THROW 50005, N'Departemen induk tidak boleh berasal dari sub-departemennya sendiri.', 1;

            SET @Ancestor = (SELECT dept_parentid FROM dbo.Departments WHERE dept_id = @Ancestor);
            SET @Depth = @Depth + 1;
        END;

        UPDATE dbo.Departments
        SET dept_parentid = @dept_parentid,
            dept_name = @dept_name
        WHERE dept_id = @dept_id;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Departments_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Departments_Delete;
GO

CREATE PROCEDURE dbo.usp_Departments_Delete
    @dept_id nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_id)
            THROW 50003, N'Departemen tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_parentid = @dept_id)
            THROW 50004, N'Departemen masih memiliki sub-departemen.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Karyawan WHERE Dept_ID = @dept_id)
            THROW 50004, N'Departemen masih dipakai oleh data karyawan.', 1;

        DELETE FROM dbo.Departments
        WHERE dept_id = @dept_id;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Departments_GetTree', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Departments_GetTree;
GO

CREATE PROCEDURE dbo.usp_Departments_GetTree
    @dept_id nvarchar(16) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        DECLARE @Level int = 1;
        DECLARE @Rows int;

        SET @dept_id = NULLIF(LTRIM(RTRIM(@dept_id)), N'');

        IF @dept_id IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @dept_id)
            THROW 50003, N'Departemen tidak ditemukan.', 1;

        IF OBJECT_ID('tempdb..#Tree') IS NOT NULL
            DROP TABLE #Tree;

        CREATE TABLE #Tree
        (
            dept_id       nchar(16)      NOT NULL PRIMARY KEY,
            dept_parentid nchar(16)      NULL,
            dept_name     nchar(100)     NOT NULL,
            [Level]       int            NOT NULL,
            [Path]        nvarchar(4000) NOT NULL
        );

        INSERT INTO #Tree (dept_id, dept_parentid, dept_name, [Level], [Path])
        SELECT dept_id, dept_parentid, dept_name, @Level, RTRIM(dept_name)
        FROM dbo.Departments
        WHERE (@dept_id IS NULL AND dept_parentid IS NULL)
           OR dept_id = @dept_id;

        SET @Rows = @@ROWCOUNT;

        WHILE @Rows > 0 AND @Level < 100
        BEGIN
            SET @Level = @Level + 1;

            INSERT INTO #Tree (dept_id, dept_parentid, dept_name, [Level], [Path])
            SELECT d.dept_id, d.dept_parentid, d.dept_name, @Level, t.[Path] + N' > ' + RTRIM(d.dept_name)
            FROM dbo.Departments AS d
            INNER JOIN #Tree AS t ON t.dept_id = d.dept_parentid
            WHERE t.[Level] = @Level - 1
              AND NOT EXISTS (SELECT 1 FROM #Tree AS x WHERE x.dept_id = d.dept_id);

            SET @Rows = @@ROWCOUNT;
        END;

        SELECT
            RTRIM(dept_id) AS dept_id,
            RTRIM(dept_parentid) AS dept_parentid,
            RTRIM(dept_name) AS dept_name,
            [Level],
            [Path]
        FROM #Tree
        ORDER BY [Path];

        DROP TABLE #Tree;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPlafond_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPlafond_GetList;
GO

CREATE PROCEDURE dbo.usp_TblPlafond_GetList
    @PlafondID nvarchar(16) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PlafondID = NULLIF(LTRIM(RTRIM(@PlafondID)), N'');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            RTRIM(PlafondID) AS PlafondID,
            Amount,
            RTRIM(PlafondDescription) AS PlafondDescription,
            ModifiedDate
        FROM dbo.TblPlafond
        WHERE (@PlafondID IS NULL OR PlafondID = @PlafondID)
          AND (@Search IS NULL
               OR PlafondID LIKE N'%' + @Search + N'%'
               OR PlafondDescription LIKE N'%' + @Search + N'%')
        ORDER BY PlafondID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPlafond_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPlafond_Insert;
GO

CREATE PROCEDURE dbo.usp_TblPlafond_Insert
    @PlafondID nvarchar(16),
    @Amount money,
    @PlafondDescription nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PlafondID = NULLIF(LTRIM(RTRIM(@PlafondID)), N'');
        SET @PlafondDescription = NULLIF(LTRIM(RTRIM(@PlafondDescription)), N'');

        IF @PlafondID IS NULL
            THROW 50005, N'ID plafond wajib diisi.', 1;

        IF @Amount IS NULL
            THROW 50005, N'Amount wajib diisi.', 1;

        IF @Amount < 0
            THROW 50005, N'Amount tidak boleh negatif.', 1;

        IF @PlafondDescription IS NULL
            THROW 50005, N'Deskripsi plafond wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.TblPlafond WHERE PlafondID = @PlafondID)
            THROW 50002, N'ID plafond sudah ada.', 1;

        INSERT INTO dbo.TblPlafond (PlafondID, Amount, PlafondDescription)
        VALUES (@PlafondID, @Amount, @PlafondDescription);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPlafond_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPlafond_Update;
GO

CREATE PROCEDURE dbo.usp_TblPlafond_Update
    @PlafondID nvarchar(16),
    @Amount money,
    @PlafondDescription nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @PlafondDescription = NULLIF(LTRIM(RTRIM(@PlafondDescription)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.TblPlafond WHERE PlafondID = @PlafondID)
            THROW 50003, N'Plafond tidak ditemukan.', 1;

        IF @Amount IS NULL
            THROW 50005, N'Amount wajib diisi.', 1;

        IF @Amount < 0
            THROW 50005, N'Amount tidak boleh negatif.', 1;

        IF @PlafondDescription IS NULL
            THROW 50005, N'Deskripsi plafond wajib diisi.', 1;

        UPDATE dbo.TblPlafond
        SET Amount = @Amount,
            PlafondDescription = @PlafondDescription,
            ModifiedDate = GETDATE()
        WHERE PlafondID = @PlafondID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_TblPlafond_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_TblPlafond_Delete;
GO

CREATE PROCEDURE dbo.usp_TblPlafond_Delete
    @PlafondID nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TblPlafond WHERE PlafondID = @PlafondID)
            THROW 50003, N'Plafond tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Anggota WHERE Plafond = @PlafondID)
            THROW 50004, N'Plafond masih dipakai oleh data anggota.', 1;

        DELETE FROM dbo.TblPlafond
        WHERE PlafondID = @PlafondID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Branch_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Branch_GetList;
GO

CREATE PROCEDURE dbo.usp_Branch_GetList
    @BranchID varchar(10) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT BranchID, BranchFullName, BranchAddress, ModifiedDate
        FROM dbo.Branch
        WHERE (@BranchID IS NULL OR BranchID = @BranchID)
          AND (@Search IS NULL
               OR BranchID LIKE '%' + @Search + '%'
               OR BranchFullName LIKE '%' + @Search + '%'
               OR BranchAddress LIKE '%' + @Search + '%')
        ORDER BY BranchID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Branch_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Branch_Insert;
GO

CREATE PROCEDURE dbo.usp_Branch_Insert
    @BranchID varchar(10),
    @BranchFullName varchar(100),
    @BranchAddress varchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @BranchFullName = NULLIF(LTRIM(RTRIM(@BranchFullName)), '');
        SET @BranchAddress = NULLIF(LTRIM(RTRIM(@BranchAddress)), '');

        IF @BranchID IS NULL
            THROW 50005, N'ID cabang wajib diisi.', 1;

        IF @BranchFullName IS NULL
            THROW 50005, N'Nama cabang wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50002, N'ID cabang sudah ada.', 1;

        INSERT INTO dbo.Branch (BranchID, BranchFullName, BranchAddress)
        VALUES (@BranchID, @BranchFullName, @BranchAddress);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Branch_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Branch_Update;
GO

CREATE PROCEDURE dbo.usp_Branch_Update
    @BranchID varchar(10),
    @BranchFullName varchar(100),
    @BranchAddress varchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchFullName = NULLIF(LTRIM(RTRIM(@BranchFullName)), '');
        SET @BranchAddress = NULLIF(LTRIM(RTRIM(@BranchAddress)), '');

        IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50003, N'Cabang tidak ditemukan.', 1;

        IF @BranchFullName IS NULL
            THROW 50005, N'Nama cabang wajib diisi.', 1;

        UPDATE dbo.Branch
        SET BranchFullName = @BranchFullName,
            BranchAddress = @BranchAddress,
            ModifiedDate = GETDATE()
        WHERE BranchID = @BranchID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Branch_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Branch_Delete;
GO

CREATE PROCEDURE dbo.usp_Branch_Delete
    @BranchID varchar(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50003, N'Cabang tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Karyawan WHERE BranchID = @BranchID)
            THROW 50004, N'Cabang masih dipakai oleh data karyawan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Anggota WHERE BranchID = @BranchID)
            THROW 50004, N'Cabang masih dipakai oleh data anggota.', 1;

        DELETE FROM dbo.Branch
        WHERE BranchID = @BranchID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_Validate', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_Validate;
GO

CREATE PROCEDURE dbo.usp_Karyawan_Validate
    @BranchID varchar(10),
    @Dept_ID nvarchar(16),
    @OfficeID nvarchar(8),
    @PositionID nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @BranchID IS NULL
            THROW 50005, N'Cabang wajib diisi.', 1;

        IF @Dept_ID IS NULL
            THROW 50005, N'Departemen wajib diisi.', 1;

        IF @OfficeID IS NULL
            THROW 50005, N'Kantor wajib diisi.', 1;

        IF @PositionID IS NULL
            THROW 50005, N'Posisi wajib diisi.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50005, N'Cabang tidak ditemukan.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE dept_id = @Dept_ID)
            THROW 50005, N'Departemen tidak ditemukan.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.TblOffice WHERE OfficeID = @OfficeID)
            THROW 50005, N'Kantor tidak ditemukan.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.TblPosition WHERE PositionID = @PositionID)
            THROW 50005, N'Posisi tidak ditemukan.', 1;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_GetList;
GO

CREATE PROCEDURE dbo.usp_Karyawan_GetList
    @KaryawanID varchar(10) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            k.KaryawanID,
            k.BranchID,
            b.BranchFullName,
            k.Isactive,
            RTRIM(k.Dept_ID) AS Dept_ID,
            RTRIM(dp.dept_name) AS dept_name,
            RTRIM(k.OfficeID) AS OfficeID,
            RTRIM(o.OfficeDescription) AS OfficeDescription,
            RTRIM(k.PositionID) AS PositionID,
            RTRIM(p.PositionDescription) AS PositionDescription,
            d.FirstName,
            d.MiddleName,
            d.LastName,
            n.NamaLengkap,
            d.EmailAddress,
            d.Phone,
            d.BirthDate,
            RTRIM(d.BirthPlace) AS BirthPlace,
            d.MaritalStatus,
            m.MaritalStatusDescription,
            d.Gender,
            g.GenderTypeDescription,
            RTRIM(d.Other) AS Other,
            RTRIM(d.HP) AS HP,
            d.ModifiedDate
        FROM dbo.Karyawan AS k
        INNER JOIN dbo.Branch AS b ON b.BranchID = k.BranchID
        INNER JOIN dbo.Departments AS dp ON dp.dept_id = k.Dept_ID
        INNER JOIN dbo.TblOffice AS o ON o.OfficeID = k.OfficeID
        INNER JOIN dbo.TblPosition AS p ON p.PositionID = k.PositionID
        LEFT JOIN dbo.DetailKaryawan AS d ON d.KaryawanID = k.KaryawanID
        LEFT JOIN dbo.TblMaritalStatus AS m ON m.MaritalStatusID = d.MaritalStatus
        LEFT JOIN dbo.TblGenderType AS g ON g.GenderTypeID = d.Gender
        CROSS APPLY (
            SELECT CONCAT(
                LTRIM(RTRIM(d.FirstName)),
                CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
                CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
            ) AS NamaLengkap
        ) AS n
        WHERE (@KaryawanID IS NULL OR k.KaryawanID = @KaryawanID)
          AND (@Search IS NULL
               OR k.KaryawanID LIKE '%' + @Search + '%'
               OR n.NamaLengkap LIKE '%' + @Search + '%'
               OR d.EmailAddress LIKE '%' + @Search + '%')
        ORDER BY k.KaryawanID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_GetPaged', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_GetPaged;
GO

CREATE PROCEDURE dbo.usp_Karyawan_GetPaged
    @Search nvarchar(100) = NULL,
    @BranchID varchar(10) = NULL,
    @IsActive bit = NULL,
    @PageNo int = 1,
    @PageSize int = 10,
    @TotalRows int = 0 OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');

        IF @PageNo IS NULL OR @PageNo < 1
            THROW 50005, N'Nomor halaman minimal 1.', 1;

        IF @PageSize IS NULL OR @PageSize < 1 OR @PageSize > 100
            THROW 50005, N'Ukuran halaman harus antara 1 sampai 100.', 1;

        IF OBJECT_ID('tempdb..#Filtered') IS NOT NULL
            DROP TABLE #Filtered;

        SELECT
            k.KaryawanID,
            n.NamaLengkap,
            d.EmailAddress,
            RTRIM(d.HP) AS HP,
            k.BranchID,
            b.BranchFullName,
            RTRIM(k.Dept_ID) AS Dept_ID,
            RTRIM(dp.dept_name) AS dept_name,
            RTRIM(k.OfficeID) AS OfficeID,
            RTRIM(o.OfficeDescription) AS OfficeDescription,
            RTRIM(k.PositionID) AS PositionID,
            RTRIM(p.PositionDescription) AS PositionDescription,
            k.Isactive,
            CASE WHEN k.Isactive = 1 THEN 'Aktif' ELSE 'Nonaktif' END AS Status
        INTO #Filtered
        FROM dbo.Karyawan AS k
        INNER JOIN dbo.Branch AS b ON b.BranchID = k.BranchID
        INNER JOIN dbo.Departments AS dp ON dp.dept_id = k.Dept_ID
        INNER JOIN dbo.TblOffice AS o ON o.OfficeID = k.OfficeID
        INNER JOIN dbo.TblPosition AS p ON p.PositionID = k.PositionID
        LEFT JOIN dbo.DetailKaryawan AS d ON d.KaryawanID = k.KaryawanID
        CROSS APPLY (
            SELECT CONCAT(
                LTRIM(RTRIM(d.FirstName)),
                CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
                CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
            ) AS NamaLengkap
        ) AS n
        WHERE (@BranchID IS NULL OR k.BranchID = @BranchID)
          AND (@IsActive IS NULL OR k.Isactive = @IsActive)
          AND (@Search IS NULL
               OR k.KaryawanID LIKE '%' + @Search + '%'
               OR n.NamaLengkap LIKE '%' + @Search + '%'
               OR d.EmailAddress LIKE '%' + @Search + '%')
        OPTION (RECOMPILE);

        SELECT @TotalRows = COUNT(*) FROM #Filtered;

        SELECT
            KaryawanID,
            NamaLengkap,
            EmailAddress,
            HP,
            BranchID,
            BranchFullName,
            Dept_ID,
            dept_name,
            OfficeID,
            OfficeDescription,
            PositionID,
            PositionDescription,
            Isactive,
            Status
        FROM #Filtered
        ORDER BY KaryawanID
        OFFSET (@PageNo - 1) * @PageSize ROWS
        FETCH NEXT @PageSize ROWS ONLY;

        DROP TABLE #Filtered;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_Insert;
GO

CREATE PROCEDURE dbo.usp_Karyawan_Insert
    @KaryawanID varchar(10),
    @BranchID varchar(10),
    @Isactive bit = 1,
    @Dept_ID nvarchar(16),
    @OfficeID nvarchar(8),
    @PositionID nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @Dept_ID = NULLIF(LTRIM(RTRIM(@Dept_ID)), N'');
        SET @OfficeID = NULLIF(LTRIM(RTRIM(@OfficeID)), N'');
        SET @PositionID = NULLIF(LTRIM(RTRIM(@PositionID)), N'');

        IF @KaryawanID IS NULL
            THROW 50005, N'ID karyawan wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID)
            THROW 50002, N'ID karyawan sudah ada.', 1;

        EXEC dbo.usp_Karyawan_Validate
            @BranchID = @BranchID,
            @Dept_ID = @Dept_ID,
            @OfficeID = @OfficeID,
            @PositionID = @PositionID;

        INSERT INTO dbo.Karyawan (KaryawanID, BranchID, Isactive, Dept_ID, OfficeID, PositionID)
        VALUES (@KaryawanID, @BranchID, ISNULL(@Isactive, 1), @Dept_ID, @OfficeID, @PositionID);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_Update;
GO

CREATE PROCEDURE dbo.usp_Karyawan_Update
    @KaryawanID varchar(10),
    @BranchID varchar(10),
    @Isactive bit = NULL,
    @Dept_ID nvarchar(16),
    @OfficeID nvarchar(8),
    @PositionID nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @Dept_ID = NULLIF(LTRIM(RTRIM(@Dept_ID)), N'');
        SET @OfficeID = NULLIF(LTRIM(RTRIM(@OfficeID)), N'');
        SET @PositionID = NULLIF(LTRIM(RTRIM(@PositionID)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID)
            THROW 50003, N'Karyawan tidak ditemukan.', 1;

        EXEC dbo.usp_Karyawan_Validate
            @BranchID = @BranchID,
            @Dept_ID = @Dept_ID,
            @OfficeID = @OfficeID,
            @PositionID = @PositionID;

        UPDATE dbo.Karyawan
        SET BranchID = @BranchID,
            Isactive = ISNULL(@Isactive, Isactive),
            Dept_ID = @Dept_ID,
            OfficeID = @OfficeID,
            PositionID = @PositionID
        WHERE KaryawanID = @KaryawanID;

        UPDATE dbo.DetailKaryawan
        SET ModifiedDate = GETDATE()
        WHERE KaryawanID = @KaryawanID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_Delete;
GO

CREATE PROCEDURE dbo.usp_Karyawan_Delete
    @KaryawanID varchar(10)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID)
            THROW 50003, N'Karyawan tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Anggota WHERE KaryawanID = @KaryawanID)
            THROW 50001, N'Karyawan tidak bisa dihapus karena masih terdaftar di data anggota.', 1;

        BEGIN TRAN;

        DELETE FROM dbo.DetailKaryawan
        WHERE KaryawanID = @KaryawanID;

        DELETE FROM dbo.Karyawan
        WHERE KaryawanID = @KaryawanID;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN;

        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_DetailKaryawan_Validate', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_DetailKaryawan_Validate;
GO

CREATE PROCEDURE dbo.usp_DetailKaryawan_Validate
    @KaryawanID varchar(10),
    @FirstName varchar(50),
    @EmailAddress varchar(50),
    @BirthDate datetime,
    @MaritalStatus varchar(10),
    @Gender varchar(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @FirstName IS NULL
            THROW 50005, N'Nama depan wajib diisi.', 1;

        IF @EmailAddress IS NOT NULL AND @EmailAddress NOT LIKE '%_@_%._%'
            THROW 50005, N'Format email tidak valid.', 1;

        IF @EmailAddress IS NOT NULL
           AND EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE EmailAddress = @EmailAddress AND KaryawanID <> @KaryawanID)
            THROW 50002, N'Email sudah dipakai karyawan lain.', 1;

        IF @BirthDate IS NOT NULL AND @BirthDate > GETDATE()
            THROW 50005, N'Tanggal lahir tidak boleh melebihi hari ini.', 1;

        IF @MaritalStatus IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.TblMaritalStatus WHERE MaritalStatusID = @MaritalStatus)
            THROW 50005, N'Status pernikahan tidak ditemukan.', 1;

        IF @Gender IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.TblGenderType WHERE GenderTypeID = @Gender)
            THROW 50005, N'Gender tidak ditemukan.', 1;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_DetailKaryawan_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_DetailKaryawan_GetList;
GO

CREATE PROCEDURE dbo.usp_DetailKaryawan_GetList
    @KaryawanID varchar(10) = NULL,
    @Search nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            d.KaryawanID,
            d.FirstName,
            d.MiddleName,
            d.LastName,
            n.NamaLengkap,
            d.EmailAddress,
            d.Phone,
            d.BirthDate,
            RTRIM(d.BirthPlace) AS BirthPlace,
            d.MaritalStatus,
            m.MaritalStatusDescription,
            d.Gender,
            g.GenderTypeDescription,
            RTRIM(d.Other) AS Other,
            RTRIM(d.HP) AS HP,
            d.ModifiedDate
        FROM dbo.DetailKaryawan AS d
        LEFT JOIN dbo.TblMaritalStatus AS m ON m.MaritalStatusID = d.MaritalStatus
        LEFT JOIN dbo.TblGenderType AS g ON g.GenderTypeID = d.Gender
        CROSS APPLY (
            SELECT CONCAT(
                LTRIM(RTRIM(d.FirstName)),
                CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
                CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
            ) AS NamaLengkap
        ) AS n
        WHERE (@KaryawanID IS NULL OR d.KaryawanID = @KaryawanID)
          AND (@Search IS NULL
               OR d.KaryawanID LIKE '%' + @Search + '%'
               OR n.NamaLengkap LIKE '%' + @Search + '%'
               OR d.EmailAddress LIKE '%' + @Search + '%')
        ORDER BY d.KaryawanID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_DetailKaryawan_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_DetailKaryawan_Insert;
GO

CREATE PROCEDURE dbo.usp_DetailKaryawan_Insert
    @KaryawanID varchar(10),
    @FirstName varchar(50),
    @MiddleName varchar(50) = NULL,
    @LastName varchar(50) = NULL,
    @EmailAddress varchar(50) = NULL,
    @Phone varchar(50) = NULL,
    @BirthDate datetime = NULL,
    @BirthPlace nvarchar(200) = NULL,
    @MaritalStatus varchar(10) = NULL,
    @Gender varchar(10) = NULL,
    @Other nvarchar(60) = NULL,
    @HP nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @FirstName = NULLIF(LTRIM(RTRIM(@FirstName)), '');
        SET @MiddleName = NULLIF(LTRIM(RTRIM(@MiddleName)), '');
        SET @LastName = NULLIF(LTRIM(RTRIM(@LastName)), '');
        SET @EmailAddress = NULLIF(LTRIM(RTRIM(@EmailAddress)), '');
        SET @Phone = NULLIF(LTRIM(RTRIM(@Phone)), '');
        SET @BirthPlace = NULLIF(LTRIM(RTRIM(@BirthPlace)), N'');
        SET @MaritalStatus = NULLIF(LTRIM(RTRIM(@MaritalStatus)), '');
        SET @Gender = NULLIF(LTRIM(RTRIM(@Gender)), '');
        SET @Other = NULLIF(LTRIM(RTRIM(@Other)), N'');
        SET @HP = NULLIF(LTRIM(RTRIM(@HP)), N'');

        IF @KaryawanID IS NULL
            THROW 50005, N'ID karyawan wajib diisi.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID)
            THROW 50005, N'Karyawan tidak ditemukan.', 1;

        IF EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE KaryawanID = @KaryawanID)
            THROW 50002, N'Detail karyawan sudah ada.', 1;

        EXEC dbo.usp_DetailKaryawan_Validate
            @KaryawanID = @KaryawanID,
            @FirstName = @FirstName,
            @EmailAddress = @EmailAddress,
            @BirthDate = @BirthDate,
            @MaritalStatus = @MaritalStatus,
            @Gender = @Gender;

        INSERT INTO dbo.DetailKaryawan
            (KaryawanID, FirstName, MiddleName, LastName, EmailAddress, Phone,
             BirthDate, BirthPlace, MaritalStatus, Gender, Other, HP)
        VALUES
            (@KaryawanID, @FirstName, @MiddleName, @LastName, @EmailAddress, @Phone,
             @BirthDate, @BirthPlace, @MaritalStatus, @Gender, @Other, @HP);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_DetailKaryawan_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_DetailKaryawan_Update;
GO

CREATE PROCEDURE dbo.usp_DetailKaryawan_Update
    @KaryawanID varchar(10),
    @FirstName varchar(50),
    @MiddleName varchar(50) = NULL,
    @LastName varchar(50) = NULL,
    @EmailAddress varchar(50) = NULL,
    @Phone varchar(50) = NULL,
    @BirthDate datetime = NULL,
    @BirthPlace nvarchar(200) = NULL,
    @MaritalStatus varchar(10) = NULL,
    @Gender varchar(10) = NULL,
    @Other nvarchar(60) = NULL,
    @HP nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @FirstName = NULLIF(LTRIM(RTRIM(@FirstName)), '');
        SET @MiddleName = NULLIF(LTRIM(RTRIM(@MiddleName)), '');
        SET @LastName = NULLIF(LTRIM(RTRIM(@LastName)), '');
        SET @EmailAddress = NULLIF(LTRIM(RTRIM(@EmailAddress)), '');
        SET @Phone = NULLIF(LTRIM(RTRIM(@Phone)), '');
        SET @BirthPlace = NULLIF(LTRIM(RTRIM(@BirthPlace)), N'');
        SET @MaritalStatus = NULLIF(LTRIM(RTRIM(@MaritalStatus)), '');
        SET @Gender = NULLIF(LTRIM(RTRIM(@Gender)), '');
        SET @Other = NULLIF(LTRIM(RTRIM(@Other)), N'');
        SET @HP = NULLIF(LTRIM(RTRIM(@HP)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE KaryawanID = @KaryawanID)
            THROW 50003, N'Detail karyawan tidak ditemukan.', 1;

        EXEC dbo.usp_DetailKaryawan_Validate
            @KaryawanID = @KaryawanID,
            @FirstName = @FirstName,
            @EmailAddress = @EmailAddress,
            @BirthDate = @BirthDate,
            @MaritalStatus = @MaritalStatus,
            @Gender = @Gender;

        UPDATE dbo.DetailKaryawan
        SET FirstName = @FirstName,
            MiddleName = @MiddleName,
            LastName = @LastName,
            EmailAddress = @EmailAddress,
            Phone = @Phone,
            BirthDate = @BirthDate,
            BirthPlace = @BirthPlace,
            MaritalStatus = @MaritalStatus,
            Gender = @Gender,
            Other = @Other,
            HP = @HP,
            ModifiedDate = GETDATE()
        WHERE KaryawanID = @KaryawanID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_DetailKaryawan_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_DetailKaryawan_Delete;
GO

CREATE PROCEDURE dbo.usp_DetailKaryawan_Delete
    @KaryawanID varchar(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE KaryawanID = @KaryawanID)
            THROW 50003, N'Detail karyawan tidak ditemukan.', 1;

        DELETE FROM dbo.DetailKaryawan
        WHERE KaryawanID = @KaryawanID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Karyawan_Save', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Karyawan_Save;
GO

CREATE PROCEDURE dbo.usp_Karyawan_Save
    @IsNew bit = NULL,
    @KaryawanID varchar(10),
    @BranchID varchar(10),
    @Isactive bit = 1,
    @Dept_ID nvarchar(16),
    @OfficeID nvarchar(8),
    @PositionID nvarchar(16),
    @FirstName varchar(50),
    @MiddleName varchar(50) = NULL,
    @LastName varchar(50) = NULL,
    @EmailAddress varchar(50) = NULL,
    @Phone varchar(50) = NULL,
    @BirthDate datetime = NULL,
    @BirthPlace nvarchar(200) = NULL,
    @MaritalStatus varchar(10) = NULL,
    @Gender varchar(10) = NULL,
    @Other nvarchar(60) = NULL,
    @HP nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        DECLARE @Exists bit;

        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');

        IF @KaryawanID IS NULL
            THROW 50005, N'ID karyawan wajib diisi.', 1;

        SET @Exists = CASE WHEN EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID) THEN 1 ELSE 0 END;

        IF @IsNew IS NULL
            SET @IsNew = CASE WHEN @Exists = 1 THEN 0 ELSE 1 END;

        IF @IsNew = 1 AND @Exists = 1
            THROW 50002, N'ID karyawan sudah ada.', 1;

        IF @IsNew = 0 AND @Exists = 0
            THROW 50003, N'Karyawan tidak ditemukan.', 1;

        BEGIN TRAN;

        IF @IsNew = 1
        BEGIN
            EXEC dbo.usp_Karyawan_Insert
                @KaryawanID = @KaryawanID,
                @BranchID = @BranchID,
                @Isactive = @Isactive,
                @Dept_ID = @Dept_ID,
                @OfficeID = @OfficeID,
                @PositionID = @PositionID;
        END
        ELSE
        BEGIN
            EXEC dbo.usp_Karyawan_Update
                @KaryawanID = @KaryawanID,
                @BranchID = @BranchID,
                @Isactive = @Isactive,
                @Dept_ID = @Dept_ID,
                @OfficeID = @OfficeID,
                @PositionID = @PositionID;
        END;

        IF EXISTS (SELECT 1 FROM dbo.DetailKaryawan WHERE KaryawanID = @KaryawanID)
        BEGIN
            EXEC dbo.usp_DetailKaryawan_Update
                @KaryawanID = @KaryawanID,
                @FirstName = @FirstName,
                @MiddleName = @MiddleName,
                @LastName = @LastName,
                @EmailAddress = @EmailAddress,
                @Phone = @Phone,
                @BirthDate = @BirthDate,
                @BirthPlace = @BirthPlace,
                @MaritalStatus = @MaritalStatus,
                @Gender = @Gender,
                @Other = @Other,
                @HP = @HP;
        END
        ELSE
        BEGIN
            EXEC dbo.usp_DetailKaryawan_Insert
                @KaryawanID = @KaryawanID,
                @FirstName = @FirstName,
                @MiddleName = @MiddleName,
                @LastName = @LastName,
                @EmailAddress = @EmailAddress,
                @Phone = @Phone,
                @BirthDate = @BirthDate,
                @BirthPlace = @BirthPlace,
                @MaritalStatus = @MaritalStatus,
                @Gender = @Gender,
                @Other = @Other,
                @HP = @HP;
        END;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN;

        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Anggota_Validate', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Anggota_Validate;
GO

CREATE PROCEDURE dbo.usp_Anggota_Validate
    @BranchID varchar(10),
    @KaryawanID varchar(10),
    @Plafond nvarchar(16)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @BranchID IS NULL
            THROW 50005, N'Cabang wajib diisi.', 1;

        IF @KaryawanID IS NULL
            THROW 50005, N'Karyawan wajib diisi.', 1;

        IF @Plafond IS NULL
            THROW 50005, N'Plafond wajib diisi.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50005, N'Cabang tidak ditemukan.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Karyawan WHERE KaryawanID = @KaryawanID)
            THROW 50005, N'Karyawan tidak ditemukan.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.TblPlafond WHERE PlafondID = @Plafond)
            THROW 50005, N'Plafond tidak ditemukan.', 1;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Anggota_GetList', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Anggota_GetList;
GO

CREATE PROCEDURE dbo.usp_Anggota_GetList
    @AnggotaID varchar(20) = NULL,
    @Search nvarchar(100) = NULL,
    @IncludeVoid bit = 0
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @AnggotaID = NULLIF(LTRIM(RTRIM(@AnggotaID)), '');
        SET @Search = NULLIF(LTRIM(RTRIM(@Search)), N'');

        SELECT
            a.AnggotaID,
            a.BranchID,
            b.BranchFullName,
            a.KaryawanID,
            n.NamaLengkap,
            RTRIM(a.Plafond) AS Plafond,
            RTRIM(pl.PlafondDescription) AS PlafondDescription,
            pl.Amount,
            a.isValid,
            a.void,
            a.ModifiedDate
        FROM dbo.Anggota AS a
        INNER JOIN dbo.Branch AS b ON b.BranchID = a.BranchID
        INNER JOIN dbo.TblPlafond AS pl ON pl.PlafondID = a.Plafond
        LEFT JOIN dbo.DetailKaryawan AS d ON d.KaryawanID = a.KaryawanID
        CROSS APPLY (
            SELECT CONCAT(
                LTRIM(RTRIM(d.FirstName)),
                CASE WHEN LTRIM(RTRIM(ISNULL(d.MiddleName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.MiddleName)) ELSE '' END,
                CASE WHEN LTRIM(RTRIM(ISNULL(d.LastName, ''))) <> '' THEN ' ' + LTRIM(RTRIM(d.LastName)) ELSE '' END
            ) AS NamaLengkap
        ) AS n
        WHERE (@AnggotaID IS NULL OR a.AnggotaID = @AnggotaID)
          AND (ISNULL(@IncludeVoid, 0) = 1 OR a.void = 0)
          AND (@Search IS NULL
               OR a.AnggotaID LIKE '%' + @Search + '%'
               OR a.KaryawanID LIKE '%' + @Search + '%'
               OR n.NamaLengkap LIKE '%' + @Search + '%')
        ORDER BY a.AnggotaID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Anggota_Insert', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Anggota_Insert;
GO

CREATE PROCEDURE dbo.usp_Anggota_Insert
    @AnggotaID varchar(20),
    @BranchID varchar(10),
    @KaryawanID varchar(10),
    @Plafond nvarchar(16),
    @isValid bit = 0
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @AnggotaID = NULLIF(LTRIM(RTRIM(@AnggotaID)), '');
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @Plafond = NULLIF(LTRIM(RTRIM(@Plafond)), N'');

        IF @AnggotaID IS NULL
            THROW 50005, N'ID anggota wajib diisi.', 1;

        IF EXISTS (SELECT 1 FROM dbo.Anggota WHERE AnggotaID = @AnggotaID)
            THROW 50002, N'ID anggota sudah ada.', 1;

        EXEC dbo.usp_Anggota_Validate
            @BranchID = @BranchID,
            @KaryawanID = @KaryawanID,
            @Plafond = @Plafond;

        INSERT INTO dbo.Anggota (AnggotaID, BranchID, KaryawanID, Plafond, isValid)
        VALUES (@AnggotaID, @BranchID, @KaryawanID, @Plafond, ISNULL(@isValid, 0));
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Anggota_Update', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Anggota_Update;
GO

CREATE PROCEDURE dbo.usp_Anggota_Update
    @AnggotaID varchar(20),
    @BranchID varchar(10),
    @KaryawanID varchar(10),
    @Plafond nvarchar(16),
    @isValid bit = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');
        SET @KaryawanID = NULLIF(LTRIM(RTRIM(@KaryawanID)), '');
        SET @Plafond = NULLIF(LTRIM(RTRIM(@Plafond)), N'');

        IF NOT EXISTS (SELECT 1 FROM dbo.Anggota WHERE AnggotaID = @AnggotaID AND void = 0)
            THROW 50003, N'Anggota tidak ditemukan atau sudah dihapus.', 1;

        EXEC dbo.usp_Anggota_Validate
            @BranchID = @BranchID,
            @KaryawanID = @KaryawanID,
            @Plafond = @Plafond;

        UPDATE dbo.Anggota
        SET BranchID = @BranchID,
            KaryawanID = @KaryawanID,
            Plafond = @Plafond,
            isValid = ISNULL(@isValid, isValid),
            ModifiedDate = GETDATE()
        WHERE AnggotaID = @AnggotaID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Anggota_Delete', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Anggota_Delete;
GO

CREATE PROCEDURE dbo.usp_Anggota_Delete
    @AnggotaID varchar(20)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Anggota WHERE AnggotaID = @AnggotaID AND void = 0)
            THROW 50003, N'Anggota tidak ditemukan atau sudah dihapus.', 1;

        UPDATE dbo.Anggota
        SET void = 1,
            ModifiedDate = GETDATE()
        WHERE AnggotaID = @AnggotaID;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

IF OBJECT_ID(N'dbo.usp_Laporan_PlafondPerCabang', N'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_Laporan_PlafondPerCabang;
GO

CREATE PROCEDURE dbo.usp_Laporan_PlafondPerCabang
    @BranchID varchar(10) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SET @BranchID = NULLIF(LTRIM(RTRIM(@BranchID)), '');

        IF @BranchID IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE BranchID = @BranchID)
            THROW 50003, N'Cabang tidak ditemukan.', 1;

        IF OBJECT_ID('tempdb..#Step1') IS NOT NULL
            DROP TABLE #Step1;

        IF OBJECT_ID('tempdb..#Step2') IS NOT NULL
            DROP TABLE #Step2;

        SELECT
            a.BranchID,
            k.PositionID,
            pl.Amount
        INTO #Step1
        FROM dbo.Anggota AS a
        INNER JOIN dbo.Karyawan AS k ON k.KaryawanID = a.KaryawanID
        INNER JOIN dbo.TblPlafond AS pl ON pl.PlafondID = a.Plafond
        WHERE a.isValid = 1
          AND a.void = 0
          AND (@BranchID IS NULL OR a.BranchID = @BranchID);

        SELECT
            BranchID,
            PositionID,
            COUNT(*) AS JumlahAnggota,
            SUM(Amount) AS TotalPlafond
        INTO #Step2
        FROM #Step1
        GROUP BY BranchID, PositionID;

        SELECT
            s.BranchID,
            b.BranchFullName,
            RTRIM(s.PositionID) AS PositionID,
            RTRIM(p.PositionDescription) AS PositionDescription,
            s.JumlahAnggota,
            s.TotalPlafond,
            SUM(s.TotalPlafond) OVER (PARTITION BY s.BranchID) AS TotalPlafondCabang
        FROM #Step2 AS s
        INNER JOIN dbo.Branch AS b ON b.BranchID = s.BranchID
        INNER JOIN dbo.TblPosition AS p ON p.PositionID = s.PositionID
        ORDER BY s.BranchID, s.PositionID;

        DROP TABLE #Step2;
        DROP TABLE #Step1;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO
