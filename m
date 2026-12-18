Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631431;
	b=xchzL4ARYaPxQhUd8TTfLx1AWoUUrz4pgHgcSgLyTXhrEsN2yQY70+YEWZde87vcDbn9
	 ciWzs1rcv19UC8FeSN94m01mfP3p6DYslVdF9Yjb2fY291acCtwM9nvysCeNAwq6IjJ1H
	 52XXxIQ+MSkSvVlHan6xz2q+N0Qv9ZQPEH49RiVxnFmXwOTnRl5Vq1tUTIyfRf8/UoeBy
	 8sE6Y+r8P9FRg4yb2B8BY2s7rajJDP0h3P0+lm2t+M9zmCdLuyiKS4Ed01l7UIIO2eWrh
	 k6BEadmhl3GfxHghw5eSFHzwo1iZTpQ+6yGXb13qVtRmQou5QWimnrAc7MB0DTGao7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tq25rin/dghD1u0wS/x/cDkcUvpVEyDyPee8mRnueM8=;
	b=WGWkaadbKUvSkIhnkTluwF8gJeEllFe7EZwn+SYFrSynDijqf+g0/TRMgKdRv1mYK7uz
	 ok/XhvnG6IZpCHdn2djkeCJlG3lpcktoKxok5rWLXiPJaGjmgLlJ4ZxGKpEn3rE7jjmTK
	 9aF68IR00hVZ0DJcQTtwGxyMdvqq4RPBGgu5H1mwFnSPUGtAzh5wsLxAM2N1IpQQ0Fykx
	 EkEVB4EoXZASEB6NFNp7gnkXvkrcpI5rDRE71tC5dfINtoxXv8txFj5zpCv09zWDEoT3/
	 J1HJDMawrRkkml+2GGu1EVacQNJcY/05IWMD0OPMcyWvXMDiIgmBrH4Ui8aGP8odDEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ac0DclfO;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F106606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 22:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F106606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ac0DclfO
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so5892667c88.1
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 14:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797631429; x=1798236229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tq25rin/dghD1u0wS/x/cDkcUvpVEyDyPee8mRnueM8=;
        b=ac0DclfO+hk/BfGyqQQG1v9B/KxQ/vDDlbLYWgaveBdMQeGBcskOJPPzpW1XkNyV0D
         XVavXLHpQ1v4CxY8gJprkc9BxiZpUPuCU8tfyFyEtk2QrzYxsUhoUm0WAv+DhYy1SWUM
         HO/nDqkfqeQExgizcg+Qcq1GcarQHUNKFmYLqpzAVOZEUxJEAuBSlEq33jFU/Dv2Eu9D
         iLR5WMg6U3RhpWI3ppbMva1TuqmGH8ZNspyzR0GS6M8UC6dftB7ixB5dLc42tz1NvwKg
         wUk1MSvGYr8GogHqED4Z0MzphqxJSyaYAYzeRubzHUViN9/EmmNrthPj/whAXlwE8VZP
         0aXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631429; x=1798236229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tq25rin/dghD1u0wS/x/cDkcUvpVEyDyPee8mRnueM8=;
        b=xCtO6HFwRNEFWL4y3ooln6HF2e09JrgbxefJbfhylJ3ZGn5Yp/Sx469jV+qMiuH5A0
         sQHg9Y1gsKLv3Efn3xCk1kMO/irtvYtmQJLfeSFfc56K2NEnyXTd+ikzhuLZF11TlQ5/
         Itib3fE2UdeYX4EbiEU8Qg3Zl/s5BMJtn1MVLLEX1OWyo/ImdXWMiLOEKGfTAryT4V2h
         QPMgdcyZjUeBGMXgYI34SbREXJfOeVJGvXTQhCybrO8J9MXUnlB79a9T7uVIpYCGV6/8
         dn+zySR9HB8gPiXPUYs5Vel4xjJYGhGbMh9shmERoqCjzwN7k7WdybWul8Ns1tlHKwlP
         amKg==
