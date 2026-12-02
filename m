Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796209389;
	b=EokoKfPF8YlGsDpQnSteyoByAy4DTQ5QYkvphFiGyk1y9j6hPvI30kpVxOL/ZzS9E9SF
	 SOhm31i5pYUa60odmdobG7HDCR35XBLzh/AifmJqh2VJ911wTbMo79TjSnh06ebQf8Qxo
	 4YGTgVmLhPVfnBJVQAghhabKHf0B7Kj8Vpnqkc1eoyj909Xl8eU1oGetjV5Vw7Kz9FfAq
	 EbXj3//muMGa1h4didJ7DSgUJENQYSrLMXNmLHUGuXETPNo3CXGtcrO4oKiTPUFo0cKhq
	 zkutY68wlStZyvGegmM7rMpuBuu+NuxJfL4YQhHiEc9vYHdD6Ex9icpWbxXUOFs8hYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209389;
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
	bh=R2wPx82lG42h0E4JzohMe6BHXh9nEswsxpmp1a0lGpA=;
	b=ry0AA2KBBKerU/k3+wWTA1m/tGxrB642SVVX/kq6bF2+1erGFVSSlzLNkl9SHERuesez
	 8O39AtcLIJTr/jpkasq9pYs76LKQQWTnl5ZeH93I0VuOiEZjYxk+GaT/0ovl9+UWTJvIw
	 QdptWqYsSn2B0FQVZzcxmTy9T3cHv1AzZ1IN87OMbGr/xIv6jQAlssE2bH49ZGevc+0Ts
	 PsqOulH+2JVKNMfymC0m32hz4CWk6qAUD2BgWOd5PTgAgL0DP9wr4FEwlx0erTD+T03FH
	 BR5k9wUrgn45/BpZDK/A1yg29kOdEAJQcimuWjI7RalAi0YCzV9crrLsxTJ8tl7Q/QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H1Biti8H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.70
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011070.outbound.protection.outlook.com [40.93.194.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA084606A332;
	Wed,  2 Dec 2026 11:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA084606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H1Biti8H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mFPaC9AoF9Ro6NLoQpWqvTiCoGImZwPU2qz/7G+hZD35OJxZKc3u6Ge/EKFuoug/X6pitUsrfLUr+uN4lxxf6Qsb0iCveQDNzEh6MOdfeQpH9AY71AqJJzs6OkmEyKqSs+Tewv/aAvFgP6ybil55Uv/rvCHtS47E0V2WabQAzgdUVm+42kN3fepTRi97ylkdZGe3u73voK3Ed0lsE1/VpgIxhwaKIA7s7n32aU8LqVNQExGVfZpPeshxSZIat8CjsW3ke37YGm4vazmQNHFKJf9FvtL1jXkGhkRZbq+Qwel/3WNAvriWzyJnP78nxxKIFFGWI+YuMwhSU7g8TP/Pjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R2wPx82lG42h0E4JzohMe6BHXh9nEswsxpmp1a0lGpA=;
 b=wXVqGQCSCe/CIs5SZAXqFLl/eoA4+TqmF6ITgVZXwa+AOr/Hl6/RrUGsUOYxXJ4brOfoMqYMjJYpMiqySVa+I9BhQl+blIunD3y0rhKiAXMu5SxDlK1/SwFXyRTpzYOPUNx3T3bHb/ZKK8SZXlUsaHJiGUHjrTyWd0bkQiq2FoGOrzeQE94qwjnK9/u1e8GQr5Ji4p9PHpKCerH6TJhNpZsbPsm7iGNdr2eUV1uXK7h68h+gkwP1F14mBVEeGeCsE1BaZdmjqzgRpqQgn3hWSxLwGdTmWd+CH4gQZUDlhr01J+X9ym/H+YEBJ6MLiEDe79E3sW3D3fxDpNhWCZcQAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R2wPx82lG42h0E4JzohMe6BHXh9nEswsxpmp1a0lGpA=;
 b=H1Biti8H3poRqGWv/SNehjpBFwQgLm92CUBj0/NeNJEJZYsBxQpVf5an0l+NhhlCGPfcuTqLX0uvJsR1GXrbtitK28uEbK9sD+6iQRQmjkfXnqie9ak0+8MPRDrQuIZTk800HrYpZhvTrxfqds5avx4ZBXo6PYWAfaO9n53pQBtZsE/Nuc2mnj5cRYlRqRHzq8TpWq0ZnWPNeqs1vugahQuf3PzGsDl8BYVd+HswjG3UG8PdJYotVIN+T3TfUbxH3KRxykxGUDIET63jFI8/5hXJM8PWOfQ5S+R8jbMtaBauK3XnhJc80u9KbZtxfxBYVAIijK4oqiGmswk05OCkWA==
Received: from CH0P220CA0015.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::35)
 by DS7PR12MB6239.namprd12.prod.outlook.com (2603:10b6:8:95::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:03:01 +0000
Received: from BN5PEPF00046989.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::2b) by CH0P220CA0015.outlook.office365.com
 (2603:10b6:610:ef::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Wed, 2
 Dec 2026 11:03:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN5PEPF00046989.mail.protection.outlook.com (10.167.245.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 11:03:00 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:02:38 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:02:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 03:02:31 -0800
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
Subject: [PATCH net 2/2] net/mlx5e: Fix channel stall after NAPI moves to another CPU
Date: Wed, 2 Dec 2026 13:02:07 +0200
Message-ID: <20261202110207.3387859-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261202110207.3387859-1-tariqt@nvidia.com>
References: <20261202110207.3387859-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF00046989:EE_|DS7PR12MB6239:EE_
X-MS-Office365-Filtering-Correlation-Id: d04aa4c9-2cba-4fad-7b4d-08df5063d48b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|22082099003|18002099003|6133799003|261009223027099003|13003099007|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|5023799004|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	fdSkFfs/tcO2k07J4pkvmYd5xiD1sctSeaB10oG81zMl46wJyeI5z11ovclXLpieklTeyN8ECA1jqa1pbIp9ZDlyCB2YBk76mMhv7nk8QZTzLvQLOnRYiORc4vVvTfmNtxLziEWwXs/wT15/4selZD+xfHbBSwM2vNOTTKmyB4LOLYmg47Dkwa+zvNtGG5xNe/RfmK8g83aHGajfCMOoifBf0qnW5k/1R+NuvfemdGnh3jaJC/d/dvfQClmqT1OT7lkdU1++ISiqElbLPUCKzw6D9sJ9hTJNvhQ2ukZOUzlv7MC5yPAAbfkGKbdFHdBg44sfUnJY8/DZI4eHCHLD3xoWX2V+0AsPC9QC2mtQRrpiiC+0Yo8E/sq3nDyh7owzxgymiUi+w15Lqhjnfb9DBPz6q1yfH1eS+Q9QLENdUawIAk0PE2pcEmeXZrLYq+Vpj0JXTcgjUZFPTeqhO3URZP7os/aDKUegS4JHiCgk0eJfAkJ03NTfmHOuXahpeDlSPmxFy73PWipMU+fg3+uQQvPk/UNZqna4jS7hbgaZEHpQgVKwJ3H/LDvbV5H5vPq9VO2TnQBDfSWbTGn2b1uTIBrpLzAUOp+x8hJQWcsymgsY3MyzEDOn7C6AoF1s6RGOJf9pp8zyOUCxPMEv/KZU2QPrgpQi4Rmmg0Pi4Yx3tdAfiIwjaAXs7jCTre5tAfhKAB1grWqc85BH9FzsRdTUnA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(13003099007)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(5023799004)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H2udIVJcoaWsObyj1QJfkWkvPNAi4Zk/gVSN/Cp5FARzrqqCN09urWuR5uL/jrheCfHy+g+jo5CdQnULYro3ZYW29nluTSaVhEXjpViLvbm6Jdk03iIx0rgbXARg1LxSD1UADzR5m2lWmWq/a7t3Y88y4PsbT6POoHpdseNMkKt7/HPx9+LieKdsPDRpGKtMEHEMvqze2p5OrJmRnlNGDQAzW1+Lp4+F0TzaYxnQplefIp9UgDz3sKGKdKcUYZPr6e/LtClwAf+iUl7BKqwj8xBV5FTe7/4WvU8Zv4dly0jflKLdX0b+wRSvuJe5G4VL+WpACAiDXsBcbZjsNyOQX7PrcN7yLiFQjJ5BlZ4pqf6TmCc/tKzMNvtnj3sbKQrIbE8t1BycZMqx7HdwYn6nijrj5HQ/CObEWswQB78Wjn98wAKO7goQy112k7yZhQhi
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:03:00.6050
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d04aa4c9-2cba-4fad-7b4d-08df5063d48b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046989.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6239

When mlx5e_napi_poll() has more work but runs on a CPU outside the
IRQ's affinity mask, it completes NAPI and re-arms the CQs, counting on
the arm to raise an event that reschedules NAPI on the right CPU.

However, the device raises an event on arm only for CQEs that no
previous event reported [1]. If all the unconsumed CQEs were already
reported, the arm raises nothing and the channel stalls: RX drops once
the RQ runs dry, and a sender blocked on its socket buffer never gets
its TX completions.

With threaded NAPI the poll thread runs wherever the scheduler puts it,
so a busy channel takes this path on nearly every poll, as Josef Bacik
reported. Softirq NAPI can hit the stall when the IRQ affinity changes
under load.

Fix it by making sure, before the arm, that an event is still to come
on the ICOSQ CQ. Once the poll drained that CQ, any WQE still in flight
completes with a CQE that no event has reported. If none is in flight,
post a NOP; an idle ICOSQ always has room for it. If the ICOSQ CQ was
not drained, or the ICOSQ is disabled or in recovery, poll another
round instead.

Don't take this path under busy polling, where napi_complete_done()
returns false and the NOP would be posted for nothing. The poll that
hands NAPI back when busy polling stops still takes it.

This also covers busy XSK, so the NOP posted for it on the async ICOSQ
is redundant. Remove it. ch_force_irq, which counted those NOPs, now
counts every interrupt forced by this path.

For threaded NAPI and for deferred hard IRQs this only prevents the
stall. Taking this path still cannot move the poll there, and it now
costs a NOP every time.

Tested on ConnectX-6 Dx with threaded NAPI, the NAPI thread and the
channel IRQ pinned to different CPUs. Before the fix, RX stalled under
a UDP flood in 4 of 5 runs, and TX completions stopped within 16 s in
5 of 6 runs. With the fix, no run stalled, also with AF_XDP zero-copy,
with busy polling, and with an IRQ or NAPI thread moved every 2 s.

[1] https://lore.kernel.org/all/20210222155559.GH2643399@ziepe.ca/

Fixes: a8c2eb15797a ("net/mlx5e: Stop NAPI when irq balancer changes affinity")
Reported-by: Josef Bacik <josef@toxicpanda.com>
Closes: https://lore.kernel.org/all/20261021-b4-mlx5e-threaded-napi-stall-v1-1-d719c17b3ec4@toxicpanda.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 .../ethernet/mellanox/mlx5/counters.rst       |  7 ++--
 .../net/ethernet/mellanox/mlx5/core/en_txrx.c | 39 +++++++++++++++----
 2 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/mellanox/mlx5/counters.rst b/Documentation/networking/device_drivers/ethernet/mellanox/mlx5/counters.rst
index cc498895f92e..518b171db46e 100644
--- a/Documentation/networking/device_drivers/ethernet/mellanox/mlx5/counters.rst
+++ b/Documentation/networking/device_drivers/ethernet/mellanox/mlx5/counters.rst
@@ -427,9 +427,10 @@ the software port.
      - Error
 
    * - `ch[i]_force_irq`
-     - Number of times NAPI is triggered by XSK wakeups by posting a NOP to
-       ICOSQ.
-     - Acceleration
+     - The number of times the NAPI poll function stopped execution on a CPU
+       due to a change in affinity and forced an interrupt to reschedule NAPI,
+       on channel i.
+     - Informative
 
    * - `rx[i]_congst_umr`
      - The number of times an outstanding UMR request is delayed due to
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c
index 185105606469..a357c1ee24bc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c
@@ -43,6 +43,10 @@ static inline bool mlx5e_channel_no_affinity_change(struct mlx5e_channel *c)
 {
 	int current_cpu = smp_processor_id();
 
+	/* Busy polling can't complete NAPI, so the IRQ can't move it. */
+	if (test_bit(NAPI_STATE_IN_BUSY_POLL, &c->napi.state))
+		return true;
+
 	return cpumask_test_cpu(current_cpu, c->aff_mask);
 }
 
@@ -85,6 +89,23 @@ void mlx5e_trigger_irq(struct mlx5e_icosq *sq)
 	mlx5e_notify_hw(wq, sq->pc, sq->uar_map, &nopwqe->ctrl);
 }
 
+static bool mlx5e_channel_force_irq(struct mlx5e_channel *c)
+{
+	struct mlx5e_icosq *icosq = &c->icosq;
+	bool sync_locked, forced = false;
+
+	sync_locked = mlx5e_icosq_sync_lock(icosq);
+	if (likely(test_bit(MLX5E_SQ_STATE_ENABLED, &icosq->state) &&
+		   !test_bit(MLX5E_SQ_STATE_RECOVERING, &icosq->state))) {
+		if (icosq->pc == icosq->cc)
+			mlx5e_trigger_irq(icosq);
+		forced = true;
+	}
+	mlx5e_icosq_sync_unlock(icosq, sync_locked);
+
+	return forced;
+}
+
 static bool mlx5e_napi_xsk_post(struct mlx5e_xdpsq *xsksq, struct mlx5e_rq *xskrq)
 {
 	bool need_wakeup = xsk_uses_need_wakeup(xskrq->xsk_pool);
@@ -132,7 +153,7 @@ int mlx5e_napi_poll(struct napi_struct *napi, int budget)
 	struct mlx5e_rq *xskrq = &c->xskrq;
 	struct mlx5e_rq *rq = &c->rq;
 	bool aff_change = false;
-	bool busy_xsk = false;
+	bool icosq_drained;
 	bool busy = false;
 	int work_done = 0;
 	u16 qos_sqs_size;
@@ -179,7 +200,8 @@ int mlx5e_napi_poll(struct napi_struct *napi, int budget)
 
 	busy |= work_done == budget;
 
-	mlx5e_poll_ico_cq(&c->icosq.cq);
+	icosq_drained = mlx5e_poll_ico_cq(&c->icosq.cq) <
+			MLX5E_TX_CQ_POLL_BUDGET;
 	if (aicosq) {
 		if (mlx5e_poll_ico_cq(&aicosq->cq))
 			/* Don't clear the flag if nothing was polled to prevent
@@ -195,9 +217,7 @@ int mlx5e_napi_poll(struct napi_struct *napi, int budget)
 
 		if (xsk_open) {
 			busy |= mlx5e_poll_xdpsq_cq(&xsksq->cq);
-			busy_xsk |= mlx5e_napi_xsk_post(xsksq, xskrq);
-
-			busy |= busy_xsk;
+			busy |= mlx5e_napi_xsk_post(xsksq, xskrq);
 		}
 	}
 
@@ -211,6 +231,11 @@ int mlx5e_napi_poll(struct napi_struct *napi, int budget)
 			work_done = budget;
 			goto out;
 		}
+		if (unlikely(!icosq_drained || !mlx5e_channel_force_irq(c))) {
+			/* No guaranteed event; poll another round. */
+			work_done = budget;
+			goto out;
+		}
 		ch_stats->aff_change++;
 		aff_change = true;
 		if (work_done == budget)
@@ -252,10 +277,8 @@ int mlx5e_napi_poll(struct napi_struct *napi, int budget)
 			mlx5e_cq_arm(&c->xdpsq->cq);
 	}
 
-	if (unlikely(aff_change && busy_xsk)) {
-		mlx5e_trigger_napi_async_icosq(c);
+	if (unlikely(aff_change))
 		ch_stats->force_irq++;
-	}
 
 out:
 	rcu_read_unlock();
-- 
2.44.0

