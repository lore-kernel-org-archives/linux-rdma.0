Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683681;
	b=tC9BrtidfLz9jvmqcWhDk73dMxkCmokD01+mjVxDTUuRUsRZVs5lv2P9gP7KcwZJP7OM
	 tVL7EZXohIRcD5i54XzSfHQf5v0pjXBsvdiRXgy+y8h1p3gE19o0mQX63JEKKzpm8+dhy
	 Y+YF/VDpAdVM+4NSUveu49qI698tnzdgk1z1OUiXnbnVwDz6wIVqsqcDuPVpKjE7m/Rf8
	 JjlqWh6noMUtudcqRVNvEWAljTY0TCUKopVKoQNDQq044KJdMCcDsdXWNGhR7OalKrvh6
	 pkPTmtln50R/mgb7qmUUIXaF4tUhJaUAr7khaPNXwy01A4EAf6Z0ta6lDNnBvrJQoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=8EAOmHJnESxFk9r+CLz9qPL6W6zGXxbjxJWoO7DoYuQ=;
	b=OwlHoAEYD3p4De5sVPoruVJShcydR3rn0juD47kkShd9EhekImMpu7nziC1fCuYY7kFD
	 lQ1mqPa2f4mDff6vqYemVQTb6qyQ97mRb2KMGfvjaRrASh+52fOE+fz5lQoh64eSEH8x7
	 MgaJLpY/4vDIfzIr5f5J2Phn9ZIxkSCtWBDOXeukf3RvVI9SsdrqrdGKBough7bGHL0s2
	 ndhfntQjgh35Su7Wtnt7mUOO6LaAS9Y49pEy1YPH0mRAtuxuGB9a+L1gawa03YdtkW0NV
	 rLTlV9zbZ92Cf9iDg908Ks1QeeL4F3YnESfWTDXFOH3o82vdiQAzhcoM3+WG4UknSsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ApkjjZh+;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41335606A68A;
	Mon,  7 Dec 2026 22:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41335606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ApkjjZh+
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVvWn4106183;
	Mon, 7 Dec 2026 14:48:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=8EAOmHJnESxFk9r+CLz9qPL6W6zGXxbjxJWoO
	7DoYuQ=; b=ApkjjZh+fjVftciYZxw7QKAmjgWDYVYyA061LHLSRkTs8xHbNjBGX
	1IXvQlOoZswlQKfNS3RsvNy+D/ow1bda1buMGUcJ4S8epE5xm+7ZbHzR9GaHZGHa
	HB1o1yRnT6ql6cPNRYG2k2b/Gw5WlXgz/jBi5zcj151j12qrsLgksU4mfsC5TLck
	OpCK0CJ0JmsYGkaR2eI7VPL84aln3ScKdAnc2ncBCjjfe34QcMv1eqnh61U47UlI
	Ea3NAHBB0uRFej/IDf36Cz2GnZxSoJfCV67rO0WSsPe+jZWatisFaPARr9pIL9di
	G/aOaxSUT2uI+BOrN0fic7LD9CzGg1IsQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd7gvryve-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:48:00 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:47:58 +0000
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
        Kuniyuki Iwashima <kuniyu@google.com>, <bpf@vger.kernel.org>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?=
	<ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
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
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann
	<daniel@iogearbox.net>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman
	<eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis
	<emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        John
 Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v4 05/13] net: add METADATA_PSP dst to carry a psp association on an skb
Date: Mon, 7 Dec 2026 14:47:18 -0800
Message-ID: <20261207224731.1740952-6-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207224731.1740952-1-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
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
X-Authority-Analysis: v=2.4 cv=Mer5KJ/f c=1 sm=1 tr=0 ts=6b1737a0 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=214wYMtwQuw2s3MgbIgA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX3fO7VuT1L3CS
 GKh8rMomhIC8JlXk48PC62kvItcR/yg61bowMUZY22ReuS1DER91cO8II0nFL8O2ATdD65dbpMT
 R8HkG/Zx9q9RtiHvrj/iIXfzkDvGA8U=
