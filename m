Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401776;
	b=PeCV5UQhRhTvweCwQrELPrnYS6dt10iLTGzHgRx4uMXs2dGn1NEnXz/4SKqN/cNMOVy1
	 NaXLzcPThFLFI8OWX43SL6ZhIv6f7vGHD8sNvBel45ll1FChdwh0Zk2E7So2d3uEai2oB
	 D+qNSVvmyZqD1iu8TupHYU+zsewqMpcmG3tSpgLCR9s9b1Hm/ZAf6JiLXsqUCJWawP3ka
	 yswKFZyXz/usN+cdmKLb3EhVHccef/+YuUv1bcH+TvNNsaYecEKhL52udDnlF2x1r+ria
	 WQK0dD10JN9XFcD3P+etp77VbLQEi476XcIaLH93lU6y3aV6XnGzm04PuYDpCIt5xLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jMyhD6XxBo1ogEwgTn0DWzUGivIVUcMkMKcpymF79Co=;
	b=2tpF1H+RYB+cXqt7USbhSEInICY1gGPExrV+69orEvXDARJToNjsuF5kSGCn/9MDeIya
	 6D0k8+zoZeFUdGKkbTQpOEQGRyhw9GyRKTNaZCdkDjcuiEwqrEcy5eq0kiD8XgV8CJYC0
	 cAaNDa4tOUgyoWsinTpt3yTxSHEDUG5SKZjmBUvUkgm85H+y/b58Gns6ler7dT09eMIYx
	 0SiTlfsannrQb1oG2nhrpAkYd+sT/KCUYtOkP9g777GHfAtRg6fGNdTf/uD19AIccwp+i
	 ua5+/2i4sZQonVMk255lkGKQL6vRUh0gxIoTOh8x1Y5kAFRxpe11MY8+Qlkd+TDyRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGMMNljG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CEB606A322;
	Fri,  4 Dec 2026 16:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGMMNljG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F9E1F000CE;
	Fri,  4 Dec 2026 16:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401776;
	bh=jMyhD6XxBo1ogEwgTn0DWzUGivIVUcMkMKcpymF79Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RGMMNljGLbLTvhqh8A81+8ZtfXykIcWTkqSmNwC2XZTVvvbX2Ga7Zv5DOfBSXvk2H
	 sQo/sO84B7YCRImRrI3rY0/RFNZEXQP+Kky6uhcpDsWyRayFL39+GFfq5NjEWCRHqU
	 MpJhVcp6049uboJBtZrZxrDRHS6PQLOwhLikUeixAzrJLTtU7d0q/Gbkyj0N0PK8DH
	 4wFQiDQLy/Jq2OspkEDkXbgiyX6XQhXLcESc1NT3u00mk0UU/8mYfDh0YNosKspukU
	 oY/rWke119PfYZ+s6ZyqmGs5zPCjbsNZZtBmbV8adDX9fgu1ACD8sk8T+2pGQe1Kho
	 trnohXGf4GXIA==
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
Subject: [PATCH net-next v2 13/15] net/mlx5e: Test for XDP-only pages per RQ
Date: Fri,  4 Dec 2026 17:27:18 +0100
Message-ID: <20261204162723.755897-14-bjorn@kernel.org>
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

Before this patch, the linear striding RQ handler tested every page
for a net_iov, to skip the prefetches of XDP-only pages and to release
them after their last stride. RQs of system pages never get a net_iov,
yet the test, and the values it keeps live across the program call,
cost native XDP 7 instructions per packet on every RQ.

An RQ gets an XDP-only provider only through a queue restart, which
allocates new RQs, so whether an RQ receives into net_iovs is fixed
when its page pool is created. Make the choice once per RQ. Build the
linear handler in two variants and give an RQ the XDP-only one when
its pool has such a provider. RQs of system pages then run the code
they ran before XDP-only providers existed, and provider RQs skip the
test as well.

Binding or unbinding a provider restarts the queue and so picks the
handler again. Swapping the program keeps the RQs, and a provider
needs a program throughout.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---

Notes (v2changes):
    Changes in v2:
    - New in v2.

 drivers/net/ethernet/mellanox/mlx5/core/en.h  |  1 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  2 +
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 54 ++++++++++++++++---
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
index 657a7d59c845..05d2216ab981 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -618,6 +618,7 @@ typedef void (*mlx5e_fp_dealloc_wqe)(struct mlx5e_rq*, u16);
 typedef void (*mlx5e_fp_shampo_dealloc_hd)(struct mlx5e_rq*, u16, u16, bool);
 
 int mlx5e_rq_set_handlers(struct mlx5e_rq *rq, struct mlx5e_params *params, bool xsk);
