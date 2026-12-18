Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601301;
	b=gIqIv/LgbiQ4F2HC1yjVKr7xKoi3bfuIuWkY+hosD7yW8agLAvBhPV7pI+PCXj44rbdN
	 hm4LoESajZaceF4TvUb2lcpisE7DLYmRTQfLkkG8jczhOSCU/BAgNGbSwJ7i7IlRCn4tw
	 JHmZo86qaB/sk/lorZ/QwpxlvFX9W/+BVNHOLdYjRSd/ziKuMBECG2Lv2YqBfD1PTXd1X
	 W2nPKFmhqQK+HArjCBE1itIVXqK8F8GR2cTCXyobKqCrYwVvKwrmDdQ7wzgqkl6K7EZiQ
	 GuDuLFWbkDKALDC3gtHqQBJihv/b5sfF3Htu1YBnW6onFMcReV6dcKnBklwGQgRvOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1YlnhRXMhzBANoQatL2MU9pjKFQ5Orpq35Trm+eimok=;
	b=HTbAqaORPDGaTkeglDFX1Bc2RGaw7z/vqmkCYDnM4qQnV4UinfKn5rDGB9uatr/EiAUm
	 jeVGaMBgz+dtaZgvzS5LMfhi10/jJN1OUqbIe1LxdFDGYXhGk28Nn9TobO18zpCd431Rt
	 hEDvR7Z06lG4BSRZPFA+bA7WBoNRzdBQ71tfVNlb4Ha65UUhqGce7ysKwnjPSpaXmwgQx
	 hEtdR22RoHj+xcDQDwgitTSBTh0CxWEvglTfL3s24nsMhbFVyIPupyqnoDK1KLe/NCoGU
	 tiVa6Gr9mN5eN0p7PNhSI6O8YQ8oHC/n/fpU7UGhyd8H6azC/fHku9XfSlWzcxuRSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkGBtPXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C50606A32D;
	Fri, 18 Dec 2026 13:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkGBtPXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633ED1F000E8;
	Fri, 18 Dec 2026 13:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601301;
	bh=1YlnhRXMhzBANoQatL2MU9pjKFQ5Orpq35Trm+eimok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkGBtPXi/OAgKMg4gKJFGnT01YPwiI3w0vdvy0SPAmztLtKT81ITUcKPnNfwhWe6D
	 Vorpnn9Zk4qBQNMStDbo1Jdr9jEwO5xwut2y/46xaq0qAGZLt/i+sTpiyfOzjpEXi3
	 iRhyvOVu8fLDqH5CgWTBUSt2R1Z+7R5YYbhaVGOtWfypiCThmnIVucM7o0sm48mXIP
	 NcN2QAQk8xt5L7XVhH9vT86wlrmMdcDhfQw8/wxTsEv7LVTz+/OLKwIimBwWOHywbR
	 vRK1RXP6WEyPC+Hkq8uQVvWOHbWdkAv84v5hBKxHK2YIjkRK6wSZ+XyC0nPtnu8TH1
	 6Rj7esC7Qt37w==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Stuart Clark <stuclar@meta.com>,
	Richard Patel <ripatel@wii.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Mina Almasry <almasrymina@google.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	kernel-team@meta.com,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 12/15] net/mlx5e: Receive into AF_XDP memory providers
Date: Fri, 18 Dec 2026 14:38:37 +0100
Message-ID: <20261218133846.1145413-13-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mlx5 still refuses queue restarts with an XDP program, and its page
pools take no provider next to XDP.

Let striding RQs with a program take AF_XDP memory providers, and
accept queue restarts with one, as other providers refuse XDP. The
cyclic RQ would spin on a short FILL ring, so its page pools refuse
the provider, and the core frees the new channel through
ndo_queue_mem_free(). Close it there under state_lock, as other
channel closes do. Other providers never get there, as they need
header split.

While a queue has such a provider, refuse with -EBUSY:
- a switch to the cyclic RQ;
- growing the RQs of a down device by ring size or MTU, which would
  fail the next open.

Binds fail with -EOPNOTSUPP while PTP RX, TX port timestamps or HTB
offload is on.

A devlink eswitch mode change bypasses these checks, leaving the queue
on system pages that the socket drops.

On such a queue the linear RQ skips the prefetch ahead, which needs a
struct page. The nonlinear RQ puts every byte in fragments, so its
head reaches the socket only with metadata. Binds and unbinds pause
all channels briefly.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Use dev_has_xsk_mp() instead of a copy of its loop.
- Leave the cyclic RQ builders as they were (Sashiko).
- Refuse leaving the striding RQ in its private flag, and growing the
  RQs of a device that is down by ring size or MTU, each through one
  helper that reports the reason over extack (Dragos).
- Skip the prefetch of the packet a few strides ahead, new in
  net-next, on a queue with an AF_XDP provider: it takes a struct
  page, which provider buffers do not have.
