Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601245;
	b=wbgDZiPBYdC0LoM/Z09Y/D+9KusNl+golW8CLag3megKQWhOtJnU8ZYxr2NBdNPYhawD
	 OElcdUbnpdV5149nx7LDoTP0YnmTpypT0aZqUnmJE7f51c9izh67iZNR2NJMY+yAcRfTX
	 PKVos+J5fqpTMu6zSZKVwZd/HP2X+7mJXt5632atzj8vxp0Gcshtr2SNjh+GZQ34EzYQ+
	 8UQOtt/WTkU1JIkO9ZJH5RPg0/gCcxI5KDSwXEq4w3cty2+BSDgad0wryttUw66AZ07Qv
	 Pg79NPQQARX+W7Q9cnGA3p1CJUKFMUfk3ogZJlinReYT7c4hsv0jdfSv5uFqSwr6t9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z8pCsU+wsO2QpNRYa/9CZCB0B//ANaBeLZp2O96xxeg=;
	b=uXUXKmp4HqukaVWzagrsq8kvyiJtUtEvIahT7GisLHpS53P6ENyNxvX06yzyRTtmvegx
	 uP1FnMaMAe5dEnzTEFovjZfhScHMfXVBxhQ2aPRnj+HEHdSELbuEEHAFh+QpvAv/TOCrN
	 zTvsAKMBOYYr3r0GIeAXfvkP6u17FMoF0VR6aKSOSEAUfpobEWuD9aWwMwzbYKfoktwah
	 pcHPWhh+xwTbyw03cOF1ht+Ak3riqR+cB+IhDtynctTGZmdmfVANoJih9UG3gFdig9zI7
	 Bb20VLiHxPlowqww1OxZFtwUbXrtf0Wnrvbvgeyx5k/8sbrJauxvomGXrl4NaArk5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCepke60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D255D606A32E;
	Fri, 18 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCepke60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEC11F000DB;
	Fri, 18 Dec 2026 13:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601245;
	bh=Z8pCsU+wsO2QpNRYa/9CZCB0B//ANaBeLZp2O96xxeg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nCepke60+HZ9Yq11CK7Ql7+qd0tA5nMAG/pcvu1adl+auWnCkFUwDndE7Cz8cCaXR
	 z/3bkE+GVx77FK2c1DnEwyMAEBnPSBRpYWG71OQuKkaC5z+UKrU/zTOzAuwwPQ5lAJ
	 WExDxihDMK5dphXDw3a09b+m9cHTn4dC3MSYEev0txQ1WSiuQpoulPCQoRZdhEJ6zh
	 btf0yktcdUAo87jwO04G4HctnYfX1BvW+Nfk4F5/MLYXdH/ZafzWxp1Tgqb9GFdgUo
	 TmnaSSLqga25SS4o9Fqh0yJkEpH92Tl59+Up9dUnjlW/pHe1oYKsK/KiM83UqNAyHb
	 OsoNQ5uNC2nTQ==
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
Subject: [PATCH net-next v3 06/15] xsk: Deliver packets and return chunks explicitly
Date: Fri, 18 Dec 2026 14:38:31 +0100
Message-ID: <20261218133846.1145413-7-bjorn@kernel.org>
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

Once a chunk holds several buffers, an RX descriptor can no longer
give its chunk back.

Deliver redirected AF_XDP provider buffers to the queue's receiving
socket, which the next patch registers.

Each buffer becomes one RX descriptor where the device put it, chained
with XDP_PKT_CONTD, with the program's metadata in front of the head.
An empty head becomes a zero-length descriptor only if it carries
metadata. The socket drops and counts packets that do not fit its
UMEM, XDP_USE_SG setting or RX ring. Redirects fail with -EOPNOTSUPP
outside an XSKMAP and with -EINVAL to another socket, which the
xdp_redirect_err tracepoint shows.

Once the kernel is done with a chunk whose buffer reached the socket,
the new XDP_RX_CHUNK_RETURNED marks the descriptor of the buffer that
freed it, or an empty descriptor if the device let go later. The RX
ring keeps a slot for each chunk owed, so returns never wait, and
packets drop that much earlier under overload. Returned chunks count
against no page pool, so they pin none after a restart.

