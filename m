Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401669;
	b=NDUiebZXwMaS4BaDUKyyVbojguGVIypaIgkNXclYb4s87XTo3R2mAqc2goYo66Ow5gCH
	 jOoJJqpZZNi3uCfKZXBukjXBlZCx47zF+O5+pec+gbGc/czfF/y9WnVuRVbGrHAK9mTbR
	 0Mduks25r6+GQYMkaDPSEiM8WUWCzJd+dd1V10OGLZTtOp0oeE+LKhrbePpWng4xE5liM
	 JUdMsubzdOf7AsK3+6ZYL9IiO9Ql3msScQ9VkMH4xYJFUpMHWkZ1XVao4e+xy1GxZYcst
	 bpi4v3pKNTC1EAsbb4myE57Jmc4e/Cg2qGCZGlDD72lFSOYhprS1pmA1DSZj1PvlU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B90dl92Q6oxlQ8EoAjvaPv119jXUayFy3mIScaSSNko=;
	b=U6W5zZ47YlprrpZvhygBFe38m/Tpra4kVZrewUUtsQnFGpTq4lUoQkCja7XMs3strWP6
	 4fviuvLV/yNDXj8fDyOH7++LqAlWCk8JdIp585z/CnWpgtEozzhQ1efmjeAJpPh9C21hv
	 gPcLoRn7hIpJ/sUEIHGlFBjHgSzWtSLO3dwak5pbBtdos9w4HTHQ933XGUWZsBWvuZUqS
	 rewKtn5JRoh8sUZ9P/yum/ZF7PCEm/KiQOk0hrSfAmg0Z+1+9Vvx/RKfJPsZTBqYySXbM
	 uV8vLlqBYTm+in5ES/SEK7Au8pwKHfpCTh3Tq2ilx6Pch+NB43iiCHPqIwV82M7VYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRIQ3tgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2233606A330;
	Fri,  4 Dec 2026 16:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRIQ3tgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3491F0092C;
	Fri,  4 Dec 2026 16:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401669;
	bh=B90dl92Q6oxlQ8EoAjvaPv119jXUayFy3mIScaSSNko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRIQ3tgWrI1g0qG/6SbsAI7Gnq4RtsoIzGx5ZGcGRF/o8Bhgq/lpfUA1IiJdA21jc
	 o43NJI49M5VF5A7TC9p/VMVn3POr5mmsPyvcRILOlE5GGe6pkzRav0oF1Y2pkaw5OF
	 D9MCnrmjPk4NZx6fFG5X25Jk5noTHEFV9qOaW3tcN/pe0+papY3TPElTxuwfgFwKo/
	 bqXmemq+45gL8bRI/53aFmhJmFbiUGfOlLXcicgaoJHZfSHtmge0Lb2psaYhibAwNz
	 xDgKInM873Fai6KDdQKfKa44bGZ/mT5ZBTEKfXeqwcmpdVjiAtJ4sEyceUmULTwE27
	 j8XciwNQhp2RQ==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v2 01/15] xdp: Let memory providers expose net_iovs to XDP
Date: Fri,  4 Dec 2026 17:27:06 +0100
Message-ID: <20261204162723.755897-2-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204162723.755897-1-bjorn@kernel.org>
References: <20261204162723.755897-1-bjorn@kernel.org>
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

Currently, the address helpers give NULL for net_iovs, so XDP cannot
read them. The AF_XDP provider later in this series backs net_iovs
with UMEM chunks that XDP must read. As for io_uring zcrx, these are
user pages pinned with GUP, whose struct page fields mm owns, so they
cannot be page_pool pages.

Let a net_iov area offer an XDP view, an address per net_iov that XDP
may read and write. Add xdp_netmem_address() and xdp_frag_address()
for drivers and the BPF helpers. They give NULL for a net_iov without
a view.

The stack still treats every net_iov as unreadable, so other readers
get NULL and fail closed. Such buffers must never become skb frags or
xdp_frames.

Providers still block native XDP and need header split until the next
patch adds MP_XDP_ONLY.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---

Notes (v2changes):
    Changes in v2:
    - Rename from "xdp: Let memory providers offer XDP a view of their
      net_iovs".
    - Name the provider by what it does, AF_XDP with explicit chunk
      return, and say that MP_XDP_ONLY comes with the next patch.
    - Bring the comment on unreadable XDP frags up to date, as XDP reads
      such frags through the view of their provider (Sashiko).

 include/net/netmem.h |  8 ++++++++
 include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
 net/core/filter.c    |  8 ++++----
 3 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/include/net/netmem.h b/include/net/netmem.h
index fb693bc1702a..4cf4ee1cd55d 100644
--- a/include/net/netmem.h
+++ b/include/net/netmem.h
@@ -104,6 +104,14 @@ struct net_iov_area {
 	/* Array of net_iovs for this area. */
 	struct net_iov *niovs;
 	size_t num_niovs;
+	/* XDP view, see xdp_netmem_address(): XDP may read and write net_iov i
+	 * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL if the
+	 * provider offers none. The core and the stack take every net_iov as
+	 * unreadable either way.
+	 */
+	void *xdp_vaddr;
+	size_t xdp_vsize;
+	unsigned int xdp_shift;
 };
 
 static inline struct net_iov_area *net_iov_owner(const struct net_iov *niov)