X-Proofpoint-ORIG-GUID: i5I8gp9tnyAAj0PvzoiAysnnFmgAmWug
X-Proofpoint-GUID: i5I8gp9tnyAAj0PvzoiAysnnFmgAmWug
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX6nOz5RQsFmjS
 XqMeNKq2ChJN8wOBcdPLg+wfOLcy8kXNRLNozJoe1/WlezXSmlTgxQ/XWoRpo3pvkNBtEhZ2Xiz
 7xIxUyPhuivmyjAsRF9wVgk5oYc3HqDUmd6AzTMyLDAP8s2q7mDVX8ehgpCxEdoagF6P5KGdinA
 QTqhozIiFCdIRAZkdiW+9EjXrwTH1risPYnujB8bD5/WK0MBbjn5G3uRHvBOJymOpFW/RLCvf1l
 Irb82NEvi84XECznnqGMU0w/orbvyikOKXy0UFXTKLoGQVF8bj+rQk/CH3BjefWl217nKztSolG
 vZHUPg2D81nOq6YDw4i9/Tz50+gDP0VQDh5ZGhfTdQS0UmE6rnfLNmf8Ibig6xb+FFDuVcTBkyD
 bi68rg291T/mOKKO6D81StMkJ/+1tg8GpsLOcnfQniTuIaqm/a2Tny2+cO9hBvBR8d4AiXiot2i
 RxoXGR6sc/mouV1egVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

Add a metadata_dst type holding a reference to a PSP association, so
that an association can be attached to an skb that has no socket, e.g.
by a tc action.

Change psp_skb_get_assoc_rcu() to check for METADATA_PSP, then fall back
to the socket, so that existing driver Tx paths (mlx5, netdevsim)
encrypt such packets without any changes.

Once an skb has been marked for PSP xmit, it must be transmitted on the
correct device, otherwise it may go onto the wire in clear text. This
rule is enforced for packets of a PSP socket in sk_validate_xmit_skb().

For a socket-less PSP packet, attaching the PSP metadata dst encodes
this intent. But the dst can be removed on the way, so add a new skb
bit, skb->psp_md, in a hole next to skb->decrypted. Whatever attaches
the dst sets it (along with skb->decrypted) so that the rule can
nevertheless be enforced. It also provides a fast way to skip the new
code paths for unrelated packets.

__dev_queue_xmit() normally releases the dst before queueing. Add a new
check for a PSP metadata dst at that point. If it's the wrong device,
drop the packet; if it's the right device, keep the dst so that the
driver can use it.

The right device is the PSP device's main netdev: devices associated
with it (dev-assoc, e.g. veth or netkit) have its psp_dev too, but
forward the packet rather than encrypt it, and drop the dst on the way.
Prevent xmit on those.

Also check that the packet will still fit the device's MTU once the
device adds the PSP encapsulation (UDP + PSP + ICV, 40 bytes), and drop
it with SKB_DROP_REASON_PKT_TOO_BIG otherwise. Note that no ICMP error
is sent in this case. PSP sockets do leave room for it
(psp_sk_overhead()).

Check a packet with the bit again when it is validated at dequeue, in
sk_validate_xmit_skb(): the PSP device may have been unregistered since
enqueue.

Attaching a METADATA_PSP dst to a packet of a socket with its own
encryption offload (PSP or kTLS) would result in an ambiguous
configuration ; act_psp will drop such packets.

Put the new checks on the transmit path behind a static key,
psp_md_needed, so that configurations which aren't using socket-less PSP
don't pay to evaluate them.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---

