Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601292;
	b=i0GJr8/Ld3QEMLbgZzTdEhobx/b6aIymXOxnmw9Y7/uKdO6h7nSaj3c8uPGyGaEFZ7an
	 zgf6yZUIc2jaIYIYUPQAKsycmo4zB/Hb/vBRP8j0+JZsoDnRyrtU38xCMiPwm8JBGrNf6
	 1d+Fsgu51siolwyis91kfXcSyM6mZoE+inHodGsXOD4QglpVRgFBm4DUN8c/yMjkm9161
	 S/dY4ynbt1f2WxzxNrhReDwQaST4dogqv2Vq+iCeY/uFbZ8+JllJTNEfiD2w9+qWMr/Mm
	 t8gk13sC6usWnx3vZYVg7q4XNgihGT+xa/E39kXhaYPEynHf1t/EdRx7wqZXLgltlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhA/XPSpbNKzrJAtqXYhSHGHVn1e80rgm/YwP1dW064=;
	b=bX7kCjDqbgDg1h9jWrrd3wIamrEKET1grZTVCmCXwfpgy7nLVnp/yAuuxrHvJ2GTHAVR
	 DDjvJUhUhrBbhYiC/fpJ3wUNd31uQpXtJrQOWkVtwyO62Weu6flw+cbAec9mV+bM+1a9k
	 RhiY18DdtVV0pD5a3Qg4OQGSxt2vplmRDTHfCxOXPvoMnB/A9L9luJtPiv/quPmcJYHAo
	 eijnakB521fEUtzHzZ2d7wz5AjRf4LQEXnrkanyHjgb6bCawFEaP+n84MmIKgvCAnInfC
	 RgmHjbQQCCLQP13JRvXzfCnObfWj448hn1HrOPq2/NMnAZdKZsKGuyCTVxdeAKD48kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJWcNp2c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6231E606A32E;
	Fri, 18 Dec 2026 13:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJWcNp2c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2113D1F000E4;
	Fri, 18 Dec 2026 13:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601292;
	bh=JhA/XPSpbNKzrJAtqXYhSHGHVn1e80rgm/YwP1dW064=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OJWcNp2cDGhJa0Vu3BNXMpaolbE94AUd3MlwRuMRSleCAixle9LhXVo79P0nMqx8u
	 ehWxfRSN/AVCtDRERPht3vYT3jsO4+Jj084+0lElAo2+C9GDxQYEELPnLB/sRiLfX9
	 43fGo6KvIwQITQlFqx/zEqJ8AUFwiNs2PivqrMGZFeOxP7iIgYAx6duuxLaP6yWOIT
	 bcni9hcvRLdZObfWtdrvzuRUtQ5d3f/3iKgudAqroWN7bM+GTnnOvtVyNOVOQ/eUfX
	 fBJUQ5OzqtOzfIN1gksL33RLzR2VyfDRY8pELMi6/XQnJAE7iiWpbveFEev1+HJsum
	 lMvW1nYFdhksQ==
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
Subject: [PATCH net-next v3 11/15] net/mlx5e: Close the old channels first with AF_XDP providers
Date: Fri, 18 Dec 2026 14:38:36 +0100
Message-ID: <20261218133846.1145413-12-bjorn@kernel.org>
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

An AF_XDP memory provider backs an RQ with UMEM chunks that come back
only through that queue. With tis_tir_td_order, a channel switch drains
the old TX SQs, activates the new channels, and closes the old ones
only then, see commit 26db42b8baeb ("net/mlx5e: Drain old TX SQs before
activating new channels"). The old RQs then hold the chunks that the
new ones need, and their last puts may overlap the new NAPIs.

While a queue has such a provider, skip the drain and close the old
channels before the new ones run, as a switch does when the drain
times out and as devices without tis_tir_td_order always do. The old
SQs are then gone before the new ones send, so no packets get
reordered, which the drain is there to prevent. The traffic pause of a
channel switch, as for an MTU change, then also covers the close of
the old channels.

Nothing installs such a provider on mlx5 before the next patch.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Use dev_has_xsk_mp() instead of a copy of its loop.
- The wait for posted WQEs is now a patch of its own, so the subject
  and the message name this half (Dragos).
- The message says that the traffic pause of a channel switch also
  covers the close of the old channels (Sashiko).
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.
- Rebased onto net-next commit 26db42b8baeb ("net/mlx5e: Drain old TX
  SQs before activating new channels"). With an AF_XDP provider bound,
  a channel switch skips that drain and closes the old channels first,
  as after a drain that timed out. Otherwise the drain and the
  deferred close stay. The capability is still tested before the
  queues (Sashiko).

 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index c9d9be0ce7b2..23e4f440e965 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3656,7 +3656,12 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 
 	mlx5e_set_xdp_feature(priv);
 
+	/* The new RQs of an AF_XDP memory provider need the chunks that the
+	 * old ones hold, so close the old channels first, as after a drain
+	 * that timed out.
+	 */
 	defer_close = MLX5_CAP_GEN(priv->mdev, tis_tir_td_order) &&
+		      !dev_has_xsk_mp(netdev) &&
 		      mlx5e_drain_channels_txqsqs(old_chs);
 	if (!defer_close)
 		mlx5e_close_channels(old_chs);
-- 
2.53.1

