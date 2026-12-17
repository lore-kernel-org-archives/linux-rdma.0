Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543862;
	b=SyZz5GDHUem46t005q4V4mz/lUYpdjLq5j04VSndHdrTohVcy74mpYXFDcrby3CiS5BR
	 RcfTU/ka3jsUxlPaDT3v2eEND9rNXs/hxdPJqco6nTEk+AeZOzp5gouNeiOtWun74yzwB
	 LuDWl6rG9hBF/yqIf7eBJbaBkZz8tSn/0uvaTb6Yzvkmqsnz2eQdDQTsar4yLDIRs50pb
	 VCJ1a+kLe59NNpJ/9vb/z6wzW16+ibmYEk89Mnj7vN7iZbwuOtmk+uxGWbiFCoq7PlEDL
	 VKV8t1k1QucvZs+/zj55GZE5NvBbhIr8Br13gfE9+0CcNzUOSaf51MX6XRMehaxGGBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qw+p+cyVPd5t2BTigMOL3eGESW41y3t0DIzBN4lFRBw=;
	b=fky+JUkj9hkXdXqtYflkOlnp0glgHxrEIM7w4ZB76ZBq3u4JRb6EqM4LKymw3T+L2DI2
	 u4XUo98GEImvwBG1OjbjkRClH0h4vthEp0utzPbRDhxc+M23B3Yzr1As0N6vZbq0WoNmf
	 PQfDUiYKtQTuhFualaLTSXMIjcrIW1drUSWxKY4+UeGi39agq3wx9JSDtWUTRd5REZlkO
	 O58VTtkSHCGhai/6e1JDWU0XD8bv0F97HKtrahAg+oRixzjBBvrMIPq/Jd4OHXiOFLNxi
	 A9xASWRAjGow5Iq6w+mhKZiRp4AoZOtfE6Z5D1h8bLMI0jvsJWBOoqMeUDzhw8jsCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MgX72qAt;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2435D606A32C;
	Thu, 17 Dec 2026 21:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2435D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MgX72qAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797543860; bh=NaRSYvkljCKLNAb5zgdRHn9/fHSI7VRjAe11LYkaRTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MgX72qAto6ZnQn25sAGuMsPeK8JPJBW5Ad0RPgnjKdqAPmzYnNqa1wSknNe+Syma/
	 2e2K42KL437gu6t4oF5dOLpDbInev2NXVc2FPNxPZzSJH2w0cdtUw7lJfp5nGAFg9d
	 wUSyTwJoe3GQicvOCcDog6SKXoOXWOOf0TNmT4yNvUdsrHaHIvuN9DiDGtZ1SjCwpR
	 ImHWRdqKJ32SS390uGggHm7lXm8+/QnzoNJYb18cPqLfM98K1XyJbnP5hR/wsYlZLE
	 E62KbhLjrjjtDVDcuRQZVuU4layz/lK7VmR5oc7hVD2MnQQ4nybNtxLyTMT0WMptAf
	 l4xoGDa4xO6CA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 405DE44C02FA;
	Thu, 17 Dec 2026 22:44:20 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next v2 3/4] net/mlx5e: IPsec, check the eswitch users only in switchdev mode
Date: Thu, 17 Dec 2026 22:44:10 +0100
Message-ID: <20261217214412.1857499-4-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217214412.1857499-1-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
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

The first IPsec SA or policy creates the IPsec tables. The creation is
refused while the eswitch has users. Each offloaded TC filter is a
user.

In NIC mode, the offload_block counters already keep TC offload and
IPsec offload mutually exclusive. Check the eswitch users only in
switchdev mode. In NIC mode, a crypto offload outbound SA is no longer
refused after a TC filter. The reverse order is already accepted.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 9fdaece133d9..7e26758c128b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -1138,7 +1138,7 @@ static int rx_get(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 	if (rx->ft.refcnt)
 		goto skip;
 
-	err = mlx5_eswitch_block_mode(mdev, true);
+	err = mlx5_eswitch_block_mode(mdev, ipsec->is_uplink_rep);
 	if (err)
 		return err;
 
@@ -1431,7 +1431,7 @@ static int tx_get(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 	if (tx->ft.refcnt)
 		goto skip;
 
-	err = mlx5_eswitch_block_mode(mdev, true);
+	err = mlx5_eswitch_block_mode(mdev, ipsec->is_uplink_rep);
 	if (err)
 		return err;
 
-- 
2.43.0

