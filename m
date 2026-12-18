Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601273;
	b=v67W1hlzxrKpgb+68CbpTZtml0mmaYHrdg8xDaDZM6swSBCwaxa0KSQgl1qn0pM64l3j
	 wCg7iluhG9uh18/1Dxu3wpgqu4QbI2TKMjbphx+Z8XFvTF4dbHMmKwp0/uX1Zo4WVZwEu
	 f3l2HA1fc3e9InlARtVPQKqRhZhpKx01YFaQku92monfRjBJlvJOov0JVaZehko9E8W4e
	 7uwyp2chKs8+ImfyXTi+wRjworUf3A0wKivn27Vx6FlUrAhggMbyYP0G2eXXkcPhvY+Tc
	 n3x15Np4N4z0R3m1NKNgGsEw/C1WhZk+rDCqK17qibDl01QTZTB7NPtyRM957xvGm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XYfKXBW9/1GWwso5OQhzrlq9GubkGKHw/CnTLzs9FeY=;
	b=vZ9vO3Ik/TsThSpDDfvRZijbydVPnVf4H9nRWNxEySuL+6BV5k4aGdeUb37pOPxzhC2V
	 r7hF0g33MNDyg/cesVCjYQea3MMVvIko95t+IHN9KUjMlU9Iysf4n3hiNfFT2sGhpvMRp
	 YF7TYg07A7V73milf6NmI6+0C1mDe1HfOEtxMebprX0UD1Wd0/Tm8pPBONqfqDoM2Tt5E
	 MilWl3l1zIixqU3F/p8JqloUZIl9SwlUox8HXMA4HuIViH5n0FcI76If/ajdNPJtvhM65
	 iFJUPexCmcwdc5d6BrKMxANVTuCPdz2mqRTXW0STdaQk1+OPJUhbPGsChBhxJaifoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A31BGhm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6B3606A333;
	Fri, 18 Dec 2026 13:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A31BGhm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7E81F000DD;
	Fri, 18 Dec 2026 13:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601273;
	bh=XYfKXBW9/1GWwso5OQhzrlq9GubkGKHw/CnTLzs9FeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A31BGhm8NLqbrlT34CfTFA6vIGtJSHRW1wekmXLPZTs0vec32FX62BuAL5hPHdkS1
	 K0hZw1V357cfxrQGcr/U6GuwqzhhxUjLwrI1Y01k3kSo8gWHS2jbLsw0/ls7uMX4OZ
	 BuM8eKm04DCXKassm+YlXLWNG7eJG2vjucJRzDIyIONV+4Ez9F0OOKrRqFa1+gFJe8
	 5x2xyFDvITodHF5Mx8Y8FUsj0cwRKTMtbaSPtxe547NzpXxd3qGDHxBEaOjso0kmyV
	 HuWG5Um8+kRnmYtfETJl+gCfiHVRpGd9laSxKFIO2NF4z65bP/o3l7b2HA5snVxHZx
	 PWHtmUGdwHQbg==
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
Subject: [PATCH net-next v3 09/15] eth: fbnic: Receive into AF_XDP memory providers
Date: Fri, 18 Dec 2026 14:38:34 +0100
Message-ID: <20261218133846.1145413-10-bjorn@kernel.org>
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

fbnic still handles RX heads by page address, so an AF_XDP memory
provider cannot back its RX pool.

Let the header page pool take an AF_XDP memory provider, and handle
heads as netmem. The payload ring shares that pool rather than take a
pool of its own as with other providers, so both rings fill from the
provider, and header-split packets reach the program as multi-buffer
packets.

Size the page pool of such a queue in the pages that the rings may
post, as the provider checks that size against its chunks. A device
that is down creates no page pool on ring changes, so refuse to grow
its BDQs with -EBUSY while a queue has such a provider, rather than
fail the next open. On a running device, the provider checks the new
pool first.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
---
Changes in v3:
- Use dev_has_xsk_mp() instead of a copy of its loop (Alexander).
- Prefetch every head again, as before this patch. Skipping the heads of
  AF_XDP providers helped only them, and net_prefetch() emits no code on x86.
