Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139728;
	b=QsNLJOvtvxx6tYXLUTYIArDpRHIS7UxF73Huyu1kipzcCHw9lB8uTW+5BA40c2Fq2K95
	 Q4MxIR4+5vJei5lyN/gC4uU/e1EWWnUFpITjxMSTAEQSvmoCfwE1RdRxWhdY3qFL3ZiIj
	 2TmkSalTafU3CcDcKn6yeozX10ylKPs8th12agTfKBWTJ82dda5fYduLm1PAT/FBUAiq9
	 B4EBpziwA7Kr1MoSbFV+2ytV3uiJevquukdThZkkVLjtpqKcxlzDUCuxQ8vlBKk+Vufi3
	 iii1oruSZMmkKawTYY7cnuYLr10QztLp4fiWkvBYpTg0T9dWurrmahTP/Sf9E1FlFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139728;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=s0CrgtHtsLvHlyvD9PiR7u/MGm8INDcnxFSgubeAtHM=;
	b=O5RxQVM5Msx4WI1bTN0cL7vuS6WaFWzd3zwBErFCexdNV8xntL9+8i60JcjwSuyEIpP+
	 kvCDNLEBGiezi7kWCahwBoP/H5NSop1FxoVJpAb0000fkjg5m/BmKoFX4VGBH0yn1cHJH
	 jkAoMc8jm0Lopjro1Z1tl1yIimfkWwps666N459Jbrpbc0OHy/5q54whvPp9/Rdy+kbO8
	 41lDyiBUGoM7dwIauWmspnE4fdIGKsBI91XvRPV8wWF3znKYhaq0aQKZ2UHkba52NdJwO
	 ckA92o0KZxNqg+fmvZa0YqXZlQeCNHpiCm2ntrgJ/ifq7YCg3e9xGMkPs4H1wQLWmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VRiMId54;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D95606A31D;
	Sun, 13 Dec 2026 05:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VRiMId54
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=s0
	CrgtHtsLvHlyvD9PiR7u/MGm8INDcnxFSgubeAtHM=; b=VRiMId546izg9+uQjX
	+UOl2uJ1/Ae/cMU8Q2KCIV9OPVjyOCU4IAbS4bk7ylmCipa9poqMfpFI1OtLVg/Y
	UckKbqmZrPtM8RYgXfAYnmvz5U2l/TjJskw7UHpA6JIR1pCagZNylQw/P4VCwKA2
	dZKWJ+ydTKAhTxANZL21PpkM8=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3PzfjLB5rzDCjOQ--.39372S2;
	Sun, 13 Dec 2026 13:28:05 +0800 (CST)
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
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next] net/mlx5: Destroy the completion EQ if xa_store() fails
Date: Sun, 13 Dec 2026 13:28:02 +0800
Message-Id: <20261213052802.918043-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3PzfjLB5rzDCjOQ--.39372S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryxXFykZF4kWr1UZF43ZFb_yoW8Wr17pr
	47Ga4UtFykX3yxWw4DXay8Z34rAayktayxWF1Sg393Ar1kta1UWFnYqF9I9ayakrWrt3sx
	trnxAay7Z398JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziMGQfUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QWmRmseLOUOGgAA3g

If xa_store() fails, the completion EQ is not added to table->comp_eqs.
Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
firmware and leaking its buffer.

Call destroy_unmap_eq() under a common destroy_eq label if either
mlx5_eq_enable() or xa_store() fails.

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 273c697fdedc ("net/mlx5: Use xarray to store and manage completion EQs")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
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

