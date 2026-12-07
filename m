Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683684;
	b=XsehsqDeIgcBlqDQChxMZFGI/sqa8Zv+3J4bGePm7rvp712jzwqdwiq3QE8JgH8V8bqM
	 yvNJgknSroqVV8OmZSFCDISomwY8M0sypswKe2/tlx9v0h+gWX51VYJ0RYJx6AdQ/z8I7
	 CdPHYmMY624RTCoa6AuGsVV7GwJOHOWOOS/RdRnpHzA6xk3unmo3Wvhc6ZyRvQBoHXZpc
	 EzsJe/D+YD3BtuNIdpDcAgTC+yodvFYd73XjMjiWUgEvttz87QIsegcv3SUoPMifgPzVj
	 P0U3v/Q/KbZSCOBVmjSeHamSmxsa8XVIvVnLcwNEl5wQFt0Rk6raPkE2AdoIdcwCWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=JY4+yCI4ke30XpscFtkJWbMehNLtpyjTCws/sIjTypo=;
	b=3qx61inqOUQusknETPgWmUcZDokPdBkC8G19GAdAg/I1tG3ht13FfY2z+E98yXd9W10C
	 zSa+khFwpKmcj3NRbQVyKS5Fji0RLfH7E7O8metkhVbxovoAiY2vbCjRdx/W40c1hQfua
	 C9Yx5cdu6+4KJxGI3BZCMR/fK8DBnLUKfUQRatwQglHZ5FZYv8a8fmWff2MuX08Be1YD1
	 R+bvNWuBVgu++mckdTXopSfZOOiSnZGCEA8BnnYuwyEmGFvusu3UrFQZyDMw1kOW5zheR
	 r/3rsUquiNw10c70AWYGLRoanKjZFNO83mz7T00rTMc6tZctFq5zLyYQGEdzl6wXbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g1om0WLA;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F912606A6B0;
	Mon,  7 Dec 2026 22:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F912606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g1om0WLA
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVoKN664660;
	Mon, 7 Dec 2026 14:48:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=JY4+yCI4ke30XpscFtkJWbMehNLtpyjTCws/s
	IjTypo=; b=g1om0WLAhVwylufaycMaltCOEkkDGHwLJaX8JsBH337bA4K3u/xIN
	UpzfF4rK3XcLj5D6yF9T4bqQ/wNMboZCpMGlLuxNyhRLxeCr4Auj9duVZy/c6KBW
	VjSS3Uw2H2fcOjp6odUKSEZXh/GuXrmU8Fmar4BeIGG7tfzu23WY2+kezgyvDTXW
	raInMarH15RbtbPuGBHO82o5QW1a70sEuh/yGgjryVC2/56jpbyIReHhsOceJKwN
	Ev7LQJqcgXVJZBwFohDOcDuHSeYHcS21g0gBatv3P4eJBBl8tYY76kdZEj2o+qz/
	eIANQA+cuSB9dvIjdoPg6po8xnIpZaVYQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fde62-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:48:02 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:48:01 +0000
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
Subject: [PATCH net-next v4 07/13] net: drop PSP packets redirected from egress to ingress
Date: Mon, 7 Dec 2026 14:47:20 -0800
Message-ID: <20261207224731.1740952-8-toddfreed@meta.com>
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
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b1737a2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8 a=cO5q3VspZC6md0pplxAA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX8ePK7TKQLevs
 0zGLWp6+ElEgyYR8qQ8FkX1tI1BeovkC7Oriwwj6PaEvxUrvMjpqu9MCslklM6VOhKnePvuoDik
 o3aB/VVEXX4DN3Xfssjc5irZXB3o2M/BJQYWVE2jFo2DxOSs6FmjyaYigBnxdXcEIcuynEXGv23
 rx9V4rr5tir1ol9dFBaLnQXcf+Nb1mCEzOv7YzzThI/hx6YJIuGuknqz1/hLgWoYN2bJLCJrQdX
 LVQXo7k73AWQBPq0xXqPwpxJ3l/yMYn+YuFSE+JG6bvAVWhFcuL22Eqh1aqSTT+c6X/0T8VAE6K
 MevHFwm57gAmCwI3u123cASmlPGfaxXu6m+o4Za7a3JrRnDxxl5erjdS+SFWLUg/sKqAEfy/kC3
 b2Ifsha64X64NDNjP2/kknpgGdS6gDCM5K4LQrGcM2Ic/YN3uZ1MXFvLp1P2QVw5XS+sUMDBb/i
 /xCaPzLiFpEQQuIPFaQ==
