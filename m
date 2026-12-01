Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125183;
	b=lX4zw+04BKw8FN58Teh9rxGYGoxbqJ66THp6Uhrurz4kWVd8R4rEnYy3P+FgLhifQreh
	 smHZiiKW9AyBEmoAwp7sS8Uv3ljbwA7SHnbgq8bjO9htNJd8W/PbOeXv4ujzFjyBG1Lvh
	 zhUqTnbwK1blmdj9UBz8MPrVkiHP8NwKgF7humq7JdjdYVnC+pFGZWFla4sQYxGiDDpe/
	 KHoGpLZ753B7SjEvvyJCmW91F2g6KYeJyv7K8nmfh2ebgMAMrPIzCjTkSM/AZH2WGdyw0
	 ppdoUNCGQtHyV8ZKORQjQv9BHW4SHBCgitJmljLKQHrK+Oz9Ezv9N6G7binbXXBTkrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cuu5f084tjSo4uc5w5BXmiaJDha/gR1Rg8udOqmRAlA=;
	b=YEXfsB+2KmU0rXEg6O7ffSj3JXec7uSASnFbryzkukKJSUpixKLWMGlruBJF9pN/2hRv
	 QTNOU8rok/Kl1QOCABMkBL4i/JlKGJpviwwUNif2qsqZYMc4WxlsTzAP3/nOev+QRfKN9
	 /QrerkAyPzWEC9UHpp4we2Wkl6Nh4hTjQnt59tN6awcL9QB3a+8gWNL4rH0x9Y+x1FmlU
	 RkOsboYgXrcIy6OwHiWk6JhdxU5SLrDcjhDBAMspstj8bUu0jfHrOpFyzZB1onBwhME79
	 2XbvWmF2yUEgSCUkv/5sAE8ZTtjvcOqMEJHBDpo1D0RjZk59ZnYvhfukS0yvfJ9STlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ll4ANGxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74359606A325;
	Tue,  1 Dec 2026 11:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ll4ANGxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECB21F00897;
	Tue,  1 Dec 2026 11:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125182;
	bh=cuu5f084tjSo4uc5w5BXmiaJDha/gR1Rg8udOqmRAlA=;
	h=From:To:Cc:Subject:Date;
	b=ll4ANGxtDNRgiLb+N9vijEFNBawYrU0oZAdLHtKj8NP+6SCbHpoPSTpiK/aLO1fi7
	 8Ead/NomWtHPeDqPRkPsky8OyLLzkN0tArDCbesx4NA0M9LNPG6APS8O+MmmPpQ6ll
	 /wROWjAbSeN2o61adfNexdjuesMNUVu/usa8IvvrVDBbYowVbyqrs6DFIhfGdEM9xU
	 +xSsFbO8xl7lOLnh+Z/JD3o9ZHb0ylg+6AhRnwFhTMOhaERTi5wHuI8njQwVU2jisI
	 HwcQrTwaP+vnsI1hQ9GmUkA1BFDHN4o/oYihx6k5WBKvFtmWUnVZvDfuy/FgMIMBGy
	 4iJ1G+qmO2LHg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Mina Almasry <almasrymina@google.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Report a down device as -ENETDOWN to queue restarts
Date: Tue,  1 Dec 2026 12:39:22 +0100
Message-ID: <20261201113925.1245805-1-bjorn@kernel.org>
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

Unbinding a memory provider from a queue of an mlx5 device that is
down triggers the WARN_ON() in __netif_mp_close_rxq(). The core asks
the driver for queue memory before it checks netif_running(), and
takes only -ENETDOWN as nothing to restart, see commit 34f71de3f548
("net: avoid false positive warnings in __net_mp_close_rxq()").
mlx5e_queue_mem_alloc() refuses a device that is not open with
-ENODEV:

  WARNING: net/core/netdev_rx_queue.c:303 at __netif_mp_close_rxq+0x18f/0x1b0
  Call Trace:
   net_devmem_unbind_dmabuf+0x150/0x260
   netdev_nl_sock_priv_destroy+0x11d/0x160
   genl_release+0x107/0x130
   netlink_release+0x8a6/0x13f0
   sock_close+0x9c/0x1d0

io_uring zcrx unbind takes the same path.

Return -ENETDOWN for a device that is not open. The core has already
cleared the provider of the queue when it asks, and the device opens
without it, so nothing else changes.

Found by code review while adding a memory provider to mlx5.
Reproduced on a ConnectX-7 (firmware 28.48.1000): bind a devmem dmabuf
to a queue with ncdevmem, take the link down, then kill ncdevmem. With
this patch the same steps are silent, and the device comes back up
and receives.

Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single channel swap")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..43ca52c55297 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -5735,8 +5735,11 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
 	int err;
 
 	mutex_lock(&priv->state_lock);
+	/* Core takes -ENETDOWN as nothing to restart, as when a memory
+	 * provider goes while the device is down
+	 */
 	if (!test_bit(MLX5E_STATE_OPENED, &priv->state)) {
-		err = -ENODEV;
+		err = -ENETDOWN;
 		goto unlock;
 	}
 

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1

