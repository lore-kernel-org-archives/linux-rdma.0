Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551298;
	b=wya0Po2MFaijFjFJHPbroBIdY1Xx7jKLXig5w/Z5CWLN4lgQKKswLyvJ9rpFBjOVOpp3
	 ewpxIP/AGQjz4xu7cRxYY7Ic0UL7Lqw67kJHTgGYx/tKLwIOGOi7O6Inw31SS6vTZXC5I
	 0M+4cdrM0HDJWndPUKYRxPk/a4wj3KKsClWGpDEop9iSKFDc1KgAkwcEH/mAche/6YCPv
	 IAz0vM/rofpnS3ggRArILEb+GWEPmSUXG36h/zmkuM5zPJFoEJKBVEthTwdEz8wvRdBnm
	 NO1irFEC+u+xkCOiO047XQqC65ME4QA8ZRIQvEiScaZ+xX9l8uOEczZYgdMBl2Z3bTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=zNT8lE+MpCB8AWDrOOvIhfNVTzAsgOSM0LhSDQSTUuc=;
	b=LdAg70jCUtwdQKjgH3YnsfWM6gtqJmlWByzdUBZhlGeS9+UCghcvLlxBzuWuSmo+2bA9
	 WUmsePLLAhSUnwJ+XRa9fyJhVNX6SkCbV9yluvEA4tbZcsB9Kl2JwD+cWZtQMYtHyoPW+
	 adAuuDwmUatKcnS8iWMJo4MIN5CvECzG14tRsKAzQBOxxCaXc+fWiXG/mB0dgM9fsEkeO
	 2j270R77Lp7La/9v4TEqSvoaSa0v6St/aL0IKh8/2eqdbXjx27W4TCEcUA355xIYJxtEk
	 zYAz7DJT1933GSKXSGfmqHYdpP6hnnQRMu42OiJg4tNpIEpMcwdCAkofle59mxII3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=D8A6hh5I;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83289606A338;
	Thu, 17 Dec 2026 23:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83289606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=D8A6hh5I
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMXId1847388;
	Thu, 17 Dec 2026 15:47:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=zNT8lE+MpCB8AWDrOOvIhfNVTzAsgOSM0LhSD
	QSTUuc=; b=D8A6hh5IL8rNikQVxPf1QqKF1BblQfSO72BUukdvl8/TCqfGMfW/7
	9XIwpSuxlt+pFtKbGRPZ/Vk21iJ1BGqGkvez9Ivod0+fDwAW/HxS3nr2Z4+0lKkr
	7eX2udUQClGplX0TK4gpSlh4ghmOAn3IDAX+Jfmqv/awI2X2j0WI8IcWk9GP3D+5
	SmvmoVqd0+n/beAXB8DIWcoiPmlCTIaszJ8N12RWKFREbFzNYWHQ7tXPLcEPeqY8
	A4DOm5eXrKDRZl9CiuITdFu4lkLDYc6zTD2A1ZsrKTTHCjaeWwxxxcslN8mZ9PmH
	EoVVvT8UvyPiUjGbgRr0nkKrXI7v1yrAQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkyav2fvd-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:43 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::dac1) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:43 +0000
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
Subject: [PATCH net-next v5 06/12] net/sched: limit PSP offload to opted-in drivers
Date: Thu, 17 Dec 2026 15:47:12 -0800
Message-ID: <20261217234735.3362754-6-toddfreed@meta.com>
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
X-Proofpoint-ORIG-GUID: -f8LarBd7vPsvJ0n6lYsqLpkWHAoK_Ub
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXw9CIwdHPqGkJ
 468B2J2Sfi3+mEYfbXx2BoZHF++6QOSBy7xn8WKrdjasQrny+WzxJaIKn+Jm6DPjcMGJ2mzlOxS
 VnPoFuHsjw/ykPVRd32ao7f0pwSNbBq/sW8S1jX/KD7e1+pRPmP9MLrNvoMjjMnoXjb4ozYWF+v
 zZ47I088NdUpgp9v/FxKLrKA3xFanKWeDIFNzhUzBHjF4PhFupUPNwx69MvJuvsvEJuGr6SyhjD
 VNcuRYXqrjnZyUg1fwjcB6AVGYmUSFoqRwHD+9dJH+ROeOd1aFC2NJDD4UTpc/9anN7LHMdTJkp
 vpljx6UZdYz6k8R/qL4zItJsPNva3J9Xf1pC/NmKCHs+AYbHB4F7HAMmv2rAPor8Jx7FgCXNcrM
 lfdUSeSubwIt+Dn18z32Su641HotVg2RYhZsi4it/Ilz3tpxC9vQAnHkNkSMgtNyCwyUm2dQ4/G
 vLKdySRPVqay+KdK/8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXz3/kHUvSDaV5
 m09UFUiiIcxj7WjA8GwSVQZILXpvohU/31aJFjGwyJ1aG/wCh6AsJE0rxyZsh5x7OCO/C3Q3e69
 5UbKBrZdbc0v/n+yBQiyk3Z4MA6S050=
