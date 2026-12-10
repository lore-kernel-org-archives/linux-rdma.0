Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930915;
	b=f5PH/ZNT3BrXlUT8bQ5JrW1fG/3zoQY/0P0Up4yvKEt5Xhz/j3j5Tr7vYOwJhYIj8Ubv
	 6c1B4a0ldjo39svM8IxNHweiyxAlMYmN0T69Do2soALmK2ehpHQ/luJ6q5PXvg54isObB
	 nRgsalzMSBUZPf9bN4S+40jRsxpPneI33h5bGGpgpDitg8xk6zc/3hQdbsZs/cc00zehx
	 RJ6GG6k4u3RycDSAXC2/eKIugzg8EeJoQl5gig6R4uTRPs/YI7iH14cPkwjWI+avWo+Dx
	 +945mdNlv7HAEAz2382AUn2R5NHiRILG6iqbPwyM9DSfv+n6XcXKJmeiiXdUwLN2CaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dSET01vMWsa/NYeKC5UFRVoQv7jNKQWQWk2wYvdCLzA=;
	b=VaUcJ0Qf/VfaVM3nNqfOiOZgTBrNyr06Vw1yAodtsYQ4KrdnzYSV86vvRzEgrJvPrsMI
	 tX1c2U3NpVG5fJVoeDpVVi7u1BghwBCsbxxHHShJP5gXLVuu7hFGnNXUy9YQdoYZ6XpAg
	 hy7A9M31oucXGHD4336Jh3r4375HuMIevLVTMXA7oQ4c37P7DfukYgE1zj4qyJbjvxbxN
	 Q4dhUI8vzPGGzOrEM6baYcn2jdWROif799vkr3YjkHv0sAQ/ZhhLsot3zN0XkmOLjr84g
	 47I08dnUEI5clEm8zrCCiUg/omcs37p40OVrYZRIqnjupneYb59powz+6uUB/stdH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElCweTh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE56C606A31D;
	Thu, 10 Dec 2026 19:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElCweTh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B691F0092B;
	Thu, 10 Dec 2026 19:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930915;
	bh=dSET01vMWsa/NYeKC5UFRVoQv7jNKQWQWk2wYvdCLzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElCweTh5fEM5AJrRCQjBjiNLvPccIRzmtdeCWu0MsI31XXcPLkOPfS4Cy8521e4ps
	 KhYt3z3NJflEhpQBO+t/a62eWSb4bQYix3V70SYbTAvkWgP6WIWdEPrDKTbUItpJx8
	 ZcvCqKhEKlvf2EzuyFnAeJI+mVwfLBO4SzwrkOOPHq9jWSyJg9GorsYi43woZkZZOl
	 /OAtmotpFV/+JYtUo8m8lFG+Sog8ndhMSyP6broYXsuw22HnX1AGZ1lQu0aYXLX/N4
	 FlBZGaxYwsLI9IaHIrE1207Z1TMsKZwTqo4GtmWWfFiM20qp+/WM/fz6fqTiG3x6Il
	 DbrosPyu//98w==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net 1/2] net/mlx5e: RX, Count frags freed by XDP on every path for striding RQ
Date: Thu, 10 Dec 2026 20:27:41 +0100
Message-ID: <20261210192746.3190572-2-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
References: <20261210192746.3190572-1-bjorn@kernel.org>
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

An XDP program frees frags of a multi-buffer packet with
bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and each freed frag puts
one reference of its page. The striding RQ counts the frags of a
packet only when XDP transmits, redirects or passes it with frags
left, and drains the rest of each page's bias at WQE release. If the
program then drops the packet, if its transmit or redirect fails, or
if it frees every frag and passes the packet, the release drains one
reference too many, and the page never returns to its pool:

  WARNING: include/net/page_pool/helpers.h:305 at mlx5e_free_rx_mpwqe+0x1a4/0x1b0
   mlx5e_dealloc_rx_mpwqe+0x32/0x60
   mlx5e_free_rx_descs+0xeb/0x1a0
   mlx5e_close_queues+0xcb/0x300

Count every frag of such a packet, and when the packet goes nowhere,
put the frags it still holds, as XDP_TX would. Do the same when
building its skb fails. Drops that free no frag stay as they are.

Found by an AI code review agent, in its review of another series. On
ConnectX-7 at MTU 5000, programs that pulled 100-byte packets into the
linear part and passed or dropped them, or cut 4500-byte packets to 64
bytes and dropped them, warned 7 to 100 times per 100 packets at the
next channel close. With this patch, none, also at 5000 packets/s, and
plain XDP_PASS, XDP_DROP and XDP_TX work as before.

Fixes: f52ac7028bec ("net/mlx5e: RX, Add XDP multi-buffer support in Striding RQ")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 3f6b11da486b..d3489e7beaa9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1911,6 +1911,20 @@ mlx5e_shampo_fill_skb_data(struct sk_buff *skb, struct mlx5e_rq *rq,
 	} while (data_bcnt);
 }
 
+static void mlx5e_mpwrq_drop_frags(struct xdp_buff *xdp,
+				   struct mlx5e_frag_page *head_page,
+				   struct mlx5e_frag_page *end)
+{
+	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
+	struct mlx5e_frag_page *pfp;
+
+	for (pfp = head_page; pfp < end; pfp++)
+		pfp->frags++;
+
+	for (int i = 0; i < sinfo->nr_frags; i++)
+		xdp_return_frag(skb_frag_netmem(&sinfo->frags[i]), xdp);
+}
+
 static struct sk_buff *
 mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 				   struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
@@ -2020,6 +2034,7 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 
 	if (prog) {
 		u8 nr_frags_free, old_nr_frags = sinfo->nr_frags;
+		struct mlx5e_frag_page *pagep;
 		u8 new_nr_frags;
 		u32 len;
 
@@ -2031,6 +2046,9 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 					pfp->frags++;
 
 				linear_page->frags++;
+			} else if (unlikely(sinfo->nr_frags != old_nr_frags)) {
+				mlx5e_mpwrq_drop_frags(&mxbuf->xdp, head_page,
+						       frag_page);
 			}
 			return NULL; /* page/packet was consumed by XDP */
 		}
@@ -2048,26 +2066,26 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 			rq, mxbuf->xdp.data_hard_start, linear_frame_sz,
 			mxbuf->xdp.data - mxbuf->xdp.data_hard_start, len,
 			mxbuf->xdp.data - mxbuf->xdp.data_meta);
-		if (unlikely(!skb))
+		if (unlikely(!skb)) {
+			if (unlikely(nr_frags_free))
+				mlx5e_mpwrq_drop_frags(&mxbuf->xdp, head_page,
+						       frag_page);
 			return NULL;
+		}
 
 		skb_mark_for_recycle(skb);
 		linear_page->frags++;
 
-		if (xdp_buff_has_frags(&mxbuf->xdp)) {
-			struct mlx5e_frag_page *pagep;
+		for (pagep = head_page; pagep < frag_page; pagep++)
+			pagep->frags++;
 
+		if (xdp_buff_has_frags(&mxbuf->xdp)) {
 			/* sinfo->nr_frags is reset by build_skb, calculate again. */
 			xdp_update_skb_frags_info(skb, new_nr_frags,
 						  sinfo->xdp_frags_size,
 						  truesize,
 						  xdp_buff_get_skb_flags(&mxbuf->xdp));
 
-			pagep = head_page;
-			do
-				pagep->frags++;
-			while (++pagep < frag_page);
-
 			if (len < ETH_HLEN)
 				__pskb_pull_tail(skb, min(ETH_HLEN - len,
 							  skb->data_len));
-- 
2.56.1

