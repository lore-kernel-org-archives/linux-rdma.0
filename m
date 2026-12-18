Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594576;
	b=QRBILsVsOS1z4RRrDHDl0SGNDa4bIDcyeiaU9GKzBxUlcCXXjQuSxsQsEfbiD1+k+ws3
	 t9yQnKfgSLUSs6uM8Ry4GGMPCt0UoUZ3JmjI3s9T1n9jAfCiR5oDVv3GEiVYCLbd4N16T
	 IywuNaXbHuZiNPeIXkUo+2egeokWYzqq8hxu77W5bNXihglwTMLpYnAJiHVr6Asba4F89
	 KM5mhCIUIkF8pgaqRNNLYcIrSfSpvu/nUO46FbStwBP1hvY9QZU5XeHO+/6rhu9n811c/
	 rV7ZUi3GHNPm3ERuWAUnbPQ4iyNoyyxJ5NM9xyNWLllWHFVn7tDq1MZau7TBcklFU/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594576;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lLB12b0J5yr6MOCbD+ghOJLFeq7xLzkvT4978E8GGUg=;
	b=stzT2jDu1s+s7cW/X+oANw+MfsTB5umtF5RbhUk/f5V1zOYSBOo3wKOG2MFMLaK4MRqu
	 sQnRQq8N17hrlol/yzOT78279lwSphW70tE4R9d39ZM+zv/0c4wmpinJroLCdAXixfM8b
	 FFhHYEQX7KHXk5z8cPVXsazjtk3y23qUISZfkoyQpWTVT+srUzGc+B32P2Vram9Y+okp8
	 EY7mO0XaXhIlbPsHDa7QpNB1eMxOu7U2YaRGDI0fxEOoY7jaRMx4IB/VQOsuYYXbSwOsf
	 jDO91uCfSEyCVoKNSK6R+3AN7RViFdrXg2cHbZ+vqKwuKC6r9mRSFQdOxsgrDuNS1VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qnf56f1z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79FE606A337;
	Fri, 18 Dec 2026 11:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79FE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qnf56f1z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPUeqVtOSiFMV+pYXgl632815/4ysZwn+48BWWetr45F9qwH6ACwYxWcpw5K6DwI19wZ28G8R4eBFp9WrAnS4FJXg+6OooswCmQct+1yeysWLC2/tT2AACXKY/iauhce8e1DUWfIxypy/Ek71J1k6qnvGstPo+g7l95N1RYRS9Bd87k+DdwqSV+Gjmey9zHCV7mEkTmZLsFoW9N/RzW7q+uMQusaPNoCRhj3RlkW1QHaDc2y3hsuaDkhnPlmsl5+cMD+4z73/Rum9VMzpVEJwN7umQejatCaVBhb2Rgav9GJYGsaNhqVxqcvsNiXxS2DvoPrGNXIiPyjwUR0/3ZBhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lLB12b0J5yr6MOCbD+ghOJLFeq7xLzkvT4978E8GGUg=;
 b=wpybJKQh0eK0+QxnKtTUfjrW0iJrikkb0e8y22TOAHJ03g85SyNZF6K6ju/ctWrZ3FQBydHEIqZ/j0jPSf3SuqpQXvFEm3X5xrWkD2q8tG4vkDpY4RBn0XoVBqOGr5sPgS3OuKk5d2DKnASLRQPJCbkHPdO5V+1PFvLifYUYlGJfuIY2iSp7dzHOWR/+QIzq0EI1d8HHaGb8HUVcIprvzSr8oqW0yRYhAp+PfHP772pnxTWljNDQbYoaOlhzBWz42ZfzhPoC6q3Gj5HHK6FYVOAPiZlS+FGm0XF7kDvFEScRj98ku2EvynUNrrzyjTG268xzOFFIgye6jR17aLsWiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lLB12b0J5yr6MOCbD+ghOJLFeq7xLzkvT4978E8GGUg=;
 b=qnf56f1zRRPv7pXeRcLOjU6wmzlYvLRayBMvXzDwNCcDW9mxUaTTmN22u3PB1owpGQU6OBTP4bsr+NIfon87igGmStmoLjfKs7FipesebZTcb98jCWP9ZSOWE+d++RiSeQoj6vzyiRVPoN2/0o/s5JzxG1Akq6cf6DKdc7lDxv8=
