Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683677;
	b=zfB7b3ryUa25EoH2WoFtkPtpmjXLm3AdEIVGfwho3xFQcw8355SVaEZLNZOAegpkNsWU
	 DpEwfu9YVrY7oJB1mWhNSngpKyQZY+OaTzpfv3gGjeaS/QCscCyD8TpSEHlmHK7tIpDXz
	 XcKsSrSJ1tVGynT59KIqT2NM6wKpIgmVMR+96jFpJc4X7dIcbnmiqMia2fG0/o8H7g0Nh
	 8FTyz8TIDf8bxxrFL4EKw/vjXluBb31XTfENBbL1MlzgQRWmzOuj5evsDKSV+7sVvZ4sy
	 Pp8hjlFAXpGntgHhD4x0yExQ3BwEmOImJKAI8BpC2Tzw2d5o11XZk8AkTQ4xsmd+HDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=V4mbrM7GcRZb23Mw92IaTK81KhkT0fFUqTWWPT1z1DM=;
	b=1GmgjmPVQwjHHDhRdyUzx5RvEZ0OBJwjENb0Cmj8DSPmG0ID7cMcLB4TlQMFCy8uW+tw
	 ov605M4l2RNFOWnEEqprwRyvdpKq/dgtw5j9sTWBPJqWZIyf/hpXBtuZ8F3qah1Pv6hre
	 fvYLf2ZHxFxaLE9wFZ9Of4bDjbwZYENXY4Ux/BZxpqFNn63RO25DRAHXsTziXD/onkFEI
	 zVMgoAmccYaQX09yn1skReNOMJvV89ihegd9I7Zdcd7DH6TNrh59Egjsn43pL/tabHfEM
	 VGLIyEOXMH2O6h80OR4TpLuanB7p6dj2DNuCAIdxd/FLF21hRq4f9bmcCYiVCZFfIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=d+Q39FPJ;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CA8606A32F;
	Mon,  7 Dec 2026 22:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=d+Q39FPJ
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVmx01295132;
	Mon, 7 Dec 2026 14:47:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=V4mbrM7GcRZb23Mw92IaTK81KhkT0fFUqTWWP
	T1z1DM=; b=d+Q39FPJoBS/P82Ya+75Nt65l/K2f7/gyhWlXWoM2G+0GQSGbDoAz
	1OVPIITo44jOQMz/uZVm6p06E0XrzUv5frJzAYpYaq6CUgl/k6JYkOQPNx0I95u1
	CPs8ohfQmimS+fHwVfeUFNVSExW6ALfmVXBYTiVCrShe5C+ldXySaKRFh5pUF+aa
	U5OTa40PDjOm9Xob4aEapUnZZFxwTrsjgqml+VcaY1gN6BJuPOkOkz6gNccz/FJZ
	21ScnfuCkSjjFBBkxQbpzHzwgpHGrmffVpXX/ctxoHE03A9zoCQVdYw1I84UeLX8
	3tq1rF1eldvCeZ4hS+AdQEtm3s6Nb8xZQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2uwfvd-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:47:52 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:47:51 +0000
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
Subject: [PATCH net-next v4 02/13] psp: take the psp nexthdr from the packet on encap
Date: Mon, 7 Dec 2026 14:47:15 -0800
Message-ID: <20261207224731.1740952-3-toddfreed@meta.com>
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
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b173798 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=tpM8CJlwf7uhpglF1g9U:22 a=VabnemYjAAAA:8 a=03990i5_SBXqFRaEe1MA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX3swjoL2lKJqA
 fRl0Kborin1HXPVaIPvWSaN1dHXrhwwYGW+OGnmZB9zW4Q/NFqfb0r++m/M3WjInLoqjIWA2ZzL
 cWNaoJMtCyM78kFWKz56DHO210o/0xDklFiw/uOcN4er8OrXOSCyKVShFfLsld0P0hY23Ks07Fp
 WsgWJ7CrvSsrdj/EEsgmQOmNOwJwJfKUE7jfFPaWcij2ymfOnh3rsSoaknLQL2VP8Mti5a1Ryh/
 McwhKyMuTvziOJrkC4iIEdlXa1dJGTwYy5LyuawYHRvAowPRMPlCGYaHB3nqcrpuQTv4DBy106L
 dD/MlLDHqUFROONk4GZU+SaO6cR6us+WHoZqQEkqe9/Lydu5ysrgTl1TtzOl1+9qbSPl1fxwJir
 EzwoPZTw0F/WB1cIR5nx9FK3h/4iNYK8XQZ2DOKSyO6exeI4yK3Cd2A6dkyCwFZYsala9mK0lVl
 0mMo/uHZV5VvFFUKCWA==
