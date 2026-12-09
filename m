Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832572;
	b=AzovjG95hQWEwJe60c5sLL3F5koIhovO3xXRcoxZdx/7Awqs9HIi//oDKp9jlZiBqE43
	 QZkDDxfSOzJzTYZgbFTS9BhWy7NxKJ77wntKnsm0DRUzfD+0IkTPu2FDNPKFn0lr82ozR
	 N/xC6R1A94LKL+GG+JilsQi+g3mh/G/jS29BTuVGRXqxSZ2ctp8gm7R18EU09GUOCSImh
	 utrVbR3h/uEwDb4Y0Knwjye8trqJN0+CHZM6hHvSn+ivcMgeq8TNQhiSotQVqEVV57UVC
	 XzaseG+i/clkKHvt9tAxNLdqlk1C4vOBCFMgVjpSN72EVIW+KOJkq5djv/5jY/tKGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832572;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sJW7yGolAKlWJagqm9qz0ri/Z3GXC7wuqKJ182aGoOs=;
	b=LJC9h2HdOwTuoXyBB4nqvbTI84CXEGH5Mu0PWOG+RTlb8lJA089pC0I6wCCkymBu8y9G
	 wwSpreubzdZkiNtbQE1tTOME3ievFIr4Hky5P7rdX7VcebxAWMeeENS0T+b3a9eZGm4WJ
	 Iw0qFwjVyLX2LCKCeV/en7788Y0kB5kPiTlIPGTbuGQalZyA+ExYfRC7ZiyGzmF1IVoJL
	 NCqJBMGh2ifweyVvYqGjFicWlzDllVkbq8aR0zZyaD+scIOUOEAhM42zH8uN8HtqUS7kG
	 0c+LQI6I/BcJScBwhWOOemmL7C7ZE6ciw4lImNlz+sRJspEftR5EeHN9UsVGFtRNR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Pi7Pcp03;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E8A606A6A1;
	Wed,  9 Dec 2026 16:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E8A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Pi7Pcp03
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832569; bh=QW3VNODkmp6napJLzAofFOOH3L8QZ/TYq44zou04YYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Pi7Pcp03Dl2puDnbiSt1ZQMGiAtxzZnxqJXXXjYeZgC8lxDh21BTp5TVR7LhDCC0E
	 awMsDZjwhOwmbzWag4fC33SWJ3fcx6N0p2lORaq/0mtQwDguR9GlcK3FazeCewYeXK
	 J2m+1a6/F2TkmNFPlwd6WWlCwYPLULN3Ae3dkgAlt0be857brXZWItEiC4bWexRhEk
	 4VaWObeq7eIkO90Em1DxxgHXfWizCmFtE7G+QJI0Zwytgfw/xJDFWymLFrivrLZ6a0
	 fj27d5EQDKmQX8wQyMmW/eZpAGzsTm+4ZyH0X/+Yrrg7qWmg54skWbAazh8SM1xC87
	 IhcgYoziRD7MQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 6F53844C00EE;
	Wed,  9 Dec 2026 17:09:29 +0100 (CET)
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
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 5/6] net/mlx5e: TC, match the GTP-U TEID in NIC flows
Date: Wed,  9 Dec 2026 17:09:18 +0100
Message-ID: <20261209160921.274900-6-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209160921.274900-1-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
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

With skbedit queue_mapping, one flower rule on the GTP-U TEID steers a
block of sessions to an RX queue:

  tc filter add dev <dev> ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 gtpu_teid <teid>/<mask> \
      action skbedit queue_mapping <q> skip_sw

Program the key in the GTP-U TEID field of the misc parameters 3. The
flex parser reads it. The ip_proto and dst_port keys that flower requires
stay in the match. Without them a rule on a masked TEID of zero also
catches all other IPv4 traffic on ConnectX-7.

Only NIC flows take the key. They are the ones offloading queue_mapping.
Eswitch flows can follow with a user.

Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
flex parser profile 3.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 336b3c8bbb5b..3dbe2d2cf2f9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -2750,7 +2750,8 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ICMP) |
-	      BIT_ULL(FLOW_DISSECTOR_KEY_MPLS))) {
+	      BIT_ULL(FLOW_DISSECTOR_KEY_MPLS) |
+	      BIT_ULL(FLOW_DISSECTOR_KEY_GTPU))) {
 		NL_SET_ERR_MSG_MOD(extack, "Unsupported key");
 		netdev_dbg(priv->netdev, "Unsupported key used: 0x%llx\n",
 			   dissector->used_keys);
@@ -3142,6 +3143,28 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 			spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
 		}
 	}
+	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_GTPU)) {
+		struct flow_match_gtpu match;
+
+		if (mlx5e_is_eswitch_flow(flow)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Matching on GTP-U TEID is only supported in NIC flows");
+			return -EOPNOTSUPP;
+		}
+		if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
+		      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Matching on GTP-U TEID is not supported");
+			return -EOPNOTSUPP;
+		}
+
+		flow_rule_match_gtpu(rule, &match);
+		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
+			 be32_to_cpu(match.mask->teid));
+		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
+			 be32_to_cpu(match.key->teid));
+		spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
+	}
 	/* Currently supported only for MPLS over UDP */
 	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_MPLS) &&
 	    !netif_is_bareudp(filter_dev)) {
-- 
2.43.0

