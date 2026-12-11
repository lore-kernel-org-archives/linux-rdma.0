Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973806;
	b=MrBJRPOHlJEjkhVh0JguBI2VoOC9bI/CLY+LKDMrXBGG907nKw85js0TzCUElhoS5nc0
	 oks8naZPvJtnxCzzM8cZsozJ+Jbf5W96vaAX1aU9tyTFQ+VePiTcb2gUIZxLaBB4BV2wi
	 1SNyPetR0J+zQUNlkwtoJfMazzSDaMIBXKrX6mi+mdChrITTMzCMaamhabvwhQbtxKXsu
	 +gy4ws3zPk3iWRnyTMkKO/Bjxx3aV7K0VeCyTgpI7SMNdhiGrbZkq9jIghXoOlKTf3ebd
	 U+EzEvryLS1DxbJrpevGL53ruduWlk5yAE1RgPpbkE0croTT2kQ8ypqJVHi0rK+iZqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6BKUyCBwMJ2tkAMcCRXLUF3peSVjGGgFHYPGnv9uGcQ=;
	b=AtmOyX8Hp4CMiYCcMvoDmsYQuxiWbUW9VaiKm0SuW0VVUKM++o2psWAD82KxtVNHLbH5
	 vXorzC60tC6FYDO01Lxfnn3C/YeDT6ReIGUcbQEtWITw6u5fEFxLSKIXzvEVZwW5BTxxL
	 EHbj4iZe2UKmM5rp2xfrKHUwO7C0Hblbc+pH5xL/K8tTrQRMrZB+50IXfWATDeKGuV9/L
	 wzCkNwHeicADQruym2lcF1bDHsXS0fFS+GVvqMFmeQp/bp1rOl5rMKN9hbnN9OD+CCUhU
	 DUGJhQLMpCy9JUPSPymvwtj7iv0P/VfWAGUGoPz40PNbBVh5MpSn8vP96Hc8uHH1cyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hCeOUh2P;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ADE606A32D;
	Fri, 11 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ADE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hCeOUh2P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796973804; bh=v+7iREULiM0jc4Riv2FLL56j6RyiLaj9wIN/nldM+xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hCeOUh2P7vo2u4BraufX3jzzSJwvXv5GwmuWAW9Ty45yIZmHxoCKscD0NaUDgPBsz
	 iaDHS2hQp5RBYdp8YTlksTdVUsqZqAy+vpEWA8jZdB8wnK3S6rqQrDngBQfi4WLI15
	 JUkkswLszkKfNBdee3aGtlPIfrPUqaQQqGv8TKtRTOomnc/bGXS15BCKTXyMS3slaC
	 2VWlBkN8urD93yOwOJbFcQP4tzfeaE71Febzs/HHuhnmbTsIIzrje3y/ztm8VieIuk
	 mh+s9vOkcD0k7OwepZIP7ygs+D1VrsWAt1xFQVT0+LgGeuPtFLOCTL7c8jRgnUjewh
	 MKc6mOrBo29xA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id AA02144C0325;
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
Subject: [PATCH net-next v2 3/3] net/mlx5e: TC, refuse a tunnel key wider than the VNI
Date: Fri, 11 Dec 2026 08:23:14 +0100
Message-ID: <20261211072315.1733689-4-acassen@corp.free.fr>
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

VXLAN and GENEVE flows truncate the key and the mask of enc_key_id to a 24
bit VNI. A key above bit 23 selects the wrong VNI. Refuse a key that no
VNI can match. GRE keeps its 32 bit key.

Found by an AI code review agent while auditing the users of enc_key_id.
Confirmed by code inspection. The wrong match was not triggered. Tested
on ConnectX-7 with firmware 28.48.1000 in switchdev mode on VXLAN, GENEVE
and gretap devices.

Fixes: bbd00f7e2349 ("net/mlx5e: Add TC tunnel release action for SRIOV offloads")
Fixes: 9272e3df3023 ("net/mlx5e: Geneve, Add support for encap/decap flows offload")
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c   | 9 +++++++++
 .../net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c    | 8 ++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
index bf969212cc77..102403ba87c0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2018 Mellanox Technologies. */
 
 #include <net/geneve.h>
+#include <net/vxlan.h>
 #include "lib/geneve.h"
 #include "en/tc_tun.h"
 
@@ -141,6 +142,14 @@ static int mlx5e_tc_tun_parse_geneve_vni(struct mlx5e_priv *priv,
 	if (!enc_keyid.mask->keyid)
 		return 0;
 
+	if (be32_to_cpu(enc_keyid.key->keyid) >= VXLAN_N_VID) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Tunnel key does not fit the 24 bit VNI");
+		netdev_warn(priv->netdev,
+			    "Tunnel key does not fit the 24 bit VNI\n");
+		return -EOPNOTSUPP;
+	}
+
 	if (!MLX5_CAP_ESW_FLOWTABLE_FDB(priv->mdev, ft_field_support.outer_geneve_vni)) {
 		NL_SET_ERR_MSG_MOD(extack, "Matching on GENEVE VNI is not supported");
 		netdev_warn(priv->netdev, "Matching on GENEVE VNI is not supported\n");
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
index 467fbe43b89e..1f812e8be6cd 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
@@ -173,6 +173,14 @@ static int mlx5e_tc_tun_parse_vxlan(struct mlx5e_priv *priv,
 	if (!enc_keyid.mask->keyid)
 		return 0;
 
+	if (be32_to_cpu(enc_keyid.key->keyid) >= VXLAN_N_VID) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Tunnel key does not fit the 24 bit VNI");
+		netdev_warn(priv->netdev,
+			    "Tunnel key does not fit the 24 bit VNI\n");
+		return -EOPNOTSUPP;
+	}
+
 	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ENC_OPTS)) {
 		int err;
 
-- 
2.43.0

