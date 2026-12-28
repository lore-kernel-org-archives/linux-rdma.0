Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461777;
	b=QwxQfiA0dKRkBzrwt0UIw3+sVviTJ9kO9ImtsKEFri0Nyvge3SImck5wKROVFSzeSkx7
	 dW7ZLiQ134pN7HPz/TzjwTR7SGG56GoLLLCNcW4t+CRKKP799Ik5YpyDj2rqFBEba4Fto
	 Rp9ntTTBv+KqFzBPx8hbCriCzb18gQvc54X3IBvLZP2sNsoihoSZmX1R0gR9h+acn4WLE
	 ClsDxhEhdJF4YNVa6x3Sxn88T2IEFqN0MgMILxDOHG/G+9puI+WTsZ4UFFNNI3N7InxVs
	 6JfLvvG0K2eE44BsrglLn6cAgU3kzPJZEY2sZ3CEczl3tqVKDIsYeBbDPjD6uR/7/Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461777;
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
	bh=YIEwAyuXvJjDG/BYniNOLK+vV4tkHTsbZYN8ttxsJSs=;
	b=mQOBtfjrdOJR0BgY9Q5Qg2Tz8+/8ClDzP1L1shbRjPpFNZKrmfVrk3llf8UsEaIR219Z
	 4ujYXNHagrA5PfSgItt+Rn5g+E1g8DOPqJFEXqU06UsZ0NVr/Cq29d+EZO1+mq/uieoYF
	 bVGDLAzZ+y7QoJ5VmktqfP9e+WMDVn5VLiLdvpVkLBNmSp8WB3NwRBybs13OOmzG8NVjE
	 gb+3qaIrhbEjtzQ4JQGAXcSpolu74EmYfc89Et17pWo0aS6wkcTgBO9Uj6RmQlfPdWKJh
	 7TolmkQl5gNDy9lRNAWW9dejf+xGH2AhFmh0OUOzyEUqyP6/8UQAgQ4QRiyVETH2eEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QEinT20b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.44
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010044.outbound.protection.outlook.com [40.93.198.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F08606A31F;
	Mon, 28 Dec 2026 12:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QEinT20b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CGp3iulsN7hgcg9kBdxLfMpgzsx8FmAJZMCNd0F3UpMwssgrWqxpRnVjQEC+I+zY43OoIKLrjLEi8m1mAVDsE4RyJkgyTDCEFWRmO85hZKstv9Ws3WfsvHmMXq2HrWxuG/ed6B1x6kxbKi0OODdXAXsn1zQnbPe+0aRm00jIzOpaw0ntYJUkY/4axuEtFJJVYjJ5X1W9YLbSQokrKIn297XwDu4RJvDXHqRvOqA6esqJUuf+j+OATTq4GkhPKxIsVzoh320umNqJHJeY6X71zzUbDb16KYUnCFy10ZoClJFwI0sOiUw4M2JR7MsPyUoy8nVhfWhHpvYSa80bjF3CRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIEwAyuXvJjDG/BYniNOLK+vV4tkHTsbZYN8ttxsJSs=;
 b=ePj5qJw+PMxKKSfTZPF9AK9S9psOtTxKA2kEWY1RUQIlqAVzfyn7t1wbRXwWyNQDXziqSv6NvK4qZkX6D2kfYjryglha1WrD7Au1lASS4pedI0+AEiPiCEnQj3Ocv0U1hG/x8VoWj6Wex1lWzzaUMtZxdsKivwlOxjqJu6+nYIhpd/As9Ab87JcTO0dZFVhb6f7useNKTr87fCwsjyWffMDBLYcJ/GuwvlCPVpbJIXFJgF4SAOUbVVlBtXKZDgN9Agau6dx+Zl7Xx2fvXdxYfamEsNesR9AbljpM0/MGr/xa3VJrGMDEzfjCzfY9SChuIi1uHquIxsq7aFvM1C8ytQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YIEwAyuXvJjDG/BYniNOLK+vV4tkHTsbZYN8ttxsJSs=;
 b=QEinT20bwqDR3oYerzh/BIrv++u8/gNM8o26wVYN/QDk5uVjYd9DJqThvcLPaXsFioEqxuGl2TMzSk6wFLcotVBlBNonNAy1stEV5Rh28bz2CPh5oKjKZiO/vtTMt4gNZmV1GKXpFhdccEI57OUYJTiZGWGxFn9P2fLcivz3SdNuICOoAXWaTm6mVHU6Z1Xwl534GWOghPPwXpJXnd8oPldH+6cDW7fSWk3Z/CFxBbH7QJ9iP9dtm+B7Le24yv1sHBwgU57BqpX0JbRW3pfuzJ7mf8R1Y9yPTiAtkcoYDpCsPz4DOZkrKvw38IE1WrCd5IZXz3hEpX3MOxLZFZHEvg==
Received: from MW4P223CA0003.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::8) by
 PH7PR12MB7258.namprd12.prod.outlook.com (2603:10b6:510:206::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 12:42:52 +0000
Received: from CO1PEPF0001885B.namprd02.prod.outlook.com
 (2603:10b6:303:80:cafe::37) by MW4P223CA0003.outlook.office365.com
 (2603:10b6:303:80::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:42:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF0001885B.mail.protection.outlook.com (10.167.249.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:42:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:33 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:42:27 -0800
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
Subject: [PATCH net 0/4] net/mlx5e: TC, Fixes for flows with more than one flow attr
Date: Mon, 28 Dec 2026 14:42:13 +0200
Message-ID: <20261228124217.1137271-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885B:EE_|PH7PR12MB7258:EE_
X-MS-Office365-Filtering-Correlation-Id: ab256617-7288-4f3a-d6a9-08df64e01677
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sTBUZTnqXV6oekIyLQbOn1+P6cLiDBab4XubbC0Bek5w9USWF7sZAgIUdtpQl7IDkZtW0B/10PZpzYoAFttEScnEjTVOTY7PLPJrY+uP3v9ZPQIcVLnv7KVAsTjSJoQQyaLBe6qyxXV19FWKATRAmukRJshcQhVFUoOyx3nyN4VKYGCKHHjFnUcoXl51OqTQmE20RDijPPepE2SJuQulw1vkgEiosTHIZJenR1gjx+CKpa0Ao/ieA8OJ91ImvG0H5VF8uKNa8Q1BV4yDYrstov6/61tWbSycHIaaQf727CzQ2qs83PAHPCMqY+wyOU8NnQcdAlRKG34Oa0LSetcyqu2OoqBBr01KpggKNlPevrtcPLWfCdQi4qclN2ez5YuGJNHqU8QjITxk+Zp7UWBGxdAUzaOqpnNJ/xd3xpYJSEgCud9U1wQP0bJYY/CUHep+QLVtuzLjFajFMYMIRrDfBXYCznGlnjyxmCUPCFHv4Rkp9c2GDaH3EoTEPCffBMpH+D4bMuJMnE9V520/iSpJs2NxZP86ddEULoHk1zsDL+DCtyS2qXu6dilfFxgSBUpiysxVaJKc/laZFT2C78tI9GWjVDBKHwgmwZUbl/UVCLSjcM8n04jnfaqUT/aVeh0P6XyRoa4brOMN2PGET4qsZql5l8AYKf8DJVDfQdencnuEOUApoc1XplEDk4IIyN9sLNASv4t7XbVBN8i0ofl22Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LvEYBokRingiTWa6Sk03st2y4nRb8PhCp1zLrUADfbdHtIXoNaoIHIL4ITvqBhBagALacvgRiFtiWEuf6/4AqfmVPeynl6Rcj5PwqgrXLJaV9oDt+nQ9cnHbCzlS7lR3CNDEzu+BUwWR3OOKvatKAZvZzDkCnroiZnkM4RrvqkoZUfVg7ul2tdYVB8XlJ/huIzGzYWgCcva4hVduVhDaOLJp8tOUjesnETyyPAnBkg0hqmSODx6qvn+XI7Vc4521dp5o4kmBq39sNDFkjYIq80H8x2/2F8sDUo3qIZSd2ulzW6R1c6lUgKwwIbqEP73CP5bTjQsOYYIXbooRCM9mK6/NRKLjBkxSCtZTZv16lmxQgqj2AibUpVqYEZhYAo8pScMLUCvTPIg+qrj5WDhR1zEnqoKDp/Rn8JbWg2/3VY0t8EOpzMf9a+ncyv1T/rA7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:42:52.1224
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab256617-7288-4f3a-d6a9-08df64e01677
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7258

Hi,

A TC flow can be offloaded as more than one flow attr: the actions
after a sample action are in a post action attr of the flow, and
extra_split_attr_dests() moves part of the destinations to an attr of
its own. This series fixes bugs of such flows. They were found through
the Sashiko review of the fixes for the re-offload of FDB flows, which
are the next series, on top of this one.

Patch 1 sets the mod header action in extra_split_attr_dests(). The
action that it adds sets the id that the post action rule of the split
matches on. With no mod header action the id was not set, and the flow
did not forward to the destinations that were moved to that rule. Its
mod header actions were not freed either.

Patch 2 frees the mod header actions of a flow attr also when the attr
has no mod header action. Patch 3 and the unwind of the next series
leave them allocated on such an attr.

Patch 3 keeps the mod header actions of a sampled flow. The sample
offload freed them, so the next offload of the flow was built without
them.

Patch 4 rejects a flow that has encap destinations in more than one of
its attrs. The encap entries of a flow are kept per destination index,
and every attr counts its destinations from zero.

The bugs were reproduced on ConnectX-7 with no fault injection, two
ports back to back, both PFs in switchdev mode with multipath LAG, on
a kernel with KASAN, lockdep, DEBUG_LIST and kmemleak.

Regards,
Tariq

Tariq Toukan (4):
  net/mlx5e: TC, Set the mod header action for the extra split
  net/mlx5e: TC, Free the mod header actions of every flow attr
  net/mlx5e: TC, Keep the mod header actions of a sampled flow
  net/mlx5e: TC, Reject encap destinations in more than one flow attr

 .../mellanox/mlx5/core/en/tc/act/mirred.c     | 26 +++++++++++++++++++
 .../mellanox/mlx5/core/en/tc/sample.c         | 15 +++--------
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  6 ++---
 3 files changed, 33 insertions(+), 14 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.44.0

