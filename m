Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601254;
	b=V4KttYlffv+W7JIzG5OQb8Uus+FuIh17gDEdP3575yvqLGI2EElHEMyzG2teT4puyfAA
	 Cq2ZzlJBTh5q+LN1oiPdSBNHnlBWa+Sjp+TNrkLlZdz36dEsRaO4562q6nYlq7LYza6ox
	 PdClYeosAwEfKk9ONrwd8qC7dW1aUVdxq7lRNWAjtUJwSH/zx0tFWJYdNtmxPIuIPWQG2
	 mqpeBzDWA+M8g3DA0/aywlpouCl8ep0tuXxviOWRcrSRMaGV8hY2S+K68w9TS1LkwdpJ8
	 2OX54HWPeLbYRRNipwHwQRUj4z2jhcP5Pb2A/D5g20to2GJHMCLkhHTvrgcUgFHiczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FmLuBN1lRZH69/N0gI8O9W/g4dXDfQ5ShjCYOY03j2c=;
	b=xeZZzjQUn6y0/R7KhVLHIsFMokt6/6c7M+9E6dZzRF6S2G35ep9qIvkXwFMYffZvNNaW
	 WCSN3QJxEM0LzMjwe7EGjvLVkrCv1s+0ahDuhJ6ImiMnseD/2LdmwhNAAsZLSdv+VV2Vj
	 0B4eG+2cToSNDBUY905zStrtoxa7PVI5Psqh5QxG0eOYB2JiunYP3+YEleYw3YATrmCg9
	 pFYDJuw8X8lJxhPt+TRL4HyxeVOuf7n6e7XxApxNTO/wyObtrw/iwGEgVuBPGKb3sNYlz
	 0azlYfPK/DMGGrhmTkG0IYj6KJp/t7dgczheZOmwfc4ctKYCVmxCrm++TmwqHCVxMuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an59bcKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07EB606A32D;
	Fri, 18 Dec 2026 13:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an59bcKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31C91F000E4;
	Fri, 18 Dec 2026 13:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601254;
	bh=FmLuBN1lRZH69/N0gI8O9W/g4dXDfQ5ShjCYOY03j2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=an59bcKcqx41l6y8TKGQqJt4v4Pn/gvZt0xYjxhWfHPMPdD6WfaaILiV1h/HhIHUB
	 YmcVCwzK2LL6khRlB0CFt07XZ/3lmrlcWpom64qWPrPxZ+s0mHkY4X5FPgS86h9jA2
	 mHdim7CwyN4UpO6COipRRIzPCtjpbL9zpB/ccAiTiYyEMo+eJtDbjZAj+sS5vdtkdk
	 LUptA9K0ITCsdsRIu+rkY+QQDUh8CXk8Q+3pSDgKw2Lj1OF7ND3JSepCwHvMWnYddX
	 Xk7gUiamoqwT7x/LrZAG7F5C5WHCIjmXWAo2oQJrxODYshT8U+6cY8u8qeSfEdR2cu
	 M/OIbp4JGNsVA==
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
Subject: [PATCH net-next v3 07/15] xsk: Receive with explicit chunk return
Date: Fri, 18 Dec 2026 14:38:32 +0100
Message-ID: <20261218133846.1145413-8-bjorn@kernel.org>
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

UMEM registration still refuses XDP_UMEM_EXPLICIT_RETURN.

Accept it with aligned page-sized chunks and no headroom, and install
the provider when a socket with such a UMEM binds. A bind that cannot
install it fails rather than fall back.

Only the first socket with an RX ring receives, and later ones get
-EBUSY until the provider goes, so the NAPI never sees the receiver
replaced. Sockets sharing the UMEM may transmit, in copy mode.

The provider goes with the queue's last socket, from the freezable
buffer pool teardown, so unbind never restarts the queue of a
suspended device. Until then, a queue without a receiver drops what it
redirects.

Returns need no wakeup, so recvmsg and poll wake the NAPI only for an
empty FILL ring. A wakeup fails with -ENETDOWN once the provider or
NAPI is gone. It finds the NAPI through the RX queue without the
instance lock, so set that pointer with WRITE_ONCE(). Drivers clear it
before netif_napi_del() and free the NAPI only after a grace period, as
napi_by_id() already needs.

Once its fd is closed and its rings unmapped, the receiving socket
waits out the NAPI polls and hand-offs that may write to its RX ring.
Later hand-offs return chunks without descriptors.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- The cached_need_wakeup annotations are a patch of their own. The
  bind no longer tests for a provider, which the pool of a bound
  socket always has under RTNL (Magnus).
