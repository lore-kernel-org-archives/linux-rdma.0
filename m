Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601310;
	b=oeJpb7vnOGKQGFPeYkk2rMkUx43cNXKmQblFh8oAIdk6JxoWK3Es8DcJYk1UV8TY8Fo1
	 4cyBPjmrGQCHJvd3VrI/MUvXXryoFzvJO5rz3r2LRRPMSHDSAC3q2CRHP3wDRwuHVQrDN
	 R4C1A2XoS5g2xjTPKPKPiNJPeNjdyjia4V5+FYc/Jj4VJYoTwlq1hdpBM0Dj3vf4uk0po
	 9O7vxqucWUvrp6LZS//Gf/pH7vk18u8a4Yf8V5IH+aiykyMP8OjEyyTq5cYK9QiSajcvA
	 lwxdQrVX6M7I38lEZSIcUnSvHjst0KEQjrdLHBUNNH+roAUqpnGhihPvCrZmdIPm0ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=APZHNMUAJKzCJR3ln1qp5Z9E6pNcb+cTDjUukcRQ76k=;
	b=PpEebvmarALg84IJoiIuSl+iDY3ova9eZXUDEVQHIeMakJzHZ92Fo2JwfEHlTEFp6P1Z
	 oXNF8DY/+OMsUKP711WPoT8+P5x1VIlErd0ulUQh2Orr99j09fY9hU0lU9zT+QF5srQCE
	 QiZcSjz+TrPJxVCpLOEuUK+EPmy8yAsneHAuUoMV/fLjDQYCBN0OGjzM70M0ZoZvIqfdD
	 HL4Btkxr6geP28EhKuAmY3r6KjheKrYlxWOdrC6VXK4RULK+60H6L6tpSK7dP+LGiNjaZ
	 OOYxNMqBzb7lW1RmjvS2e9YRXow0Cgukb4M9rSd6Fn8rEdNaAquA1ingNoXQa5E/vYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CaQs/MUX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3579606A32E;
	Fri, 18 Dec 2026 13:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaQs/MUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A491F000DD;
	Fri, 18 Dec 2026 13:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601310;
	bh=APZHNMUAJKzCJR3ln1qp5Z9E6pNcb+cTDjUukcRQ76k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CaQs/MUX8/G2ODrvFc/1raBtKdAp3Y942TeKvHHryuQRdQ8qb65oIogqkeE0/pa9r
	 gmY9rzwRdn9o+DmhrBY86YLdfY3PcEiBnTlUhkxJl1T2PbtKpaMz3c1zufyHu2Ogc3
	 FDTFWeu08NbQ4T58impLic5zG/+IlCQ0d0ZcPTvvUfpeORUI+tcewj4s1PRA2xdvSa
	 T3/gyOtb6OgGdauNgLjrkdjRFPUVBdimR6U/AjJCqOtZVBev1xcDu1YhCoCeHBUKaf
	 HNtMaRvwOzgSZigBnR9MblaRuFgvxBxNCp15KMkeDtdVkSNE349HvuL7GSJwzRH/vf
	 FjIuQOc7FQHXQ==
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
Subject: [PATCH net-next v3 13/15] net/mlx5e: Release AF_XDP provider pages earlier
Date: Fri, 18 Dec 2026 14:38:38 +0100
Message-ID: <20261218133846.1145413-14-bjorn@kernel.org>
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

Before this patch, a striding RQ released pages only when reposting
their WQE, so a provider page returned its chunk late, on an extra
empty descriptor. The chunks come back without this patch; it only
saves that descriptor.

On the linear path, release a provider page once XDP took the buffer
in its last stride, and let the WQE skip it, also at close. The chunk
then comes back on the packet's descriptor, as the socket drops its
references last. The device writes nothing to a page after its last
stride, so this cannot race with DMA. The test runs only while a
provider is bound, behind the static key of AF_XDP memory providers.

On ConnectX-7, one core, 66-byte frames offered at 61 Mpps, a program
that parses headers and an application that reads the payload, this
took a 4 KiB-chunk queue from 12.38 to 14.83 Mpps, and from 858 to 719
instructions per packet. Native XDP_DROP on system pages keeps its
rate.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Test pages for a provider in one place, behind the static key of
  AF_XDP providers, and keep the head prefetches (Dragos).
- The release moves into a helper that looks the WQE up again from the
  CQE, so that plain XDP keeps nothing extra live across the program
  run and costs no more with the key off (Dragos).
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15. Rename from "net/mlx5e: Release XDP-only pages earlier".

Numbers for each change, after Dragos asked. ConnectX-7, preferred busy
poll, 1 CPU, 66-byte frames offered at 61 Mpps, a program that parses
headers, an application that reads the payload, 4 KiB chunks. Median
of 6 runs over 2 boots:

                                  Mpps   instr/pkt
  neither                        12.89      826
  batched drops (patch 8)        12.43      857
  drops + early release          14.95      708
  drops + prefetch skip          12.68      857
  drops + both (v2)              15.62      709
  v3 before, separate boots      14.53      713

Native XDP_DROP on system pages, no provider, 66 bytes, 1 CPU, in
instructions per packet over the code without the test: the v2 test
+8, the same behind the static key +7, v2's per-RQ handler 0, this
patch +1, the key's NOP, with no stack store across the program call
(objdump; v3 before the helper +3, with two stores).

The release in a helper, same setup, A/B on hardware:

                                  Mpps   instr/pkt
  native XDP_DROP, v2 per RQ     32.48      346
  native XDP_DROP, v3 before     31.80      349
  native XDP_DROP, this patch    32.37      347
  ER parse+touch, v3 before      14.42
  ER parse+touch, this patch     14.81

The message has the numbers of this version (Dragos).

 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index b56137546813..78c495c91184 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2166,6 +2166,26 @@ static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
 		prefetchw(va + SKB_DATA_ALIGN(headroom + cqe_bcnt));
 }
 
+/* Look up the WQE again from the CQE, so the XDP path keeps nothing
+ * extra live across the program run.
+ */
+static void mlx5e_release_provider_page(struct mlx5e_rq *rq,
+					struct mlx5e_frag_page *frag_page,
+					u32 head_offset)
+{
+	u16 wqe_id = be16_to_cpu(rq->mxbuf.cqe->wqe_id);
+	struct mlx5e_mpw_info *wi;
+
+	if (head_offset + BIT(rq->mpwqe.log_stride_sz) <
+	    BIT(rq->mpwqe.page_shift))
+		return;
+
+	wi = mlx5e_get_mpw_info(rq, wqe_id);
+	mlx5e_page_release_fragmented(rq->page_pool, frag_page);
+	__set_bit(frag_page - wi->alloc_units.frag_pages,
+		  wi->skip_release_bitmap);
+}
+
 static struct sk_buff *
 mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 				struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
@@ -2213,6 +2233,15 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
 		if (mlx5e_xdp_handle(rq, prog, mxbuf)) {
 			if (__test_and_clear_bit(MLX5E_RQ_FLAG_XDP_XMIT, rq->flags))
 				frag_page->frags++;
+			/* The device is done with a provider page after its
+			 * last stride. Letting go of it now, before the socket
+			 * drops its references, gives the chunk back on the
+			 * packet's descriptor rather than an empty one.
+			 */
+			if (static_branch_unlikely(&xsk_mp_key) &&
+			    netmem_is_net_iov(frag_page->netmem))
+				mlx5e_release_provider_page(rq, frag_page,
+							    head_offset);
 			return NULL; /* page/packet was consumed by XDP */
 		}
 
-- 
2.53.1

