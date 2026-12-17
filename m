Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551297;
	b=4P7zYCiorvzkJFz1X2Htu/oWr3fa9n7yNuod15H2C4DYpFRTXM6ztzonUpgbfSiXV53X
	 HTIqx/XS6yQVP+Vv6MgYti2e/0oJghxHDiIDKTtQaJCvY450u5DAxz/vJYnne6jL1XEhw
	 9StB1y0UYoAP+kz+2DREB9sqHCtNGw68wxyrDiz4DBlWoKbm5+M35eJZgGFr5rqQH9ggQ
	 SoPjjwqYm320dVgYV2ayTa/jM95UVnxoIarYV3/J/KwiKZq+X/G1sdepJZWQeOc0BUAaP
	 nRkE+cjE9JT+3QNb3RpinMmje3oHjZMiTjPmCetr74O0vE/p597vAdyg8xOM4TlGX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=aOVpSaQJR4fpE5gLklI1jX2o7W2G1V51RFWD2nbBUho=;
	b=DiImGFhMhJOh7gnzESgRTOL63CfaVvDqzAUmp6iVD4Gt+qUuh9velQjYSYOIZeCl27io
	 yDeJFq3oyzMF/Hq/9Dd9ml+SA7j7mdd/og/T1yuSP8WsNkYh6KgEi3J0tofSKs73x7JZj
	 dqXbDQXkiO4haJ/HmGdq0LbzL8FYeXax/deMdRuibqEK+UyGkheeW1VZTPg+t8qAh3tCy
	 77MupcE3zf57lVyOaTgDxx7/PQVyti6JimBVMPNPBkfPNvpZcuKHUKTEDjrHCFJWcrn6G
	 vQH1SPHdwJ57ncoYrKu2m0WdQ+xiFYrzILwqVNP1ETLD0jb3EaSY+mtHwgzOucuFeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XtRwBNZ4;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E878606A33D;
	Thu, 17 Dec 2026 23:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E878606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XtRwBNZ4
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMZrG207983;
	Thu, 17 Dec 2026 15:47:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=aOVpSaQJR4fpE5gLklI1jX2o7W2G1V51RFWD2
	nbBUho=; b=XtRwBNZ4culdC2TBVmczihyEFj/s7diUCZ/9tj93QZJXIKoBgfCmD
	2+00iUsnEmTByK2L4lmk5XKC2Vh+fT7NVQ3VEehvkAopWNgU5EXgqiCyo/zsdZ+J
	AnChRI7to9qRyfgh/jFgt6mvuEGqeD2xPX1kKZL39ChrBW1Eyn0DbKc9JCNj9oEf
	RmqdCD0hfectJ3eWXbzDucvRLLjmwngcnOtzgkLzQvCHJS7eJN/O4KfPWXL4rOCP
	WCv3HvjsKU8gcPq9rzRhjR3EzeHw7QOcKh0/V4TeSngG5NVdA6nAr5o+OzF9vnGF
	wp8K97NE+lRWV/w454Ys4KPl0yQIhv++A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxfjah-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:46 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::847a) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:45 +0000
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
Subject: [PATCH net-next v5 08/12] net/sched: act_psp: add hardware offload
Date: Thu, 17 Dec 2026 15:47:14 -0800
Message-ID: <20261217234735.3362754-8-toddfreed@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX8tUAezeE3mva
 vFM3CNlcDXrROHyA/ivlZBJ8WKEiA69AYrp/4TCUoWMkHFNipzUrEJKXuVKqUCjwC/4/q60qQeC
 UQDBqoErzy0cflmFCBufvTcyYPFBWcw=