Notes:
    Sashiko asked whether IP refragmentation (sch_fragment(), after act_ct
    defrag and a mirred redirect) can send the fragments of a psp encap'd
    packet without skb->decrypted and skb->psp_md, so in the clear.
    "net: don't fragment decrypted skbs", in the PSP fixes for net, makes
    ip_do_fragment() and ip6_fragment() refuse an skb with skb->decrypted
    set, so psp encap'd packets are dropped there rather than fragmented:
    
    https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com
    
    net-next doesn't have it yet.

 include/linux/skbuff.h      |   6 ++
 include/net/dst_metadata.h  |  12 ++++
 include/net/psp/functions.h | 127 +++++++++++++++++++++++++++++++++++-
 net/core/dev.c              |  56 ++++++++++++----
 net/core/dst.c              |   5 ++
 net/psp/psp_main.c          |  36 ++++++++++
 6 files changed, 230 insertions(+), 12 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..616a330d0fc9 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -865,6 +865,9 @@ enum skb_tstamp_type {
  *		unreadable.
  *	@dst_pending_confirm: need to confirm neighbour
  *	@decrypted: Decrypted SKB
+ *	@psp_md: a METADATA_PSP dst was attached: the PSP device must encrypt
+ *		the packet with its association, else the packet is dropped,
+ *		even if it has lost the dst since
  *	@slow_gro: state present at GRO time, slower prepare step required
  *	@tstamp_type: When set, skb->tstamp has the
  *		delivery_time clock base of skb->tstamp.
@@ -1039,6 +1042,9 @@ struct sk_buff {
 #endif
 #ifdef CONFIG_SKB_DECRYPTED
 	__u8			decrypted:1;
+#endif
+#ifdef CONFIG_INET_PSP
+	__u8			psp_md:1;
 #endif
 	__u8			slow_gro:1;
 #if IS_ENABLED(CONFIG_IP_SCTP)
diff --git a/include/net/dst_metadata.h b/include/net/dst_metadata.h
index 02fffbb85099..9a66eaf1fc48 100644
--- a/include/net/dst_metadata.h
+++ b/include/net/dst_metadata.h
@@ -13,6 +13,7 @@ enum metadata_type {
 	METADATA_HW_PORT_MUX,
 	METADATA_MACSEC,
 	METADATA_XFRM,
+	METADATA_PSP,
 };
 
 struct hw_port_info {
@@ -30,6 +31,14 @@ struct xfrm_md_info {
 	struct dst_entry *dst_orig;
 };
 
+/**
+ * struct psp_md_info - PSP association to encrypt a packet with
+ * @pas: association, the metadata_dst holds a reference on it
+ */
+struct psp_md_info {
+	struct psp_assoc *pas;
+};
+
 struct metadata_dst {
 	struct dst_entry		dst;
 	enum metadata_type		type;
@@ -38,6 +47,7 @@ struct metadata_dst {
 		struct hw_port_info	port_info;
 		struct macsec_info	macsec_info;
 		struct xfrm_md_info	xfrm_info;
+		struct psp_md_info	psp_info;
 	} u;
 };
 
@@ -127,6 +137,8 @@ static inline int skb_metadata_dst_cmp(const struct sk_buff *skb_a,
 	case METADATA_XFRM:
 		return memcmp(&a->u.xfrm_info, &b->u.xfrm_info,
 			      sizeof(a->u.xfrm_info));
+	case METADATA_PSP:
+		return a->u.psp_info.pas != b->u.psp_info.pas;
 	default:
 		return 1;
 	}
diff --git a/include/net/psp/functions.h b/include/net/psp/functions.h
index 9de7ecabd59e..5de607b0e4dc 100644
--- a/include/net/psp/functions.h
+++ b/include/net/psp/functions.h
@@ -5,7 +5,10 @@
 
 #include <linux/skbuff.h>
 #include <linux/rcupdate.h>
+#include <linux/jump_label_ratelimit.h>
 #include <linux/udp.h>
+#include <net/dst_metadata.h>
+#include <net/gso.h>
 #include <net/sock.h>
 #include <net/tcp.h>
 #include <net/psp/types.h>
@@ -22,10 +25,33 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 int psp_dev_rcv(struct sk_buff *skb, u16 dev_id, u8 generation, bool strip_icv);
 
 /* Kernel-facing API */
+#if IS_ENABLED(CONFIG_INET_PSP)
 void psp_assoc_put(struct psp_assoc *pas);
 struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id);
+struct metadata_dst *psp_md_alloc(struct psp_assoc *pas);
+
+extern struct static_key_false_deferred psp_md_needed;
+
+/* A METADATA_PSP dst may exist: the transmit path has to check for it */
+static inline bool psp_md_needed_on(void)
+{
+	return static_branch_unlikely(&psp_md_needed.key);
+}
+
+/* Pairs with psp_md_alloc(), from metadata_dst_free() */
+static inline void psp_md_put(void)
+{
+	static_branch_slow_dec_deferred(&psp_md_needed);
+}
+
+/* A METADATA_PSP dst was attached to @skb, which it may have lost since.
+ * Not behind psp_md_needed: the packet can outlive the last such dst.
+ */
+static inline bool psp_skb_md_marked(const struct sk_buff *skb)
+{
+	return skb->psp_md;
+}
 
-#if IS_ENABLED(CONFIG_INET_PSP)
 unsigned int psp_key_size(u32 version);
 void psp_sk_assoc_free(struct sock *sk);
 void psp_twsk_init(struct inet_timewait_sock *tw, const struct sock *sk);
@@ -137,14 +163,94 @@ static inline struct psp_assoc *psp_sk_get_assoc_rcu(const struct sock *sk)
 	return pas;
 }
 
+static inline struct psp_assoc *psp_skb_md_assoc(const struct sk_buff *skb)
+{
+	struct metadata_dst *md_dst;
+
+	/* a packet given a METADATA_PSP dst is marked: others don't need to
+	 * look at their dst
+	 */
+	if (!psp_md_needed_on() || !psp_skb_md_marked(skb))
+		return NULL;
+
+	md_dst = skb_metadata_dst(skb);
+	if (md_dst && md_dst->type == METADATA_PSP)
+		return md_dst->u.psp_info.pas;
+
+	return NULL;
+}
+
 static inline struct psp_assoc *psp_skb_get_assoc_rcu(struct sk_buff *skb)
 {
+	struct psp_assoc *pas;
+
+	pas = psp_skb_md_assoc(skb);
+	if (pas)
+		return pas;
+
 	if (!skb->decrypted || !skb->sk)
 		return NULL;
 
 	return psp_sk_get_assoc_rcu(skb->sk);
 }
 
+/**
+ * psp_xmit_md() - validate psp association attached as a metadata dst
+ * @skb: packet about to be queued for transmission, or validated before
+ *	 the device transmits it
+ * @dev: device it is queued on, or transmitted by
+ *
+ * If the skb has a psp association attached as metadata dst, this indicates
+ * intent to transmit encrypted, which will only happen when transmit on
+ * the main netdev of its psp device. A packet which was given the dst, but
+ * has lost it since (e.g. a tc action replaced it), must be dropped.
+ *
+ * Also check that the packet will still fit @dev's MTU once the device has
+ * added the PSP encapsulation. Sockets leave room for it (psp_sk_overhead()),
+ * whoever attached the association may not have.
+ *
+ * returns:
+ *   0 if @skb was not given a psp association, or none of the METADATA_PSP
+ *     dsts exist any more: then sk_validate_xmit_skb() drops it if it was,
+ *     as it is marked decrypted
+ *   1 if it was and the dst must be kept for the driver
+ *  -EINVAL if the packet must be dropped, it lost its association, or @dev
+ *	    isn't the main netdev of its psp device
+ *  -EMSGSIZE if the packet must be dropped, too big once encapsulated
+ */
+static inline int psp_xmit_md(const struct sk_buff *skb,
+			      const struct net_device *dev)
+{
+	unsigned int psp_encap = sizeof(struct udphdr) + PSP_HDR_SIZE +
+				 PSP_TRL_SIZE;
+	struct psp_assoc *pas;
+	unsigned int mtu;
+
+	if (likely(!psp_md_needed_on() || !psp_skb_md_marked(skb)))
+		return 0;
+
+	pas = psp_skb_md_assoc(skb);
+	if (!pas)
+		return -EINVAL;
+
+	if (rcu_access_pointer(dev->psp_dev) != pas->psd ||
+	    dev != pas->psd->main_netdev)
+		return -EINVAL;
+
+	mtu = READ_ONCE(dev->mtu);
+	if (mtu <= psp_encap)
+		return -EMSGSIZE;
+	mtu -= psp_encap;
+	if (skb_is_gso(skb)) {
+		if (!skb_gso_validate_network_len(skb, mtu))
+			return -EMSGSIZE;
+	} else if (skb->len - skb_network_offset(skb) > mtu) {
+		return -EMSGSIZE;
+	}
+
+	return 1;
+}
+
 static inline unsigned int psp_sk_overhead(const struct sock *sk)
 {
 	int psp_encap = sizeof(struct udphdr) + PSP_HDR_SIZE + PSP_TRL_SIZE;
@@ -153,6 +259,25 @@ static inline unsigned int psp_sk_overhead(const struct sock *sk)
 	return pas && pas->tx.spi ? psp_encap : 0;
 }
 #else
+static inline void psp_assoc_put(struct psp_assoc *pas) { }
+static inline bool psp_md_needed_on(void) { return false; }
+static inline void psp_md_put(void) { }
+static inline bool psp_skb_md_marked(const struct sk_buff *skb)
+{
+	return false;
+}
+
+static inline struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id)
+{
+	return NULL;
+}
+
+static inline int psp_xmit_md(const struct sk_buff *skb,
+			      const struct net_device *dev)
+{
+	return 0;
+}
+
 static inline void psp_sk_assoc_free(struct sock *sk) { }
 static inline void
 psp_twsk_init(struct inet_timewait_sock *tw, const struct sock *sk) { }
