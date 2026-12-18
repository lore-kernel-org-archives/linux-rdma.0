Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601227;
	b=ZfUe4uJFvbHnXrxFzOwRWZSTs51HGyIIbLm/prBYnYJwgQuMbBHbJeBx+xTvvZbcAE6v
	 KZelrDMsubw9c5r21k7WtDbQ7Ar0uQHNAsB5ICRUkNY+34U8IByZdHau3UY8HwwFvqOW3
	 OZdaFUA43Q2aohw/+TSo09oacYfMo77imYGU3TLDsbNlZIAtXErZoHm/BGK0Mo7OhT4YJ
	 0NseKhDckqy6s+0M8J4N0HLA/Cjv0ZfYF38QAg5x8U7TXbQvTRgZI3UYWNt4jaSjxJD8z
	 mrAkl3JGYv3NSUWQVvzLUoc680dyu/P+0TzNZEVTO5DTmpBP+q44H2AUdPhHqs1BHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nrepAEmmjr0muJbP+T6JxFZx+IEEs3BaMnDKWrtiBZw=;
	b=D4D+VhCQKGYAtnSWhPmihhUJEs1mPfvmKXDZB2C1lkuiHpLoAXZ4/j61ULG9JW3Dh+Rj
	 Gk+QmK6J2LS8yUGT1DFCVKnKB4riqTyWtfsUQRi42IprIkAVaEA0m81ClGkW/zLjKGNzp
	 McWuyJB/54ZQqVcUGwVcPBN7F+t7UBsE4DNEB25uykDt3MvgWKORR1nZxnIDAM5hC44GJ
	 Lb0dUhm0HhbEWyMhuY44F332pie6jSui4Hvt9ZiPCOPbxcwzdTzehaXyqUaEuD29gGViq
	 Hd2PLHybTp7IBK/Blqn+Kq8l/twSps+lI73QRC9Sw0clTkhGAUGLklp6IHgU5RsfWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB7yI2PC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D53606A32E;
	Fri, 18 Dec 2026 13:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB7yI2PC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11E91F000E8;
	Fri, 18 Dec 2026 13:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601226;
	bh=nrepAEmmjr0muJbP+T6JxFZx+IEEs3BaMnDKWrtiBZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dB7yI2PCyEBLluFv1C31e7KS6xheiz46F9kByjH9PewJCV8b6dqh32oN69H1LhLy+
	 A2zcf3hGhrt1G7v4D0BsCz6DkJPHSlO06VhWQ2nW1zWL5nwW+rXSVA54ffRU/AZzvE
	 CUJJf/fYBsQGIl+kBp3LB5mufarLPEkrI2ebYUmBOexsSt50gOaUDNfzoWVuykfaoe
	 QCsO0k2VaT3OVUS0ZliHWhOxsl8xxcaNk96uTl+5u4jbmoBnrkouHPpjoamg9fSaGt
	 Cd3TXqUVmiWCXpRVuZ092Pox0ryZcJcq305g5iyu+m7btR8Shox7gIQZTQZlDM9HOb
	 biz28Hp13S+Ug==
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
Subject: [PATCH net-next v3 04/15] xdp: Run programs on AF_XDP provider buffers
Date: Fri, 18 Dec 2026 14:38:29 +0100
Message-ID: <20261218133846.1145413-5-bjorn@kernel.org>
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

The AF_XDP provider needs native XDP to steer packets and for the RX
metadata kfuncs. XDP reads its UMEM chunks through the kernel mapping,
but userspace may write them at any time. Currently, multi-buffer
shared info, XDP_TX and redirect frames, and XDP_PASS skbs live in the
buffer.

Run programs on such AF_XDP provider buffers, but keep kernel
structures out of them.

The core tells such a head by its address, with one range check under
a static key, so other buffers pay nothing while no provider is bound.
Such a buffer keeps its shared info in the provider. Registering such
a page pool without its RX queue fails with -EOPNOTSUPP.

The core turns XDP_TX and XDP_PASS of these buffers into XDP_DROP, so
drivers need no checks. Frame and skb construction refuse these
buffers, so devmap and cpumap drop them.

The kernel takes bounds only from its own fields, and a helper that
reads bytes twice must check a copy.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- The comment of the static key says that it is on while an AF_XDP
  provider is bound (Sashiko).
- Find the AF_XDP provider of a page pool through XSK, not through a
  provider flag and the start of mp_priv, and rename the buffer flag
  to XDP_FLAGS_XSK_UMEM (Mina).
