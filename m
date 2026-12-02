Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796209378;
	b=cDdbTvTL0XlBxj2NiLsIN7tAEQF2hoECrGn5/HLTNkwmso7PdwAD7e7t4ZD6vV313B01
	 A8BEjobNpS9bk4DNtTr0v9RSFikaJDdgVSfNNT01bgQxn9wNWfF7Imorh7R0wMBsMAVVE
	 2deVnrwLPHrusjDVvR/FF3eXtGvfOR7Ok7Vzbx3wyaSieB5QIXBxDwcB5C8SfbreYsgXq
	 24tLKQ0WNu5ztoWHgnF012om56/gvm+i6XNX9y1cfw+GDBHn7iH7HPJoWHPR75Pu4sbxS
	 EOPtOoS+hYOrOcZnAZZg+b7wBgyYVJbAsGgB1OZ+nN4Mc7dSxHCsIyMk46/33ObmCIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209378;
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
	bh=VqRnYokkbbts/rhdgUrAUywutUdVkreANoE9chBx51A=;
	b=Wo3+8x+uPjTvYURNUjs+ScQPIzlccy/zRCjuJqxheR68nq+5zqx66e7Ko1kVXMAgPHu+
	 DfcTq9zE5SjGkttmSaYdRi4R8tRdHSatLnAJK7UYgFhadMKdGqyBYTKiaT6/xPY6mDnV2
	 Ov3cj3ogpLiEH2EUPsknZ24ywvXpzBM4OzA3GA9Gw0YQ4hsPmwUlJ5jFXhmt7ycQ1/DzH
	 n8wws0KTiBTA8Xq4lY8U2fcFzkdgCHMlidQaE371xR3TZY4c8V1tnH8iEC1DauLa654kX
	 lMAOkjWIUI4a/Nc7bmLnxBQviFsb29asctkrDIsSvhtUye5LzM5H6MvHlsVhkvhMi6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fSUtP1tb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19000606A31A;
	Wed,  2 Dec 2026 11:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19000606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fSUtP1tb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CsRlkiWx7fUqdiYMfNWxEWGXb1CkaSOOF+K0832vhbwcEC74LSGMGD0/Ft6ggWh79AfIHsGY6cGlicArc0uptsxx3hmcljG9kt/bSLnSDWq2H2BknVinOqLYzQiBDMC14OFgzPgIPbEuCtyvDs4KSU7Vh6yQUMnPVsC20MYMxZpSS7oMbQifJKRnIBP060T4g0VbycCRcuKBbuLZDHVZwspBcuevsDVA3BB4QplCH0j1wqmt58Br1zPsM6P3WicQgm2GCEwTF7TcqdD07xTul0MjY4kqxVvugXvX3CeD+rPJSZgpyXZMas+KpK9YBCdQObZTVkftXoERAhSRQh1qzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VqRnYokkbbts/rhdgUrAUywutUdVkreANoE9chBx51A=;
 b=NRy12HzCCLMWBQguhcJkqvIwX2Y7lcORo8/MFy1nmie2nd6n8wR4wdlP49cHybHN4HY1PPkINpX6TE/aeLRp7CvGTUHGzu31JCcXH1ircah/aI7bLtZQb7leMQ8UVCXJtfMyWPXylElbsGH8hWSRglduX/8xPnvnB1XSN8p3eTLXVFXgxx61/tIuGaneAuIzw5aPGpdzoblzROAcBHf6Jy4ZY3vzOaDmrPOSgLQfnP3tcaLTMzfpVYBZi9MjZ9KnfNWsx9i/BJua+OHVzyRxkD7DkwQv0KOjoriCBY8UdtvBDQzI/PiqTxJ2MvUw/kZ/Zqr+Fujh/7bVLo1xXTNfHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VqRnYokkbbts/rhdgUrAUywutUdVkreANoE9chBx51A=;
 b=fSUtP1tbjZwrdI+muZoC1KVTwclEcCEXGOp/6hSQpkyx8AT7kkTnDjlQshSH2CBR9WacPn2pYodNNLaBZaNUcPJsNV1WZ5FpMJ+ve0jw2sWTwRCoWEo8tWca5NhOS2CF5xhDLGP8R0kt9y62uHAjRXyd3AHpgmnLiF7QfTPxqniKql/xQ5BGUnSjln8Mg+pDUyTTOwnvWs3HdBG3UJG0QE9pCCPu95qeWweV8+Nvk9tR0zcXAle5W3SLAJTRd0Hr3Hy/HTFH91YnQNaYgRkXNQt+IcaZRA8TyKIZ/a3LEVGviWaPsfkVJBTTiWN4sM/2evG/TmdkIzPU15ZiI1nhtA==