- Dropped the AF_XDP-only PTP, TX port timestamp and HTB checks.
- Close the new channel under state_lock when the core frees it
  through ndo_queue_mem_free(), as after a bind on the cyclic RQ,
  whose page pools refuse the provider (Sashiko).
- Hand the headroom to the prefetch ahead, so that the linear handler
  takes no more instructions for native XDP_DROP on system pages than
  without the series.
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15. Rename from "net/mlx5e: Receive into XDP-only memory
  providers".

 drivers/net/ethernet/mellanox/mlx5/core/en.h  |  5 ++
 .../ethernet/mellanox/mlx5/core/en_ethtool.c  |  8 +++
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 68 +++++++++++++++++--
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 20 ++++--
 4 files changed, 89 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
index e23e3e174dc6..9be462a5b13a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -1155,6 +1155,11 @@ int mlx5e_update_tc_and_tx_queues_ctx(struct mlx5e_priv *priv, void *context);
 void mlx5e_activate_priv_channels(struct mlx5e_priv *priv);
 void mlx5e_deactivate_priv_channels(struct mlx5e_priv *priv);
 int mlx5e_ptp_rx_manage_fs_ctx(struct mlx5e_priv *priv, void *ctx);
+bool mlx5e_xsk_mp_busy(struct mlx5e_priv *priv,
+		       struct netlink_ext_ack *extack, const char *what);
+bool mlx5e_xsk_mp_rq_grows(struct mlx5e_priv *priv,
+			   struct mlx5e_params *params,
+			   struct netlink_ext_ack *extack);
 
 int mlx5e_flush_rq(struct mlx5e_rq *rq, int curr_state);
 void mlx5e_activate_rq(struct mlx5e_rq *rq);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
index 8e7c748caf2d..9577998c2b11 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
@@ -460,6 +460,11 @@ int mlx5e_ethtool_set_ringparam(struct mlx5e_priv *priv,
 	if (err)
 		goto unlock;
 
+	if (mlx5e_xsk_mp_rq_grows(priv, &new_params, extack)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	err = mlx5e_safe_switch_params(priv, &new_params, NULL, NULL, true);
 
 unlock:
@@ -2315,6 +2320,9 @@ static int set_pflag_rx_striding_rq(struct net_device *netdev, bool enable)
 	} else if (priv->channels.params.packet_merge.type != MLX5E_PACKET_MERGE_NONE) {
 		netdev_warn(netdev, "Can't set legacy RQ with HW-GRO/LRO, disable them first\n");
 		return -EINVAL;
+	} else if (mlx5e_xsk_mp_busy(priv, NULL, "leave the striding RQ")) {
+		/* The provider takes a striding RQ only */
+		return -EBUSY;
 	}
 
 	new_params = priv->channels.params;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 23e4f440e965..e3d751c19d4d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -1012,6 +1012,13 @@ static int mlx5e_alloc_rq(struct mlx5e_params *params,
 
 		pp_params.order     = pool_order;
 		pp_params.flags     = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
+		/* Trap and PTP RQs use queue 0 too, without a program. A
+		 * cyclic RQ posts whole bulks only, and would spin in NAPI
+		 * on a short FILL ring.
+		 */
+		if (params->xdp_prog &&
+		    rq->wq_type == MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ)
+			pp_params.flags |= PP_FLAG_ALLOW_XSK_NETMEM;
 		pp_params.pool_size = pool_size;
 		pp_params.nid       = node;
 		pp_params.dev       = rq->pdev;
@@ -4968,6 +4975,11 @@ int mlx5e_change_mtu(struct net_device *netdev, int new_mtu,
 		goto out;
 	}
 
+	if (mlx5e_xsk_mp_rq_grows(priv, &new_params, NULL)) {
+		err = -EBUSY;
+		goto out;
+	}
+
 	err = mlx5e_safe_switch_params(priv, &new_params, preactivate, NULL,
 				       true);
 
@@ -4986,6 +4998,46 @@ static int mlx5e_change_nic_mtu(struct net_device *netdev, int new_mtu)
 	return mlx5e_change_mtu(netdev, new_mtu, mlx5e_set_dev_port_mtu_ctx);
 }
 
+/* Whether a queue has an AF_XDP memory provider, which @what would
+ * break. Says so through @extack if given.
+ */
+bool mlx5e_xsk_mp_busy(struct mlx5e_priv *priv,
+		       struct netlink_ext_ack *extack, const char *what)
+{
+	if (!dev_has_xsk_mp(priv->netdev))
+		return false;
+
+	if (extack)
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "Cannot %s with an AF_XDP memory provider",
+				       what);
+	else
+		netdev_warn(priv->netdev,
+			    "Cannot %s with an AF_XDP memory provider\n",
+			    what);
+	return true;
+}
+
+/* Closed channels open no RQ that would let the provider check a larger
+ * page pool, so the device would fail to open later. The RQ grows with
+ * the ring and, through the stride, with the MTU.
+ */
+bool mlx5e_xsk_mp_rq_grows(struct mlx5e_priv *priv,
+			   struct mlx5e_params *params,
+			   struct netlink_ext_ack *extack)
+{
+	struct mlx5e_params *cur = &priv->channels.params;
+
+	if (test_bit(MLX5E_STATE_OPENED, &priv->state) ||
+	    params->rq_wq_type != MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ ||
+	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, params, NULL) <=
+	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, cur, NULL))
+		return false;
+
+	return mlx5e_xsk_mp_busy(priv, extack,
+				 "grow RQs of a down device");
+}
+
 int mlx5e_ptp_rx_manage_fs_ctx(struct mlx5e_priv *priv, void *ctx)
 {
 	bool set  = *(bool *)ctx;
@@ -5950,10 +6002,9 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
 
 	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
 	    chs->params.ptp_rx   ||
-	    chs->params.xdp_prog ||
 	    priv->htb) {
 		netdev_err(priv->netdev,
-			   "Cloning channels with Port/rx PTP, XDP or HTB is not supported\n");
+			   "Cloning channels with Port/rx PTP or HTB is not supported\n");
 		err = -EOPNOTSUPP;
 		goto unlock;
 	}
