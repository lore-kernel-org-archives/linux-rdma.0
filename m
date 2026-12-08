Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751215;
	b=q7Gt2Ulp8i5ha3s8TrvTjd3s+maZB0o6mcOBUxxG+ZgaHw7+eYIHPltrbCx9RQYL1oSY
	 UMZ+7b+D9SjQiBVJTUR6xbITHb+HVmXP2NHBgUTzd7lM88u/f+rlIveKlD/qQFZCQMvws
	 a8fARfTdVvnjHnScM3YQ+ZLFP/nenizq5pjF9enPqSGlAOYGqebkh4WcZNVlgBIwNZQ2l
	 //z0u/oUeRc79FqcAKGVI8JWDj3PuwZEE2q4HE8Cchy2dThW08svLFSfcJgdmCEb2OTWr
	 UzKXT2VuGwbxEU3W5NztYVY6Zz1euy+U8HvBABdVGj4hJi7fNwYiqX0PU0Z3xB0E1NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751215;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=ADbqJsrVNYCQZ6noZalJ11Sj4LmaHpYUdXDKfTIR/6k=;
	b=zfKqyqFRJ7T6K1466BR1vTdnaHjhSMlEx6QP/1kmEzB7Kv0CR4nfdIKtf8f9eYXQkJIk
	 lwwrubNaQnw6quMED4YR5es3JsTH8gEFHl7LOE3Yt5VglbhwC86V2K7Y29MR+RTI82U+c
	 9PmWpK10TbgGmpW8XTOo9bW0u1uW34w66bRZ58y+hvalniYA3ED+CfnfF5PCCpL3xHMlh
	 opPIrnqx92ldki/ZFXR8FOiMGd2mxoraPkIjlYEeMUwTU9DloVn0/yJ+62F18jIuBlTE7
	 g8qVn/vKF+uuqJh5C1dlwgnLKB1EbHmz57TW0dwZ6NCjSgkiKgimzHn4vqr5gHGOECA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ilKqV7Hp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC5B606A31D;
	Tue,  8 Dec 2026 17:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ilKqV7Hp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U1D8bwOO80EHv+M48twuABNysUY0mA0YQM88nn+iFO/ygRyfbSDF65EY2WoYm6O/hGHdLaISFR4DIcLF/mUVDegfTGe4YT1Bk8iUorH5/jc5ffDLsftnGnljMUYmsj9KABkzwapfvwEgzjLjYK7QKPrdFenlHi9MwvXfYZ/YgO9BOqp4RbxtIP4mnYTaUYhqam5nctyr8DFjcaZGBxYNX2tFM5AjrpYHg9X/bA4ujF1OCqM8nyfL3QZx+NXDfyvJqrJsORhnqWUiavJpGRJjAeQIwaeKPfWhlojZkKqPSTyi6VVLSCPzpZwcnG1aMONN/U7yMoe6CC/Z8bv8SyfSYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ADbqJsrVNYCQZ6noZalJ11Sj4LmaHpYUdXDKfTIR/6k=;
 b=lyfRjDqUXTccMxIz+en4T5CCCU7y9k2vSm4nV98/oSuRS7b3UAKt+GBif7CLc2o8gWYGnuDB8eDv+MrFNzl8rNYRXj0vDmM95Mf1R4kZyaVNf1RFxTqFKzissuyMJNjUgr/4yvez3Ns//n9m38FLkoN8Pctyfy3YdBR7uIGMRtS6xhXWx1rNux+j2GKt1wIFKR6tvW8fPPz8ZlK1+PY0J5qoyenCECNxxgi2MN0vxL++sPktPi4Kuvv2c8eAawR6vnj1ieyGyi/fjf0WsSuSAuWJOnyY5n2SJrTb85Xi9plFP4VtVX7YBcdScwig8SrL88lbNW0lEOWew/zjJx6gIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ADbqJsrVNYCQZ6noZalJ11Sj4LmaHpYUdXDKfTIR/6k=;
 b=ilKqV7HpKFzSekaJZ/cUozmVitfEYNbNC+YyfKVpdPvuaarGobZeaU/WcRE3dz4K3/Azsv4XOu6IM4KTlobupbEZ0tzVDIigXSj5wuiM8ukAEnGza6G4z9L0ndRw/cKm840JivN6Y+QpPRW4yE1FA/iaqh2GTrOhKnXrKfCjXXg/ltODD8pISqvMaCHn+UWguDvmKe338TCjkP3+bax3ElH9UVUooViOHz73SW4t+USDH9rXZLsIj7gGB33UpbnrBzvPpDtf0t1OgU/v2eo2YaFbExEqYBPdZYaOIkp/NQWazLp4AtE4MNv8k8h1dKodcHhm2U8JLq1q6lgIREPUEg==