diff --git a/net/core/dev.c b/net/core/dev.c
index b7757f91fdf9..7046dca438d1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -111,6 +111,7 @@
 #include <net/pkt_cls.h>
 #include <net/checksum.h>
 #include <net/xfrm.h>
+#include <net/psp/functions.h>
 #include <net/tcx.h>
 #include <linux/highmem.h>
 #include <linux/init.h>
@@ -4143,9 +4144,14 @@ int skb_csum_hwoffload_help(struct sk_buff *skb,
 }
 EXPORT_SYMBOL(skb_csum_hwoffload_help);
 
-/* Checks if this SKB belongs to an HW offloaded socket
- * and whether any SW fallbacks are required based on dev.
- * Check decrypted mark in case skb_orphan() cleared socket.
+/* Validate an skb for device encryption offload. If the skb belongs to an HW
+ * offloaded socket, apply the socket's callback, unless the skb also carries a
+ * PSP association: then it is dropped. Otherwise, an skb which carries a PSP
+ * association is checked again against dev: the PSP device may have been
+ * unregistered while the skb was queued. An skb marked decrypted (to be
+ * encrypted by the device) without either is dropped rather than sent in clear
+ * text. The mark survives losing the socket to skb_orphan(), or the PSP
+ * metadata dst to routing.
  */
 static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
 					    struct net_device *dev)
