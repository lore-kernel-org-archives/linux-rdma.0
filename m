Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832571;
	b=vB81TUAl1a2fZsdDCchkYi+dL77eiOp2YyMLBQHo1qsvaK+qdfSx0+KjhEj+eWB/yoSV
	 dZXZ7kVzam9G85us5lvjaaVBmLYn+Grf+6k1QDfwFhii9qONe0evJTBHX7oCzdCIu0y8c
	 m3m27UQeRVGKJ9EmsqlL1BHLGpVuJPJ0CeW7N/cI0swE5coqM8/O/SFGcx9HKca1Ek4KT
	 0Q8o/QSIoWwWPqx6q7/9rduyywERG9jXveze7+y7Y4OR9zaKh9zl+a071lMVBR+BFwGdn
	 Fa1bZrouU4KYtEn3eaE7b9vOrbqMNEhFgymREYRqKVYvJY8zKqhiINrgWYzqGNXtPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832571;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TOEu2ePIzkDGkn30GAaY+Vocm+rjiyYBAG4fhZu99R0=;
	b=FKV3cW+wMG9m1c4isQRmQdPkgJdXoY50VMG57BsmDmUxpfHhCwaSAbyGFDdB6YHz6LgV
	 60OSWW/RhptfflRsrMur+34TGBDwRxCA86OF9cYvl1zu2NKhgKqdq7OhCh0rvoKGXhvFk
	 KWD0hEhrWS7Rq3Ce0MEXcRS/UCQ+q7/Hj8W/M3e9N4oNcsWib3Tx1/kTodRtrs0DHMfK/
	 WwLwItWjs/LCsZ0LqQcgO2QywYF9Wg55enVXsnXtnB5WhlLnh3ecJ5sR8A5MGIYgz6nPx
	 AEhnNxuMi6PLrOpgp4BFDFaaDCm83NkmYrKT8YYZB3K+TZPDfAf3pW9Zj506GNsSz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=K+1weqbi;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77961606A685;
	Wed,  9 Dec 2026 16:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77961606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=K+1weqbi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832568; bh=tzwFBGSTr1kQbWDpEToeOMjb0IopW9BJK2mTB9mcO/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=K+1weqbiYT+LSpOBmdIjw79GYttOA3rcx40SOFFSDx/JFdZ/PdpSJ/N3Ev7hzpjvv
	 a3hYzWlS2Sj/V2m05YmiieQYS+cTTPIzCxLi0I0O3PCT3BGpD52Jmg885x9cd14Rdm
	 c97IRJwsdnTQRoMISRRswuqN3C3gcoLsD9yz8Zsjcx5gzeod/S+SgoSiSTUdwdPXlu
	 NZzPqzsDzQME3DkZLaSJh1I3BcshH9F0/9rfEWliR1U7SxFgRcb9Bfkex1vqJUDJlC
	 AzbJ39Lmzt9Q3Gc9u6uWGagAIwEDWkVLByE5Qo4ItX8XO3NmcXw7DFTmRQ34M3f8bG
	 D7S+/9VyQtanQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 7478B44C00D4;
	Wed,  9 Dec 2026 17:09:28 +0100 (CET)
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
	linux-kselftest@vger.kernel.org,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>
Subject: [PATCH net-next v4 3/6] net/sched: cls_flower: match the GTP-U TEID
Date: Wed,  9 Dec 2026 17:09:16 +0100
Message-ID: <20261209160921.274900-4-acassen@corp.free.fr>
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

RSS can't spread GTP-U traffic between a few endpoints. The outer headers
barely vary. One flower rule per TEID does not scale either. Add a key for
the GTP-U TEID with an optional mask. One rule then matches a block of
TEIDs:

  tc filter add dev <dev> ingress protocol ip flower \
      ip_proto udp dst_port 2152 gtpu_teid <teid>/<mask> action ...

enc_key_id is the key of a decapsulated tunnel. This key reads the GTP-U
header of the packet as received, and software matches it too. It
requires UDP destination port 2152, as spi requires ESP or AH. Any other
packet reads a TEID of zero and would match a block holding zero.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/netlink/specs/tc.yaml |  8 +++++++
 include/uapi/linux/pkt_cls.h        |  3 +++
 net/sched/cls_flower.c              | 35 +++++++++++++++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
index b6ccc645b0e3..c902699cc691 100644
--- a/Documentation/netlink/specs/tc.yaml
+++ b/Documentation/netlink/specs/tc.yaml
@@ -2908,6 +2908,14 @@ attribute-sets:
         byte-order: big-endian
         enum: flower-key-ctrl-flags
         enum-as-flags: true
+      -
+        name: key-gtpu-teid
+        type: u32
+        byte-order: big-endian
+      -
+        name: key-gtpu-teid-mask
+        type: u32
+        byte-order: big-endian
   -
     name: flower-key-enc-opts-attrs
     name-prefix: tca-flower-key-enc-opts-
diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 28d94b11d1aa..3e2094ba87d2 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -560,6 +560,9 @@ enum {
 	TCA_FLOWER_KEY_ENC_FLAGS,	/* be32 */
 	TCA_FLOWER_KEY_ENC_FLAGS_MASK,	/* be32 */
 
+	TCA_FLOWER_KEY_GTPU_TEID,	/* be32 */
+	TCA_FLOWER_KEY_GTPU_TEID_MASK,	/* be32 */
+
 	__TCA_FLOWER_MAX,
 };
 
diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index 23eba4a00a94..e2cc4d624f74 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -80,6 +80,7 @@ struct fl_flow_key {
 	struct flow_dissector_key_pppoe pppoe;
 	struct flow_dissector_key_l2tpv3 l2tpv3;
 	struct flow_dissector_key_ipsec ipsec;
+	struct flow_dissector_key_gtpu gtpu;
 	struct flow_dissector_key_cfm cfm;
 } __aligned(BITS_PER_LONG / 8); /* Ensure that we can do comparisons as longs. */
 
@@ -750,6 +751,8 @@ static const struct nla_policy fl_policy[TCA_FLOWER_MAX + 1] = {
 							  TCA_FLOWER_KEY_ENC_FLAGS_POLICY_MASK),
 	[TCA_FLOWER_KEY_ENC_FLAGS_MASK]	= NLA_POLICY_MASK(NLA_BE32,
 							  TCA_FLOWER_KEY_ENC_FLAGS_POLICY_MASK),
+	[TCA_FLOWER_KEY_GTPU_TEID]	= { .type = NLA_U32 },
+	[TCA_FLOWER_KEY_GTPU_TEID_MASK]	= { .type = NLA_U32 },
 };
 
 static const struct nla_policy
@@ -843,6 +846,25 @@ static int fl_set_key_spi(struct nlattr **tb, struct fl_flow_key *key,
 	return 0;
 }
 
+static int fl_set_key_gtpu(struct nlattr **tb, struct fl_flow_key *key,
+			   struct fl_flow_key *mask,
+			   struct netlink_ext_ack *extack)
+{
+	/* Any other packet reads a TEID of zero */
+	if (key->basic.ip_proto != IPPROTO_UDP ||
+	    key->tp.dst != htons(GTP1U_PORT) ||
+	    mask->tp.dst != htons(U16_MAX)) {
+		NL_SET_ERR_MSG(extack,
+			       "GTP-U TEID requires UDP destination port 2152");
+		return -EINVAL;
+	}
+
+	fl_set_key_val(tb, &key->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID,
+		       &mask->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID_MASK,
+		       sizeof(key->gtpu.teid));
+	return 0;
+}
+
 static int fl_set_key_port_range(struct nlattr **tb, struct fl_flow_key *key,
 				 struct fl_flow_key *mask,
 				 struct netlink_ext_ack *extack)
@@ -2077,6 +2099,12 @@ static int fl_set_key(struct net *net, struct nlattr *tca_opts,
 			return ret;
 	}
 
+	if (tb[TCA_FLOWER_KEY_GTPU_TEID]) {
+		ret = fl_set_key_gtpu(tb, key, mask, extack);
+		if (ret)
+			return ret;
+	}
+
 	if (tb[TCA_FLOWER_KEY_ENC_IPV4_SRC] ||
 	    tb[TCA_FLOWER_KEY_ENC_IPV4_DST]) {
 		key->enc_control.addr_type = FLOW_DISSECTOR_KEY_IPV4_ADDRS;
@@ -2261,6 +2289,8 @@ static void fl_init_dissector(struct flow_dissector *dissector,
 			     FLOW_DISSECTOR_KEY_L2TPV3, l2tpv3);
 	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
 			     FLOW_DISSECTOR_KEY_IPSEC, ipsec);
+	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
+			     FLOW_DISSECTOR_KEY_GTPU, gtpu);
 	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
 			     FLOW_DISSECTOR_KEY_CFM, cfm);
 
@@ -3651,6 +3681,11 @@ static int fl_dump_key(struct sk_buff *skb, struct net *net,
 			    sizeof(key->ipsec.spi)))
 		goto nla_put_failure;
 
+	if (fl_dump_key_val(skb, &key->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID,
+			    &mask->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID_MASK,
+			    sizeof(key->gtpu.teid)))
+		goto nla_put_failure;
+
 	if ((key->basic.ip_proto == IPPROTO_TCP ||
 	     key->basic.ip_proto == IPPROTO_UDP ||
 	     key->basic.ip_proto == IPPROTO_SCTP) &&
-- 
2.43.0