Received: from MW4PR03CA0196.namprd03.prod.outlook.com (2603:10b6:303:b8::21)
 by CH1PPFDA9B3771F.namprd12.prod.outlook.com (2603:10b6:61f:fc00::626) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 17:33:28 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::80) by MW4PR03CA0196.outlook.office365.com
 (2603:10b6:303:b8::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:33:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:33:28 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 09:33:02 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 09:33:01 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Tue, 8 Dec
 2026 09:32:59 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Tue, 8 Dec 2026 19:32:58 +0200
Subject: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set ID
 in query port
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAEk/GGsC/x3MywqDMBBG4VeRWXcgCWovr1JcpOa3HdDYTmIJi
 O/e0OW3OGenBBUkujU7Kb6SZI0V9tTQ+PLxCZZQTc643jpz4WUuHQdMfpszf3hct5ihjKt3pn+
 cbdu1VOO3YpLyH99Jw+I5omQajuMHV2+GF3MAAAA=
X-Change-ID: 20261208-mlx5-default-q-counter-e9a206b71454
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Maher
 Sanalla" <msanalla@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>, "Edward
 Srouji" <edwards@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796751179; l=3556;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=E+3AmYuIcXMfrTa1t6z/BQPdXMOu7CLuGGiKpzFZXBY=;
 b=lf6CvPND2qen1q+zVh3j51GOhr1dF0F3Uh2ORBiNJig5JkTn5zVZk9Yy9bCz2SRV8ueARbSjE
 x16m9D4X2BmC9I+eZpnO4Wk+GWSKtehK8hv2SQ23VlBN34KuArQoNzu
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|CH1PPFDA9B3771F:EE_
X-MS-Office365-Filtering-Correlation-Id: ab164a8c-1603-482d-b556-08df55515ec0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|260925021911599003|261102123227099003|10067099003|260925022911599003|260925021311599003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MOSMZl15xoq7tDInNUdqv1mVeihl6pvWrQAhFkbv1sq0nOx74XT2MkqJD8oTzzNYLXomSPCjUNZ83TqEAyISmYTKA2SIllSSsjGhiZVcZFGUfw6QDk//WmKXoWF6D28oQFk5nElfdKEWwkZ4AKlzJN9U+q9SISDDRD6KIO6C2SCM1+oToDqqVaQE8bK13vud+1b9pYoB2crluUHy4DkmwHia3eq02pARK4GJt7DnwRqmywWa4QX7sARoLuaTA7sZAJaWFx2s4QTnf4yEy3d0QrJxH8e86cfLy2dr4oaPpikYF618bsmkE3e2F29LWuBsv27MKObcbt0KpnN5lP/PFSi84xauQ3ukJ33By+xOuE7DAOEr+iXhu91FeNLwnO0u55HpqiG+1g80lPzghdHbszvtSGvpkYGJTWyMxbIBIDwzXR/vcBnqEKREa9mjtWDeXuTcybcA8zYOUl63GJSrRrd8Ivq7CfpebWHqhM6KXYrImuHa9JRsHEFKwuJP7tv2V2QJwHSDQpNzPrxGoAmuDaLXvg4u5qwooZeDrlGH4CdkJ1GsP1T1EzU0ZTxtG/3A6J0iRfdDCE4bh5bseLrT0EASrsDq3Rygdx+zc7Uo55t2LnwZG/1qx4Fq0kROHNJhxqrwa8mzAVR0bEw5pp8tYRzFdngr+S5OvbX99Qc2SJcRYXxKpGNin6Nrl9a21eyVplJXjPrjYN3LOF2BRJWDsA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(260925021911599003)(261102123227099003)(10067099003)(260925022911599003)(260925021311599003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1YafciNwEAjiNtuPBSJuqn8BHmvFErXwEdcINMNdZU03+stHf03bmWAnB7NfCWse2uFm7CzGRSQQT811LO8bkhkCmZtw6viRJRP94t4M7nMGZjw40o/5/btOXla56jym+8V+8izq/DsJUXMrt8W09ROymRAwG1oyb5PnJllfj4jiKT0/9DcIeCN9x4ejXZdSrSGtsIipO4JzrgLyP5zLjK/Uv/XXGe268tVmWqYzyiMfGsvJKTchQvu8j5M4ROXiydwgIxIpNFoUORGSSK5HcNoMIWTvdxdsPFJSekEy1AlcpXpFQZuE1s6ydYTlOLMfzjdUh7G8XbJ7MGc5Cxh7Z2UPbhSl/8sWgFLlUE6LN3V9mvbguOWVePJ4KrVxD/mB8plhcJt6G/CjCXROBTm5ohwNd1WC/UmuoW8EkwMF2EUVDf80SVvU2uEnKJqp9npA
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:33:28.0020
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab164a8c-1603-482d-b556-08df55515ec0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFDA9B3771F

From: Maher Sanalla <msanalla@nvidia.com>

mlx5_ib attaches verbs QPs to a per-port default Q counter set at
RST2INIT, unless they are bound to an 'rdma statistic' counter. The
port hw_counters in sysfs and 'rdma statistic' read that set.

DEVX QPs bypass this. The application builds the QP context, so
counter_set_id is 0 or a private set, and events such as RNR NAK
retries and retransmissions never reach the port counters.

The default set is allocated with the shared UID, so firmware already
lets DEVX QPs use it. Userspace only lacks a way to learn its ID.

Report it through MLX5_IB_METHOD_QUERY_PORT with a new
MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag, in place of the
reserved rsvd0. The struct size is unchanged, so older userspace keeps
working and newer userspace sees the flag clear on older kernels.

Signed-off-by: Maher Sanalla <msanalla@nvidia.com>
Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
 drivers/infiniband/hw/mlx5/std_types.c    | 16 ++++++++++++++++
 include/uapi/rdma/mlx5_user_ioctl_verbs.h |  3 ++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/std_types.c b/drivers/infiniband/hw/mlx5/std_types.c
index 40048a64f2a08dea48622562d473b1cbe9631b05..0986027531ce8a4eb4b27221794c85fd360c349c 100644
--- a/drivers/infiniband/hw/mlx5/std_types.c
+++ b/drivers/infiniband/hw/mlx5/std_types.c
@@ -10,6 +10,7 @@
 #include <linux/mlx5/eswitch.h>
 #include <linux/mlx5/vport.h>
 #include "mlx5_ib.h"
+#include "counters.h"
 
 #define UVERBS_MODULE_NAME mlx5_ib
 #include <rdma/uverbs_named_ioctl.h>
@@ -109,6 +110,19 @@ static int fill_multiport_info(struct mlx5_ib_dev *dev, u32 port_num,
 	return 0;
 }
 
+static void fill_q_counter_info(struct mlx5_ib_dev *dev, u32 port_num,
+				struct mlx5_ib_uapi_query_port *info)
+{
+	u16 set_id;
+
+	set_id = mlx5_ib_get_counters_id(dev, port_num - 1);
+	if (!set_id)
+		return;
+
+	info->default_q_counter_set_id = set_id;
+	info->flags |= MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID;
+}
+
 static int fill_switchdev_info(struct mlx5_ib_dev *dev, u32 port_num,
 			       struct mlx5_ib_uapi_query_port *info)
 {
@@ -183,6 +197,8 @@ static int UVERBS_HANDLER(MLX5_IB_METHOD_QUERY_PORT)(
 			return ret;
 	}
 
+	fill_q_counter_info(dev, port_num, &info);
+
 	return uverbs_copy_to_struct_or_zero(attrs, MLX5_IB_ATTR_QUERY_PORT, &info,
 					     sizeof(info));
 }
diff --git a/include/uapi/rdma/mlx5_user_ioctl_verbs.h b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
index ddf05cdae8ebdda544672f370981f582a6d90340..bb62ad2e4b9893aa0e23c2ab198f46172c43196b 100644
--- a/include/uapi/rdma/mlx5_user_ioctl_verbs.h
+++ b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
@@ -99,6 +99,7 @@ enum mlx5_ib_uapi_query_port_flags {
 	MLX5_IB_UAPI_QUERY_PORT_VPORT_STEERING_ICM_TX	= 1 << 3,
 	MLX5_IB_UAPI_QUERY_PORT_VPORT_REG_C0		= 1 << 4,
 	MLX5_IB_UAPI_QUERY_PORT_ESW_OWNER_VHCA_ID	= 1 << 5,
+	MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID = 1 << 6,
 };
 
 enum mlx5_ib_uapi_var_alloc_flags {
@@ -115,7 +116,7 @@ struct mlx5_ib_uapi_query_port {
 	__u16 vport;
 	__u16 vport_vhca_id;
 	__u16 esw_owner_vhca_id;
-	__u16 rsvd0;
+	__u16 default_q_counter_set_id;
 	__aligned_u64 vport_steering_icm_rx;
 	__aligned_u64 vport_steering_icm_tx;
 	struct mlx5_ib_uapi_reg reg_c0;

---
base-commit: 1d51d64fd95d2ae784474bb524241395dfa9935f
change-id: 20261208-mlx5-default-q-counter-e9a206b71454

Best regards,
-- 
Edward Srouji <edwards@nvidia.com>