Received: from DS1PR06CA0020.namprd06.prod.outlook.com (2603:10b6:8:23e::13)
 by SJ2PR12MB9210.namprd12.prod.outlook.com (2603:10b6:a03:561::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:49:31 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:8:23e:cafe::58) by DS1PR06CA0020.outlook.office365.com
 (2603:10b6:8:23e::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:49:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:49:30 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 05:49:30 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 03:49:30 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 05:49:28 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [PATCH for-next v1 2/4] RDMA/ionic: Wait for in-progress reset when killing admin
Date: Fri, 18 Dec 2026 17:18:58 +0530
Message-ID: <20261218114900.3835251-2-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
References: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|SJ2PR12MB9210:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aa86e6d-eb8a-4196-9952-08df5cfcfa3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|5023799004|3023799007|18002099003|22082099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WZzzp00pQYi9bKUwHz4SX/N02VtTDkUJ5kuGK5fIQxxN13SxSKb8GzoP2HWJ7+K04+l4RDqgowe/KnD1oyKlN/KZnZfAWzCaOnMtwfLiTIohW8JSr2slTUf0XkLpp/3ysZFQnDUEtIRk9/PoIQGqugPMWGKk2cMlpp7jnjmEG3/TmLLK8I1Fg4kId8nR0/V2cXRCZd9IFGycIlffMBrqTDzvT19fAEMG79UTWSBTsDXx4r+Nkx3oqNfootI766JC0dp6pJ3hN9Yu10wasrZuGm5gnN8dhAhFvPc5GUMlRSP+OSwOevZ3E6XcUz1kZxn5jgGGrr2H82+vUlC/mMYvb0I7S2/rkrPS2K2oTAaaenCa7Ut7w55wMVSpIP0t5bIs1JwCitUaRImSHBqx+4K89bzV6NNIYfZk9jCqt8hlyUnUCfZx/i4J6pbo1cl5lSm4ygM/TBAB+td6fSCmqqUI/09QVWpwzp0DLD9yJuJjRv9NdIySlJlT6lARCIS9YiNh2CvCTwf1mGEZL+8WkH3kQ5fU4E93Gv8xH+wqQ6RrW5emBJrbIc3wBGiBCKWsdrFg4NmhsmqGTFoh5wlpAbeJvk6QFUAJbnJqnBDHhWUvQ4dlt9OZMmB69XNgY/LY0S2zh5//JYxw/NuoS7I03+dB//GmQqB2rUqJk7kRoO7IfxKTEsnbhBSx55j/DRIDP29LqaQIFuYTqXEUAWOjiqAT/Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(5023799004)(3023799007)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3/HJ7ox5XfBtZEa/4Oklv9FHPKjw1BRAo50kMOjbF0y/hbIXvWkYanEN+Yrf3dgrdJyjKbUd9e8b0M/nBzltLL+x/lrWzJ3xJroP90LhOSrNLUATIxDvDO4+EjkUOVdoE81y0a8JUiwDKtL4gZHTX2e6CtE+qdjoaiLUkT8zAj+ZCbVqgoC3c29yJXVxzoDosbeMH3SvuM9zCsVc18Y9zqgccHA3IcBuYkm9wxFOyHBvaBaAjvUGQPz02dlaQN0VhB6DQttv6dIp/vZcZ1sDVHKKyeEFUQLUC3wERUhY2ue8BpIqSgtGEAZl9I0yYXu5Wa7AKIGWA09z4ghrBg3t0zJmNJsITAewPeK7qTU/x5EvUdjd9TKnjqaAiNUTOZcLSHgnTwyISe3tzOg9mU/187/3UWP93CL4c0GRZP/QtHjviey5WV+mRyrvHE7+GL6K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:49:30.9143
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aa86e6d-eb8a-4196-9952-08df5cfcfa3f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9210

ionic_kill_rdma_admin() returns right away when the admin state is not
active. That includes the paused state, where reset_work has paused the
admin queues and is still sleeping in the LIF reset devcmd. The teardown
callers assume the admin queues are killed on return.

A paused admin queue neither submits nor completes commands, so a
teardown that has a QP, CQ or MR to destroy blocks on its first destroy
command until reset_work kills the queues. That usually hides the
problem, as the RDMA core owns a GSI QP and CQ on a registered device.
A teardown with nothing to destroy is not held back, and the probe error
path calls ionic_destroy_rdma_admin() right after the kill.

ionic_destroy_rdma_admin() then cancels admin_dwork while the admin
queues are still paused. A late completion runs aq->work, which restarts
the watchdog and queues admin_dwork again, as both the queue and the
device state are below killed. Nothing cancels it a second time, and it
fires after the admin queues and the device are freed. The reset work
can also dispatch IB_EVENT_DEVICE_FATAL after ib_unregister_device() has
returned.

Wait for reset_work in ionic_kill_rdma_admin(), so that the admin queues
are always killed before it returns. The reset work calls the helper
without the wait, as it cannot wait for itself. Once killed, neither
reset_work nor admin_dwork can be queued again.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 drivers/infiniband/hw/ionic/ionic_admin.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 667a83cca0a6..644e6c107a46 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -763,7 +763,7 @@ static void ionic_kill_ibdev(struct ionic_ibdev *dev, bool fatal_path)
 	atomic_set(&dev->admin_state, IONIC_ADMIN_KILLED);
 }
 
-void ionic_kill_rdma_admin(struct ionic_ibdev *dev, bool fatal_path)
+static void __ionic_kill_rdma_admin(struct ionic_ibdev *dev, bool fatal_path)
 {
 	enum ionic_admin_state old_state;
 	unsigned long irqflags = 0;
@@ -810,12 +810,18 @@ void ionic_kill_rdma_admin(struct ionic_ibdev *dev, bool fatal_path)
 	ionic_kill_ibdev(dev, fatal_path);
 }
 
+void ionic_kill_rdma_admin(struct ionic_ibdev *dev, bool fatal_path)
+{
+	__ionic_kill_rdma_admin(dev, fatal_path);
+	cancel_work_sync(&dev->reset_work);
+}
+
 static void ionic_reset_work(struct work_struct *ws)
 {
 	struct ionic_ibdev *dev =
 		container_of(ws, struct ionic_ibdev, reset_work);
 
-	ionic_kill_rdma_admin(dev, true);
+	__ionic_kill_rdma_admin(dev, true);
 }
 
 static bool ionic_next_eqe(struct ionic_eq *eq, struct ionic_v1_eqe *eqe)
-- 
2.43.0

