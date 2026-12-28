Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461791;
	b=uPgELRSEh1wXQyIk1bb81Wxu7kxdJsdN2r5hR95WGzNTkQtloA8WlzbVhc+zjKpOZ3EU
	 tr5+GddMTRMg9QJxfahf+55XAZxm0KXUV9c2YANyfwWjddq1X1CYCE3XhB5XfnY2fGnJT
	 0VOUWJLqRn5zwok9znQzf42QbADjJFgH9hoFPSxw/1Buj7ZILAX2itUY3XWE0PEBA8+Sx
	 gMhrUNaD2O3Um0XBIKjQAPlvFIo8rsjKbH0oS4YmSY9BdvLOMPa2KiAU6QR/gzlkBHb1O
	 1fQN4riquJ/IO6p/8yzevZu9LVn8jD0G7Rz3mVOLmk7etmMKJyyDSa3tG/oT7n3LuhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461791;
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
	bh=AE4sEj6K7Ig4XWPhtCDjCffeyd9wzQJx+PTwLSvdbWs=;
	b=PrHbhnJGQa4FqKA9ZqsvfQPewzdCwklQ+Wk7+AATUL4V1JvZbETV+LOeeIP5MqR1mpzo
	 eAzcOoLURvmMiGNzakWVkgGzrq6jFsW4bntDelhNFl8yF2N0if7VBRjjgujAxmI9fKJHW
	 1YGIrvjXnVlLbLCLnvGVIJMxvQi1/RWU5Mv5bq2FEsYJwxLA4ca3LgFAxNXOd+PlV1Jxb
	 9nGuK0tr8hH+T5x52CtB96Hf4McesHbUn6lnbtGTJqFRUoo6oSGsDCpTaasU2FAD7ctmf
	 RfT0hcEJiHnq7Vye4ou11xaDBxAuQWSzUDc8jaPBgnzSydCngk/GGrJZl22n9OSZNDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B3UhfKXY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.6
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE88606A682;
	Mon, 28 Dec 2026 12:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE88606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B3UhfKXY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2E69XhT+TpstgBHAxaUMefoXdeJXR8+oPyP+IpzJ/lUIcOIKlLfd+fBotDiUjXeK5TTTAGP/AqZod7Q1GH10Ieij7ovAETogeWr6aCKR+bwGjwruLY92RItNg5Kj9D5n89mzd3DmmwrJQY8tbAFmog5x6BVwYS5/4s8B1EdtrEvxIIZ42xjF4Exy10/ff6uWGWupprguHGPAqGm3luOZFxqoxIsN98ThVJtMkKURdZ2JrPMG9o34bYWPmFmPPovyWOLEIbG7vGBCprK765mbUJOYpvmBr4l38Y7X5aBl/jI1mUaYXwqooJ2t0KBXP2mdu9JWzRG3cLePValCXMTMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AE4sEj6K7Ig4XWPhtCDjCffeyd9wzQJx+PTwLSvdbWs=;
 b=Wle3sBHc41DOe2SDY1KJFJPV+bfcBsf3X7ZFuRk97hpp6o1fRarGbF2r/EKsBYJ5W/9Zf4J+kRMPODxRDyr7BsSDSysYi4vgOhvLsQmF4X09XzIfj7Pb6130rgt5h3xEYDfz97teANWNlPnrDssTENe0wTDpQWF7nNDgVZOUrmVyIxTn5b6nq2u1CBAEg2PQ61ZrMETP6tDNNLOUEq2EIdoloiSDGQtdamaHEnQAMXYN/woXAOOZyP8V55gW+0afZqKEav6P0kaw4G3YKATgc+gEmDeFNYnFwsgAp/YGM9xUvvl9jLos26KXlWBkRn7hARrKX5FU4TqWDeQBJp+hFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AE4sEj6K7Ig4XWPhtCDjCffeyd9wzQJx+PTwLSvdbWs=;
 b=B3UhfKXY61qizaOAYKV13aBl3/CDlI3hmBOBPZukclULEp04iXouCkjNQ+U/exEkXyt5ivK7jAM1v541+cSlojXX1McqmKxDu31hdrr8LXpzWx+Uo4+sb17CkAWeJfv2rCEDHbbso01mayC4IizKZYUVTPenFiTqF/474Ax1hTXI3n+qLqpsBifZx40rDjP+TvbC7xuNBXvyhhFMZ7GV8Dcf+ohP7J/IgLHJ/50Q/8mennsDAJsJDtuWv5BhCoB+S+sgzIS79OgVFY1n3KmSTP9lcrC+UMlFiVXbspnLUhpfoC6Z6rG6IJ8tpA2pN3NkUFs2WpIaLQoxeJkof1QZ5w==
