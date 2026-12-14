Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271318;
	b=rvJwL9vvjA2O8eMNHMgZYLzj4Ilb03DKnZOKLLdzuUif8H/heuNEn5xQCbUEfTcViYET
	 oKftrBHRCF+FRDpYzwBFh5xJU/7jdGqsMwEMSarLp1okZFgfEp8bPubacwkDTULS4ppZs
	 g2ESURGsJu1AxAHtzbWkas/Gzv3FkherowHtGnB7cKEtFfx5Q+bQjtgaBSFC8je1ohLXV
	 cFIuEqOm6y5WkNVSyDpjK2FxDvklMN1u6klS904xiZKC67VfFM3wyNdMp2ccC2sqLJN+y
	 NdELTLQ+mepjQB0BUhVxfctAhnH0TNQKpY/U5042GJvmttcKg6bnGU4IUVsivnGonvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H76JxVNKIQRAgs3Td3YhnMCD+2GaSDXYctIZ6pvzHeU=;
	b=KHTMSZbew+Ph/A22IxjEXiV8RMT4B4TL447w/rZZuWlSxmSpaWLyVlJqwohvYOFU6mC1
	 N2SdjiRD9XfGK0CVNJn+VuuwhRKkahH7DWtEPOtNwhFHKg0UdyHwoZ5ltfH6HE59U4mLN
	 C1WjagIxHzCj3u+azux7LrgqkFS7to8Y8GLTHzWO01yDa/g0JJ8PUCACcObsweIrlCTJJ
	 CrOSmf0DALHJ46QKzMXwbtzUdOd2cM41ZuUc0RPwfuggtnzHhHbOXktKYFotiGSNdmrkZ
	 EegVGlBmECSKKjLo1COxRshevH8np4d7ZtT/zEHfSRkGDgdCBKObDDZvt1nA+mNAHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=djoI01VX;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1B5606A69D;
	Mon, 14 Dec 2026 18:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1B5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=djoI01VX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797271314; bh=juOuqd26EeC0e4DxImGfvnIfwMy3p9Un/EscOrHY7dA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=djoI01VXRRGeQw7rYQ3d0zTnZ3iqvqCwlvoAbDPmwWtp/fYc1/E6LBjGl3zz+7lTm
	 yF0Xw13RhxEPgGHY9ZIvsvNBDF+pogYr7LxLziPLJTQMnxEUfSxpn0wyXDAtFX+0Vw
	 vuCkVngQ0Du22FPvjN3GkHwEQxe7HIPwANdpolLzvVO8LfIsOHSmEfD/5G3BM9K3hg
	 wQJOdYXCtI6RCWU0Qa/wnUmsOMJgK7hXAv7ctT2yo9Ec4wfBIPbFkLb0/i9LokdFEQ
	 5Cn2RkNbSsGJvxmBfcRVJjthYleUtvyRn201M8zHsRMfM6cxLRtO4zuDCRX604h9I6
	 CqNVxM6+9om/A==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 6B75244C6E47;
	Mon, 14 Dec 2026 19:01:54 +0100 (CET)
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
Subject: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in NIC flows
Date: Mon, 14 Dec 2026 19:01:41 +0100
Message-ID: <20261214180145.1290933-6-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214180145.1290933-1-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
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
catches all other IPv4 traffic on ConnectX-7. Unlike software, the card
does not check the GTP version. Only version 1 uses port 2152.

Only NIC flows take the key. They are the ones offloading queue_mapping.
Eswitch flows can follow with a user.

Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
flex parser profile 3.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 336b3c8bbb5b..12a7847c6d0f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -2736,6 +2736,7 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ETH_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_VLAN) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_CVLAN) |
+	      BIT_ULL(FLOW_DISSECTOR_KEY_GTPU) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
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