+void mlx5e_rq_set_xdp_only(struct mlx5e_rq *rq);
 void mlx5e_rq_set_trap_handlers(struct mlx5e_rq *rq, struct mlx5e_params *params);
 
 enum mlx5e_rq_flag {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 74a2ae37a587..8fdd78f74f38 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -1050,6 +1050,8 @@ static int mlx5e_alloc_rq(struct mlx5e_params *params,
 							 MEM_TYPE_PAGE_POOL, rq->page_pool);
 			if (err)
 				goto err_destroy_page_pool;
+			if (rq->xdp_rxq.xdp_only_area)
+				mlx5e_rq_set_xdp_only(rq);
 		}
 	}
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index a93eefa581c0..3845c71c5680 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -70,6 +70,11 @@ static struct sk_buff *
 mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 				   struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
 				   u32 page_idx);
+static struct sk_buff *
+mlx5e_skb_from_cqe_mpwrq_linear_xo(struct mlx5e_rq *rq,
+				   struct mlx5e_mpw_info *wi,
+				   struct mlx5_cqe64 *cqe, u16 cqe_bcnt,
+				   u32 head_offset, u32 page_idx);
 static void mlx5e_handle_rx_cqe(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
 static void mlx5e_handle_rx_cqe_mpwrq(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
 static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
@@ -2094,10 +2099,17 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 	return skb;
 }
 
-static struct sk_buff *
-mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
-				struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
-				u32 page_idx)
+/* An RQ of an XDP-only memory provider has only its net_iovs, see
+ * mlx5e_rq_set_xdp_only(). A constant @xdp_only keeps the test out of RQs
+ * of system pages.
+ */
+/* Inlined into each handler below, so xdp_only is a compile-time constant */
+static __always_inline struct sk_buff *
+__mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq,
+				  struct mlx5e_mpw_info *wi,
+				  struct mlx5_cqe64 *cqe, u16 cqe_bcnt,
+				  u32 head_offset, u32 page_idx,
+				  const bool xdp_only)
 {
 	struct mlx5e_frag_page *frag_page = &wi->alloc_units.frag_pages[page_idx];
 	u16 rx_headroom = rq->buff.headroom;
@@ -2107,7 +2119,6 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 	void *va, *data;
 	dma_addr_t addr;
 	u32 frag_size;
-	bool xdp_only;
 
 	/* Check packet size. Note LRO doesn't use linear SKB */
 	if (unlikely(cqe_bcnt > rq->hw_mtu)) {
@@ -2125,7 +2136,6 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 	/* The kernel reads an XDP-only head only if the program does, and a
 	 * prefetch may cost a page walk
 	 */
-	xdp_only = netmem_is_net_iov(frag_page->netmem);
 	if (!xdp_only)
 		net_prefetch(data);
 
@@ -2171,6 +2181,35 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 	return skb;
 }
 
+static struct sk_buff *
+mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
+				struct mlx5_cqe64 *cqe, u16 cqe_bcnt,
+				u32 head_offset, u32 page_idx)
+{
+	return __mlx5e_skb_from_cqe_mpwrq_linear(rq, wi, cqe, cqe_bcnt,
+						 head_offset, page_idx, false);
+}
+
+static struct sk_buff *
+mlx5e_skb_from_cqe_mpwrq_linear_xo(struct mlx5e_rq *rq,
+				   struct mlx5e_mpw_info *wi,
+				   struct mlx5_cqe64 *cqe, u16 cqe_bcnt,
+				   u32 head_offset, u32 page_idx)
+{
+	return __mlx5e_skb_from_cqe_mpwrq_linear(rq, wi, cqe, cqe_bcnt,
+						 head_offset, page_idx, true);
+}
+
+/* An XDP-only memory provider backs the page pool of @rq, which then
+ * receives into its net_iovs only
+ */
+void mlx5e_rq_set_xdp_only(struct mlx5e_rq *rq)
+{
+	if (rq->mpwqe.skb_from_cqe_mpwrq == mlx5e_skb_from_cqe_mpwrq_linear)
+		rq->mpwqe.skb_from_cqe_mpwrq =
+			mlx5e_skb_from_cqe_mpwrq_linear_xo;
+}
+
 static struct sk_buff *
 mlx5e_skb_from_cqe_shampo(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 			  struct mlx5_cqe64 *cqe, u16 header_index)
@@ -2398,10 +2437,11 @@ static void mlx5e_handle_rx_cqe_mpwrq(struct mlx5e_rq *rq, struct mlx5_cqe64 *cq
 
 	cqe_bcnt = mpwrq_get_cqe_byte_cnt(cqe);
 
-	skb = INDIRECT_CALL_3(rq->mpwqe.skb_from_cqe_mpwrq,
+	skb = INDIRECT_CALL_4(rq->mpwqe.skb_from_cqe_mpwrq,
 			      mlx5e_skb_from_cqe_mpwrq_linear,
 			      mlx5e_skb_from_cqe_mpwrq_nonlinear,
 			      mlx5e_xsk_skb_from_cqe_mpwrq_linear,
+			      mlx5e_skb_from_cqe_mpwrq_linear_xo,
 			      rq, wi, cqe, cqe_bcnt, head_offset,
 			      page_idx);
 	if (!skb)
-- 
2.56.1

