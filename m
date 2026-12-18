Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601208;
	b=UYaeK/gFhcd6wiE5P2qe2XN/ZqPylx5BL+dpiMNc3pUnQtncvhXoGiItlSOKn86d/R5d
	 JNA3rto5Ktn7JDfPnab4hKJYC3eTa9dJXCYy+cvkg2J/dlO75QgZq+5l8i+X8wNZmrvIj
	 cf++MPX2u2ybIhaBZLnf26uDmy46e0SUUfQgMKD0h8L8YJQY/7HwOPAGYgFfI3eZoD5Qs
	 n+KG3xG2d1gDukrq0FR6h8nKtq1Wj/HyZnOHARrmSXzA44yowJ6e8QMiureS7fzSCADXL
	 /lB0eDx+q5RpFseAnSkeFAGrzzdVNWu4qCvQMkQjRtEcXY8bQ5rQuNRk517V1TG3XVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wT8bc7AlRCFJo+sIr7ctIqT+FX9M5y3eoAe+jwQPAj8=;
	b=v4Tfhg/aNsZWcM/5lJgUFpbXNjGwguK/Co0m7hu0YbTDTAq/9v1/G1r6Ok3IosH/hk0s
	 +OOYlIBSN+nQ4se6gObOWq+EHHBYrGzjDcLYmhTdPRogbLMDG5Ad2T65HaFMHiU9F6AJ3
	 coWddfP8zyOvnIePzEZqxnubBLXzWnDYmmwqDc8FgUFFTds9YtqDHgl/kL+HH6VoKpex0
	 QRDHtjVconMjeHqS9QOWSgsa16rrfqmNzWTSFu0SqpsZs7AQDQ/h0kVLHt58wBpxDV9uF
	 rqRc+QAhgGVBklnIvWM0cD50xrbZimpeTqz72FWaOO6xwKrdsfgkYIm+8tLsb+3ks4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=havWXiew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6448B606A32D;
	Fri, 18 Dec 2026 13:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=havWXiew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290D91F000DB;
	Fri, 18 Dec 2026 13:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601208;
	bh=wT8bc7AlRCFJo+sIr7ctIqT+FX9M5y3eoAe+jwQPAj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=havWXiewri3V8fMZQmFNknz0mqStWYeOvQUt/G1UnV7EZNhGnCdr7rp+Uk38niyim
	 ucNwxhI7bKeE7i3UBBN7AAvHR9t3fYSukKekE/Pu+IFjOQoZB+mJ2RBJTINk3S0XO/
	 yq06kBRXLStEXSlj9AR+fXkcphQco4WkMKcc8UlVEonMrdEN/wr6f+b7IFItzZzbkV
	 olBOfdQnsNOHQFsq0Bk9YvjLoUU8smexoYWauQqeatTtw4LOMoVEvcIJ4Q3qBvuDPG
	 MtcjzkFoVdBxJ9XiSO7J/iIkMJoCvWzU2ezFictOQsrLzuJXRw+OiDNIsDlweg79so
	 Zv3XTXuPKw6gw==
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
Subject: [PATCH net-next v3 02/15] net: Let AF_XDP memory providers back queues
Date: Fri, 18 Dec 2026 14:38:27 +0100
Message-ID: <20261218133846.1145413-3-bjorn@kernel.org>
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

So far, the core requires header split for memory providers and
refuses native XDP next to them, as they serve payload to the stack.
The AF_XDP provider later in this series backs whole packets, and only
the queue's XDP program consumes them.

Let the AF_XDP socket that binds a queue mark it in the provider
params, which lifts both rules. The provider itself has no say in
where its memory goes. Its buffers are unreadable as those of other
providers are, so netif_rxq_has_unreadable_mp() counts it. Drivers opt
in with PP_FLAG_ALLOW_XSK_NETMEM, and the install fails on others.

The AF_XDP provider takes no lock. With the flag, the driver lets one
context at a time use the queue's buffers, its NAPI or an operation
that runs only while that NAPI cannot use the rings. It runs that NAPI
once after the queue starts, so that a queue that starts with FILL
empty asks for a wakeup, and passes the buffers only to the queue's
AF_XDP socket.