X-Proofpoint-GUID: 3ZP9PocuPTpGh8TW3iI6O52hQ5m7acdW
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b2474a2 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VabnemYjAAAA:8 a=Gxi2HUPrVoyKUs7RAuEA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 3ZP9PocuPTpGh8TW3iI6O52hQ5m7acdW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX5bg2mueXUB2K
 UcZLiIq0HXoFldSBZqRYRf2wWnj/NPCHz4hcq/yw/jDENmrqs2s3xCUP7+d9J+4GdXgqaHWg7EM
 OtHg9FhvVQHYMtCDviT4Fqy1lPqj7uowcrkgi2uQ/K3boYqaloXWv3mQxGFtsqR4otjEvXYMcSq
 iu3D1N/K+fPhkj/9B/iIg2uDAaXJxzgmHZbkLLxKRU+YXEROmtVPDyDPhilGqbfKS0z1IY3jNRN
 BJYzty84ooojQJIglPGIcCjJ01GzOihtOqE6A4iSkN3ANcyv2cM/U+DELNA7J7H++7rxSTbtYjE
 NqmIZ9ou4hQzs+sodxT+qSGWhSeNXL7cCVA6UpZGOEkvW42w2Kc5kY9blLzIRBugNjBQv9Td2Mu
 vfxELudfOxwMgDTQirq1sSaGoaEAA+xio6Sr5jEfHKHPUswdv+zjK0ibbsWb8POeUhRn2NAcR1h
 ql5oTkWaPx2m+Kl0HuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Offload the action as FLOW_ACTION_PSP_ENCAP / FLOW_ACTION_PSP_DECAP.

Encap carries its Tx association and the outer header, and the flow
action entry holds a reference on the association until its destructor
runs. A driver offloads it with the mirred to the PSP tunnel device which
follows it, as one encapsulation.

Decap does not carry the association. Instead its filter matches the
SPI, version and device a packet was decrypted with. This construction
is amenable to hw offload.

Like a flower rule with PSP matches, a flower rule with a psp action
only goes to a block whose drivers all handle PSP
(flow_block_offload.psp_offload). The rules of other classifiers which
use the action go to all drivers, as for any action. The action can't be
offloaded by itself, outside a filter: that goes to drivers which don't
opt in.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 include/net/flow_offload.h  | 25 +++++++++++++++
 include/net/psp/functions.h |  6 ++++
 net/sched/act_psp.c         | 63 +++++++++++++++++++++++++++++++++++++
 net/sched/cls_flower.c      |  3 +-
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 89aa634f86b5..73289f20ed87 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -6,6 +6,8 @@
 #include <linux/netlink.h>
 #include <net/flow_dissector.h>
 
+struct psp_assoc;
+
 struct flow_match {
 	struct flow_dissector	*dissector;
 	void			*mask;
@@ -190,6 +192,8 @@ enum flow_action_id {
 	FLOW_ACTION_VLAN_PUSH_ETH,
 	FLOW_ACTION_VLAN_POP_ETH,
 	FLOW_ACTION_CONTINUE,
+	FLOW_ACTION_PSP_ENCAP,
+	FLOW_ACTION_PSP_DECAP,
 	NUM_FLOW_ACTIONS,
 };
 
@@ -335,6 +339,14 @@ struct flow_action_entry {
 		struct {				/* FLOW_ACTION_PPPOE_PUSH */
 			u16		sid;
 		} pppoe;
+		struct {				/* FLOW_ACTION_PSP_ENCAP/DECAP */
+			/* encap: Tx association, referenced until the
+			 * entry's destructor, and the outer header. NULL
+			 * for decap.
+			 */
+			struct psp_assoc *pas;
+			const struct ip_tunnel_info *tun_info;
+		} psp;
 	};
 	struct flow_action_cookie *user_cookie; /* user defined action cookie */
 };
@@ -371,6 +383,19 @@ static inline bool flow_action_is_last_entry(const struct flow_action *action,
 	     __i < (__actions)->num_entries;				\
 	     __act = &(__actions)->entries[++__i])
 
+/* Whether @action has a psp action, see flow_block_offload.psp_offload */
+static inline bool flow_action_has_psp(const struct flow_action *action)
+{
+	const struct flow_action_entry *act;
+	int i;
+
+	flow_action_for_each(i, act, action)
+		if (act->id == FLOW_ACTION_PSP_ENCAP ||
+		    act->id == FLOW_ACTION_PSP_DECAP)
+			return true;
+	return false;
+}
+
 static inline bool
 flow_action_mixed_hw_stats_check(const struct flow_action *action,
 				 struct netlink_ext_ack *extack)