The provider takes no lock, as the socket drops its references in the
queue's NAPI. So the NAPI, or an operation that runs only while that
NAPI cannot use the rings, makes every last put of a chunk and every
RX ring write.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- The comment of XDP_RX_CHUNK_RETURNED no longer says why a descriptor
  may carry only the flag (Magnus).
- The uapi comment no longer says that the chunks the kernel owes are
  the application's when the receiving socket closes, only once the
  UMEM stops backing the queue (Sashiko).
- The message names the xdp_redirect_err tracepoint for failed
  redirects (Sashiko).
- xsk_flush() reads the provider with READ_ONCE() (Sashiko).
- The message says that the next patch registers the receiving socket
  (Sashiko).
- Find the provider through the RX queue info (Mina).
- xdp_do_redirect() reads the map type after the AF_XDP provider test, so that
  classic zero copy redirects cost no more than without the series.
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.
- Drop the comment on where xdp_do_redirect() reads the map type, and
  name no driver in the comments of xsk_mp.c.

 include/net/xdp_sock.h            |   8 +
 include/uapi/linux/if_xdp.h       |  19 +-
 net/core/filter.c                 |  42 +++-
 net/xdp/xsk.c                     |  28 ++-
 net/xdp/xsk_mp.c                  | 361 +++++++++++++++++++++++++++++-
 net/xdp/xsk_mp.h                  |   5 +
 tools/include/uapi/linux/if_xdp.h |  19 +-
 7 files changed, 459 insertions(+), 23 deletions(-)

