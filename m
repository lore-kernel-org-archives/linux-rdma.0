Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325130;
	b=PZHuNjZjK1ycRX+bHPaAcHJDxOl1Hep4IvyfWDWIoQbP0gWfoebmt7vBXB2FeWAQhajw
	 apRHFwPr0GU+81T1Ar+fvjwN+OMmIHBKjfNfLaXKZ+j7S8h40BetQ+fxe7hARZMOL85cB
	 yrSPkU55Ovw/dQFhToRvWZwsO55mSggy5MLNvbz++auDscjeANLeEWuhVRrMf/Ytlp51x
	 LjMMJ/7W82OJN3R3aYWC04oJ8eSc2biRApqieXIjweUsa1/PwVVCu34bPu7/BwcGwVGnB
	 m3r1Cq0BD/S1ayknmd6hfus55aNSiYTlh8GHLTaTMtfUwyyfWZlRcoC3BUDx3cF2Dbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325130;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IGWFBrAuwY/UXTjd6KJFPEEjyKpmOZ5nPJ7+4YgfjLI=;
	b=0qjzMUj5+/gq0u2qIK3VMTb82SlB5cpHCcND3pbZBJNxTgg1+Us/QbFhGYBotpqnZQf/
	 76m9ZbZ90kGPy36FVn8hEJVbEeH7OYXWHPjiZQwkuAkzeGmdu4HDRrQlOGigt3PnMOZi3
	 SvrTX0CcUOR9/DT4CrmzlxnAqlsrMeuTnrL18Xk5KnSFXckq7oz6v373O44U3zbsonlVG
	 4cHLFZDvNsoYkM/axBe9bzKKCwzmvKVcqrOlrdIBpqCLZG327H3CIx7BZFswwmLXuevfZ
	 VtOcADHaXnWSJYRpzXIVlqW3pOpdNm9ac3ecWoyjLeiRhdNGruPM6z+fhJzt4exsMRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y7pM0ppd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.38
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012038.outbound.protection.outlook.com [40.93.195.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE1606A327;
	Tue, 15 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AE1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y7pM0ppd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N5QbgyR+uDDILhXonzR3WbOoUhJ8d0qsMhyJKJVNpqUxB8dX9R2uMCMSIanVS6LvAEmM+W0YzwsMP7WckxNcDUWmIs/YASSKmu2itIFViBWJ286ng3wDwqVZb7D8w8GO1De4NKYI2ov7PMtgeRdA4NXBSZ3TeQ+g4XqIDLVoV44omMZZJGwJ+fvcVbaPGGYArfBaC3MDWVkAu4FPI75rfstZJCFzlN76AAU3bndJocWozMSpaQNTIEiGPvPkqYZImTSFXiVBWzMx4itWykUh+jNZX9Djw4pv0EiOGrydN1Kcrjpz7WSr6X1243OUdnV/fTt237+MkpTdMj/HMGWpTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IGWFBrAuwY/UXTjd6KJFPEEjyKpmOZ5nPJ7+4YgfjLI=;
 b=D0wjBYRMV4GlTdyOKZmlXYzoVzac0Ndoe5CjvfdTziaktDItxf+QbCPfr789PbbQKYz6LsNfGdVfkuC7QNNxBzhZuvg3bdd9IHTS8zYdNFHk7FmmoUdcDhP7BRve/XVpWHAkAUayPJ2A0Md6l5sMeGQh7G+59G9mouJl+LNxgtWwkbRwIa0C2NU5OK9bJXBoanpshqvmZOeNmsf/hy2OJvUzlhAqPeZHtnGNO4gPqtzH7nP7HE/LyZraYX9Bv2HvRRjYSRANlssvYO8BuSdmUR3nneDG8KOJumxbEpwq0U4sgsZVsPvAd7yi46rzGpu56Pd8mFPX25XPY65AtRUA6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IGWFBrAuwY/UXTjd6KJFPEEjyKpmOZ5nPJ7+4YgfjLI=;
 b=Y7pM0ppdaqrg3dv1lZjGCLLCDpGUM/SeBQIjDGLB+QePExid43+h03Q6vYRCRHof9MhHdABII1D/EOjs3ySCjYrvxsJESl6sC49peXYIcJ0S7+7XGb07DFCPkt/UYBo4VByvnaG0gC/Rdu1CLTQzKnml/1nmJxw1on6/P+p4IEWud7ESFqIbFUP6ZnxCKqVKhczUaWx3ZxZPbcslw0T/bF7i1VYNowuWOwcQWlLqixikme7iiA+H06zzwGZet5DzWQ6ET+XbCi9s4yc0fNCfGMtMp23q4gIRXMqkDaZIqa3tb+RvPLvM+v2Yxw2ICpORQPaaPmaz8c6G6pnCHoxOvg==
Received: from MW4PR03CA0012.namprd03.prod.outlook.com (2603:10b6:303:8f::17)
 by DS4PR12MB9636.namprd12.prod.outlook.com (2603:10b6:8:27f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 15 Dec
 2026 08:58:40 +0000
Received: from CO1PEPF00018862.namprd02.prod.outlook.com
 (2603:10b6:303:8f:cafe::72) by MW4PR03CA0012.outlook.office365.com
 (2603:10b6:303:8f::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 08:58:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF00018862.mail.protection.outlook.com (10.167.249.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:58:40 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:58:24 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:58:24 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Tue, 15
 Dec 2026 00:58:19 -0800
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
Subject: [PATCH net-next V2 2/2] net/mlx5: Add controller number for SF and ECVF phys_port_name
Date: Tue, 15 Dec 2026 10:57:34 +0200
Message-ID: <20261215085734.835083-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261215085734.835083-1-tariqt@nvidia.com>
References: <20261215085734.835083-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018862:EE_|DS4PR12MB9636:EE_
X-MS-Office365-Filtering-Correlation-Id: db94aab8-8c02-41b4-ac1f-08df5a899d28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|82310400026|376014|22082099003|18002099003|261021135927099003|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261021133027099003|261022115727099003|261026130827099003|261022113327099003|261028144727099003|261021121427099003|261021130227099003|261022075727099003|261102123227099003|261026135527099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	OODMEDKKA2HTgrKgpjRzXdM2lnM1cbfa/XpbCkUzu8goOZlgpRNIEL5X48u/CM+tTf35++pELXt6H3XzJOSfZiGne1UyneBjW8rShHh+x1sURswcRr26cLXub+xdPbDDpUt18kMDbfLPY1UDoXge5lvkEHgciz/3Vdex0IAoIlNrShSOyMXXKf0U8Sq6zA71z+r2/elt9sozUnez1PovZ1XEurSV7sBSNvnqzpCmoA3GiU1EmoRYUmAM1ZsmP9DU4fespZa9ggErEEkuOrT/SdCimuv159xk158RSJLNzpiFdAyZDDn6RhrvX1ofVYFkM9N8Ei9riMpaew6IjA726PRTLBUhc4xlwu5svx+8Szn89aFNW3AR/dTIjMPtJTQolVkOqB8eFR5e6T4RrTMadHhlFc/SF2tqfhh4O8EL0kW85CIYj3whSwfvnXueHqFBBi3MRCg2+ch9KiKjanmmxsj75eMBTh4JGZySAbU6fTF3RtMBXaESM5uqm3i/XbI4+a2NK9uvqox1PqmPFO7FLwNOJ4QkyQ16xKmVwHNiKJlmMKlwQMKgdG82fONgkSpuwZHV0F22oIyX/T9wnRa6ijAMSa9/rFFKsRCmGGePj78Ip4BYZtS8uqp+Qx+HHJI6Bp5pWcxopyUQ7H+uFLESWIEquVkMbJ6HEqAWwQJCjGhvWoR6hUYEXFmyc8F5nN1UhYxl7ybmoW7ifx8I6yDK2A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(82310400026)(376014)(22082099003)(18002099003)(261021135927099003)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021133027099003)(261022115727099003)(261026130827099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021130227099003)(261022075727099003)(261102123227099003)(261026135527099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gE6pg4wun1cxiyKPPz+9aOo1QdEVTQ+WzMQEiSFOen++fbCIm5z+c/ADPz7cuzCjUoGmZgFxcynks9Vh2GFc+2oDDY+pFX0LMk5u1F+g5Knrg6KsEm5pp8UFQMC6wS7sKvC87KY6pNg9Kg15FOXJAK2o1qcdSZW+1QPwv5DRoWmp5GrLrrYJAZ4DibdKh3C2jrvaXN9L98kMubbb+MC9fO6fg1sfFjz8hD5XC+FxWgiW3RpraLO8h8CaUus72gO1M4Z9BqpsyXHd5ej9Bb8yP9wL9WEmAB/j6Srmr1EzNKRMCR08fqG2puNPkj5ju77KccAkP8K4kM3ve4n5d8WTRWraaUy/vQXRCu8TYQZGnZzGUursbE6CubMPi5bEzksD/QZwJKctijg9Vlp1XuNwEfXtuB7LwJLlnrxFcbBL03wm6GsQhfUcP+Od46Xa2MMF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:58:40.2538
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db94aab8-8c02-41b4-ac1f-08df5a899d28
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018862.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9636

From: Chris Mi <cmi@nvidia.com>

phys_port_name for the SF/VF representors is derived from the
devlink port attributes such as controller number, function
number (pf num) and the SF/VF number itself. However, if SF/VF
controller number is 0, the controller number is not added to
the phys_port_name.

In a BlueField-4 Socket-Direct topology [1], there are two PCI
links. Under single eswitch, there are duplicate function number
(pf num) and SF/VF number. The result is they share the same
phys_port_name [2]. Hence, annotate the non-master PCI link
with its own controller number so its SFs/VFs can be uniquely
identified. This streamlines the design so that all PCI links
which are not on the eswitch PF get their own unique controller
number.

Use the MLX5_PCI_PF_TYPE_QUERY_PF entry from QUERY_ESW_FUNCTIONS
to read the host_number for each PCI link. Controller number is
host_number + 1. The non-master PCI link devices get a non-zero
phys_port_ctrl_num so their SFs/VFs display the controller prefix.

Since self PF and satellite PF share the same controller number,
use pfnum to locate the right hwc table. Device guarantees pfnum
is unique per controller.

For example, if the device controller number is 4, user can create
an SF like this:

$ devlink port add pci/0006:01:00.0 flavour pcisf pfnum 0 sfnum 0

or

$ devlink port add pci/0006:01:00.0 flavour pcisf pfnum 0 sfnum 0
  controller 4

But if user specifies an invalid controller number, command fails.

[1]
PCI           NET
0002:01:00.0  net-B21c1pf0,net-p0,net-B21pf0sf0
0006:01:00.0  net-B61c1pf1,net-p1,net-B61pf0sf0
0002:01:00.1  net-B21c2pf0
0006:01:00.1  net-B61c2pf1

[2]
Before this enhancement:
$ cat /sys/class/net/B21pf0sf0/phys_port_name
pf0sf0
$ cat /sys/class/net/B61pf0sf0/phys_port_name
pf0sf0

[3]
After this enhancement:
$ cat /sys/class/net/B21pf0sf0/phys_port_name
pf0sf0
$ cat /sys/class/net/B61c4pf0sf0/phys_port_name
c4pf0sf0

$ devlink port show
pci/0002:01:00.0/360450: type eth netdev B21pf0sf0 flavour pcisf
	controller 0 pfnum 0 sfnum 0 external false splittable false
  function:
    hw_addr 00:00:00:00:00:00 state inactive opstate detached

pci/0006:01:00.0/491520: type eth netdev B61c4pf0sf0 flavour pcisf
	controller 4 pfnum 0 sfnum 0 external false splittable false
  function:
    hw_addr 00:00:00:00:00:00 state inactive opstate detached

Signed-off-by: Chris Mi <cmi@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/esw/devlink_port.c     |   4 +-
 .../net/ethernet/mellanox/mlx5/core/eswitch.c | 137 +++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |  12 +-
 .../mellanox/mlx5/core/eswitch_offloads.c     |   8 +-
 .../mellanox/mlx5/core/lag/shared_fdb.c       |  58 ++++++++
 .../ethernet/mellanox/mlx5/core/sf/devlink.c  |  34 ++++-
 .../ethernet/mellanox/mlx5/core/sf/hw_table.c |  23 ++-
 7 files changed, 257 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
index faf022a4f170..4c255a683179 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
@@ -81,7 +81,9 @@ static void mlx5_esw_offloads_pf_vf_devlink_port_attrs_set(struct mlx5_eswitch *
 
 		memcpy(dl_port->attrs.switch_id.id, ppid.id, ppid.id_len);
 		dl_port->attrs.switch_id.id_len = ppid.id_len;
-		devlink_port_attrs_pci_vf_set(dl_port, 0, pfnum,
+		controller_num = mlx5_esw_get_self_pf_ctrl_num(esw);
+		pfnum = mlx5_esw_get_self_pf_pfnum(esw);
+		devlink_port_attrs_pci_vf_set(dl_port, controller_num, pfnum,
 					      vport_num - base_vport, false);
 	} else if (mlx5_esw_is_spf_vport(esw, vport_num)) {
 		int spf_idx = mlx5_esw_spf_vport_to_idx(esw, vport_num);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
index 40e81d5d3547..105404cf7c0c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
@@ -2163,6 +2163,21 @@ int mlx5_esw_spf_get_host_number(struct mlx5_core_dev *dev, int spf_idx,
 	return 0;
 }
 
+int mlx5_esw_spf_get_pf_num(struct mlx5_core_dev *dev, int spf_idx,
+			    u16 *pf_num)
+{
+	struct mlx5_eswitch *esw = dev->priv.eswitch;
+
+	if (!mlx5_esw_allowed(esw))
+		return -EOPNOTSUPP;
+
+	if (spf_idx >= esw->esw_funcs.num_spfs)
+		return -EINVAL;
+
+	*pf_num = esw->esw_funcs.spfs[spf_idx].pf_num;
+	return 0;
+}
+
 u16 mlx5_esw_get_hpf_host_number(struct mlx5_core_dev *dev)
 {
 	struct mlx5_eswitch *esw = dev->priv.eswitch;
@@ -2184,21 +2199,69 @@ u16 mlx5_esw_get_hpf_pf_num(struct mlx5_core_dev *dev)
 	return PCI_FUNC(dev->pdev->devfn);
 }
 
-u16 mlx5_esw_sf_controller_to_pfnum(struct mlx5_core_dev *dev, u32 controller)
+u32 mlx5_esw_get_self_pf_ctrl_num(struct mlx5_eswitch *esw)
+{
+	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
+
+	return esw_funcs->phys_port_ctrl_num;
+}
+
+u16 mlx5_esw_get_self_pf_pfnum(struct mlx5_eswitch *esw)
+{
+	struct mlx5_core_dev *dev = esw->dev;
+
+	if (mlx5_core_is_ecpf_esw_manager(dev) &&
+	    MLX5_CAP_GEN(dev, query_host_net_function_v1))
+		return esw->esw_funcs.self_pf_pfnum;
+
+	return PCI_FUNC(dev->pdev->devfn);
+}
+
+bool mlx5_esw_sf_is_external(struct mlx5_eswitch *esw, u32 controller,
+			     u32 pfnum)
+{
+	/* Self PF SFs may carry a non-zero controller number. Use the
+	 * firmware controller number, as phys_port_ctrl_num can be reset.
+	 */
+	return controller &&
+	       !(controller == esw->esw_funcs.ctrl_num &&
+		 pfnum == mlx5_esw_get_self_pf_pfnum(esw));
+}
+
+bool mlx5_esw_sf_controller_to_pfnum_valid(struct mlx5_core_dev *dev,
+					   u32 controller, u32 pfnum)
 {
 	struct mlx5_eswitch *esw = dev->priv.eswitch;
 	struct mlx5_esw_functions *esw_funcs;
+	bool known_controller = false;
 	int i;
 
-	if (!controller)
-		return PCI_FUNC(dev->pdev->devfn);
+	if (!MLX5_CAP_GEN(dev, query_host_net_function_v1))
+		return pfnum == PCI_FUNC(dev->pdev->devfn);
 
 	esw_funcs = &esw->esw_funcs;
-	for (i = 0; i < esw_funcs->num_spfs; i++)
-		if (controller == esw_funcs->spfs[i].host_number + 1)
-			return esw_funcs->spfs[i].pf_num;
+	if (!controller || controller == mlx5_esw_get_self_pf_ctrl_num(esw)) {
+		known_controller = true;
+		if (mlx5_esw_get_self_pf_pfnum(esw) == pfnum)
+			return true;
+	}
+
+	for (i = 0; i < esw_funcs->num_spfs; i++) {
+		if (controller != esw_funcs->spfs[i].host_number + 1)
+			continue;
+		known_controller = true;
+		if (esw_funcs->spfs[i].pf_num == pfnum)
+			return true;
+	}
 
-	return mlx5_esw_get_hpf_pf_num(dev);
+	/* controller matched self pf or a satellite PF, but pfnum matched
+	 * neither. It's invalid, do not continue on to check the external
+	 * host PF.
+	 */
+	if (known_controller)
+		return false;
+
+	return mlx5_esw_get_hpf_pf_num(dev) == pfnum;
 }
 
 bool mlx5_esw_has_spf_sfs(struct mlx5_core_dev *dev)
@@ -2265,6 +2328,61 @@ void mlx5_esw_vport_free(struct mlx5_eswitch *esw, struct mlx5_vport *vport)
 	kfree(vport);
 }
 
+static void mlx5_esw_self_pf_cleanup(struct mlx5_eswitch *esw)
+{
+	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
+
+	esw_funcs->ctrl_num = 0;
+	esw_funcs->phys_port_ctrl_num = 0;
+	esw_funcs->self_pf_pfnum = 0;
+}
+
+static int mlx5_esw_self_pf_init(struct mlx5_eswitch *esw)
+{
+	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
+	struct mlx5_core_dev *dev = esw->dev;
+	int num_entries;
+	const u8 *entry;
+	const u32 *out;
+	int i;
+
+	esw_funcs->self_pf_pfnum = PCI_FUNC(dev->pdev->devfn);
+
+	if (!MLX5_CAP_GEN(dev, query_host_net_function_v1))
+		return 0;
+
+	out = mlx5_esw_query_functions(dev);
+	if (IS_ERR(out))
+		return PTR_ERR(out);
+
+	num_entries = MLX5_GET(query_esw_functions_out, out, net_function_num);
+	if (!num_entries)
+		goto out_free;
+
+	entry = MLX5_ADDR_OF(query_esw_functions_out, out, net_function_params);
+	for (i = 0; i < num_entries; i++) {
+		int pf_type;
+
+		pf_type = MLX5_GET(network_function_params, entry, pci_pf_type);
+		if (pf_type != MLX5_PCI_PF_TYPE_QUERY_PF) {
+			entry += MLX5_UN_SZ_BYTES(net_function_params);
+			continue;
+		}
+
+		esw_funcs->ctrl_num =
+			MLX5_GET(network_function_params,
+				 entry, host_number) + 1;
+		esw_funcs->self_pf_pfnum =
+			MLX5_GET(network_function_params,
+				 entry, pci_device_function);
+		break;
+	}
+
+out_free:
+	kvfree(out);
+	return 0;
+}
+
 static void mlx5_esw_spfs_cleanup(struct mlx5_eswitch *esw)
 {
 	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
@@ -2372,6 +2490,7 @@ static void mlx5_esw_vports_cleanup(struct mlx5_eswitch *esw)
 	mlx5_esw_for_each_vport(esw, i, vport)
 		mlx5_esw_vport_free(esw, vport);
 	xa_destroy(&esw->vports);
+	mlx5_esw_self_pf_cleanup(esw);
 }
 
 static int mlx5_esw_vports_init(struct mlx5_eswitch *esw)
@@ -2382,6 +2501,10 @@ static int mlx5_esw_vports_init(struct mlx5_eswitch *esw)
 	int err;
 	int i;
 
+	err = mlx5_esw_self_pf_init(esw);
+	if (err)
+		return err;
+
 	xa_init(&esw->vports);
 
 	err = mlx5_esw_hpf_info_init(esw);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
index 50eaf61dbb03..fc86723df922 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
@@ -370,6 +370,9 @@ struct mlx5_esw_functions {
 	bool			has_spf_sfs;
 	struct mlx5_esw_spf	*spfs;
 	int			num_spfs;
+	u32			ctrl_num;
+	u32			phys_port_ctrl_num;
+	u32			self_pf_pfnum;
 };
 
 enum {
@@ -914,9 +917,16 @@ int mlx5_esw_sf_max_spf_functions(struct mlx5_core_dev *dev, int spf_idx,
 int mlx5_esw_get_num_spfs(struct mlx5_core_dev *dev);
 int mlx5_esw_spf_get_host_number(struct mlx5_core_dev *dev, int spf_idx,
 				 u16 *host_number);
+int mlx5_esw_spf_get_pf_num(struct mlx5_core_dev *dev, int spf_idx,
+			    u16 *pf_num);
 u16 mlx5_esw_get_hpf_host_number(struct mlx5_core_dev *dev);
 u16 mlx5_esw_get_hpf_pf_num(struct mlx5_core_dev *dev);
-u16 mlx5_esw_sf_controller_to_pfnum(struct mlx5_core_dev *dev, u32 controller);
+u32 mlx5_esw_get_self_pf_ctrl_num(struct mlx5_eswitch *esw);
+u16 mlx5_esw_get_self_pf_pfnum(struct mlx5_eswitch *esw);
+bool mlx5_esw_sf_is_external(struct mlx5_eswitch *esw, u32 controller,
+			     u32 pfnum);
+bool mlx5_esw_sf_controller_to_pfnum_valid(struct mlx5_core_dev *dev,
+					   u32 controller, u32 pfnum);
 bool mlx5_esw_has_spf_sfs(struct mlx5_core_dev *dev);
 
 int mlx5_esw_vport_vhca_id_map(struct mlx5_eswitch *esw,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
index de6af2b99400..9b15b2aaffae 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -4255,7 +4255,12 @@ bool mlx5_esw_offloads_controller_valid(const struct mlx5_eswitch *esw, u32 cont
 	const struct mlx5_esw_functions *esw_funcs;
 	int i;
 
-	/* Local controller is always valid */
+	/* User specifies correct non-zero self PF controller number */
+	esw_funcs = &esw->esw_funcs;
+	if (esw_funcs->phys_port_ctrl_num &&
+	    controller == esw_funcs->phys_port_ctrl_num)
+		return true;
+
 	if (controller == 0)
 		return true;
 
@@ -4266,7 +4271,6 @@ bool mlx5_esw_offloads_controller_valid(const struct mlx5_eswitch *esw, u32 cont
 	if (controller == mlx5_esw_get_hpf_host_number(esw->dev) + 1)
 		return true;
 
-	esw_funcs = &esw->esw_funcs;
 	for (i = 0; i < esw_funcs->num_spfs; i++) {
 		if (controller == esw_funcs->spfs[i].host_number + 1)
 			return true;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
index 90209e4b99f7..6cd613a3baa4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
@@ -192,6 +192,44 @@ void mlx5_lag_destroy_single_fdb(struct mlx5_lag *ldev)
 	mlx5_lag_destroy_single_fdb_filter(ldev, MLX5_LAG_FILTER_ALL);
 }
 
+static void mlx5_self_controller_set(struct mlx5_lag *ldev, u32 filter)
+{
+	struct mlx5_core_dev *dev, *master_dev = NULL;
+	struct mlx5_esw_functions *esw_funcs;
+	struct mlx5_eswitch *esw;
+	int i;
+
+	mlx5_lag_for_each(i, 0, ldev, filter) {
+		dev = mlx5_lag_fn(ldev, i)->dev;
+		esw = dev->priv.eswitch;
+		esw_funcs = &esw->esw_funcs;
+		if (!mlx5_lag_is_master(dev))
+			esw_funcs->phys_port_ctrl_num = esw_funcs->ctrl_num;
+		else
+			master_dev = dev;
+	}
+
+	if (!master_dev)
+		return;
+
+	mlx5_lag_for_each(i, 0, ldev, filter) {
+		struct mlx5_esw_functions *master_esw_funcs;
+		u32 host_ctrl_num, master_host_ctrl_num;
+		struct mlx5_eswitch *master_esw;
+
+		dev = mlx5_lag_fn(ldev, i)->dev;
+		esw = dev->priv.eswitch;
+		esw_funcs = &esw->esw_funcs;
+		host_ctrl_num = esw_funcs->ctrl_num;
+
+		master_esw = master_dev->priv.eswitch;
+		master_esw_funcs = &master_esw->esw_funcs;
+		master_host_ctrl_num = master_esw_funcs->ctrl_num;
+		if (host_ctrl_num == master_host_ctrl_num)
+			esw_funcs->phys_port_ctrl_num = 0;
+	}
+}
+
 /**
  * mlx5_lag_shared_fdb_create - Create shared FDB LAG
  * @ldev: LAG device
@@ -259,6 +297,9 @@ int mlx5_lag_shared_fdb_create(struct mlx5_lag *ldev,
 
 	if (filter == MLX5_LAG_FILTER_PORTS || filter == MLX5_LAG_FILTER_ALL)
 		mlx5_lag_set_vports_agg_speed(ldev);
+
+	mlx5_self_controller_set(ldev, filter);
+
 	return 0;
 
 err_rescan_drivers:
@@ -279,6 +320,21 @@ int mlx5_lag_shared_fdb_create(struct mlx5_lag *ldev,
 	return err;
 }
 
+static void mlx5_self_controller_reset(struct mlx5_lag *ldev, u32 filter)
+{
+	struct mlx5_esw_functions *esw_funcs;
+	struct mlx5_core_dev *dev;
+	struct mlx5_eswitch *esw;
+	int i;
+
+	mlx5_lag_for_each(i, 0, ldev, filter) {
+		dev = mlx5_lag_fn(ldev, i)->dev;
+		esw = dev->priv.eswitch;
+		esw_funcs = &esw->esw_funcs;
+		esw_funcs->phys_port_ctrl_num = 0;
+	}
+}
+
 void mlx5_lag_shared_fdb_destroy(struct mlx5_lag *ldev, u32 group_id)
 {
 	u32 filter = group_id ? group_id : MLX5_LAG_FILTER_ALL;
@@ -286,6 +342,8 @@ void mlx5_lag_shared_fdb_destroy(struct mlx5_lag *ldev, u32 group_id)
 	int err;
 	int i;
 
+	mlx5_self_controller_reset(ldev, filter);
+
 	mlx5_lag_remove_devices_filter(ldev, filter);
 
 	if (filter == MLX5_LAG_FILTER_PORTS || filter == MLX5_LAG_FILTER_ALL) {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
index 2002b7f376ee..bd2ed57495fc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
@@ -237,6 +237,18 @@ int mlx5_devlink_sf_port_fn_state_set(struct devlink_port *dl_port,
 	return mlx5_sf_state_set(dev, table, sf, state, extack);
 }
 
+static u32
+mlx5_sf_get_self_controller(struct mlx5_eswitch *esw,
+			    const struct devlink_port_new_attrs *new_attr)
+{
+	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
+
+	if (!new_attr->controller_valid && esw_funcs->phys_port_ctrl_num)
+		return esw_funcs->phys_port_ctrl_num;
+
+	return new_attr->controller;
+}
+
 static int mlx5_sf_add(struct mlx5_core_dev *dev, struct mlx5_sf_table *table,
 		       const struct devlink_port_new_attrs *new_attr,
 		       struct netlink_ext_ack *extack,
@@ -244,9 +256,11 @@ static int mlx5_sf_add(struct mlx5_core_dev *dev, struct mlx5_sf_table *table,
 {
 	struct mlx5_eswitch *esw = dev->priv.eswitch;
 	struct mlx5_sf *sf;
+	u32 controller;
 	int err;
 
-	sf = mlx5_sf_alloc(table, esw, new_attr->controller, new_attr->pfnum,
+	controller = mlx5_sf_get_self_controller(esw, new_attr);
+	sf = mlx5_sf_alloc(table, esw, controller, new_attr->pfnum,
 			   new_attr->sfnum, extack);
 	if (IS_ERR(sf))
 		return PTR_ERR(sf);
@@ -254,7 +268,7 @@ static int mlx5_sf_add(struct mlx5_core_dev *dev, struct mlx5_sf_table *table,
 	mlx5_esw_reps_block(esw);
 	err = mlx5_eswitch_load_sf_vport(esw, sf->hw_fn_id,
 					 MLX5_VPORT_UC_ADDR_CHANGE,
-					 &sf->dl_port, new_attr->controller,
+					 &sf->dl_port, controller,
 					 new_attr->pfnum,
 					 new_attr->sfnum);
 	mlx5_esw_reps_unblock(esw);
@@ -274,6 +288,8 @@ static int
 mlx5_sf_new_check_attr(struct mlx5_core_dev *dev, const struct devlink_port_new_attrs *new_attr,
 		       struct netlink_ext_ack *extack)
 {
+	struct mlx5_esw_functions *esw_funcs;
+	struct mlx5_eswitch *esw;
 	u32 controller;
 
 	if (new_attr->flavour != DEVLINK_PORT_FLAVOUR_PCI_SF) {
@@ -295,9 +311,16 @@ mlx5_sf_new_check_attr(struct mlx5_core_dev *dev, const struct devlink_port_new_
 		NL_SET_ERR_MSG_MOD(extack, "External controller is unsupported");
 		return -EOPNOTSUPP;
 	}
+	esw = dev->priv.eswitch;
+	esw_funcs = &esw->esw_funcs;
+	if (new_attr->controller_valid && !new_attr->controller &&
+	    esw_funcs->phys_port_ctrl_num) {
+		NL_SET_ERR_MSG_MOD(extack, "Invalid controller supplied");
+		return -EOPNOTSUPP;
+	}
 	controller = new_attr->controller_valid ? new_attr->controller : 0;
-	if (new_attr->pfnum !=
-	    mlx5_esw_sf_controller_to_pfnum(dev, controller)) {
+	if (!mlx5_esw_sf_controller_to_pfnum_valid(dev, controller,
+						   new_attr->pfnum)) {
 		NL_SET_ERR_MSG_MOD(extack, "Invalid pfnum supplied");
 		return -EOPNOTSUPP;
 	}
@@ -586,7 +609,8 @@ void mlx5_sf_table_esw_changed_event_handler(struct mlx5_core_dev *dev)
 
 	mutex_lock(&table->sf_state_lock);
 	xa_for_each(&table->function_ids, index, sf) {
-		if (!sf->controller)
+		if (!mlx5_esw_sf_is_external(dev->priv.eswitch, sf->controller,
+					     sf->pf_num))
 			continue;
 
 		if (sf->hw_state == MLX5_VHCA_STATE_IN_USE)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/hw_table.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/hw_table.c
index d8d061683497..476447e14127 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/hw_table.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/hw_table.c
@@ -22,6 +22,7 @@ struct mlx5_sf_hwc_table {
 	int max_fn;
 	u16 start_fn_id;
 	u32 controller;
+	u32 pfnum; /* SPF only */
 };
 
 enum {
@@ -40,10 +41,21 @@ static struct mlx5_sf_hwc_table *
 mlx5_sf_controller_to_hwc(struct mlx5_core_dev *dev, u32 controller, u32 pfnum)
 {
 	struct mlx5_sf_hw_table *table = dev->priv.sf_hw_table;
+	struct mlx5_eswitch *esw = dev->priv.eswitch;
+	struct mlx5_esw_functions *esw_funcs;
 	int i;
 
+	/* If shared fdb is destroyed, phys_port_ctrl_num is reset to 0.
+	 * So use ctrl_num directly which is read from firmware.
+	 */
+	esw_funcs = &esw->esw_funcs;
+	if (controller == esw_funcs->ctrl_num &&
+	    pfnum == mlx5_esw_get_self_pf_pfnum(esw))
+		return &table->hwc[MLX5_SF_HWC_LOCAL];
+
 	for (i = MLX5_SF_HWC_FIRST_SPF; i < table->num_hwc; i++) {
-		if (table->hwc[i].controller == controller)
+		if (table->hwc[i].controller == controller &&
+		    table->hwc[i].pfnum == pfnum)
 			return &table->hwc[i];
 	}
 
@@ -148,7 +160,7 @@ int mlx5_sf_hw_table_sf_alloc(struct mlx5_core_dev *dev, u32 controller,
 	if (err)
 		goto vhca_err;
 
-	if (controller) {
+	if (mlx5_esw_sf_is_external(dev->priv.eswitch, controller, pfnum)) {
 		/* If this SF is for external controller, SF manager
 		 * needs to arm firmware to receive the events.
 		 */
@@ -339,19 +351,24 @@ int mlx5_sf_hw_table_init(struct mlx5_core_dev *dev)
 		goto hwc_init_err;
 
 	for (i = 0; i < num_spfs; i++) {
-		u16 spf_max_sfs, spf_base_id, host_number;
+		u16 spf_max_sfs, spf_base_id, host_number, spf_pfnum;
 		int hwc_idx = MLX5_SF_HWC_FIRST_SPF + i;
 
 		err = mlx5_esw_spf_get_host_number(dev, i, &host_number);
 		if (err)
 			goto hwc_init_err;
 
+		err = mlx5_esw_spf_get_pf_num(dev, i, &spf_pfnum);
+		if (err)
+			goto hwc_init_err;
+
 		err = mlx5_esw_sf_max_spf_functions(dev, i, &spf_max_sfs,
 						    &spf_base_id);
 		if (err)
 			goto hwc_init_err;
 
 		table->hwc[hwc_idx].controller = host_number + 1;
+		table->hwc[hwc_idx].pfnum = spf_pfnum;
 		err = mlx5_sf_hw_table_hwc_init(&table->hwc[hwc_idx],
 						spf_max_sfs, spf_base_id);
 		if (err)
-- 
2.44.0

