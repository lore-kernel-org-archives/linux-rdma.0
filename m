Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421340;
	b=3kB4SAQMpEh2/8v8K/pZtwxd7IPbrpc+9GRyyUlr9xRkPAeERshImomNawaTufdwzUFH
	 D8FqgX0/YLUW+S3JMeMiOFWfBFvJJD92LAskpBHnnW4lShfvnH67sTqpfkKL0MuyCP2RH
	 tbqD9ccbjvxuEypkNP+zLyhySxoLF4WD5KUVhL5xATLIL3VZUFOChnbT2svyVL2ldgqWa
	 AtZX4uWTj8ff5bhFLrukLAvcMxNXy6KBYCsOzPp5Nup2PrtfbKnZRCIaMfOoaWbrixULU
	 jSOjX/F4l1Bl/5S4CWyJqvaPDXcnACaXQwVZVamSmGX+jXy9EFlQsA4cMp8I9Fr8eEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8d0iySNtVfYFEQN1Ty+T1K2E3kVzoADoLdj1zma7Ves=;
	b=TdtR9RzMHZ8GQxZ8KYoIrtl6FHwKfWKQutoPfVLsB0c5yaTZTpJuHpvNZd95CHgb2UNX
	 oWod+RChYlTa6jcVb0nwYelkT3dEgzAuBUvepjBgXYB1ya1Zo7DHlWoyihprih5jl+Yu6
	 Ak+prT4975gpR+/eScbqRGfrZTDekIp/FMlxRgXWmzwDLcdMCMZzLKrTAa5OP/HK+cGzn
	 Gn+J05oTeYvMR1LkApGocnBh4nVVVqNcwqGmU70Qnm07SA1x6b3wdnhFO1EhL6/6WemkG
	 5y0RNQ5SCHl3ReXT1l05zUuQKnkcHD3SmNt7aoTPs//sGQ4bOB056sTrJajW4A7KWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J42k2biS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C33606A326;
	Wed, 16 Dec 2026 11:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J42k2biS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B731F01562;
	Wed, 16 Dec 2026 11:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421339;
	bh=8d0iySNtVfYFEQN1Ty+T1K2E3kVzoADoLdj1zma7Ves=;
	h=From:To:Cc:Subject:Date;
	b=J42k2biSs1GzXxrExCOvcPnfdsKpUDG/13g11pkmg5INSsKjVF4tJFQmBWys8kRTB
	 JjvAGpiZTdQ9mbLiLeCYVd+Gekpy9KhGHJoa+2Az7O4d2/Hzuef8GZhf0HgD6UDw13
	 q1TXafrzprPOcPXmEtBHabqGXMYm4IBrPhU0RNiKJ5mMNUA+NB0ABfrthxEzXZhzPj
	 Yk3CXneSZ6NzYIXNRZ07pK3jWD8TtNHYhnbbyPclB0G/bx8/7OvibwHFC714PQ/8rD
	 7rO6Tw2A0ElQe5x8LPxw+WPPlCuKHl+KDJa88DzG3Gjtkvx5/pis79yWMt61t7GH5D
	 fcsG7UW1JLAYA==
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
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Keep rx_page_size when reopening channels
Date: Wed, 16 Dec 2026 12:42:09 +0100
Message-ID: <20261216114211.1482684-1-bjorn@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A memory provider can ask an RX queue for pages larger than 4 KiB, as
io_uring zero-copy receive does with rx_buf_len. A queue restart
passes that size to the driver, but a full channel reopen opened every
channel with the default page size. The provider then refused the
order-0 page pool, and the reopen failed.

With a 16 KiB zcrx queue bound on ConnectX-7, every MTU, ring size and
channel count change failed with EINVAL. After a link down, the device
did not come up again until the zcrx instance was closed. TX timeout
and channel health recovery reopen channels the same way.

Open channels with an unreadable memory provider using their queue
configuration, as a queue restart does. Other channels keep the
default page size.

Fixes: df5135fced85 ("net/mlx5e: SHAMPO, Allow high order pages in zerocopy mode")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Reproduced on ConnectX-7 with an io_uring zcrx queue of rx_buf_len
16K. Without this patch, MTU, ring and channel changes failed with
EINVAL, and link up after a down failed while the queue was bound.
With it, they applied with 16K pages and the link came back up. A 4K
queue behaves the same with and without it.

 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 30f1eaba06a1..8b762d7043c1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -2981,12 +2981,19 @@ int mlx5e_open_channels(struct mlx5e_priv *priv,
 		goto err_out;
 
 	for (i = 0; i < chs->num; i++) {
+		struct netdev_queue_config qcfg, *q = NULL;
 		struct xsk_buff_pool *xsk_pool = NULL;
 
 		if (chs->params.xdp_prog)
 			xsk_pool = mlx5e_xsk_get_pool(&chs->params, chs->params.xsk, i);
 
-		err = mlx5e_open_channel(priv, i, &chs->params, NULL,
+		/* A memory provider may ask for larger pages */
+		if (netif_rxq_has_unreadable_mp(priv->netdev, i)) {
+			netdev_queue_config(priv->netdev, i, &qcfg);
+			q = &qcfg;
+		}
+
+		err = mlx5e_open_channel(priv, i, &chs->params, q,
 					 xsk_pool, &chs->c[i]);
 		if (err)
 			goto err_close_channels;

base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.56.1