- Keep the payload ring on the header pool for a queue with an AF_XDP
  memory provider, as netif_rxq_has_unreadable_mp() counts that
  provider.
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15. Rename from "eth: fbnic: Receive into XDP-only memory
  providers".

 .../net/ethernet/meta/fbnic/fbnic_ethtool.c   | 12 +++++++
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c  | 35 +++++++++++--------
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.h  |  8 +++++
 3 files changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
index 9714a89977fa..06a5be598d18 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
@@ -6,6 +6,7 @@
 #include <linux/netdevice.h>
 #include <linux/pci.h>
 #include <net/ipv6.h>
+#include <net/netdev_queues.h>
 
 #include "fbnic.h"
 #include "fbnic_netdev.h"
@@ -386,6 +387,17 @@ fbnic_set_ringparam(struct net_device *netdev, struct ethtool_ringparam *ring,
 	}
 
 	if (!netif_running(netdev)) {
+		/* No page pool lets the provider check larger rings before
+		 * the device opens, which would then fail
+		 */
+		if (fbnic_bdq_pages(ring->rx_mini_pending,
+				    ring->rx_jumbo_pending) >
+		    fbnic_bdq_pages(fbn->hpq_size, fbn->ppq_size) &&
+		    dev_has_xsk_mp(netdev)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Cannot grow the BDQs while the device is down and a queue has an AF_XDP memory provider");
+			return -EBUSY;
+		}
 		fbnic_set_rings(fbn, ring, kernel_ring);
 		return 0;
 	}
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 3def51205462..501a5fd5b14f 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -765,15 +765,14 @@ static void fbnic_page_pool_init(struct fbnic_ring *ring, unsigned int idx,
 	rx_buf->netmem = netmem;
 }
 
-static struct page *
+static netmem_ref
 fbnic_page_pool_get_head(struct fbnic_q_triad *qt, unsigned int idx)
 {
 	struct fbnic_rx_buf *rx_buf = &qt->sub0.rx_buf[idx];
 
 	rx_buf->pagecnt_bias--;
 
-	/* sub0 is always fed system pages, from the NAPI-level page_pool */
-	return netmem_to_page(rx_buf->netmem);
+	return rx_buf->netmem;
 }
 
 static netmem_ref
