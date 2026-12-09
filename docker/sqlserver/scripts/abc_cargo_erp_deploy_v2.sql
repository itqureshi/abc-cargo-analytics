/******************************************************************************
 Project      : ABC Cargo Analytics Platform
 Script       : abc_cargo_erp_deploy_v2.sql
 Description  : SQL Server Deployment Script

 Database     : ABC_Cargo_ERP

 NOTE
 ----
 This is the deployment copy of the official client schema.
 The original client schema MUST NOT be modified.

******************************************************************************/

USE [ABC_Cargo_ERP];
GO

PRINT 'Deploying ABC_Cargo_ERP Schema...';
GO

/****** Object:  Table [dbo].[BTC]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BTC](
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
 CONSTRAINT [PK_BTC] PRIMARY KEY CLUSTERED 
(
	[BtcNo] ASC,
	[YearID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BTCAgents]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BTCAgents](
	[BookID] [int] NOT NULL,
	[BookYID] [smallint] NOT NULL,
	[BtcNo] [int] NOT NULL,
	[YearID] [smallint] NOT NULL,
	[Agent] [char](3) NOT NULL,
	[Freight] [money] NOT NULL,
 CONSTRAINT [PK_BTCAgents] PRIMARY KEY CLUSTERED 
(
	[BookID] ASC,
	[BookYID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BTCDestination]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BTCDestination](
	[SerialNo] [int] IDENTITY(1,1) NOT NULL,
	[BtcNo] [int] NOT NULL,
	[YearID] [smallint] NOT NULL,
	[LPortID] [tinyint] NULL,
	[Trolley Dest] [tinyint] NULL,
 CONSTRAINT [PK_BTCDestination] PRIMARY KEY CLUSTERED 
(
	[SerialNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BTCDrivers]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BTCDrivers](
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
/****** Object:  Table [dbo].[EmployeeGroup]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EmployeeGroup](
	[EGroupID] [tinyint] NOT NULL,
	[Group Title] [varchar](25) NOT NULL,
	[TimeIn Limit] [datetime] NOT NULL,
	[TimeOut Limit] [datetime] NOT NULL,
	[Over Time] [bit] NOT NULL,
 CONSTRAINT [PK_EmployeeGroup] PRIMARY KEY CLUSTERED 
(
	[EGroupID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[EmpID] [char](3) NOT NULL,
	[EGroupID] [tinyint] NOT NULL,
	[DriverCode] [varchar](10) NULL,
	[Name] [varchar](25) NOT NULL,
	[Father Name] [varchar](25) NOT NULL,
	[CNIC] [char](15) NULL,
	[DateOfBirth] [smalldatetime] NULL,
	[Address] [varchar](50) NULL,
	[ContactNo] [varchar](50) NULL,
	[MobileNo] [varchar](50) NULL,
	[JoiningDate] [smalldatetime] NULL,
	[EmergencyContact] [varchar](100) NULL,
	[EmergencyPhone] [varchar](50) NULL,
	[ProfilePhoto] [varchar](500) NULL,
	[IsActive] [bit] NULL,
	[ResignDate] [date] NULL,
	[TerminalID] [int] NULL,
	[CreatedBy] [varchar](15) NULL,
	[CreatedDate] [smalldatetime] NULL,
 CONSTRAINT [PK_Employees] PRIMARY KEY CLUSTERED 
(
	[EmpID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ExpGatePass]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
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
	[Loc1_ETime] [tinyint] NULL,
	[Loc2] [smallint] NULL,
	[Loc2_Time] [smalldatetime] NULL,
	[Loc2_ETime] [tinyint] NULL,
	[Loc3] [smallint] NULL,
	[Loc3_Time] [smalldatetime] NULL,
	[Loc3_ETime] [tinyint] NULL,
	[Loc4] [smallint] NULL,
	[Loc4_Time] [smalldatetime] NULL,
	[Loc4_ETime] [tinyint] NULL,
	[Loc5] [smallint] NULL,
	[Loc5_Time] [smalldatetime] NULL,
	[Loc5_ETime] [tinyint] NULL,
	[Loc6] [smallint] NULL,
	[Loc6_Time] [smalldatetime] NULL,
	[Loc6_ETime] [tinyint] NULL,
	[Loc7] [smallint] NULL,
	[Loc7_Time] [smalldatetime] NULL,
	[Loc7_ETime] [tinyint] NULL,
	[karachi IN] [smalldatetime] NULL,
	[ExpOffLoad Location] [smallint] NULL,
	[Khi ExpOffLoad] [smalldatetime] NULL,
	[ExpOffLoad ETime] [tinyint] NULL,
	[KhiImpLoadOrderTime] [smalldatetime] NULL,
	[Khi ImpLoad Location] [smallint] NULL,
	[Khi ImpLoad IN] [smalldatetime] NULL,
	[Khi ImpLoad ETime] [tinyint] NULL,
	[Khi ImpLoad OUT] [smalldatetime] NULL,
	[PartyName] [varchar](50) NULL,
	[PartyMobileNo] [varchar](100) NULL,
	[Loc11] [smallint] NULL,
	[Loc11_Time] [smalldatetime] NULL,
	[Loc11_ETime] [tinyint] NULL,
	[Loc12] [smallint] NULL,
	[Loc12_Time] [smalldatetime] NULL,
	[Loc12_ETime] [tinyint] NULL,
	[Loc13] [smallint] NULL,
	[Loc13_Time] [smalldatetime] NULL,
	[Loc13_ETime] [tinyint] NULL,
	[Loc14] [smallint] NULL,
	[Loc14_Time] [smalldatetime] NULL,
	[Loc14_ETime] [tinyint] NULL,
	[Loc15] [smallint] NULL,
	[Loc15_Time] [smalldatetime] NULL,
	[Loc15_ETime] [tinyint] NULL,
	[ImpOffLoad Location] [smallint] NULL,
	[ImpOffLoad Arrival] [smalldatetime] NULL,
	[Estimate Time] [tinyint] NULL,
	[ImpOffLoad IN] [smalldatetime] NULL,
	[ImpOffLoad OUT] [smalldatetime] NULL,
	[SDPT GateIN] [smalldatetime] NULL,
	[WorkshopINEnd] [smalldatetime] NULL,
	[Action One] [bit] NULL,
	[Action Two] [bit] NULL,
	[Action Three] [bit] NULL,
	[Action Four] [bit] NULL,
	[Action Five] [bit] NULL,
	[Action Six] [bit] NULL,
	[Break Down] [bit] NULL,
	[Accident] [bit] NULL,
	[RoadJam] [bit] NULL,
	[Strick] [bit] NULL,
	[Remarks] [varchar](200) NULL,
 CONSTRAINT [PK_VehMonitor] PRIMARY KEY CLUSTERED 
(
	[GatePassID] ASC,
	[GatePassYID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleAccidentSeverityLevels]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VehicleAccidentSeverityLevels](
	[SeverityID] [tinyint] NOT NULL,
	[SeverityName] [varchar](20) NOT NULL,
	[ScoreDeduction] [int] NOT NULL,
	[Description] [varchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[SeverityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleAccidentTypes]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VehicleAccidentTypes](
	[AccidentTypeID] [int] IDENTITY(1,1) NOT NULL,
	[AccidentTypeName] [varchar](50) NOT NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[AccidentTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleDriverAssignment]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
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
/****** Object:  Table [dbo].[VehicleDrivers]    Script Date: 25/06/2026 10:46:04 pm ******/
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
/****** Object:  Table [dbo].[VehicleInsClaims]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VehicleInsClaims](
	[Policy No] [varchar](15) NOT NULL,
	[ClaimID] [smallint] NOT NULL,
	[Claim Date] [smalldatetime] NOT NULL,
	[Amount] [money] NOT NULL,
 CONSTRAINT [PK_VehicleInsClaims] PRIMARY KEY CLUSTERED 
(
	[Policy No] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleInsurance]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VehicleInsurance](
	[Policy No] [varchar](15) NOT NULL,
	[VehicleID] [char](3) NOT NULL,
	[IssueDate] [smalldatetime] NOT NULL,
	[ExpiryDate] [smalldatetime] NOT NULL,
	[SumInsurance] [money] NOT NULL,
	[Premium] [smallmoney] NOT NULL,
 CONSTRAINT [PK_VehicleInsurance] PRIMARY KEY CLUSTERED 
(
	[Policy No] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VehicleList]    Script Date: 25/06/2026 10:46:04 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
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
ALTER TABLE [dbo].[BTC] ADD  CONSTRAINT [DF_BTC_Freight Payable]  DEFAULT ((0)) FOR [Freight Payable]
GO
ALTER TABLE [dbo].[BTC] ADD  CONSTRAINT [DF_BTC_TaxAmount]  DEFAULT ((0)) FOR [TaxAmount]
GO
ALTER TABLE [dbo].[BTC] ADD  CONSTRAINT [DF_BTC_No of Cont]  DEFAULT ((0)) FOR [No of Cont]
GO
--ALTER TABLE [dbo].[BTC] ADD  CONSTRAINT [DF__BTC__G6Forward-er__4B0EB759]  DEFAULT ('false') FOR [G9Forwarder]
--GO
--ALTER TABLE [dbo].[BTC] ADD  CONSTRAINT [DF_BTC_FreightReceivable]  DEFAULT ((0)) FOR [FreightReceivable]
--GO
ALTER TABLE [dbo].[BTCAgents] ADD  CONSTRAINT [DF_BTCAgents_Freight]  DEFAULT ((0)) FOR [Freight]
GO
ALTER TABLE [dbo].[Employees] ADD  CONSTRAINT [DF_Employees_CreatedDate]  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Action One]  DEFAULT ((0)) FOR [Action One]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Action Two]  DEFAULT ((0)) FOR [Action Two]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Action Four]  DEFAULT ((0)) FOR [Action Four]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Action Five]  DEFAULT ((0)) FOR [Action Five]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Action Six]  DEFAULT ((0)) FOR [Action Six]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Break Down]  DEFAULT ((0)) FOR [Break Down]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_Accident]  DEFAULT ((0)) FOR [Accident]
GO
ALTER TABLE [dbo].[ExpGatePass] ADD  CONSTRAINT [DF_ExpGatePass_RoadJam]  DEFAULT ((0)) FOR [RoadJam]
GO
ALTER TABLE [dbo].[VehicleAccidentTypes] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[VehicleList] ADD  CONSTRAINT [D_dbo_VehicleList_1]  DEFAULT ('False') FOR [Vehicle No]
GO
ALTER TABLE [dbo].[VehicleList] ADD  CONSTRAINT [DF_VehicleList_BTC Vehicle]  DEFAULT (0) FOR [BTC Vehicle]
GO
ALTER TABLE [dbo].[VehicleList] ADD  CONSTRAINT [DF_VehicleList_Wheels]  DEFAULT ((0)) FOR [Wheels]
GO
ALTER TABLE [dbo].[BTC]  WITH NOCHECK ADD  CONSTRAINT [FK_BTC_BTC] FOREIGN KEY([BtcNo], [YearID])
REFERENCES [dbo].[BTC] ([BtcNo], [YearID])
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTC] CHECK CONSTRAINT [FK_BTC_BTC]
GO
ALTER TABLE [dbo].[BTCAgents]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCAgents_BTC] FOREIGN KEY([BtcNo], [YearID])
REFERENCES [dbo].[BTC] ([BtcNo], [YearID])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTCAgents] CHECK CONSTRAINT [FK_BTCAgents_BTC]
GO
/*
ALTER TABLE [dbo].[BTCDemAgents]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCDemAgents_BTCDemand] FOREIGN KEY([DemandID], [YearID])
REFERENCES [dbo].[BTCDemand] ([DemandID], [YearID])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTCDemAgents] CHECK CONSTRAINT [FK_BTCDemAgents_BTCDemand]
GO
*/
ALTER TABLE [dbo].[BTCDestination]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCDestination_BTC] FOREIGN KEY([BtcNo], [YearID])
REFERENCES [dbo].[BTC] ([BtcNo], [YearID])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO

ALTER TABLE [dbo].[BTCDestination] CHECK CONSTRAINT [FK_BTCDestination_BTC]
GO
/*
ALTER TABLE [dbo].[BTCDestination]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCDestination_LocalPorts] FOREIGN KEY([LPortID])
REFERENCES [dbo].[LocalPorts] ([LPortID])
ON UPDATE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTCDestination] CHECK CONSTRAINT [FK_BTCDestination_LocalPorts]
GO
*/
ALTER TABLE [dbo].[BTCDrivers]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCDrivers_BTC] FOREIGN KEY([BtcNo], [YearID])
REFERENCES [dbo].[BTC] ([BtcNo], [YearID])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTCDrivers] CHECK CONSTRAINT [FK_BTCDrivers_BTC]
GO
ALTER TABLE [dbo].[BTCDrivers]  WITH NOCHECK ADD  CONSTRAINT [FK_BTCDrivers_Employees] FOREIGN KEY([EmpID])
REFERENCES [dbo].[Employees] ([EmpID])
ON UPDATE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[BTCDrivers] CHECK CONSTRAINT [FK_BTCDrivers_Employees]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK_Employees_EmployeeGroup] FOREIGN KEY([EGroupID])
REFERENCES [dbo].[EmployeeGroup] ([EGroupID])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK_Employees_EmployeeGroup]
GO
ALTER TABLE [dbo].[ExpGatePass]  WITH NOCHECK ADD  CONSTRAINT [FK_ExpGatePass_BTC] FOREIGN KEY([BtcNo], [YearID])
REFERENCES [dbo].[BTC] ([BtcNo], [YearID])
ON UPDATE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[ExpGatePass] CHECK CONSTRAINT [FK_ExpGatePass_BTC]
GO
ALTER TABLE [dbo].[VehicleDriverAssignment]  WITH NOCHECK ADD  CONSTRAINT [FK_VehicleDriverAssignment_Employees] FOREIGN KEY([EmpID])
REFERENCES [dbo].[Employees] ([EmpID])
ON UPDATE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[VehicleDriverAssignment] CHECK CONSTRAINT [FK_VehicleDriverAssignment_Employees]
GO
ALTER TABLE [dbo].[VehicleDriverAssignment]  WITH NOCHECK ADD  CONSTRAINT [FK_VehicleDriverAssignment_VehicleList] FOREIGN KEY([Vehicle No])
REFERENCES [dbo].[VehicleList] ([Vehicle No])
ON UPDATE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[VehicleDriverAssignment] CHECK CONSTRAINT [FK_VehicleDriverAssignment_VehicleList]
GO
ALTER TABLE [dbo].[VehicleInsClaims]  WITH NOCHECK ADD  CONSTRAINT [FK_VehicleInsClaims_VehicleInsurance] FOREIGN KEY([Policy No])
REFERENCES [dbo].[VehicleInsurance] ([Policy No])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[VehicleInsClaims] CHECK CONSTRAINT [FK_VehicleInsClaims_VehicleInsurance]
GO
/*
ALTER TABLE [dbo].[VehicleInsurance]  WITH NOCHECK ADD  CONSTRAINT [FK_VehicleInsurance_Vehicle] FOREIGN KEY([VehicleID])
REFERENCES [dbo].[Vehicle] ([VehicleID])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION 
GO
ALTER TABLE [dbo].[VehicleInsurance] CHECK CONSTRAINT [FK_VehicleInsurance_Vehicle]
GO
*/
ALTER TABLE [dbo].[BTC]  WITH NOCHECK ADD  CONSTRAINT [CK_BTC] CHECK NOT FOR REPLICATION (([btcno]>(0) AND [yearid]>(0)))
GO
ALTER TABLE [dbo].[BTC] CHECK CONSTRAINT [CK_BTC]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [chk_DriverCode_Required] CHECK  (([EGroupID]=(1) AND [DriverCode] IS NOT NULL AND [DriverCode]<>'' OR [EGroupID]<>(1)))
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [chk_DriverCode_Required]
GO
ALTER TABLE [dbo].[ExpGatePass]  WITH CHECK ADD  CONSTRAINT [CK_ExpGatePass] CHECK  ((([Workshop In] IS NULL OR [Workshop Out] IS NULL OR [Workshop In]<=[Workshop Out]) AND ([Loc1_Time] IS NULL OR [Loc2_Time] IS NULL OR [Loc1_Time]<=[Loc2_Time]) AND ([Loc2_Time] IS NULL OR [Loc3_Time] IS NULL OR [Loc2_Time]<=[Loc3_Time]) AND ([Loc3_Time] IS NULL OR [Loc4_Time] IS NULL OR [Loc3_Time]<=[Loc4_Time]) AND ([Loc4_Time] IS NULL OR [Loc5_Time] IS NULL OR [Loc4_Time]<=[Loc5_Time]) AND ([Loc5_Time] IS NULL OR [Loc6_Time] IS NULL OR [Loc5_Time]<=[Loc6_Time]) AND ([Loc6_Time] IS NULL OR [Loc7_Time] IS NULL OR [Loc6_Time]<=[Loc7_Time]) AND ([Loc7_Time] IS NULL OR [Karachi IN] IS NULL OR [Loc7_Time]<=[Karachi IN]) AND ([Karachi IN] IS NULL OR [Khi ExpOffLoad] IS NULL OR [Karachi IN]<=[Khi ExpOffLoad]) AND ([Khi ExpOffLoad] IS NULL OR [KhiImpLoadOrderTime] IS NULL OR [Khi ExpOffLoad]<=[KhiImpLoadOrderTime])))
GO
ALTER TABLE [dbo].[ExpGatePass] CHECK CONSTRAINT [CK_ExpGatePass]
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Destination from source city table for trolley' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BTCDestination', @level2type=N'COLUMN',@level2name=N'Trolley Dest'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Inform Workshop/Amjad Shah' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action One'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Export Load Late' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action Two'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Export Transit Late' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action Three'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Export Offload / Import Load Late' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action Four'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Import transit Late' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action Five'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Import offload Late' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ExpGatePass', @level2type=N'COLUMN',@level2name=N'Action Six'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Loose / Fixed' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'VehicleList', @level2type=N'COLUMN',@level2name=N'Box Type'
GO
