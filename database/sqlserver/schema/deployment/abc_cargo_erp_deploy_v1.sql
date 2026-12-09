
CREATE TABLE [dbo].[Transport](
      [BtcNo] [int] NOT NULL,
      [YearID] [smallint] NOT NULL,
      [VehEntNo] [int] NOT NULL,
      [VehYearID] [smallint] NOT NULL,
      [BTC Date] [smalldatetime] NOT NULL,
      [Demand Date] [smalldatetime] NULL,
      [AllotType] [char](3) NOT NULL,
      [ETM No] [int] NULL,
      [TranporterID] [smallint] NOT NULL,
      [Driver] [varchar](35) NOT NULL,
      [DrvMobileNo] [varchar](50) NULL,
      [Freight Payable] [money] NOT NULL,
      [TaxAmount] [smallmoney] NOT NULL,
      [ShedID] [tinyint] NULL,
      [Box Type] [varchar](10) NULL,
      [Box No] [varchar](50) NULL,
      [DemandID] [int] NULL,
      [DemYID] [smallint] NULL,
      [Exporter Code] [int] NULL,
      [Container Type] [char](5) NULL,
      [No of Cont] [tinyint] NOT NULL,
      [TrackerNo] [varchar](50) NULL,
      [Alloted_TractorNo] [varchar](15) NULL,
      [G9Forwarder] [bit] NULL,
 CONSTRAINT [PK_BTC] PRIMARY KEY CLUSTERED
(
      [BtcNo] ASC,
      [YearID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table Agents    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[Agents](
      [BookID] [int] NOT NULL,
      [BtcNo] [int] NOT NULL,
      [YearID] [smallint] NOT NULL,
      [Agent] [char](3) NOT NULL,
 CONSTRAINT [PK_BTCAgents] PRIMARY KEY CLUSTERED
(
      [BookID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table Destination   Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[Destination](
      [SerialNo] [int] IDENTITY(1,1) NOT NULL,
      [BtcNo] [int] NOT NULL,
      [YearID] [smallint] NOT NULL,
      [LPortID] [tinyint] NULL,
 CONSTRAINT [PK_BTCDestination] PRIMARY KEY CLUSTERED
(
      [SerialNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table BTCDrivers    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[Drivers](
      [BTCDrvID] [int] IDENTITY(1,1) NOT NULL,
      [BtcNo] [int] NOT NULL,
      [YearID] [smallint] NOT NULL,
      [EmpID] [char](3) NOT NULL,
 CONSTRAINT [PK_BTCDrivers] PRIMARY KEY CLUSTERED
(
      [BTCDrvID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DriverLicenses]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[DriverLicenses](
      [LicenseID] [int] IDENTITY(1,1) NOT NULL,
      [DriverID] [char](3) NOT NULL,
      [LicenseNumber] [varchar](50) NULL,
      [LicenseType] [varchar](50) NULL,
PRIMARY KEY CLUSTERED
(
      [LicenseID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DriverMedicalRecords]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[DriverMedicalRecords](
      [RecordID] [int] IDENTITY(1,1) NOT NULL,
      [DriverID] [char](3) NULL,
      [CheckupDate] [date] NULL,
      [Notes] [varchar](max) NULL,
PRIMARY KEY CLUSTERED
(
      [RecordID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DriverTrainings]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[DriverTrainings](
      [TrainingID] [int] IDENTITY(1,1) NOT NULL,
      [DriverID] [char](3) NULL,
      [TrainingTitle] [varchar](200) NULL,
      [CertificationNo] [varchar](100) NULL,
PRIMARY KEY CLUSTERED
(
      [TrainingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[Employees](
      [EmpID] [char](3) NOT NULL,
      [EGroupID] [tinyint] NOT NULL,
      [DriverCode] [varchar](10) NULL,
      [Name] [varchar](25) NOT NULL,
      [Father Name] [varchar](25) NOT NULL,
      [CNIC] [char](15) NULL,
      [CreatedBy] [varchar](15) NULL,
      [CreatedDate] [smalldatetime] NULL,
 CONSTRAINT [PK_Employees] PRIMARY KEY CLUSTERED
(
      [EmpID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ExpGatePass]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[ExpGatePass](
      [GatePassID] [int] NOT NULL,
      [GatePassYID] [smallint] NOT NULL,
      [BtcNo] [int] NOT NULL,
      [YearID] [smallint] NOT NULL,
      [Type] [char](3) NOT NULL,
      [GateOut Date] [smalldatetime] NOT NULL,
      [User Name] [varchar](15) NULL,
      [Mobile No] [varchar](50) NULL,
      [Workshop IN] [smalldatetime] NULL,
      [Workshop Out] [smalldatetime] NULL,
      [Loc1] [smallint] NULL,
      [Loc1_Time] [smalldatetime] NULL,
      [Loc2] [smallint] NULL,
      [Loc2_Time] [smalldatetime] NULL,
      [Loc3] [smallint] NULL,
      [Loc3_Time] [smalldatetime] NULL,
      [Loc4] [smallint] NULL,
      [Loc4_Time] [smalldatetime] NULL,
      [Loc5] [smallint] NULL,
      [Loc5_Time] [smalldatetime] NULL,
      [Loc6] [smallint] NULL,
      [Loc6_Time] [smalldatetime] NULL,
      [Loc7] [smallint] NULL,
      [Loc7_Time] [smalldatetime] NULL,
      [karachi IN] [smalldatetime] NULL,
      [ExpOffLoad Location] [smallint] NULL,
      [Khi ExpOffLoad] [smalldatetime] NULL,
      [ExpOffLoad ETime] [tinyint] NULL,
      [KhiImpLoadOrderTime] [smalldatetime] NULL,
      [Khi ImpLoad Location] [smallint] NULL,
      [Khi ImpLoad IN] [smalldatetime] NULL,
      [Khi ImpLoad OUT] [smalldatetime] NULL,
      [Loc11] [smallint] NULL,
      [Loc11_Time] [smalldatetime] NULL,
      [Loc12] [smallint] NULL,
      [Loc12_Time] [smalldatetime] NULL,
      [Loc13] [smallint] NULL,
      [Loc13_Time] [smalldatetime] NULL,
      [Loc14] [smallint] NULL,
      [Loc14_Time] [smalldatetime] NULL,
      [Loc15] [smallint] NULL,
      [Loc15_Time] [smalldatetime] NULL,
      [ImpOffLoad Location] [smallint] NULL,
      [ImpOffLoad Arrival] [smalldatetime] NULL,
      [ImpOffLoad IN] [smalldatetime] NULL,
      [ImpOffLoad OUT] [smalldatetime] NULL,
      [SDPT GateIN] [smalldatetime] NULL,
      [WorkshopINEnd] [smalldatetime] NULL,
      [Remarks] [varchar](200) NULL,
 CONSTRAINT [PK_VehMonitor] PRIMARY KEY CLUSTERED
(
      [GatePassID] ASC,
      [GatePassYID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleDriverAssignment]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[VehicleDriverAssignment](
      [AssignmentID] [int] IDENTITY(1,1) NOT NULL,
      [Vehicle No] [varchar](20) NOT NULL,
      [EmpID] [char](3) NOT NULL,
      [AssignDate] [smalldatetime] NULL,
      [ReleaseDate] [smalldatetime] NULL,
      [Remarks] [varchar](50) NULL,
 CONSTRAINT [PK_VehicleDriverAssignment] PRIMARY KEY CLUSTERED
(
      [AssignmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleDrivers]    Script Date: 22/06/2026 9:20:28 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VehicleDrivers](
      [SerialNo] [int] NOT NULL,
      [VehicleID] [char](3) NOT NULL,
      [EmpID] [char](3) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleList]    Script Date: 22/06/2026 9:20:28 pm ******/

CREATE TABLE [dbo].[VehicleList](
      [Vehicle No] [varchar](20) NOT NULL,
      [Type] [varchar](10) NULL,
      [Box Type] [varchar](50) NULL,
      [BTC Vehicle] [bit] NOT NULL,
      [Owner] [char](1) NULL,
      [VehicleType] [varchar](10) NULL,
      [Wheels] [tinyint] NULL,
 CONSTRAINT [PK_VehicleList] PRIMARY KEY CLUSTERED
(
      [Vehicle No] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

