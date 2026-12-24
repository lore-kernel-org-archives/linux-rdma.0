Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091918;
	b=OnOcTkR2mfT8Zlu0dOQ+c6TkSvrju4YlAailcRY7JxGVWe3FcU5X5/J3K3taf9hcrTkE
	 949Q9ZNPxN9peDlyjyBBqhicvbkvW7qxoQ3Xfrk1D2+iABpKS8Sr0SPEd2m8qWUA03Cj+
	 U9FO6ZsHvk67ttB79OmqFo3HjDaZ71o4MNsM7tWWbYCJiUekrZ+zggoa+Dsp+DnQEAwxR
	 A/fktTDQE3WE3DKH7l3jlVdnxJTNEORGYpk0+s3uqePCWotZVvt922BBsh+31iKYhhpIe
	 MQCg6Lsn2FYvDoKA2AqFNv1Jnk08HjP7PNon17CjuR5j6mMY58kxQJ2YBLbMZmRlTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zgk6ZomWe9mTL5kHFmUzKIs6Z9d+kaj6L4b8DuTE6E0=;
	b=NnRU81AUxIarv892PNpYIdi/OeH1d1w6KylE7I0tzVeDUXVOoQ50tYuIkIu3VtzpY5QT
	 vAeJa0gfPfKu28ROk5mNV9NIGex8z/hUX42ucE6UfHj6Hwu1uPfox5bMcN0lCRRJg9+a/
	 le3Id4vOnesjU83yngg1mpkHxulRgDkvR7I+1pXrwKoEA9qmTrJqe/qWqzJmFqBYKnb2O
	 8jEC5St4y5/khnUMZHXylnyfitHKyuzLVP3Q4UT0oQFYEO08XXAb1NGxVjVmTs29mVDju
	 n9UiaFb0xZKE+9dLC537m9/x9/2VAzmoH4cwBQ4ajjYjt+M3T6egYfcvH9BFROQb38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NibzvSj0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC5A606A31A;
	Thu, 24 Dec 2026 05:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NibzvSj0
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UaN11462421;
	Thu, 24 Dec 2026 05:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=zgk6Zo
	mWe9mTL5kHFmUzKIs6Z9d+kaj6L4b8DuTE6E0=; b=NibzvSj0Df56s++W20nCCF
	iiQBpUZImv8hYM4AdNzuvViS9TzGXwAo+e5ljUR6+1nrEVvrf8Lrlcvvrh1rrY8Z
	GaJxDVRaIIZU12pNQq3I95TTsDb3d+oCkKy17xmH9LipQwmqjonYzwgspTF2SrNX
	/R2+Z1EgdQ//5TgRMYg9eKPz+3UZ+MrE0mtYBeEeH+8hQ7CUipLh78gkGrz1JIUZ
	Tw2RqrHfI/yvxzk8WCZ3/K5eBEGzfVX9NVkyB30QltiUNih8fwyoRmcBBKg5QSU7
	Anxd5dQuw//QfoVKzRit+ERyFEN3HoO/5tzFwQcbz2usqPn6/+vxlcUQPnoO7ktQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkmvep-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:58:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YMs62264244;
	Thu, 24 Dec 2026 05:58:32 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vmdre-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:58:32 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO5wVeY8454750
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 05:58:31 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 633565805B;
	Thu, 24 Dec 2026 05:58:31 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 688E658058;
	Thu, 24 Dec 2026 05:58:27 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 05:58:27 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>,
        Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
        Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 11:28:26 +0530
Message-ID: <20261224055825.5963-2-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: gWlM0kxfba3RxRUCVKBnDpY8t7v4g1yQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMSBTYWx0ZWRfX96Jp4fzXZ/2/
 m9B78EaQUe/LmCe4sTpjJoW9CQ91RjMFpiDcwJTtSClUJhTeyijBy8Uetx5IuyoDs2G6TmU4BDn
 l/OFTGfzlA09aP+XiCXUjKGNCuJxamo=
X-Proofpoint-ORIG-GUID: uia6zOfRK9dP011oqhyiXFeV3Us72cbq
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2cb489 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=V4zo2IF0AAAA:8
 a=klgZWpffQdsn688EndoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMSBTYWx0ZWRfX+OAUmQ8YhX7N
 jHNYkU4r4FSLpom3Zm8eZlFniG0+eWjMBH5WA2iX4BfDfZ4oosBW5XsGKbzhLJzT0XjtiMkDcel
 ZaVPV84WT9+9uaWw5pvJORs/+MLSu1Znn803XOxjNRDzQu+bBXSHvtbAwgLSsraZshi4E72M7XY
 oZOnJSO59r7k2IWNdxKe/+5rj14hvkQ8kAfmYWYaU/wTcfx3bFBufToWNmc64oISmVtly8zsHIX
 hWJzAaCeg05mVgzGnZa+GVhU30qduAtGeoUrr447aQ1Gp9Fk8ZC+gezrLKMRL4jT4EbfLcsRNnS
 QC6yl+jVW9Ha+4Sgx4K+RsNjjpj6lyVlYTMA6W0L/QJz27vLpNJrxQw86h46LQayCNNMA1KwtIp
 18I4AgOOYfdGR0h0E4igZTzZhlFM6ypknS9oUJBTTywulnutB4M/bJ+dqtLozF57QG+Jcw2crXq
 aoVA1Tpm4qdLK8+P+jA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240021

On Thu, Dec 24, 2026 at 01:01:45AM +0800, Ruofan Zhu wrote:
> smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
> sequence number is received.  This bypasses the per-link connection
> count and link reference held by the connection, so the link can be
> freed while conn->lnk still points to it and QP completion then
> dereferences the freed link.

Nit: the received sequence number is not stale. diff < 0 means the
peer's seqno is ahead of ours, i.e. we missed CDC messages.

> Use smc_switch_link_and_count() under send_lock, as the connection
> switch paths do, so the old link reference is dropped and the new link
> reference and count are taken.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Please add a Fixes tag. The ref imbalance comes from 20c9398d3309
("net/smc: Resolve the race between SMC-R link access and clear"),
which added the per-connection link ref/put, not from b286a0651e44.
And since this is a fix, please target net.

> ---
>  net/smc/smc_cdc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03..bb389da 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
>  		conn->out_of_sync = 1;	/* prevent any further receives */
>  		spin_lock_bh(&conn->send_lock);
>  		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
> -		conn->lnk = link;
> +		if (conn->lnk != link)
> +			smc_switch_link_and_count(conn, link);
>  		spin_unlock_bh(&conn->send_lock);

The conn->lnk != link guard is needed, but smc_switch_link_and_count()
assumes the connection already owns a reference on conn->lnk, which is
not guaranteed here.

smc_lgr_register_conn() publishes the alert token before
smc_conn_create() takes the link reference. A failover-validation CDC
arriving in that window reaches this path with the socket still in
SMC_INIT, and the smcr_link_put() drops a reference the connection does
not own. smc_switch_conns() skips SMC_INIT connections for the same
reason. Please guard this path too, or take the link reference before
the token becomes visible.

Also, the RX handler only holds a socket reference after the lookup. A
concurrent smc_conn_free() can drop the connection's link reference
between the lookup and smc_cdc_msg_validate(), making this a double
put. What serializes these?