diff --git a/include/net/psp/functions.h b/include/net/psp/functions.h
index 2380af3b9c86..a006bee82829 100644
--- a/include/net/psp/functions.h
+++ b/include/net/psp/functions.h
@@ -25,6 +25,12 @@ int psp_dev_rcv(struct sk_buff *skb, u16 dev_id, u8 generation, bool strip_icv);
 void psp_assoc_put(struct psp_assoc *pas);
 struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id);
 
+static inline struct psp_assoc *psp_assoc_hold(struct psp_assoc *pas)
+{
+	refcount_inc(&pas->refcnt);
+	return pas;
+}
+
 #if IS_ENABLED(CONFIG_INET_PSP)
 unsigned int psp_key_size(u32 version);
 void psp_sk_assoc_free(struct sock *sk);
diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
index 7251fa1179f3..41847e413125 100644
--- a/net/sched/act_psp.c
+++ b/net/sched/act_psp.c
@@ -355,6 +355,68 @@ static size_t tcf_psp_get_fill_size(const struct tc_action *act)
 		+ nla_total_size(sizeof(u8)); /* TCA_PSP_ENC_TTL */
 }
 
+/* What an offloaded encap entry holds until its destructor */
+struct tcf_psp_offload {
+	struct psp_assoc	*pas;
+	struct ip_tunnel_info	tun;
+};
+
+static void tcf_psp_offload_destructor(void *priv)
+{
+	struct tcf_psp_offload *o = priv;
+
+	psp_assoc_put(o->pas);
+	kfree(o);
+}
+
+static int tcf_psp_offload_act_setup(struct tc_action *act, void *entry_data,
+				     u32 *index_inc, bool bind,
+				     struct netlink_ext_ack *extack)
+{
+	struct flow_action_entry *entry = entry_data;
+	struct tcf_psp *p = to_psp(act);
+	struct tcf_psp_offload *o = NULL;
+	struct tcf_psp_params *params;
+	bool encap;
+
+	/* Only in a filter, which goes to drivers which handle PSP */
+	if (!bind) {
+		NL_SET_ERR_MSG_MOD(extack, "psp can only be offloaded in a filter");
+		return -EOPNOTSUPP;
+	}
+
+	/* Only encap has an association and outer addresses to pass on */
+	rcu_read_lock();
+	params = rcu_dereference(p->params);
+	encap = params->psp_action == TCA_PSP_ACT_ENCAP;
+	if (encap) {
+		o = kzalloc_obj(*o, GFP_ATOMIC);
+		if (o) {
+			o->pas = psp_assoc_hold(params->pas);
+			o->tun = params->tun;
+		}
+	}
+	rcu_read_unlock();
+
+	if (encap && !o)
+		return -ENOMEM;
+
+	if (o) {
+		entry->id = FLOW_ACTION_PSP_ENCAP;
+		entry->psp.pas = o->pas;
+		entry->psp.tun_info = &o->tun;
+		entry->destructor = tcf_psp_offload_destructor;
+		entry->destructor_priv = o;
+	} else {
+		entry->id = FLOW_ACTION_PSP_DECAP;
+		entry->psp.pas = NULL;
+		entry->psp.tun_info = NULL;
+	}
+	*index_inc = 1;
+
+	return 0;
+}
+
 static struct tc_action_ops act_psp_ops = {
 	.kind		=	"psp",
 	.id		=	TCA_ID_PSP,
@@ -364,6 +426,7 @@ static struct tc_action_ops act_psp_ops = {
 	.init		=	tcf_psp_init,
 	.cleanup	=	tcf_psp_cleanup,
 	.get_fill_size	=	tcf_psp_get_fill_size,
+	.offload_act_setup =	tcf_psp_offload_act_setup,
 	.size		=	sizeof(struct tcf_psp),
 };
 MODULE_ALIAS_NET_ACT("psp");
diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index deab65ffcb4f..26ef8b06e4f2 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -462,7 +462,8 @@ static void fl_hw_destroy_filter(struct tcf_proto *tp, struct cls_fl_filter *f,
 /* Whether a rule needs drivers which handle PSP to be offloaded */
 static bool fl_rule_uses_psp(const struct flow_rule *rule)
 {
-	return flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_PSP);
+	return flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_PSP) ||
+	       flow_action_has_psp(&rule->action);
 }
 
 static int fl_hw_replace_filter(struct tcf_proto *tp,
-- 
2.53.1-Meta

