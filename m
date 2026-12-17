Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551307;
	b=hlOZBjJN9+p1EOoekjVrsGJoYVBv+e7xibxCOAMZ/XD8haB2Hrz3fjVBe1dsLvrcJqxh
	 9rzy3Cb7KwcHb/MBb78hgLaz0OUw8oqUeIHuNdQ/wu/hI3tFhzC/HQNguIXco5BtNh8/i
	 ypHqDo2838OD+kLJaVZwBHMZ/ft1QNoFTZL1k5ZPnOg7tjIUgxYL02EBto782Yb7+wcAX
	 ZpW0P+a/EVobx+YrJ1heV58hGt7yzKeZ/3YCzbmZ1V7JhCYmJAdufDrOlm39f68YC1Tuw
	 2K19wAIkRbZ52pndJ0tw8qvDmTwsqtyYLOvSjuepBUfQrhfAo3SmtuWwQVPHqZZSJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=hMVigd4XXren+IRTkA1kEPvbwL32AXR38akzGfbK0EE=;
	b=bqdsSrd7P8rFhqOelNMMxMxRrjMuUEs6cCeDnItya3naFZKpS6i1vCuvj7I00J/yjJJW
	 APDq+zS0IHWd5Kvv0iuCry9x8LZysDvbpJPuPZUUC/m2bUSTSElASO8BkSeTXPmh1rAbq
	 GUcMe6Cwj2Nz1xQDuDw/6i19ph28bKa+HZW7EpcExSNbzlqLLXasZYdHmHCYv0G0iZ+Uh
	 dN6lCffK34WB2byaWuQ7MnCF3jvm5UfMTqqpPtwJLreO5CJNrTrSoazBiEzyEKiNEYc98
	 fw8yi1zIVxyEPs/yEPtau9T+vOw9ZJlE+Pv+J4GHTkzEb2SDryz2FcLd7F5BtPjKexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BqYjF2X5;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A992606A695;
	Thu, 17 Dec 2026 23:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A992606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BqYjF2X5
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMS1G1658068;
	Thu, 17 Dec 2026 15:47:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=hMVigd4XXren+IRTkA1kEPvbwL32AXR38akzG
	fbK0EE=; b=BqYjF2X5Uh8XcaQ53w2HIFQ1MyGF0hBHmOvwrUPsXeTk0p7mEMdl6
	gOOypeWrwtf6G0W9PXRQIEOBgKD9X8GWkQOUlf9ZlLJYCQHGbZ8s51daDvpyTMAA
	JIM25TysdLAGBJY9Q5nuJ/U1eKu21ZzCiLJjrB1tAbXPzArj2o9HoxGoqyjbPFfi
	xhzY9y+t8XaXV+5hO5AnGgZjD2MSB9TNALtttaR11ga4MH7aPbaFOpmk7evesCGh
	MqDDLnWx8fzvkVlOo6+wtX9AgO5hhtwKg37DXg7Eok+FoidFbH6YbnIQy/wdM+iO
	4XmCdQTZIIAf60BxasB/ixhczbUPuQtLA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm3vcg2su-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:54 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::a532) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:40 +0000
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
Subject: [PATCH net-next v5 04/12] net/sched: add act_psp for psp tunnel mode
Date: Thu, 17 Dec 2026 15:47:10 -0800
Message-ID: <20261217234735.3362754-4-toddfreed@meta.com>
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
X-Proofpoint-ORIG-GUID: nsKTJVjE5R4ohxWZksfxLliMT8qZtszL
X-Proofpoint-GUID: nsKTJVjE5R4ohxWZksfxLliMT8qZtszL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXxG9qYrAJgAAK
 J0Fn10Sezm810eJSUY8Mf2Du+bHpA660lAizs9zTus9fDlKV53HVhvLxA6JTSrdMGcx41WXf6Wk
 KHi68kLRT8uftuRfzNLA2hQpcGHm2hE=
