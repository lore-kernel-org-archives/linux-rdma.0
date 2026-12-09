Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832570;
	b=g6c8ejsba8yWNPbv7kp41I9Rvz1tSHGjXvcjpo04hpvoDYGOxaekYqrynHAR/RqedGJ9
	 c+fp0FzxjWPt27XhZ2GeDa2v0W6safn4X9oU45xxANM7wqt+6DNvZbCuDdu0T8hv4Syzr
	 XrpRYm0bgIQNSo1eE/xwN941qbevG/Zgn3SR4hol13PWE7keVjcKS+D5OXYL0Dnp+pWy9
	 PRh/xPxuujxmddi2nCw0l2RIqkJumctxx98iYIcPLmk/TTRy+1jHZmxhfD8hfrgb8ObbW
	 OIk43fGUa9BY7W8uAG77B9cHZSt0Jq763hreP75tV1ToiY/fSM4oduqRTg98LNTVrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832570;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/2FeiUjvO1UIkMfO/ocnmlYoE1R7uM5SpVL/ytTxHw=;
	b=N+o2V3ire/Z6YIpTMDeRRCVqjgLFCe9VfF1s3OH1jL5N3iO/VjxoYF0hXrs3133zgRbY
	 Z/G2Ht8WBCZY/tl/gsyV+WT9fg6cVfiuGab1achk9h17dwdUCpFi1ocQnqsvnmFeNT9Hw
	 k2MDXCyxbKoHNCsT/+LRDyy+KDu4ySijtp8yIENeolv4bzPEHW+HqzI/+CS0E9q3uhzfQ
	 m1Py0/TyI3p5eCtFg1P0QWGhL3UeOPRAwNpik+aCw+tG9qKOfAwJJ5NtHA4wM8A0RkS7Z
	 ScPImDKjr6Fppw/zNT+jB8GWl7ptPShV0keUDlnWzP00izK1iOWs2NnYbfRrRiClayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=HugpXywo;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5901606A334;
	Wed,  9 Dec 2026 16:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5901606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=HugpXywo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832568; bh=bBLn9YamEl+ZnNTWvNJzcBffbzcvIfFmG5KWh0XTp7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HugpXywovUgUFMMT9liPZ/o4H9YcysMiGMZn6Bu2Ge2JRNGN78WqbYN/pCk64+Azz
	 rACn2at6oDmzc2ZjIzEg+C6hpbvhLVlVQ/rQKi+u9GRu11gfAnV/e2YDkv6g9Wgi+c
	 Kx4BoC9rFq8+N5ftVJtpaNk/wGPl+yn/QFYBmRfaFGKWtlQ/mvVbIG9+amZbYSLeR3
	 Mr4rxByEtKWLeQdTIKLUZPhgN+FBUzik8mRCJkRlGZHb47OCxQtFKK38Z25jVp+pOg
	 5lq2T1L1nJXDDxPDuudmmo1xqkIMVbkkM1EFTbAL7pFd8dfg36/t7tIE02JGWui5Js
	 KkcnXBlRCsXDA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 0406A44C0081;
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 2/6] net: flow_dissector: add a GTP-U TEID key
Date: Wed,  9 Dec 2026 17:09:15 +0100
Message-ID: <20261209160921.274900-3-acassen@corp.free.fr>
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

GTP-U tunnels carry the user traffic of a mobile network. The TEID names
the session, and the outer headers barely vary between two endpoints.
Add a dissector key for the TEID. A classifier can then match it.

The key reads the GTP-U header after UDP destination port 2152. 3GPP
assigns this port to GTP-U. Like the L2TPv3 and IPsec keys, it is only
read when a dissector uses it. Also add the match helper for drivers.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 include/net/flow_dissector.h |  9 +++++++++
 include/net/flow_offload.h   |  6 ++++++
 net/core/flow_dissector.c    | 31 +++++++++++++++++++++++++++++++
 net/core/flow_offload.c      |  7 +++++++
 4 files changed, 53 insertions(+)

diff --git a/include/net/flow_dissector.h b/include/net/flow_dissector.h
index ced79dc8e856..8e5ec30e204d 100644
--- a/include/net/flow_dissector.h
+++ b/include/net/flow_dissector.h
@@ -322,6 +322,14 @@ struct flow_dissector_key_ipsec {
 	__be32 spi;
 };
 
