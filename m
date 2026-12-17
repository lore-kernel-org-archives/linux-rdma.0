Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551302;
	b=yU4tW8sjXkeBp5Qhq+yFHaCF1Do+6o695UPDsxYmx770LO5pA13Ec/PXBTxKbiOm3Tns
	 peGJnQZCD264ygRGkSWE+Z2gyx28nE2ZWy7VxAdhT/pRAuSjWePvgBdEL9wP1zBfTzAeq
	 dAA6H2Areuq2OBZD8+Al1MJuf69GTfwBjtJ/whB2emzTKti4wVqZ7mnWWPWUXtaNtf5vg
	 GZNd8um6lMCKvUUGAX2+rkle6Qqn7xPghAqZTOizMjn5M2LgATVurqB+QO7msWP9qvnEY
	 TCilpV4J2leCwf+AEBg8u9a8ij6MKdfBACoqy52cCMrv4ql7C/TjpL3f5PrCxtrgygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=7iI1Byuj1t/ZEM2k4yVVrcKcKYsJ/PUR59YKB077l7U=;
	b=shzGlKQegc9Jw2Q/6KAkPTuPVgcOR95xtX4LkjgydxUAu/jx8XXaDPFXGUFBRwk131w7
	 ecqkbN0hwqglpX6ZzEPcFTbIrtIT6jts6A+Y8eMaJ+Oaam+j/jxLsLBQ4P2sdx59zUxz2
	 QUrZ1fUGRQahMKMB5Ba2RVQS4voCVs3aZ2/ocExch1o9UQnfr360vvgyEviQWu6yMAqkB
	 1mUQAP790ofD1kerK4PDKzAlIXQFnGpY6MIYKQg7lNqiRt8OtswW/5icZa4+C7tOatwni
	 UIj7lexEKLVlgmrFH6u/FiMyJO39p76taqzPn83ARWaDQ1PFzPV2DwS2vYr7Bny4xcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FRqMcAQy;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD61606A323;
	Thu, 17 Dec 2026 23:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD61606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FRqMcAQy
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHNYTCw778991;
	Thu, 17 Dec 2026 15:47:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=7iI1Byuj1t/ZEM2k4yVVrcKcKYsJ/PUR59YKB
	077l7U=; b=FRqMcAQydeiZEdl8qlkxqpxfb+bWTUOXg9bAq7Q3mVuL/7BoHSaDY
	GH83X9fBOYOoQtrTnTEsjfAWUE4Ujjdt2LVIGbsQcr98fEpHIzLPXSQS+CMOlqCG
	D25V982BAzlGY7m844UQEklAHHWa1yoLstCit0nVohfbZwP51Jp8dxuZ7DdX93ZH
	lJZ8wucpJ0iZseWbAxPl0tibN8O/U+HtSe+SkYdXf+y0dvx+b8qi5k2ipgqBKXJO
	qQnejXAHEb6ZPu07m+JiCuDInSenq6ttecU9HX1K5RZAVb/E4OpyOn0XeobRejkv
	BwAcBeCpckZmZO9P4zmlqFAyTumJMbRDg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jmsheg2fp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:39 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::a532) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:39 +0000
From: Todd Freed <toddfreed@meta.com>
To: <netdev@vger.kernel.org>
CC: "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?=
	<bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu
	<cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed
	<saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan
	<tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
        Qingfang
 Deng <qingfang.deng@linux.dev>,
        =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu
 Baerts <matttbe@kernel.org>,
        David Ahern <dsahern@kernel.org>,
        =?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu
	<hangbin.liu@linux.dev>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v5 03/12] psp: add a psp tunnel device
Date: Thu, 17 Dec 2026 15:47:09 -0800
Message-ID: <20261217234735.3362754-3-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfXyQj2Cx4AwOFe
 uG/toCtlsJjCSoav/V2jym4kIIvhQ7iOOt8ZS1E/+pvNKbNzk5II7M+PwvrUKUMxMWbS6/4MgAb
 bRgDNA19wqPknFOc94woNkyQY3C+f3g=
