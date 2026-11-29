Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974169;
	b=lLwxZSftXuTrurBvQ3olk30T+9SeC/VFfHopT/ev67h4G3h0mLjQa8lrb4XXrCP0JPWX
	 Ber2fTwivBqV2JSXOAOHLigWll23w1vIo3SaO0VnW4f2yYDAJg8DEQR9Q9uo9UlJZf419
	 skTjfkU+Jm/xKtYj5Bi9uQrZLfzx80YCvQlLrasyp+zy/RGpppssO/VkRBwDHEvoTer25
	 kjYJb7nuASYRHOP2THLEOaGcwBNsa6BGGhVafGtZuDXKxjQuPyRcwy1LEVjEwlYvWDuCw
	 H+OTpgfkbjfERKaKnp4woMZyQtnFfwbfuiywZfhSl0560KOjO2DfmPEINXI5jEfzxtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974169;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-NV-OnPremToCloud:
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
	bh=EHqIn7NdWJMmr1lFl/2YCqLCwb2oYf/jE880yz0me2A=;
	b=l1i7RoOTAgPZ68BKGZTj7LbTgakiT2RAOo3jZRaDklo1fntsM5anCuijKaBCY73Mq8vz
	 62L9rRR3bFQFDx26AGQrbyVS0+wjtkvOCz8ZmoXPEOMBrbODT7JH7zJh2zpzCckhQARtv
	 7TyVIM6jR0yhqZsruhsYqJoKMFmExkkjz66N0fLKls8JWINRr4JJd0nw72nHMganVcU60
	 F0hgklPWpi7ufLvcnt0ET+XfV9OyTXgkydgeUVn0aZaaQiOM/0/BeO74UMSKOJhVL6zos
	 e4XiyP1txZ+Yt/J+BlH7VIs7LHnjjjU8yn7bDD/9X0ExWhjucCrEtD/1LNiHXlbbVMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oo4ZjEVc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE76606A32F;
	Sun, 29 Nov 2026 17:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE76606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oo4ZjEVc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qYQaNgV5ALalMdZn52rnJUjk/+5hSrJfmBBSkr5CUXrGleRsN08+mGZzOasdAVIsKzHwFbiW14XkZKckBJ7VS0xndpYSWKd6NRVsEgTOMVm0TMrfET3GI7WzbelDPMkUEbf7mktP1x1UiOENgPA01V+83uH8YG+SSAsXGp/iliA3jH1hFlGN+s+tM2bIcPmJcT4xjlQK/QhjigVemsWJhFsf3G6hUddzJfSwLfDoxMBlAYB2ZEXtZ6mjXtM5rIIuTGqu95YnUASlPGzSQxGgZGwTf9jeXSsI4Me1ewN38POr9yC9yz2pXPEorFlAT5KutWWMpM03tuZ0iHimd1UZNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EHqIn7NdWJMmr1lFl/2YCqLCwb2oYf/jE880yz0me2A=;
 b=aHdwuF3pqLiL8f64cgv252K3NBSyDNKI/0Mctt9mkAt9/j2+p4vtNgZYpa5RyxNQfhTTtZzO1MHobpUcoLZqfxRexuR5IOa1aJyJ4MAcpr3NlBzZG6VFP3yVoxu+f09j99AWErvR9C+H+31l5UgVVJRLLDJ2EV/ItgNzt33nF1T21XkHGuJXrZVsiGfnSRWFC0YT/L6V1u8y9snzklZo95rJyHci0CnrXE3jJCw0yTUFa/wcSzlJDmKXeeXfLETithNsYL89UCDr1EnCL0ckufnM81HwwjKL/1XsgKG+9IUDUcusbNnLJMZvNdQZf80yS90jjzuLtu5x680me/xWhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EHqIn7NdWJMmr1lFl/2YCqLCwb2oYf/jE880yz0me2A=;
 b=oo4ZjEVcmoWP69dWJyg0UlLVSigJXd3PmqTzjftVvW6YAnjtDI8Q74g17RkP83QkdmQ+5rd5krYz3MA0vnGJwqLWy3LTLDflB1pmh7xYY929tZDIbZW+t3jTgzrSp79c8WvX5o8hPjE5oMHwJsZZ7b4Cz272xZgcRYAa8aZDiCY+iNj7IkBhFQRJYbx7m994K/DZ6fSaVa0ohLpf0qMexOxq4/6b9wdNakjoFtOcqJxiIpmFYPBNWw3MrEqeHwov7JDK7k1CPc9ExRz2oO/aMGRgkLa0MgyqhnIkudK/WpccL+HPaAfsu1VDGJAtOLBjnp84SI+gjdr4iQfK1sawgA==