- xdp_build_skb_from_buff() tests the XDP_FLAGS_XSK_UMEM flag together
  with the frags flag, so that drivers that build every skb there pay nothing
  more per packet.
- Test the provider type of net_iov frags only while an AF_XDP
  provider is bound, so devmem and io_uring zcrx frags skip it.
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15. Rename from "xdp: Run programs on XDP-only buffers".
- Drop the comments on the flags update, the shared info and the queue
  info.

 include/net/page_pool/types.h |  6 ++--
 include/net/xdp.h             | 65 +++++++++++++++++++++++++++++++++--
 include/net/xsk_mp.h          |  9 +++++
 net/core/xdp.c                | 41 +++++++++++++++++++++-
 4 files changed, 115 insertions(+), 6 deletions(-)

diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index f684164a4829..51d9a6d3762a 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -34,9 +34,9 @@
 /*
  * Allow the AF_XDP memory provider of a queue to back the pool, see
  * &pp_memory_provider_params.xsk. The driver registers the pool as the
- * memory model of the RX queue, sets up XDP buffers with xdp_prepare_buff()
- * at xdp_netmem_address() of their head, and puts heads back by netmem, not
- * by address.
+ * memory model of the RX queue with xdp_rxq_info_reg_mem_model(), sets up
+ * XDP buffers with xdp_prepare_buff() at xdp_netmem_address() of their head,
+ * and puts heads back by netmem, not by address.
  *
  * Such a provider takes no lock, so the driver also lets one context at a
  * time use the buffers of the queue: its NAPI, or an operation that runs
diff --git a/include/net/xdp.h b/include/net/xdp.h
index e2841b40fbe5..9ced40064471 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -66,8 +66,11 @@ struct xdp_rxq_info {
 	u32 reg_state;
 	struct xdp_mem_info mem;
 	u32 frag_size;
+	/* AF_XDP memory provider of the page pool, see xdp_mark_xsk_umem() */
+	struct xsk_mp_area *xsk_area;
 	/* Shared info of buffers with %XDP_FLAGS_SINFO_EXT, in the XSk buffer
-	 * pool, set by xsk_pool_set_rxq_info().
+	 * pool, set by xsk_pool_set_rxq_info(), or where an AF_XDP memory
+	 * provider keeps it, set by xdp_rxq_info_reg_mem_model()
 	 */
 	struct skb_shared_info *ext_sinfo;
 } ____cacheline_aligned; /* perf critical, avoid false-sharing */
@@ -93,6 +96,15 @@ enum xdp_buff_flags {
 	 * later must copy what it needs.
 	 */
 	XDP_FLAGS_SINFO_EXT		= BIT(3),
+	/* UMEM of the AF_XDP socket of the queue, through its memory
+	 * provider. The buffer may only go to that socket. Userspace may
+	 * write it at any time, also while the kernel reads it. So the
+	 * kernel takes bounds only from its own fields, and only the XDP
+	 * program and its helpers read the bytes. A helper that checks bytes
+	 * and reads them again later must check a copy. Nothing builds a
+	 * frame or an skb in the buffer.
+	 */
+	XDP_FLAGS_XSK_UMEM		= BIT(4),
 };
 
 struct xdp_buff {
@@ -148,6 +160,14 @@ static __always_inline void xdp_buff_set_frag_unreadable(struct xdp_buff *xdp)
 	xdp->flags |= XDP_FLAGS_FRAGS_UNREADABLE;
 }
 
+static __always_inline bool xdp_buff_is_xsk_umem(const struct xdp_buff *xdp)
+{
+	return !!(xdp->flags & XDP_FLAGS_XSK_UMEM);
+}
+
+/* Enabled while an AF_XDP memory provider is bound */
+DECLARE_STATIC_KEY_FALSE(xsk_mp_key);
+
 static __always_inline u32 xdp_buff_get_skb_flags(const struct xdp_buff *xdp)
 {
 	return xdp->flags;
@@ -176,6 +196,22 @@ xdp_init_buff(struct xdp_buff *xdp, u32 frame_sz, struct xdp_rxq_info *rxq)
 #endif
 }
 