diff --git a/include/net/xdp_sock.h b/include/net/xdp_sock.h
index 6e70b320b399..f56cacd5c343 100644
--- a/include/net/xdp_sock.h
+++ b/include/net/xdp_sock.h
@@ -126,6 +126,8 @@ struct xsk_tx_metadata_ops {
 int xsk_generic_rcv(struct xdp_sock *xs, struct xdp_buff *xdp);
 int __xsk_map_redirect(struct xdp_sock *xs, struct xdp_buff *xdp);
 void __xsk_map_flush(struct list_head *flush_list);
+int xsk_mp_redirect(struct xdp_buff *xdp, enum bpf_map_type map_type,
+		    void *fwd);
 INDIRECT_CALLABLE_DECLARE(void xsk_destruct_skb(struct sk_buff *));
 
 /**
@@ -182,6 +184,12 @@ static inline int xsk_generic_rcv(struct xdp_sock *xs, struct xdp_buff *xdp)
 	return -ENOTSUPP;
 }
 
+static inline int xsk_mp_redirect(struct xdp_buff *xdp,
+				  enum bpf_map_type map_type, void *fwd)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int __xsk_map_redirect(struct xdp_sock *xs, struct xdp_buff *xdp)
 {
 	return -EOPNOTSUPP;
diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
index 60f01759a1d4..da14c546eab0 100644
--- a/include/uapi/linux/if_xdp.h
+++ b/include/uapi/linux/if_xdp.h
@@ -47,9 +47,11 @@
 
 /* With explicit return, the kernel and the driver decide where packets
  * land in a chunk, how many share it and the headroom: userspace only
- * supplies chunks on FILL. An RX descriptor does not give its chunk
- * back, and a packet may span chunks. Needs aligned page-sized chunks
- * and no headroom.
+ * supplies chunks on FILL, and a packet may span chunks. Receiving a
+ * buffer does not give its chunk back. A chunk is userspace's again
+ * once an RX descriptor carries XDP_RX_CHUNK_RETURNED for it, or,
+ * without a descriptor, once the UMEM stops backing the queue. Needs
+ * aligned page-sized chunks and no headroom.
  */
 #define XDP_UMEM_EXPLICIT_RETURN	(1 << 4)
 
@@ -182,12 +184,19 @@ struct xdp_desc {
 
 /* Flag indicating that the packet continues with the buffer pointed out by the
  * next frame in the ring. The end of the packet is signalled by setting this
- * bit to zero. For single buffer packets, every descriptor has 'options' set
- * to 0 and this maintains backward compatibility.
+ * bit to zero. Single buffer packets never set it, and this maintains
+ * backward compatibility.
  */
 #define XDP_PKT_CONTD (1 << 0)
 
 /* TX packet carries valid metadata. */
 #define XDP_TX_METADATA (1 << 1)
 
+/* Flag on an RX descriptor of an XDP_UMEM_EXPLICIT_RETURN UMEM: the
+ * kernel is done with the UMEM chunk of the descriptor, and puts nothing
+ * more in it. The chunk is userspace's again. A descriptor may also carry
+ * only this flag, with len 0.
+ */
+#define XDP_RX_CHUNK_RETURNED (1 << 2)
+
 #endif /* _UAPI_LINUX_IF_XDP_H */
diff --git a/net/core/filter.c b/net/core/filter.c
index c90cd1a5f2f7..4603e43bdf25 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4779,12 +4779,52 @@ __xdp_do_redirect_frame(struct bpf_redirect_info *ri, struct net_device *dev,
 	return err;
 }
 
+static noinline int xdp_redirect_xsk_mp_traced(const struct net_device *dev,
+					       struct xdp_buff *xdp,
+					       const struct bpf_prog *prog,
+					       struct bpf_redirect_info *ri)
+{
+	enum bpf_map_type map_type = ri->map_type;
+	void *fwd = ri->tgt_value;
+	u32 index = ri->tgt_index;
+	u32 map_id = ri->map_id;
+	int err;
+
+	ri->map_id = 0;
+	ri->map_type = BPF_MAP_TYPE_UNSPEC;
+	err = xsk_mp_redirect(xdp, map_type, fwd);
+	if (err)
+		_trace_xdp_redirect_map_err(dev, prog, fwd, map_type, map_id,
+					    index, err);
+	else
+		_trace_xdp_redirect_map(dev, prog, fwd, map_type, map_id,
+					index);
+	return err;
+}
+
 int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
 		    const struct bpf_prog *xdp_prog)
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
-	enum bpf_map_type map_type = ri->map_type;
+	enum bpf_map_type map_type;
 
+	if (static_branch_unlikely(&xsk_mp_key) &&
+	    xdp_buff_is_xsk_umem(xdp)) {
+		void *fwd;
+
+		if (trace_xdp_redirect_enabled() ||
+		    trace_xdp_redirect_err_enabled())
+			return xdp_redirect_xsk_mp_traced(dev, xdp, xdp_prog,
+							  ri);
+
+		map_type = ri->map_type;
+		fwd = ri->tgt_value;
+		ri->map_id = 0;
+		ri->map_type = BPF_MAP_TYPE_UNSPEC;
+		return xsk_mp_redirect(xdp, map_type, fwd);
+	}
+
+	map_type = ri->map_type;
 	if (map_type == BPF_MAP_TYPE_XSKMAP)
 		return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
 
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 0318e02e8e0c..4ec4b3f858f2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -41,6 +41,7 @@
 #include "../core/dev.h"
 
 #include "xsk_queue.h"
+#include "xsk_mp.h"
 #include "xdp_umem.h"
 #include "xsk.h"
 
@@ -443,6 +444,12 @@ static bool xsk_dev_queue_valid(const struct xdp_sock *xs,
 	return false;
 }
 
+/* The pool receives with explicit return, or did */
+static bool xsk_explicit_return(const struct xdp_sock *xs)
+{
+	return xs->pool->umem->flags & XDP_UMEM_EXPLICIT_RETURN;
+}
+
 static int xsk_rcv_check(struct xdp_sock *xs, struct xdp_buff *xdp, u32 len)
 {
 	if (!xsk_is_bound(xs))
@@ -460,8 +467,14 @@ static int xsk_rcv_check(struct xdp_sock *xs, struct xdp_buff *xdp, u32 len)
 
 static void xsk_flush(struct xdp_sock *xs)
 {
+	struct xsk_mp *mp = READ_ONCE(xs->pool->mp);
+
+	if (mp)
+		xsk_mp_flush(mp);
 	xskq_prod_submit(xs->rx);
-	__xskq_cons_release(xs->pool->fq);
+	/* The provider releases FILL as it takes it, see xsk_mp_take_fill() */
+	if (!mp)
+		__xskq_cons_release(xs->pool->fq);
 	sock_def_readable(&xs->sk);
 }
 
@@ -471,6 +484,11 @@ int xsk_generic_rcv(struct xdp_sock *xs, struct xdp_buff *xdp)
 	int err;
 
 	err = xsk_rcv_check(xs, xdp, len);
+	/* A socket with explicit return takes buffers of its provider only */
+	if (!err && xsk_explicit_return(xs)) {
+		xs->rx_dropped++;
+		err = -EOPNOTSUPP;
+	}
 	if (!err) {
 		spin_lock_bh(&xs->pool->rx_lock);
 		err = __xsk_rcv(xs, xdp, len);
@@ -495,6 +513,14 @@ static int xsk_rcv(struct xdp_sock *xs, struct xdp_buff *xdp)
 		return xsk_rcv_zc(xs, xdp, len);
 	}
 
+	/* AF_XDP provider buffers take xsk_mp_redirect(); others cannot go to a
+	 * socket with explicit return
+	 */
+	if (xsk_explicit_return(xs)) {
+		xs->rx_dropped++;
+		return -EOPNOTSUPP;
+	}
+
 	err = __xsk_rcv(xs, xdp, len);
 	if (!err)
 		xdp_return_buff(xdp);
diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
index 477933eadef8..e2daf2a062e8 100644
--- a/net/xdp/xsk_mp.c
+++ b/net/xdp/xsk_mp.c
@@ -5,23 +5,48 @@
  * ring, and only XDP_RX_CHUNK_RETURNED gives them back. Each chunk
  * becomes a net_iov of a page pool memory provider, and the device splits it
  * as it splits pages: a chunk may hold several RX buffers, and a packet may
- * span chunks.
+ * span chunks. Each buffer of a packet that XDP redirects to the socket
+ * becomes one RX descriptor, at the address the device chose.
+ *
+ * The socket drops the page pool reference of each buffer it takes. A chunk
+ * goes back to userspace once nothing in the kernel uses it, if a buffer of
+ * it reached the socket: the descriptor of the buffer that freed it carries
+ * XDP_RX_CHUNK_RETURNED, or, when the device lets go of the chunk later, an
+ * empty descriptor at the chunk does:
+ *
+ *   FILL 0x7000
+ *   RX {0x7100, A}
+ *   RX {0x7900, B, XDP_RX_CHUNK_RETURNED}
+ * or
+ *   RX {0x7000, 0, XDP_RX_CHUNK_RETURNED}
+ *
+ * Such a chunk no longer counts against its page pool, so that chunks that
+ * userspace keeps hold no page pool alive, and the page pool that takes it
+ * from FILL counts it again. Chunks whose buffers all stayed in the kernel, as
+ * for dropped packets, stay in the kernel.
  *
  * One context at a time owns the provider state of a queue: the queue's
  * NAPI, in softirq, busy polling or its thread, or a driver operation that
  * runs only while that NAPI cannot use the rings, as a queue restart or an
  * error recovery does. A driver that lets the provider in agrees, see
  * PP_FLAG_ALLOW_XSK_NETMEM. It fills and drains its rings only while
- * the queue's NAPI cannot use them, so the owner reads FILL and changes the
- * chunk states without a lock. The exception is a page pool that goes
- * away: it releases the chunks it never handed out from any context, onto
- * a lock-free list.
+ * the queue's NAPI cannot use them, and the buffers leave it only to the
+ * queue's socket, which drops its references in that NAPI. So the owner
+ * makes every last put of a chunk, and reads FILL, writes the RX ring and
+ * changes the chunk states and counts below without a lock. The exception
+ * is a page pool that goes away: it releases the chunks it never handed
+ * out from any context, onto a lock-free list.
+ *
+ * The RX ring keeps room for one descriptor per chunk that the kernel owes
+ * back, so a return never waits for room: a packet that would leave less is
+ * dropped.
  *
  * The kernel maps the chunks through the UMEM mapping, so XDP programs read
- * and write the packets in place. The kernel stores none of its own data in
- * the chunks: the shared info of a packet lives in the buffer pool, see
- * %XDP_FLAGS_SINFO_EXT, and the core turns every verdict that would build an
- * skb or a frame in the buffers into a drop.
+ * and write the packets in place, and their metadata lands in front of the
+ * first buffer. The kernel stores none of its own data in the chunks: the
+ * shared info of a packet lives in the buffer pool, see %XDP_FLAGS_SINFO_EXT,
+ * and the core turns every verdict that would build an skb or a frame in the
+ * buffers into a drop.
  */
 
 #include <linux/nospec.h>
@@ -54,10 +79,22 @@ struct xsk_mp {
 	/* NULL once no queue uses the provider */
 	struct netdev_rx_queue *rxq;
 	refcount_t refs;
-	/* NULL once no queue refills from the provider. Its consumer is the
-	 * owner of the queue, see the top of this file.
+	/* NULL once no queue refills from the provider. This and the fields
+	 * up to @owed belong to the owner of the queue, see the top of this
+	 * file.
 	 */
 	struct xsk_queue *fq;
+	/* Page pool of the chunks that went back to userspace and still count
+	 * against it, and their number, see xsk_mp_returned()
+	 */
+	struct page_pool *ret_pp;
+	u32 ret_nr;
+	/* Chunks marked mp_hand_off, whose returns the RX ring keeps room
+	 * for, see xsk_mp_rcv()
+	 */
+	u32 owed;
+	/* Set once: see xsk_mp_add_sock() */
+	struct xdp_sock *xs;
 	/* One node per chunk: chunks that page pools released, from any
 	 * context
 	 */
@@ -187,6 +224,104 @@ static u32 xsk_mp_take_released(struct xsk_mp *mp, struct page_pool *pp,
 	return n;
 }
 
+/* Counts the returned chunks off their page pool, before the RX ring shows
+ * them and before the owner lets go of the queue, so the batch is empty
+ * outside a NAPI poll. The page pool, and with it the provider, may go
+ * once its chunks no longer count against it, so touch neither after that.
+ */
+static void xsk_mp_flush_returned(struct xsk_mp *mp)
+{
+	struct page_pool *pp = mp->ret_pp;
+	u32 nr = mp->ret_nr;
+
+	if (!nr)
+		return;
+	mp->ret_pp = NULL;
+	mp->ret_nr = 0;
+	net_mp_release_page_pool(pp, nr);
+}
+
+/* A chunk that goes back to userspace no longer counts against its page
+ * pool, so that chunks that userspace keeps hold no old page pool of a
+ * restarted queue alive. It keeps the page pool info, see
+ * xsk_mp_take_fill(). Returns count off their page pool in batches, see
+ * xsk_mp_flush_returned().
+ */
+static void xsk_mp_returned(struct xsk_mp *mp, struct net_iov *niov)
+{
+	struct page_pool *pp = netmem_get_pp(net_iov_to_netmem(niov));
+
+	if (pp != mp->ret_pp) {
+		xsk_mp_flush_returned(mp);
+		mp->ret_pp = pp;
+	}
+	mp->ret_nr++;
+}
+
+/* Gives @niov back on an empty RX descriptor. The device let go of it after
+ * the socket dropped its references, so this comes after the descriptors
+ * of its buffers, and the room that the receive path keeps for it is there,
+ * unless userspace moved the consumer back, which costs it only its own
+ * descriptors.
+ */
+static void xsk_mp_return(struct xsk_mp *mp, struct xdp_sock *xs,
+			  struct net_iov *niov)
+{
+	xsk_mp_returned(mp, niov);
+	mp->owed--;
+	/* Pairs with xsk_mp_take_fill() */
+	smp_store_release(&niov->mp_state, XSK_MP_USER);
+	__xskq_prod_reserve_desc(xs->rx, (u64)net_iov_idx(niov) << PAGE_SHIFT,
+				 0, XDP_RX_CHUNK_RETURNED);
+}
+
+/* Shows what the owner put on the RX ring outside the flush of a poll */
+static void xsk_mp_publish(struct xsk_mp *mp, struct xdp_sock *xs)
+{
+	xsk_mp_flush_returned(mp);
+	xskq_prod_submit(xs->rx);
+	xs->sk.sk_data_ready(&xs->sk);
+}
+
+/* Drops the reference of the buffer of @niov that the socket took at the
+ * last RX descriptor. Only the owner of the queue changes the count of a
+ * chunk that delivers to the socket, so this needs no atomic.
+ */
+static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
+			    struct net_iov *niov)
+{
+	struct xdp_rxtx_ring *ring;
+	atomic_long_t *count;
+	long left;
+
+	count = netmem_get_pp_ref_count_ref(net_iov_to_netmem(niov));
+	left = atomic_long_read(count) - 1;
+	if (left > 0) {
+		/* The device still uses it: its last put hands it off, onto
+		 * a descriptor that the RX ring keeps room for
+		 */
+		atomic_long_set(count, left);
+		if (!niov->mp_hand_off) {
+			niov->mp_hand_off = 1;
+			mp->owed++;
+		}
+		return;
+	}
+
+	/* Free: back to userspace with this descriptor, with the count of a
+	 * free netmem
+	 */
+	atomic_long_set(count, 1);
+	mp->owed -= niov->mp_hand_off;
+	niov->mp_hand_off = 0;
+	xsk_mp_returned(mp, niov);
+	/* Pairs with xsk_mp_take_fill() */
+	smp_store_release(&niov->mp_state, XSK_MP_USER);
+	ring = (struct xdp_rxtx_ring *)xs->rx->ring;
+	ring->desc[(xs->rx->cached_prod - 1) & xs->rx->ring_mask].options |=
+		XDP_RX_CHUNK_RETURNED;
+}
+
 static netmem_ref xsk_mp_alloc_netmems(struct page_pool *pp, gfp_t gfp)
 {
 	/* The NAPI owns the need_wakeup flags */
@@ -258,6 +393,23 @@ static bool xsk_mp_release_netmem(struct page_pool *pp, netmem_ref netmem)
 	return false;
 }
 
+/* The last put of a chunk with a buffer in userspace, by the owner of the
+ * queue: the chunk goes back to userspace
+ */
+static bool xsk_mp_hand_off(struct page_pool *pp, netmem_ref netmem)
+{
+	struct net_iov *niov = netmem_to_net_iov(netmem);
+	struct xsk_mp *mp = pp->mp_priv;
+	struct xdp_sock *xs;
+
+	niov->mp_hand_off = 0;
+	/* A buffer of the chunk reached the socket, which stays */
+	xs = READ_ONCE(mp->xs);
+	xsk_mp_return(mp, xs, niov);
+	xsk_mp_publish(mp, xs);
+	return true;
+}
+
 static int xsk_mp_nl_fill(void *mp_priv, struct sk_buff *rsp,
 			  struct netdev_rx_queue *rxq)
 {
@@ -292,6 +444,7 @@ static void xsk_mp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq)
 static const struct memory_provider_ops xsk_mp_ops = {
 	.alloc_netmems	= xsk_mp_alloc_netmems,
 	.release_netmem	= xsk_mp_release_netmem,
+	.hand_off	= xsk_mp_hand_off,
 	.init		= xsk_mp_init,
 	.destroy	= xsk_mp_destroy,
 	.nl_fill	= xsk_mp_nl_fill,
@@ -459,6 +612,27 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
 	return 0;
 }
 
+/* The first socket with an RX ring receives; others sharing the pool,
+ * such as TX-only sockets, do not.
+ *
+ * Context: RTNL and the instance lock of the device
+ */
+void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs)
+{
+	if (xs->rx && !mp->xs) {
+		/* The NAPI acquires the socket once it is set up */
+		smp_store_release(&mp->xs, xs);
+	}
+}
+
+/* The receiving socket, if any.
+ * Context: RTNL and the instance lock of the device
+ */
+struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp)
+{
+	return mp->xs;
+}
+
 /* Context: RTNL and the instance lock of the device */
 void xsk_mp_unbind(struct xsk_buff_pool *pool)
 {
@@ -476,3 +650,168 @@ void xsk_mp_unbind(struct xsk_buff_pool *pool)
 		netif_close(pool->netdev);
 	xsk_mp_detach(pool);
 }