Received: from SJ0PR05CA0131.namprd05.prod.outlook.com (2603:10b6:a03:33d::16)
 by CH3PR12MB8187.namprd12.prod.outlook.com (2603:10b6:610:125::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Sun, 29 Nov
 2026 17:42:44 +0000
Received: from SJ1PEPF00002321.namprd03.prod.outlook.com
 (2603:10b6:a03:33d:cafe::b) by SJ0PR05CA0131.outlook.office365.com
 (2603:10b6:a03:33d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.2 via Frontend Transport; Sun, 29
 Nov 2026 17:42:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF00002321.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:44 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:31 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:30 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:26 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 05/21] net/mlx5: Add macros for reading log-based caps
Date: Sun, 29 Nov 2026 19:41:30 +0200
Message-ID: <20261129174146.34295-6-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002321:EE_|CH3PR12MB8187:EE_
X-MS-Office365-Filtering-Correlation-Id: e68ef489-2eee-4834-ad16-08df4e402c83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|10067099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	+wWJ3TBVtVBVfnokGrqsza107jEKvPwpkRm7h+oTTC16Q30lwW0j7GirHazr2K7e0H4QXbNMhZNm5uA3edfXbNGpaEFd6izeIVc1j/IymT5yyUqV83uzCjfEHaxfuNzp4WKcJTKqUulU4GYRHVC6r7QibMaMnZaiE/ZeEu0tY9PYiiJaGc/AlJbD1PKEO/hDuxAR+nltU6lLFS53AcItojmSl7ulXckvjLicyfvNVvvkgTlLbJgDygs7wHVRxQbWHMwnpyirieYE9hrOs3/dcTFTPc3a2El4nxz30RCOKcH5ivbb5VAESgcE0bcTmUYWCWe0+Oq5iVr6ylV56NJEKFsmXSmf5xhVOkgUcj7qM2GV6ZpX+DZCRqpQCYWjF/6vx2WOc1TyHGB2In+3xcmrxG4IiULjpn1zaim08LhjP5qbhwjsKIRR8wA50gJQei3iM3gsdJafidSXAuCB2u3XUSJ7gjGLbDlCGQa0nKX/qkTISA2unvfhXX1MbI5QwAZj85yzc4QGpP84zDfiUrwxi44sB6pgDuCO1iqSxDWPVf2xGRCeZWlOBO/GCDBFSqaFEqbL1JQbZfkT8Khv9IPozPdFJPEOa5ZmlsfWnS/mfh6ygKL5NDFBaLcZGDbAPrRjjaf7+5+a3N0LUp/DP9kUmQlgje0OuX2qFgAIfMuAaxcztLeddSe4b8ge7bzt3foNmSHO+YEwKbPMGf27TbIZ2w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g8V/X1KB7P4xbN7dk9kJDMCYBozPExrIYyOF4b8O0Ho2O6Mc8h/9oZcf6iaWb0JPPC3XxMI3Gz+UKNaZyMTXKhjpT9Odm4wVO17kifk57dAQ8QN7Z6VBWLATtBMEXAv+VCDtfdfMenM+T0/eorGFWkqTXdWeKk0mIrAQ8LFYFhJfYiACo90EORh/rnF9EOwhjcuhwE0aPxWYEwO2ozyl+0fnUYqEUVi3jkmx1DaLaQalxzW2LdVPvKYuixPjZq4bWy+67HkQqWpbc2j+aW1KKwEPcqcvyFGEs/MO2goCNQ4rhQH+AkyYTl1Ihf4KgPAL2QMjwbsApby3+/e3FQPCDMTaaJDIN13uMscR/49+cvMH4XzpxcZbLUd2brv1zeWK/FGevK0028vomOB5NjanVwwnAkqUa2AFstC2/ERwF0T1x5SaBvB3gjl2u2z6V9IX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:44.1358
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e68ef489-2eee-4834-ad16-08df4e402c83
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002321.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8187

From: Dragos Tatulea <dtatulea@nvidia.com>

Add macros that can be used to exponentiate log based capabilities.

When a capability can represent more than the used version (u32 , u64),
value will be clamped to the largest representable power of two.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 include/linux/mlx5/device.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/linux/mlx5/device.h b/include/linux/mlx5/device.h
index b82cf2d6330c..07036cdcfe9a 100644
--- a/include/linux/mlx5/device.h
+++ b/include/linux/mlx5/device.h
@@ -38,6 +38,7 @@
 #include <linux/mlx5/mlx5_ifc.h>
 #include <linux/mlx5/mlx5_ifc_macros.h>
 #include <linux/bitfield.h>
+#include <linux/minmax.h>
 
 #if defined(__LITTLE_ENDIAN)
 #define MLX5_SET_HOST_ENDIANNESS	0
@@ -47,6 +48,16 @@
 #error Host endianness not defined
 #endif
 
+/* Largest shift count that is defined behaviour for a value of type @T. */
+#define __mlx5_max_shift(T) (BITS_PER_TYPE(T) - 1 - is_signed_type(T))
+
+/* Calculate 2^@fld from a log2 cap field. Exponents that don't fit in @T
+ * saturate to the largest representable power of two (not to the type
+ * maximum), avoiding undefined shifts.
+ */
+#define MLX5_GET_LOGSZ_CLAMP(typ, p, fld, T) \
+	((T)((T)1 << min_t(u32, MLX5_GET(typ, p, fld), __mlx5_max_shift(T))))
+
 enum mlx5_inline_modes {
 	MLX5_INLINE_MODE_NONE,
 	MLX5_INLINE_MODE_L2,
@@ -1096,6 +1107,15 @@ enum mlx5_qcam_feature_groups {
 #define MLX5_CAP_GEN_MAX(mdev, cap) \
 	MLX5_GET(cmd_hca_cap, mdev->caps.hca[MLX5_CAP_GENERAL]->max, cap)
 
+/* 2^cap for log2-encoded general caps */
+#define MLX5_CAP_GEN_LOGSZ_U32(mdev, cap) \
+	MLX5_GET_LOGSZ_CLAMP(cmd_hca_cap, \
+			     mdev->caps.hca[MLX5_CAP_GENERAL]->cur, cap, u32)
+
+#define MLX5_CAP_GEN_LOGSZ_U64(mdev, cap) \
+	MLX5_GET_LOGSZ_CLAMP(cmd_hca_cap, \
+			     mdev->caps.hca[MLX5_CAP_GENERAL]->cur, cap, u64)
+
 #define MLX5_CAP_GEN_2(mdev, cap) \
 	MLX5_GET(cmd_hca_cap_2, mdev->caps.hca[MLX5_CAP_GENERAL_2]->cur, cap)
 
-- 
2.18.1