Add netif_rxq_has_xsk_mp() and dev_has_xsk_mp() for drivers that size
queues before their page pools exist.

Until now, classic zero copy could not bind next to any provider of
the device. Refuse it only next to providers that block native XDP.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Add dev_has_xsk_mp() here, exported, so that drivers need no
  copy of its loop (Alexander).
- Say in the flag comment that an operation outside the NAPI holds the
  instance lock of the device, which the provider asserts (Sashiko).
- The flag comment asks for one context at a time, and for the
  instance lock only to fill the rings outside the NAPI, as the RX
  recoveries of mlx5 hold none (Sashiko).
- Put the rule that only XDP sees the buffers on the binding, in the
  provider params that AF_XDP sets when it binds, rather than in the provider ops as
  MP_XDP_ONLY (Mina). Rename from "net: Add memory providers that only
  feed XDP".
- netif_rxq_has_unreadable_mp() keeps its meaning, any provider, as the
  buffers of the AF_XDP provider are unreadable too. fbnic tests for an
  AF_XDP provider before it gives the payload ring a pool of its own
  (patch 9).
- The open skips the header split and XDP checks for an AF_XDP provider
  in one helper, rather than test the provider in each check.
- Say in a comment why the pool that an AF_XDP provider finds at its
  queue is that of its own socket.
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.
- netmem.rst names the PP_FLAG_ALLOW_XSK_NETMEM contract under Driver
  RX Requirements (Sashiko).

 Documentation/networking/netmem.rst |  7 +++
 drivers/net/netkit.c                |  2 +-
 include/linux/netdevice.h           |  1 +
 include/net/netdev_queues.h         |  2 +
 include/net/page_pool/types.h       | 32 +++++++++-
 net/core/dev.c                      | 23 +++++++-
 net/core/netdev_rx_queue.c          | 91 +++++++++++++++++++++++++----
 net/core/page_pool.c                | 14 ++++-
 net/ethtool/rings.c                 |  5 +-
 net/xdp/xsk_buff_pool.c             |  2 +-
 10 files changed, 157 insertions(+), 22 deletions(-)

diff --git a/Documentation/networking/netmem.rst b/Documentation/networking/netmem.rst
index 6871dcdd700c..737618c9290f 100644
--- a/Documentation/networking/netmem.rst
+++ b/Documentation/networking/netmem.rst
@@ -131,6 +131,13 @@ Driver RX Requirements
    circulation times, such as when userspace holds a reference in zerocopy
    scenarios.
 
+8. A driver that lets the AF_XDP memory provider back its queues sets
+   PP_FLAG_ALLOW_XSK_NETMEM. Such a queue needs no tcp-data-split. Its buffers
+   are unreadable to the driver as in item 5, and reach only the XDP program
+   of the queue, which reads them through the UMEM, and its AF_XDP socket. The
+   driver lets one context at a time use them, as the comment of the flag in
+   include/net/page_pool/types.h describes.
+
 Driver TX Requirements
 ======================
 
diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index f076ab63c82c..20c5407709fa 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -290,7 +290,7 @@ static int netkit_xsk(struct net_device *dev, struct netdev_bpf *xdp)
 		ret = -EOPNOTSUPP;
 		goto out;
 	}
-	if (!create || !dev_get_min_mp_channel_count(phys))
+	if (!create || !dev_mp_blocks_xdp(phys))
 		ret = phys->netdev_ops->ndo_bpf(phys, &xdp_lower);
 out:
 	netdev_unlock(phys);
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa82033..ae207ab467ef 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4483,6 +4483,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev);
 u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
 
 u32 dev_get_min_mp_channel_count(const struct net_device *dev);
+bool dev_mp_blocks_xdp(const struct net_device *dev);
 
 int __dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
 int dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
diff --git a/include/net/netdev_queues.h b/include/net/netdev_queues.h
index c5335e935b7d..2cfa1ff171a9 100644
--- a/include/net/netdev_queues.h
+++ b/include/net/netdev_queues.h
@@ -235,6 +235,8 @@ void netdev_queue_config(struct net_device *dev, int rxq,
 			 struct netdev_queue_config *qcfg);
 
 bool netif_rxq_has_unreadable_mp(struct net_device *dev, unsigned int rxq_idx);