+/* Drivers take the address of a head buffer with xdp_netmem_address(),
+ * which for an AF_XDP memory provider lies in the UMEM of its socket. Mark
+ * such buffers before the driver adds fragments: their shared info lives
+ * in the provider, and they may only go to that socket.
+ */
+static __always_inline void xdp_mark_xsk_umem(struct xdp_buff *xdp)
+{
+	const struct xsk_mp_area *xa = xdp->rxq->xsk_area;
+	unsigned long off;
+
+	off = (u8 *)xdp->data_hard_start - (u8 *)xa->vaddr;
+	if (off < xa->vsize)
+		WRITE_ONCE(xdp->flags, xdp->flags | XDP_FLAGS_XSK_UMEM |
+				       XDP_FLAGS_SINFO_EXT);
+}
+
 /* XDP reads the net_iovs of an AF_XDP memory provider in the UMEM mapping
  * of its socket, as classic zero copy reads UMEM through the buffer pool.
  * XDP code may read and write such a net_iov only through these helpers;
@@ -217,6 +253,9 @@ static __always_inline void *xdp_frag_address(const skb_frag_t *frag)
 	return addr ? addr + skb_frag_off(frag) : NULL;
 }
 
+/* Marks AF_XDP provider buffers in @xdp->flags too: call it after
+ * xdp_init_buff(), which clears the flags
+ */
 static __always_inline void
 xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 		 int headroom, int data_len, const bool meta_valid)
@@ -227,6 +266,10 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 	xdp->data = data;
 	xdp->data_end = data + data_len;
 	xdp->data_meta = meta_valid ? data : data + 1;
+
+	if (static_branch_unlikely(&xsk_mp_key) && xdp->rxq &&
+	    unlikely(xdp->rxq->xsk_area))
+		xdp_mark_xsk_umem(xdp);
 }
 
 /* Reserve memory area at end-of data area.
@@ -346,8 +389,13 @@ static inline bool xdp_buff_add_frag(struct xdp_buff *xdp, netmem_ref netmem,
 
 	if (unlikely(netmem_is_pfmemalloc(netmem)))
 		xdp_buff_set_frag_pfmemalloc(xdp);
-	if (unlikely(netmem_is_net_iov(netmem)))
+	if (unlikely(netmem_is_net_iov(netmem))) {
 		xdp_buff_set_frag_unreadable(xdp);
+		/* AF_XDP provider memory may only go to its queue's socket */
+		if (static_branch_unlikely(&xsk_mp_key) &&
+		    netmem_to_net_iov(netmem)->type == NET_IOV_XSK)
+			xdp->flags |= XDP_FLAGS_XSK_UMEM;
+	}
 
 	return true;
 }
@@ -476,6 +524,13 @@ int xdp_update_frame_from_buff(const struct xdp_buff *xdp,
 		return -ENOSPC;
 	}
 
+	/* AF_XDP provider buffers go to their socket, or nowhere. They
+	 * exist only while the key is on.
+	 */
+	if (static_branch_unlikely(&xsk_mp_key) &&
+	    xdp_buff_is_xsk_umem(xdp))
+		return -EFAULT;
+
 	xdp_frame->data = xdp->data;
 	xdp_frame->len  = xdp->data_end - xdp->data;
 	xdp_frame->headroom = headroom - sizeof(*xdp_frame);
@@ -756,6 +811,12 @@ static __always_inline u32 bpf_prog_run_xdp(const struct bpf_prog *prog,
 	 */
 	u32 act = __bpf_prog_run(prog, xdp, BPF_DISPATCHER_FUNC(xdp));
 
+	/* AF_XDP provider buffers go only to the socket of their queue */
+	if (static_branch_unlikely(&xsk_mp_key) &&
+	    xdp_buff_is_xsk_umem(xdp) &&
+	    (act == XDP_PASS || act == XDP_TX))
+		act = XDP_DROP;
+
 	if (static_branch_unlikely(&bpf_master_redirect_enabled_key)) {
 		if (act == XDP_TX && netif_is_bond_slave(xdp->rxq->dev))
 			act = xdp_master_redirect(xdp);
diff --git a/include/net/xsk_mp.h b/include/net/xsk_mp.h
index 0270545a3ba4..692301c37c86 100644
--- a/include/net/xsk_mp.h
+++ b/include/net/xsk_mp.h
@@ -15,6 +15,15 @@ struct xsk_mp_area {
 	void *vaddr;
 	size_t vsize;
 	unsigned int shift;
+	struct skb_shared_info *sinfo;
 };
 
+struct page_pool;
+
+/* No page pool has an AF_XDP memory provider yet */
+static inline struct xsk_mp_area *xsk_mp_pp_area(const struct page_pool *pp)
+{
+	return NULL;
+}
+
 #endif /* _NET_XSK_MP_H */
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 33a6740b411f..a4e375e17893 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -142,6 +142,10 @@ void xdp_rxq_info_unreg_mem_model(struct xdp_rxq_info *xdp_rxq)
 	}
 
 	xdp_unreg_mem_model(&xdp_rxq->mem);
+	if (xdp_rxq->xsk_area) {
+		xdp_rxq->xsk_area = NULL;
+		xdp_rxq->ext_sinfo = NULL;
+	}
 }
 EXPORT_SYMBOL_GPL(xdp_rxq_info_unreg_mem_model);
 
