Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551303;
	b=biRdZuMQX4VAvp6+cf4tPyusNxWSFo6j2VCMP1VTBUD9woEsuNI5cE5PxWv93y/CUxdt
	 odaDFkKeGLwUkDwcoEr3UNdKXLSCn0ItNpSOSbjZXjnVoat9G4U1UH+9DYPu8BxEvPXC5
	 vr4qNgvWUuKRF7e6gRAA0XqDmvYT+qUIMQdTYEWXkz1w9MqQbG9NC8f/ogeE1iPFM5uRv
	 hHzzZfw/5i3R0FRU5VjsNGGoWOrqV29MGL9rfUwj+GgJuiwYlGwdp6D2ufdf3K4HJXDbz
	 milGqXFgacIcxQrUgo5NFIYeKBRx/jGFLqh3EkJUv/TRIGscXsT3Mbn28aBrGtfoHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=YAHCZUgnfeBFCQI/0u4VqhkbcBqVIRCYZm3WLdGmi4U=;
	b=5gI08xazZuJJvHk/t10AbiJDnWOo1VGoKiGjicI7NP99biRzy4T524kMNV7OXRT15K3V
	 9fGFU4UdMeFULapjqIxbNslw/JSzxb0XTMidRbaVGKhBvRSux0IOB9OZVRzJu7SasvQyD
	 2T5ERtTaut6rkRdRnFc6OETrLh+uoJ5qBMeu9ZAyHmLbJOJ0qrcpy1Wgszjc0HT+Q26Eq
	 /FERua812+38ohX2CjeyDocdcO4vpC9v58STGS/IqbBsV9iws2wKJEE8E51sFQijqV+OJ
	 QB2lBjXsg0XdNKowurzq67ohfW45fO2A+KP7nUYojgB+P9AYPdVlfo0TNiTSWy4xH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UnXq5fXp;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27C7606A6B4;
	Thu, 17 Dec 2026 23:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27C7606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UnXq5fXp
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMWHb1658179;
	Thu, 17 Dec 2026 15:47:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YAHCZUgnfeBFCQI/0u4VqhkbcBqVIRCYZm3WL
	dGmi4U=; b=UnXq5fXpoPv96zWtDeZaQojmRK39oA13LlQGRJIVIIp3/bmLnqwBK
	y/e0s+X8KMxI1Fc1mtsun7kZQVHlOfgF2p43TerIrgG5Id/NQUjkKiZSBY2vi2a2
	/WQTPnFbSXk1fivPcjXG5TabkZI11sLIAhAnI11cGROCWGi1N+M7b1Zy6I/ubYXv
	E+XU4ICe1J1IgJgTzDR/DeRJqRSZwKJNnKUMuOPZgqJu6C0BEpFtCatDxVOZmCz9
	ne+UZQa8TeImdvc12n0/uA7RZh0QMsMg7ogSXxpDvpJ/6VUPBZsRw5k2ub/GXimU
	wVNOFUfUfJwLpFkDifBN85NBVTtJUtOIQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm3vcg2rf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:37 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::a532) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:36 +0000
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
Subject: [PATCH net-next v5 01/12] psp: declare psp_assoc_set_tx() in psp.h
Date: Thu, 17 Dec 2026 15:47:07 -0800
Message-ID: <20261217234735.3362754-1-toddfreed@meta.com>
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
X-Proofpoint-ORIG-GUID: aDS0sxRCbX9_kkMrzqku0lDEq0aL-I3F
X-Proofpoint-GUID: aDS0sxRCbX9_kkMrzqku0lDEq0aL-I3F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX9PvQJmkGg2/g
 4b2AubhspNd5EKW/GLanSn4urLZtSfd1SHRID2FjEevRF5jT2nCCGIsiFEHNvPjQN8OwBzNyG4S
 TBwwsXFfJd1cHhs9obfkJoxpjU8MDRU=
X-Authority-Analysis: v=2.4 cv=O6+sLx9W c=1 sm=1 tr=0 ts=6b247499 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=tpM8CJlwf7uhpglF1g9U:22 a=VabnemYjAAAA:8 a=FmbL48aYcJvIc3pBxYIA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX/J0JSpP/E1Ha
 4Z/N8hV5831H0qPsHxk3GGZ0jYcI6ax9Ue93nKJtIjmcudPJLuoF8HEVMDfC9D9TbR39NSM/rsL
 a44S3aG/wDYoFoqM+lGlfcDHWnYsBv2R1n34Z1QbkcRjMPwm+17dI41a6uwogNc50vF/S4RATXm
 ELMZweaij6Q8mg+iDdWtErqI24P2LuOtfGluPt2s/4JhCEtATenQAIcfFWNpU/lhm8ZfPlI7baE
 VFBgWM5dWt4yno03FtcXCXYGpnKZ8WTdzxrXvRlDmHrs6uewxpbd+QbDI8u61FjA+MWWRIFLhHP
 Z3xz3pI7VWBPPx9k0kxXHZgtOMr7zl/Pi70jGYepZwBuFL1ZLXQNaeTbGrljjaGGWjOO0+RRiyj
 rvhR6+suXemAiamRFKFZ/r+sBHM2rrrHHrSNgMWDsicmJ07s8PeaIb0Zuogndj+wofJMCGInAVY
 vncH+Hdk50OBQj+5DiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Socket-less PSP associations will need to install a Tx key the same way
sockets do.

Make psp_assoc_set_tx() non-static, and declare it in net/psp/psp.h.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 net/psp/psp.h      |  3 +++
 net/psp/psp_sock.c | 15 ++++++++++++---
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/net/psp/psp.h b/net/psp/psp.h
index 0cfc82c6c711..687bedde5ea9 100644
--- a/net/psp/psp.h
+++ b/net/psp/psp.h
@@ -29,6 +29,9 @@ void psp_nl_notify_disassoc(struct psp_dev *psd, struct net *net);
 struct psp_assoc *psp_assoc_create(struct psp_dev *psd);
 struct psp_dev *psp_dev_get_for_sock(struct sock *sk);
 void psp_dev_tx_key_del(struct psp_dev *psd, struct psp_assoc *pas);
+int psp_assoc_set_tx(struct psp_dev *psd, struct psp_assoc *pas,
+		     struct psp_key_parsed *key,
+		     struct netlink_ext_ack *extack);
 int psp_sock_assoc_set_rx(struct sock *sk, struct psp_assoc *pas,
 			  struct psp_key_parsed *key,
 			  struct netlink_ext_ack *extack);
diff --git a/net/psp/psp_sock.c b/net/psp/psp_sock.c
index cba1b85336ff..89d97e5ff37c 100644
--- a/net/psp/psp_sock.c
+++ b/net/psp/psp_sock.c
@@ -231,9 +231,18 @@ int psp_sock_assoc_set_rx(struct sock *sk, struct psp_assoc *pas,
 	return err;
 }
 
-static int psp_assoc_set_tx(struct psp_dev *psd, struct psp_assoc *pas,
-			    struct psp_key_parsed *key,
-			    struct netlink_ext_ack *extack)
+/**
+ * psp_assoc_set_tx() - install a Tx key for an association
+ * @psd:	PSP device, must be locked
+ * @pas:	association, must belong to @psd and not have a Tx key yet
+ * @key:	Tx SPI and key
+ * @extack:	netlink extended ack
+ *
+ * Return: 0 on success, negative errno otherwise.
+ */
+int psp_assoc_set_tx(struct psp_dev *psd, struct psp_assoc *pas,
+		     struct psp_key_parsed *key,
+		     struct netlink_ext_ack *extack)
 {
 	int err;
 
-- 
2.53.1-Meta

