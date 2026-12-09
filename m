Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831118;
	b=3mbir1Q3A7fSuB2jJWbrllsF+r8xioB2gyniW8FkeD/HIxSV2ytquKcoRXxs3p9sxsbf
	 SiK43PPIRhFQ4DTyfFAzbNjmawbqYFhATy3P7NTWsGwD55G+MceQT7O43Se0Vepuda44/
	 QOnFseuEhecCQn5h4QIazUbzCPxP+SzvBSOc+g+umWxnwAvkYVeNZViTgXUVEwBSI0HTr
	 ovxqtCGFHUSihyCyw1reWpIDL/Gbsg7MTR7alzcZ1szpfB8DVpwe+Zzqh8hsknD97c84j
	 E3tKS0AP9829eMZbJ7pg5WzN+H799r3oBWEtvbRfotqSS7u0zLnV+VlI8Zowp9UKacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831118;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lWEnThWI6yBazD9UfkbXv5HELeHLoOwespsDglPjsN4=;
	b=RiR0LQ/PVQmBDdEpJ6hiwm3kTl/+Rq50SQ+ZGyEI5rntENIEFYeTniFccajtf3FExblm
	 udztbX4sPsGo9faRDNo5qDoss4Me1BnHBMMKyo9iqWU72kVldD0ZpzgSS03/1agMzvsvH
	 P4JWbktBCmhtWDaCxvxLBXG8fd6imcCsR0vB1aAbSjzpOT+EwSJ4akevtijq0x2CMqjOD
	 1XmAJTBYPC2/9BXeS7JtquaSqT7LboJZ5N8sq/G/B/p3+TsRqvd80Oykztxquu5mrMtxe
	 PdrhKiGsunVefPw6U15qsrARPCvND0qq4pItPWi6UcDbiscXffieCdN9O53mL/BN17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=IflNi3W8;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17375606A32F;
	Wed,  9 Dec 2026 15:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17375606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=IflNi3W8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796831108; bh=RAR3X1wr+gyotaCUXqJQB7mwdL6CSJDpWSwmdvng7GY=;
	h=From:To:Cc:Subject:Date:From;
	b=IflNi3W8EDGvtcbWKdceVpdbRSImFxYU4fyn/610NtVMO8NooPLcmJ5IHmukAALq9
	 NpHVcSvpEdvkeGZNC7+Mxt4orj/vZl7PGRqMPIs3hVP2W+LW3hMCz8Yl2CmEIgvV4B
	 JtRFPRsctsP9goIUmt4qFbrVsMiMSCybNM/zbXQmm/ikPFhLNsloYVPQ/MrG0yXsi+
	 gHXUgJrZilGg8+RnIwjx6FkAh1YwxBonObEt/1piwPI+DdOBP6iXLCIKNeBa9gotH9
	 7oD8Ky9btRb7h0iA5b63rJIWxF5Adwx4XxSL3fp+QXtSEVRb9HoEXJKBFLoyOCbiGA
	 xTTGHN6h1Ig/w==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id AACC644C0708;
	Wed,  9 Dec 2026 16:45:08 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vlad Buslov <vladbu@nvidia.com>,
	Roi Dayan <roid@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net] net/mlx5e: TC, reject tunnel keys without a tunnel device
Date: Wed,  9 Dec 2026 16:44:57 +0100
Message-ID: <20261209154503.252869-1-acassen@corp.free.fr>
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

The list of supported keys accepts the tunnel ones but only tunnel devices
parse them. On any other device these keys are silently dropped from the
match. Following rule is offloaded as a match on all IPv4 traffic:

  tc filter add dev eth0 ingress protocol ip flower skip_sw \
      enc_key_id 5 action drop

Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
keys for tunnels") stopped parsing these keys on other devices. Reject
them there, for NIC and eswitch flows.

Triggered during code development while preparing a generalized version of
earlier GTP-U work [1]. Reproduced on ConnectX-7 with firmware 28.48.1000
without kernel changes in NIC mode and on the uplink representor in
switchdev mode. With this patch the rule is refused in both modes and rules
on VXLAN and gretap devices stay offloaded. Not tested against kernel
selftests because none offloads tunnel keys on a physical port.

Fixes: 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector keys for tunnels")
Link: https://github.com/acassen/research/tree/main/UPF-flow-steering [1]
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 142cccba907e..453e3cc728cc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -2771,6 +2771,17 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 		err = mlx5e_tc_verify_tunnel_ecn(priv, f, &match_inner_ecn);
 		if (err)
 			return err;
+	} else if (dissector->used_keys &
+		   (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
+		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Tunnel keys are only supported on tunnel devices");
+		return -EOPNOTSUPP;
 	}
 
 	err = mlx5e_flower_parse_meta(filter_dev, f);
-- 
2.43.0