+bool netif_rxq_has_xsk_mp(struct net_device *dev, unsigned int rxq_idx);
+bool dev_has_xsk_mp(const struct net_device *dev);
 
 /**
  * DOC: Lockless queue stopping / waking helpers.
diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index 8c300844cc54..f684164a4829 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -31,8 +31,30 @@
  */
 #define PP_FLAG_ALLOW_UNREADABLE_NETMEM BIT(3)
 
+/*
+ * Allow the AF_XDP memory provider of a queue to back the pool, see
+ * &pp_memory_provider_params.xsk. The driver registers the pool as the
+ * memory model of the RX queue, sets up XDP buffers with xdp_prepare_buff()
+ * at xdp_netmem_address() of their head, and puts heads back by netmem, not
+ * by address.
+ *
+ * Such a provider takes no lock, so the driver also lets one context at a
+ * time use the buffers of the queue: its NAPI, or an operation that runs
+ * only while that NAPI cannot use the rings of the queue, as a queue
+ * restart under the instance lock of the device, or an error recovery
+ * that the driver keeps apart from queue restarts. It fills and drains the
+ * rings only then, and fills them outside the NAPI only under the instance
+ * lock. It runs the NAPI once after the queue starts, so that its refill
+ * can ask for a wakeup, and lets the buffers leave the driver only to the
+ * AF_XDP socket of the queue, as the core turns XDP_PASS and XDP_TX of
+ * them into drops.
+ */
+#define PP_FLAG_ALLOW_XSK_NETMEM BIT(4)
+
 #define PP_FLAG_ALL		(PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV | \
-				 PP_FLAG_SYSTEM_POOL | PP_FLAG_ALLOW_UNREADABLE_NETMEM)
+				 PP_FLAG_SYSTEM_POOL | \
+				 PP_FLAG_ALLOW_UNREADABLE_NETMEM | \
+				 PP_FLAG_ALLOW_XSK_NETMEM)
 
 /* Index limit to stay within PP_DMA_INDEX_BITS for DMA indices */
 #define PP_DMA_INDEX_LIMIT XA_LIMIT(1, BIT(PP_DMA_INDEX_BITS) - 1)
