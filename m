Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683674;
	b=MvHzN4jwu9P6I/MosWp3zTv079GT8LiEYAUyPNEAo5oJnmhiYnVwS0EnnjktCwAoa6kk
	 vw7uS7TqioaFye2pMdq3GZpvKmL5+Ag6FCZhJr2CPMbe09ze/Jf/0+pJZSAVRNYwAEPSp
	 fK7VPG8powILHhwcJfhAwBytFhfi54qf9QFgQMsn0GV/LU9WvMcrKp0XxAnZPOym+hxKh
	 qvV1AMlD6f/nlBRX382SuuxZeOVc1FnhG1Df5Z2+lSqgW7lnXS7ObQBosLk7QiQrNTH25
	 xfpcTXoQnaFeFrBR3z94o2xZ08otmGj6/mykoTQrQIYP5214KJE68ySOxRm2HtuOErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=GULN2dVOHCAKq9Ay+gMdVwn1+udeGMUc3bXu0W2JsPo=;
	b=4m7D5mMZ4P0nfQORtM2sLfRwCHDSMkJ47y7bfoBdbm8biONKqDRRB1OZiTjUu6WNt41q
	 v5u94O6u76UPEv+t+NK4HOPJchaNFMZsEHQ97C7SfzJnDyVR/iCeeh9DnJHO57dkEpiif
	 k/PPQS2fKrL2GICnKKp6hZ1Vtz3EqmosK2hrltq+m+OLF23/JxqCzWEuIa9YecD9JwGTe
	 /Tt4o9gOchYH9mlR+K3LqMFeIfHY0bpWpdRAhP+HyOZAt3R0kbksYkqIDa9Rv/hNFTKUw
	 DB6qLqQJkjFEQXOUR3VFyWhS4uNPJvzmaxwv8gojl0w6pwU5npZyEI9PT7hi6+fOKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FtC7oGqa;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1874606A33A;
	Mon,  7 Dec 2026 22:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1874606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FtC7oGqa
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVmww1295132;
	Mon, 7 Dec 2026 14:47:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=GULN2dVOHCAKq9Ay+gMdVwn1+udeGMUc3bXu0
	W2JsPo=; b=FtC7oGqab2OYmas6k3xabHAZ1WGD+DyH5NU5UMo/kSPEiTbJpEAu9
	F4wr7dOfxBYaOZ8SGGekzO01KENACP02T6BaJIcbwQ4V6hC5guYpwLaIArzZBzh3
	ax1RGWfGDi6btK5Icr9I9MXVjjtktjsLGLjrV7DlQ3NAWRQmvLPv1KBCa/dY3K5M
	XFcBbfrESGGJpL42YFGOwgB/Q0VXv3jB9AM0GZMqjWSkzq2WkcWZqIuzyuKWOYEp
	Mgf/Fa0M4f07aDv7VDxxD6TesyP6r4xmGfBloF1BbH/c/ginRdHHOWtRpa3dawXw
	CVoN9NElEmsFlXLqgAk4fHFPrN2D7LtDg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2uwfvd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:47:52 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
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
Subject: [PATCH net-next v4 01/13] psp: get netns from net_device instead of sock
Date: Mon, 7 Dec 2026 14:47:14 -0800
Message-ID: <20261207224731.1740952-2-toddfreed@meta.com>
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
 a=tpM8CJlwf7uhpglF1g9U:22 a=VabnemYjAAAA:8 a=aANAhI6xw8lVU80_FSQA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX77wZEOfLT9Ii
 KdrLeqGRrP8ZQD/hvQ1mhm3UhApscR6CAcbHSSuRCsqFXb7SYwe3ARrNxLeVBeYvTMoZQhiG4/K
 y4fAdNkLzUvFHX384H8c4xz3lm/o6oF8d7oLuWBuvDe8KqRDJllZyHFPaCHFs7R4o7fL4Kd23Ae
 xIGdu5XuGay9ZgJVQisDSqFcEkqEY2400qFVDvLU4seWrfiiVWkeQgwJTbMcVEpUttwenxg+4c6
 KGEm1mx5QW7ijtMLl60PCXX3+7Uf1T7hat8SfMWBDRem5UfB5nUcroP0lxSNLV7AHw+9p7rVgZJ
 CsafGkHC8l7ZWnGICDBfs+e2lW0c9pSoohc/sHbUUpeGtW+NarrqKnJqnlutFN737mjSBNub6LJ
 WIZZOK7esQkVqFcpnuFsb5twcOmmfFcEXYeC9Ai4oQGWQEKU4V1hasZIuOlBK5+ts/fcA104HCU
 kfpmzjdkenx1f6I9JiQ==
X-Proofpoint-ORIG-GUID: baCZL8hyZgwdbptexP_I6Iadm04NFkYd
X-Proofpoint-GUID: baCZL8hyZgwdbptexP_I6Iadm04NFkYd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX5N3EzJ/A3OLM
 jz1aO4rif1OrEQGtX2kkxkwcm+UqPB8UK3QDx1wVKsW10xUkKiFwexiF4RSQV/DcJIrZt1ABpAH
 WMiz58CCrtw//2Ene4yM7DOqAH1BL3g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

Every PSP skb is related to a socket today, but that will no longer be
true once a PSP association can be attached to the skb by other means,
such as the tc psp action added later in the series.

Get the netns from the transmitting device instead.

For the outer source port range, psp_write_headers() now explicitly uses
sock_net(sk) in the socket case specifically, to maintain the existing
behavior.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c | 2 +-
 drivers/net/netdevsim/psp.c                                 | 2 +-
 net/psp/psp_main.c                                          | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
index 348fd7a96261..8b474f75dd61 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
@@ -165,7 +165,7 @@ bool mlx5e_psp_handle_tx_skb(struct net_device *netdev,
 			     struct mlx5e_accel_tx_psp_state *psp_st)
 {
 	struct mlx5e_priv *priv = netdev_priv(netdev);
-	struct net *net = sock_net(skb->sk);
+	struct net *net = dev_net(netdev);
 
 	if (!mlx5e_psp_set_state(priv, skb, psp_st))
 		return true;
diff --git a/drivers/net/netdevsim/psp.c b/drivers/net/netdevsim/psp.c
index b7452c49b581..0701f38aee6d 100644
--- a/drivers/net/netdevsim/psp.c
+++ b/drivers/net/netdevsim/psp.c
@@ -36,7 +36,7 @@ nsim_do_psp(struct sk_buff *skb, struct netdevsim *ns,
 		goto out_unlock;
 	}
 
-	net = sock_net(skb->sk);
+	net = dev_net(ns->netdev);
 	if (!psp_dev_encapsulate(net, skb, pas->tx.spi, pas->version, 0)) {
 		rc = SKB_DROP_REASON_PSP_OUTPUT;
 		goto out_unlock;
diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index 789315dae237..964749a865b1 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -246,7 +246,7 @@ static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
 		/* These operations are cheap, no need to cache the result
 		 * in another socket field.
 		 */
-		inet_get_local_port_range(net, &min, &max);
+		inet_get_local_port_range(sock_net(sk), &min, &max);
 		/* Since this is being sent on the wire obfuscate hash a bit
 		 * to minimize possibility that any useful information to an
 		 * attacker is leaked. Only upper 16 bits are relevant in the
-- 
2.53.1-Meta