+
+/* The net_iov of @netmem if it is one of ours; tells by its address */
+static struct net_iov *xsk_mp_niov(struct xsk_mp *mp, netmem_ref netmem)
+{
+	struct net_iov *niov;
+
+	if (!netmem_is_net_iov(netmem))
+		return NULL;
+	niov = netmem_to_net_iov(netmem);
+	if ((unsigned long)(niov - mp->xa.area.niovs) >= mp->xa.area.num_niovs)
+		return NULL;
+	return niov;
+}
+
+/* Puts the buffers of a packet on the RX ring, one descriptor each, with
+ * the metadata of the program in front of the first. Returns 0 if the socket
+ * took them.
+ */
+static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_sock *xs,
+		      struct xdp_buff *xdp)
+{
+	u32 i, n, k, len, hlen, nr_frags = 0, headroom;
+	struct skb_shared_info *sinfo;
+	struct net_iov *niov, *hniov;
+	const skb_frag_t *frag;
+	netmem_ref netmem;
+	u32 metalen = 0;
+	bool head_desc;
+	u64 addr, off;
+
+	sinfo = xdp_get_shared_info_from_buff(xdp);
+	if (xdp_buff_has_frags(xdp))
+		nr_frags = sinfo->nr_frags;
+
+	/* The head sits in the UMEM mapping. It is empty when the device
+	 * puts every byte in fragments.
+	 */
+	off = (u8 *)xdp->data - (u8 *)mp->xa.vaddr;
+	if (off >= (u64)mp->xa.area.num_niovs << PAGE_SHIFT)
+		goto drop;
+	hniov = &mp->xa.area.niovs[off >> PAGE_SHIFT];
+	hlen = xdp->data_end - xdp->data;
+	if ((off & ~PAGE_MASK) + hlen > PAGE_SIZE)
+		goto drop;
+	headroom = min_t(u64, off & ~PAGE_MASK,
+			 xdp->data - xdp->data_hard_start);
+
+	if (!hlen && !nr_frags)
+		goto drop;
+
+	/* The program put metadata in front of the head, which must be the
+	 * first buffer, within its chunk
+	 */
+	if (!xdp_data_meta_unsupported(xdp))
+		metalen = xdp->data - xdp->data_meta;
+	if (metalen > headroom)
+		goto drop;
+
+	/* An empty head reaches the socket only with metadata in front of
+	 * it, as a descriptor of length zero that XDP_PKT_CONTD chains to
+	 * the data. Without metadata it holds nothing the socket wants.
+	 */
+	head_desc = hlen || metalen;
+	n = nr_frags + head_desc;
+	if (n > 1 && !xs->sg)
+		goto drop;
+
+	for (i = 0; i < nr_frags; i++)
+		if (!xsk_mp_niov(mp, skb_frag_netmem(&sinfo->frags[i])))
+			goto drop;
+
+	/* Room for the packet, and for a return of every chunk that the
+	 * kernel owes after it, so returns never wait: those it owes, and one
+	 * per buffer, as the device may keep the chunk of each
+	 */
+	k = 2 * n + mp->owed;
+	if (xskq_prod_nb_free(xs->rx, k) < k) {
+		xs->rx_queue_full++;
+		return -ENOBUFS;
+	}
+
+	/* Puts nothing, so no return lands between the descriptors */
+	for (i = 0; i < n; i++) {
+		if (head_desc && !i) {
+			niov = hniov;
+			addr = off;
+			len = hlen;
+		} else {
+			frag = &sinfo->frags[i - head_desc];
+			niov = netmem_to_net_iov(skb_frag_netmem(frag));
+			addr = ((u64)(niov - mp->xa.area.niovs) << PAGE_SHIFT) +
+			       skb_frag_off(frag);
+			len = skb_frag_size(frag);
+		}
+		__xskq_prod_reserve_desc(xs->rx, addr, len,
+					 i + 1 < n ? XDP_PKT_CONTD : 0);
+		xsk_mp_drop_buf(mp, xs, niov);
+	}
+
+	if (!head_desc) {
+		netmem = net_iov_to_netmem(hniov);
+		page_pool_put_netmem(netmem_get_pp(netmem), netmem, -1, false);
+	}
+	return 0;
+
+drop:
+	xs->rx_dropped++;
+	return -EINVAL;
+}
+
+/**
+ * xsk_mp_flush - give back chunks at the end of a NAPI poll
+ * @mp: provider of a socket that received in this poll
+ *
+ * Context: the queue NAPI, from xdp_do_flush(), before the RX ring is
+ * submitted.
+ */
+void xsk_mp_flush(struct xsk_mp *mp)
+{
+	xsk_mp_flush_returned(mp);
+}
+
+/**
+ * xsk_mp_redirect - deliver an AF_XDP provider buffer to a socket of its queue
+ * @xdp: AF_XDP provider buffer, see xdp_buff_is_xsk_umem()
+ * @map_type: map of the redirect
+ * @fwd: target of the redirect
+ *
+ * The target must be the receiving socket of the queue in an XSKMAP.
+ * Other maps cannot take AF_XDP provider buffers.
+ *
+ * Context: the queue NAPI, from xdp_do_redirect().
+ * Return: 0 if the socket took the buffer.
+ */
+int xsk_mp_redirect(struct xdp_buff *xdp, enum bpf_map_type map_type,
+		    void *fwd)
+{
+	struct xsk_mp_area *xa = xdp->rxq->xsk_area;
+	struct xdp_sock *xs;
+	struct xsk_mp *mp;
+	int err;
+
+	/* Set for every queue with an AF_XDP memory provider, see
+	 * PP_FLAG_ALLOW_XSK_NETMEM
+	 */
+	if (unlikely(!xa))
+		return -EINVAL;
+	mp = container_of(xa, struct xsk_mp, xa);
+
+	if (map_type != BPF_MAP_TYPE_XSKMAP)
+		return -EOPNOTSUPP;
+
+	/* Pairs with xsk_mp_add_sock() */
+	xs = smp_load_acquire(&mp->xs);
+	if (unlikely(!xs || xs != fwd))
+		return -EINVAL;
+
+	err = xsk_mp_rcv(mp, xs, xdp);
+	if (err)
+		return err;
+
+	if (!xs->flush_node.prev)
+		list_add(&xs->flush_node, bpf_net_ctx_get_xskmap_flush_list());
+	return 0;
+}
diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
index e6c965bd3b2c..46d73fdb40a1 100644
--- a/net/xdp/xsk_mp.h
+++ b/net/xdp/xsk_mp.h
@@ -5,10 +5,15 @@
 #define XSK_MP_H_
 
 struct net_device;