- poll() schedules the RX NAPI only for a socket with an RX ring, and
  the close of a socket without one skips RTNL (Sashiko).
- The message gives the rule for the RX queue's NAPI pointer: set with
  WRITE_ONCE(), cleared before netif_napi_del(), and the NAPI freed
  after a grace period (Sashiko).

 include/net/netdev_rx_queue.h |  5 +++
 net/core/dev.c                |  3 +-
 net/xdp/xdp_umem.c            |  5 +++
 net/xdp/xsk.c                 | 62 ++++++++++++++++++++++---
 net/xdp/xsk_mp.c              | 85 ++++++++++++++++++++++++++++++++---
 net/xdp/xsk_mp.h              |  4 +-
 6 files changed, 150 insertions(+), 14 deletions(-)

diff --git a/include/net/netdev_rx_queue.h b/include/net/netdev_rx_queue.h
index 9415a94d333d..c5cc9d10f0c2 100644
--- a/include/net/netdev_rx_queue.h
+++ b/include/net/netdev_rx_queue.h
@@ -28,6 +28,11 @@ struct netdev_rx_queue {
 #ifdef CONFIG_XDP_SOCKETS
 	struct xsk_buff_pool            *pool;
 #endif
+	/* Readers without the instance lock, such as AF_XDP wakeups, use
+	 * READ_ONCE() under RCU. Drivers clear it before netif_napi_del(),
+	 * and wait for a grace period before they free the NAPI, as they
+	 * already must for napi_by_id(), so the NAPI stays valid for them.
+	 */
 	struct napi_struct		*napi;
 	struct netdev_queue_config	qcfg;
 	struct pp_memory_provider_params mp_params;
diff --git a/net/core/dev.c b/net/core/dev.c
index 431f73d60135..3331620876fa 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -7634,7 +7634,8 @@ void netif_queue_set_napi(struct net_device *dev, unsigned int queue_index,
 	switch (type) {
 	case NETDEV_QUEUE_TYPE_RX:
 		rxq = __netif_get_rx_queue(dev, queue_index);
-		rxq->napi = napi;
+		/* See &netdev_rx_queue.napi */
+		WRITE_ONCE(rxq->napi, napi);
 		return;
 	case NETDEV_QUEUE_TYPE_TX:
 		txq = netdev_get_tx_queue(dev, queue_index);
diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
index ad72bd96905c..49cb18cab378 100644
--- a/net/xdp/xdp_umem.c
+++ b/net/xdp/xdp_umem.c
@@ -145,6 +145,7 @@ static int xdp_umem_account_pages(struct xdp_umem *umem)
 		XDP_UMEM_UNALIGNED_CHUNK_FLAG | \
 		XDP_UMEM_TX_SW_CSUM | \
 		XDP_UMEM_TX_METADATA_LEN | \
+		XDP_UMEM_EXPLICIT_RETURN | \
 	0)
 
 static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
@@ -199,6 +200,10 @@ static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
 		       SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) - 128)
 		return -EINVAL;
 
+	if (mr->flags & XDP_UMEM_EXPLICIT_RETURN &&
+	    (unaligned_chunks || chunk_size != PAGE_SIZE || headroom))
+		return -EINVAL;
+
 	if (mr->flags & XDP_UMEM_TX_METADATA_LEN) {
 		if (mr->tx_metadata_len >= 256 || mr->tx_metadata_len % 8)
 			return -EINVAL;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 4ec4b3f858f2..ec195a73a820 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -806,9 +806,16 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_pool *pool, u32 nb_pkts)
 }
 EXPORT_SYMBOL(xsk_tx_peek_release_desc_batch);
 
+/* Context: RCU read side, see xsk_mp_unbind() for a provider */
 static int xsk_wakeup(struct xdp_sock *xs, u8 flags)
 {
 	struct net_device *dev = xs->dev;
+	struct xsk_mp *mp;
+
+	if (xsk_explicit_return(xs)) {
+		mp = READ_ONCE(xs->pool->mp);
+		return mp ? xsk_mp_wakeup(mp) : -ENETDOWN;
+	}
 
 	return dev->netdev_ops->ndo_xsk_wakeup(dev, xs->queue_id, flags);
 }
