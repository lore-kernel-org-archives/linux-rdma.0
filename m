Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364398;
	b=zGzi+HlPl0qBg9umREWWnt47NP4U8uR0YNXWQrTaiC1rLg+T0Bk1lH/uCyAXo3sF6LUm
	 Zu34AAhGLmuJkMmCne7Dupgr6UhnAncSxA7Mu0OyTyfQcBPuoWnENHKloreP1EPq++Dul
	 lbnWAdM5sEjsqIJsaWj8sFUdYmMClxImwTrKj4k5/0oL/LBbRK7Wu0X0HeiduPtBq2sVo
	 FQHPvcBqyC35Q41AeZC2p6w6uU7y2VCowUE+GLAztoqjmsVvAT+G0IwI7s99vaIs9IvnA
	 mmzt6Z6Kcq/TQPgGHRWOZ60kONgjcyEEspD5g/v+3Yo2JVMKr6cVax2XJesZMJb0kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X314+Al4NdbioC/c7dM3AHH2FbYwoxNzMxCg5Bt2X/I=;
	b=yyLAV0sPZX/CjKTv77Or9K9aVQ28Ks3WZ2RRdSWEyXtCExNGZAkkNgjNq2DnAbvGpPGc
	 tKQK6CE5Jfmn5UtQ+XLhzqIn1DAbo/O0rXXlZeW6eOLnem2D94WFLlOC2PdZ7BTdHMAAz
	 HX1BYuJTycOHsa5GZ/ve2WF6F+GRb36Hnu2HjwZB+XWCca+R3LewuZEMhV/UleuEfh2rF
	 iGpaColkG9baNzs8fAvmM/BkdjOUNZe0lhiBxPRZjY4geCQmA7VlKd/+NvqCU0AVRVpOX
	 relhD8TMeLLcOvi5JpneNPEAHSVmZ5ugslVLkVIhWJ8kkNGg1J6/K6ScwjTs71AApoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OAKD3JSC;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30FC606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OAKD3JSC
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d1859e1cso926099eec.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797364397; x=1797969197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X314+Al4NdbioC/c7dM3AHH2FbYwoxNzMxCg5Bt2X/I=;
        b=OAKD3JSCOo9D9vi4vx31aUKSZ11OlRJJFf5g4ciAGtYZe3RXSD7z5Fp9cTRTvYG+qm
         cSIdGqNFa7FOtGu9AMmre77+TacQf5KzlA3wQgWtnHuCOOsSwWnYxc+DCvPt3+OuCDcg
         w02Q6in4Y8vJ/UOTfCgG6tGpMHbHDttwYEufj/DUVDbjYf8nfmn9pCki9+9Hm1s5sWFD
         JDnP++jTUjJt0rebkSurhTSoemEvSwzMZ10ZjG7G9BPb40cMv2DdRlkOCashorLtBdJd
         WXcEMLQk6rjJdIw7tZpnTvyOxumBNlIv21sSkDjX3UnyIOTQv5sP0LyMt5bVi3pKGyNL
         D4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364397; x=1797969197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X314+Al4NdbioC/c7dM3AHH2FbYwoxNzMxCg5Bt2X/I=;
        b=1jwHR4VMfQQcQDTkbfBQJy/tKZJyt35bfiBbmJNMOU0K5ipGM/a0nrMe7qFmWLawwZ
         rFxcmTNX49jb+Y0ojPkqXQMS7LSVVM4DBD6N1elST4l62GwoWkHdfMO8NwjLmZqYlpay
         Or9F3ZO3EuvrUi+FtCT0eXzomaqI5tjAvCdRToX176YIXuBLyfXMO4zNRhBcFJyveq26
         saLggCnmuZHKSVFyKgqXs+gZJslz+XK9DnR/9qTNHIx7/4cfe0bznbZpTwUgasxfNLzr
         mK2jf7Ttt0yMy9+8qplwmR9+7FSPQgZqNmb9ryrfjCZGkcGdYPutsbAcht3lBo9vndpB
         Ef+A==