+/**
+ * struct flow_dissector_key_gtpu - GTP-U header key
+ * @teid: tunnel endpoint identifier of a GTP-U packet
+ */
+struct flow_dissector_key_gtpu {
+	__be32 teid;
+};
+
 /**
  * struct flow_dissector_key_cfm
  * @mdl_ver: maintenance domain level (mdl) and cfm protocol version
@@ -376,6 +384,7 @@ enum flow_dissector_key_id {
 	FLOW_DISSECTOR_KEY_L2TPV3, /* struct flow_dissector_key_l2tpv3 */
 	FLOW_DISSECTOR_KEY_CFM, /* struct flow_dissector_key_cfm */
 	FLOW_DISSECTOR_KEY_IPSEC, /* struct flow_dissector_key_ipsec */
+	FLOW_DISSECTOR_KEY_GTPU, /* struct flow_dissector_key_gtpu */
 
 	FLOW_DISSECTOR_KEY_MAX,
 };
diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee14308..1d213232a3ff 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -92,6 +92,10 @@ struct flow_match_l2tpv3 {
 	struct flow_dissector_key_l2tpv3 *key, *mask;
 };
 
+struct flow_match_gtpu {
+	struct flow_dissector_key_gtpu *key, *mask;
+};
+
 struct flow_rule;
 
 void flow_rule_match_meta(const struct flow_rule *rule,
@@ -146,6 +150,8 @@ void flow_rule_match_pppoe(const struct flow_rule *rule,
 			   struct flow_match_pppoe *out);
 void flow_rule_match_l2tpv3(const struct flow_rule *rule,
 			    struct flow_match_l2tpv3 *out);
+void flow_rule_match_gtpu(const struct flow_rule *rule,
+			  struct flow_match_gtpu *out);
 
 enum flow_action_id {
 	FLOW_ACTION_ACCEPT		= 0,
diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
index 1be6c739e3c7..f6233524865a 100644
--- a/net/core/flow_dissector.c
+++ b/net/core/flow_dissector.c
@@ -11,6 +11,7 @@
 #include <net/ip.h>
 #include <net/ipv6.h>
 #include <net/gre.h>
+#include <net/gtp.h>
 #include <net/pptp.h>
 #include <net/tipc.h>
 #include <linux/igmp.h>
@@ -273,6 +274,31 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
 	key_l2tpv3->session_id = hdr->session_id;
 }
 
+static void __skb_flow_dissect_gtpu(const struct sk_buff *skb,
+				    struct flow_dissector *flow_dissector,
+				    void *target_container, const void *data,
+				    int nhoff, int hlen)
+{
+	struct flow_dissector_key_gtpu *key_gtpu;
+	struct {
+		struct udphdr udp;
+		struct gtp1_header gtp;
+	} *hdr, _hdr;
+
+	if (!dissector_uses_key(flow_dissector, FLOW_DISSECTOR_KEY_GTPU))
+		return;
+
+	hdr = __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
+	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT))
+		return;
+
+	key_gtpu = skb_flow_dissector_target(flow_dissector,
+					     FLOW_DISSECTOR_KEY_GTPU,
+					     target_container);
+
+	key_gtpu->teid = hdr->gtp.tid;
+}
+
 void skb_flow_dissect_meta(const struct sk_buff *skb,
 			   struct flow_dissector *flow_dissector,
 			   void *target_container)
@@ -1648,6 +1674,11 @@ bool __skb_flow_dissect(const struct net *net,
 				       data, nhoff, hlen);
 		break;
 
+	case IPPROTO_UDP:
+		__skb_flow_dissect_gtpu(skb, flow_dissector, target_container,
+					data, nhoff, hlen);
+		break;
+
 	case IPPROTO_ICMP:
 	case IPPROTO_ICMPV6:
 		__skb_flow_dissect_icmp(skb, flow_dissector, target_container,
diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
index 5071d7fe6ce2..0cd500da0117 100644
--- a/net/core/flow_offload.c
+++ b/net/core/flow_offload.c
@@ -256,6 +256,13 @@ void flow_rule_match_l2tpv3(const struct flow_rule *rule,
 }
 EXPORT_SYMBOL(flow_rule_match_l2tpv3);
 
+void flow_rule_match_gtpu(const struct flow_rule *rule,
+			  struct flow_match_gtpu *out)
+{
+	FLOW_DISSECTOR_MATCH(rule, FLOW_DISSECTOR_KEY_GTPU, out);
+}
+EXPORT_SYMBOL(flow_rule_match_gtpu);
+
 struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
 					  void *cb_ident, void *cb_priv,
 					  void (*release)(void *cb_priv))
-- 
2.43.0

