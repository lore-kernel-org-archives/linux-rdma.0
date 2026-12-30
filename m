Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657411;
	b=Gi7RkMi44vhTZ047Gl3lZSTVofsZORrjA3IijfS9jInrIpZ1Z/vmj2/W2ahs469ys/Ie
	 0ztPuzqH9jziglsfvIgiTQy4vGyaJCsuNmyjHwflvqRgijbg0fruEmAmvaATWXs4hpcdY
	 fLddLtQka1YjANeqO744gfQ833lM3qNhSRP2G5IDOZ0nXA1mMBIWaJ/DVlxG8He8WxEZ2
	 K6R87qHB3fuI2Ev6kscOIWYoJHgHFrkriZ7lDBms9KLSm/VJo5u8x06uw/iUpOZxpbL76
	 aOTwR840MYU1zBt3uYKe21FKZmxoaomu6nR5Vpt0kU/uCWF1eKTto/9oS4pUx2YFXuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657411;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=rbUbyN1vx9J/ncUwbZQ6Z/GEdLwtGbrLIrvGYkTJ0rI=;
	b=cBbZfIpcsRDAJI7SX+m7f2uCO1NAszcBBpuCnumT0H+XAmJbPcxJpI+xPA4+iuOIF0dL
	 ekuIutn1zbBBS6ojEkbaTpHU01JDkb7rRoIza+B7nnPvwuQZItf8vSHSfK9rPqYAqd8TE
	 aq674Lg4aYGudBqVypc/z8p5erT7YDh+u+Q9Vtm+KfC1EWFNAePBjabedpuOfLj9xqV8t
	 4olAnd1p3ssHChMKUNjTdTy5gLqddb2d2kJSMMzeX+NSX5vz2/Py9aD/gzhPEWguDbMl6
	 c/nmTKz5E8lHkcLeG0OWLonQmBt4JGJHY+1vUCVHGEG7DZ4H/c1gFS+sRPkMa57nW7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=me6eRt2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.24
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011024.outbound.protection.outlook.com [52.101.57.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3271606A685;
	Wed, 30 Dec 2026 19:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3271606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=me6eRt2p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=egt0Ubq9pxQei9f+1OCN/as6UxJilPOYnOVI2xcd7iwUnuelOX9oEmhViBOSLsQRfe/uQYTyUshSnnmtUBYZWfidTWXA9qHbrPmxCPnMhTEGeXmrzOtz2F2nIdB/p51e0HAnfYP9OCVJuKsu8orN3PrbQQcLwaGoSRqv9wpZKQy//hogTWhs+/VYvoaM9uFyAQG2r1jVRVXTtGWLUD2241sTh4XpGCOkXmI7A5VaQTIwY3N0dcJ/VWCCexwwSWnKFOn4kK1a22GcMMilCvBZvfTcBH0dMAr5mKaqFrZQWdTrl+xr1lOK6avpn7ntlpkPXmBDawfe0eoRlCxnZav71Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rbUbyN1vx9J/ncUwbZQ6Z/GEdLwtGbrLIrvGYkTJ0rI=;
 b=h7vhX5rz76k+tLlKe3pZXrNM0ZpDp1oXA5FI8CtVhz3rvH4bGlczRlIHHJpGMmm6ybwdcqnHGfxmAOleX1GY4F4VLBjME7HKG7T5CNwciv62k/QqIUmAGuVfBYu9HPIDUDXpxYGA43ITjE56NDTrNiIdDTIJvTgdzHtPYF+tb1e76Rra6L9gQksbTNJ/SXJAlRfSGGHJD+xabQaVeGSBaafXXrmZgaL1+sYEgQpjhzEqqZCFZT+KlF3tjYK1oK0W/KipWr51I6er16tQEkxJ1j8AOXcai65jC2NoiLpI06mMGD5UQ+qxLOSd6/zVQYOQFub8+XduVOWAq9U8D5NWMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rbUbyN1vx9J/ncUwbZQ6Z/GEdLwtGbrLIrvGYkTJ0rI=;
 b=me6eRt2paeaqdbGJ5QdHE1jnP2wU0Bnk1gJNtifwocVq/dW1udCEYNKAoYEFXebfB8kDVSaZTt/hk+AlkAFg72vP4bI7vGHbgN+3URTpzyh4eludlORdkQepgSX5GTONK1A4ZOR/qwzaEM5QIsOlkIeIBZLiwE2hkDIEZG1oZqQG2LC8hS3b1ZuTz0NfICNo7DzikrMLoxSgeyzIt6CRlDDZImUyQfwm/+5XQokW42H051dC78z3brmDNML42JVT0vNULo6u7KMJVioc7N/b2hGTNexRPAkE4E8AQVCsSI6mzlujWwi3F9RKY4ADWruC7A1MK+R2pCPAH4jf7nwA2g==
Received: from MN2PR15CA0049.namprd15.prod.outlook.com (2603:10b6:208:237::18)
 by CHBPR12MB307707.namprd12.prod.outlook.com (2603:10b6:610:33f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:03:25 +0000
Received: from BL4PEPF000003EF.namprd04.prod.outlook.com
 (2603:10b6:208:237:cafe::2f) by MN2PR15CA0049.outlook.office365.com
 (2603:10b6:208:237::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 19:03:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003EF.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:03:25 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:08 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:07 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 11:03:02 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Eran Ben Elisha <eranbe@mellanox.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, "Rishikesh
 Jethwani" <rjethwani@everpuredata.com>, Saeed Mahameed <saeedm@mellanox.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@mellanox.com>, Tariq Toukan <tariqt@nvidia.com>,
	"William Tu" <witu@nvidia.com>
Subject: [PATCH net V3 0/2] net/mlx5e: kTLS TX fixes for WQEs in flight
Date: Wed, 30 Dec 2026 21:02:44 +0200
Message-ID: <20261230190246.2054998-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EF:EE_|CHBPR12MB307707:EE_
X-MS-Office365-Filtering-Correlation-Id: e73327a7-d830-4e6c-8405-08df66a794d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|7416014|376014|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wfXKa98vcsGttF7L+sOujFWLqlcbJVSLOg0eAg6Lxy4ozyLAMbC0SixM9wq1akxcfnaiD0XXzpgZFMsbbPYgqwTpuf9f3KWvlTGVtvtTv4bM/ap6cRGr++4AOKnNSYsKve/UUloIblAtl07i4wkgaVxiupmuywTnAnwkuRW46Brsl3diS+30xllVKKB2Q3CcwQJECCg5/1OCBI7H8qWeqkE/hHvdbPTQu2sdq9gpUnONOYvS9Ux2IpaQj7NVwtDIr/PSGIj+6fj1qpY74uvXiYj5po0G3CUD+f21WEOXKvEelXKGHIhghnfflBDxFKREqBm03Bmdd1+D0HACAooujVArv7hbkFb0Of69FhpdD2C7MFknFNircu+T4sWzDSUxFR0uC2vEKlnT7ro5DDeymjZi2gSKj9WHdLz90erR44AYNqM2GAmYzTsURdszaVVjd5sAVMmGhkijfIp1H1yCg8YWw/nsCdhBCCJgT7YPPT+GSu9vm+qe0W15XhmZXd7/drLJgMpWGWPUPXlgy4sRA41GB2kTSGDerdevmNyQUme9C2l9Xr7DoNqvCwlFJKwT4CHbKqqVXpcngcqsz65RTxeVzfPcynEDtN5t8/cAqdz+OFnlMxCTxutGQoZoYEHn5URu9iTE+KFhVWVzdWhnxQEfHdp43NfCKEIneZDAiVGLISPPr3njU/YREahqjgCU4yFxAz3FbLkMMHdrOqjZTg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(7416014)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KiHBjwPBdFQwtPmledy0VenCMzYyxDQoyRt4vBabAvz3dQ735/Quj6jX//AGhAvSJx0hybVeY8msQAMED1HKzJ/hR/sJNk7t+wpM7Ah1IRswIwcI20aoQ6PyA+/AKqJyCuXm+p9Rk5hkPB0whh8Y0qq9mCpxgBR9A83vlsz+a9fmDx2bA2RtNUzJfJIPPbByubtKh8nL2AUABgSGSgwA6QlvHpJ2BPYzdxhZ0ZDDHdN52rIzm/o07Dye4ScpIgpIpKNZUWZofVsQO+P2ltTz2KdS216ym7IwWJmmbHuVMC+F6nbXaz+zcF+JWwXwXrralhnqKed4azzzpiua3jpVuBiix+dkxUTcOkoVYbwdkwdwMTE5mwreX2wYyLGqbMV0VZYDigiALZNc7Z7/amTRAMIXzv5TIDtwsOGnFYH43bUpi3En94BGm5bPjjmZmiZ3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:03:25.0901
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e73327a7-d830-4e6c-8405-08df66a794d7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB307707

Hi,

This series fixes kTLS TX offload cases in which the driver releases
the device state of a connection, or takes it as in sync, although
WQEs that were posted for the connection did not execute. Records then
go out wrongly encrypted, or the TIS and DEK are released while still
in use.

kTLS TX WQEs update the crypto and record tracking state of the
connection's TIS as they execute. The series makes sure that:

- An skb that is dropped after WQEs were posted for it is held until
  they complete (patch 1).
- A connection whose WQEs were lost is resynced fully by its next skb
  (patch 2).

Patch 2 fixes an issue that Rishikesh Jethwani pointed out while
discussing kTLS TX TIS reuse for TLS 1.3 rekey [1]. The bug fixed by
patch 1 was found by LLM-assisted code inspection.

Both were reproduced on ConnectX-7 with a software kTLS receiver that
checks every byte, and each fix was verified:

- Patch 1: failing the SEND DMA mapping of kTLS skbs released 70 TX
  contexts with WQEs pending in 60 seconds. With the patch, none.
- Patch 2: with the same failures, 1011 of 1043 connections failed
  decryption. With the patch, none did.

A note on patch 2: an error CQE marks as lost every kTLS connection
with WQEs in the range that it retires, including ones that executed
before the failed WQE. This is the safe side: a connection wrongly
marked as lost pays one extra resync, on an SQ that hit an error and
is being recovered, while one wrongly taken as executed is encrypted
with a stale state.

Planned follow-up, as a separate series: keep a kTLS TX connection on
one SQ at a time (patches 5-7 of the RFC), so that its WQEs cannot run
out of order when it changes queues.

Patch 3 of the RFC, which posts the TX context params only for skbs
that use them, waits for the outcome of [2]: with [2], an skb without
skb->decrypted does not reach the driver's kTLS TX handler, and the
patch is not needed.

[1]
https://lore.kernel.org/netdev/20261022181751.1349984-1-rjethwani@purestorage.com/
[2]
https://lore.kernel.org/netdev/20261210184843.1791918-4-rjethwani@purestorage.com/

Regards,
Tariq

V3:
- Patch 1: the commit message quotes a reproduction on ConnectX-7.
- Patch 2: set the resync mark where the resync params were posted, so
  that a late retransmission of an acked record does not force a
  resync, and keep the mark when a marked skb was not resynced.
- Patch 2: keep the TX context at 128 bytes.
- Patch 2: reworded the commit message and a comment: on a drop the
  posted WQEs do execute, and the driver's tracking no longer matches
  the TIS state.
- Cover letter: mention the planned follow-up, and say that patch 3
  of the RFC waits for [2].

V2:
https://lore.kernel.org/all/20261228113918.1124862-1-tariqt@nvidia.com/
- Patches 1-2 of the RFC, for net. Patch 4 of the RFC was applied
  separately, and patches 5-7 will follow as a separate series.
- Patch 3 of the RFC is left out: with [2], an skb without
  skb->decrypted does not reach the driver's kTLS TX handler, so it
  cannot post the params of a context that it does not use.
- Patch 1: hold the dropped skb on a NOP of its own, posted right after
  its WQEs. The flush that follows a drop rings the doorbell.
- Patch 2: adapted to patch 1, with no functional change.
- Shortened the commit messages, and added Reviewed-by from Shahar
  Shitrit.

V1:
https://lore.kernel.org/all/20261109114734.2087878-1-tariqt@nvidia.com/

Tariq Toukan (2):
  net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
  net/mlx5e: kTLS, Resync TX fully after its WQEs were lost

 .../mellanox/mlx5/core/en_accel/ktls_tx.c     | 75 ++++++++++++++++---
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 19 +++++
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   | 41 ++++++++--
 3 files changed, 115 insertions(+), 20 deletions(-)


base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.44.0

