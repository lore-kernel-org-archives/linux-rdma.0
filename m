Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985040;
	b=CTMh33WCtY8vh5bnKu/20+p86oN0TJ6OUrRdT++Z3Jnv96A32zLw+8j9pL96w1xFS6VZ
	 Ce4+N06sZ9ygXGxU0KcRpZPmV8HkXKV1PkdkLWjuzsadQx4m6EO34Da+L6UHAAtPg+zIr
	 PxQqh8/yXLH1nqyj6jcinYp57+rR8oAHetpJ981KIQLcl4+0I1YZ2qoTGh4hfnO2Ktw2p
	 UQ3TLQ89s+VuvdTCtHjgMpFdr78ZcFw5xygNmZqmJfZAnvls6JeChPaioid8a8tJrNUkP
	 RXdH0QGN7Vaos3QTcT5zDpmSPF0+f//vGSUfcarPcCuESAUTWVEsulwdw1IFXmsaB/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985040;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=8SytXgrO5TB+j84npRFtxhkv/DPz1PDPz85of2e/eZU=;
	b=X6vaK3jQnSiAG/0VvhxtMz8hq5rtNy9w6bCfvmOJIsd/K4Yr/wh16QiUcFnguslWNz3T
	 8MIJmFUAlBJ9rDKWnmII2kl2d7RVf69G3nRo3LuyVbBF7vCLD7Q6H9XMp0c8tlFM1RjwP
	 YB1vi1zGgNa2HA7TcvyWEz3xDhejnDQXqc+uY9WBotvlbZ2a8mL+mnDT6emaQ4rv5L/Hx
	 nFtssi+B++hTfONhKuYWoBj3mQvTCIASiCYv6VnEdYtD7vvGlADZhm6hWGW5q/E8yGwMy
	 PbZG1Sru408ziFzFEJwK/YTMVH9NozG7YJapkPplUzD2LfkV7dIz/VM8nD3xiccSS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=CUPp1Rux;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B773606A6A9;
	Fri, 11 Dec 2026 10:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B773606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=CUPp1Rux
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jm5ST6sLxz5vLx;
	Fri, 11 Dec 2026 11:30:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796985034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=8SytXgrO5TB+j84npRFtxhkv/DPz1PDPz85of2e/eZU=;
	b=CUPp1RuxcTGHs0+eqZ88xSy4RA7bR6vvgClO2bDwZBn+SL1BwEnOkbRDjIGD17z2/8WXcf
	qjfOGV/sko+VVGK3VtRa2JnLhHE/FHMefwvj3hHixBk2aiuf8GcRWBYJUWzlvCDkWKf2Ld
	kT5BHbJVTkhfzVBso/4dyNgYiBtV/arrvFZQVqfg6HwE4G0qp4/ywZBFrlWXtsEdAvaXIC
	yQ9O/+8ot32GrtaZmylU6t0PLb4eoXKQD7PC63Kcr/vyz/vwdXjtPz58DVzbvHZ7C8cTLn
	jWkmANFab2GUGP4GmcIFjVEKj8BjWFBASYl6AuCyCeb+U3pLMRfuh+d7qqk83w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: netdev@vger.kernel.org
Cc: saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	dtatulea@nvidia.com,
	cratiu@nvidia.com,
	joe@dama.to,
	acassen@corp.free.fr,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	linux-rdma@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
Date: Fri, 11 Dec 2026 11:30:28 +0100
Message-ID: <20261211103028.119482-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm5ST6sLxz5vLx

Without cache injection (DDIO/SDCI), the first accesses to a received
packet's headers and skb_shared_info are DRAM misses, and the
net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
them. This caps the packet rate of a queue.

In the linear striding RQ path a packet takes one stride and the device
fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
strides ahead is known without its CQE: prefetch its headers and page,
and the line its skb_shared_info will use if it has the length of the
current packet, as in bulk flows. That line matters when every packet
becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
4% without.

AMD Ryzen 9 9950X, ConnectX-5 Ex, one RX queue on a dedicated CPU,
MTU 1500, mean of 3 runs:

                                   before       after
  UDP 512B flood, pktgen         2.52 Mpps    3.44 Mpps   +36%
  TCP, 1 stream                  44.6 Gb/s    48.0 Gb/s    +8%
    NAPI CPU cycles/packet            1334          715   -46%
  XDP_DROP reading the packet,
    NAPI CPU cycles/packet             409          280   -32%
  XDP_TX, NAPI CPU cycles/packet       829          554   -33%

