Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973806;
	b=Ert+PFJz/Nm/d+brqPausz8mP8tlAo16GvPgtjFGdw2OLqJp9+7KrYsXTrKTdRcecmAf
	 vL2PPIxFe6UZ+62NleXJ9uJb9a6Vii/nufkFB0hHAW/QvKKAh+Jqlab+ZCFNtMPKLFS2T
	 XqsgY4+E3rfO+1kcLxGDY/EyGrySRUvLIfqzgDYqM9NqAOiKGX5n5uYkrD/b3iMOlhGTx
	 dyrMhw95qPMDSH0AO0QKr2J3Rzudt9zA2C+ooa0mMXIbOz/I9P20j+guJkCoZTh3GPrPE
	 lRa3SIxbkamGm7YZ3DG4WObUkPEB5F4/sdJNM55rBEoxYmvBCdl7X6UFyfZljYNLLBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jgcWZFVp75A52yQogRG9W85qlHQ2o9f1qm2G7kT3ovE=;
	b=U51RszkQLJi4GM1faSn6I4WFMHGYCgYbf226Wc7g3yFVt0F0R1CzXmK6PEBCsI3PmeY7
	 XlDpqVqpefnsIhLxIWz5sPifYzCc217KBkZSnYCw8zMK6HKLW64jIJYGvdDSUoPPkerBT
	 uySLhJn8eeuBxCXoR3yQOnS5OwxiYN9e7zVh/9HLWWnO8SpCk7MhyiY6efKxiazmfef8s
	 zH3uTJ3xjpCN7xRXaww3+IPT/CHgdGNKPUXVdaD5r5GfoAdAjOYOIxQCpXnyMlne18fEF
	 G7BWPpzN5VhAf/2xI9hldrYJFyWAMiD0tLQq199mC0bJqfw1pAq6FVJjlaflCwqbSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=lktu3FDp;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CEC606A31A;
	Fri, 11 Dec 2026 07:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=lktu3FDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796973804; bh=w3nJkH1KxRfrNpNVTp6guNO2UP/sLby84Hgn9APUBzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lktu3FDph/2WquSKeYkNRTRbs4L0PftByfPokYMOc4BE7U92Mjr9oenASmtErQ11C
	 WERjHaIwtjh8bOVHI1Gm9N3mbbyfRFMAWHXWJ0bSXUDXo1oe5S/3OMGlQ4NCNjiw4m
	 tl1b1XVwklxBQHOyK76FHXUp4QBklArP/BlKnin5UqGlnBM+mjE4e6TYKLfdjtnpuJ
	 y35UarMASr+pCDSY06hH+8dGKnoQ8jUGVU7Y6ep3aMFV+4pNUAKOdh+K7QvUOvnbxr
	 k137tYhrWjiwsdv5hWOJpZZQYeyzyJdLXXMEN/hbmHFWxD9VIYsggclZe9g7KP0Rr2
	 6SeFIdt7Z56UQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 10D7444C02F1;
	Fri, 11 Dec 2026 08:23:24 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Potnuri Bharat Teja <bharat@chelsio.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	oss-drivers@corigine.com
Subject: [PATCH net-next v2 1/3] cxgb4: flower: refuse a tunnel key wider than the VNI
Date: Fri, 11 Dec 2026 08:23:12 +0100
Message-ID: <20261211072315.1733689-2-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211072315.1733689-1-acassen@corp.free.fr>
References: <20261211072315.1733689-1-acassen@corp.free.fr>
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

cxgb4 holds a 24 bit VNI and truncates the key and the mask of enc_key_id.
A key above bit 23 selects the wrong VNI. Refuse a key that no VNI can
match.

Found by an AI code review agent while auditing the users of enc_key_id.
Confirmed by code inspection. The wrong match was not triggered. Build
tested only.

Fixes: 98f3697f8d41 ("cxgb4: add tc flower match support for tunnel VNI")
Reviewed-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
v3 of the tunnel key partitioning series also refused a mask without VNI
bits. That check is gone because flower always gives enc_key_id a full
mask. The key check is the one Potnuri reviewed, his Reviewed-by stays.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c
index 3307e5042681..d9a509be5c51 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c
@@ -316,6 +316,17 @@ static int cxgb4_validate_flow_match(struct netlink_ext_ack *extack,
 		return -EOPNOTSUPP;
 	}
 
+	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ENC_KEYID)) {
+		struct flow_match_enc_keyid match;
+
+		flow_rule_match_enc_keyid(rule, &match);
+		if (be32_to_cpu(match.key->keyid) >> ENCAP_VNI_BITWIDTH) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Tunnel key does not fit the 24 bit VNI");
+			return -EOPNOTSUPP;
+		}
+	}
+
 	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_BASIC)) {
 		struct flow_match_basic match;
 
-- 
2.43.0