X-Proofpoint-GUID: -f8LarBd7vPsvJ0n6lYsqLpkWHAoK_Ub
X-Authority-Analysis: v=2.4 cv=APblVvzv c=1 sm=1 tr=0 ts=6b24749f cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=PAz_-FQ8hEVmOPYdF0yf:22 a=VabnemYjAAAA:8 a=ftUvXSiwVGT2JbwRVjsA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Some drivers offload rules without checking which keys they use, or
skip actions they don't know. Such drivers would offload a rule with
PSP matches or actions incorrectly, e.g. implement a rule with psp
encap as a plain redirect and send packets in clear text.

Make PSP support opt-in. Today no drivers offload rules with PSP matches
or actions, so there's no backwards compatibility concern. To opt in, a
driver which handles the PSP matches and actions, offloading them or
rejecting the rule, sets psp_offload in the flow_block_offload when it
binds a block.

Right after the driver's call, the core records psp_offload on the
callbacks which the driver added (flow_block_cb.psp_ok), and resets it,
since the drivers of an indirect block share it. This includes an
indirect driver which registers after the block was created
(existing_qdiscs_register()).

A rule which uses PSP is only given to the callbacks with psp_ok. With
skip_sw, it is rejected if the block has any callback without psp_ok;
tc_setup_cb_add() now takes an extack to say why. When a block's rules
are replayed to a callback which binds or unbinds, rules which use PSP
are skipped for a callback without psp_ok, and with skip_sw, the bind
fails.

Flower passes whether a rule has PSP matches; the other classifiers
have none and pass false. The psp action is added to that check by the
patch which makes it offloadable. No driver opts in yet, so rules with
PSP matches behave as before: with skip_sw they are rejected, otherwise
they run in software.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 include/net/flow_offload.h |  8 ++++++
 include/net/pkt_cls.h      |  5 ++--
 include/net/sch_generic.h  |  1 +
 net/core/flow_offload.c    | 21 ++++++++++++++
 net/sched/cls_api.c        | 56 ++++++++++++++++++++++++++++++++------
 net/sched/cls_bpf.c        |  7 +++--
 net/sched/cls_flower.c     | 24 ++++++++--------
 net/sched/cls_matchall.c   |  6 ++--
 net/sched/cls_u32.c        |  4 +--
 9 files changed, 103 insertions(+), 29 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee14308..84478b158221 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -592,6 +592,11 @@ struct flow_block_offload {
 	enum flow_block_binder_type binder_type;
 	bool block_shared;
 	bool unlocked_driver_cb;
+	/* Set by a driver which handles the PSP matches and actions, when it
+	 * binds a block: it offloads them, or rejects the rule. Rules which use
+	 * them are only given to its callbacks (flow_block_cb.psp_ok).
+	 */
+	bool psp_offload;
 	struct net *net;
 	struct flow_block *block;
 	struct list_head cb_list;
@@ -626,6 +631,7 @@ struct flow_block_cb {
 	void			(*release)(void *cb_priv);
 	struct flow_block_indr	indr;
 	unsigned int		refcnt;
+	bool			psp_ok;	/* its driver set psp_offload */
 };
 
 struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
@@ -640,6 +646,8 @@ struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
 					       void *indr_cb_priv,
 					       void (*cleanup)(struct flow_block_cb *block_cb));
 void flow_block_cb_free(struct flow_block_cb *block_cb);
+void flow_block_cb_psp_ok(struct flow_block_offload *bo,
+			  struct list_head *prev);
 
 struct flow_block_cb *flow_block_cb_lookup(struct flow_block *block,
 					   flow_setup_cb_t *cb, void *cb_ident);
diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 9382405b2bab..94ea06b37f68 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -606,7 +606,8 @@ int tc_setup_cb_call(struct tcf_block *block, enum tc_setup_type type,
 		     void *type_data, bool err_stop, bool rtnl_held);
 int tc_setup_cb_add(struct tcf_block *block, struct tcf_proto *tp,
 		    enum tc_setup_type type, void *type_data, bool err_stop,
-		    u32 *flags, unsigned int *in_hw_count, bool rtnl_held);
+		    bool psp, u32 *flags, unsigned int *in_hw_count,
+		    bool rtnl_held, struct netlink_ext_ack *extack);
 int tc_setup_cb_replace(struct tcf_block *block, struct tcf_proto *tp,
 			enum tc_setup_type type, void *type_data, bool err_stop,
 			u32 *old_flags, unsigned int *old_in_hw_count,
@@ -616,7 +617,7 @@ int tc_setup_cb_destroy(struct tcf_block *block, struct tcf_proto *tp,
 			enum tc_setup_type type, void *type_data, bool err_stop,
 			u32 *flags, unsigned int *in_hw_count, bool rtnl_held);
 int tc_setup_cb_reoffload(struct tcf_block *block, struct tcf_proto *tp,
-			  bool add, flow_setup_cb_t *cb,
+			  bool add, bool psp, flow_setup_cb_t *cb,
 			  enum tc_setup_type type, void *type_data,
 			  void *cb_priv, u32 *flags, unsigned int *in_hw_count);
 unsigned int tcf_exts_num_actions(struct tcf_exts *exts);
diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..672aff4e37a1 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -503,6 +503,7 @@ struct tcf_block {
 	atomic_t offloadcnt; /* Number of oddloaded filters */
 	unsigned int nooffloaddevcnt; /* Number of devs unable to do offload */
 	unsigned int lockeddevcnt; /* Number of devs that require rtnl lock. */
+	bool playback_psp_ok; /* psp_ok of the callback being replayed to */
 	struct {
 		struct tcf_chain *chain;
 		struct list_head filter_chain_list;
diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
index 5071d7fe6ce2..45a8354fd956 100644
--- a/net/core/flow_offload.c
+++ b/net/core/flow_offload.c
@@ -284,6 +284,22 @@ void flow_block_cb_free(struct flow_block_cb *block_cb)
 }
 EXPORT_SYMBOL(flow_block_cb_free);
 
+/* Records on the callbacks which a driver added to @bo after @prev, when it
+ * bound a block, whether it handles PSP. Resets @bo->psp_offload: the drivers
+ * of an indirect block share @bo.
+ */
+void flow_block_cb_psp_ok(struct flow_block_offload *bo,
+			  struct list_head *prev)
+{
+	struct flow_block_cb *block_cb;
+
+	block_cb = list_entry(prev, struct flow_block_cb, list);
+	if (bo->command == FLOW_BLOCK_BIND)
+		list_for_each_entry_continue(block_cb, &bo->cb_list, list)
+			block_cb->psp_ok = bo->psp_offload;
+	bo->psp_offload = false;
+}
+
 struct flow_block_cb *flow_block_cb_lookup(struct flow_block *block,
 					   flow_setup_cb_t *cb, void *cb_ident)
 {
@@ -423,6 +439,7 @@ static void existing_qdiscs_register(flow_indr_block_bind_cb_t *cb, void *cb_pri
 		bo.binder_type = cur->binder_type;
 		INIT_LIST_HEAD(&bo.cb_list);
 		cb(cur->dev, cur->sch, cb_priv, cur->type, &bo, cur->data, cur->cleanup);
+		flow_block_cb_psp_ok(&bo, &bo.cb_list);
 		list_splice(&bo.cb_list, cur->cb_list);
 	}
 }
@@ -618,9 +635,13 @@ int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
 	}
 
 	list_for_each_entry(this, &flow_block_indr_dev_list, list) {
+		struct list_head *prev = bo ? bo->cb_list.prev : NULL;
+
 		err = this->cb(dev, sch, this->cb_priv, type, bo, data, cleanup);
 		if (!err)
 			count++;
+		if (bo)
+			flow_block_cb_psp_ok(bo, prev);
 	}
 
 	mutex_unlock(&flow_indr_block_lock);
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index deea46ff4ad1..1805f80e9855 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -856,6 +856,7 @@ static int tcf_block_offload_cmd(struct tcf_block *block,
 				NL_SET_ERR_MSG(extack, "Driver ndo_setup_tc failed");
 			return err;
 		}
+		flow_block_cb_psp_ok(&bo, &bo.cb_list);
 
 		return tcf_block_setup(block, &bo);
 	}