Received: from CY5P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ed::8) by
 SJ2PR12MB8805.namprd12.prod.outlook.com (2603:10b6:a03:4d0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 11:02:44 +0000
Received: from CY8PEPF00000056.namprd05.prod.outlook.com
 (2603:10b6:930:ed:cafe::58) by CY5P220CA0010.outlook.office365.com
 (2603:10b6:930:ed::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 11:02:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY8PEPF00000056.mail.protection.outlook.com (10.167.247.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 11:02:43 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:02:25 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:02:24 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 03:02:19 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aya Levin <ayal@mellanox.com>, Dragos Tatulea <dtatulea@nvidia.com>, "Gal
 Pressman" <gal@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Josef Bacik <josef@toxicpanda.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>,
	Mark Bloch <mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, "Saeed
 Mahameed" <saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Tariq
 Toukan" <tariqt@mellanox.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 0/2] net/mlx5e: Fix channel stall on affinity change
Date: Wed, 2 Dec 2026 13:02:05 +0200
Message-ID: <20261202110207.3387859-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000056:EE_|SJ2PR12MB8805:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f041153-11bc-407a-b8ca-08df5063ca70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|376014|1800799024|82310400026|23010399003|56012099006|261028144727099003|10067099003|261026121527099003|11063799006|261009223027099003|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	tZBWQs5RwLZaT7FxgsDX+rGRubGHqfF/pi4KxO8P3mlqvUdiu9WJpIc9pJangAqtJS4OIMlAV4EQjzEiSzIx4cbKk9xlqiKgr25BAfx+QXBTM9xLG3n7/6mIlubwF/VxckFGwgfWLJb3r3P4enUBivkxNXDQg9zKiqqQ64hHXTuacWbBRmC4/dSCPt5+QpOdWslNezMYLBd/wvZSVnz8CyKXHz+7jVcFUPmCQCrSkEMCmvg2/MHpb7FJU5rQ+xJ/GxXFMcV/6kJgAlp+574hlR1Hawe5fV3rwa0OLXbfkSLLQJoJ5sJnSLpRyH1/niqwVY4bKuc1eO1sqH/bkiVJqad4PNNMHSahYmaGAivjOX4bh2q9i8+6dUNVHOP1l03FNHYndb4sUcmlS1M3TjsjScYptA3SSurmhCEaZPi+r0bAlKmJcuNtMnkSwJvIE5zFOHubz10L1szNeYCyW3g9980Vnw1NHUaTtW4A3s2MXrlkbZ7f4E6Hm1iZVGhfxNg0HlWlzGXLgMSc0BUZeW62l/vM06YEnSo5wrsazCzqp+4u3wSJYMs0MFutgO8WV5aCb3LCDpVmN1dnhio9xASK0cuVHYyGqixvo5hytrdq3UudZE7rQ+vYtGZjLUWicXpXBaf9iHZQtgWDXVjm/YCbNiQq2O95okZqcGQhzB4ns3pLNS/PWuji7KPpP//YmslNQhtc4yvDWzZnOKrJ+rsW/Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(56012099006)(261028144727099003)(10067099003)(261026121527099003)(11063799006)(261009223027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hPIMMuF9lSTcQtFsdFFEPh0AaWrhuBNARyfO+alPGdP4LRARyFkNdxvqOuy0hLmtFQWwZvpptD6rU9V9aATnQcqG0FRO/Z4iZNnCMR/4CQX9atspUdQ1dq6EesCD/bV57pvu36BEtWCN0JC3/rk9aZf8if+oUAaA8NssH86Vv9AQfkXQj/xj325xCL7VtyB2IzaOF4iyidyrcnGjPF7GdpxdnQzM27Dtp2cLnG33A5ZGhsF5USetyyeXutqFuEQpuQzHh1nzFCvykgdYjs1nKz9++wPczEI8xnQGDXIn61oeDQQx3m13HsLKqlKIu9UZQS/kCyMS6KTaFO9QSNnAeS5E7TO6hkhNmWUJMewMRxqFr2xOBaip2D6maf32o+wrktUz2Z95ioXe6rCLt38RSBrVo+r1jsu8WtJyP9rvdtwFIwJYLDy9EgkndYwqUWTf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:02:43.7277
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f041153-11bc-407a-b8ca-08df5063ca70
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000056.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8805

Hi,

This series fixes a channel stall in mlx5e_napi_poll(), reported by
Josef Bacik with threaded NAPI [1].

When the poll has more work but runs on a CPU outside the IRQ's
affinity mask, it completes NAPI and re-arms the CQs, counting on the
arm to raise an event that reschedules NAPI on the right CPU. The
device raises no event when all the unconsumed CQEs were already
reported, and the channel stalls.

Patch 1 drops the ICOSQ padding NOPs when a UMR allocation fails. It
fixes a timeout in the ICOSQ recovery flow, and patch 2 relies on it.

Patch 2 fixes the stall: before the arm, it makes sure that an event is
still to come on the ICOSQ CQ, posting a NOP if needed.

Not handled here, left for net-next:
- Threaded NAPI still takes this path on every poll with more work
  outside the mask, paying a NOP and an interrupt each time, although
  the interrupt cannot move the poll thread. Josef's patch [1] skips
  the path there.
- With deferred hard IRQs, napi_complete_done() returns false after the
  NOP was posted, so the NOP is wasted and NAPI does not move either. A
  core helper that tells whether a poll follows the IRQ would cover
  both cases.

[1]
https://lore.kernel.org/all/20261021-b4-mlx5e-threaded-napi-stall-v1-1-d719c17b3ec4@toxicpanda.com/

Regards,
Tariq

Tariq Toukan (2):
  net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
  net/mlx5e: Fix channel stall after NAPI moves to another CPU

 .../ethernet/mellanox/mlx5/counters.rst       |  7 ++--
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  7 +++-
 .../net/ethernet/mellanox/mlx5/core/en_txrx.c | 39 +++++++++++++++----
 3 files changed, 41 insertions(+), 12 deletions(-)


base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
-- 
2.44.0

