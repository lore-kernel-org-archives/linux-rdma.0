Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325115;
	b=FHrrKQwf+rTWFjjbprg5ONoze4Bckgl1Bv2qMT5N4BnnZG6JAbdfSGPKat2js+XfuVXW
	 Ik5Qb5/S4gKWUTz+H7yhazZFmcU2jZAWLwXLZyffvox1oRjSN7lS2UYQR4XNek7aojtru
	 YOV6UfZ2mKrLN1vXdcgdzT8wmcKLPjphwtjsx0zOPLHO7ejMxPhekba8wCpV0b8PG5VnN
	 uXWqzte3wgmjNpmojrGsApR+meAqPrstyrHOOJTM1Efni/YGyO/0Iv8U7NyhCV47Q+0Es
	 QoLW0DquT8hCEptnFit6aFlhCw3yZqusLUfN89nr+gzP101d+L4PQNwpZBuum6FIrnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325115;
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
	bh=hNuCz+dlqNij1ALWJbcSnsWxaek3nR95LVrRHiEDBKg=;
	b=WUv7qUyNMFDKOW1f9dRRXIbxwPaz/kauGTwWSV03Qff91JzNV6CmghjLhQE5fnDF7MqK
	 oq3Mw0uH3hGkkKlQe2p2d4mVlvTk0+j9q/Xr4M1zLadNgDNXTFmgkhThRx3ZRjSWzSpld
	 INTtSUDHoxmMBQt1x9PbyAyb0B+oB/965WxYpyR2+RYubfi6wsvPe/KPnXzokjzqKIkxU
	 KH94ne1dUXpRU66aIdMKRK/osmVSWmBIuq5fAZu1vuh77iHnvQkIoCRznHIlizZEPHufH
	 UtMu1PdmHjnQpIe8EX8daDg5X7VeNEHAI7wTigStLSf0Z7v2y9a3IjdgKYywxSjBhqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="NX0/gLGU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.1
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012001.outbound.protection.outlook.com [52.101.43.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76980606A31D;
	Tue, 15 Dec 2026 08:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76980606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NX0/gLGU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hOuvYtRZQ/OH1Q+9/oNQMp8MVH0WTmNfZ+OZ6+wKzONCRrQiC3Opo8QkBpkNITQA83Rd0mpeiehRKQbs4SPothILjwQYI0oAXCcEtwPNA0b3Rn1r6kuKuqSX5D+l5BMfKls2x9SjYTFk4rWIMqTFgVS3YUW4TfbtDCCj4qMAxLD7Z1y83acYoRp9VH1HXhX0fH61lxg2BQv83zmkffvod+cPgYakDn3nagIwlBAKv9rMmVtEAFr8L3d9EvyvL+epqlJtM181oA13L25aQ4FeOKJ9QwCT72/c0gzbdkwxKIt/ZzxS/hkW4TPTQ3ghgHx/65vtimqNJ+Ok1faFdeovog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNuCz+dlqNij1ALWJbcSnsWxaek3nR95LVrRHiEDBKg=;
 b=gLgjhsb/952Bmp7Of/cjlvcAmdxW1zMDM24TnxiBFERnYGPZ8YCSIc0SpUDx7bX9juL1gnVrYOoCj9MerN7oluoVghfoshmrOuh2urcfFjo3iGilYXlKzypL4KUzXoW4zKo3r3MtaeTDlob/3zCblkwQj9z2/QubU/208EvTPA/zp1lgds2UT7iiAYQuzvRS9bExERtLkmFuPgAA7HTLS5MNMJkDlHmwq+NMY1s/QMoozGKZjoxFCBIPlyRxSshyN7pYK9Qt9lKwx8OGndNr1NQ9VrvDXZENDAd6wQaeC/Rsbvglc+X8XStMkvGvXL3vdepA7ErbkI48C3fTx2Qayw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hNuCz+dlqNij1ALWJbcSnsWxaek3nR95LVrRHiEDBKg=;
 b=NX0/gLGUZWV1pCZmj0iflqSEciCNx7C7Nnk4XsMoA1U5uV+xUnIfCkJfKnuT8c0flHURF4m+cVC0A+doAEM+Lphy2NBQt+OXnOLJIQekWMKFMfvEWevdXe+WR3g7ORos6261jS6CRLRJ2T5weMaPAhQBSoVNxcfMzVbMueXkIcCiTam9XG/QhCcLiwrAZ4QgtpAZ0AJ/HjhLP6n94zyEblbiCgH4OVwhYhePLBp5+2S6h6hs5T4uS29aScrB8I9SnqJ2qyOjfIM2Fqpf6aSbR6HyyEH3gYqRmmFao1BZpKPbaKr+cx6mT58tDVrCib/FXyV4objpcwE5pYgb+L2DFA==
Received: from SJ0PR13CA0083.namprd13.prod.outlook.com (2603:10b6:a03:2c4::28)
 by IA4PR12MB616689.namprd12.prod.outlook.com (2603:10b6:207:12a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 08:58:31 +0000
Received: from CO1PEPF0001885B.namprd02.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::53) by SJ0PR13CA0083.outlook.office365.com
 (2603:10b6:a03:2c4::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 08:58:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF0001885B.mail.protection.outlook.com (10.167.249.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:58:29 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:58:13 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:58:12 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Tue, 15
 Dec 2026 00:58:07 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Chris Mi <cmi@nvidia.com>, "Cosmin
 Ratiu" <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>, Kees Cook
	<kees+treewide@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh
	<moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>, Parav Pandit
	<parav@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drori
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V2 0/2] net/mlx5: Add controller number to SF and VF phys_port_name
Date: Tue, 15 Dec 2026 10:57:32 +0200
Message-ID: <20261215085734.835083-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885B:EE_|IA4PR12MB616689:EE_
X-MS-Office365-Filtering-Correlation-Id: 264b0187-1e58-4b80-4e7e-08df5a899709
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|56012099006|11063799006|6133799003|13003099007|18002099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gbG2zyxkWdcVkESs8MDBsCGq3bGMht5iodtI54lOgH+OPvfseOT27ftNazOzEDAg1zZcec7TfCONARXug10EccoVAbGd5jI3BloeVesZQqSKXxdTOLpyFXwC8/2qLGC/VQqrNlQDzNmDORSewRVeGvNa4zci8h23hGRz4tiwImgEdGeE68Kx8lRCfj4eXD8S+uKGKJbL1XA4450YM6QLoXopgDcDAf3pQOo//cMmxBNCcFyH1d3odOKX8wehT4DzSGNNuuQrZPYlKi87JB6tCLTAqWntGT6JfoTYHMuOy/el5a8DFwpvfwZRmbU2mxQq+uWsVRA1/t8lkdRUC08fbfj3WKNXGCqguEB2yLO/4UDUvZWGIFkZSLx1H1QW97ML/Ep2isLfC9oLhtnSolHmFoB0zH2db6MjJ2Jbl2CZHd51+PThYNzryACiEysYEFlthVmg3lVdv4RZLbFn4Gsr4zEIW1bOD46qoVte3gt7YeEHbkXSOS4J4mdTvh8xeoh5TEtjN0mCddDpDhWnxpPW8kwrhXveho2cEr9Qq6GdRAo0enYVRsfeR7Z/mTTOBUkyWZyT5zLh01jqQbg9mmEPL3m6ERZhXqWMOTff6zoOHDjhvpGvleMr8LaTNj3MQxcVU5nWB9mPVn2H0PF6f5SCVHepiXbfxrCGLp+rTcuui9lwea2gcLObqpkPYRagVrEK5nYCZD75TvSDT9OQ5YTCAg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(13003099007)(18002099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KEPY9lsxNzdWlGNYATQDqjEj0VfzhPp6kiC82GuFu9FuDaA021kBNbE6MINLRQLtyDNBq+jlMzndnGm3i9sjJ/oGlkg7creZ9LO84npot0OHbxG6yknS+J4gYy2vi1VpO8rStVcbJsG2BUj360kPPh3C+nY5b00+5HZdXU1V7ZMTtURGac0PT9tUay4KQoBLifVeGC/9Ro9zpQcl+Shl+WNMYc3NE8DhOw1x6+7IrDB8+eZeZ0EOLfZXPJf2kg7b+IvJ2zrzjylYmlhq0VJGHXCYuDwIoFPg67zJcFWpVylc/GUh6bxBNgTPk6yQM6sFROHMIX678N/SPYRz11Ee9aHcJ6m8W0U+/TFOrle4NxEkLOCOgj+bF7EgH8JuQiMnyhFs6oTpMN7v2k2e70Yk5owFwGB4kVRntK5OHLkVG+7tS4r/PsllihmU/8enAP9C
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:58:29.9696
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 264b0187-1e58-4b80-4e7e-08df5a899709
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB616689

Hi,

This series by Chris adds the controller number to the phys_port_name of
SF and VF representors on the non-master PCI link of a BlueField-4
Socket-Direct topology.

Today the controller number is omitted from phys_port_name when it is 0.
In a BlueField-4 Socket-Direct topology there are two PCI links under a
single eswitch, and they have duplicate function numbers (pf num) and
SF/VF numbers. As a result, SFs/VFs on the two links end up with the
same phys_port_name, for example pf0sf0 on both, and cannot be told
apart.

Patch 1 is a preparation patch. It passes a pfnum parameter through the
SF hardware-table allocation and free call chain, and stores it on
struct mlx5_sf. This is plumbing only: pfnum is not used for hwc
selection yet, and the controller/pfnum validation is unchanged.

Patch 2 gives the non-master PCI link its own controller number, read
from the MLX5_PCI_PF_TYPE_QUERY_PF entry of QUERY_ESW_FUNCTIONS as
host_number + 1, so that its SFs/VFs display the controller prefix.
Since the self PF and a satellite PF share the same controller number,
pfnum is used to locate the right hwc table. With this, the SF on the
second link is named c4pf0sf0 instead of pf0sf0. A user can create an SF
with the device controller number either specified or omitted, and any
other controller number is rejected.

Regards,
Tariq

V2:
Addresses below sashiko comments
- Reject an explicit self controller number when phys_port_ctrl_num is
  0, so it matches mlx5_esw_offloads_controller_valid(). Remove the
  stale "Local controller is always valid" comment.
- Add mlx5_esw_sf_is_external(), since a non-zero controller no longer
  means an external SF. Use it in the esw changed event handler and for
  arming vhca events.
- Record pfnum in the SPF hwc and match on controller and pfnum when
  looking up the table.
- State in the commit message that the device guarantees pfnum is unique
  per controller.
- Rename controller_num to ctrl_num and phys_port_cnum to
  phys_port_ctrl_num.

Not addressed in this series:
- devlink port attrs are not refreshed when the shared FDB is created or
  destroyed after a port exists.
- port_new can race with shared FDB create/destroy.

V1:
https://lore.kernel.org/all/20261125212032.243064-1-tariqt@nvidia.com/

Chris Mi (2):
  net/mlx5: SF, Pass pfnum through the SF hardware-table allocation path
  net/mlx5: Add controller number for SF and ECVF phys_port_name

 .../mellanox/mlx5/core/esw/devlink_port.c     |  24 +--
 .../net/ethernet/mellanox/mlx5/core/eswitch.c | 143 ++++++++++++++++--
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |  26 +++-
 .../mellanox/mlx5/core/eswitch_offloads.c     |  17 ++-
 .../mellanox/mlx5/core/lag/shared_fdb.c       |  58 +++++++
 .../ethernet/mellanox/mlx5/core/sf/devlink.c  |  61 ++++++--
 .../ethernet/mellanox/mlx5/core/sf/hw_table.c |  62 +++++---
 .../net/ethernet/mellanox/mlx5/core/sf/priv.h |  12 +-
 8 files changed, 337 insertions(+), 66 deletions(-)


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.44.0

