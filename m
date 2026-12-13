Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140620;
	b=eLzmydACtrlDTviJTAv0uXucXpyEAc7HnA0igGl72k0W/9HZCcXFlrmiA+95zBaqehFY
	 0EiF8s6XlvGJjHE8bQBgv4kPvHXno+qreIp5WnyC6l209uwtTgMbYnmpq9U75AMmas1Bu
	 hVjpCOaNxnNCnvikqRtgCqP6SaF2rEqi7HalHY8fy3bVlhs3OHgxxKIY3ieh2cWjsebuc
	 N3wsmLGtRAVaRUBmXXDJeTYe+XGc/vI3RTympO0Mn57BDWk3DRvWRkuRNYotwbPBEeI0Q
	 E7efAr588FIqfnqBEB8UH/8AD/ZZ1riSdcGdPi9p/12du/ryDmbq9eySGaIJrHSLNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140620;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=IuoEIuIblqGI0Qay8UfsAHzdlovdA2kA4ZwNWAR0R6E=;
	b=BCmGrl0UzaQcmMuDufNFrabpfrI3323u/SnNLKibgNNJ0uQlrCjLQbsdXZafDvCRLM/K
	 Mfe8Z+BqlV+6v63QpSSSbWZk6ens6m4BNeqhoBDAT/wOZiwGdba8g6+ZbncbEP2lYbWVB
	 Sfr98c8nuSu1YYXAKIVPxgfdBl7eZeOoAjhR6lOTvRSzdy/lVNxgBGJnqNt57hWEqWZax
	 EINfYxR4T+491mUP1LKtIODHy8oojWLdPceONTSixsn1UtjdWrmpSRIFsp3Zz8RWCUYtF
	 Wd2wIqg9D0aK3trY5LpJer9105eFjucQeiNPujLnGBtoQUq3vuoz7t4ZApjbgoOFfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Me7Ssz+K;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB3E606A31D;
	Sun, 13 Dec 2026 05:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Me7Ssz+K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Iu
	oEIuIblqGI0Qay8UfsAHzdlovdA2kA4ZwNWAR0R6E=; b=Me7Ssz+Kok0eWiho7H
	FEQ/NJtCM4p5XOH05WUeEhV1z9SNdWQAK2uTlreQ5fOJ4VQScM0fou8wQQ4jZo1u
	PWpS/IvYaPpPpVshnjG0JTa3w2IGE+cf1lBcpxQzM/3kyWkB3R/mylyAfIO+1vb/
	SXeKj2MxQMe5wVS82Rct0Azbc=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X0taMB5ryJg2PQ--.51093S2;
	Sun, 13 Dec 2026 13:42:51 +0800 (CST)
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
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next] net/mlx5e: TC, Fix CT label mapping leak in NIC flows
Date: Sun, 13 Dec 2026 13:42:48 +0800
Message-Id: <20261213054248.926697-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3X0taMB5ryJg2PQ--.51093S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKFy8Zr48WFyDXr18KFy3Jwb_yoW8JryxpF
	WxJa47KrykZa48ua1xJa9Yvw1ruws8KayY9a4Ik3y3urnrZFW7Cr1kK347Cry5CrWkJrZx
	tw4qy3Z7ZFZ8Ja7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UO4SwUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RuEJGseMFtgAgAA3q

mlx5_tc_ct_match_add() takes a reference to the label mapping if the
masked CT label is nonzero. mlx5e_tc_del_nic_flow() does not drop this
reference when the flow is deleted or when flow setup fails.

Call mlx5_tc_ct_match_del() in mlx5e_tc_del_nic_flow() as done in
mlx5e_tc_del_fdb_flow().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 142cccba907e..4056d8b73272 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -1456,6 +1456,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
 		mlx5e_hairpin_flow_del(priv, flow);
 
 	free_flow_post_acts(flow);
+	mlx5_tc_ct_match_del(get_ct_priv(priv), &attr->ct_attr);
 	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
 
 	mlx5e_tc_free_parse_attr(attr);
-- 
2.25.1