Received: from CH2PR10CA0028.namprd10.prod.outlook.com (2603:10b6:610:4c::38)
 by LV2PR12MB658628.namprd12.prod.outlook.com (2603:10b6:408:3ad::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:43:08 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com
 (2603:10b6:610:4c:cafe::83) by CH2PR10CA0028.outlook.office365.com
 (2603:10b6:610:4c::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:43:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:43:07 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:54 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:53 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:42:49 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net 4/4] net/mlx5e: TC, Reject encap destinations in more than one flow attr
Date: Mon, 28 Dec 2026 14:42:17 +0200
Message-ID: <20261228124217.1137271-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261228124217.1137271-1-tariqt@nvidia.com>
References: <20261228124217.1137271-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|LV2PR12MB658628:EE_
X-MS-Office365-Filtering-Correlation-Id: f34061f8-b35a-4b09-352f-08df64e01fb7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|22082099003|18002099003|261102123227099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	N8bIJvt6Q8H2l9wKsAXemqqfI+55qOwJ7Nrr1NWt9/HAbu25XBoppdRNV6ikg3HERlvA2d31m0nXoEuVN4tePARXZ66urxBXW4pzDpx0HKjv/uTVJ7SBiUReJEGFKJtm4LHY1SIK7wqE4GqnZSnE7fgIXLMQWx4BtahC2tSLSfa6V6nb0JRbltNUXCuJ2p+4rC+IQT//rsUwFbmSuhrHqg2jVfNnUwVoGh4M4pzXkzY1KhgNHQ431ko2eofEGmOpjdNKxK7S0Y5TZ3PnY9FM3/9oQ+0XKMXkc5/JP28qStmm8eJPSOrrJw7FozBrceX03leiy6yOBOhjvU0F62nNSFD7L6+YzZguaFIi2O85grfz1wUQ/sJpKrblsIl7tGKe2lflzMQx46CF/FqnU5S792liV0RE7uafsVhUIvpkHrhnvb1DYChFy/ByLhwUe4S4bF3OSupi7rlkotqulw4ScttJp4zHOKLhuDCGypGxk46Zon0jLjVjQf7OVkcXE72/XU5O/Zw23FwM+vIm/tYQ7+/9oITMbUEb/0Qiig48ehkj75KX4nWqn6evyyMFMSAasYH4qTB9GEqhmm2p0znXIqWr0R03FhPUhOqBRpBvfR3QYF2CiZZEV6aJ3Odd8Tm3nkpjFiAvrIeKHRu5NJtACeqoYyEXFJNugRNgMzHfFcnoI3pfLAqW0eqcbLob1i/5klWTyXi05SvpZbqZmz7Zgg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MPCkx/U4UkG6AqwjoVYxSSgi5Ybe/juTJMHc7xMMK80SWKKkHCTvlJhd62+2UQBaZkHj248butucL0Wlm0G55emUvA9vtXcGfyB970z+k7v/rw3PIZG8q97/0aBpsUC2xE6m319IZhmGW0+6YUxd2cahKAOk5drLLo6kL88KddvYKPXAWsjPYt9az5Baf32/7Jd6iIkdLAW3BsY1UHMIRzAgqoV85cMkpTCv8yUMckKO3dRv2VLdcuc7eZGmlqk+nEMGYJY6TfDmDlG2r3NRgDWJSO/63NFNq++fPT8baQHfdyvtl++QVTvQ9YxP84WcJTwU4bZNmC+zAuwt8RuChCD3rKcTzo18Ua2g1CDLZxf8dn88TWhpZD6o3325/w/gowsdwcIFZMED/Fjso9P/3pM+6kr0zTWDN2pgRsrG78Uf6O2tLI+qcyMsvbkp9lru
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:43:07.5705
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f34061f8-b35a-4b09-352f-08df64e01fb7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB658628

The encap entries of a flow are kept per destination index. A multi
table action starts a new attr, which counts its destinations from zero
again. An encap destination of one attr then takes the place of the
entry that another attr has on the same index. The first entry is never
released, and the list of its flows keeps an item that was added to
another list. A neigh update then crashes when it takes the flows of
the entry:

 BUG: unable to handle page fault for address: ff10fffa05276190
 Workqueue: mlx5e mlx5e_rep_neigh_update [mlx5_core]
 RIP: 0010:mlx5e_flow_get
 Call Trace:
  mlx5e_take_tmp_flow
  mlx5e_take_all_encap_flows
  mlx5e_rep_update_flows
  mlx5e_rep_neigh_update

The neigh and route update handlers also assume that all the encap
destinations of a flow are on one attr.

Do not offload such a flow.

Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table actions")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
---
 .../mellanox/mlx5/core/en/tc/act/mirred.c     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
index 1b418095b79a..29677a53bba3 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
@@ -75,6 +75,26 @@ is_duplicated_output_device(struct net_device *dev,
 	return false;
 }
 
+static bool
+is_encap_in_another_attr(struct mlx5e_tc_flow *flow,
+			 struct mlx5_flow_attr *attr)
+{
+	struct mlx5_flow_attr *iter;
+	int i;
+
+	list_for_each_entry(iter, &flow->attrs, list) {
+		if (iter == attr)
+			continue;
+
+		/* A cloned attr has the dest flags of the first attr */
+		for (i = 0; i < MLX5_MAX_FLOW_FWD_VPORTS; i++)
+			if (iter->parse_attr->tun_info[i])
+				return true;
+	}
+
+	return false;
+}
+
 static struct net_device *
 get_fdb_out_dev(struct net_device *uplink_dev, struct net_device *out_dev)
 {
@@ -153,6 +173,12 @@ tc_act_can_offload_mirred(struct mlx5e_tc_act_parse_state *parse_state,
 		return false;
 	}
 
+	if (parse_state->encap && is_encap_in_another_attr(flow, attr)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "encap before and after a multi table action is not supported");
+		return false;
+	}
+
 	if (parse_state->encap ||
 	    netdev_port_same_parent_id(priv->netdev, out_dev) ||
 	    netif_is_ovs_master(out_dev))
-- 
2.44.0