@@ -4158,17 +4164,36 @@ static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
 	sk_validate = NULL;
 	if (sk) {
 		if (sk_fullsock(sk))
-			sk_validate = sk->sk_validate_xmit_skb;
+			sk_validate = READ_ONCE(sk->sk_validate_xmit_skb);
 		else if (sk_is_inet(sk) && sk->sk_state == TCP_TIME_WAIT)
 			sk_validate = inet_twsk(sk)->tw_validate_xmit_skb;
 	}
 
 	if (sk_validate) {
-		skb = sk_validate(sk, dev, skb);
+		/* the socket's validator would apply instead of checking the
+		 * association. A METADATA_PSP dst isn't given to the packets
+		 * of a socket with its own offload, but the socket can gain
+		 * one while such a packet is queued.
+		 */
+		if (psp_skb_md_marked(skb)) {
+			kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
+			skb = NULL;
+		} else {
+			skb = sk_validate(sk, dev, skb);
+		}
 	} else if (unlikely(skb_is_decrypted(skb))) {
-		pr_warn_ratelimited("unencrypted skb with no associated socket - dropping\n");
-		kfree_skb(skb);
-		skb = NULL;
+		int psp = psp_xmit_md(skb, dev);
+
+		if (!psp) {
+			pr_warn_ratelimited("unencrypted skb with no associated socket - dropping\n");
+			kfree_skb(skb);
+			skb = NULL;
+		} else if (psp < 0) {
+			kfree_skb_reason(skb, psp == -EMSGSIZE ?
+					 SKB_DROP_REASON_PKT_TOO_BIG :
+					 SKB_DROP_REASON_PSP_OUTPUT);
+			skb = NULL;
+		}
 	}
 #endif
 