diff --git a/include/net/xdp.h b/include/net/xdp.h
index 052402766988..da4bb98fceeb 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -80,9 +80,10 @@ enum xdp_buff_flags {
 	XDP_FLAGS_FRAGS_PF_MEMALLOC	= BIT(1), /* xdp paged memory is under
 						   * pressure
 						   */
-	/* frags have unreadable mem, this can't be true for real XDP packets,
-	 * but drivers may use XDP helpers to construct Rx pkt state even when
-	 * XDP program is not attached.
+	/* frags have memory that the stack cannot read, as every net_iov
+	 * has. XDP reads such frags only through the XDP view of their
+	 * provider, see xdp_netmem_address(). Drivers may use XDP helpers to
+	 * construct Rx pkt state even when XDP program is not attached.
 	 */
 	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
 	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
@@ -175,6 +176,46 @@ xdp_init_buff(struct xdp_buff *xdp, u32 frame_sz, struct xdp_rxq_info *rxq)
 #endif
 }
 
+/* XDP view of net_iovs: a memory provider may give XDP an address for its
+ * net_iovs, see &net_iov_area.xdp_vaddr. XDP code may read and write a
+ * net_iov only through these helpers, and only if its provider offers a
+ * view; such buffers must not become skb frags or xdp_frames. For the core
+ * and the stack every net_iov stays unreadable: netmem_address() and
+ * skb_frag_address() give NULL for it. A net_iov without a view gives NULL
+ * here too, so a reader that does not use these helpers fails closed.
+ */
+static __always_inline void *xdp_net_iov_address(const struct net_iov *niov)
+{
+	const struct net_iov_area *area = net_iov_owner(niov);
+
+	if (!area->xdp_vaddr)
+		return NULL;
+	return area->xdp_vaddr +
+	       ((unsigned long)net_iov_idx(niov) << area->xdp_shift);
+}
+
+/* Address of @netmem, which a driver uses as the head of an XDP buffer */
+static __always_inline void *xdp_netmem_address(netmem_ref netmem)
+{
+	if (netmem_is_net_iov(netmem))
+		return xdp_net_iov_address(netmem_to_net_iov(netmem));
+	return __netmem_address(netmem);
+}
+
+/* Address of the bytes of @frag of an XDP buffer */
+static __always_inline void *xdp_frag_address(const skb_frag_t *frag)
+{
+	netmem_ref netmem = skb_frag_netmem(frag);
+	void *addr;
+
+	/* Only a net_iov can lack an address */
+	if (!netmem_is_net_iov(netmem))
+		return __netmem_address(netmem) + skb_frag_off(frag);
+
+	addr = xdp_net_iov_address(netmem_to_net_iov(netmem));
+	return addr ? addr + skb_frag_off(frag) : NULL;
+}
+
 static __always_inline void
 xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 		 int headroom, int data_len, const bool meta_valid)
diff --git a/net/core/filter.c b/net/core/filter.c
index 1ebc2fab7211..90e4bf78c689 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4311,7 +4311,7 @@ void bpf_xdp_copy_buf(struct xdp_buff *xdp, unsigned long off,
 			break;
 
 		ptr_off += ptr_len;
-		ptr_buf = skb_frag_address(next_frag);
+		ptr_buf = xdp_frag_address(next_frag);
 		ptr_len = skb_frag_size(next_frag);
 		next_frag++;
 	}
@@ -4339,7 +4339,7 @@ void *bpf_xdp_pointer(struct xdp_buff *xdp, u32 offset, u32 len)
 		u32 frag_size = skb_frag_size(&sinfo->frags[i]);
 
 		if  (offset < frag_size) {
-			addr = skb_frag_address(&sinfo->frags[i]);
+			addr = xdp_frag_address(&sinfo->frags[i]);
 			size = frag_size;
 			break;
 		}
@@ -4430,7 +4430,7 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
 	if (unlikely(offset > tailroom))
 		return -EINVAL;
 
-	memset(skb_frag_address(frag) + skb_frag_size(frag), 0, offset);
+	memset(xdp_frag_address(frag) + skb_frag_size(frag), 0, offset);
 	skb_frag_size_add(frag, offset);
 	sinfo->xdp_frags_size += offset;
 	if (rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL)
@@ -12846,7 +12846,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		skb_frag_t *frag = &sinfo->frags[i];
 		u32 shrink = min_t(u32, delta, skb_frag_size(frag));
 
-		memcpy(xdp->data_end, skb_frag_address(frag), shrink);
+		memcpy(xdp->data_end, xdp_frag_address(frag), shrink);
 
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
-- 
2.56.1