X-Authority-Analysis: v=2.4 cv=O6+sLx9W c=1 sm=1 tr=0 ts=6b2474aa cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=tpM8CJlwf7uhpglF1g9U:22 a=VabnemYjAAAA:8 a=uIQ4pW7QBTtAKY6kA94A:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX0O5RPwvaOYQC
 I3m3rO+ZJNX5YTX3uBWLlkyIvxOdGeXApFYytw38lA1mAoFCs5gmdesNqfguo/w9OLT+K+VQ0wl
 E/PcBUKwY8dhef1mhgFGBAIfHPy10Q7k8HYDVFmxUUX3rNtyFgmj78eMaAYERFHvK/Xk5pTf9l5
 ydCSNnzq/GEkm1PARdAC6kQnFDnfNp9tKlwNa8cPX4SRiNPo8llI6V3YupCLjpof7g2eGHJOY8H
 CdYwqmOkQt8B3pp4Z7eYRBXmjLgWG4ZiHAzndkeisBctSzcHh23Yl9OSfas3WuwE3bbvpq1j9Xp
 we78GWvTcZX+uq3P+4rGzsQpCK6rE5rD8TRCH8tnmZ++YdvJk+FugHoGup6T42j+eWDVEdz7urw
 ucf9ATK0BWTymvaxmfwMv4LKjT9bg8cIfSDem+71IdS2LTF95n9/SxrIilRJeAfHwPDbtoto7Dd
 fL03ZVRfdx4FXqpLfiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

encap gives a packet PSP tunnel metadata, like tunnel_key set: a Tx
association referenced by its ID, and the outer addresses, optionally
with a TOS and TTL. For example, for the traffic of a VF, on the ingress
of its representor:

  tc filter add dev eth1 ingress protocol ipv6 flower skip_sw
      action psp encap assoc 7 src_ip 2001:db8::1 dst_ip 2001:db8::2
      action mirred egress redirect dev psp0

A driver offloads the pair as one encapsulation through the PSP tunnel
device, with the route and neighbour of the outer destination, and the
device encrypts the packet. encap is offload only and those rules
require skip_sw.

The action looks up the association when it is created, and holds it.

decap removes the PSP Rx state of a packet the device decrypted
(SKB_EXT_PSP and skb->decrypted), so that the rule can redirect it, e.g.
to a VF's representor. To take the packets of only one Rx SPI, a rule on
the PSP tunnel device's ingress matches the PSP header fields it was
decrypted with: psp_spi, psp_ver and psp_dev. Those flower matches are
added in a subsequent patch.

decap is offload only too, but unlike encap it can't require skip_sw.
Its rules go on the PSP tunnel device, and like the rules of any tunnel
device, e.g. vxlan or geneve, they reach drivers through its indirect
block, so tc refuses skip_sw for them. They are also kept in software,
where decap drops the packet. What reaches them there is what the device
decrypted but no offloaded rule took: it is dropped, rather than
forwarded on the CPU, e.g. by a rule which the driver refused. Rx
forwarding only happens in hardware, as Tx does.

Since a psp action is offloaded together with its filter, tc actions
replace returns EOPNOTSUPP for it. tc filter replace works.

Support for using the VC field in the psp encap and decap actions is
left to future work.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 Documentation/netlink/specs/tc.yaml |  64 +++++
 MAINTAINERS                         |   3 +
 include/net/tc_act/tc_psp.h         |  24 ++
 include/net/tc_wrapper.h            |   8 +-
 include/uapi/linux/pkt_cls.h        |   1 +
 include/uapi/linux/tc_act/tc_psp.h  |  34 +++
 net/sched/Kconfig                   |  14 +
 net/sched/Makefile                  |   1 +
 net/sched/act_psp.c                 | 404 ++++++++++++++++++++++++++++
 tools/net/ynl/Makefile.deps         |   1 +
 10 files changed, 553 insertions(+), 1 deletion(-)
 create mode 100644 include/net/tc_act/tc_psp.h
 create mode 100644 include/uapi/linux/tc_act/tc_psp.h
 create mode 100644 net/sched/act_psp.c

diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
index b6ccc645b0e3..ddd1342eab89 100644
--- a/Documentation/netlink/specs/tc.yaml
+++ b/Documentation/netlink/specs/tc.yaml
@@ -73,6 +73,13 @@ definitions:
     name: dualpi2-split-gso
     type: enum
     entries: [no-split-gso, split-gso]
+  -
+    name: psp-act
+    name-prefix: tca-psp-act-
+    enum-name:
+    type: enum
+    value-start: 1
+    entries: [encap, decap]
   -
     name: tc-stats
     type: struct
@@ -1867,6 +1874,60 @@ attribute-sets:
       -
         name: key-ex
         type: binary
