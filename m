Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551294;
	b=SiURzdce3Tb4NNvtVlZqivp5WUHtSH9e/kBB3Jilbt/7SRXk7HDg3zntvO3iXhffoAIm
	 CmtfyZE2IyEaitJP7Fq72cLXq8aDBV7UFhX8/sZnl/DfLWiF3/N4iVW3ygAusx7R/uNC4
	 m/qMsSVSUfLOBOsBpzP+5G+wd75J9pLoaA4IznQAb1iLGDHKcQZor8oGnRgd/hZJic6G6
	 vOndu978YjVNd+H1yIDEjSUgkCnrER+Ksrsg2yyo8+nTLlAa+BpjT4Vp6gGHNYIULzPuY
	 QRPQGkkSC5GDKsyQQPFWaSGqgxo4glOSvYlv+eRRFi2fz30oKUjGHApnQncor7AtMtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=QtbopG676UFLQ9H5X6Rz8WbYNli8lo0Ri4Y+bcGKuR4=;
	b=Bk+TaF+rJVDrw8pUOuXUuEpQEghMG6+ItkGkCW/CDwIGqZPqOF8Whbbzszj60VpGmg+I
	 ry1UqHpIpRFGofbx4abUeIsOgQRK8Z5Day0fQ3xiryaNsIMbFxSbZfGTHa4fG6mNSz2ik
	 jVzZCMLosAn4I8aU2hXEjBQBI9pEO2hLVsnVS7qBpfupoH+lY/Vq2wGPn9v03U1Q8o4TB
	 jjJCVSlzqdWXJ8L2uR7tH9a0bVYJHiUMtaY6rmDDM/rWqZHGGf4qOpzK3rFezj/LBpGHk
	 k+C5/5hEBxdsyn72BQ17kPok8q6E2oEnwt3k9Io9aPgde5XT5zkho0+Zxp5eSHGVG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iaS0F1Kd;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE4F606A31D;
	Thu, 17 Dec 2026 23:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iaS0F1Kd
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMeMN1304863;
	Thu, 17 Dec 2026 15:47:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=QtbopG676UFLQ9H5X6Rz8WbYNli8lo0Ri4Y+b
	cGKuR4=; b=iaS0F1Kd7L+OUEyYFLF4dZn3K/HuJyJBz8Y7u+hzf7G8YXFUpUSZI
	mLxi/BvHEOT2nGMIVBpLLsr9SgKkQxiUkEOxT9e4p7JDd4jJBhL0aA6VCzAiq0L/
	YpwF9nwjAz2ROyGKIqeSiWbgQsRmkQCGFMlKmgmKq35rCKOwTyxtF8E4+/qaZsIW
	bmW0fwH7Km9gcKGdKJcwq78V3NDNhXXxJAF74D+cW9hplQizhuioG/oumM3/cUd1
	pKXqqmFjH+VwWkZADhWAqxFqj6//CFC1On++nAQFGIW0/um2IIE7s+kA8Yn7cw58
	QPjgyO9hSyHis8lTtebYB6dBtkxLgNYjQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad065r6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:45 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::1e0f) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:44 +0000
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
Subject: [PATCH net-next v5 07/12] net: flow_offload: add flow_rule_match_psp()
Date: Thu, 17 Dec 2026 15:47:13 -0800
Message-ID: <20261217234735.3362754-7-toddfreed@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXwoyXQCI4Iynr
 0A5jP+knAiqkNTYpwA62dlabKbpUe3nKrqA7JDn+0VwQ3nV+ADr2k+Gou/psTXW6EqXSUdfPL/E
 3Pv/F2MASwtbjZus5LrPgMQaoUF9F5T0I0cVP5ryFsQB665Kn/eHOu0cWfGPNeckRuJA594TtHJ
 IroiK1GQ44sLnotisRfpIPJxm5sQl7ea8n/c0/3L/VAPIO1G8hY9jKBTmVt6A0sipI1DFC8d+Lr
 aNLDW4YM1s/dP0Z7vg67S8Q+cI28xJ2H5kgyuDHxBWGNMz5ndQd9e9/7A27fS3zaDjzk2b5YPa4
 4hvxCSrfLzOnsJLWSOWLgX076Emf8QJOUn+1dWWvKYmrQk7Sno+e8t8CNw+rVahXP0a5plcTtWR
 Xu9JDSgcCMJ+iR3CUKwnwJjcYpRVi/fh8nRHCFYLxo1Px9XxwZF1WllV96y/efx+SpygmdUr6de
 VpT9CozGmV38iaGUpBw==
X-Proofpoint-ORIG-GUID: lxEQP0XDbQLjmuRcIodexB_GrZ3PVxc-
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b2474a1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8 a=QUdGMF3WJPFxpvZcmKAA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: lxEQP0XDbQLjmuRcIodexB_GrZ3PVxc-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX7E0AOOWnaaii
 KP/0tjK6EihbjbmlwntWxRxCGjoZCRnZd8MpRn6m/t1KHEtiRXsO1AdSOhjEtB+704ReGUR3dNW
 2mbXYvJJJ+2BOOuVt1Zlo8jW1xE+U20=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Let drivers get the PSP key of a flow rule (flower psp_spi, psp_ver and
psp_dev), to offload it. A driver which uses it must also set
psp_offload when it binds a block.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 include/net/flow_offload.h | 6 ++++++
 net/core/flow_offload.c    | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 84478b158221..89aa634f86b5 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -92,6 +92,10 @@ struct flow_match_l2tpv3 {
 	struct flow_dissector_key_l2tpv3 *key, *mask;
 };
 
+struct flow_match_psp {
+	struct flow_dissector_key_psp *key, *mask;
+};
+
 struct flow_rule;
 
 void flow_rule_match_meta(const struct flow_rule *rule,
@@ -146,6 +150,8 @@ void flow_rule_match_pppoe(const struct flow_rule *rule,
 			   struct flow_match_pppoe *out);
 void flow_rule_match_l2tpv3(const struct flow_rule *rule,
 			    struct flow_match_l2tpv3 *out);
+void flow_rule_match_psp(const struct flow_rule *rule,
+			 struct flow_match_psp *out);
 
 enum flow_action_id {
 	FLOW_ACTION_ACCEPT		= 0,
diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
index 45a8354fd956..9d2e21980a28 100644
--- a/net/core/flow_offload.c
+++ b/net/core/flow_offload.c
@@ -256,6 +256,13 @@ void flow_rule_match_l2tpv3(const struct flow_rule *rule,
 }
 EXPORT_SYMBOL(flow_rule_match_l2tpv3);
 
+void flow_rule_match_psp(const struct flow_rule *rule,
+			 struct flow_match_psp *out)
+{
+	FLOW_DISSECTOR_MATCH(rule, FLOW_DISSECTOR_KEY_PSP, out);
+}
+EXPORT_SYMBOL(flow_rule_match_psp);
+
 struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
 					  void *cb_ident, void *cb_priv,
 					  void (*release)(void *cb_priv))
-- 
2.53.1-Meta