@@ -332,11 +336,23 @@ static struct xdp_mem_allocator *__xdp_reg_mem_model(struct xdp_mem_info *mem,
 	return ERR_PTR(errno);
 }
 
+/* The AF_XDP memory provider of the page pool, if it has one */
+static struct xsk_mp_area *xdp_mem_xsk_area(enum xdp_mem_type type,
+					    void *allocator)
+{
+	if (type != MEM_TYPE_PAGE_POOL || !allocator)
+		return NULL;
+	return xsk_mp_pp_area(allocator);
+}
+
 int xdp_reg_mem_model(struct xdp_mem_info *mem,
 		      enum xdp_mem_type type, void *allocator)
 {
 	struct xdp_mem_allocator *xdp_alloc;
 
+	if (xdp_mem_xsk_area(type, allocator))
+		return -EOPNOTSUPP;
+
 	xdp_alloc = __xdp_reg_mem_model(mem, type, allocator);
 	if (IS_ERR(xdp_alloc))
 		return PTR_ERR(xdp_alloc);
@@ -344,10 +360,14 @@ int xdp_reg_mem_model(struct xdp_mem_info *mem,
 }
 EXPORT_SYMBOL_GPL(xdp_reg_mem_model);
 
+DEFINE_STATIC_KEY_FALSE(xsk_mp_key);
+EXPORT_SYMBOL_GPL(xsk_mp_key);
+
 int xdp_rxq_info_reg_mem_model(struct xdp_rxq_info *xdp_rxq,
 			       enum xdp_mem_type type, void *allocator)
 {
 	struct xdp_mem_allocator *xdp_alloc;
+	struct xsk_mp_area *xa;
 
 	if (xdp_rxq->reg_state != REG_STATE_REGISTERED) {
 		WARN(1, "Missing register, driver bug");
@@ -361,6 +381,20 @@ int xdp_rxq_info_reg_mem_model(struct xdp_rxq_info *xdp_rxq,
 	if (type == MEM_TYPE_XSK_BUFF_POOL && allocator)
 		xsk_pool_set_rxq_info(allocator, xdp_rxq);
 
+	xa = xdp_mem_xsk_area(type, allocator);
+	xdp_rxq->xsk_area = xa;
+	if (xa) {
+		xdp_rxq->ext_sinfo = xa->sinfo;
+		/* The driver publishes the queue to its buffers after this,
+		 * as mlx5 does when it starts the new channel, and a reader
+		 * of a buffer takes the queue with READ_ONCE(xdp->rxq), as
+		 * xdp_get_shared_info_from_buff() does: order the shared
+		 * info of the queue before the queue reaches a buffer, the
+		 * way xp_set_rxq_info() does for classic zero copy.
+		 */
+		smp_wmb();
+	}
+
 	if (trace_mem_connect_enabled() && xdp_alloc)
 		trace_mem_connect(xdp_alloc, xdp_rxq);
 	return 0;
@@ -638,7 +672,12 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)
 	u32 nr_frags = 0;
 	int metalen;
 
-	if (unlikely(xdp_buff_has_frags(xdp))) {
+	/* AF_XDP provider buffers go to their socket, or nowhere. Some
+	 * drivers build every skb here, so one test covers both flags.
+	 */
+	if (unlikely(xdp->flags & (XDP_FLAGS_HAS_FRAGS | XDP_FLAGS_XSK_UMEM))) {
+		if (xdp_buff_is_xsk_umem(xdp))
+			return NULL;
 		sinfo = xdp_get_shared_info_from_buff(xdp);
 		nr_frags = sinfo->nr_frags;
 	}
-- 
2.53.1