X-Forwarded-Encrypted: i=1; AL+hErFBs4Y6aVOhIWoboW7NFJ/CpVu3XkMbAfqlmC11IgR2+p15SvYrXJ4BynnIbGZSJ3xtbcyOLRdTVyV5@vger.kernel.org
X-Gm-Message-State: AB4q+uFwyOXkvdg4E5S4YmHhofXDII0GU7VVmmXQat8rN5DvWg8Lly0Y
	+UEIp98DLoJMj8KQ37AOkwW4lGvDkZfvP2rUI3buiUR+Ke1mTXB1o5OZwy4skLC/iWBh+7zlLRG
	5msVWljA=
X-Gm-Gg: AZFdTZf9fiopypvuPaG9jXNxsqE5vhC/+SJ01ah2QL4G4hdRdhpp3jP9jqkZYWR+dqZ
	PtynJ3h/fxcNgIXtL1VeZwJg3nQFLXm+iuAH3A8YJIfDsoRuUR/8lk8ZsOQEpYk/jPNnVEWqoSO
	ogykogIRUbSPjo+rYfYWp44NvWC8vEgAwqGQ8JLI04NYGtybMpVBNbUtG9UiFfDpXfs/Pu8Cat2
	Tra6OjR5tGDrwiCofCgLVYTWiNLSC0BPzfU1j01EV/IFO5ux+w6C/Wxj/9OEt5yUwW7hy0x68vc
	LZsQFxGl/wxDwvYN9lrkATs/S4dF8HUZwRmPqIFws2X9Pg2RG0bLCKWhf6rJ3viShvxAU8B2VzQ
	k8dBqDjX9/FkyfQG1y6E4vW9REahHyGr2L4Oyl0RmRQ6X1wlrStG3Kh8YkB1wzmcT0HvMLgwvZG
	XDPiNys3CPKuFDrHHNKCH6lMon22xHsk1RY9LorlNBeCXjvs52zZFBsMiHriPKEKp6oKGniyaPG
	/Gf4Tv3gcphOTWKK2deqtoggCBCud9bJ3lQwTPVbGB0LnQOgkPv3VNg+xqzSLbffzhNNS4ry9Q1
	6U9y7HX4M5rENhKmlTzGpbJW+d7J8A9p8IZRJqe/AcSrL6aBubLu77eapW2yqQBorm6O52Xv6Bo
	bAxs=
X-Received: by 2002:a05:7300:8182:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a7265a58cmr8914027eec.31.1797631428982;
        Fri, 18 Dec 2026 14:03:48 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm32367593eec.2.2026.12.18.14.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:03:48 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Yael Chemla <ychemla@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>
Subject: [PATCH net-next v2] net/mlx5e: Hash aRFS-steered packets like RSS
Date: Fri, 18 Dec 2026 15:03:14 -0700
Message-ID: <20261218220314.1472481-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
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

aRFS rules forward matching packets to the channel's direct TIR. Direct
TIRs are created with rx_hash_fn = INVERTED_XOR8 and no hash fields, so
the CQE of a steered packet carries no RSS hash. mlx5e then leaves
skb->hash unset and the stack computes a software flow hash, which
differs from the Toeplitz hash the same flow had on its RSS queue.

RFS indexes its per-queue flow table by skb->hash. The aRFS rule is
created for the slot of the RSS hash (set_rps_cpu() runs for a packet
that arrived on the RSS queue), but once the rule is active the flow's
packets look up the slot of the software hash. The slot the rule was
created for is never refreshed by the flow it steers, so
rps_may_expire_flow() reports the flow idle after 10 * table size
packets on its CPU, mlx5 removes the rule, the flow falls back to RSS
and is steered again.

On a 6.18-based kernel with 64 busy nvme-tcp connections this was about
28 rule add/expire cycles per second, every connection re-steered every
few seconds; the skb->hash of each connection differed between its RSS
queue (NIC hash) and its aRFS queue (sw_hash = 1). The churn grows with
the number of steered flows, since every busy flow keeps losing and
re-adding its rule. With thousands of nvme-tcp connections the driver
spends its time adding and removing flow rules, and flows spend part of
their time on the wrong CPU, so aRFS does not scale to that many
connections. Disabling rxhash hides the problem, since both paths then
use a software hash.