X-Forwarded-Encrypted: i=1; AL+hErHHBGudcBzYsCDe3/AYUYKWIvVBHDPEMQyvP0EBfEPV9dIV1O4KUb73tiDY9iVX5ZmXpD+aczUdt4kM@vger.kernel.org
X-Gm-Message-State: AB4q+uGMeW4IeiAp6LmQivdLjp/+A+cpapplXO7daNnQBpzv4Y9L9GRL
	KcMR9anqAw3YSHwsDf4+YzdnOo7vS+x86I++XTAUU7tdc53WXAtKdQ8O6QP8N/Va0lY=
X-Gm-Gg: AZFdTZd4xuEzbfNeNKD/WTC18CGmsJy9hmYNxPAKS3iT4gM85OfT6/ZlclSeCee8Tto
	mMUWsC8gnTCSLjZ0M32mFYdH0Mb4P0T9glIhUFWpM2LoMeXj0pk1ZQMEnHYPIdg9XG5R2a24sqR
	iQkeuYonf3FZoJXz+kNl5wnpYtBrSaJjWlClw/vBPA6eRLM+p8s6zfKdDuWv0aPp/KS2bI0tfYr
	ZDWk4/FbMIoT7Q7P+9u4T2RPgTcmtJZ3VeHDXJDHxB7eABaLh3r827Wxvwe1ha0UBz+RiVwyx+p
	Gb7+PW1o54bXUS/YBAKM1hO81fY8h3iwZju8J2qyE207tjnncPAfZ4VNLM486DhOZTRoTNMpoco
	QLWbLc0x3tBQSJ7rinu3XHNqtb+QaDel7hLLsewGM/L2Tra1hOePNyZLk6ENNemlKm83KOL4fR1
	2CYgOVwXUv20bxn5quI5rjekW67hajsZEpJY/nDrTGcWTiKzfCPaQTkpZnkVGyknsfkoVwSaq6z
	rq+VAmqMr3HIn0TOITn4aDDSvnjwCppuT1wri6wkbvcwTfTeEDm4DVaZxmtUTg6+Tb4phz/tTQN
	akZyHJTpw7GZ5j6chEQkOivhFt+qnD6JlI5j42vD/wqSARB01L5XCDi7Qj57snstdWe1zd5oAs2
	xLc8=
X-Received: by 2002:a05:7300:7a1a:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a3e88168fmr3747117eec.0.1797364396143;
        Tue, 15 Dec 2026 11:53:16 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm7280002eec.9.2026.12.15.11.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:53:15 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Mark Bloch <mbloch@nvidia.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Date: Tue, 15 Dec 2026 12:52:56 -0700
Message-ID: <20261215195256.4123856-1-mkhalfella@purestorage.com>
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
merge and self loopback settings. They are kept in sync with the
default RSS context when its key, function, symmetric setting or hash
fields change, and with LRO changes. They are only created for the NIC
profile with CONFIG_MLX5_EN_ARFS, at a cost of four TIRs per possible
channel, which are accounted for in mlx5e_get_pf_num_tirs(). Direct
TIRs are unchanged for their other users.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---
 .../ethernet/mellanox/mlx5/core/en/rx_res.c   | 193 +++++++++++++++++-
 .../ethernet/mellanox/mlx5/core/en/rx_res.h   |   7 +
 .../net/ethernet/mellanox/mlx5/core/en_arfs.c |  28 ++-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  16 +-
 4 files changed, 230 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