X-Proofpoint-ORIG-GUID: vux_APEenZ-pvFf8Cr0IGu9NRqIr4c6x
X-Proofpoint-GUID: vux_APEenZ-pvFf8Cr0IGu9NRqIr4c6x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX1zg6mJRaEBt3
 D1/H4EZj0m/9bLaO7LQZlIzJB/IhgAIM7Zo5bD++sHuupSfjqGIkR3I1Py0b4Q+Y4O0E0v2GyDt
 ZQy+aU3+U23GxcwY0MO6a4OrlMFV7zk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

PSP socket support has thus far been limited to TCP, and
psp_dev_encapsulate() hardcodes IPPROTO_TCP as the PSP next header.

Socket-less PSP associations will also support UDP traffic. Populate the
PSP next header from the IP header of the original packet instead.

With the next header taken from the fixed header, psp_dev_encapsulate()
now refuses some cases which are unsupported:

 - IPv4 and IPv6 fragments. Non-initial fragments have no L4 header, so
   this cannot work. With the PSP fixes for net, the stack doesn't
   fragment the packets of PSP sockets ("net: don't fragment decrypted
   skbs").
 - IPv6 extension headers. More generally, any packet whose transport
   header isn't right after the IP header (IPv4 options are fine). Some
   of these could be supported in the future. With the PSP fixes for
   net, the packets of PSP sockets with extension headers are dropped
   ("psp: don't encapsulate ipv6 packets with extension headers").
 - Already encapsulated for a tunnel (skb->encapsulation). Their inner
   headers are already set up.
 - A checksum to complete (CHECKSUM_PARTIAL) for a next header other than
   TCP or UDP, which the device can't complete behind the PSP header.
   Software GSO of a tunnel with an outer checksum, e.g. GRE with csum,
   clears skb->encapsulation on the segments but leaves the outer checksum
   to the device.

Both callers of psp_dev_encapsulate(), mlx5 and netdevsim, drop the
packet when it returns false. So this isn't a behavior change for PSP
sockets with the PSP fixes for net; without them, the packets of PSP
sockets in the first two cases, which went out malformed, are now
dropped.

mlx5e also fixes up the TCP checksum of GSO skbs for the device, which
is only valid for TCP. Have the stack segment other GSO skbs, e.g. UDP
from socket-less associations, in software. Likewise the device only
completes a TCP or UDP checksum behind the PSP header: have the stack
checksum the other CHECKSUM_PARTIAL skbs.

For the outer UDP source port, psp_write_headers() already branches to
use TCP ehash if the skb has a socket, with fallback to
udp_flow_src_port(). Previously, sk always meant TCP. Add an explicit
check on nexthdr, and on the socket being a TCP one (a raw or packet
socket can send TCP segments, and has no sk_hash), so that the fallback
branch is taken for other packets. udp_flow_src_port() hashes the flow
if the skb has no hash yet. Move the source port selection to a helper,
which psp_dev_encapsulate() calls before the headers are moved and the
IP protocol rewritten, so that the hash covers the packet's own flow
rather than the outer headers being written. psp_write_headers() then
takes the port through its sport argument, which was unused. Also remove
the unused sport argument of psp_dev_encapsulate(): both callers pass 0.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c    |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  33 +++++
 drivers/net/netdevsim/psp.c                   |   2 +-
 include/net/psp/functions.h                   |   2 +-
 net/psp/psp_main.c                            | 124 +++++++++++++-----
 5 files changed, 125 insertions(+), 38 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
index 8b474f75dd61..2d3fe248c4a7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
@@ -171,7 +171,7 @@ bool mlx5e_psp_handle_tx_skb(struct net_device *netdev,
 		return true;
 
 	/* psp_encap of the packet */
-	if (!psp_dev_encapsulate(net, skb, psp_st->spi, psp_st->ver, 0)) {
+	if (!psp_dev_encapsulate(net, skb, psp_st->spi, psp_st->ver)) {
 		kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
 		atomic_inc(&priv->psp->tx_drop);
 		return false;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 8be881065959..b761142fe881 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -5248,6 +5248,23 @@ static netdev_features_t mlx5e_tunnel_features_check(struct mlx5e_priv *priv,
 	return features & ~(NETIF_F_CSUM_MASK | NETIF_F_GSO_MASK);
 }
 
+/* The L4 protocol right after the IP header (and its IPv4 options), which
+ * the PSP Tx path requires, is one the device can complete the checksum of
+ */
+static bool mlx5e_psp_l4_csum_ok(const struct sk_buff *skb)
+{
+	u8 proto;
+
+	if (skb->protocol == htons(ETH_P_IP))
+		proto = ip_hdr(skb)->protocol;
+	else if (skb->protocol == htons(ETH_P_IPV6))
+		proto = ipv6_hdr(skb)->nexthdr;
+	else
+		return false;
+
+	return proto == IPPROTO_TCP || proto == IPPROTO_UDP;
+}
+
 netdev_features_t mlx5e_features_check(struct sk_buff *skb,
 				       struct net_device *netdev,
 				       netdev_features_t features)
@@ -5256,6 +5273,22 @@ netdev_features_t mlx5e_features_check(struct sk_buff *skb,
 
 	features = vlan_features_check(skb, features);
 
+	/* The PSP tx path fixes up the TCP checksum of a GSO skb for the
+	 * device, which is only valid for TCP, and the device only completes
+	 * a TCP or UDP checksum behind the PSP header. Have the stack segment
+	 * and checksum other skbs.
+	 */
+	if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
+	    mlx5e_psp_is_offload(skb, netdev)) {
+		if (skb_is_gso(skb) &&
+		    !(skb_shinfo(skb)->gso_type &
+		      (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
+			features &= ~NETIF_F_GSO_MASK;
+		if (skb->ip_summed == CHECKSUM_PARTIAL &&
+		    !mlx5e_psp_l4_csum_ok(skb))
+			features &= ~NETIF_F_CSUM_MASK;
+	}
+
 	/* Validate if the tunneled packet is being offloaded by HW */
 	if (skb->encapsulation &&
 	    (features & NETIF_F_CSUM_MASK || features & NETIF_F_GSO_MASK))
diff --git a/drivers/net/netdevsim/psp.c b/drivers/net/netdevsim/psp.c
index 0701f38aee6d..eebe628cd790 100644
--- a/drivers/net/netdevsim/psp.c
+++ b/drivers/net/netdevsim/psp.c
@@ -37,7 +37,7 @@ nsim_do_psp(struct sk_buff *skb, struct netdevsim *ns,
 	}
 
 	net = dev_net(ns->netdev);
-	if (!psp_dev_encapsulate(net, skb, pas->tx.spi, pas->version, 0)) {
+	if (!psp_dev_encapsulate(net, skb, pas->tx.spi, pas->version)) {
 		rc = SKB_DROP_REASON_PSP_OUTPUT;
 		goto out_unlock;
 	}
diff --git a/include/net/psp/functions.h b/include/net/psp/functions.h
index 5a7a518b9579..9d7e10994f17 100644
--- a/include/net/psp/functions.h
+++ b/include/net/psp/functions.h
@@ -18,7 +18,7 @@ psp_dev_create(struct net_device *netdev, struct psp_dev_ops *psd_ops,
 	       struct psp_dev_caps *psd_caps, void *priv_ptr);
 void psp_dev_unregister(struct psp_dev *psd);
 bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
-			 u8 ver, __be16 sport);
+			 u8 ver);
 int psp_dev_rcv(struct sk_buff *skb, u16 dev_id, u8 generation, bool strip_icv);
 
 /* Kernel-facing API */
diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index 964749a865b1..438390f3d342 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -213,33 +213,34 @@ unsigned int psp_key_size(u32 version)
 }
 EXPORT_SYMBOL(psp_key_size);
 
-static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
-			      u8 ver, unsigned int udp_len, __be16 sport)
+/* A bit of theory: Selection of the source port.
+ *
+ * We need some entropy, so that multiple flows use different
+ * source ports for better RSS spreading at the receiver.
+ *
+ * We also need that all packets belonging to one TCP flow
+ * use the same source port through their duration,
+ * so that all these packets land in the same receive queue.
+ *
+ * udp_flow_src_port() is using sk_txhash, inherited from
+ * skb_set_hash_from_sk() call in __tcp_transmit_skb().
+ * This field is subject to reshuffling, thanks to
+ * sk_rethink_txhash() calls in various TCP functions.
+ *
+ * Instead, use sk->sk_hash for TCP which is constant through
+ * the whole flow duration.
+ *
+ * Other packets fall back to udp_flow_src_port(), which hashes the flow
+ * if the skb has no hash yet: call this before the headers are moved and
+ * the IP protocol rewritten, so that the hash covers the packet's own flow.
+ */
+static __be16 psp_flow_src_port(struct net *net, struct sk_buff *skb,
+				u8 nexthdr)
 {
-	struct udphdr *uh = udp_hdr(skb);
-	struct psphdr *psph = (struct psphdr *)(uh + 1);
 	const struct sock *sk = skb->sk;
 
-	uh->dest = htons(PSP_DEFAULT_UDP_PORT);
-
-	/* A bit of theory: Selection of the source port.
-	 *
-	 * We need some entropy, so that multiple flows use different
-	 * source ports for better RSS spreading at the receiver.
-	 *
-	 * We also need that all packets belonging to one TCP flow
-	 * use the same source port through their duration,
-	 * so that all these packets land in the same receive queue.
-	 *
-	 * udp_flow_src_port() is using sk_txhash, inherited from
-	 * skb_set_hash_from_sk() call in __tcp_transmit_skb().
-	 * This field is subject to reshuffling, thanks to
-	 * sk_rethink_txhash() calls in various TCP functions.
-	 *
-	 * Instead, use sk->sk_hash which is constant through
-	 * the whole flow duration.
-	 */
-	if (likely(sk)) {
+	if (likely(sk && nexthdr == IPPROTO_TCP &&
+		   (!sk_fullsock(sk) || sk_is_tcp(sk)))) {
 		u32 hash = sk->sk_hash;
 		int min, max;
 
@@ -254,14 +255,24 @@ static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
 		 * reciprocal divide.
 		 */
 		hash ^= hash << 16;
-		uh->source = htons(reciprocal_scale(hash, max - min + 1) + min);
-	} else {
-		uh->source = udp_flow_src_port(net, skb, 0, 0, false);
+		return htons(reciprocal_scale(hash, max - min + 1) + min);
 	}
+
+	return udp_flow_src_port(net, skb, 0, 0, false);
+}
+
+static void psp_write_headers(struct sk_buff *skb, __be32 spi, u8 ver,
+			      u8 nexthdr, unsigned int udp_len, __be16 sport)
+{
+	struct udphdr *uh = udp_hdr(skb);
+	struct psphdr *psph = (struct psphdr *)(uh + 1);
+
+	uh->dest = htons(PSP_DEFAULT_UDP_PORT);
+	uh->source = sport;
 	uh->check = 0;
 	udp_set_len(uh, udp_len);
 
-	psph->nexthdr = IPPROTO_TCP;
+	psph->nexthdr = nexthdr;
 	psph->hdrlen = PSP_HDRLEN_NOOPT;
 	psph->crypt_offset = 0;
 	psph->verfl = FIELD_PREP(PSPHDR_VERFL_VERSION, ver) |
@@ -270,20 +281,63 @@ static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
 	memset(&psph->iv, 0, sizeof(psph->iv));
 }
 
-/* Encapsulate a TCP packet with PSP by adding the UDP+PSP headers and filling
- * them in.
+/* UDP+PSP goes in at the transport header, the protocol of the IP header
+ * becomes UDP, and the PSP next header takes the protocol it had. The
+ * transport header must directly follow the IP header: IPv4 options are fine,
+ * IPv6 extension headers aren't.
+ */
+static bool psp_dev_encap_ok(const struct sk_buff *skb)
+{
+	u32 network_len = skb_network_header_len(skb);
+
+	/* inner headers already set up */
+	if (skb->encapsulation)
+		return false;
+	/* fragments not supported for transport mode */
+	if (skb->protocol == htons(ETH_P_IP))
+		return network_len == ip_hdrlen(skb) &&
+		       !ip_is_fragment(ip_hdr(skb));
+	if (skb->protocol == htons(ETH_P_IPV6))
+		return !ipv6_ext_hdr(ipv6_hdr(skb)->nexthdr) &&
+		       network_len == sizeof(struct ipv6hdr);
+	return false;
+}
+
+/* Encapsulate a packet with PSP by adding the UDP+PSP headers and filling
+ * them in. The PSP next header is taken from the IP header: packets with
+ * IPv6 extension headers, or whose transport header isn't right after the IP
+ * header, are refused, as are IP fragments, packets already encapsulated
+ * for a tunnel, and packets with a checksum to complete for a protocol other
+ * than TCP or UDP.
  */
 bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
-			 u8 ver, __be16 sport)
+			 u8 ver)
 {
 	u32 network_len = skb_network_header_len(skb);
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
+	__be16 sport;
+	u8 nexthdr;
+
+	if (!psp_dev_encap_ok(skb))
+		return false;
 
-	if (skb->protocol != htons(ETH_P_IP) &&
-	    skb->protocol != htons(ETH_P_IPV6))
+	if (skb->protocol == htons(ETH_P_IP))
+		nexthdr = ip_hdr(skb)->protocol;
+	else
+		nexthdr = ipv6_hdr(skb)->nexthdr;
+
+	/* Devices complete only a TCP or UDP checksum behind the PSP header.
+	 * Software GSO of a tunnel with an outer checksum, e.g. GRE, leaves
+	 * the segments here with encapsulation cleared and CHECKSUM_PARTIAL
+	 * at the tunnel header.
+	 */
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    nexthdr != IPPROTO_TCP && nexthdr != IPPROTO_UDP)
 		return false;
 
+	sport = psp_flow_src_port(net, skb, nexthdr);
+
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))
 		return false;
 
@@ -304,11 +358,11 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 		be16_add_cpu(&ipv6_hdr(skb)->payload_len, PSP_ENCAP_HLEN);
 	}
 
-	skb_set_inner_ipproto(skb, IPPROTO_TCP);
+	skb_set_inner_ipproto(skb, nexthdr);
 	skb_set_inner_transport_header(skb, skb_transport_offset(skb) +
 						    PSP_ENCAP_HLEN);
 	skb->encapsulation = 1;
-	psp_write_headers(net, skb, spi, ver,
+	psp_write_headers(skb, spi, ver, nexthdr,
 			  skb->len - skb_transport_offset(skb), sport);
 
 	return true;
-- 
2.53.1-Meta

