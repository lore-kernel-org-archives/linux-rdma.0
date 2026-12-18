Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601198;
	b=QOjrS9DavoRiARPRbCNqhhYntqNkeotuLkwNUjqYLWUqwy7hX15Q32gLG0LSPhjoQnrh
	 JGXs13WysTUTLho8p65WNmLCZrOfggUL/m3be0pErE3cljOZEXfT+HxXMO08Cc51yfD+y
	 VkqhxckuysnTKFXLJkw2Qc1iLMfBOJeNnaYR8SkBzb5TI5OAEuNecJtdwFk+WkxZygiiE
	 fUmIPB7C8euIYXvxdz59X7I0ETO7Gt2vDtQ8zPOjFwhAhhQ1G5BxhGBHpLRfvI8xgP3R3
	 E/1AfCVQXhOmPmbxY8T+PBbaCKSB7PJN0chiSANdAMS1pxwl2LcvMmYMsxPFaW/j/Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vqwLaQeCfIYaAObkkXTqSs2zApsBIwjF7C/kAXKzFhc=;
	b=rlV8gQjRUInk0Ya7XO5/AqQy7vuMjM3/NlYsPieF5+zvvgQw/Jc5iRFtHZk0/rG03Gal
	 4RLCLxYDR7tJYJ0VftcLrfAyfDuMKy/vltjXiwO+CcOOsxclkMzw1dn2xj1Du3Ok8VLhn
	 iTIre+Jfsi72LsESJRaPQTtMxdLfPIv+wOIrpPPU8tZZ6HOMKwXYOjWPgNp810mEYKduE
	 nt91CQ0Q+GiXbtvxe+mSM1LDDPamKsY7PKmUE6On47CgG66kd1IUSRNwnEk1jqNJVKWJb
	 RkMH0FSIRmcIAKVJrE9qkPw4jZg/2LJf3iQPq2Xgyy1v362GG3XmN2KqCR6P0xunHhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSMDf3LP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D81606A334;
	Fri, 18 Dec 2026 13:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSMDf3LP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2DA1F000DD;
	Fri, 18 Dec 2026 13:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601198;
	bh=vqwLaQeCfIYaAObkkXTqSs2zApsBIwjF7C/kAXKzFhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HSMDf3LPik99srftWVu22sklG6inK65c3FclGM2tXuMA5NQYLzXu7Gwu0ARZLVVpN
	 iiiPv7N0BEHXUnDBdKnOJmEl5VUG7ZxefCl3aS4+JGsz/6dUexs5By4JcRmqkM/ITQ
	 7E5RL0YYSzZKs0iNJLtcvYTqZ3kdCLhYWG+8UeKbYo2hBVfXV/AUDGjqfsjBkZ69io
	 EFBk64CTUl7iuCke1aVmKNFXc9F2KxKp/rI7FRXxTfdP3GQVnnI1QLCZVds/LAU3VI
	 FuMCada6fYT/Ty7V1c6X19I4gpFt+spDDHr3cg/zOI9CRskl/SMcb6+GtTYqc10q6+
	 UjrEg25ov0b2w==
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
Subject: [PATCH net-next v3 01/15] xdp: Read AF_XDP provider buffers through the socket
Date: Fri, 18 Dec 2026 14:38:26 +0100
Message-ID: <20261218133846.1145413-2-bjorn@kernel.org>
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

The address helpers give NULL for net_iovs, so XDP cannot read them.
The AF_XDP provider later in this series backs net_iovs with UMEM
chunks that XDP must read. As for io_uring zcrx, these are user pages
pinned with GUP, whose struct page fields mm owns, so they cannot be
page_pool pages.

Let XDP read them in the UMEM mapping of their socket, as classic zero
copy reads UMEM through the buffer pool. Add xdp_netmem_address() and
xdp_frag_address() for drivers and the BPF helpers. They find the
mapping through the owner of an AF_XDP net_iov, and give NULL for
other net_iovs.

Memory providers get no generic way to expose their memory to XDP. For
the core and the stack, net_iovs stay unreadable, so other readers get
NULL and fail closed. Such buffers must never become skb frags or
xdp_frames.

Providers still block native XDP and need header split until the next
patch.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Keep the XDP view of the UMEM in the AF_XDP provider, found through
  the type and owner of a net_iov, and leave struct net_iov_area as
  upstream has it (Mina). Rename from "xdp: Let memory providers
  expose net_iovs to XDP".
- The comment of xdp_net_iov_address() says that XDP never sees other
  net_iovs, as native XDP does not run next to their providers, rather
  than that XDP fails closed on them (Sashiko).

 MAINTAINERS          |  1 +
 include/net/netmem.h |  6 +++++-
 include/net/xdp.h    | 49 +++++++++++++++++++++++++++++++++++++++++---
 include/net/xsk_mp.h | 20 ++++++++++++++++++
 net/core/filter.c    |  8 ++++----
 5 files changed, 76 insertions(+), 8 deletions(-)
 create mode 100644 include/net/xsk_mp.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3986ebbba863..198a53578769 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30635,6 +30635,7 @@ F:	Documentation/networking/af_xdp.rst
 F:	include/net/netns/xdp.h
 F:	include/net/xdp_sock*
 F:	include/net/xsk_buff_pool.h
+F:	include/net/xsk_mp.h
 F:	include/uapi/linux/if_xdp.h
 F:	include/uapi/linux/xdp_diag.h
 F:	net/xdp/
