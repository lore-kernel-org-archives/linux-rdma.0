Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389530;
	b=Ch5YVzn/U5l4gtxtYGfTu+ypOwkAYli3jVvkuFvmy5lZg1ajWGa1hLB9bMs/kiy8BMuR
	 2ZYrI6uQjkQAVmr+uzBzcNj35qAlAcdBFUKvQpQZWy9cJMMQ30C6ohD1sDl3QrjWdQD+M
	 91gUnzUs01XxbsZMLzha92/r6VkzKTK3n6D24Qzc5yqdCdQYsQG2bWmWYWEqGoDw2HrwN
	 jaPwsaNdnr9t+SDWUaaTGbnkWOelDwBTgXDZLoTdnGQeLdwJxUwEhdo2ne2NcR0Fgj2sQ
	 1NyAheB6zj+azDz33MDg9MWCA1F6NDGBS6PEKhayrTJNkwVRKWwVGdebqn6rfYKk9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389530;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=F+xpbpCLq0kwsQaru4ekASGBLwAZIqORgP2aDYZzR40=;
	b=x8dFIO4dX5rwN5otdd1a+7y9Yp0Ik9whKhehmVXFkrcI74hVSamGqMz3QkRIwcXB3JoL
	 /xHMHl3L5VEm9OZfltgxFU9YWdOMkjENk6p1YvZmrAgUr+gPnjVK/j5ZARHZbrzCQJ5yN
	 s02HGpGw1GQ2HGBBIJ3tzEMhvKVRR2/hwPuKSQGMEMfpQU+XNKoHu9YOoYQYXlOAXnVtX
	 AjN6jWs3B4kjulDOpqCbRXMyKOo5KavAHnOGficGCnDwOvIbmKpbpk/EF3FB2djE/XW+u
	 0m7ZHX6g6ZZp3PXtmjK74B7H2RYIl9jnocVEGu8RqXC3J+m8OsDQCyY6ei04M4Wbbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LMyADPjW;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6807606A330;
	Fri,  4 Dec 2026 13:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6807606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LMyADPjW
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc25cda9;
	Fri, 4 Dec 2026 21:05:25 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	eranbe@mellanox.com,
	saeedm@mellanox.com,
	talal@mellanox.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx4_core: Fix potential special QP allocation leak on setup failure
Date: Fri,  4 Dec 2026 21:05:24 +0800
Message-ID: <20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa24128d6cd03a1kunm903ec4864d78f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0gYVktLT0wdTh8dGk1JGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LMyADPjWLJex2i0ksB4U4wse75/eEWGMbvEePM7n53dYYB0WdZCTENkQBOv9j0k0Xu28yQOhHhULS5tWiUUQMJD9r3vImiyZ4/2bt8EkoiuWl5hqMnFhhMUV42c5FT9D3tfiLwwafX7t1jFcjhUtpKiU3k9WJgjXAN19qDvM9o0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=F+xpbpCLq0kwsQaru4ekASGBLwAZIqORgP2aDYZzR40=;
	h=date:mime-version:subject:message-id:from;

Multi-function masters also allocate the special QP capability array.
If later setup fails, the load error path only frees it for slaves.

Release the array for either role, as the normal unload path does.

This issue was found by our static analysis tool under development.

Fixes: c73c8b1e47ca ("net/mlx4_core: Dynamically allocate structs at mlx4_slave_cap")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index c851daa5da9f..49f82c6ca1c1 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -3742,8 +3742,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 		mlx4_multi_func_cleanup(dev);
 	}
 
-	if (mlx4_is_slave(dev))
-		mlx4_slave_destroy_special_qp_cap(dev);
+	mlx4_slave_destroy_special_qp_cap(dev);
 
 err_close:
 	mlx4_close_hca(dev);

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