Add, per channel and per aRFS traffic type (IPv4/IPv6 x TCP/UDP), a TIR
that points to the channel's direct RQT, like the direct TIR, but uses
the hash function, Toeplitz key, symmetric setting and hash fields of
the default RSS context. Point aRFS rules at these TIRs. Steered packets
then carry the same hash as on the RSS path, so RFS keeps refreshing the
slot the rule was created for.

The new TIRs share the direct RQT, so they follow the channel's RQ,
XSK and the drop RQ like the direct TIR does, and use the same packet
merge and self loopback settings. They are updated along with the
default RSS context when its key, function, symmetric setting or hash
fields are set, and on LRO changes. They are only created for the NIC
profile when the device supports aRFS, at a cost of four TIRs per
possible channel. If they cannot be created, aRFS rules use the direct
TIRs as before. Direct TIRs are unchanged for their other users.

Tested on a ConnectX-6 Lx (MCX631102AS-ADAT, firmware 26.42.1000).

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---
v2:
- Only create the aRFS TIRs when the device supports aRFS
  (mlx5e_fs_has_arfs()), and fall back to the direct TIRs instead of
  failing mlx5e_rx_res_create() when they cannot be created.
- Drop the mlx5e_get_pf_num_tirs() change: no aRFS TIRs exist in
  switchdev mode, the only mode where that budget is used.
- Return errors from the aRFS TIR hash update to the ethtool callers,
  and warn when the TIR builder cannot be allocated.
- Add the tested hardware to the commit message.
- Target net-next.

v1: https://lore.kernel.org/all/20261215195256.4123856-1-mkhalfella@purestorage.com/
---
 .../ethernet/mellanox/mlx5/core/en/rx_res.c   | 206 +++++++++++++++++-
 .../ethernet/mellanox/mlx5/core/en/rx_res.h   |   7 +
 .../net/ethernet/mellanox/mlx5/core/en_arfs.c |  28 ++-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |   2 +
 4 files changed, 232 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
