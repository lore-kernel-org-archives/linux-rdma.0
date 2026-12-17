Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502201;
	b=HzUVNiKrx5yVRYKfAZVpVPeQOwr1uRAm1VIZPnu78pxt6fHRslmw0GWG6gy6a/yEYuVp
	 P66uo0yMpoFneWomKC6wq3v/Pkax8BVKDTrI3YuyFWo6GboeBABCyE/ijztbsBR/k9pBx
	 b9s8RExbh7AHcJoxx0Qb4a6DQJouFoFOAq/MwFzRkmhdF0k+4u5o1/bu9EsL0y5/7scEJ
	 MebYWQ21XTxYlmX9YyNsbURGkDlwPK0O1svTKwO2bp34K78VMqZFBQsU/Kdhph6XzkD1V
	 VqM4hVFIgwb8El5NgZG+bhBrhjodhkWsU+8/drh2dwDK5tWyS6mhdc0d+5wFsbb/zVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502201;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jh/NGq6qvXxV4VLqtu79HT6s1aGtGYtDTlRoVx5L5Oc=;
	b=a5p3Hmgy65WT2YQoV0mD7wSq26z7rj30lJQTSwjke0WrwcRYV+UXZ+r5UBdChuX2l/zF
	 6H0iYACZ28Dpe8RicuhJAcAZoRG4TZwvlUStuTU2ie8JOuALNx5xjo8olbUdRfWaKkkVt
	 9Syr4LxA8xD1IY5qpb6c2xJNr9i/5fMgo2YgYMyCNfra29xQAzm5J3LhaBXPZRsZpXrI/
	 40tNfasVkgvS1J8l8ic09gLGYPruevG8GfPexbmxtK09g0iOXPeaplpSLZfJeOKwniBFm
	 TY/IedsYtjzHtQFB0ASIAzDeZhp3xVI+GLVHFzI6h6GabUSpct6tCKZ/3ZL3a0sBrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZrWz1xgs;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B6A606A336;
	Thu, 17 Dec 2026 10:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B6A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZrWz1xgs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502199; bh=lXGzrjyiTZS6r1hPxmQX6/7TERdiPt19NVPryFObLIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZrWz1xgsCdglWvjq+gu1VwMOWmh7mUm+EJhLMI2CuTi3TYrwtvDLoZIuHsXyFFVQS
	 PSZpmtoJqtiWRpz8++AbptR2kv1HzWv9r3LsQzxOvV0fv8VF3yflqr0ycNFEfnv75W
	 glfVGOeBck6aGqBqiaKGYROlSTElKBLB4pvAgR2VGfoLhp/A2XifX9DJUvI9ko2Gaa
	 piA8Ii3mfd5bT239gRvgO9LDOH6ksDT+R8BLWIcOe/XDxVKJZpPWJpQ87sqohy/aFp
	 /pFuu6YPU8XHtaxS4AhiNG378q5CjAnbrG7RXhw94y0ME9azEGhjWqM0/GBAGDb6aH
	 pQk33cY3S+Gcg==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 3ABF344C017F;
	Thu, 17 Dec 2026 11:09:59 +0100 (CET)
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
Subject: [PATCH net-next v6 4/7] net/sched: cls_flower: match the GTP-U TEID
Date: Thu, 17 Dec 2026 11:09:48 +0100
Message-ID: <20261217100953.1155893-5-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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
requires UDP destination port 2152, as spi requires ESP or AH. It also
matches GTP version 1. A packet without a GTP-U header reads a TEID of
zero and would match a block holding zero.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/netlink/specs/tc.yaml |  8 ++++++
 include/uapi/linux/pkt_cls.h        |  3 +++
 net/sched/cls_flower.c              | 41 +++++++++++++++++++++++++++++
 3 files changed, 52 insertions(+)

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
index 77541f6643c3..c7ccb43a32f8 100644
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
index 23eba4a00a94..0c7c1c2d6966 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -13,6 +13,7 @@
 #include <linux/refcount.h>
 #include <linux/bitfield.h>
 
+#include <linux/gtp.h>
 #include <linux/if_ether.h>
 #include <linux/in6.h>
 #include <linux/ip.h>
@@ -80,6 +81,7 @@ struct fl_flow_key {
 	struct flow_dissector_key_pppoe pppoe;
 	struct flow_dissector_key_l2tpv3 l2tpv3;
 	struct flow_dissector_key_ipsec ipsec;
+	struct flow_dissector_key_gtpu gtpu;
 	struct flow_dissector_key_cfm cfm;
 } __aligned(BITS_PER_LONG / 8); /* Ensure that we can do comparisons as longs. */
 
@@ -750,6 +752,8 @@ static const struct nla_policy fl_policy[TCA_FLOWER_MAX + 1] = {
 							  TCA_FLOWER_KEY_ENC_FLAGS_POLICY_MASK),
 	[TCA_FLOWER_KEY_ENC_FLAGS_MASK]	= NLA_POLICY_MASK(NLA_BE32,
 							  TCA_FLOWER_KEY_ENC_FLAGS_POLICY_MASK),
+	[TCA_FLOWER_KEY_GTPU_TEID]	= { .type = NLA_U32 },
+	[TCA_FLOWER_KEY_GTPU_TEID_MASK]	= { .type = NLA_U32 },
 };
 
 static const struct nla_policy
@@ -843,6 +847,28 @@ static int fl_set_key_spi(struct nlattr **tb, struct fl_flow_key *key,
 	return 0;
 }
 
+static int fl_set_key_gtpu(struct nlattr **tb, struct fl_flow_key *key,
+			   struct fl_flow_key *mask,
+			   struct netlink_ext_ack *extack)
+{
+	if (key->basic.ip_proto != IPPROTO_UDP ||
+	    key->tp.dst != htons(GTP1U_PORT) ||
+	    mask->tp.dst != htons(U16_MAX)) {
+		NL_SET_ERR_MSG(extack,
+			       "GTP-U TEID requires UDP destination port 2152");
+		return -EINVAL;
+	}
+
+	/* A packet without a GTP-U header reads a TEID of zero */
+	key->gtpu.version = GTP_V1;
+	mask->gtpu.version = U8_MAX;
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
@@ -2077,6 +2103,12 @@ static int fl_set_key(struct net *net, struct nlattr *tca_opts,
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
@@ -2261,6 +2293,8 @@ static void fl_init_dissector(struct flow_dissector *dissector,
 			     FLOW_DISSECTOR_KEY_L2TPV3, l2tpv3);
 	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
 			     FLOW_DISSECTOR_KEY_IPSEC, ipsec);
+	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
+			     FLOW_DISSECTOR_KEY_GTPU, gtpu);
 	FL_KEY_SET_IF_MASKED(mask, keys, cnt,
 			     FLOW_DISSECTOR_KEY_CFM, cfm);
 
@@ -3651,6 +3685,13 @@ static int fl_dump_key(struct sk_buff *skb, struct net *net,
 			    sizeof(key->ipsec.spi)))
 		goto nla_put_failure;
 
+	/* A zero TEID mask still matches the GTP version */
+	if (mask->gtpu.version &&
+	    (nla_put_be32(skb, TCA_FLOWER_KEY_GTPU_TEID, key->gtpu.teid) ||
+	     nla_put_be32(skb, TCA_FLOWER_KEY_GTPU_TEID_MASK,
+			  mask->gtpu.teid)))
+		goto nla_put_failure;
+
 	if ((key->basic.ip_proto == IPPROTO_TCP ||
 	     key->basic.ip_proto == IPPROTO_UDP ||
 	     key->basic.ip_proto == IPPROTO_SCTP) &&
-- 
2.43.0