@@ -1002,12 +1001,12 @@ static void fbnic_pkt_prepare(struct fbnic_napi_vector *nv, u64 rcd,
 	unsigned int hdr_pg_idx = fbnic_rcd_bd_idx(&qt->sub0, rcd);
 	unsigned int frame_sz, hdr_pg_start, hdr_pg_end, headroom;
 	unsigned char *hdr_start;
-	struct page *page;
+	netmem_ref netmem;
 
 	/* data_hard_start should always be NULL when this is called */
 	WARN_ON_ONCE(pkt->buff.data_hard_start);
 
-	page = fbnic_page_pool_get_head(qt, hdr_pg_idx);
+	netmem = fbnic_page_pool_get_head(qt, hdr_pg_idx);
 
 	/* Short-cut the end calculation if we know page is fully consumed */
 	hdr_pg_end = FIELD_GET(FBNIC_RCD_AL_PAGE_FIN, rcd) ?
@@ -1020,15 +1019,17 @@ static void fbnic_pkt_prepare(struct fbnic_napi_vector *nv, u64 rcd,
 	hdr_pg_start += fbnic_rcd_bd_page_offset(&qt->sub0, rcd);
 
 	/* Sync DMA buffer */
-	dma_sync_single_range_for_cpu(nv->dev, page_pool_get_dma_addr(page),
+	dma_sync_single_range_for_cpu(nv->dev,
+				      page_pool_get_dma_addr_netmem(netmem),
 				      hdr_pg_start, frame_sz,
 				      DMA_BIDIRECTIONAL);
 
 	/* Build frame around buffer */
-	hdr_start = page_address(page) + hdr_pg_start;
+	hdr_start = xdp_netmem_address(netmem) + hdr_pg_start;
 	net_prefetch(hdr_start + headroom);
 	xdp_prepare_buff(&pkt->buff, hdr_start, headroom,
 			 len - FBNIC_RX_PAD, true);
+	pkt->head = netmem;
 
 	pkt->hwtstamp = 0;
 	pkt->add_frag_failed = false;
@@ -1072,8 +1073,6 @@ static void fbnic_add_rx_frag(struct fbnic_napi_vector *nv, u64 rcd,
 static void fbnic_put_pkt_buff(struct fbnic_q_triad *qt,
 			       struct fbnic_pkt_buff *pkt, int budget)
 {
-	struct page *page;
-
 	if (!pkt->buff.data_hard_start)
 		return;
 
@@ -1092,8 +1091,7 @@ static void fbnic_put_pkt_buff(struct fbnic_q_triad *qt,
 		}
 	}
 
-	page = virt_to_page(pkt->buff.data_hard_start);
-	page_pool_put_full_page(qt->sub0.page_pool, page, !!budget);
+	page_pool_put_full_netmem(qt->sub0.page_pool, pkt->head, !!budget);
 }
 
 static struct sk_buff *fbnic_build_skb(struct fbnic_napi_vector *nv,
@@ -1612,7 +1610,8 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, struct fbnic_q_triad *qt,
 	struct page_pool_params pp_params = {
 		.order = 0,
 		.flags = PP_FLAG_DMA_MAP |
-			 PP_FLAG_DMA_SYNC_DEV,
+			 PP_FLAG_DMA_SYNC_DEV |
+			 PP_FLAG_ALLOW_XSK_NETMEM,
 		.pool_size = fbn->hpq_size + fbn->ppq_size,
 		.nid = NUMA_NO_NODE,
 		.dev = fbn->netdev->dev.parent,
@@ -1632,8 +1631,14 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, struct fbnic_q_triad *qt,
 	 * NAPI_POLL_WEIGHT possibly make more sense? The question is how
 	 * may pages do we need to hold in reserve to get the best return
 	 * without hogging too much system memory.
+	 *
+	 * An AF_XDP memory provider checks the size against its chunks, so it
+	 * must see every page that the rings may post.
 	 */
-	if (pp_params.pool_size > 32768)
+	if (netif_rxq_has_xsk_mp(fbn->netdev, rxq_idx))
+		pp_params.pool_size = fbnic_bdq_pages(fbn->hpq_size,
+						      fbn->ppq_size);
+	else if (pp_params.pool_size > 32768)
 		pp_params.pool_size = 32768;
 
 	pp = page_pool_create(&pp_params);
@@ -1641,7 +1646,9 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, struct fbnic_q_triad *qt,
 		return PTR_ERR(pp);
 
 	qt->sub0.page_pool = pp;
-	if (netif_rxq_has_unreadable_mp(fbn->netdev, rxq_idx)) {
+	/* An AF_XDP memory provider fills both rings from this pool */
+	if (netif_rxq_has_unreadable_mp(fbn->netdev, rxq_idx) &&
+	    !netif_rxq_has_xsk_mp(fbn->netdev, rxq_idx)) {
 		pp_params.order = get_order(rx_page_size);
 		pp_params.max_len = rx_page_size;
 		pp_params.flags |= PP_FLAG_ALLOW_UNREADABLE_NETMEM;
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
index a61ac2df7c03..03b668ff8a42 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
@@ -81,6 +81,7 @@ struct fbnic_net;
 
 struct fbnic_pkt_buff {
 	struct xdp_buff buff;
+	netmem_ref head;
 	ktime_t hwtstamp;
 	bool add_frag_failed;
 };
@@ -185,6 +186,13 @@ static inline u16 fbnic_bd_page_count(const struct fbnic_ring *bdq)
 	return 1U << bdq->bd_page_shift;
 }
 
+static inline u32 fbnic_bdq_pages(u32 hpq_size, u32 ppq_size)
+{
+	u32 shift = ilog2(PAGE_SIZE / FBNIC_BD_PAGE_SIZE);
+
+	return (hpq_size >> shift) + (ppq_size >> shift);
+}
+
 netdev_tx_t fbnic_xmit_frame(struct sk_buff *skb, struct net_device *dev);
 netdev_features_t
 fbnic_features_check(struct sk_buff *skb, struct net_device *dev,
-- 
2.53.1