+  -
+    name: act-psp-attrs
+    name-prefix: tca-psp-
+    header: linux/tc_act/tc_psp.h
+    attributes:
+      -
+        name: tm
+        type: binary
+        struct: tcf-t
+      -
+        name: parms
+        type: binary
+      -
+        name: pad
+        type: pad
+      -
+        name: action
+        type: u32
+        enum: psp-act
+      -
+        name: assoc-id
+        type: u32
+        doc: Tx association ID from the PSP netlink family (assoc-add),
+             for encap only
+      -
+        name: enc-ipv4-src
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+        doc: Outer IPv4 source address, for encap only
+      -
+        name: enc-ipv4-dst
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+        doc: Outer IPv4 destination address, for encap only
+      -
+        name: enc-ipv6-src
+        type: binary
+        display-hint: ipv6
+        doc: Outer IPv6 source address, for encap only
+      -
+        name: enc-ipv6-dst
+        type: binary
+        display-hint: ipv6
+        doc: Outer IPv6 destination address, for encap only
+      -
+        name: enc-tos
+        type: u8
+        doc: Outer TOS (traffic class), for encap only
+      -
+        name: enc-ttl
+        type: u8
+        doc: Outer TTL (hop limit), for encap only; 0 uses the route's hop limit
   -
     name: act-simple-attrs
     name-prefix: tca-def-
@@ -3992,6 +4053,9 @@ sub-messages:
       -
         value: police
         attribute-set: police-attrs
+      -
+        value: psp
+        attribute-set: act-psp-attrs
       -
         value: sample
         attribute-set: act-sample-attrs
diff --git a/MAINTAINERS b/MAINTAINERS
index cdbc1350ce8c..ccd504df63de 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22561,8 +22561,11 @@ F:	Documentation/netlink/specs/psp.yaml
 F:	Documentation/networking/psp.rst
 F:	include/net/psp/
 F:	include/net/psp.h
+F:	include/net/tc_act/tc_psp.h
 F:	include/uapi/linux/psp.h
+F:	include/uapi/linux/tc_act/tc_psp.h
 F:	net/psp/
+F:	net/sched/act_psp.c
 K:	struct\ psp(_assoc|_dev|hdr)\b
 
 PSTORE FILESYSTEM
diff --git a/include/net/tc_act/tc_psp.h b/include/net/tc_act/tc_psp.h
new file mode 100644
index 000000000000..32680acfb940
--- /dev/null
+++ b/include/net/tc_act/tc_psp.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __NET_TC_PSP_H
+#define __NET_TC_PSP_H
+
+#include <net/act_api.h>
+#include <net/ip_tunnels.h>
+#include <linux/tc_act/tc_psp.h>
+
+struct tcf_psp_params {
+	struct rcu_head			rcu;
+	int				action;
+	int				psp_action;
+	struct psp_assoc		*pas;	/* encap */
+	struct ip_tunnel_info		tun;	/* encap: outer header */
+};
+
+struct tcf_psp {
+	struct tc_action		common;
+	struct tcf_psp_params __rcu	*params;
+};
+
+#define to_psp(a) ((struct tcf_psp *)a)
+
+#endif /* __NET_TC_PSP_H */
diff --git a/include/net/tc_wrapper.h b/include/net/tc_wrapper.h
index 4ebb053bb0dd..440907ab5f0f 100644
--- a/include/net/tc_wrapper.h
+++ b/include/net/tc_wrapper.h
@@ -37,6 +37,7 @@ TC_INDIRECT_ACTION_DECLARE(tcf_mpls_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_nat_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_pedit_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_police_act);
+TC_INDIRECT_ACTION_DECLARE(tcf_psp_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_sample_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_simp_act);
 TC_INDIRECT_ACTION_DECLARE(tcf_skbedit_act);