diff --git a/include/net/netmem.h b/include/net/netmem.h
index fb693bc1702a..2cdfdd8fd6e6 100644
--- a/include/net/netmem.h
+++ b/include/net/netmem.h
@@ -68,6 +68,7 @@ DECLARE_STATIC_KEY_FALSE(page_pool_mem_providers);
 enum net_iov_type {
 	NET_IOV_DMABUF,
 	NET_IOV_IOURING,
+	NET_IOV_XSK,
 };
 
 /* A memory descriptor representing abstract networking I/O vectors.
@@ -81,7 +82,10 @@ enum net_iov_type {
  * CPU-readable or unreadable. New code must not assume net_iov implies
  * unreadable memory (check readability via netmem_address() or
  * skb_frags_readable() instead) and should, as much as possible, generalize
- * existing limitations to match the design principles.
+ * existing limitations to match the design principles. AF_XDP memory provider
+ * net_iovs (%NET_IOV_XSK) back UMEM chunks and are unreadable for the core and
+ * the stack as well. XDP reads the UMEM through its socket, see
+ * xdp_netmem_address().
  *
  * @pp_magic:	pp field, similar to the one in struct page/struct
  *		netmem_desc.
diff --git a/include/net/xdp.h b/include/net/xdp.h
index d0269a995b16..e2841b40fbe5 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -12,6 +12,7 @@
 #include <linux/skbuff.h> /* skb_shared_info */
 
 #include <net/page_pool/types.h>
+#include <net/xsk_mp.h>
 
 /**
  * DOC: XDP RX-queue information
@@ -80,9 +81,10 @@ enum xdp_buff_flags {
 	XDP_FLAGS_FRAGS_PF_MEMALLOC	= BIT(1), /* xdp paged memory is under
 						   * pressure
 						   */
-	/* frags have unreadable mem, this can't be true for real XDP packets,
-	 * but drivers may use XDP helpers to construct Rx pkt state even when
-	 * XDP program is not attached.
+	/* frags have memory that the stack cannot read, as every net_iov
+	 * has. XDP reads the frags of an AF_XDP memory provider through its
+	 * socket, see xdp_netmem_address(). Drivers may use XDP helpers to
+	 * construct Rx pkt state even when XDP program is not attached.
 	 */
 	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
 	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
@@ -174,6 +176,47 @@ xdp_init_buff(struct xdp_buff *xdp, u32 frame_sz, struct xdp_rxq_info *rxq)
 #endif
 }
 
+/* XDP reads the net_iovs of an AF_XDP memory provider in the UMEM mapping
+ * of its socket, as classic zero copy reads UMEM through the buffer pool.
+ * XDP code may read and write such a net_iov only through these helpers;
+ * it must not become an skb frag or an xdp_frame. For the core and the
+ * stack every net_iov stays unreadable: netmem_address() and
+ * skb_frag_address() give NULL for it. Other net_iovs give NULL here too,
+ * but XDP never sees them, as native XDP does not run next to their
+ * providers.
+ */
+static __always_inline void *xdp_net_iov_address(const struct net_iov *niov)
+{
+	const struct xsk_mp_area *xa;
+
+	if (niov->type != NET_IOV_XSK)
+		return NULL;
+	xa = container_of(net_iov_owner(niov), struct xsk_mp_area, area);
+	return xa->vaddr + ((unsigned long)net_iov_idx(niov) << xa->shift);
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
diff --git a/include/net/xsk_mp.h b/include/net/xsk_mp.h
new file mode 100644
index 000000000000..0270545a3ba4
--- /dev/null
+++ b/include/net/xsk_mp.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* AF_XDP memory provider, see net/xdp/xsk_mp.c */
+
+#ifndef _NET_XSK_MP_H
+#define _NET_XSK_MP_H
+
+#include <net/netmem.h>
+
+/* The provider owns its %NET_IOV_XSK net_iovs through @area. XDP reads
+ * net_iov i at @vaddr + (i << @shift) in the UMEM mapping of the socket,
+ * @vsize bytes in all.
+ */
+struct xsk_mp_area {
+	struct net_iov_area area;
+	void *vaddr;
+	size_t vsize;
+	unsigned int shift;
+};
+
+#endif /* _NET_XSK_MP_H */
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..c90cd1a5f2f7 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4320,7 +4320,7 @@ void bpf_xdp_copy_buf(struct xdp_buff *xdp, unsigned long off,
 			break;
 
 		ptr_off += ptr_len;
-		ptr_buf = skb_frag_address(next_frag);
+		ptr_buf = xdp_frag_address(next_frag);
 		ptr_len = skb_frag_size(next_frag);
 		next_frag++;
 	}
@@ -4348,7 +4348,7 @@ void *bpf_xdp_pointer(struct xdp_buff *xdp, u32 offset, u32 len)
 		u32 frag_size = skb_frag_size(&sinfo->frags[i]);
 
 		if  (offset < frag_size) {
-			addr = skb_frag_address(&sinfo->frags[i]);
+			addr = xdp_frag_address(&sinfo->frags[i]);
 			size = frag_size;
 			break;
 		}
@@ -4439,7 +4439,7 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
 	if (unlikely(offset > tailroom))
 		return -EINVAL;
 
-	memset(skb_frag_address(frag) + skb_frag_size(frag), 0, offset);
+	memset(xdp_frag_address(frag) + skb_frag_size(frag), 0, offset);
 	skb_frag_size_add(frag, offset);
 	sinfo->xdp_frags_size += offset;
 	if (rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL)
@@ -12855,7 +12855,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		skb_frag_t *frag = &sinfo->frags[i];
 		u32 shrink = min_t(u32, delta, skb_frag_size(frag));
 
-		memcpy(xdp->data_end, skb_frag_address(frag), shrink);
+		memcpy(xdp->data_end, xdp_frag_address(frag), shrink);
 
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
-- 
2.53.1