+struct xdp_sock;
 struct xsk_buff_pool;
+struct xsk_mp;
 
 int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
 		u16 queue_id, u16 flags);
 void xsk_mp_unbind(struct xsk_buff_pool *pool);
+void xsk_mp_flush(struct xsk_mp *mp);
+void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
+struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp);
 
 #endif /* XSK_MP_H_ */
diff --git a/tools/include/uapi/linux/if_xdp.h b/tools/include/uapi/linux/if_xdp.h
index 60f01759a1d4..da14c546eab0 100644
--- a/tools/include/uapi/linux/if_xdp.h
+++ b/tools/include/uapi/linux/if_xdp.h
@@ -47,9 +47,11 @@
 
 /* With explicit return, the kernel and the driver decide where packets
  * land in a chunk, how many share it and the headroom: userspace only
- * supplies chunks on FILL. An RX descriptor does not give its chunk
- * back, and a packet may span chunks. Needs aligned page-sized chunks
- * and no headroom.
+ * supplies chunks on FILL, and a packet may span chunks. Receiving a
+ * buffer does not give its chunk back. A chunk is userspace's again
+ * once an RX descriptor carries XDP_RX_CHUNK_RETURNED for it, or,
+ * without a descriptor, once the UMEM stops backing the queue. Needs
+ * aligned page-sized chunks and no headroom.
  */
 #define XDP_UMEM_EXPLICIT_RETURN	(1 << 4)
 
@@ -182,12 +184,19 @@ struct xdp_desc {
 
 /* Flag indicating that the packet continues with the buffer pointed out by the
  * next frame in the ring. The end of the packet is signalled by setting this
- * bit to zero. For single buffer packets, every descriptor has 'options' set
- * to 0 and this maintains backward compatibility.
+ * bit to zero. Single buffer packets never set it, and this maintains
+ * backward compatibility.
  */
 #define XDP_PKT_CONTD (1 << 0)
 
 /* TX packet carries valid metadata. */
 #define XDP_TX_METADATA (1 << 1)
 
+/* Flag on an RX descriptor of an XDP_UMEM_EXPLICIT_RETURN UMEM: the
+ * kernel is done with the UMEM chunk of the descriptor, and puts nothing
+ * more in it. The chunk is userspace's again. A descriptor may also carry
+ * only this flag, with len 0.
+ */
+#define XDP_RX_CHUNK_RETURNED (1 << 2)
+
 #endif /* _UAPI_LINUX_IF_XDP_H */
-- 
2.53.1