X-Proofpoint-GUID: _j2XbDQmgxJdMbC4Bk9ezZnYqiHddpSG
X-Proofpoint-ORIG-GUID: _j2XbDQmgxJdMbC4Bk9ezZnYqiHddpSG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX22M5dFOF+eJC
 N9Iinj8q+2EOtI4zXg75Mv5dbDC2q6V7IKKEJ6VXoSu7nRi4b6IWAJnAQpz9WlJ6RWEG3JniFlF
 bGeeh2cAEH56IiBQ/SmYLoCkxZUiXbo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

A packet given a PSP association by act_psp encap must be transmitted
on the main netdev of the association's PSP device, which encrypts it;
the transmit path drops it anywhere else. mirred and bpf_redirect() can
also send it from egress to ingress, where it never reaches those
checks. That isn't a supported use of encap: the packet would be
delivered locally rather than encrypted, still marked with
skb->decrypted, which on receive means that the device decrypted it.

Drop skbs with skb->psp_md, which encap sets, when mirred or bpf send
them from egress to ingress, with SKB_DROP_REASON_PSP_OUTPUT. Check the
bit rather than the METADATA_PSP dst, which a later action could drop.

Don't put the check behind the psp_md_needed static key, because an skb
can outlive the last METADATA_PSP dst, after which the static key could
be disabled.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 net/core/filter.c      | 11 +++++++++++
 net/sched/act_mirred.c | 11 +++++++++++
 2 files changed, 22 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 88b8604133da..dec182941252 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -52,6 +52,7 @@
 #include <net/sch_generic.h>
 #include <net/cls_cgroup.h>
 #include <net/dst_metadata.h>
+#include <net/psp/functions.h>
 #include <net/dst.h>
 #include <net/sock_reuseport.h>
 #include <net/busy_poll.h>
@@ -2229,6 +2230,16 @@ static int __bpf_redirect_common(struct sk_buff *skb, struct net_device *dev,
 static int __bpf_redirect(struct sk_buff *skb, struct net_device *dev,
 			  u32 flags)
 {
+	/* A packet given a PSP association by act_psp encap is to be
+	 * encrypted by the PSP device's netdev on transmit: don't send it
+	 * to ingress
+	 */
+	if (unlikely((flags & BPF_F_INGRESS) && !skb_at_tc_ingress(skb) &&
+		     psp_skb_md_marked(skb))) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
+		return -EINVAL;
+	}
+
 	if (dev_is_mac_header_xmit(dev))
 		return __bpf_redirect_common(skb, dev, flags);
 	else
diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c31e..72a436e2a86b 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -22,6 +22,7 @@
 #include <net/dst.h>
 #include <net/pkt_sched.h>
 #include <net/pkt_cls.h>
+#include <net/psp/functions.h>
 #include <linux/tc_act/tc_mirred.h>
 #include <net/tc_act/tc_mirred.h>
 #include <net/tc_wrapper.h>
@@ -285,6 +286,16 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 		goto err_cant_do;
 	}
 
+	/* A packet given a PSP association by act_psp encap is to be
+	 * encrypted by the PSP device's netdev on transmit: don't send it
+	 * to ingress
+	 */
+	if (unlikely(want_ingress && !at_ingress && psp_skb_md_marked(skb))) {
+		if (is_redirect)
+			tcf_set_drop_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
+		goto err_cant_do;
+	}
+
 	/* we could easily avoid the clone only if called by ingress and clsact;
 	 * since we can't easily detect the clsact caller, skip clone only for
 	 * ingress - that covers the TC S/W datapath.
-- 
2.53.1-Meta

