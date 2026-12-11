Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973584;
	b=NJ3QbiaYoThbjm7YXAmK6b5fZoH2fJintYfWxLAG1hpw2nR5YSIc7O9QKmRJ6AJVaSKZ
	 Aq7O1sl0AITBhGUl+q+j1ESzPB35NxDkgg5+h3wrfefb5X/p5gcPCGlvC2IN+4DGsyRDz
	 WpEIJIb2VQuBFTvaEJl9KnbPFKhYQuyhKT/J0P4pVnguJjqBMweclXLakxJK3cWrAX+WQ
	 9rItoBjO/cJNduZo4lYE/ds6h5G/pKkvwLLqzVdEpreb041mClUhmCHKHAkuZZ58VXeHy
	 kkY2u0r4pbx0YHbCcLSjnYtAKgrjvKhrCDydr6KiVSMPKhDrN2PL0AFp55s5WXWpbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3dG2cdRnZBosGxwerUnUGHymilsXzvom1jRNbTpVW30=;
	b=S6b4S6ht8meQkiEWoMkMi7tfg9YGlMWd/Gf2dVqEEjEz9LnJuqO1YfTTInmS0JNEUxFL
	 fhBDsUm8HgKzwDWXqzgpzakG7OlhBtrCKTAqgcRwEqkpyW85aZcuxI1X76sTHOP48QxtR
	 syv9inM41sv92woRBpy3utPjJew+V5oOt2VBlXgn66wEffPWIdlQhCs05YNU05R680Aon
	 19oW8hAfSgcCqeRm4xW7IpAu1VGvIeDgigdZUklpUN9NRYy+aHNsPtfkYsnGFAd0Kw66Q
	 iwODv+W2qjWdB2ur2q/WRXsE4IDxkz0fiNHW42aTq8i8hqFB0jitJyZHn7CYeWJbZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=dKdme08q;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37131606A31A;
	Fri, 11 Dec 2026 07:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37131606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=dKdme08q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796973582; bh=b3Sp4pWNKj6yzVsm8CD6tHaCVKSZx5Y5WXa00L2PwxM=;
	h=From:To:Cc:Subject:Date:From;
	b=dKdme08qZ+z71IuJLEAlzJG0MxKh3D6KKbRc9027TY8izyp0bVcVijQea43uU9uKp
	 T1ub5J9+qpsMOZH6oIZuPcMABe91exOZYTG053WVG+ay616672WxKdxLpAkZ8f8O5s
	 oGM++Z6YDmYOEBwMeZYA8UbIIvxEZWXSFwfxUAW8iZ8O3/ByMDg51mRSk+xcVJgdxt
	 jW85UVlxtElBjpDMFo2wNi2r406sMSIlGGgWLGJkmOsqdPhTY8wpw335nWZm591NKe
	 FufXBLb/csAY9KJgAXgBnRwIUZ/W9RBTwBj7AJaLFKQMlqWLiDWLOxMfVyRPbqzOY9
	 CHnt99UOG58Tg==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 18B2D44C0109;
	Fri, 11 Dec 2026 08:19:42 +0100 (CET)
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
Subject: [PATCH net v2] net/mlx5e: TC, reject tunnel keys without a tunnel device
Date: Fri, 11 Dec 2026 08:19:33 +0100
Message-ID: <20261211071934.1730398-1-acassen@corp.free.fr>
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
them there, for NIC and eswitch flows. Both checks take the tunnel keys
from one mask and can't go out of sync.

Triggered during code development while preparing a generalized version of
earlier GTP-U work [1]. Reproduced on ConnectX-7 with firmware 28.48.1000
without kernel changes in NIC mode and on the uplink representor in
switchdev mode. With this patch the rule is refused in both modes and rules
on VXLAN and gretap devices stay offloaded. Not tested against kernel
selftests because none offloads tunnel keys on a physical port.

Fixes: 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector keys for tunnels")
Link: https://github.com/acassen/research/tree/main/UPF-flow-steering [1]
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
v2:
- Share one mask of the tunnel keys between the supported key check and
  the new check, as Mark suggested.

v1: https://lore.kernel.org/netdev/20261209154503.252869-1-acassen@corp.free.fr/

 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 142cccba907e..01a5d2478bcd 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -2690,6 +2690,14 @@ static bool skip_key_basic(struct net_device *filter_dev,
 	return false;
 }
 
+#define MLX5E_TC_TUNNEL_KEYS (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) | \
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))
+
 static int __parse_cls_flower(struct mlx5e_priv *priv,
 			      struct mlx5e_tc_flow *flow,
 			      struct mlx5_flow_spec *spec,
@@ -2732,16 +2740,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS)	|
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
+	      MLX5E_TC_TUNNEL_KEYS |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_TCP) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IP)  |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_CT) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ICMP) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_MPLS))) {
 		NL_SET_ERR_MSG_MOD(extack, "Unsupported key");
@@ -2771,6 +2773,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 		err = mlx5e_tc_verify_tunnel_ecn(priv, f, &match_inner_ecn);
 		if (err)
 			return err;
+	} else if (dissector->used_keys & MLX5E_TC_TUNNEL_KEYS) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Tunnel keys are only supported on tunnel devices");
+		return -EOPNOTSUPP;
 	}
 
 	err = mlx5e_flower_parse_meta(filter_dev, f);
-- 
2.43.0

