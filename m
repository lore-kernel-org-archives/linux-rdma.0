Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930919;
	b=jtt38rMPE9Eppzoiktz51jRUrannT7XV9dxKvlpgF5N/7u0yFS5/GsaGAyDant/AJAsP
	 SEIS3whjb5flol6PoX/p5RSFuKrhHGqCvgEYSIa10aV5fvKB4/lvEgAFV9WUBXvgyitdl
	 n5WsY4LfpvUxAd9/eIyVEE4+0uWcxyCXSh+k8ESMY+MQIf6FqD4/VoZHU0zOzjD0BJsGa
	 slHqVnEaGWaF6IbWjERJvk9+MTs+K1wMRR63S0mWWFBX+NQssJKP1WI5vyoWreceN8nQI
	 TBZZLv6jh5+BjL1FhtLyP8B2LlaVqBjPXeniydLFbhpJg3A88pohRhZasS3SPoCZgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wQbBBaRvql5OEnyN4uSJfn96jrfFjnmAEKZXfSsXUwI=;
	b=POAsRuZB8npXT11HBlo8gIKOZpMj+CWppxX0qVLMRmF++rCbx2jO14TXvDhMhX2QdcvG
	 iI4CReZ6dLEorLf+aidYtLf8W16Fl5H3ijiWhVddw/9gR6Rqc713XBQyMaS/Lv4kMBgXN
	 r1nf4sya25hRrORwMuC6k1CDILCevFVvQ004/Lzk8s1qixAjT4vPbh87LlzwquocrVcCP
	 3rYSZeiMNvWS9D0Nt+VZs3YtxSSOGB4B3WArQXrjBN+k6QN0tAzuPbHLJOaxjGP8EL5nC
	 kVQAjm7WdgVfx2N3J+YeIqGSxWZuX5HY2nwCcT1kzpCaFu5A3sGVP7VxB+OCNEn3lTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYn6tkY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CBA606A31A;
	Thu, 10 Dec 2026 19:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYn6tkY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B4A1F00936;
	Thu, 10 Dec 2026 19:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930919;
	bh=wQbBBaRvql5OEnyN4uSJfn96jrfFjnmAEKZXfSsXUwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYn6tkY+r88W9uX+X7yD5JRi+URYLK4qCNJSKHo3LumrT2JUtsDN4jYTC+fjwgMOE
	 ut2tNnpwe47V7jH3ry0VRefVrJ8ixY71QQpWt8xk19F1URjM3g6ZuxouTlVBGx3VHl
	 M0xCBFrrS11F0c/DBZ+vqsT27tDXVCm8AOhg0vKVk5vYiu4B3Yr46oo/wtXLC4s2pS
	 0wZfVfQD5i1q3irp2POcS7QWNh8QCX68BbEy1r3LO+eeQlWgAX7dbHSc4h2IVvlLi4
	 eD/MCXHwcogynpBrZUHqDEMyHp3TWyquUMXv71iA2YxCViTczLF4vjFXzNh9NIpuhx
	 meeDNK6/9FYyg==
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
Subject: [PATCH net 2/2] net/mlx5e: RX, Count frags freed by XDP on every path for legacy RQ
Date: Thu, 10 Dec 2026 20:27:42 +0100
Message-ID: <20261210192746.3190572-3-bjorn@kernel.org>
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
one reference of its page. The legacy RQ counts the frags of a packet
only when XDP transmits, redirects or passes it with frags left, and
drains the rest of each page's bias when it refills the WQE. If the
program then drops the packet, if its transmit or redirect fails, or
if it cuts the packet to its first buffer and passes it, the refill
drains one reference too many. page_pool_unref_netmem() warns in NAPI
for each such packet, and the page leaks.

Count every frag of such a packet, and when the packet goes nowhere,
put the frags it still holds, as XDP_TX would. Do the same when
building its skb fails. Drops that free no frag stay as they are.

Found by an AI code review agent, in its review of another series. On
ConnectX-7 with the striding RQ off and MTU 5000, a program that cut
4500-byte packets to 64 bytes and passed them warned in the RX refill,
and 29 warnings on the serial console stalled RCU into a panic. With
this patch, cutting or pulling and then passing or dropping gave no
warning, also at 5000 packets/s, and plain XDP_PASS, XDP_DROP and
XDP_TX work as before.

Fixes: 6f5742846053 ("net/mlx5e: RX, Enable skb page recycling through the page_pool")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index d3489e7beaa9..87b3a8d38485 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1625,6 +1625,20 @@ mlx5e_skb_from_cqe_linear(struct mlx5e_rq *rq, struct mlx5e_wqe_frag_info *wi,
 	return skb;
 }
 
+static void mlx5e_wqe_drop_frags(struct xdp_buff *xdp,
+				 struct mlx5e_wqe_frag_info *head_wi,
+				 struct mlx5e_wqe_frag_info *end)
+{
+	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
+	struct mlx5e_wqe_frag_info *pwi;
+
+	for (pwi = head_wi + 1; pwi < end; pwi++)
+		pwi->frag_page->frags++;
+
+	for (int i = 0; i < sinfo->nr_frags; i++)
+		xdp_return_frag(skb_frag_netmem(&sinfo->frags[i]), xdp);
+}
+
 static struct sk_buff *
 mlx5e_skb_from_cqe_nonlinear(struct mlx5e_rq *rq, struct mlx5e_wqe_frag_info *wi,
 			     struct mlx5_cqe64 *cqe, u32 cqe_bcnt)
@@ -1689,6 +1703,8 @@ mlx5e_skb_from_cqe_nonlinear(struct mlx5e_rq *rq, struct mlx5e_wqe_frag_info *wi
 
 				for (pwi = head_wi; pwi < wi; pwi++)
 					pwi->frag_page->frags++;
+			} else if (unlikely(sinfo->nr_frags != old_nr_frags)) {
+				mlx5e_wqe_drop_frags(&mxbuf->xdp, head_wi, wi);
 			}
 			return NULL; /* page/packet was consumed by XDP */
 		}
@@ -1703,20 +1719,23 @@ mlx5e_skb_from_cqe_nonlinear(struct mlx5e_rq *rq, struct mlx5e_wqe_frag_info *wi
 		mxbuf->xdp.data - mxbuf->xdp.data_hard_start,
 		mxbuf->xdp.data_end - mxbuf->xdp.data,
 		mxbuf->xdp.data - mxbuf->xdp.data_meta);
-	if (unlikely(!skb))
+	if (unlikely(!skb)) {
+		if (unlikely(nr_frags_free))
+			mlx5e_wqe_drop_frags(&mxbuf->xdp, head_wi, wi);
 		return NULL;
+	}
 
 	skb_mark_for_recycle(skb);
 	head_wi->frag_page->frags++;
 
+	for (struct mlx5e_wqe_frag_info *pwi = head_wi + 1; pwi < wi; pwi++)
+		pwi->frag_page->frags++;
+
 	if (xdp_buff_has_frags(&mxbuf->xdp)) {
 		/* sinfo->nr_frags is reset by build_skb, calculate again. */
 		xdp_update_skb_frags_info(skb, wi - head_wi - nr_frags_free - 1,
 					  sinfo->xdp_frags_size, truesize,
 					  xdp_buff_get_skb_flags(&mxbuf->xdp));
-
-		for (struct mlx5e_wqe_frag_info *pwi = head_wi + 1; pwi < wi; pwi++)
-			pwi->frag_page->frags++;
 	}
 
 	return skb;
-- 
2.56.1

