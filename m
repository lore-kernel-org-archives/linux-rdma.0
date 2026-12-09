Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831212;
	b=SNHcor5xY/ZPme8IdsOWZNjAqOvDPUagz0f2gPWloB2ZH6fcnoL8sr24ZpOK806vDO4h
	 cRucQ5qhyXL8KHpEovCv/QdfQgxoLnJOvKsRHq9lGMnVjq4oPhVgTUUlS82Qm3zDPI9op
	 wBHsYWUShAy/U1oL2WwiGWJ3VdZCxQkjsyFh9MNNA7hKfDQL/WJgUGpn1671VxiGbFSkq
	 IJIMIxol+n09Ahx8ZQK9RTggGqdv308TgyatP6HWR7HJzng7iv17Endlkjt9tUJ8kTrTX
	 Jqso7xTHf98JDF9Nt+3rd+uNEZvY3vq4r4o0hFJA6ugva1kftCWrKPu0Q1RLq5+2qWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jgcWZFVp75A52yQogRG9W85qlHQ2o9f1qm2G7kT3ovE=;
	b=Jy6nEP2aYJNpRCge2e2Lu+yGYF2oc6ZBjY2Wqaj6BUzqj97IFjDsq+q5/pm11oV/CwFh
	 JCnFavgc99gXi7dP9aCPI9YEgs7Qfao/i4ZgWTBQigCK6ls4wMpL8yi8lOx0cFruGsoNs
	 9NZ4vMXtMYSaLNyYg8FDlrH7+H6brX32sQ8URVkC+V9J+o4FJ5w3uFcuFZjUzLIfLyrVA
	 KIB50FJUQgYqFRk04vISNTBukyMRRhTw59Uuz/FVkMm1yAMCyz18kYfzYF/eWQTMtXT0n
	 P8StHes07GhUd3/u0ny4kd9u3HFoe+nGxsK9Q80rSQZt4OhykPb8shHV4DnYZKcKpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=naGPGTCZ;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704AD606A330;
	Wed,  9 Dec 2026 15:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=naGPGTCZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796831209; bh=w3nJkH1KxRfrNpNVTp6guNO2UP/sLby84Hgn9APUBzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=naGPGTCZLLHhWI9VcwReva0a67Ia7KDSM4MxdDpb70G1mGrWLtZUyPcbrnErbuy3e
	 sADpDlzJY1Pg91w2p9Ejf2kj9kpq31w/RiCCGkKf7GV3Z95pgstG73xu5QFrqWCy/I
	 HFtU6dt02RxUinxCOBWQjqwgHpriL1K9jXEvi/99Q1DFqo9P2mR3ik2nk+lw+XUqgt
	 DeWVwoQuRgQOBS/VvgiD8XXNPoEfilI1K5pwzMGH70Iexx/SyKHY27KX6sQVZelhPb
	 E1DdhwoTYk0Vw4W/YKBTTjLnqmRvfXWlS54WyeB5t5iD6bNF81lE40QOWn5bTFZg+9
	 T4ef/f5ncFvzA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id B28A544C0204;
	Wed,  9 Dec 2026 16:46:49 +0100 (CET)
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
Subject: [PATCH net-next 1/3] cxgb4: flower: refuse a tunnel key wider than the VNI
Date: Wed,  9 Dec 2026 16:46:40 +0100
Message-ID: <20261209154644.254476-2-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209154644.254476-1-acassen@corp.free.fr>
References: <20261209154644.254476-1-acassen@corp.free.fr>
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