@@ -1647,6 +1648,7 @@ static int tcf_block_bind(struct tcf_block *block,
 	lockdep_assert_held(&block->cb_lock);
 
 	list_for_each_entry(block_cb, &bo->cb_list, list) {
+		block->playback_psp_ok = block_cb->psp_ok;
 		err = tcf_block_playback_offloads(block, block_cb->cb,
 						  block_cb->cb_priv, true,
 						  tcf_block_offload_in_use(block),
@@ -1667,6 +1669,7 @@ static int tcf_block_bind(struct tcf_block *block,
 		list_del(&block_cb->driver_list);
 		if (i-- > 0) {
 			list_del(&block_cb->list);
+			block->playback_psp_ok = block_cb->psp_ok;
 			tcf_block_playback_offloads(block, block_cb->cb,
 						    block_cb->cb_priv, false,
 						    tcf_block_offload_in_use(block),
@@ -1688,6 +1691,7 @@ static void tcf_block_unbind(struct tcf_block *block,
 	lockdep_assert_held(&block->cb_lock);
 
 	list_for_each_entry_safe(block_cb, next, &bo->cb_list, list) {
+		block->playback_psp_ok = block_cb->psp_ok;
 		tcf_block_playback_offloads(block, block_cb->cb,
 					    block_cb->cb_priv, false,
 					    tcf_block_offload_in_use(block),
@@ -3654,15 +3658,32 @@ tc_cls_offload_cnt_reset(struct tcf_block *block, struct tcf_proto *tp,
 	spin_unlock(&tp->lock);
 }
 
+/* All the callbacks of @block are of drivers which handle PSP */
+static bool tcf_block_psp_ok(struct tcf_block *block)
+{
+	struct flow_block_cb *block_cb;
+
+	list_for_each_entry(block_cb, &block->flow_block.cb_list, list)
+		if (!block_cb->psp_ok)
+			return false;
+	return true;
+}
+
 static int
 __tc_setup_cb_call(struct tcf_block *block, enum tc_setup_type type,
-		   void *type_data, bool err_stop)
+		   void *type_data, bool err_stop, bool psp)
 {
 	struct flow_block_cb *block_cb;
 	int ok_count = 0;
 	int err;
 
 	list_for_each_entry(block_cb, &block->flow_block.cb_list, list) {
+		/* Some drivers offload a rule without the matches and actions
+		 * they don't know: a rule which uses PSP only goes to those
+		 * which handle it
+		 */
+		if (psp && !block_cb->psp_ok)
+			continue;
 		err = block_cb->cb(type, type_data, block_cb->cb_priv);
 		if (err) {
 			if (err_stop)
@@ -3694,7 +3715,7 @@ int tc_setup_cb_call(struct tcf_block *block, enum tc_setup_type type,
 		goto retry;
 	}
 
-	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop);
+	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop, false);
 
 	up_read(&block->cb_lock);
 	if (take_rtnl)
@@ -3711,7 +3732,8 @@ EXPORT_SYMBOL(tc_setup_cb_call);
 
 int tc_setup_cb_add(struct tcf_block *block, struct tcf_proto *tp,
 		    enum tc_setup_type type, void *type_data, bool err_stop,
-		    u32 *flags, unsigned int *in_hw_count, bool rtnl_held)
+		    bool psp, u32 *flags, unsigned int *in_hw_count,
+		    bool rtnl_held, struct netlink_ext_ack *extack)
 {
 	bool take_rtnl = READ_ONCE(block->lockeddevcnt) && !rtnl_held;
 	int ok_count;
@@ -3736,7 +3758,15 @@ int tc_setup_cb_add(struct tcf_block *block, struct tcf_proto *tp,
 		goto err_unlock;
 	}
 
-	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop);
+	/* With skip_sw, all the drivers of the block must take the rule */
+	if (psp && err_stop && !tcf_block_psp_ok(block)) {
+		NL_SET_ERR_MSG(extack,
+			       "PSP can't be offloaded to all the drivers of this block");
+		ok_count = -EOPNOTSUPP;
+		goto err_unlock;
+	}
+
+	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop, psp);
 	if (ok_count < 0)
 		goto err_unlock;
 
@@ -3792,7 +3822,7 @@ int tc_setup_cb_replace(struct tcf_block *block, struct tcf_proto *tp,
 	if (tp->ops->hw_del)
 		tp->ops->hw_del(tp, type_data);
 
-	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop);
+	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop, false);
 	if (ok_count < 0)
 		goto err_unlock;
 
@@ -3834,7 +3864,7 @@ int tc_setup_cb_destroy(struct tcf_block *block, struct tcf_proto *tp,
 		goto retry;
 	}
 
-	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop);
+	ok_count = __tc_setup_cb_call(block, type, type_data, err_stop, false);
 
 	tc_cls_offload_cnt_reset(block, tp, in_hw_count, flags);
 	if (tp->ops->hw_del)
@@ -3848,11 +3878,21 @@ int tc_setup_cb_destroy(struct tcf_block *block, struct tcf_proto *tp,
 EXPORT_SYMBOL(tc_setup_cb_destroy);
 
 int tc_setup_cb_reoffload(struct tcf_block *block, struct tcf_proto *tp,
-			  bool add, flow_setup_cb_t *cb,
+			  bool add, bool psp, flow_setup_cb_t *cb,
 			  enum tc_setup_type type, void *type_data,
 			  void *cb_priv, u32 *flags, unsigned int *in_hw_count)
 {
-	int err = cb(type, type_data, cb_priv);
+	int err;
+
+	/* A rule which uses PSP is never given to the callback of a driver
+	 * which doesn't handle PSP, nor removed from it: the playback which
+	 * calls this sets the callback's psp_ok. With skip_sw, that callback
+	 * can't join the block.
+	 */
+	if (psp && !block->playback_psp_ok)
+		return add && tc_skip_sw(*flags) ? -EOPNOTSUPP : 0;
+
+	err = cb(type, type_data, cb_priv);
 
 	if (err) {
 		if (add && tc_skip_sw(*flags))
diff --git a/net/sched/cls_bpf.c b/net/sched/cls_bpf.c
index 3aa9978bd050..09adcdedb0d1 100644
--- a/net/sched/cls_bpf.c
+++ b/net/sched/cls_bpf.c
@@ -170,8 +170,8 @@ static int cls_bpf_offload_cmd(struct tcf_proto *tp, struct cls_bpf_prog *prog,
 					  true);
 	else if (prog)
 		err = tc_setup_cb_add(block, tp, TC_SETUP_CLSBPF, &cls_bpf,
-				      skip_sw, &prog->gen_flags,
-				      &prog->in_hw_count, true);
+				      skip_sw, false, &prog->gen_flags,
+				      &prog->in_hw_count, true, extack);
 	else
 		err = tc_setup_cb_destroy(block, tp, TC_SETUP_CLSBPF, &cls_bpf,
 					  skip_sw, &oldprog->gen_flags,
@@ -706,7 +706,8 @@ static int cls_bpf_reoffload(struct tcf_proto *tp, bool add, flow_setup_cb_t *cb
 		cls_bpf.name = prog->bpf_name;
 		cls_bpf.exts_integrated = prog->exts_integrated;
 
-		err = tc_setup_cb_reoffload(block, tp, add, cb, TC_SETUP_CLSBPF,
+		err = tc_setup_cb_reoffload(block, tp, add, false, cb,
+					    TC_SETUP_CLSBPF,
 					    &cls_bpf, cb_priv, &prog->gen_flags,
 					    &prog->in_hw_count);
 		if (err)
diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index 744efd01e77f..deab65ffcb4f 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -459,6 +459,12 @@ static void fl_hw_destroy_filter(struct tcf_proto *tp, struct cls_fl_filter *f,
 
 }
 
+/* Whether a rule needs drivers which handle PSP to be offloaded */
+static bool fl_rule_uses_psp(const struct flow_rule *rule)
+{
+	return flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_PSP);
+}
+
 static int fl_hw_replace_filter(struct tcf_proto *tp,
 				struct cls_fl_filter *f, bool rtnl_held,
 				struct netlink_ext_ack *extack)
@@ -467,16 +473,7 @@ static int fl_hw_replace_filter(struct tcf_proto *tp,
 	struct flow_cls_offload cls_flower = {};
 	bool skip_sw = tc_skip_sw(f->flags);
 	int err = 0;
-
-	/* No driver offloads the PSP matches yet, and some offload a rule
-	 * without checking which keys it uses: it would match without them
-	 */
-	if (dissector_uses_key(&f->mask->dissector, FLOW_DISSECTOR_KEY_PSP)) {
-		if (!skip_sw)
-			return 0;
-		NL_SET_ERR_MSG_MOD(extack, "PSP matches can't be offloaded");
-		return -EOPNOTSUPP;
-	}
+	bool psp;
 
 	cls_flower.rule = flow_rule_alloc(tcf_exts_num_actions(&f->exts));
 	if (!cls_flower.rule)
@@ -498,8 +495,10 @@ static int fl_hw_replace_filter(struct tcf_proto *tp,
 		return skip_sw ? err : 0;
 	}
 
+	psp = fl_rule_uses_psp(cls_flower.rule);
 	err = tc_setup_cb_add(block, tp, TC_SETUP_CLSFLOWER, &cls_flower,
-			      skip_sw, &f->flags, &f->in_hw_count, rtnl_held);
+			      skip_sw, psp, &f->flags, &f->in_hw_count,
+			      rtnl_held, extack);
 	tc_cleanup_offload_action(&cls_flower.rule->action);
 	kfree(cls_flower.rule);
 
@@ -2813,7 +2812,8 @@ static int fl_reoffload(struct tcf_proto *tp, bool add, flow_setup_cb_t *cb,
 
 		cls_flower.classid = f->res.classid;
 
-		err = tc_setup_cb_reoffload(block, tp, add, cb,
+		err = tc_setup_cb_reoffload(block, tp, add,
+					    fl_rule_uses_psp(cls_flower.rule), cb,
 					    TC_SETUP_CLSFLOWER, &cls_flower,
 					    cb_priv, &f->flags,
 					    &f->in_hw_count);
diff --git a/net/sched/cls_matchall.c b/net/sched/cls_matchall.c
index 52be7660b682..b0ad1c4017e7 100644
--- a/net/sched/cls_matchall.c
+++ b/net/sched/cls_matchall.c
@@ -109,7 +109,8 @@ static int mall_replace_hw_filter(struct tcf_proto *tp,
 	}
 
 	err = tc_setup_cb_add(block, tp, TC_SETUP_CLSMATCHALL, &cls_mall,
-			      skip_sw, &head->flags, &head->in_hw_count, true);
+			      skip_sw, false, &head->flags, &head->in_hw_count,
+			      true, extack);
 	tc_cleanup_offload_action(&cls_mall.rule->action);
 	kfree(cls_mall.rule);
 
@@ -300,7 +301,8 @@ static int mall_reoffload(struct tcf_proto *tp, bool add, flow_setup_cb_t *cb,
 		return add && tc_skip_sw(head->flags) ? err : 0;
 	}
 
-	err = tc_setup_cb_reoffload(block, tp, add, cb, TC_SETUP_CLSMATCHALL,
+	err = tc_setup_cb_reoffload(block, tp, add, false, cb,
+				    TC_SETUP_CLSMATCHALL,
 				    &cls_mall, cb_priv, &head->flags,
 				    &head->in_hw_count);
 	tc_cleanup_offload_action(&cls_mall.rule->action);
diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 2c1dd926f6c0..4b464b0ae16a 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -575,7 +575,7 @@ static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knode *n,
 		cls_u32.knode.link_handle = ht->handle;
 
 	err = tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, skip_sw,
-			      &n->flags, &n->in_hw_count, true);
+			      false, &n->flags, &n->in_hw_count, true, extack);
 	if (err) {
 		if (new_handle)
 			u32_remove_hw_knode(tp, n, NULL);
@@ -1318,7 +1318,7 @@ static int u32_reoffload_knode(struct tcf_proto *tp, struct tc_u_knode *n,
 			cls_u32.knode.link_handle = ht->handle;
 	}
 
-	return tc_setup_cb_reoffload(block, tp, add, cb, TC_SETUP_CLSU32,
+	return tc_setup_cb_reoffload(block, tp, add, false, cb, TC_SETUP_CLSU32,
 				     &cls_u32, cb_priv, &n->flags,
 				     &n->in_hw_count);
 }
-- 
2.53.1-Meta