X-Proofpoint-GUID: aomwC2yJDYMwzryb9ojnsVhYurDQytgr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX3VzkzDbA8yw9
 7C3g8ojZucpmuimfiOhqiI/c3MFf0qxqu9h0CgP1G59nY5RHxg2sTG6bi4FJfRVCBewYgrJQ9ST
 EV4fbp/qhKrlKU+mHC9EEotXCA8e/r9+UvIWPmEXU7NGWTHX8egGQUIvXvoDJwDmRydJ39cuINN
 qUdGXC6w14ROy9nNMYXUN3cexvc1fukMrXNTRZzbrl6Bz9abbM41l1rg6xU0YNd6ZqIbtaGhMEx
 i0ny4NqKzpKaRDT/GaBvEWvKTYE4k3fwNWBRguUarfgwmUIgJppdhyWNT7nsIwCwV8K4dnvqI3a
 8wE5gWfXNiU/2kISPJjHhRZYfLFxDuhyXjnKyZ1JAW5zsrDoO6v9wDR2DwnsSFEcdlBpKiXtg5r
 vLKcU5NK33UUvvWGXLynLB4Tosbn9cicG7bjxE9vfXaTP0rmWBGY83KkVXLxvmOYl3BMlDRZkOX
 Mu/7e20NJ9/mqNjMRiQ==
X-Proofpoint-ORIG-GUID: aomwC2yJDYMwzryb9ojnsVhYurDQytgr
X-Authority-Analysis: v=2.4 cv=WaiZ+EhX c=1 sm=1 tr=0 ts=6b24749b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=oHMHBAkyAAAA:20 a=VabnemYjAAAA:8
 a=R6fgMX_iRylLJM6jq-EA:9 a=gKebqoRLp9LExxC7YDUY:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Add a tunnel device for PSP tunnel mode, like vxlan or geneve in
external (collect_md) mode: each packet carries its own tunnel
parameters. There is at most one per network namespace:

  ip link add psp0 type psp

Tunnel mode encrypts a whole IP packet, IPv4 or IPv6, behind an outer
IPv4 / IPv6 header, outer UDP dport 1000 and the PSP header.

Tx is offload only. A tc rule psp encap action (next patch) gives a
packet a Tx association and the tunnel parameters - the outer addresses
- and redirects it to the tunnel device. A driver offloads the two
together as one encapsulation, similar to other tunnel devices, with the
route and neighbour of the outer destination.

Rx is also offloaded. However, like those of other tunnel devices, the
PSP tunnel device's ingress rules go to drivers through its indirect
block, so the decap rules can't have skip_sw.

In the software Rx path, after a PSP device decrypts, and psp_dev_rcv()
removes the outer encap, a transport mode packet is TCP, while a tunnel
mode packet is IP in IP. The PSP tunnel device's IP in IP handlers
(tunnel4, tunnel6) take the IP in IP packets, decapsulate and receive
the inner packet on the device, with Rx tunnel metadata (the outer
addresses) and PSP Rx state.

The tunnel device doesn't pass these packets to the stack: what its tc
rules don't redirect, it drops in its rx_handler, after packet capture
and tc ingress. The docs recommend an offloaded catch-all drop rule, to
drop unmatched packets in the NIC. An operator can add it with skip_hw,
or remove it, to inspect the packets before they are dropped.

In a netns without a PSP tunnel device, or while it is down, any IP in
IP packets which a PSP device decrypted will go to other IP in IP
handlers - that is the pre-existing behavior.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 net/psp/Kconfig      |  15 ++
 net/psp/Makefile     |   1 +
 net/psp/psp_tunnel.c | 361 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 377 insertions(+)
 create mode 100644 net/psp/psp_tunnel.c

diff --git a/net/psp/Kconfig b/net/psp/Kconfig
index 36c12493784f..75ae796b5a6a 100644
--- a/net/psp/Kconfig
+++ b/net/psp/Kconfig
@@ -15,3 +15,18 @@ config INET_PSP
 	  https://raw.githubusercontent.com/google/psp/main/doc/PSP_Arch_Spec.pdf
 
 	If unsure, say N.
