Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683679;
	b=eFSARUbHENAdXK3zmMTHSP94ruXoiBlZWQu6kSkz7YhcQfQN6UGSdR1FLMqro9hX8JdJ
	 m9Io+hLJIIqsQApPoGw/Tmd/LNg5W+ZGpX5m+0VWZ6P+gagrhJWX6Iv0ypHp1zgczQIUN
	 7qjN9sUhfC4Vix3d45v8b2+ziJCvlruL4f9sEpyLAqmLNxJHv8WF3pSUYUVGHJmM8qYnA
	 VzhqVgRCHlQQyXuweEQaKVKK3kjwQIKozVQVzYk3pCZIReOnOXg15tvODm4PV6MHOlMIh
	 jdvcbOnB7qxS7vJHMmX+ioygaJ/gSwFTuQDWfahmrBbQtyXO/thBWKsmKt6fcyGzKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=YAHCZUgnfeBFCQI/0u4VqhkbcBqVIRCYZm3WLdGmi4U=;
	b=0xPhoa3bd8ZyHe+KmFmJ7HLtrSS//RJAEck922nNMLZTbj0KkJYqfVZjgbFybK8o2ky9
	 JWwC2XeDcNYK1aOmM+szc1BYgcg1/l+cPp2I8cXlMMmzjseWxotPVOb5TZF7o5Pe5ZRMo
	 BW52pL5i/auM5/SvOub5UZG9nA3mA5Hg9Ot1yATfA7FbA/iSw827p2lZf/bWhVUpgL7eW
	 RcjiXQkShp6E0F/jHIVfySSzMXCwEuzspGocMXKsXt3+Ju2JwzZ9hrBoCSbjQF3EBAllT
	 iIQRMQDkcd19S4c8o/jdmBkCkXQ7DFE7XmaVj1FbWsuZmPLymtxTPZ67SVEJwBVquSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=U0uELp3D;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBDC606A6AB;
	Mon,  7 Dec 2026 22:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBDC606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=U0uELp3D
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JW7BQ847155;
	Mon, 7 Dec 2026 14:47:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YAHCZUgnfeBFCQI/0u4VqhkbcBqVIRCYZm3WL
	dGmi4U=; b=U0uELp3DQxIaaInVFnyiq5Eqtq6hPVGQ7aHyY1NiNA0sCPCF2NLnf
	7Df59DNJPTN3HI2wYrtvIQJFFKJmRKvBvTLLkl4A5lI501f/3A9Yyzy5aFuTkh8c
	oztvOSl7EHfP4/feQZf1o/zl52KCYXQfO/LtLSRBjehjnuVPs6i6tpoL0VdDnmVj
	rM5QRjhruCVrQclL5RpUTr5UBZ2u2NR7dNP2hG8E7EQHn/pE+pO/oXxeDiuG+1XQ
	P5bvu3zmccNeyvRVhX+VskMEMGVnaqbdZ2Av7g8ufbIKvv4pw2Zi1WGp2BuUTHQH
	z/fTWtqAJzgirMQN/oMkrhgXtQmHzjcyg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd58a99yt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:47:58 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:47:57 +0000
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
Subject: [PATCH net-next v4 03/13] psp: declare psp_assoc_set_tx() in psp.h
Date: Mon, 7 Dec 2026 14:47:16 -0800
Message-ID: <20261207224731.1740952-4-toddfreed@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX/xaybecv3JIY
 PCkVHMi1oWdPoahD5v515XlRVb9G7TQ2dzutaZeZxp3HzZdqABVYmQg6tZa2xySJwsQcXzYhHvh
 eYUAfMuyZKEletPSos0FasvtEXaIaAiCtAZudQpbKGcoLCLKRjoqWgWswfXXmszQmkZ0UIwffdI
 R8CmDekPzf9XehwkfCI6fDrX4z9LGiO7/3CUwLvyVv3b17Gp26d70/6LLM23egF98IvmE7WZdl4
 805cPgQf+oeXrkvPPMgw1J3SqvHXhSskJOGjtmav5JOTmD89fkuGa+nKPISF0TmFROXkrjXpVu4
 iPVP6AW4+v+7/KOc3WL1/qA4K0bqnwgr9V9mok4q4j8jeOTyNHZbes+8q4HbIRByK1HjlB7a7MU
 Tb70ssOXA0IHnyX2yAntIylC7I50wc9M7yP+fVq1ObqmFRi14ZbD8Z39OdLF22XOTCr4iaqDZKf
 gNW+tabHkLC0BGmNXOQ==
X-Proofpoint-ORIG-GUID: h9M3bNHQv3gInmmA3YKKkbiMq0VUHX1D
X-Proofpoint-GUID: h9M3bNHQv3gInmmA3YKKkbiMq0VUHX1D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX44LiQAJBvusr
 HQJ/QZdmnYY5ckiad2R/CEC7wJkDOhfMbyj2irTQZlX1wy0f0EpJSHPI6QpOEQCqAxwipurlUZ0
 i3vWR2IsH7QVHYK7IrsnmytgLUPKHbo=
X-Authority-Analysis: v=2.4 cv=A5f5rKWG c=1 sm=1 tr=0 ts=6b17379e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VabnemYjAAAA:8 a=FmbL48aYcJvIc3pBxYIA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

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

