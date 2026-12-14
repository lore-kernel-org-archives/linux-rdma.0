Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271316;
	b=NuGnNYHY0FyKHHRIIZgfcU5kzgFGK7MkiCeRabeDRwlRqoqlm5PM2100M5VLN7NXUNuC
	 0ipw9b7NFw9pCGbsbWgmvH0VUoYXKrLJervjwu2OiXws/6FPft+1f1hLUFcztFLgX5Ce1
	 NnuH9A2EHc5QAgER3jY4o3ooh0vFnrNLU8JEkWOF32gINN9o4HgX9vftG1rUgw5o9nSSJ
	 N2DARwsawXbgpmZYI+vwLt0B21P+ORQTU2h/tdwg5/JMOiAD7Uz1zU6JjaHnJaOWji62+
	 XRHImkNymhYImjwWQxGdPEj/FBZj7+44hXdeGpmQzh+Ns9SwWOf+ZOGc0Ec2qz3yJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ofzW9muQZY8XMAhUSYd8qdvO/QGBQr3E/rbiLUgQYPc=;
	b=lDelBp63t/T6hx9L6uHIhGrDNF+CHxvgLJC7PcDAH3YYenwV8/CWn4vW7aKXG9eWrpOb
	 AiPyIzOxtcIQaO/gP2nQugWWReCW3jLoX8mcP/kkBRzkK4ECkTavt+Ub+x7opggr/jZKl
	 Bg7WQZI6wEDLZdVJxubd3cssvn5BxW05d4anN3+tX1t6ArWg/3YkFSdrBHB++OlZMd1zc
	 aMfBKHyNx2FJbFEV4C+4IIAh3vmxVH4OvvfX61EEb7Kzec//vZGHzJ1XA5bsjJDkK5H3Q
	 ObyEt4Fo0MwjDxOkUSABOgZzWHb2Qp0ISxshdBfkTGoXlUXitmqHiSSLChkpPLJxnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=EqQqLOO1;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC0D606A322;
	Mon, 14 Dec 2026 18:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=EqQqLOO1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797271313; bh=wjgD86EejCs8/j60K8AUWJX9uKU9QM01IzIjIDxU5JA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EqQqLOO1yZWYbvaCNGAx+3wisxJeb5j3yCNDUOf5YllMh8DW3F+GsXTRPRI3xNQmW
	 hjHvwvNB2N/ttYHMqGPwUpVcbZNGd3u01vAssOfxmxHyKdgAysRyf6kPFG2iFUkNNE
	 syYdtuvcWfZXSxcC48lh/6z1k6x35IvvVcaylygTM/gkYNlY+gbesIBOfDXMKyYmi8
	 MHP8Cha7Ps1Hfnae2KhJUGJJ+oJ2Z/OvM3HpOBgMMHkQPFOpoY6XinAiH9O3IIZ143
	 VrNiVOZ8xZ0z92pdZavBkUDJAQ9GYVuhpV6a+hzqFJc7Lfkw/9jadYbuvnFW9QGGZ0
	 UqBdFEt6omCLg==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 07BEE44C6E44;
	Mon, 14 Dec 2026 19:01:53 +0100 (CET)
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
Subject: [PATCH net-next v5 2/6] net: flow_dissector: add a GTP-U TEID key
Date: Mon, 14 Dec 2026 19:01:38 +0100
Message-ID: <20261214180145.1290933-3-acassen@corp.free.fr>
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

GTP-U tunnels carry the user traffic of a mobile network. The TEID names
the session, and the outer headers barely vary between two endpoints.
Add a dissector key for the TEID. A classifier can then match it.

The key reads the GTP-U header after UDP destination port 2152. 3GPP
assigns this port to GTP-U. Like the L2TPv3 and IPsec keys, it is only
read when a dissector uses it. A header with another GTP version is
ignored, as in the GTP driver. Also add the match helper for drivers.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 include/net/flow_dissector.h |  9 +++++++++
 include/net/flow_offload.h   |  6 ++++++
 net/core/flow_dissector.c    | 33 +++++++++++++++++++++++++++++++++
 net/core/flow_offload.c      |  7 +++++++
 4 files changed, 55 insertions(+)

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
index 1be6c739e3c7..9fb928fc59d0 100644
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
@@ -23,6 +24,7 @@
 #include <linux/stddef.h>
 #include <linux/if_ether.h>
 #include <linux/if_hsr.h>
+#include <linux/gtp.h>
 #include <linux/mpls.h>
 #include <linux/tcp.h>
 #include <linux/ptp_classify.h>
@@ -273,6 +275,32 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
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
+	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
+	    (hdr->gtp.flags >> 5) != GTP_V1)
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
@@ -1648,6 +1676,11 @@ bool __skb_flow_dissect(const struct net *net,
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