@@ -126,6 +127,10 @@ static inline int tc_act(struct sk_buff *skb, const struct tc_action *a,
 	if (a->ops->act == tcf_sample_act)
 		return tcf_sample_act(skb, a, res);
 #endif
+#if IS_BUILTIN(CONFIG_NET_ACT_PSP)
+	if (a->ops->act == tcf_psp_act)
+		return tcf_psp_act(skb, a, res);
+#endif
 
 skip:
 	return a->ops->act(skb, a, res);
@@ -231,7 +236,8 @@ static inline void tc_wrapper_init(void)
 		IS_BUILTIN(CONFIG_NET_ACT_VLAN) +
 		IS_BUILTIN(CONFIG_NET_ACT_IFE) +
 		IS_BUILTIN(CONFIG_NET_ACT_SIMP) +
-		IS_BUILTIN(CONFIG_NET_ACT_SAMPLE);
+		IS_BUILTIN(CONFIG_NET_ACT_SAMPLE) +
+		IS_BUILTIN(CONFIG_NET_ACT_PSP);
 
 	if (cpu_feature_enabled(X86_FEATURE_RETPOLINE))
 		return;
diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 77541f6643c3..042fee913d2b 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -139,6 +139,7 @@ enum tca_id {
 	TCA_ID_MPLS,
 	TCA_ID_CT,
 	TCA_ID_GATE,
+	TCA_ID_PSP,
 	/* other actions go here */
 	__TCA_ID_MAX = 255
 };
diff --git a/include/uapi/linux/tc_act/tc_psp.h b/include/uapi/linux/tc_act/tc_psp.h
new file mode 100644
index 000000000000..b6378d27d1f6
--- /dev/null
+++ b/include/uapi/linux/tc_act/tc_psp.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef __LINUX_TC_PSP_H
+#define __LINUX_TC_PSP_H
+
+#include <linux/pkt_cls.h>
+
+#define TCA_PSP_ACT_ENCAP	1	/* PSP tunnel metadata, offload only */
+#define TCA_PSP_ACT_DECAP	2	/* drop PSP Rx state, offload only */
+
+struct tc_psp {
+	tc_gen;
+};
+
+enum {
+	TCA_PSP_UNSPEC,
+	TCA_PSP_TM,
+	TCA_PSP_PARMS,
+	TCA_PSP_PAD,
+	TCA_PSP_ACTION,		/* u32, TCA_PSP_ACT_* */
+	TCA_PSP_ASSOC_ID,	/* u32, encap only: Tx association ID from
+				 * the PSP netlink family (assoc-add)
+				 */
+	TCA_PSP_ENC_IPV4_SRC,	/* be32, encap only: outer header */
+	TCA_PSP_ENC_IPV4_DST,	/* be32 */
+	TCA_PSP_ENC_IPV6_SRC,	/* struct in6_addr */
+	TCA_PSP_ENC_IPV6_DST,	/* struct in6_addr */
+	TCA_PSP_ENC_TOS,	/* u8 */
+	TCA_PSP_ENC_TTL,	/* u8, 0: the route's hop limit */
+	__TCA_PSP_MAX,
+};
+
+#define TCA_PSP_MAX (__TCA_PSP_MAX - 1)
+
+#endif
diff --git a/net/sched/Kconfig b/net/sched/Kconfig
index 537717dff85c..514b59e939af 100644
--- a/net/sched/Kconfig
+++ b/net/sched/Kconfig
@@ -927,6 +927,20 @@ config NET_ACT_GATE
 	  To compile this code as a module, choose M here: the
 	  module will be called act_gate.
 
+config NET_ACT_PSP
+	tristate "PSP tunnel mode tc action"
+	depends on NET_CLS_ACT && INET_PSP
+	help
+	  Say Y here to allow PSP tunnel mode for traffic which isn't bound
+	  to a socket, such as forwarded traffic: rules which give packets a
+	  PSP association, created through the PSP netlink family, and the
+	  outer addresses of a PSP tunnel, which drivers offload, and rules
+	  which take the packets which a PSP device decrypted.
+
+	  If unsure, say N.
+	  To compile this code as a module, choose M here: the
+	  module will be called act_psp.
+
 config NET_IFE_SKBMARK
 	tristate "Support to encoding decoding skb mark on IFE action"
 	depends on NET_ACT_IFE
diff --git a/net/sched/Makefile b/net/sched/Makefile
index a2c4b7a9a0d4..114fb12a8233 100644
--- a/net/sched/Makefile
+++ b/net/sched/Makefile
@@ -31,6 +31,7 @@ obj-$(CONFIG_NET_IFE_SKBTCINDEX)	+= act_meta_skbtcindex.o
 obj-$(CONFIG_NET_ACT_TUNNEL_KEY)+= act_tunnel_key.o
 obj-$(CONFIG_NET_ACT_CT)	+= act_ct.o
 obj-$(CONFIG_NET_ACT_GATE)	+= act_gate.o
+obj-$(CONFIG_NET_ACT_PSP)	+= act_psp.o
 obj-$(CONFIG_NET_SCH_FIFO)	+= sch_fifo.o
 obj-$(CONFIG_NET_SCH_HTB)	+= sch_htb.o
 obj-$(CONFIG_NET_SCH_HFSC)	+= sch_hfsc.o
diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
new file mode 100644
index 000000000000..7251fa1179f3
--- /dev/null
+++ b/net/sched/act_psp.c
@@ -0,0 +1,404 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * tc action for PSP tunnel mode.
+ *
+ * encap: give the packet PSP tunnel metadata, like tunnel_key set: a Tx
+ *        association referenced by its ID, and the outer addresses. It is
+ *        offload only, and requires skip_sw: a driver offloads it, with a
+ *        redirect to the PSP tunnel device ("ip link add ... type psp"), as
+ *        one encapsulation, and the device encrypts the packet.
+ * decap: remove the PSP Rx state of a decrypted packet, so that the rule
+ *        can redirect it, e.g. to a VF's representor. It is offload only
+ *        too, but can't require skip_sw: it goes in the rules of the PSP
+ *        tunnel device, which, like those of any tunnel device, can't be
+ *        skip_sw. In software, it drops the packet. It takes no
+ *        association. A rule which should only take the packets of one Rx
+ *        SPI matches what they were decrypted with (flower psp_spi /
+ *        psp_ver / psp_dev).
+ */
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/skbuff.h>
+#include <net/netlink.h>
+#include <net/pkt_cls.h>
+#include <net/pkt_sched.h>
+#include <net/psp/functions.h>
+#include <net/tc_act/tc_psp.h>
+#include <net/tc_wrapper.h>
+
+static struct tc_action_ops act_psp_ops;
+
+TC_INDIRECT_SCOPE int tcf_psp_act(struct sk_buff *skb,
+				  const struct tc_action *a,
+				  struct tcf_result *res)
+{
+	struct tcf_psp *p = to_psp(a);
+
+	/* encap is skip_sw and never runs here. decap is offload only:
+	 * what reaches it in software, it drops, so Rx forwarding only
+	 * happens in hardware.
+	 */
+	tcf_lastuse_update(&p->tcf_tm);
+	tcf_action_update_bstats(&p->common, skb);
+	tcf_action_inc_drop_qstats(&p->common);
+
+	return TC_ACT_SHOT;
+}
+
+static const struct nla_policy psp_policy[TCA_PSP_MAX + 1] = {
+	[TCA_PSP_PARMS]		= NLA_POLICY_EXACT_LEN(sizeof(struct tc_psp)),
+	[TCA_PSP_ACTION]	= NLA_POLICY_RANGE(NLA_U32, TCA_PSP_ACT_ENCAP,
+						   TCA_PSP_ACT_DECAP),
+	[TCA_PSP_ASSOC_ID]	= NLA_POLICY_MIN(NLA_U32, 1),
+	[TCA_PSP_ENC_IPV4_SRC]	= { .type = NLA_U32 },
+	[TCA_PSP_ENC_IPV4_DST]	= { .type = NLA_U32 },
+	[TCA_PSP_ENC_IPV6_SRC]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[TCA_PSP_ENC_IPV6_DST]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[TCA_PSP_ENC_TOS]	= { .type = NLA_U8 },
+	[TCA_PSP_ENC_TTL]	= { .type = NLA_U8 },
+};
+
+static void tcf_psp_release_params_rcu(struct rcu_head *head)
+{
+	struct tcf_psp_params *params = container_of(head, typeof(*params),
+						     rcu);
+
+	psp_assoc_put(params->pas);
+	kfree(params);
+}
+
+static void tcf_psp_release_params(struct tcf_psp_params *params)
+{
+	if (params)
+		call_rcu(&params->rcu, tcf_psp_release_params_rcu);
+}
+
+/* The outer header, from the encap attributes */
+static int tcf_psp_parse_tun(struct nlattr **tb, struct ip_tunnel_info *tun,
+			     struct netlink_ext_ack *extack)
+{
+	bool v4 = tb[TCA_PSP_ENC_IPV4_DST], v6 = tb[TCA_PSP_ENC_IPV6_DST];
+
+	memset(tun, 0, sizeof(*tun));
+	if (v4 == v6) {
+		NL_SET_ERR_MSG(extack,
+			       "PSP encap requires one outer destination, IPv4 or IPv6");
+		return -EINVAL;
+	}
+	if ((v4 && tb[TCA_PSP_ENC_IPV6_SRC]) ||
+	    (v6 && tb[TCA_PSP_ENC_IPV4_SRC])) {
+		NL_SET_ERR_MSG(extack,
+			       "PSP encap outer source and destination must be of the same family");
+		return -EINVAL;
+	}
+
+	tun->mode = IP_TUNNEL_INFO_TX;
+	if (v4) {
+		tun->key.u.ipv4.dst = nla_get_in_addr(tb[TCA_PSP_ENC_IPV4_DST]);
+		if (tb[TCA_PSP_ENC_IPV4_SRC])
+			tun->key.u.ipv4.src =
+				nla_get_in_addr(tb[TCA_PSP_ENC_IPV4_SRC]);
+	} else {
+		tun->mode |= IP_TUNNEL_INFO_IPV6;
+		tun->key.u.ipv6.dst = nla_get_in6_addr(tb[TCA_PSP_ENC_IPV6_DST]);
+		if (tb[TCA_PSP_ENC_IPV6_SRC])
+			tun->key.u.ipv6.src =
+				nla_get_in6_addr(tb[TCA_PSP_ENC_IPV6_SRC]);
+	}
+	tun->key.tos = nla_get_u8_default(tb[TCA_PSP_ENC_TOS], 0);
+	tun->key.ttl = nla_get_u8_default(tb[TCA_PSP_ENC_TTL], 0);
+	tun->key.tp_dst = htons(PSP_DEFAULT_UDP_PORT);
+
+	return 0;
+}
+
+static bool tcf_psp_has_tun_attr(struct nlattr **tb)
+{
+	return tb[TCA_PSP_ENC_IPV4_SRC] || tb[TCA_PSP_ENC_IPV4_DST] ||
+	       tb[TCA_PSP_ENC_IPV6_SRC] || tb[TCA_PSP_ENC_IPV6_DST] ||
+	       tb[TCA_PSP_ENC_TOS] || tb[TCA_PSP_ENC_TTL];
+}
+
+static int tcf_psp_init(struct net *net, struct nlattr *nla,
+			struct nlattr *est, struct tc_action **a,
+			struct tcf_proto *tp, u32 flags,
+			struct netlink_ext_ack *extack)
+{
+	struct tc_action_net *tn = net_generic(net, act_psp_ops.net_id);
+	bool bind = flags & TCA_ACT_FLAGS_BIND;
+	struct nlattr *tb[TCA_PSP_MAX + 1];
+	struct tcf_psp_params *params_new;
+	struct tcf_chain *goto_ch = NULL;
+	struct ip_tunnel_info tun = {};
+	struct psp_assoc *pas = NULL;
+	struct tc_psp *parm;
+	bool exists = false;
+	int ret = 0, err;
+	struct tcf_psp *p;
+	u32 psp_action;
+	u32 index;
+
+	if (!nla) {
+		NL_SET_ERR_MSG(extack, "PSP action requires attributes");
+		return -EINVAL;
+	}
+
+	err = nla_parse_nested(tb, TCA_PSP_MAX, nla, psp_policy, extack);
+	if (err < 0)
+		return err;
+
+	if (!tb[TCA_PSP_PARMS]) {
+		NL_SET_ERR_MSG(extack, "Missing PSP action parameters");
+		return -EINVAL;
+	}
+
+	parm = nla_data(tb[TCA_PSP_PARMS]);
+	index = parm->index;
+	err = tcf_idr_check_alloc(tn, &index, a, bind);
+	if (err < 0)
+		return err;
+	exists = err;
+	if (exists && bind)
+		return ACT_P_BOUND;
+
+	/* Drivers offload a filter with its actions: replacing an action by
+	 * itself wouldn't update them. Replace the filter instead.
+	 */
+	if (exists) {
+		if (flags & TCA_ACT_FLAGS_REPLACE) {
+			NL_SET_ERR_MSG(extack,
+				       "PSP actions can't be replaced, replace the filter instead");
+			ret = -EOPNOTSUPP;
+		} else {
+			NL_SET_ERR_MSG(extack, "PSP action already exists");
+			ret = -EEXIST;
+		}
+		goto err_out;
+	}
+
+	if (NL_REQ_ATTR_CHECK(extack, nla, tb, TCA_PSP_ACTION)) {
+		NL_SET_ERR_MSG(extack, "Missing PSP action, encap or decap");
+		ret = -EINVAL;
+		goto err_out;
+	}
+	psp_action = nla_get_u32(tb[TCA_PSP_ACTION]);
+
+	switch (psp_action) {
+	case TCA_PSP_ACT_ENCAP:
+		if (NL_REQ_ATTR_CHECK(extack, nla, tb, TCA_PSP_ASSOC_ID)) {
+			NL_SET_ERR_MSG(extack, "Missing PSP association ID");
+			ret = -EINVAL;
+			goto err_out;
+		}
+		ret = tcf_psp_parse_tun(tb, &tun, extack);
+		if (ret)
+			goto err_out;
+		/* Offload only: a skip_sw action never runs in software, and
+		 * act_api refuses to bind it to a filter which isn't skip_sw
+		 */
+		if (!(flags & TCA_ACT_FLAGS_SKIP_SW)) {
+			NL_SET_ERR_MSG(extack,
+				       "PSP encap is offload only: it requires skip_sw");
+			ret = -EOPNOTSUPP;
+			goto err_out;
+		}
+		pas = psp_assoc_get_by_id(net,
+					  nla_get_u32(tb[TCA_PSP_ASSOC_ID]));
+		if (!pas) {
+			NL_SET_ERR_MSG_ATTR(extack, tb[TCA_PSP_ASSOC_ID],
+					    "PSP association not found");
+			ret = -ENOENT;
+			goto err_out;
+		}
+		break;
+	case TCA_PSP_ACT_DECAP:
+		if (tb[TCA_PSP_ASSOC_ID] || tcf_psp_has_tun_attr(tb)) {
+			NL_SET_ERR_MSG(extack,
+				       "decap takes no PSP association or outer header");
+			ret = -EINVAL;
+			goto err_out;
+		}
+		break;
+	}
+
+	ret = tcf_idr_create(tn, index, est, a, &act_psp_ops, bind, flags);
+	if (ret)
+		goto release_pas;
+	ret = ACT_P_CREATED;
+
+	err = tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);
+	if (err < 0) {
+		ret = err;
+		exists = true;
+		goto release_pas;
+	}
+	p = to_psp(*a);
+
+	params_new = kzalloc_obj(*params_new);
+	if (!params_new) {
+		ret = -ENOMEM;
+		exists = true;
+		goto put_chain;
+	}
+	params_new->action = parm->action;
+	params_new->psp_action = psp_action;
+	params_new->pas = pas;
+	params_new->tun = tun;
+
+	spin_lock_bh(&p->tcf_lock);
+	goto_ch = tcf_action_set_ctrlact(*a, parm->action, goto_ch);
+	params_new = rcu_replace_pointer(p->params, params_new,
+					 lockdep_is_held(&p->tcf_lock));
+	spin_unlock_bh(&p->tcf_lock);
+
+	tcf_psp_release_params(params_new);
+	if (goto_ch)
+		tcf_chain_put_by_act(goto_ch);
+
+	return ret;
+
+put_chain:
+	if (goto_ch)
+		tcf_chain_put_by_act(goto_ch);
+release_pas:
+	psp_assoc_put(pas);
+err_out:
+	if (exists)
+		tcf_idr_release(*a, bind);
+	else
+		tcf_idr_cleanup(tn, index);
+	return ret;
+}
+
+static void tcf_psp_cleanup(struct tc_action *a)
+{
+	struct tcf_psp *p = to_psp(a);
+
+	tcf_psp_release_params(rcu_dereference_protected(p->params, 1));
+}
+
+static int tcf_psp_dump_tun(struct sk_buff *skb,
+			    const struct tcf_psp_params *params)
+{
+	const struct ip_tunnel_key *key = &params->tun.key;
+
+	if (nla_put_u32(skb, TCA_PSP_ASSOC_ID, params->pas->id))
+		return -EMSGSIZE;
+
+	if (ip_tunnel_info_af(&params->tun) == AF_INET) {
+		if (nla_put_in_addr(skb, TCA_PSP_ENC_IPV4_DST, key->u.ipv4.dst) ||
+		    (key->u.ipv4.src &&
+		     nla_put_in_addr(skb, TCA_PSP_ENC_IPV4_SRC,
+				     key->u.ipv4.src)))
+			return -EMSGSIZE;
+	} else {
+		if (nla_put_in6_addr(skb, TCA_PSP_ENC_IPV6_DST,
+				     &key->u.ipv6.dst) ||
+		    (!ipv6_addr_any(&key->u.ipv6.src) &&
+		     nla_put_in6_addr(skb, TCA_PSP_ENC_IPV6_SRC,
+				      &key->u.ipv6.src)))
+			return -EMSGSIZE;
+	}
+
+	if (nla_put_u8(skb, TCA_PSP_ENC_TOS, key->tos) ||
+	    nla_put_u8(skb, TCA_PSP_ENC_TTL, key->ttl))
+		return -EMSGSIZE;
+
+	return 0;
+}
+
+static int tcf_psp_dump(struct sk_buff *skb, struct tc_action *a,
+			int bind, int ref)
+{
+	unsigned char *b = skb_tail_pointer(skb);
+	struct tcf_psp *p = to_psp(a);
+	struct tcf_psp_params *params;
+	struct tc_psp opt = {
+		.index    = p->tcf_index,
+		.refcnt   = refcount_read(&p->tcf_refcnt) - ref,
+		.bindcnt  = atomic_read(&p->tcf_bindcnt) - bind,
+	};
+	struct tcf_t t;
+
+	rcu_read_lock();
+	params = rcu_dereference(p->params);
+	opt.action = params->action;
+
+	if (nla_put(skb, TCA_PSP_PARMS, sizeof(opt), &opt) ||
+	    nla_put_u32(skb, TCA_PSP_ACTION, params->psp_action))
+		goto nla_put_failure;
+
+	if (params->pas && tcf_psp_dump_tun(skb, params))
+		goto nla_put_failure;
+
+	tcf_tm_dump(&t, &p->tcf_tm);
+	if (nla_put_64bit(skb, TCA_PSP_TM, sizeof(t), &t, TCA_PSP_PAD))
+		goto nla_put_failure;
+	rcu_read_unlock();
+
+	return skb->len;
+
+nla_put_failure:
+	rcu_read_unlock();
+	nlmsg_trim(skb, b);
+	return -1;
+}
+
+static size_t tcf_psp_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_psp))
+		+ nla_total_size(sizeof(u32)) /* TCA_PSP_ACTION */
+		+ nla_total_size(sizeof(u32)) /* TCA_PSP_ASSOC_ID */
+		+ 2 * nla_total_size(sizeof(struct in6_addr)) /* ENC_*_SRC/DST */
+		+ nla_total_size(sizeof(u8)) /* TCA_PSP_ENC_TOS */
+		+ nla_total_size(sizeof(u8)); /* TCA_PSP_ENC_TTL */
+}
+
+static struct tc_action_ops act_psp_ops = {
+	.kind		=	"psp",
+	.id		=	TCA_ID_PSP,
+	.owner		=	THIS_MODULE,
+	.act		=	tcf_psp_act,
+	.dump		=	tcf_psp_dump,
+	.init		=	tcf_psp_init,
+	.cleanup	=	tcf_psp_cleanup,
+	.get_fill_size	=	tcf_psp_get_fill_size,
+	.size		=	sizeof(struct tcf_psp),
+};
+MODULE_ALIAS_NET_ACT("psp");
+
+static __net_init int psp_init_net(struct net *net)
+{
+	struct tc_action_net *tn = net_generic(net, act_psp_ops.net_id);
+
+	return tc_action_net_init(net, tn, &act_psp_ops);
+}
+
+static void __net_exit psp_exit_net(struct list_head *net_list)
+{
+	tc_action_net_exit(net_list, act_psp_ops.net_id);
+}
+
+static struct pernet_operations psp_net_ops = {
+	.init = psp_init_net,
+	.exit_batch = psp_exit_net,
+	.id   = &act_psp_ops.net_id,
+	.size = sizeof(struct tc_action_net),
+};
+
+static int __init psp_init_module(void)
+{
+	return tcf_register_action(&act_psp_ops, &psp_net_ops);
+}
+
+static void __exit psp_cleanup_module(void)
+{
+	tcf_unregister_action(&act_psp_ops, &psp_net_ops);
+}
+
+module_init(psp_init_module);
+module_exit(psp_cleanup_module);
+
+MODULE_DESCRIPTION("PSP tunnel tc action");
+MODULE_LICENSE("GPL");
diff --git a/tools/net/ynl/Makefile.deps b/tools/net/ynl/Makefile.deps
index f8850444d240..a2f473022004 100644
--- a/tools/net/ynl/Makefile.deps
+++ b/tools/net/ynl/Makefile.deps
@@ -69,6 +69,7 @@ CFLAGS_tc:= $(call get_hdr_inc,__LINUX_RTNETLINK_H,rtnetlink.h) \
 	$(call get_hdr_inc,__LINUX_PKT_CLS_H,pkt_cls.h) \
 	$(call get_hdr_inc,_TC_CT_H,tc_act/tc_ct.h) \
 	$(call get_hdr_inc,_TC_MIRRED_H,tc_act/tc_mirred.h) \
+	$(call get_hdr_inc,_TC_PSP_H,tc_act/tc_psp.h) \
 	$(call get_hdr_inc,_TC_SKBEDIT_H,tc_act/tc_skbedit.h) \
 	$(call get_hdr_inc,_TC_TUNNEL_KEY_H,tc_act/tc_tunnel_key.h)
 CFLAGS_tcp_metrics:=$(call get_hdr_inc,_LINUX_TCP_METRICS_H,tcp_metrics.h)
-- 
2.53.1-Meta