index 852039470544..9c9c53f05ffa 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
@@ -23,6 +23,7 @@ struct mlx5e_rx_res {
 	struct {
 		struct mlx5e_rqt direct_rqt;
 		struct mlx5e_tir direct_tir;
+		struct mlx5e_tir arfs_tir[MLX5E_RX_RES_NUM_ARFS_TT];
 	} *channels;
 
 	struct {
@@ -31,6 +32,74 @@ struct mlx5e_rx_res {
 	} ptp;
 };
 
+/* arfs_tir[] is indexed by traffic type: the aRFS traffic types must be the
+ * first entries of enum mlx5_traffic_types.
+ */
+static_assert(MLX5_TT_IPV4_TCP == 0 && MLX5_TT_IPV6_TCP == 1 &&
+	      MLX5_TT_IPV4_UDP == 2 && MLX5_TT_IPV6_UDP == 3);
+
+static bool mlx5e_rx_res_is_arfs_tt(enum mlx5_traffic_types tt)
+{
+	return (unsigned int)tt < MLX5E_RX_RES_NUM_ARFS_TT;
+}
+
+static bool mlx5e_rx_res_has_arfs_tirs(struct mlx5e_rx_res *res)
+{
+	return res->features & MLX5E_RX_RES_FEATURE_ARFS;
+}
+
+static void mlx5e_rx_res_arfs_build_rss(struct mlx5e_rx_res *res,
+					struct mlx5e_tir_builder *builder,
+					enum mlx5_traffic_types tt)
+{
+	struct mlx5e_rss_params_traffic_type rss_tt;
+	struct mlx5e_rss_params_hash rss_hash;
+
+	rss_hash = mlx5e_rss_get_hash(res->rss[0]);
+	rss_tt = mlx5e_rss_get_default_tt_config(tt);
+	rss_tt.rx_hash_fields = mlx5e_rss_get_hash_fields(res->rss[0], tt);
+	mlx5e_tir_builder_build_rss(builder, &rss_hash, &rss_tt, false);
+}
+
+/* Re-apply rss[0]'s hash function, key and fields for traffic type @tt to
+ * that type's aRFS TIR on all channels. No-op if @tt has no aRFS TIRs.
+ */
+static int mlx5e_rx_res_arfs_tirs_update_hash(struct mlx5e_rx_res *res,
+					      enum mlx5_traffic_types tt)
+{
+	struct mlx5e_tir_builder *builder;
+	int err, final_err = 0;
+	unsigned int ix;
+
+	if (!mlx5e_rx_res_has_arfs_tirs(res) || !mlx5e_rx_res_is_arfs_tt(tt))
+		return 0;
+
+	builder = mlx5e_tir_builder_alloc(true);
+	if (!builder) {
+		mlx5_core_warn(res->mdev,
+			       "Failed to update hash of aRFS TIRs, tt %d: err = %d\n",
+			       tt, -ENOMEM);
+		return -ENOMEM;
+	}
+
+	mlx5e_rx_res_arfs_build_rss(res, builder, tt);
+
+	for (ix = 0; ix < res->max_nch; ix++) {
+		struct mlx5e_tir *tir = &res->channels[ix].arfs_tir[tt];
+
+		err = mlx5e_tir_modify(tir, builder);
+		if (err) {
+			mlx5_core_warn(res->mdev,
+				       "Failed to update hash of aRFS TIR %#x for channel %u, tt %d: err = %d\n",
+				       mlx5e_tir_get_tirn(tir), ix, tt, err);
+			final_err = final_err ? : err;
+		}
+	}
+
+	mlx5e_tir_builder_free(builder);
+	return final_err;
+}
+
 /* API for rx_res_rss_* */
 
 static u32 *get_vhca_ids(struct mlx5e_rx_res *res, int offset)
@@ -252,7 +321,9 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
 			      const bool *symmetric)
 {
 	u32 *vhca_ids = get_vhca_ids(res, 0);
+	enum mlx5_traffic_types tt;
 	struct mlx5e_rss *rss;
+	int err, final_err = 0;
 
 	if (rss_idx >= MLX5E_MAX_NUM_RSS)
 		return -EINVAL;
@@ -261,8 +332,17 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
 	if (!rss)
 		return -ENOENT;
 
-	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
-				  res->rss_rqns, vhca_ids, res->rss_nch);
+	err = mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
+				 res->rss_rqns, vhca_ids, res->rss_nch);
+	if (err || rss_idx != 0 || !(key || hfunc || symmetric))
+		return err;
+
+	/* aRFS TIRs hash like rss[0]; keep them in sync. */
+	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
+		err = mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
+		final_err = final_err ? : err;
+	}
+	return final_err;
 }
 
 int mlx5e_rx_res_rss_get_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
@@ -284,6 +364,7 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
 				     enum mlx5_traffic_types tt, u8 rx_hash_fields)
 {
 	struct mlx5e_rss *rss;
+	int err;
 
 	if (rss_idx >= MLX5E_MAX_NUM_RSS)
 		return -EINVAL;
@@ -292,7 +373,12 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
 	if (!rss)
 		return -ENOENT;
 
-	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
+	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
+	if (err || rss_idx != 0)
+		return err;
+
+	/* aRFS TIRs hash like rss[0]; keep them in sync. */
+	return mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
 }
 
 int mlx5e_rx_res_rss_cnt(struct mlx5e_rx_res *res)
@@ -480,6 +566,75 @@ static void mlx5e_rx_res_channels_destroy(struct mlx5e_rx_res *res)
 	kvfree(res->channels);
 }
 
