Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875938;
	b=cgVANjO5AKNE8Dy6lhVR8yj63ikewkcvxi6QucdZF6h1v+lDOA3kQwdfFhqHZlmWT1Xs
	 w0NzykbvyZVoFM7d2nog/9XVADtDKj1hrHmVuy/5VZG/QCpkKvxmtF9LlItxbZQrqn29w
	 B05w2+iDXnU5uR0ZLxOvv6LsH56ZLgFDrEdQ0Vj7rr+7GU7c5xXv3vTSTyFsQq+KLRZvA
	 wxrisMLQnykGovidqn9yfcVQki4ER4KtLtrcsVj6xHeyCcDSw/bwjjTADTtp/Bhlu/JAX
	 uvge1522Ury7UADpTEVUNnML0PP0sBbnfC3KPtwhVbVEUICrxHSS2EuEv2DZ+OXvGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875938;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2O/kiQks2XZN90WSp28pMSTCWgnhSagrvhC5qzetSqY=;
	b=Ku1nNTUAe3PJbZaSZoPanZa1L98/Bzw/QdY+mKHBj6UzV50fAWeb0+0hwZ/71dfmxNT0
	 fpK214I5yWDHHjY1QXKFMHHV/CLVN615eeFcDesbIrjmTG0sYV3stU9KwLvl27n7tA+zW
	 7NdCE9ls4wpBaU/vwW1CqQEN9vNlMUHUKT2OqWEAGOJHuHhipvreCI0UMGCvNxKWREy/l
	 cTMGy59hi3y55CdVd0TLXkQgNs7Y0K4XqdrjPTUIh0rUslJhFycMLN8Zz4S/bgC3axK1i
	 lHpBsqdztSnv7RX9hkTJleSn7VLG+h6qHq7SxQACXJ8BdI4bqvDPNwbgWUffcEvbRGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eNFUoeV2;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7331D606A31F;
	Sat,  2 Jan 2027 07:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7331D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eNFUoeV2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2O
	/kiQks2XZN90WSp28pMSTCWgnhSagrvhC5qzetSqY=; b=eNFUoeV2i+10Hy14bH
	DRTdqHK+N8YIfUtX5nIPL1dyPoFSijZIEYazAQsmONwKQz8itT1jJMRae48Ob/I0
	0CwUXwzMFS9rjENebk5TZSzaSGCIeH+cGyoqyQ8HprRTkC/8pjlC18qTfjQFj00W
	bjyuoXYD04JKGQvgOlccKKQNM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXzx3_qjhrZdLLOQ--.62681S2;
	Sat, 02 Jan 2027 15:45:03 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net
Cc: edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	cratiu@nvidia.com,
	dtatulea@nvidia.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Zero mdev hardware resources on creation failure
Date: Sat,  2 Jan 2027 15:45:02 +0800
Message-ID: <20270102074502.3217324-1-junlin_0118@163.com>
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
X-CM-TRANSID:PSgvCgAXzx3_qjhrZdLLOQ--.62681S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw17GF15GrykKF1kCw4Durg_yoW8Aw1fpF
	47Xa47WrWqy3W8Ww4DAF48WF95AayUta1j9w1SgwsxXr1DJryUZr4Ykaya9ryDCryUXw4a
	yrsIvwn7ZF98JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jANVkUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2x-SZms4qv9OeQAA3B

mlx5e_create_mdev_resources() frees res->bfregs and tears down the
mkey, transport domain, and PD on failure, but leaves res->bfregs,
res->num_bfregs, and the remaining fields of struct mlx5e_hw_objs
populated.

If mlx5e_create_mdev_resources() fails during _mlx5e_resume() (for
example when mlx5e_create_tises() fails), the netdev remains detached
with MLX5E_STATE_DESTROYING set. A subsequent _mlx5e_suspend() or
_mlx5e_remove() then invokes mlx5e_destroy_mdev_resources(), which
walks the freed res->bfregs array and calls kfree(res->bfregs) again,
causing a use-after-free and double-free. In IPoIB, a stale non-zero
res->pdn can also make mlx5_is_sub_interface() misclassify a later
setup attempt.

Clear *res with memset() on the error path, matching
mlx5e_destroy_mdev_resources().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 71fb4832d50b ("net/mlx5e: Use multiple TX doorbells")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_common.c b/drivers/net/ethernet/mellanox/mlx5/core/en_common.c
index f01340998f52..8d6a7baea866 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_common.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_common.c
@@ -216,6 +216,7 @@ err_dealloc_transport_domain:
 	mlx5_core_dealloc_transport_domain(mdev, res->td.tdn);
 err_dealloc_pd:
 	mlx5_core_dealloc_pd(mdev, res->pdn);
+	memset(res, 0, sizeof(*res));
 	return err;
 }
 
-- 
2.54.0 (Apple Git-157)

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3

