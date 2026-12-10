Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907075;
	b=D5vYgEO+zXLpHbq9qVtHf390OTMfj1qrvJ1+C/MOmnM/0ejRPj38EysJ6T1+31qcgNOO
	 /ThtvV/AeHHj3LFmbofkdaGcM5PLrbxh7lBT0n8k1hCgTc/bHI4uogePOM91n5GyqjP4f
	 Dmpyx43XZzyRJk/s83QWhwctlAvu8zt4tsSrMXKQ00bZw4I4mi6Spvlqud9NXkwSlJH3/
	 4zT7si8p7iCMN5qqQBfzc8YL5cGuv2LjxmoZk6EL0ycIpJB3e2UMhwMN2jhaK56egcdT3
	 +/U3ARBMD3UJIJ0A3VSL8lFMR7xFBrR8oYlFPamvV7vB6rgd39XTX00FrpHrYWm06NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907075;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=v+baJNnAs+zgA9ZFgGek0Ksjwbcjb/ZoyFgtrelRgBw=;
	b=oNFSpueBWUsEuH6kQ2y05KITYFpANDJp9eDPBL+c8D+I+0cUjESSg9rTjLps6JoPVVIN
	 kJYMYAZAYcVY8yHR4cjPN/tzr/t6zr0dhmXd7CPwiy5N3a5xlxm5wC6o1Dii/iYiFr6Bi
	 szp2FiZIixJitbDHTaUXgQOPgfTqkbsxrfRGPRi6oXALQ0tLfZYQcYSCbA0ABJEhrcXaK
	 CVTFQjjgYVzJLu7mOnY2re6swSN6C988W48AKFk6r2zaiB/lcgSjKWbNBzILkScbd7VG0
	 0GNi8EsRblcqGbrVKQz6sEFzHsOC3YUF3DFFfKQHhL+gpXaZHievWqbp+GCh/cq4o8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OLFIp9cq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D2C606A325;
	Thu, 10 Dec 2026 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D2C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OLFIp9cq
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076c1798;
	Thu, 10 Dec 2026 20:51:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tariqt@nvidia.com,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	eranbe@mellanox.com,
	saeedm@mellanox.com,
	talal@mellanox.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] net/mlx4_core: Fix potential special QP allocation leak on setup failure
Date: Thu, 10 Dec 2026 20:51:07 +0800
Message-ID: <20261210125107.180971-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26001eab903a1kunmc5afbbdf938c6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHh9PVkodQhlKGUwaThpCSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=OLFIp9cqjz/RMCapFOfXydCZKCJJV/bUkPydU1U3Mo1JdaQScaAU1nCj2PzCtVRc+Vp4zR6IWVgidbLX2rEBgqqXmDdHKGr2iWXTJnzqm5d1Kwl4wjOOhuNAbbYOU61qTHzv1TFUMiyYIADF5UsRxqOC6gsd3CXALg/HO05g+LE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=v+baJNnAs+zgA9ZFgGek0Ksjwbcjb/ZoyFgtrelRgBw=;
	h=date:mime-version:subject:message-id:from;

Multi-function masters also allocate the special QP capability array.
If later setup fails, the load error path only frees it for slaves.

Release the array for either role, as the normal unload path does.

This issue was found by our static analysis tool under development.

Fixes: 47605df95398 ("mlx4: Modify proxy/tunnel QP mechanism so that guests do no calculations")
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
I do not have mlx4 hardware to test this change.

Changes in v2:
  - Target net-next and correct the Fixes tag as requested by Tariq Toukan.
  - No code changes.
  - Link to v1: https://lore.kernel.org/r/20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn

 drivers/net/ethernet/mellanox/mlx4/main.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..6e70d2d0ed7e 100644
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

base-commit: b297340771f71d758b5106dddfdcf7e19a21e6a0