+
+config PSP_TUNNEL
+	tristate "PSP tunnel device"
+	depends on INET_PSP
+	depends on IPV6 || IPV6=n
+	select INET_TUNNEL
+	select INET6_TUNNEL if IPV6
+	help
+	  A collect_md tunnel device for PSP tunnel mode. On Rx, it receives
+	  the inner packets which a PSP device decrypted, for tc rules on its
+	  ingress. On Tx, it is the target of the tc psp encap rules that
+	  drivers offload. It doesn't have a software Tx path.
+
+	  To compile this as a module, choose M here: the module will be
+	  called psp_tunnel.
diff --git a/net/psp/Makefile b/net/psp/Makefile
index b06f1732b5f8..8dfa2cd863b3 100644
--- a/net/psp/Makefile
+++ b/net/psp/Makefile
@@ -3,3 +3,4 @@
 obj-$(CONFIG_INET_PSP) += psp.o
 
 psp-y := psp_main.o psp_nl.o psp_sock.o psp_assoc.o psp_deferred_del.o psp-nl-gen.o
+obj-$(CONFIG_PSP_TUNNEL) += psp_tunnel.o
diff --git a/net/psp/psp_tunnel.c b/net/psp/psp_tunnel.c
new file mode 100644
index 000000000000..35c3e6086a52
--- /dev/null
+++ b/net/psp/psp_tunnel.c
@@ -0,0 +1,361 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * PSP tunnel device: the tunnel device of PSP tunnel mode.
+ *
+ * One collect_md device per netns ("ip link add psp0 type psp"), like vxlan
+ * or geneve in external mode: each packet carries its own tunnel parameters.
+ *
+ * Tx is offload only: a tc rule gives the packet a Tx association and the
+ * outer addresses (psp encap, which requires skip_sw) and redirects it to
+ * the device, and the driver offloads the two as one encapsulation, with
+ * the route and neighbour of the outer destination. The device itself
+ * does not encapsulate, and will only drop packets on it's own transmit.
+ *
+ * Rx: the PSP device decrypts the packet, and psp_dev_rcv() removes its outer
+ * PSP encap. The inner packet is received with Rx tunnel metadata (including
+ * the outer addresses) and PSP Rx state (SKB_EXT_PSP), for tc rules on its
+ * ingress to match (flower psp_spi / psp_ver / psp_dev) and decap (psp decap).
+ * Drivers offload these rules through the device's indirect block.
+ *
+ * A decrypted packet which no offloaded rule takes reaches the tunnel device
+ * in software. The device passes nothing to the stack: after packet capture
+ * and its tc rules, it drops what they didn't redirect.
+ */
+
+#include <linux/if_arp.h>
+#include <linux/module.h>
+#include <linux/netdevice.h>
+#include <net/dst_metadata.h>
+#include <net/inet_ecn.h>
+#include <net/ip.h>
+#include <net/ip_tunnels.h>
+#include <net/ipv6.h>
+#include <net/netns/generic.h>
+#include <net/psp/functions.h>
+#include <net/rtnetlink.h>
+#include <net/xfrm.h>
+
+/* What the PSP device adds besides the outer IP header */
+#define PSP_TUN_PSP_LEN		(PSP_ENCAP_HLEN + PSP_TRL_SIZE)
+#define PSP_TUN_V6_OVERHEAD	(sizeof(struct ipv6hdr) + PSP_TUN_PSP_LEN)
+
+static unsigned int psp_tun_net_id __read_mostly;
+
+struct psp_tun_net {
+	struct net_device __rcu *dev;
+};
+
+/* Tx is offload only: nothing to encapsulate in software */
+static netdev_tx_t psp_tun_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	dev_core_stats_tx_dropped_inc(dev);
+	kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
+	return NETDEV_TX_OK;
+}
+
+/* Rx of a packet which psp_dev_rcv() left IP in IP. skb->data is at the
+ * inner IP header, ip_hdr() / ipv6_hdr() is still the outer one.
+ */
+static int psp_tun_rcv(struct sk_buff *skb, __be16 inner_proto, bool outer_v6)
+{
+	IP_TUNNEL_DECLARE_FLAGS(flags) = { };
+	struct metadata_dst *tun_dst;
+	struct psp_tun_net *ptn;
+	struct net_device *dev;
+	u8 outer_tos, inner_tos;
+	unsigned int len;
+
+	/* Only packets which their PSP device decrypted, in a netns with a PSP
+	 * tunnel device which is up: others are for the other IP in IP
+	 * handlers
+	 */
+	if (!skb_is_decrypted(skb) || !skb_ext_find(skb, SKB_EXT_PSP))
+		return -EINVAL;
+	ptn = net_generic(dev_net(skb->dev), psp_tun_net_id);
+	dev = rcu_dereference(ptn->dev);
+	if (!dev || !(dev->flags & IFF_UP))
+		return -EINVAL;
+
+	/* The IP in IP protocols leave the inbound policy check to their
+	 * handlers
+	 */
+	if (outer_v6 ? !xfrm6_policy_check(NULL, XFRM_POLICY_IN, skb) :
+		       !xfrm4_policy_check(NULL, XFRM_POLICY_IN, skb)) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_XFRM_POLICY);
+		return 0;
+	}
+
+	if (outer_v6) {
+		outer_tos = ipv6_get_dsfield(ipv6_hdr(skb));
+		tun_dst = ipv6_tun_rx_dst(skb, flags, 0, 0);
+	} else {
+		outer_tos = ip_hdr(skb)->tos;
+		tun_dst = ip_tun_rx_dst(skb, flags, 0, 0);
+	}
+	if (!tun_dst)
+		goto drop_dev;
+
+	/* keeps the PSP Rx state and skb->decrypted */
+	if (iptunnel_pull_header(skb, 0, inner_proto, false))
+		goto drop_dst;
+	skb_reset_mac_header(skb);
+	skb_reset_network_header(skb);
+
+	/* An outer CE mark goes to the inner header (RFC 6040), and a not-ECT
+	 * inner packet with an outer CE mark is dropped
+	 */
+	if (inner_proto == htons(ETH_P_IP))
+		inner_tos = ip_hdr(skb)->tos;
+	else
+		inner_tos = ipv6_get_dsfield(ipv6_hdr(skb));
+	if (INET_ECN_decapsulate(skb, outer_tos, inner_tos) > 1)
+		goto drop_dst;
+
+	skb_dst_set(skb, &tun_dst->dst);
+	skb->dev = dev;
+
+	len = skb->len;
+	if (netif_rx(skb) == NET_RX_SUCCESS)
+		dev_sw_netstats_rx_add(dev, len);
+	return 0;
+
+drop_dst:
+	dst_release(&tun_dst->dst);
+drop_dev:
+	dev_core_stats_rx_dropped_inc(dev);
+	kfree_skb_reason(skb, SKB_DROP_REASON_PSP_INPUT);
+	return 0;
+}
+
+static int psp_tun_rcv_4in4(struct sk_buff *skb)
+{
+	return psp_tun_rcv(skb, htons(ETH_P_IP), false);
+}
+
+static int psp_tun_rcv_6in4(struct sk_buff *skb)
+{
+	return psp_tun_rcv(skb, htons(ETH_P_IPV6), false);
+}
+
+static int psp_tun_err4(struct sk_buff *skb, u32 info)
+{
+	return -ENOENT;
+}
+
+/* Before the other IP in IP handlers (ip_vti's is 0): a packet which a PSP
+ * device decrypted is for the PSP tunnel device of its netns, if it has one
+ * which is up
+ */
+#define PSP_TUN_PRIO	-1
+
+static struct xfrm_tunnel psp_tun_4in4_handler __read_mostly = {
+	.handler	= psp_tun_rcv_4in4,
+	.err_handler	= psp_tun_err4,
+	.priority	= PSP_TUN_PRIO,
+};
+
+static struct xfrm_tunnel psp_tun_6in4_handler __read_mostly = {
+	.handler	= psp_tun_rcv_6in4,
+	.err_handler	= psp_tun_err4,
+	.priority	= PSP_TUN_PRIO,
+};
+
+#if IS_ENABLED(CONFIG_IPV6)
+static int psp_tun_rcv_6in6(struct sk_buff *skb)
+{
+	return psp_tun_rcv(skb, htons(ETH_P_IPV6), true);
+}
+
+static int psp_tun_rcv_4in6(struct sk_buff *skb)
+{
+	return psp_tun_rcv(skb, htons(ETH_P_IP), true);
+}
+
+static int psp_tun_err6(struct sk_buff *skb, struct inet6_skb_parm *opt,
+			u8 type, u8 code, int offset, __be32 info)
+{
+	return -ENOENT;
+}
+
+static struct xfrm6_tunnel psp_tun_6in6_handler __read_mostly = {
+	.handler	= psp_tun_rcv_6in6,
+	.err_handler	= psp_tun_err6,
+	.priority	= PSP_TUN_PRIO,
+};
+
+static struct xfrm6_tunnel psp_tun_4in6_handler __read_mostly = {
+	.handler	= psp_tun_rcv_4in6,
+	.err_handler	= psp_tun_err6,
+	.priority	= PSP_TUN_PRIO,
+};
+#endif
+
+/* After packet capture and tc ingress: what the device's tc rules didn't
+ * redirect isn't for the stack, which would deliver it by its inner
+ * addresses, e.g. to a UDP socket, whatever SPI it was decrypted with.
+ */
+static rx_handler_result_t psp_tun_handle_frame(struct sk_buff **pskb)
+{
+	struct sk_buff *skb = *pskb;
+
+	dev_core_stats_rx_dropped_inc(skb->dev);
+	kfree_skb_reason(skb, SKB_DROP_REASON_PSP_INPUT);
+	return RX_HANDLER_CONSUMED;
+}
+
+/* After dev_close() and flush_all_backlogs(): until then, a packet which
+ * psp_tun_rcv() queued can still be received on the device.
+ */
+static void psp_tun_uninit(struct net_device *dev)
+{
+	netdev_rx_handler_unregister(dev);
+}
+
+static const struct net_device_ops psp_tun_netdev_ops = {
+	.ndo_uninit		= psp_tun_uninit,
+	.ndo_start_xmit		= psp_tun_xmit,
+	.ndo_get_stats64	= dev_get_tstats64,
+};
+
+static void psp_tun_setup(struct net_device *dev)
+{
+	dev->netdev_ops = &psp_tun_netdev_ops;
+	dev->type = ARPHRD_NONE;
+	dev->flags = IFF_POINTOPOINT | IFF_NOARP | IFF_MULTICAST;
+	dev->hard_header_len = 0;
+	dev->addr_len = 0;
+	dev->mtu = ETH_DATA_LEN - PSP_TUN_V6_OVERHEAD;
+	dev->min_mtu = IPV4_MIN_MTU;
+	dev->max_mtu = IP_MAX_MTU - PSP_TUN_V6_OVERHEAD;
+	/* Nothing to configure, and IPv6 would only send it router
+	 * solicitations and MLD reports to drop
+	 */
+	dev->priv_flags |= IFF_NO_QUEUE | IFF_NO_ADDRCONF;
+	dev->lltx = true;
+	dev->netns_immutable = true;
+	dev->needs_free_netdev = true;
+	dev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
+}
+
+static int psp_tun_newlink(struct net_device *dev,
+			   struct rtnl_newlink_params *params,
+			   struct netlink_ext_ack *extack)
+{
+	struct psp_tun_net *ptn = net_generic(dev_net(dev), psp_tun_net_id);
+	int err;
+
+	if (rtnl_dereference(ptn->dev)) {
+		NL_SET_ERR_MSG(extack,
+			       "There is already a PSP tunnel device in this netns");
+		return -EEXIST;
+	}
+
+	err = register_netdevice(dev);
+	if (err)
+		return err;
+	err = netdev_rx_handler_register(dev, psp_tun_handle_frame, NULL);
+	if (err) {
+		unregister_netdevice(dev);
+		return err;
+	}
+	rcu_assign_pointer(ptn->dev, dev);
+
+	return 0;
+}
+
+static void psp_tun_dellink(struct net_device *dev, struct list_head *head)
+{
+	struct psp_tun_net *ptn = net_generic(dev_net(dev), psp_tun_net_id);
+
+	RCU_INIT_POINTER(ptn->dev, NULL);
+	unregister_netdevice_queue(dev, head);
+}
+
+static struct rtnl_link_ops psp_tun_link_ops __read_mostly = {
+	.kind		= "psp",
+	.setup		= psp_tun_setup,
+	.newlink	= psp_tun_newlink,
+	.dellink	= psp_tun_dellink,
+};
+
+static struct pernet_operations psp_tun_net_ops = {
+	.id	= &psp_tun_net_id,
+	.size	= sizeof(struct psp_tun_net),
+};
+
+static int psp_tun_register_handlers(void)
+{
+	int err;
+
+	err = xfrm4_tunnel_register(&psp_tun_4in4_handler, AF_INET);
+	if (err)
+		return err;
+	err = xfrm4_tunnel_register(&psp_tun_6in4_handler, AF_INET6);
+	if (err)
+		goto err_4in4;
+#if IS_ENABLED(CONFIG_IPV6)
+	err = xfrm6_tunnel_register(&psp_tun_6in6_handler, AF_INET6);
+	if (err)
+		goto err_6in4;
+	err = xfrm6_tunnel_register(&psp_tun_4in6_handler, AF_INET);
+	if (err)
+		goto err_6in6;
+#endif
+	return 0;
+
+#if IS_ENABLED(CONFIG_IPV6)
+err_6in6:
+	xfrm6_tunnel_deregister(&psp_tun_6in6_handler, AF_INET6);
+err_6in4:
+	xfrm4_tunnel_deregister(&psp_tun_6in4_handler, AF_INET6);
+#endif
+err_4in4:
+	xfrm4_tunnel_deregister(&psp_tun_4in4_handler, AF_INET);
+	return err;
+}
+
+static void psp_tun_deregister_handlers(void)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	xfrm6_tunnel_deregister(&psp_tun_4in6_handler, AF_INET);
+	xfrm6_tunnel_deregister(&psp_tun_6in6_handler, AF_INET6);
+#endif
+	xfrm4_tunnel_deregister(&psp_tun_6in4_handler, AF_INET6);
+	xfrm4_tunnel_deregister(&psp_tun_4in4_handler, AF_INET);
+}
+
+static int __init psp_tun_init(void)
+{
+	int err;
+
+	err = register_pernet_device(&psp_tun_net_ops);
+	if (err)
+		return err;
+	err = rtnl_link_register(&psp_tun_link_ops);
+	if (err)
+		goto err_pernet;
+	err = psp_tun_register_handlers();
+	if (err)
+		goto err_link;
+	return 0;
+
+err_link:
+	rtnl_link_unregister(&psp_tun_link_ops);
+err_pernet:
+	unregister_pernet_device(&psp_tun_net_ops);
+	return err;
+}
+
+static void __exit psp_tun_exit(void)
+{
+	psp_tun_deregister_handlers();
+	rtnl_link_unregister(&psp_tun_link_ops);
+	unregister_pernet_device(&psp_tun_net_ops);
+}
+
+module_init(psp_tun_init);
+module_exit(psp_tun_exit);
+
+MODULE_ALIAS_RTNL_LINK("psp");
+MODULE_DESCRIPTION("PSP tunnel device");
+MODULE_LICENSE("GPL");
-- 
2.53.1-Meta

