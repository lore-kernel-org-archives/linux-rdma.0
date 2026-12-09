Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831212;
	b=D5pryIyFuFC3GIE+DCWllzxac/5cJEJzimApiFBNHiH9VxWvHzZDEmtrlDN28I3p4HLg
	 ZzGDCjkBERtX7uBkdnQqWJKU5h/zxHmowZA+kvQMiT0GcjsHqhtDLXQQe7ngPIvyAWITA
	 RbERSQhlL1i/nILMlbRdEnNL/acwwVJpz2oekWcwAMDBfYA9kHIVBOk5RBQmVAXIcONec
	 hYQA26PDegsPHzS3+b8YSxLFXCzaZ3aiJe5pG5hSmMcxfOm9EgtAAQ7SewtrTFQTI6/sM
	 NtPJUn7BbYTTgaMKmrmwPQXEfzmi/aZyMR0uvZA4lqCcdkTsZNWhOZN/50SFdBretJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thaYXgGPxjovZ3hgmL3Dq6n8q5xn4xQIP/KowSIOEe0=;
	b=v17v+DIOnxuBQG6EFUyi1WWP++TmuP22ZKIPxPSuxCPPUNJkWA6rAG2G7FuKbcMenVUT
	 J3GeBA6D9Ws3u50hLgc7G7Nebt3PL00Ws853+2EHo5z71tsrb0va9HjCaa1v29tczfeHD
	 fAsm+kMn9m5KtHtUGKKGocZ1zKfjOFqWUl+NgJNokW3u06hv/rylMum7KaCIjpCfvF22E
	 DTN6XzItb9V6X8Cxhrt3Val+Kdi+U/fmEruDTgPz7Mo4f44oT7iW3cYaTh1dj1OtmTX62
	 FeWj8QaB4iZtLK6+f5mnaYFcmxIvL9bBlZsHFaSrd4AzIDtkHR1Ht7iUDU/VCIwzzGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=P5YSGmCc;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE110606A338;
	Wed,  9 Dec 2026 15:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE110606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=P5YSGmCc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796831210; bh=W7NKiZEvWOydx4OiWOBB4ncZ76hG2o2QJgsDmbGnQOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=P5YSGmCceal96NN/E15B2ijMXt+AmXHjk/lpqb26RczVqmxnvpUdhCMCcpsnuY6/W
	 BF7uSMQgkOP8XsoKVtae6LxNbJC08bYPwISAkyYU0nAfKpuSjzqF8Da6+hc9+Qh7Mg
	 cudWVpmEdYSCDWuL1C6jQ+QL5QyW0Yult9t3mY5Hm9cBz95XBslJaSSKxkJ3ccZBon
	 GTtPfOwvZThSuCnLUn8inhnOwMReBTE1JLWZPAwmCTcCGB0A0xelHnuUGnb5VxL4tt
	 zNAKp6pAbmkmVDviNYY1XhHshhfYoOwVULleSmsYPFhN9QUzOdbo0F9NKDlTuKIget
	 aznJPRqAGto/A==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 0644644C0B70;
	Wed,  9 Dec 2026 16:46:50 +0100 (CET)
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
Subject: [PATCH net-next 2/3] nfp: flower: refuse a tunnel key wider than the VNI
Date: Wed,  9 Dec 2026 16:46:41 +0100
Message-ID: <20261209154644.254476-3-acassen@corp.free.fr>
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

