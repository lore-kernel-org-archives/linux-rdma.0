Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502201;
	b=xSk0HXm0E2i8978Lgi6e4Kcu9yAqF/cYm+GywydvIssE932BZZuQaNzpgEZZ9jMwUUxt
	 CFXBwnwCo3FAAulnx2otUJKuwPtZMfjOdmX4EuAs4GVY5VJC9mT7+esKNBc8g/CNAA2ZW
	 2db2KsWtcxlhOGybY4HZZHYjv2AHZuTSn3hcrXDa1NCqj1/RNnyvNm4itG1tP+44ouIAh
	 PreBjQOuTsV0J0WtnstVS1o3pi84AOfI/IYpGEDF6wIqrW658k4Ihgtv7S07+MoMzp/EO
	 WNJtY128oe15G3oOYI/yGcVNiUJqnpSRMYuTJbc9/rd/Qxv59id11U615/iUU32SGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502201;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ULACwe68GaEq+oYh1YycD8sREZqcyCxkIhrMep8RyTs=;
	b=BNdFXRXQZxKFJtbwa+CiZtLiAE6tHGhSN+z+BtMveE21V421QCEgV2Ay4qONRL33ZHOM
	 d4Eh47ZWlisLdbjZnm75RSmNv6ntHRWPakJmbJRM/1yWVIKhYIXdrhLXfEe2hyh4XpLvd
	 rKhZQB2i5haf4L6arjU6ARC+Mul+A7OkGorx2ojijqRXFsGl69xMP7r8PnU60B+5s35pV
	 z0c728fdUvOCNuKpk3eEuzV1RLBUs0aiDxpKsOgBvy2NOQvY0j/5cuNctdiu8pDxr3pOQ
	 VUI11piUdwk6YLi+v7wiDCQFBl/18Ii7JI2vfWu+opbrDTvAAeW51jHhqM1Ib1XjItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=teABGFZf;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ECC606A32D;
	Thu, 17 Dec 2026 10:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ECC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=teABGFZf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502199; bh=EjIoO+H9hBcZk/LaydmbSyEZGBgoZTBoMGiFcNotrU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=teABGFZf7ht+Hp9678yLk0DwYvV4s1E1sGFPUHX7lMObhfhEChRUgN7fvKa+oaJtj
	 9DVGesqMUHKBzZCLB1p8NB12tlLkgh0aZCaydbVKRgFtXkOopJq2jtYm1HH6v4zg1G
	 LfvFrb1q8jd/24cA/nxHph10DVNsu2SPLNWLXkqFw6R2ZTT/5OxfMLQLhqunXEzXgI
	 8eVhBzHeeK+mLqQLJdgvYF68fZa4wzx/szUJ0OOctoPMmFCPL6LwvxeMg9x2uOc+ro
	 kZMi0gQKdFb/j5n0LYdMqYRqdT52vJjGVrWFivByev/vP1o7xgcuALEMHlQacP7fms
	 KgCHAXTpxzQ2Q==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id B56FA44C011F;
	Thu, 17 Dec 2026 11:09:58 +0100 (CET)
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
Subject: [PATCH net-next v6 3/7] net: flow_dissector: add a GTP-U TEID key
Date: Thu, 17 Dec 2026 11:09:47 +0100
Message-ID: <20261217100953.1155893-4-acassen@corp.free.fr>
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

GTP-U tunnels carry the user traffic of a mobile network. The TEID names
the session, and the outer headers barely vary between two endpoints.
Add a dissector key for the TEID. A classifier can then match it.

The key reads the GTP-U header after UDP destination port 2152. 3GPP
assigns this port to GTP-U. Like the L2TPv3 and IPsec keys, it is only
read when a dissector uses it. It also holds the GTP version, zero when
the packet has no GTP-U header. A classifier can then tell such a packet
from a TEID of zero. Also add the match helper for drivers.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
Like the other keys, this one does not check the UDP length. The TEID of a
short datagram can come from the padding, as its ports already can.

 include/net/flow_dissector.h | 11 +++++++++++
 include/net/flow_offload.h   |  6 ++++++
 net/core/flow_dissector.c    | 32 ++++++++++++++++++++++++++++++++
 net/core/flow_offload.c      |  7 +++++++
 4 files changed, 56 insertions(+)

diff --git a/include/net/flow_dissector.h b/include/net/flow_dissector.h
index ced79dc8e856..0c43130b6f16 100644
--- a/include/net/flow_dissector.h
+++ b/include/net/flow_dissector.h
@@ -322,6 +322,16 @@ struct flow_dissector_key_ipsec {
 	__be32 spi;
 };
 
+/**
+ * struct flow_dissector_key_gtpu - GTP-U header key
+ * @teid: tunnel endpoint identifier of a GTP-U packet
+ * @version: GTP version, zero without a GTP-U header
+ */
+struct flow_dissector_key_gtpu {
+	__be32 teid;
+	u8 version;
+};
+
 /**
  * struct flow_dissector_key_cfm
  * @mdl_ver: maintenance domain level (mdl) and cfm protocol version
@@ -376,6 +386,7 @@ enum flow_dissector_key_id {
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
index 1be6c739e3c7..d9bd9b071b10 100644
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
@@ -273,6 +274,32 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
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
+	key_gtpu->version = hdr->gtp.flags >> 5;
+}
+
 void skb_flow_dissect_meta(const struct sk_buff *skb,
 			   struct flow_dissector *flow_dissector,
 			   void *target_container)
@@ -1648,6 +1675,11 @@ bool __skb_flow_dissect(const struct net *net,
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