@@ -1515,7 +1522,9 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
+	/* A socket with explicit return receives without driver zero copy */
+	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) &&
+	    (xs->zc || xsk_explicit_return(xs)))
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1551,11 +1560,17 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 		      READ_ONCE(pool->cached_tx_need_wakeup);
 
 	if (need_wakeup) {
-		if (xs->zc)
+		if (xs->zc) {
 			xsk_wakeup(xs, need_wakeup);
-		else if (xs->tx)
-			/* Poll needs to drive Tx also in copy mode */
-			xsk_generic_xmit(sk);
+		} else {
+			/* A socket without an RX ring refills nothing */
+			if (xsk_explicit_return(xs) && xs->rx &&
+			    need_wakeup & XDP_WAKEUP_RX)
+				xsk_wakeup(xs, XDP_WAKEUP_RX);
+			if (xs->tx)
+				/* Poll needs to drive Tx also in copy mode */
+				xsk_generic_xmit(sk);
+		}
 	}
 
 	if (xs->rx && !xskq_prod_is_empty(xs->rx))
@@ -1645,6 +1660,29 @@ static void xsk_delete_from_maps(struct xdp_sock *xs)
 	}
 }
 
+/* The pool, and with it the provider, may outlive the socket, see
+ * xp_put_pool()
+ */
+static void xsk_mp_release(struct xdp_sock *xs)
+{
+	struct xsk_buff_pool *pool = READ_ONCE(xs->pool);
+	struct net_device *dev;
+
+	/* Only a socket with an RX ring may be the receiver */
+	if (!xs->rx || !pool || !READ_ONCE(pool->mp))
+		return;
+
+	rtnl_lock();
+	dev = pool->netdev;
+	if (dev) {
+		netdev_lock_ops(dev);
+		if (pool->mp)
+			xsk_mp_del_sock(pool->mp, xs);
+		netdev_unlock_ops(dev);
+	}
+	rtnl_unlock();
+}
+
 static int xsk_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -1666,6 +1704,7 @@ static int xsk_release(struct socket *sock)
 	sock_prot_inuse_add(net, sk->sk_prot, -1);
 
 	xsk_delete_from_maps(xs);
+	xsk_mp_release(xs);
 	mutex_lock(&xs->mutex);
 	xsk_unbind_dev(xs);
 	mutex_unlock(&xs->mutex);
@@ -1818,6 +1857,17 @@ static int xsk_bind(struct socket *sock, struct sockaddr_unsized *addr, int addr
 				goto out_unlock;
 			}
 
+			/* A queue with explicit return has one
+			 * receiving socket, and none once that one went
+			 */
+			if (xs->rx &&
+			    umem_xs->umem->flags & XDP_UMEM_EXPLICIT_RETURN &&
+			    xsk_mp_rx_taken(umem_xs->pool->mp)) {
+				err = -EBUSY;
+				sockfd_put(sock);
+				goto out_unlock;
+			}
+
 			xp_get_pool(umem_xs->pool);
 			xs->pool = umem_xs->pool;
 
