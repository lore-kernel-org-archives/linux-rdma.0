Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505225;
	b=IdmZSikalE3nVE4J/hC0+7Bsxpe/9xRyabVX83wSZ6kPIsFJt0Gaq6NK43/GERf7mIuE
	 S0p7k+Vzoyr6jVb3Hr+Hl05kepQ1FhTxRVjuHLuYCD5X//CPNHkkghzdluCT2s8tPIaMf
	 fx5uLElCudEAwEhrcuw9GHtR5Y6G9YT47UojzGsRv6ZkiNxGjTAfma2pA/BpcU1TiikBh
	 /C2f8GAajO6g6okMKQ7qsQhM0c8CcOKDG85TWFG12W7l2hqfRweS6+vZDJU4TdjJLv5EF
	 rNKHQZOTxDWs4gK9OSVPHHLTo0lIJv/BmjFcV4+wcU7G1c09IH3J9PspHbfWhGpE/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505225;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=URZNjMKa9aSl/xWDuw2twZYPNGy2AwavQvBM6xu5dK0=;
	b=3uDOd9ahUWKwyBz5ZutycgI8XCPe9XtGiZbtd9ASKPGiA9TRiM60N79iSjZKbfdHn828
	 1nTgJFCcUOmY4Hyugp8/T8fqindGLSnnoKS6i7TFG9FCHvw1O5uYjxJuwrn0h/UX1YURu
	 f3jEk21Dk6utvrterzRAy983xr3UPW5Zf/uXIM/Ite+qYaXcYmqx2629JV9brlz/+aeYi
	 ZrAg2j14e0fmgd/HdR/pXtz74PxlLlZHtnJyv6tGe6wY5Qj6DihYCcNxmaEVBkwe97g46
	 /FsQKcRvk+z3PT2BXUupEJMtnlvMcLzva6I8aw0ULVOmweqwGEUrG0CCXQFp5kX/Zdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bME0t+ym;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C655606A32D;
	Thu, 17 Dec 2026 11:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C655606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bME0t+ym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=UR
	ZNjMKa9aSl/xWDuw2twZYPNGy2AwavQvBM6xu5dK0=; b=bME0t+ym+MNsce1+K6
	O2gRpFYBvshcupC1omM+SSsCBGINWRQQOAiRdAbpR53OUj4GFKBsiVq1OpX4/UEK
	5jLMDPpbspbTE8rK23z7eKruUBwyk0VCXcLD18ipPLNhG7RcJJaLANB05BMlrNNO
	ZgGaIVvYIPgqnU3ew0gC7q644=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3v5qYwCNrA1a0Pg--.14203S4;
	Thu, 17 Dec 2026 18:59:41 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/2] net/mlx5e: TC, Use the NIC CT context when deleting a CT action
Date: Thu, 17 Dec 2026 18:59:32 +0800
Message-Id: <20261217105932.3833168-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217105932.3833168-1-fuwh1120@163.com>
References: <20261217105932.3833168-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3v5qYwCNrA1a0Pg--.14203S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF15tF1rZw1Dtr45GFWUXFb_yoW8JFW7pF
	WfG3y2kry8X348Xw4xZayvq3W5uws8ta98uasayw4fZrn7ZFW7urykKry2kr1UCrZ5JrWa
	yrnFyw1fZF95J3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UvNt3UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R36mmsjwJ3sNAAA3d

During a switch from legacy to switchdev, get_ct_priv() selects the
uplink CT context before it has been initialized. When deleting a NIC
CT action with an offloaded flow table, mlx5_tc_ct_delete_flow() can
then dereference NULL while taking control_lock.

Pass tc->ct to mlx5_tc_ct_delete_flow(). The NIC table keeps this
context alive until it has removed all its flows.

Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
Cc: stable@vger.kernel.org
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 7810de566564..ea4cfa791162 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -1457,7 +1457,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
 
 	free_flow_post_acts(flow);
 	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
-	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
+	mlx5_tc_ct_delete_flow(tc->ct, attr);
 
 	mlx5e_tc_free_parse_attr(attr);
 	kfree(flow->attr);
-- 
2.25.1