@@ -82,7 +104,7 @@ struct pp_alloc_cache {
  * @netdev:	netdev this pool will serve (leave as NULL if none or multiple)
  * @queue_idx:	queue idx this page_pool is being created for.
  * @flags:	PP_FLAG_DMA_MAP, PP_FLAG_DMA_SYNC_DEV, PP_FLAG_SYSTEM_POOL,
- *		PP_FLAG_ALLOW_UNREADABLE_NETMEM.
+ *		PP_FLAG_ALLOW_UNREADABLE_NETMEM, PP_FLAG_ALLOW_XSK_NETMEM.
  */
 struct page_pool_params {
 	struct_group_tagged(page_pool_params_fast, fast,
@@ -171,6 +193,12 @@ struct pp_memory_provider_params {
 	void *mp_priv;
 	const struct memory_provider_ops *mp_ops;
 	u32 rx_page_size;
+	/* Set when an AF_XDP socket binds the provider to the queue. The
+	 * provider then backs whole packets, and only the XDP program of the
+	 * queue consumes them, so the queue needs no header split and runs
+	 * native XDP.
+	 */
+	u8 xsk;
 };
 
 struct page_pool {
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..73284b15bd47 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10669,7 +10669,7 @@ int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf)
 			return -EBUSY;
 		}
 
-		if (dev_get_min_mp_channel_count(dev)) {
+		if (dev_mp_blocks_xdp(dev)) {
 			NL_SET_ERR_MSG(bpf->extack,
 				       "unable to propagate XDP to device using memory provider");
 			return -EBUSY;
@@ -10750,7 +10750,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 				       "unable to install XDP to device using tcp-data-split");
 			return -EBUSY;
 		}
-		if (dev_get_min_mp_channel_count(dev)) {
+		if (dev_mp_blocks_xdp(dev)) {
 			NL_SET_ERR_MSG(extack,
 				       "unable to install XDP to device using memory provider");
 			return -EBUSY;
@@ -11176,6 +11176,25 @@ int dev_change_xdp_fd(struct net_device *dev, struct netlink_ext_ack *extack,
 	return err;
 }
 
+/* Native XDP runs next to AF_XDP memory providers only, see
+ * &pp_memory_provider_params.xsk
+ */
+bool dev_mp_blocks_xdp(const struct net_device *dev)
+{
+	const struct pp_memory_provider_params *p;
+	unsigned int i;
+
+	netdev_assert_locked_ops_compat(dev);
+
+	for (i = 0; i < dev->real_num_rx_queues; i++) {
+		p = &dev->_rx[i].mp_params;
+		if (p->mp_ops && !p->xsk)
+			return true;
+	}
+
+	return false;
+}
+
 u32 dev_get_min_mp_channel_count(const struct net_device *dev)
 {
 	int i;
diff --git a/net/core/netdev_rx_queue.c b/net/core/netdev_rx_queue.c
index a7261fedd5e7..f6060ef335de 100644
--- a/net/core/netdev_rx_queue.c
+++ b/net/core/netdev_rx_queue.c
@@ -88,6 +88,51 @@ bool netif_rxq_has_unreadable_mp(struct net_device *dev, unsigned int rxq_idx)
 }
 EXPORT_SYMBOL(netif_rxq_has_unreadable_mp);
 
+/**
+ * netif_rxq_has_xsk_mp() - whether an AF_XDP memory provider backs an RX queue
+ * @dev: device of the queue
+ * @rxq_idx: RX queue of @dev itself, not of a lease
+ *
+ * The page pools of the queue that allow it take the provider, see
+ * %PP_FLAG_ALLOW_XSK_NETMEM. They are created under the instance lock,
+ * which the caller holds, so they agree with the answer.
+ *
+ * Return: true if the queue has an AF_XDP memory provider, see
+ * &pp_memory_provider_params.xsk.
+ */
+bool netif_rxq_has_xsk_mp(struct net_device *dev, unsigned int rxq_idx)
+{
+	netdev_assert_locked(dev);
+
+	if (rxq_idx >= dev->real_num_rx_queues)
+		return false;
+
+	return __netif_get_rx_queue(dev, rxq_idx)->mp_params.xsk;
+}
+EXPORT_SYMBOL(netif_rxq_has_xsk_mp);
+
+/**
+ * dev_has_xsk_mp() - whether an AF_XDP memory provider backs a queue of @dev
+ * @dev: device whose RX queues to check
+ *
+ * Context: the ops lock of @dev, see netdev_lock_ops()
+ * Return: true if an RX queue of @dev has an AF_XDP memory provider, see
+ * &pp_memory_provider_params.xsk.
+ */
+bool dev_has_xsk_mp(const struct net_device *dev)
+{
+	unsigned int i;
+
+	netdev_assert_locked_ops(dev);
+	for (i = 0; i < dev->real_num_rx_queues; i++) {
+		if (dev->_rx[i].mp_params.xsk)
+			return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL(dev_has_xsk_mp);
+
 bool netif_rxq_has_mp(struct net_device *dev, unsigned int rxq_idx)
 {
 	if (rxq_idx < dev->real_num_rx_queues)
@@ -184,18 +229,13 @@ int netdev_rx_queue_restart(struct net_device *dev, unsigned int rxq_idx)
 }
 EXPORT_SYMBOL_NS_GPL(netdev_rx_queue_restart, "NETDEV_INTERNAL");
 
-static int __netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
-			       const struct pp_memory_provider_params *p,
-			       struct netlink_ext_ack *extack)
+/* Providers other than AF_XDP serve the payload to the stack and leave the
+ * headers in pages of the driver, which needs header split and keeps native
+ * XDP off
+ */
+static int netif_mp_check_hds(struct net_device *dev,
+			      struct netlink_ext_ack *extack)
 {
-	const struct netdev_queue_mgmt_ops *qops = dev->queue_mgmt_ops;
-	struct netdev_queue_config qcfg[2];
-	struct netdev_rx_queue *rxq;
-	int ret;
-
-	if (!qops)
-		return -EOPNOTSUPP;
-
 	if (dev->cfg->hds_config != ETHTOOL_TCP_DATA_SPLIT_ENABLED) {
 		NL_SET_ERR_MSG(extack, "tcp-data-split is disabled");
 		return -EINVAL;
@@ -208,6 +248,28 @@ static int __netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
 		NL_SET_ERR_MSG(extack, "unable to custom memory provider to device with XDP program attached");
 		return -EEXIST;
 	}
+
+	return 0;
+}
+
+static int __netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
+			       const struct pp_memory_provider_params *p,
+			       struct netlink_ext_ack *extack)
+{
+	const struct netdev_queue_mgmt_ops *qops = dev->queue_mgmt_ops;
+	struct netdev_queue_config qcfg[2];
+	struct netdev_rx_queue *rxq;
+	int ret;
+
+	if (!qops)
+		return -EOPNOTSUPP;
+
+	/* An AF_XDP provider backs whole packets and needs the program */
+	if (!p->xsk) {
+		ret = netif_mp_check_hds(dev, extack);
+		if (ret)
+			return ret;
+	}
 	if (p->rx_page_size && !(qops->supported_params & QCFG_RX_PAGE_SIZE)) {
 		NL_SET_ERR_MSG(extack, "device does not support: rx_page_size");
 		return -EOPNOTSUPP;
@@ -219,7 +281,12 @@ static int __netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
 		return -EEXIST;
 	}
 #ifdef CONFIG_XDP_SOCKETS
-	if (rxq->pool) {
+	/* An AF_XDP socket registers its pool at the queue before it binds
+	 * its provider, and the registration fails while the queue has
+	 * another pool. So for an AF_XDP memory provider, the pool is that
+	 * of its own socket.
+	 */
+	if (rxq->pool && !p->xsk) {
 		NL_SET_ERR_MSG(extack, "designated queue already in use by AF_XDP");
 		return -EBUSY;
 	}
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index 1d97e1028c6e..1624c3f4f93d 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -272,12 +272,20 @@ static int page_pool_init(struct page_pool *pool,
 
 	xa_init_flags(&pool->dma_mapped, XA_FLAGS_ALLOC1);
 
-	if (pool->slow.flags & PP_FLAG_ALLOW_UNREADABLE_NETMEM) {
+	if (pool->slow.flags & (PP_FLAG_ALLOW_UNREADABLE_NETMEM |
+				PP_FLAG_ALLOW_XSK_NETMEM)) {
+		u32 allow;
+
 		netdev_assert_locked(pool->slow.netdev);
 		rxq = __netif_get_rx_queue(pool->slow.netdev,
 					   pool->slow.queue_idx);
-		pool->mp_priv = rxq->mp_params.mp_priv;
-		pool->mp_ops = rxq->mp_params.mp_ops;
+		allow = rxq->mp_params.xsk ?
+			PP_FLAG_ALLOW_XSK_NETMEM :
+			PP_FLAG_ALLOW_UNREADABLE_NETMEM;
+		if (pool->slow.flags & allow) {
+			pool->mp_priv = rxq->mp_params.mp_priv;
+			pool->mp_ops = rxq->mp_params.mp_ops;
+		}
 	}
 
 	if (pool->mp_ops) {
diff --git a/net/ethtool/rings.c b/net/ethtool/rings.c
index e3810c0320e3..a4d55c4bcab2 100644
--- a/net/ethtool/rings.c
+++ b/net/ethtool/rings.c
@@ -258,7 +258,10 @@ ethnl_set_rings(struct ethnl_req_info *req_info, struct genl_info *info)
 		return -EINVAL;
 	}
 
-	if (dev_get_min_mp_channel_count(dev)) {
+	/* Providers that take the payload need header split. AF_XDP memory
+	 * providers back whole packets: they neither need it nor block XDP.
+	 */
+	if (dev_mp_blocks_xdp(dev)) {
 		if (kernel_ringparam.tcp_data_split !=
 		    ETHTOOL_TCP_DATA_SPLIT_ENABLED) {
 			NL_SET_ERR_MSG(info->extack,
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..9cd16993be3d 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -249,7 +249,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 		goto err_unreg_pool;
 	}
 
-	if (dev_get_min_mp_channel_count(netdev)) {
+	if (dev_mp_blocks_xdp(netdev)) {
 		err = -EBUSY;
 		goto err_unreg_pool;
 	}
-- 
2.53.1

