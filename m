Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505839;
	b=uEB4k6muGseev+B7lki15fDFRLP3dTd/ZlOaWmv5C7XpJrLTknl29weKzOD9KZC4K5h9
	 y6qWTpN1QTK7A7dsnZD6u7ZByeIevEgCpyNj0Xp7ii47arAupHiPs8595xXdKGRGqkSWW
	 EGmFES4IsSXKu1e+85Qtdq2901OXqVgWl98/WtD3FfwUx7WqcdJytjJyUkrfB1RyfY0su
	 1Vr2lMFLK5F2XJB9wrR/0KoLxKEtuSPeaxkWu7WxoDcvnqOalvYiOij+CVEvGXESN6TfM
	 pMPbxEwvuqWivR6HObOn87QPFuF5LET5vMC/K5qoo/sffkjNTfGAXrGtTlFXbczs67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=a2i+aEUy1Nb2tO4IMH+3NcURyaJ7snyA/Y/xV2NPBDE=;
	b=grV8WyGLhuI93uqWAXAnaL5M/Y04V0iU9cJYFxhEhIpTeqfHLtTNDj06V/9ewnx+4p0s
	 WYnweVEymGKMLn0LUSS7zg6/5ahEDSYhFijmYZuJPVifGpr4Egdol6WFd+zEgzw7Rrffv
	 ZtqY4JLaVWKyuc9eHfhNQIMMQ1yFn0VUmFSVKlGbIp6a49t/2/q3BR2BEjqqvHRvwY37J
	 AMB4e1+X7IlCEYRpypz8stoS0s2dzRO59rYGU02ZUJxODtRz55Lo/YdRWXt/CIvrsigyH
	 oRD4U/EF2QZWQucuvEev8s7S2/uMdIH+VqSIcwBxniyk5OtaUk4dE6VoWPml5iVO7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5ADEd+U;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739FC606A31D;
	Thu, 17 Dec 2026 11:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5ADEd+U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=a2
	i+aEUy1Nb2tO4IMH+3NcURyaJ7snyA/Y/xV2NPBDE=; b=p5ADEd+UUvzFstw1NM
	J4Ue4I4hApFgRnvt8sOroDmFMmv4zKEcZJwhU33/O4eoEQgYOsQM0DD+TtY4vqhL
	29/iJyCrKkr72MGMmg7mqODuKlsJEZnnyeredyiILsx6Ux3stbf4/iRqE6HgqbEp
	QUaYbIeYdmooSrXJ/aKy7e5Zw=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD30w8JwyNr_fF6PQ--.43304S2;
	Thu, 17 Dec 2026 19:10:02 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: saeedm@nvidia.com,
	leon@kernel.org,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: shayd@nvidia.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next v2] net/mlx5: Destroy the completion EQ if xa_store() fails
Date: Thu, 17 Dec 2026 19:10:01 +0800
Message-Id: <20261217111001.3839958-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD30w8JwyNr_fF6PQ--.43304S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryxXFykZF1fAr47tFW8JFb_yoW8Ar43pr
	47Ga4UtFykX3yxWa1DXa18Z34rCa1ktayxWryftwn3Jr1kJa1UWFnYgF9I9a12yrW5tr9I
	qr13Aa47Z398JrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziE4EtUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gqWNmsjwwpYSQAA3U

If xa_store() fails, the completion EQ is not added to table->comp_eqs.
Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
firmware and leaking its buffer.

Call destroy_unmap_eq() under a common destroy_eq label if either
mlx5_eq_enable() or xa_store() fails.

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: e3e56775e913 ("net/mlx5: Implement single completion EQ create/destroy methods")
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v2:
 - Use the Fixes tag suggested by Shay Drori. Thanks, Shay!
---
 drivers/net/ethernet/mellanox/mlx5/core/eq.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
index d11ec263d53c..9a4cf27e3024 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
@@ -1025,10 +1025,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
 	if (err)
 		goto clean_eq;
 	err = mlx5_eq_enable(dev, &eq->core, &eq->irq_nb);
-	if (err) {
-		destroy_unmap_eq(dev, &eq->core);
-		goto clean_eq;
-	}
+	if (err)
+		goto destroy_eq;
 
 	mlx5_core_dbg(dev, "allocated completion EQN %d\n", eq->core.eqn);
 	err = xa_err(xa_store(&table->comp_eqs, vecidx, eq, GFP_KERNEL));
@@ -1040,6 +1038,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
 
 disable_eq:
 	mlx5_eq_disable(dev, &eq->core, &eq->irq_nb);
+destroy_eq:
+	destroy_unmap_eq(dev, &eq->core);
 clean_eq:
 	kfree(eq);
 clean_irq:
-- 
2.25.1

