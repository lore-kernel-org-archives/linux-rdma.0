Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551302;
	b=Yg0DJOrtWp2IHktb2rxhyRgFTigaEuoKKDxXukfANWV7eqoeNRPqNSWmODMOMuGIjC/t
	 EWQGCeSl+m2csJdDst+/VOfmggPEN3EY8AG5IpuNMIdgqQ10GUt0+Kn3eyDLyQsDMwj/A
	 xN8B4Ax3jI++ujo3A3CbRNDhgofpxsx5rb2MsXeqYSXvknoqu4CK8/iO0hBWPZ2xFh7ok
	 YgRwtLHqvXN2GK4Hlz2HKARL8mimIHNwKUsQOy9I0OV1zJ3Fcjk8x5/IjCmfmWF3PB7TA
	 nNcbdoMl2gemjWj27Fme9189zYbjC0/l8OhtXDEHnWe9HvB19hU5hS+UqbZLn/5n7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=dsoah2NhuP64daHqwdKiSY+CdhWaD5s4CehdvUGdCqA=;
	b=OTi+svSRjphOzVr5IgQLpXL52p7oXh2MXVmYcemlQBaCPWz87w82bXnFJZ8TuNYiq3jQ
	 pwTS0YYPWi2byhZYk4S2FLJXkf9JEgaaW2AktEpVHSM5aFQ6z0NUXq4kAjd2chVIHKvDf
	 SY95ULSJiBM7PKSE2RcdNv/4lvlgYxuqk8V2Ai+k0Vkg9iQGv5niBzigoZVTCIeiiNLyg
	 oKqw2O9YPfU/XQKIpm254kesNmiisIkijSOZ2v4t+E4YIteBmZk++vN1D2XJHLkFGPEjW
	 Fj2qhql7W7JrtCdlw/ds5fG1nlyI5JQBp3lQmtHaX4X3bmsEkt1mZ08cjp9Y4kb7aGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l8n0jHDU;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1C606A6AC;
	Thu, 17 Dec 2026 23:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F1C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l8n0jHDU
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMlwj1304964;
	Thu, 17 Dec 2026 15:47:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=dsoah2NhuP64daHqwdKiSY+CdhWaD5s4Cehdv
	UGdCqA=; b=l8n0jHDU/4+U2nzcM/nvQvTR2M57Xa80ZzGkJNHvp1+IAO171qxYf
	Wux/nECUfVGAK2AJ5tHgJRwZlsFTKb0MnQ00Iu62mUuD/ADKzj7L3QarlnG3GcqI
	QijD27bq1pG1LC/vL8QOFdDWzUVyJKIQ+LXmKzL/q8WvMzZ4QSjTbBrrsfjr7v/0
	UFU+OvJm5FZKl/vNMW7WiHYhmfL+gzbtOtWlJU6DcIUYsNoFGDiZUjq/qB1g8AT+
	JzHV7nKPty/AIdDIaCspYl37Dk3XGmrIqqQO2iNPE+PcJiiwllj4qyNgEsLcnhcp
	qdYcE6xn/lCiTyiAI0fdL28Tquo3yXMXg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad065rr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:52 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::1e0f) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:51 +0000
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
Subject: [PATCH net-next v5 09/12] net/sched: act_psp: report hardware stats
Date: Thu, 17 Dec 2026 15:47:15 -0800
Message-ID: <20261217234735.3362754-9-toddfreed@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXzv0GVwB/GY+4
 294C8vaRW1VFbYXM2FQv3zd3294oNJVwGSbcCb00LARr1aImoO4j+dpL+0vC6CkuHwaWqaogkko
 j7aZaK37oub+LwTCyIoIft0uCq0LJB4YGJ5dfeq9QWHFBDiTJUiyb0sK2xGQxka9I8IzQrS3ndP
 XTiLcJwqTpo+/ToUquLKI3QlIpg5d3JZDY/qgdJ3JKTorbzg/a7QXDgWJyJVqedKedpD5X7XpY3
 mX3LAY2JsHAZX372wFSc7fWEyrvtXiObfVQ12an6H9ixvBN63oMN4IMMRAnXUzRZjX/JRFuHoCK
 0TYweJInbqQAoSz2g6ngOxMsJy9LjZSLH866ctHciDbGQLimlN+wyLs5n3n02cgRqHyckrOnvHI
 xBumu1MqfVdjgHYNTmjUJyu14G8XIfx7n2MwmObCd/WYaO8yqA9XdN+RvqODHxMQciTfXB56ITz
 2SexkCCxsJcLVASLh6Q==
X-Proofpoint-ORIG-GUID: WrBymvIk8GDLzwKZos8qBuTyBGmg0Mxj
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b2474a8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8 a=QdRQbVyTSF3ceQw-ddgA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: WrBymvIk8GDLzwKZos8qBuTyBGmg0Mxj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX6IlV/URFtH4l
 8rk3yHihyuLbhDIzgN6eZ5NhtJn+r5c8WK2gkR5WoVsbYO3MOzuz/wrvknNqvGayQagwq20Sora
 c8+wuujiveLggobRCGyl+x5jPY/iYKs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Implement stats_update like act_vlan, so an offloaded psp action shows
the rule's hardware counters instead of zeros.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 net/sched/act_psp.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
index 41847e413125..60e96a537757 100644
--- a/net/sched/act_psp.c
+++ b/net/sched/act_psp.c
@@ -355,6 +355,16 @@ static size_t tcf_psp_get_fill_size(const struct tc_action *act)
 		+ nla_total_size(sizeof(u8)); /* TCA_PSP_ENC_TTL */
 }
 
+static void tcf_psp_stats_update(struct tc_action *a, u64 bytes, u64 packets,
+				 u64 drops, u64 lastuse, bool hw)
+{
+	struct tcf_psp *p = to_psp(a);
+	struct tcf_t *tm = &p->tcf_tm;
+
+	tcf_action_update_stats(a, bytes, packets, drops, hw);
+	tm->lastuse = max_t(u64, tm->lastuse, lastuse);
+}
+
 /* What an offloaded encap entry holds until its destructor */
 struct tcf_psp_offload {
 	struct psp_assoc	*pas;
@@ -426,6 +436,7 @@ static struct tc_action_ops act_psp_ops = {
 	.init		=	tcf_psp_init,
 	.cleanup	=	tcf_psp_cleanup,
 	.get_fill_size	=	tcf_psp_get_fill_size,
+	.stats_update	=	tcf_psp_stats_update,
 	.offload_act_setup =	tcf_psp_offload_act_setup,
 	.size		=	sizeof(struct tcf_psp),
 };
-- 
2.53.1-Meta