With the change, the XDP packet rates were limited by the sender, so
cycles per packet are compared.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Joe Damato <joe@dama.to>
Tested-by: Joe Damato <joe@dama.to>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v3:
- no code change; resent because v2 dropped off patchwork, rebased onto
  current net-next
- collected the Reviewed-by tags from Dragos and Joe and Joe's Tested-by
- results reported on v2 by others:
  - Dragos, ConnectX-8, single queue, IRQ and app on one core: TCP 1
    stream +18% (AMD EPYC 9825) / +16% (Grace, 64K pages), UDP floods
    +4-10%, XDP_DROP reading the packet +56-81%, XDP_TX +14-106%;
    XDP_DROP without touching the packet -6% / -10%, as expected. One
    TCP stream per queue: +16-20% up to 8 queues, fading to 0 at 24
    https://lore.kernel.org/netdev/20261125215233.3422038-1-dtatulea@nvidia.com/
  - Joe, ConnectX-7 at 200G, Xeon Gold 6548N with DDIO, 24 queues,
    XDP_TX L4 load balancer: -14% cycles/packet at 18 Mpps, -12% at line
    rate (36 Mpps) where RX buffer drops go from 2.29 Mpps to ~0.
    With clang, x86 prefetch() compiles to nothing under -mno-sse, so
    this patch only has an effect there with Martin Ankerl's fix:
    https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/
    https://lore.kernel.org/netdev/axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com/
v2: https://lore.kernel.org/netdev/20261104195241.1883539-1-antonio@mandelbit.com/
- prefetch the packet MLX5E_RX_PREFETCH_DIST strides ahead instead of
  looking at the CQE ahead (Alexei); no CQE peek, RQ state bit or wq.h
  helper any more, and it also works with CQE compression (with it on:
  UDP floods +26%, TCP +6%, where v1 did nothing)
- also prefetch the skb_shared_info line, guessing the length from the
  current packet: without it, TCP inside a VPN tunnel (one skb per
  record) gained 4% instead of 34%
- XDP numbers added; XDP_DROP without touching the packet is unchanged,
  and the XDP packet rates were capped by the sender (12-16 Mpps), so
  cycles per packet are quoted
v1: https://lore.kernel.org/netdev/20261103235823.536706-1-antonio@openvpn.net/

Notes:
- Distance: with v1, 4, 6 and 8 were within 3% of each other.
- The prefetches are issued before the stride ahead is synced for the
  CPU; if the device hasn't written it yet (low rate), they are wasted.
- No prefetch for the first 4 strides of a WQE.
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 3f6b11da486b..1b5118d15218 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2099,6 +2099,36 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 	return skb;
 }
 
+#define MLX5E_RX_PREFETCH_DIST	4
+
+/* A packet that fits the MTU takes one stride of a linear MPWQE, and the
+ * device fills the strides in order: prefetch the packet
+ * MLX5E_RX_PREFETCH_DIST strides ahead, and the line its skb_shared_info
+ * will use if it has the length of the current one, as in a bulk flow.
+ */
+static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
+					struct mlx5e_mpw_info *wi,
+					u32 head_offset, u32 page_idx,
+					u16 cqe_bcnt)
+{
+	struct mlx5e_frag_page *frag_page;
+	void *va;
+
+	head_offset += MLX5E_RX_PREFETCH_DIST << rq->mpwqe.log_stride_sz;
+	page_idx += head_offset >> rq->mpwqe.page_shift;
+	if (page_idx >= rq->mpwqe.pages_per_wqe)
+		return;
+
+	head_offset &= (1 << rq->mpwqe.page_shift) - 1;
+	frag_page = &wi->alloc_units.frag_pages[page_idx];
+	va = netmem_address(frag_page->netmem) + head_offset;
+	prefetch(netmem_to_page(frag_page->netmem));
+	net_prefetch(va + rq->buff.headroom);
+	/* with XDP the packet may not become an skb */
+	if (!rcu_access_pointer(rq->xdp_prog))
+		prefetchw(va + SKB_DATA_ALIGN(rq->buff.headroom + cqe_bcnt));
+}
+
 static struct sk_buff *
 mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 				struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
@@ -2119,6 +2149,8 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 		return NULL;
 	}
 
+	mlx5e_mpwrq_linear_prefetch(rq, wi, head_offset, page_idx, cqe_bcnt);
+
 	va             = netmem_address(frag_page->netmem) + head_offset;
 	data           = va + rx_headroom;
 	frag_size      = MLX5_SKB_FRAG_SZ(rx_headroom + cqe_bcnt);
-- 
2.56.1

