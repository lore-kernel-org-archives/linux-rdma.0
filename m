Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759340;
	b=pLlt2zRxARwXwpZZxwpbB9bHI8e8Z2tDQ3t0J6YHch9B9qA9vgkrkQVmj9CJhiEgEkKA
	 BhnRMr06N+4e9vz0Kaaeb98mj7egnvnK3GrjDUgmbd8GhsxKQoZn6W7uHmg3CLi80UYfL
	 jYJNroEaysIZXAlx1Geixig80aB3dg89DgPG229xtbsOle3MwZliQG7TT0pL1erDEOiuV
	 RMVV9IX8G8svgWvAnMF73nV59ganuWyh5wupg+YFaO5FjZ0s2qH/C/pP+93V3/asb2Kjg
	 ZIe1VnnARTYBa+/lVixdXkMkSTkyWtlUFfenTwZ83njf4k92cJ3tYd2Ydgv4tXVHKPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759340;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ST9B64g819ZnjY7e3W8yHuNBB+mwxyR5sRyPyVoxxMI=;
	b=jYTZfMfT5JQgZllCWZdlexOWE/IwNjN9QwX9476Al+m3DsksZaaRRAx+6b0O4j6gimTA
	 MoqQ/QZ3qwTHq1D/wZGdQNysw5UBfFN4h8JvTW6lc2CcnMPRjXlaAxYEfC0zlXcfoW39Q
	 x22FtaiM6aHudSiyMSuOo0a3N3SCdaGOZIgic/yjXDTdMVrE52NYk6HwUWV2SMPZaeJAV
	 0/lyu2RIJLMhF4UGHzir77CpumPj/1eWyCxpfqsRLpb60FU9cmdF+H6/6ewWIMVgDUYHN
	 gUCMS35pi4X7ExM1oCoevqEliblLY6I8gyb0bv7ITpyGPqe5/JhT7HnOT6ObvndiHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MMcBVh2T;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962F3606A332;
	Sun, 20 Dec 2026 09:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MMcBVh2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ST
	9B64g819ZnjY7e3W8yHuNBB+mwxyR5sRyPyVoxxMI=; b=MMcBVh2T90462xDTxY
	hKxQRu+9R3zJb89CwWotDyiJ7VoAkUJFxPZ2WYnp3/1VTJMc0+Zwe2OlcnFFcn4H
	8RXAoHA1fIMspAwQ30AzFzB9699fZs3guHsxwnWi9S0SKz1kOB8ji8GrKy2yajiD
	GnKxKHvH8oUAG8IG4iqME11yk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDnz2JPoSdrTWLlPQ--.19308S2;
	Sun, 20 Dec 2026 17:35:11 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx5e: save NIC TC table error before unlock
Date: Sun, 20 Dec 2026 17:35:10 +0800
Message-ID: <20261220093510.183504-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wDnz2JPoSdrTWLlPQ--.19308S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4DKrykXrWUJw4UAF15XFb_yoW8WF48pF
	WUGFy7Kr10qr1xXa4kXw4kua4rC398Kayq93Wft3WrZw1DJr17ur18K3y3uFyUCryxWa90
	yr4UZwn09FZ5JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWOJ5UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xAhtGsnoVCxMwAA3h

mlx5e_add_offloaded_nic_rule() creates the NIC TC root table while
holding tc->t_lock. If creation fails, it drops the lock and then
reads tc->t again to form the error return. mlx5e_setup_tc() sets
unlocked_driver_cb, and tc_setup_cb_add() skips rtnl_lock() when
lockeddevcnt is zero, so flower replace can run concurrently. A
second add can replace the saved error pointer with a valid table,
and the failed caller then returns that table pointer as a rule
handle.

Save ERR_CAST(tc->t) before mutex_unlock() and return that value.

Fixes: b6fac0b46a1a ("net/mlx5e: Protect tc flow table with mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
not tested on real hardware.

 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 1d35c97aea0b..27641a6dded0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -1301,10 +1301,10 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 			mlx5_chains_get_table(nic_chains, 0, 1, MLX5E_TC_FT_LEVEL);
 
 		if (IS_ERR(tc->t)) {
+			rule = ERR_CAST(tc->t);
 			mutex_unlock(&tc->t_lock);
 			netdev_err(priv->netdev,
 				   "Failed to create tc offload table\n");
-			rule = ERR_CAST(tc->t);
 			goto err_ft_get;
 		}
 	}
base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72

