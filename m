Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140402;
	b=SaFbnm1sZpZqxeW4C1pJJHvNmdWzVzDgviK1IsgJtdkC/kq58Pr59IQrqAs4mElx84oY
	 0vg7YgmgtONTa3zTMYjv2PaPiOTj2QZyMC91JfV/Zgm083v97PcMqVSdaIKd5G/GNztc4
	 FuAwKY4u/3DGgfrLdJ/a5r4bk643JeWC86uUAoTZP+f3DMNayQ7E/uxpDXOBIZM89WBve
	 rmOrLhJAQtIL15r/BcvFfHY+hHJwRF1PernM0UzhqeSje5fchkH0jsCwxEoCNS/bWgS6s
	 rg9va9nnzXSEMto4ywWZf3ZskGIQ435N1k8481ErBeiPGvQiflCPxwfhLBRlnyvz2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=17hNshtgnGNo7kU3HfvEQaKWF5ilhcw2bs9h09jH/l4=;
	b=eSNqTtDFCKsrw8Fo3Vt+CRtwH8PyBLF+MzOjP/9fMrNC9eXvvjSS+xZMYZfmHgs1C7mz
	 mlYWPSC/x0/r/ve7BUZO4nQAV6MUXpXhs7eETnL/s/VW8HTsiAvz4t0PvZLxpUdM0gwnd
	 687+xsVoGfh39Q9XHu9jRYKfTpl4qQrFDj47rd07s/3OSZk38Mli9435p1ETdYvsN5yS/
	 Bg2ikd99pknPT7x01vNO4/X+Mjzj0UHMuC9k9soTbFIcM6sJD+w1C2tASXkCsWQ5BmYpn
	 d7ChajvXpP3YHtGqQDB9Rrxzy5T62aIQ58NuEtTia5v/EXsgyxYqlGE+c0LbjXr12hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAJdNqxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372C2606A325;
	Tue,  1 Dec 2026 15:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAJdNqxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085A61F00897;
	Tue,  1 Dec 2026 15:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140401;
	bh=17hNshtgnGNo7kU3HfvEQaKWF5ilhcw2bs9h09jH/l4=;
	h=From:To:Cc:Subject:Date;
	b=UAJdNqxFA+AZrZfRVpWCtpfgag+AhXZLWTkWwl68sjwFpeaL4nwQE6RVMVZRNEUpN
	 A6EE8F1YKSsDIiwNc4MhCfV1KcYa3PUGdwWi4Sf839S3pZIvObARxkrWYJfYpvxSpe
	 kteBdAfGfYOCgT168R1J/7VSW4l46m02Zh7R772c2jMv6LL6YUFL7QlYx05mcqp74r
	 G9tHsqqvZOD4Nap9TW3njrVxfcFtvEcnPQpWod12QVEX8pCMhR9A3MzMcbWxTIefbT
	 CIckZPuHOvn6L+sZBkeySP/8wj3Cr09vfj+tLGDMabl5j/teRzKR0zfLRop8fkyJDk
	 unZUrW5y+MkZw==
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
	netdev@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Mina Almasry <almasrymina@google.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net v2] net/mlx5e: Report a down device as -ENETDOWN to queue restarts
Date: Tue,  1 Dec 2026 16:53:03 +0100
Message-ID: <20261201155304.1437280-1-bjorn@kernel.org>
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
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v2:
- Drop the comment above the check (Dragos)
- Collect Reviewed-by from Dragos

v1: https://lore.kernel.org/netdev/20261201113925.1245805-1-bjorn@kernel.org/

 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..1f5703605e62 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -5736,7 +5736,7 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
 
 	mutex_lock(&priv->state_lock);
 	if (!test_bit(MLX5E_STATE_OPENED, &priv->state)) {
-		err = -ENODEV;
+		err = -ENETDOWN;
 		goto unlock;
 	}
 

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1