@@ -1870,6 +1920,8 @@ static int xsk_bind(struct socket *sock, struct sockaddr_unsized *addr, int addr
 	xs->sg = !!(xs->umem->flags & XDP_UMEM_SG_FLAG);
 	xs->queue_id = qid;
 	xp_add_xsk(xs->pool, xs);
+	if (xs->pool->mp)
+		xsk_mp_add_sock(xs->pool->mp, xs);
 
 	if (qid < dev->real_num_rx_queues) {
 		struct netdev_rx_queue *rxq;
diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
index e2daf2a062e8..fc6c025ade6b 100644
--- a/net/xdp/xsk_mp.c
+++ b/net/xdp/xsk_mp.c
@@ -93,8 +93,10 @@ struct xsk_mp {
 	 * for, see xsk_mp_rcv()
 	 */
 	u32 owed;
-	/* Set once: see xsk_mp_add_sock() */
+	/* The receiving socket, see xsk_mp_add_sock() */
 	struct xdp_sock *xs;
+	/* A socket received on the queue, so no other may */
+	u8 rx_taken;
 	/* One node per chunk: chunks that page pools released, from any
 	 * context
 	 */
@@ -403,10 +405,27 @@ static bool xsk_mp_hand_off(struct page_pool *pp, netmem_ref netmem)
 	struct xdp_sock *xs;
 
 	niov->mp_hand_off = 0;
-	/* A buffer of the chunk reached the socket, which stays */
+	/* An owner outside the NAPI, as a queue restart or an RX error
+	 * recovery, runs in process context. The read section keeps the
+	 * socket and its RX ring until this is done, see xsk_mp_del_sock().
+	 */
+	rcu_read_lock();
 	xs = READ_ONCE(mp->xs);
+	if (!xs) {
+		/* Without a receiver the chunk is the application's again,
+		 * and counts against @pp no longer. @pp, and with it the
+		 * provider, may go once it does, so touch neither after that.
+		 */
+		/* Pairs with xsk_mp_take_fill() */
+		smp_store_release(&niov->mp_state, XSK_MP_USER);
+		net_mp_release_page_pool(pp, 1);
+		rcu_read_unlock();
+		return true;
+	}
+
 	xsk_mp_return(mp, xs, niov);
 	xsk_mp_publish(mp, xs);
+	rcu_read_unlock();
 	return true;
 }
 
@@ -428,7 +447,14 @@ static void xsk_mp_stop(struct xsk_mp *mp)
 
 	WRITE_ONCE(mp->rxq, NULL);
 	WRITE_ONCE(mp->fq, NULL);
-	/* Wait for wakeups that found the provider or the queue */
+	/* Later hand-offs return chunks without descriptors, also if the
+	 * receiving socket closes after its device went away and finds no
+	 * provider to leave, see xsk_mp_release()
+	 */
+	WRITE_ONCE(mp->xs, NULL);
+	/* Wait for wakeups that found the provider or the queue, and for
+	 * hand-offs that found the socket
+	 */
 	synchronize_net();
 	if (fq)
 		xp_dma_unmap(mp->pool, XSK_MP_DMA_ATTR);
@@ -619,18 +645,39 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
  */
 void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs)
 {
-	if (xs->rx && !mp->xs) {
+	if (xs->rx && !mp->rx_taken) {
+		mp->rx_taken = 1;
 		/* The NAPI acquires the socket once it is set up */
 		smp_store_release(&mp->xs, xs);
 	}
 }
 
-/* The receiving socket, if any.
+/* Whether a socket received on the queue.
  * Context: RTNL and the instance lock of the device
  */
-struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp)
+bool xsk_mp_rx_taken(struct xsk_mp *mp)
 {
-	return mp->xs;
+	return mp->rx_taken;
+}
+
+/* The provider stays until the pool goes, see xp_release_deferred(), so
+ * that the queue restarts from a freezable workqueue. A receiving socket
+ * that goes before leaves the queue to drop what it redirects, and
+ * xsk_unbind_dev() waits for the NAPI before its RX ring goes.
+ *
+ * Context: RTNL and the instance lock of the device
+ */
+void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs)
+{
+	if (mp->xs != xs)
+		return;
+	WRITE_ONCE(mp->xs, NULL);
+	/* Waits for the NAPI polls and the hand-offs that may still write to
+	 * the RX ring of the socket. Later hand-offs give chunks back without
+	 * a descriptor, so the kernel owes the socket nothing.
+	 */
+	synchronize_net();
+	mp->owed = 0;
 }
 
 /* Context: RTNL and the instance lock of the device */
@@ -651,6 +698,30 @@ void xsk_mp_unbind(struct xsk_buff_pool *pool)
 	xsk_mp_detach(pool);
 }
 
+/* Schedules the queue NAPI, which refills from FILL. If the NAPI runs,
+ * NAPI_STATE_MISSED makes it poll again. Returned chunks need no wakeup, as
+ * their owner posts them as it lets go of them.
+ *
+ * Return: 0, or -ENETDOWN without a NAPI.
+ */
+int xsk_mp_wakeup(struct xsk_mp *mp)
+{
+	struct netdev_rx_queue *rxq;
+	struct napi_struct *napi;
+
+	/* See &netdev_rx_queue.napi */
+	rcu_read_lock();
+	rxq = READ_ONCE(mp->rxq);
+	napi = rxq ? READ_ONCE(rxq->napi) : NULL;
+	if (napi) {
+		local_bh_disable();
+		napi_schedule(napi);
+		local_bh_enable();
+	}
+	rcu_read_unlock();
+	return napi ? 0 : -ENETDOWN;
+}
+
 /* The net_iov of @netmem if it is one of ours; tells by its address */
 static struct net_iov *xsk_mp_niov(struct xsk_mp *mp, netmem_ref netmem)
 {
diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
index 46d73fdb40a1..b2e3909f282f 100644
--- a/net/xdp/xsk_mp.h
+++ b/net/xdp/xsk_mp.h
@@ -12,8 +12,10 @@ struct xsk_mp;
 int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
 		u16 queue_id, u16 flags);
 void xsk_mp_unbind(struct xsk_buff_pool *pool);
+int xsk_mp_wakeup(struct xsk_mp *mp);
 void xsk_mp_flush(struct xsk_mp *mp);
 void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
-struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp);
+void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs);
+bool xsk_mp_rx_taken(struct xsk_mp *mp);
 
 #endif /* XSK_MP_H_ */
-- 
2.53.1

