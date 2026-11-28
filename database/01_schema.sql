IF DB_ID(N'DB_TestDeveloper') IS NULL
    CREATE DATABASE DB_TestDeveloper;
GO

ALTER DATABASE DB_TestDeveloper SET COMPATIBILITY_LEVEL = 130;
GO

USE DB_TestDeveloper;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.TblMaritalStatus', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TblMaritalStatus
    (
        MaritalStatusID          varchar(10) NOT NULL,
        MaritalStatusDescription varchar(50) NOT NULL,
        ModifiedDate             datetime    NOT NULL CONSTRAINT DF_TblMaritalStatus_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_TblMaritalStatus PRIMARY KEY CLUSTERED (MaritalStatusID)
    );
END
GO

IF OBJECT_ID(N'dbo.TblGenderType', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TblGenderType
    (
        GenderTypeID          varchar(10) NOT NULL,
        GenderTypeDescription varchar(50) NOT NULL,
        ModifiedDate          datetime    NOT NULL CONSTRAINT DF_TblGenderType_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_TblGenderType PRIMARY KEY CLUSTERED (GenderTypeID)
    );
END
GO

IF OBJECT_ID(N'dbo.TblPosition', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TblPosition
    (
        PositionID          nchar(16)  NOT NULL,
        PositionDescription nchar(100) NOT NULL,
        ModifiedDate        datetime   NOT NULL CONSTRAINT DF_TblPosition_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_TblPosition PRIMARY KEY CLUSTERED (PositionID)
    );
END
GO

IF OBJECT_ID(N'dbo.TblOffice', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TblOffice
    (
        OfficeID          nchar(8)   NOT NULL,
        OfficeDescription nchar(120) NOT NULL,
        ModifiedDate      datetime   NOT NULL CONSTRAINT DF_TblOffice_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_TblOffice PRIMARY KEY CLUSTERED (OfficeID)
    );
END
GO

IF OBJECT_ID(N'dbo.Departments', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Departments
    (
        dept_id       nchar(16)  NOT NULL,
        dept_parentid nchar(16)  NULL,
        dept_name     nchar(100) NOT NULL,
        CONSTRAINT PK_Departments PRIMARY KEY CLUSTERED (dept_id),
        CONSTRAINT FK_Departments_Departments FOREIGN KEY (dept_parentid)
            REFERENCES dbo.Departments (dept_id)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT CK_Departments_dept_parentid CHECK (dept_parentid IS NULL OR dept_parentid <> dept_id)
    );
END
GO

IF OBJECT_ID(N'dbo.TblPlafond', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TblPlafond
    (
        PlafondID          nchar(16)  NOT NULL,
        Amount             money      NOT NULL,
        PlafondDescription nchar(100) NOT NULL,
        ModifiedDate       datetime   NOT NULL CONSTRAINT DF_TblPlafond_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_TblPlafond PRIMARY KEY CLUSTERED (PlafondID),
        CONSTRAINT CK_TblPlafond_Amount CHECK (Amount >= 0)
    );
END
GO

IF OBJECT_ID(N'dbo.Branch', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Branch
    (
        BranchID       varchar(10)  NOT NULL,
        BranchFullName varchar(100) NOT NULL,
        BranchAddress  varchar(200) NULL,
        ModifiedDate   datetime     NOT NULL CONSTRAINT DF_Branch_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_Branch PRIMARY KEY CLUSTERED (BranchID)
    );
END
GO

IF OBJECT_ID(N'dbo.Karyawan', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Karyawan
    (
        KaryawanID varchar(10) NOT NULL,
        BranchID   varchar(10) NOT NULL,
        Isactive   bit         NOT NULL CONSTRAINT DF_Karyawan_Isactive DEFAULT (1),
        Dept_ID    nchar(16)   NOT NULL,
        OfficeID   nchar(8)    NOT NULL,
        PositionID nchar(16)   NOT NULL,
        CONSTRAINT PK_Karyawan PRIMARY KEY CLUSTERED (KaryawanID),
        CONSTRAINT FK_Karyawan_Branch FOREIGN KEY (BranchID)
            REFERENCES dbo.Branch (BranchID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_Karyawan_Departments FOREIGN KEY (Dept_ID)
            REFERENCES dbo.Departments (dept_id)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_Karyawan_TblOffice FOREIGN KEY (OfficeID)
            REFERENCES dbo.TblOffice (OfficeID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_Karyawan_TblPosition FOREIGN KEY (PositionID)
            REFERENCES dbo.TblPosition (PositionID)
            ON DELETE NO ACTION ON UPDATE NO ACTION
    );
END
GO

IF OBJECT_ID(N'dbo.DetailKaryawan', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.DetailKaryawan
    (
        KaryawanID    varchar(10) NOT NULL,
        FirstName     varchar(50) NOT NULL,
        MiddleName    varchar(50) NULL,
        LastName      varchar(50) NULL,
        EmailAddress  varchar(50) NULL,
        Phone         varchar(50) NULL,
        BirthDate     datetime    NULL,
        BirthPlace    nchar(200)  NULL,
        MaritalStatus varchar(10) NULL,
        Gender        varchar(10) NULL,
        Other         nchar(60)   NULL,
        HP            nchar(100)  NULL,
        ModifiedDate  datetime    NOT NULL CONSTRAINT DF_DetailKaryawan_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_DetailKaryawan PRIMARY KEY CLUSTERED (KaryawanID),
        CONSTRAINT FK_DetailKaryawan_Karyawan FOREIGN KEY (KaryawanID)
            REFERENCES dbo.Karyawan (KaryawanID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_DetailKaryawan_TblMaritalStatus FOREIGN KEY (MaritalStatus)
            REFERENCES dbo.TblMaritalStatus (MaritalStatusID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_DetailKaryawan_TblGenderType FOREIGN KEY (Gender)
            REFERENCES dbo.TblGenderType (GenderTypeID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT CK_DetailKaryawan_EmailAddress CHECK (EmailAddress IS NULL OR EmailAddress LIKE '%_@_%._%')
    );
END
GO

IF OBJECT_ID(N'dbo.Anggota', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Anggota
    (
        AnggotaID    varchar(20) NOT NULL,
        BranchID     varchar(10) NOT NULL,
        KaryawanID   varchar(10) NOT NULL,
        Plafond      nchar(16)   NOT NULL,
        isValid      bit         NOT NULL CONSTRAINT DF_Anggota_isValid DEFAULT (0),
        void         bit         NOT NULL CONSTRAINT DF_Anggota_void DEFAULT (0),
        ModifiedDate datetime    NOT NULL CONSTRAINT DF_Anggota_ModifiedDate DEFAULT (GETDATE()),
        CONSTRAINT PK_Anggota PRIMARY KEY CLUSTERED (AnggotaID),
        CONSTRAINT FK_Anggota_Branch FOREIGN KEY (BranchID)
            REFERENCES dbo.Branch (BranchID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_Anggota_Karyawan FOREIGN KEY (KaryawanID)
            REFERENCES dbo.Karyawan (KaryawanID)
            ON DELETE NO ACTION ON UPDATE NO ACTION,
        CONSTRAINT FK_Anggota_TblPlafond FOREIGN KEY (Plafond)
            REFERENCES dbo.TblPlafond (PlafondID)
            ON DELETE NO ACTION ON UPDATE NO ACTION
    );
END
GO
