Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503955;
	b=uOodVNVuBz8GrvWRlFRtrijwza/qT1Uoo+N6K78Ic6K4nLDNarkCuisaqrudbP9WZALd
	 w0raly5dzLJxqdptHWLoHhQj4MxJFSn+vG+VtyiMvCvsWuMKOtJRcirs2gn5fKIUSHAYG
	 pb9IFb0YpZBAsTWVwTADmMUKDKPJCiQLE4JKUlN/eBrvcSkQ9/AAFX5mpA3hnE6eFRpCZ
	 /zT2AbZSQwXVDdeCGLiwTVRGrLulnhvAVPh5nAl2GlPK4wggX/X4apC9DvLLw77x/pO47
	 q2lIbj9eY0vZjE1YyvJ6FFFV34XDz/p/v99frajOolQl5rOAUFk6DE+lMg9aJdPAMTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503955;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=IU48S9A6wF3BKLiG8P54JjWf0FZxDZGQx8YKSH2YR0Y=;
	b=b6wv+Y9HIhdFykOflP/drQH5UZHxtMo3SBy2WdjFMDmbt73+EauhEV08WFAxYdaFtOFq
	 8Y8aIMN8RDGFGWZoMtPHQ+Z92GffvI5sNttVEYb2wl9JIdnsjQdOHSXcgAAbm4CgWuyHm
	 SThfDzHrak5nmTs0AgFnZJIT0sYzOCslMHf8CMOaxS1kP1YqDm7hf6DpXPHz2DFNksECF
	 Lf6fqT9f3FkBIpmAUzX1+qOjJeetGvmxPLnZFdt3l3lN+9SJ6kv8NtEKObEaW61WNpQDw
	 tjBmxv2JaaPBAKLmlC1Aloy7c0ck2GnFWnu7N8A4RAkD5E6+3V6/vrJ2b+A2jQR92+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F062D606A31D;
	Thu, 17 Dec 2026 10:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F062D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqnMf4clCz2Ftjw; Thu, 17 Dec 2026 11:39:10 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next] net/mlx4: omit unnecessary memset of netdev private data
Date: Thu, 17 Dec 2026 11:39:02 +0100
Message-Id: <20261217103902.16832-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

alloc_etherdev_mqs() zeroes the netdev private data when it allocates
the device, so there is no need to zero it again in
mlx4_en_init_netdev().

Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 drivers/net/ethernet/mellanox/mlx4/en_netdev.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/en_netdev.c b/drivers/net/ethernet/mellanox/mlx4/en_netdev.c
index 68f1eb57c32a..bb33f4bdd5f5 100644
--- a/drivers/net/ethernet/mellanox/mlx4/en_netdev.c
+++ b/drivers/net/ethernet/mellanox/mlx4/en_netdev.c
@@ -3182,7 +3182,6 @@ int mlx4_en_init_netdev(struct mlx4_en_dev *mdev, int port,
 	 */
 
 	priv = netdev_priv(dev);
-	memset(priv, 0, sizeof(struct mlx4_en_priv));
 	priv->counter_index = MLX4_SINK_COUNTER_INDEX(mdev->dev);
 	spin_lock_init(&priv->stats_lock);
 	INIT_WORK(&priv->rx_mode_task, mlx4_en_do_set_rx_mode);
-- 
2.56.1