@@ -5004,7 +5029,7 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 	struct net_device *dev = skb->dev;
 	struct netdev_queue *txq = NULL;
 	enum skb_drop_reason reason;
-	int cpu, rc = -ENOMEM;
+	int cpu, psp, rc = -ENOMEM;
 	bool again = false;
 	struct Qdisc *q;
 
@@ -5053,10 +5078,19 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 			txq = netdev_tx_queue_mapping(dev, skb);
 	}
 #endif
+	psp = psp_xmit_md(skb, dev);
+	if (unlikely(psp < 0)) {
+		reason = psp == -EMSGSIZE ? SKB_DROP_REASON_PKT_TOO_BIG :
+					    SKB_DROP_REASON_PSP_OUTPUT;
+		rc = psp;
+		goto drop;
+	}
+
 	/* If device/qdisc don't need skb->dst, release it right now while
-	 * its hot in this cpu cache.
+	 * its hot in this cpu cache. A PSP metadata dst carries the packet's
+	 * association to the driver, so keep it in that case.
 	 */
-	if (dev->priv_flags & IFF_XMIT_DST_RELEASE)
+	if ((dev->priv_flags & IFF_XMIT_DST_RELEASE) && likely(!psp))
 		skb_dst_drop(skb);
 	else
 		skb_dst_force(skb);
diff --git a/net/core/dst.c b/net/core/dst.c
index 092861133023..9ff38244b52b 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -26,6 +26,7 @@
 
 #include <net/dst.h>
 #include <net/dst_metadata.h>
+#include <net/psp/functions.h>
 
 int dst_discard_out(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
@@ -313,6 +314,10 @@ void metadata_dst_free(struct metadata_dst *md_dst)
 #endif
 	if (md_dst->type == METADATA_XFRM)
 		dst_release(md_dst->u.xfrm_info.dst_orig);
+	if (md_dst->type == METADATA_PSP) {
+		psp_assoc_put(md_dst->u.psp_info.pas);
+		psp_md_put();
+	}
 	kfree(md_dst);
 }
 EXPORT_SYMBOL_GPL(metadata_dst_free);
diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index 2a281be8fbc5..f937fb2531e1 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -217,6 +217,42 @@ unsigned int psp_key_size(u32 version)
 }
 EXPORT_SYMBOL(psp_key_size);
 
+/* Enabled while any METADATA_PSP dst exists, so that the transmit path of
+ * hosts which don't use socket-less PSP doesn't look for one. Disabled with
+ * a delay: the last dst is freed from a context which can't sleep.
+ */
+DEFINE_STATIC_KEY_DEFERRED_FALSE(psp_md_needed, HZ);
+EXPORT_SYMBOL_GPL(psp_md_needed);
+
+/**
+ * psp_md_alloc() - allocate a METADATA_PSP dst for an association
+ * @pas: association, the dst takes a reference on it
+ *
+ * The caller must also set skb->decrypted and skb->psp_md on the packets it
+ * attaches the dst to: the transmit path only looks for the dst on packets
+ * with psp_md set, and drops them if they have lost it.
+ *
+ * Context: process context, may sleep.
+ * Return: the dst, or NULL on failure.
+ */
+struct metadata_dst *psp_md_alloc(struct psp_assoc *pas)
+{
+	struct metadata_dst *md;
+
+	if (!static_branch_inc(&psp_md_needed.key))
+		return NULL;
+	md = metadata_dst_alloc(0, METADATA_PSP, GFP_KERNEL);
+	if (!md) {
+		static_branch_slow_dec_deferred(&psp_md_needed);
+		return NULL;
+	}
+	refcount_inc(&pas->refcnt);
+	md->u.psp_info.pas = pas;
+
+	return md;
+}
+EXPORT_SYMBOL_GPL(psp_md_alloc);
+
 /* A bit of theory: Selection of the source port.
  *
  * We need some entropy, so that multiple flows use different
-- 
2.53.1-Meta