+static void mlx5e_rx_res_arfs_tirs_destroy(struct mlx5e_rx_res *res,
+					   unsigned int nch)
+{
+	unsigned int ix;
+	int tt;
+
+	if (!mlx5e_rx_res_has_arfs_tirs(res))
+		return;
+
+	for (ix = 0; ix < nch; ix++)
+		for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
+			mlx5e_tir_destroy(&res->channels[ix].arfs_tir[tt]);
+}
+
+/* Per channel and per aRFS traffic type, create a TIR that points to the
+ * channel's direct RQT and hashes with rss[0]'s parameters. Packets steered
+ * by aRFS then carry the same skb->hash as on the RSS path.
+ */
+static int mlx5e_rx_res_arfs_tirs_init(struct mlx5e_rx_res *res)
+{
+	bool inner_ft_support = res->features & MLX5E_RX_RES_FEATURE_INNER_FT;
+	bool self_lb_blk = res->features & MLX5E_RX_RES_FEATURE_SELF_LB_BLOCK;
+	const struct mlx5e_packet_merge_param *merge = &res->pkt_merge_param;
+	u32 tdn = res->mdev->mlx5e_res.hw_objs.td.tdn;
+	struct mlx5e_tir_builder *builder;
+	unsigned int ix;
+	int err = 0;
+	int tt;
+
+	if (!mlx5e_rx_res_has_arfs_tirs(res))
+		return 0;
+
+	builder = mlx5e_tir_builder_alloc(false);
+	if (!builder)
+		return -ENOMEM;
+
+	for (ix = 0; ix < res->max_nch; ix++) {
+		u32 rqtn = mlx5e_rqt_get_rqtn(&res->channels[ix].direct_rqt);
+		struct mlx5e_tir *tirs = res->channels[ix].arfs_tir;
+
+		for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
+			mlx5e_tir_builder_build_rqt(builder, tdn, rqtn,
+						    inner_ft_support);
+			mlx5e_tir_builder_build_packet_merge(builder, merge);
+			mlx5e_tir_builder_build_self_lb_block(builder,
+							      self_lb_blk,
+							      self_lb_blk);
+			mlx5e_rx_res_arfs_build_rss(res, builder, tt);
+
+			err = mlx5e_tir_init(&tirs[tt], builder, res->mdev,
+					     true);
+			mlx5e_tir_builder_clear(builder);
+			if (err) {
+				mlx5_core_warn(res->mdev,
+					       "Failed to create an aRFS TIR: err = %d, ix = %u, tt = %d\n",
+					       err, ix, tt);
+				while (--tt >= 0)
+					mlx5e_tir_destroy(&tirs[tt]);
+				mlx5e_rx_res_arfs_tirs_destroy(res, ix);
+				goto out;
+			}
+		}
+	}
+
+out:
+	mlx5e_tir_builder_free(builder);
+	return err;
+}
+
 static void mlx5e_rx_res_ptp_destroy(struct mlx5e_rx_res *res)
 {
 	mlx5e_tir_destroy(&res->ptp.tir);
@@ -516,13 +671,25 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
 	if (err)
 		goto err_rss_destroy;
 
+	/* aRFS TIRs are optional: without them aRFS rules use the direct
+	 * TIRs, as before.
+	 */
+	err = mlx5e_rx_res_arfs_tirs_init(res);
+	if (err) {
+		mlx5_core_warn(mdev,
+			       "Failed to create aRFS TIRs, err = %d; aRFS will use direct TIRs\n",
+			       err);
+		res->features &= ~MLX5E_RX_RES_FEATURE_ARFS;
+	}
+
 	err = mlx5e_rx_res_ptp_init(res);
 	if (err)
-		goto err_channels_destroy;
+		goto err_arfs_tirs_destroy;
 
 	return res;
 
-err_channels_destroy:
+err_arfs_tirs_destroy:
+	mlx5e_rx_res_arfs_tirs_destroy(res, res->max_nch);
 	mlx5e_rx_res_channels_destroy(res);
 err_rss_destroy:
 	__mlx5e_rx_res_rss_destroy(res, 0);
@@ -534,6 +701,7 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
 void mlx5e_rx_res_destroy(struct mlx5e_rx_res *res)
 {
 	mlx5e_rx_res_ptp_destroy(res);
+	mlx5e_rx_res_arfs_tirs_destroy(res, res->max_nch);
 	mlx5e_rx_res_channels_destroy(res);
 	mlx5e_rx_res_rss_destroy_all(res);
 	mlx5e_rx_res_free(res);
@@ -549,6 +717,15 @@ u32 mlx5e_rx_res_get_tirn_direct(struct mlx5e_rx_res *res, unsigned int ix)
 	return mlx5e_tir_get_tirn(&res->channels[ix].direct_tir);
 }
 
+u32 mlx5e_rx_res_get_tirn_arfs(struct mlx5e_rx_res *res, unsigned int ix,
+			       enum mlx5_traffic_types tt)
+{
+	if (!mlx5e_rx_res_has_arfs_tirs(res) || !mlx5e_rx_res_is_arfs_tt(tt))
+		return mlx5e_rx_res_get_tirn_direct(res, ix);
+
+	return mlx5e_tir_get_tirn(&res->channels[ix].arfs_tir[tt]);
+}
+
 u32 mlx5e_rx_res_get_tirn_rss(struct mlx5e_rx_res *res, enum mlx5_traffic_types tt)
 {
 	struct mlx5e_rss *rss = res->rss[0];
@@ -675,7 +852,7 @@ int mlx5e_rx_res_packet_merge_set_param(struct mlx5e_rx_res *res,
 					struct mlx5e_packet_merge_param *pkt_merge_param)
 {
 	struct mlx5e_tir_builder *builder;
-	int err, final_err;
+	int tt, err, final_err;
 	unsigned int ix;
 
 	builder = mlx5e_tir_builder_alloc(true);
@@ -708,6 +885,23 @@ int mlx5e_rx_res_packet_merge_set_param(struct mlx5e_rx_res *res,
 			if (!final_err)
 				final_err = err;
 		}
+
+		if (!mlx5e_rx_res_has_arfs_tirs(res))
+			continue;
+
+		for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
+			struct mlx5e_tir *tir = &res->channels[ix].arfs_tir[tt];
+
+			err = mlx5e_tir_modify(tir, builder);
+			if (err) {
+				mlx5_core_warn(res->mdev,
+					       "Failed to update packet merge state of aRFS TIR %#x for channel %u: err = %d\n",
+					       mlx5e_tir_get_tirn(tir),
+					       ix, err);
+				if (!final_err)
+					final_err = err;
+			}
+		}
 	}
 
 	up_write(&res->pkt_merge_param_sem);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.h b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.h
index 8fff18d64978..4a13daf215c8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.h
@@ -11,6 +11,10 @@
 #include "rss.h"
 
 #define MLX5E_MAX_NUM_RSS 16
+/* aRFS traffic types: IPv4/IPv6 x TCP/UDP, the first entries of
+ * enum mlx5_traffic_types
+ */
+#define MLX5E_RX_RES_NUM_ARFS_TT (MLX5_TT_IPV6_UDP + 1)
 
 struct mlx5e_rx_res;
 
@@ -22,6 +26,7 @@ enum mlx5e_rx_res_features {
 	MLX5E_RX_RES_FEATURE_PTP = BIT(1),
 	MLX5E_RX_RES_FEATURE_MULTI_VHCA = BIT(2),
 	MLX5E_RX_RES_FEATURE_SELF_LB_BLOCK = BIT(3),
+	MLX5E_RX_RES_FEATURE_ARFS = BIT(4),
 };
 
 /* Setup */
@@ -34,6 +39,8 @@ void mlx5e_rx_res_destroy(struct mlx5e_rx_res *res);
 
 /* TIRN getters for flow steering */
 u32 mlx5e_rx_res_get_tirn_direct(struct mlx5e_rx_res *res, unsigned int ix);
+u32 mlx5e_rx_res_get_tirn_arfs(struct mlx5e_rx_res *res, unsigned int ix,
+			       enum mlx5_traffic_types tt);
 u32 mlx5e_rx_res_get_tirn_rss(struct mlx5e_rx_res *res, enum mlx5_traffic_types tt);
 u32 mlx5e_rx_res_get_tirn_rss_inner(struct mlx5e_rx_res *res, enum mlx5_traffic_types tt);
 u32 mlx5e_rx_res_get_tirn_ptp(struct mlx5e_rx_res *res);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
index 6baffc76de3a..f66419411a57 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
@@ -504,6 +504,17 @@ static struct arfs_table *arfs_get_table(struct mlx5e_arfs_tables *arfs,
 	return NULL;
 }
 
+static enum mlx5_traffic_types arfs_rule_get_tt(struct mlx5e_arfs_tables *arfs,
+						const struct arfs_tuple *tuple)
+{
+	struct arfs_table *arfs_table;
+
+	arfs_table = arfs_get_table(arfs, tuple->ip_proto, tuple->etype);
+	if (!arfs_table)
+		return MLX5_NUM_TT;
+	return arfs_get_tt(arfs_table - arfs->arfs_tables);
+}
+
 static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
 					      struct arfs_rule *arfs_rule)
 {
@@ -515,6 +526,7 @@ static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
 	struct arfs_table *arfs_table;
 	struct mlx5_flow_spec *spec;
 	struct mlx5_flow_table *ft;
+	enum mlx5_traffic_types tt;
 	int err = 0;
 
 	spec = kvzalloc_obj(*spec);
@@ -588,7 +600,9 @@ static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
 		       16);
 	}
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_TIR;
-	dest.tir_num = mlx5e_rx_res_get_tirn_direct(priv->rx_res, arfs_rule->rxq);
+	tt = arfs_get_tt(arfs_table - arfs->arfs_tables);
+	dest.tir_num = mlx5e_rx_res_get_tirn_arfs(priv->rx_res,
+						  arfs_rule->rxq, tt);
 	rule = mlx5_add_flow_rules(ft, spec, &flow_act, &dest, 1);
 	if (IS_ERR(rule)) {
 		err = PTR_ERR(rule);
@@ -605,13 +619,18 @@ static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
 }
 
 static void arfs_modify_rule_rq(struct mlx5e_priv *priv,
-				struct mlx5_flow_handle *rule, u16 rxq)
+				struct arfs_rule *arfs_rule)
 {
+	struct mlx5e_arfs_tables *arfs = mlx5e_fs_get_arfs(priv->fs);
+	struct mlx5_flow_handle *rule = arfs_rule->rule;
 	struct mlx5_flow_destination dst = {};
+	enum mlx5_traffic_types tt;
+	u16 rxq = arfs_rule->rxq;
 	int err = 0;
 
 	dst.type = MLX5_FLOW_DESTINATION_TYPE_TIR;
-	dst.tir_num = mlx5e_rx_res_get_tirn_direct(priv->rx_res, rxq);
+	tt = arfs_rule_get_tt(arfs, &arfs_rule->tuple);
+	dst.tir_num = mlx5e_rx_res_get_tirn_arfs(priv->rx_res, rxq, tt);
 	err =  mlx5_modify_rule_destination(rule, &dst, NULL);
 	if (err) {
 		priv->channel_stats[rxq]->rq.arfs_err++;
@@ -640,8 +659,7 @@ static void arfs_handle_work(struct work_struct *work)
 		arfs_rule->rule = rule;
 		priv->channel_stats[arfs_rule->rxq]->rq.arfs_add++;
 	} else {
-		arfs_modify_rule_rq(priv, arfs_rule->rule,
-				    arfs_rule->rxq);
+		arfs_modify_rule_rq(priv, arfs_rule);
 	}
 out:
 	arfs_may_expire_flow(priv);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index fdfa7c5f7f51..27f390cd940a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6318,6 +6318,8 @@ static int mlx5e_init_nic_rx(struct mlx5e_priv *priv)
 		features |= MLX5E_RX_RES_FEATURE_INNER_FT;
 	if (mlx5_get_sd(priv->mdev))
 		features |= MLX5E_RX_RES_FEATURE_MULTI_VHCA;
+	if (mlx5e_fs_has_arfs(priv->netdev))
+		features |= MLX5E_RX_RES_FEATURE_ARFS;
 
 	priv->rx_res = mlx5e_rx_res_create(priv->mdev, features, priv->max_nch, priv->drop_rq.rqn,
 					   &priv->channels.params.packet_merge,
-- 
2.56.1

