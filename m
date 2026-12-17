Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505224;
	b=MacD9B6CkWeVOHpt0PjGK83XQWIiTjpuki9zlk/xH4iAy178BnnCi0LMlanU+1Fojkgs
	 NjPDcNZTJZeYU5SS6Ik16pwNSDIgFQGe7bsCQSq00sEkui1SyPsfqkbUSWrsmnAQK47eq
	 q++QF2VCpgXpPYzp0jtmEr/bQJyjThd0DN9xu69ubE20B5sbg8/gqa/yT88GSJHcCd0Kl
	 FpwT9XDbNaNwyDpjUHsWu3p+BCO+LY82sOGvU38NWwLqo4q0DL1Uu1niZfpgThP/aN65o
	 1VWJf1ZIUAY9+53aWs6vbYzmq75fLmFEg3NnRPbKKK6bW9vN/G3ugBhRKZDrd2Nf8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505224;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Xd98mW6G1oKAKHHGzlyq/9YRFbu+SIVR/mi01imJDnY=;
	b=DyeuySbKxqgyqklA/QpKuxV8JA6b8JVLZjcKI2kJLUpxvAo8UNw5p84+afAqsNKCkYQv
	 JjRxnEUi4EcP5B9ghociA/9otIn/0VeJvhE7XcRVcVFgDgMEsAiMvhwBltHh6JQERZc9W
	 lE5vT6RnGJISxuZD4G22b5G0gvsSwV7ukHV5h1rb1jIF+Uosn1rvlOwqUDSG8VJdAS6L/
	 2p4f+L735r3n6xt03imbpA28p7v0pDtT83mUO72YjI2aRtOMFJC2GuneRh+RVJxNJIPEG
	 eX8cyeHP3K1cehSMr5ToWf0jTWBsO/Bu8Zpyq0UP9fSNYBX1yfyE1/moSmTWaGxM/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o44DpBlN;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5371D606A32E;
	Thu, 17 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5371D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o44DpBlN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Xd
	98mW6G1oKAKHHGzlyq/9YRFbu+SIVR/mi01imJDnY=; b=o44DpBlNnlngmy4cr4
	TJ8xHh8EEH0/zmTBv9m8K5F68nM5+MJ3IdGgC4uT2rliWuhUdpoi02u+Zs1lIUPr
	rjU7+kLym4VCJMX0aqmht3Ess7Pp/KUsvvbFgb0c7Qq7AoCoh2cmAoRUOjgqkRQ9
	J1Ik5W6Tl4rPCwp1UrF9Tllo8=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3v5qYwCNrA1a0Pg--.14203S3;
	Thu, 17 Dec 2026 18:59:40 +0800 (CST)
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
Subject: [PATCH net v2 1/2] net/mlx5e: TC, Fix CT label mapping leak in NIC flows
Date: Thu, 17 Dec 2026 18:59:31 +0800
Message-Id: <20261217105932.3833168-2-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3v5qYwCNrA1a0Pg--.14203S3
X-Coremail-Antispam: 1Uf129KBjvJXoWrKFy8Zr48WFyDXr18uFyDKFg_yoW8JrWkpF
	WxJFW7Kry8Za48ua1xJa9Yvw1ruws8KayY9a4Iy3yfurnrZFW7Cr1DKry7Cry5ArWDGrZx
	tr4qyw1DZFZ8Ja7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UVVbPUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hz6mmsjwJz5OgAA3F

mlx5_tc_ct_match_add() takes a reference to the label mapping if the
masked CT label is nonzero. mlx5e_tc_del_nic_flow() does not drop this
reference when the flow is deleted or when flow setup fails.

Call mlx5_tc_ct_match_del() in mlx5e_tc_del_nic_flow() as done in
mlx5e_tc_del_fdb_flow().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
Cc: stable@vger.kernel.org
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 142cccba907e..7810de566564 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -1456,6 +1456,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
 		mlx5e_hairpin_flow_del(priv, flow);
 
 	free_flow_post_acts(flow);
+	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
 	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
 
 	mlx5e_tc_free_parse_attr(attr);
-- 
2.25.1