index 852039470544..efba2d1bf53e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
@@ -23,6 +23,7 @@ struct mlx5e_rx_res {
 	struct {
 		struct mlx5e_rqt direct_rqt;
 		struct mlx5e_tir direct_tir;
+		struct mlx5e_tir arfs_tir[MLX5E_RX_RES_NUM_ARFS_TT];
 	} *channels;
 
 	struct {
@@ -31,6 +32,70 @@ struct mlx5e_rx_res {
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
+	if (!builder)
+		return -ENOMEM;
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
@@ -252,7 +317,9 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
 			      const bool *symmetric)
 {
 	u32 *vhca_ids = get_vhca_ids(res, 0);
+	enum mlx5_traffic_types tt;
 	struct mlx5e_rss *rss;
+	int err;
 
 	if (rss_idx >= MLX5E_MAX_NUM_RSS)
 		return -EINVAL;
@@ -261,8 +328,15 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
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
+	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
+		mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
+	return 0;
 }
 
 int mlx5e_rx_res_rss_get_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
@@ -284,6 +358,7 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
 				     enum mlx5_traffic_types tt, u8 rx_hash_fields)
 {
 	struct mlx5e_rss *rss;
+	int err;
 
 	if (rss_idx >= MLX5E_MAX_NUM_RSS)
 		return -EINVAL;
@@ -292,7 +367,13 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
 	if (!rss)
 		return -ENOENT;
 
-	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
+	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
+	if (err || rss_idx != 0)
+		return err;
+
+	/* aRFS TIRs hash like rss[0]; keep them in sync. */
+	mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
+	return 0;
 }
 
 int mlx5e_rx_res_rss_cnt(struct mlx5e_rx_res *res)
@@ -480,6 +561,75 @@ static void mlx5e_rx_res_channels_destroy(struct mlx5e_rx_res *res)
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
@@ -516,12 +666,18 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
 	if (err)
 		goto err_rss_destroy;
 
-	err = mlx5e_rx_res_ptp_init(res);
+	err = mlx5e_rx_res_arfs_tirs_init(res);
 	if (err)
 		goto err_channels_destroy;
 
+	err = mlx5e_rx_res_ptp_init(res);
+	if (err)
+		goto err_arfs_tirs_destroy;
+
 	return res;
 
+err_arfs_tirs_destroy:
+	mlx5e_rx_res_arfs_tirs_destroy(res, res->max_nch);
 err_channels_destroy:
 	mlx5e_rx_res_channels_destroy(res);
 err_rss_destroy:
@@ -534,6 +690,7 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
 void mlx5e_rx_res_destroy(struct mlx5e_rx_res *res)
 {
 	mlx5e_rx_res_ptp_destroy(res);
+	mlx5e_rx_res_arfs_tirs_destroy(res, res->max_nch);
 	mlx5e_rx_res_channels_destroy(res);
 	mlx5e_rx_res_rss_destroy_all(res);
 	mlx5e_rx_res_free(res);
@@ -549,6 +706,15 @@ u32 mlx5e_rx_res_get_tirn_direct(struct mlx5e_rx_res *res, unsigned int ix)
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
@@ -675,7 +841,7 @@ int mlx5e_rx_res_packet_merge_set_param(struct mlx5e_rx_res *res,
 					struct mlx5e_packet_merge_param *pkt_merge_param)
 {
 	struct mlx5e_tir_builder *builder;
-	int err, final_err;
+	int tt, err, final_err;
 	unsigned int ix;
 
 	builder = mlx5e_tir_builder_alloc(true);
@@ -708,6 +874,23 @@ int mlx5e_rx_res_packet_merge_set_param(struct mlx5e_rx_res *res,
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
index 30f1eaba06a1..0d06c2ab9fd7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6128,6 +6128,8 @@ static int mlx5e_init_nic_rx(struct mlx5e_priv *priv)
 		features |= MLX5E_RX_RES_FEATURE_INNER_FT;
 	if (mlx5_get_sd(priv->mdev))
 		features |= MLX5E_RX_RES_FEATURE_MULTI_VHCA;
+	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
+		features |= MLX5E_RX_RES_FEATURE_ARFS;
 
 	priv->rx_res = mlx5e_rx_res_create(priv->mdev, features, priv->max_nch, priv->drop_rq.rqn,
 					   &priv->channels.params.packet_merge,
@@ -6375,11 +6377,17 @@ mlx5e_calc_max_nch(struct mlx5_core_dev *mdev, struct net_device *netdev,
 
 int mlx5e_get_pf_num_tirs(struct mlx5_core_dev *mdev)
 {
-	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering)
-	 * and 1 set of direct TIRS
+	int nch = mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
+	int tirs_per_ch = 1;
+
+	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering).
+	 * Per channel: 1 direct TIR and, with aRFS, 1 aRFS TIR per aRFS
+	 * traffic type.
 	 */
-	return 2 * MLX5E_NUM_INDIR_TIRS
-		+ mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
+	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
+		tirs_per_ch += MLX5E_RX_RES_NUM_ARFS_TT;
+
+	return 2 * MLX5E_NUM_INDIR_TIRS + tirs_per_ch * nch;
 }
 
 void mlx5e_set_rx_mode_work(struct work_struct *work)
-- 
2.56.1

