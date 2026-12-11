Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973806;
	b=zJ3+U78TrpESxGaY880UGa+Y9VyS/TkoMygVDtrycXiAamc8LPH4b2CgPFfpHztDe/0L
	 xeK4ieZ3PmLcVeYU3xa4KLSfsIcKF/cxNqFrSSk4BmlmB2mzFJnIF7gF+oGSpFrVVOX9B
	 5UbruGvGapzJBIweNwo2g1FkNWI2jRZbBm8bY+nlLrh+LX/y3QLqR108zv6lA5UgXiVW6
	 105Oc7hWgdEn6tHDaoaPG2I8r5vvII1lJ7hdGjGhV4jzD/m0Kblg81RVvidwlVy0LYtUW
	 YjTgEM1uplHVvmvvSxev/Luc4ZZgacSss9qJuTZncxtaUTpkIWKtOiHDxjGlYANsipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thaYXgGPxjovZ3hgmL3Dq6n8q5xn4xQIP/KowSIOEe0=;
	b=FguLH1llze5QBFPBFqrBN3/Kv66ncy9ct7zZ71ZyAfnVKAy3QMOU1UdlgDkHukkZzhpB
	 2RrGHWvTnH8EOUVvuJEJV+I1jx3Pu3VXkNzqOaxFZba9ygzxqNqHxUUztnmx2ACGA3K+c
	 n9NTBc/neaJOmjgMviMxXCUFkYTcNKMgE/LGPL/QgLfzGmfNwB+CniLbD8M9OI+mz/aLM
	 K52/qbfVs8V/AA3rjEC4MCP1zgvRWp9xabboa+vtnZs2PAX/h0GV2dg2E8ce31r7GBLey
	 KD65vq8Pj1oozPOr4ZKjweKXjb9VpmDQFRgUraz4iyG8ooRFqKIyxn5sw3LO2r36Lgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=iZ7bJOY7;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22995606A325;
	Fri, 11 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22995606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=iZ7bJOY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796973804; bh=W7NKiZEvWOydx4OiWOBB4ncZ76hG2o2QJgsDmbGnQOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iZ7bJOY7VRWyqmk5Blj052QbuNwBRqWD/B3S1Yy79FaqE50D2rR7TwCiWh0CN99CN
	 RsTBD5O7vJO88DwV+Cwll90irCBFz251S8WJWhx8gq/b5TBhwM390itR4wKgJy6eFJ
	 BG8MSbGQfBpJ9RH1og7qrSSPlgzcoh5aiBV0G3Zbs2io5YQumdb6+ahHGOaxLo4n5e
	 ScDUyVTWtlxnM6h1grNUKXKi5TXIBeZTM/ohIDGp9fPDNEmpeDdbw8QkTf7MPi6xUe
	 /1VpZYv3Yvo+1Wuqqp2pkYkd7WTg9A/NylcmbHeulqOxSkTTBvqM1NpilHUJPuuz4c
	 m9/jqbbSxTM9A==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 5B44444C0315;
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
Subject: [PATCH net-next v2 2/3] nfp: flower: refuse a tunnel key wider than the VNI
Date: Fri, 11 Dec 2026 08:23:13 +0100
Message-ID: <20261211072315.1733689-3-acassen@corp.free.fr>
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

VXLAN and GENEVE rules shift the key and the mask of enc_key_id into a 24
bit VNI. A key above bit 23 selects the wrong VNI. Refuse a key that no
VNI can match. GRE keeps its 32 bit key.

Found by an AI code review agent while auditing the users of enc_key_id.
Confirmed by code inspection. The wrong match was not triggered. Build
tested only.

Fixes: 611aec101ab7 ("nfp: compile flower vxlan tunnel metadata match fields")
Fixes: bedeca15afd8 ("nfp: flower: compile Geneve match fields")
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../ethernet/netronome/nfp/flower/offload.c   | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/offload.c b/drivers/net/ethernet/netronome/nfp/flower/offload.c
index 161190200dbd..a560cdef8d23 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/offload.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/offload.c
@@ -150,6 +150,24 @@ static bool nfp_flower_check_higher_than_l3(struct flow_rule *rule)
 	       flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ICMP);
 }
 
+static int
+nfp_flower_check_tun_vni(struct flow_rule *rule,
+			 struct netlink_ext_ack *extack)
+{
+	struct flow_match_enc_keyid enc_keyid;
+
+	if (!flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ENC_KEYID))
+		return 0;
+
+	flow_rule_match_enc_keyid(rule, &enc_keyid);
+	if (be32_to_cpu(enc_keyid.key->keyid) < VXLAN_N_VID)
+		return 0;
+
+	NL_SET_ERR_MSG_MOD(extack,
+			   "unsupported offload: tunnel key does not fit the 24 bit VNI");
+	return -EOPNOTSUPP;
+}
+
 static int
 nfp_flower_calc_opt_layer(struct flow_dissector_key_enc_opts *enc_opts,
 			  u32 *key_layer_two, int *key_size, bool ipv6,
@@ -411,6 +429,10 @@ nfp_flower_calculate_key_layers(struct nfp_app *app,
 				NL_SET_ERR_MSG_MOD(extack, "unsupported offload: ingress netdev does not match the expected tunnel type");
 				return -EOPNOTSUPP;
 			}
+
+			err = nfp_flower_check_tun_vni(rule, extack);
+			if (err)
+				return err;
 		}
 	}
 
-- 
2.43.0