@@ -5974,12 +6025,19 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
 static void mlx5e_queue_mem_free(struct net_device *dev, void *mem)
 {
 	struct mlx5_qmgmt_data *data = (struct mlx5_qmgmt_data *)mem;
+	struct mlx5e_priv *priv = netdev_priv(dev);
 
-	/* not supposed to happen since mlx5e_queue_start never fails
-	 * but this is how this should be implemented just in case
+	/* The page pools of a cyclic RQ refuse an AF_XDP memory provider,
+	 * and the core then frees the new channel here. Other providers
+	 * never get here, as they need header split, which mlx5 has only on
+	 * the striding RQ. Close the channel under state_lock, as other
+	 * channel closes do.
 	 */
-	if (data->c)
+	if (data->c) {
+		mutex_lock(&priv->state_lock);
 		mlx5e_close_channel(data->c);
+		mutex_unlock(&priv->state_lock);
+	}
 }
 
 static int mlx5e_queue_stop(struct net_device *dev, void *oldq, int queue_index)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index d056dca605ce..b56137546813 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -329,7 +329,7 @@ static void *mlx5e_mpwqe_get_linear_page_frag(struct mlx5e_rq *rq)
 	frag_offset = li->frag_page.frags << MLX5E_XDP_LOG_MAX_LINEAR_SZ;
 	WARN_ON(frag_offset >= BIT(rq->mpwqe.page_shift));
 
-	return netmem_address(li->frag_page.netmem) + frag_offset;
+	return xdp_netmem_address(li->frag_page.netmem) + frag_offset;
 }
 
 static inline int mlx5e_get_rx_frag(struct mlx5e_rq *rq,
@@ -1978,7 +1978,7 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 
 	prog = rcu_dereference(rq->xdp_prog);
 
-	head_addr = netmem_address(head_page->netmem) + head_offset;
+	head_addr = xdp_netmem_address(head_page->netmem) + head_offset;
 
 	if (prog) {
 		/* area for bpf_xdp_[store|load]_bytes */
@@ -2146,7 +2146,7 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
 					struct mlx5e_mpw_info *wi,
 					u32 head_offset, u32 page_idx,
-					u16 cqe_bcnt)
+					u16 headroom, u16 cqe_bcnt)
 {
 	struct mlx5e_frag_page *frag_page;
 	void *va;
@@ -2160,10 +2160,10 @@ static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
 	frag_page = &wi->alloc_units.frag_pages[page_idx];
 	va = netmem_address(frag_page->netmem) + head_offset;
 	prefetch(netmem_to_page(frag_page->netmem));
-	net_prefetch(va + rq->buff.headroom);
+	net_prefetch(va + headroom);
 	/* with XDP the packet may not become an skb */
 	if (!rcu_access_pointer(rq->xdp_prog))
-		prefetchw(va + SKB_DATA_ALIGN(rq->buff.headroom + cqe_bcnt));
+		prefetchw(va + SKB_DATA_ALIGN(headroom + cqe_bcnt));
 }
 
 static struct sk_buff *
@@ -2186,9 +2186,15 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 		return NULL;
 	}
 
-	mlx5e_mpwrq_linear_prefetch(rq, wi, head_offset, page_idx, cqe_bcnt);
+	/* Buffers of an AF_XDP memory provider have no struct page, which the
+	 * prefetch ahead takes
+	 */
+	if (!static_branch_unlikely(&xsk_mp_key) ||
+	    !rq->xdp_rxq.xsk_area)
+		mlx5e_mpwrq_linear_prefetch(rq, wi, head_offset, page_idx,
+					    rx_headroom, cqe_bcnt);
 
-	va             = netmem_address(frag_page->netmem) + head_offset;
+	va             = xdp_netmem_address(frag_page->netmem) + head_offset;
 	data           = va + rx_headroom;
 	frag_size      = MLX5_SKB_FRAG_SZ(rx_headroom + cqe_bcnt);
 
-- 
2.53.1

