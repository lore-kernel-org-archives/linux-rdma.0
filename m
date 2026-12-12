Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049713;
	b=L0k+wnXE1ztr4MFnmOIU3GgJIJbPkOd2AKhV9ZVMITH6NGJR/1ZOijaeYW0DouUzn4zB
	 BMHwr4M54vfvJpwsLJP/35HdNOfmg8WIpDiawyjBk7xRv1wtM4OAOZreAoGTB6DIlf+s9
	 GGMre++Rbge9S8RPNMtPkyxa7hmDw3UsfZvs4qabKn5ICCR8IglaQOa01iNHfe/6tFk1c
	 SRjK5HeBE001EZgifbYAlsnMPAPujeAdVpgjM2keqAPL1fIwRMfOQFbLvWAh6F856hFRN
	 5w0CpbHbXGo78+5Ttgka0EAnMMdCN0NLVEFbZIcls7C4wYoRqayPfABmwyyb1ofmrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049713;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=7uCLVoM9iBNOBxUaLMav38PMZZxnKFKxEwibT1qu1AQ=;
	b=IDhv2bqMB6fZVAo9eJh5ogjKaiyfktO0sS1rWelj9EYjakAsEZSPgRBFJNJzF7bDBH36
	 bhJH73F+clANVmHKZBgrB+xgDWdM7eBUkhKut2FY0MckxGQWYRL9kMfgjS8b6fuklJxW6
	 jd5nV02/rA1RYPefxBcLNxQ7NQLqOy/27ZZx5Hm+4LDAPz18dgPlKi3aREFI9pl7gBAOj
	 1aNWimbUOGmNmOz/ee4oNnFh4BZsKVHyRlO7WL11gnpaUquuU4Mb6MKvb15Xxp6Xm6GWw
	 2TbrbvaWLzTENq0oVXcuUpep7YrDGbF1mlKGl3mDa/lxqJdTp/SP0Phm1vq4ZZlP17g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b="Ayki/6xO";
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 1F4C9606A31D;
	Sat, 12 Dec 2026 04:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=Ayki/6xO
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH net-next] mlx5: Propagate data direct notifier registration errors
Date: Sat, 12 Dec 2026 12:28:19 +0800
Message-ID: <20261212042819.1872-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc2.internal.baidu.com (172.31.3.12) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797049712;
	bh=7uCLVoM9iBNOBxUaLMav38PMZZxnKFKxEwibT1qu1AQ=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=Ayki/6xOTpT2JqV8KdhG4giQHWtabyqJMRWMqpYJDptvLHXjmgf0LG/Tm/KheSojK
	 zMgFd2b0E09Znywob2b7oTHmxJzIgLs+CcZSv86au6Q7P2Nwolf80P3KWHcpzjslhR
	 jnRa2NZxKCdQlACQ7sdK+2Ho4Z3HpzqVsUW3voU2rHSO6McWOtQUC9RG6Q/Cu+OIj6
	 AaVBl96YHq1UThfIFn4cdCuO41T1vY+RLOev9vb0fi/zNwWgICZcaQzyZhPWlNHg20
	 mpjCN0SV9xNIqMx1w5SbSVzOgjYN9wnh9XoZ90mAiV2QBNbDwW9U3+hWpVfCM4mjbn
	 gl9isg5ML19Zg==

From: Li RongQing <lirongqing@baidu.com>

mlx5_data_direct_register() ignores the return value of
blocking_notifier_chain_register() and always reports success, hiding a
failed registration from mlx5_ib_data_direct_init().

Found by code inspection and only compile-tested.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/data_direct.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c b/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
index 5afb11a..70e9a42 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
@@ -277,9 +277,7 @@ int mlx5_data_direct_register(struct mlx5_core_dev *mdev,
 
 	reg = container_of(mdev->data_direct,
 			   struct mlx5_data_direct_registration, dd);
-	blocking_notifier_chain_register(&reg->users, nb);
-
-	return 0;
+	return blocking_notifier_chain_register(&reg->users, nb);
 }
 EXPORT_SYMBOL_GPL(mlx5_data_direct_register);
 
-- 
2.9.4

