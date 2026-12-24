Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090497;
	b=OrsrN81SrTor5ydgM0Q6ebXBYbDPjrd5uwWoIJnXM3OTJMgtMO91Q8anq3bsb2ChJ3mO
	 j8f+nabUv43yF6qxPcpyFI6g7XBp6zO4TRsj7RFMhUzW/32VS/wrYZQXSQVuw7P/5+hWV
	 DLEX/6Y+KorKnf+8XufvY98ZNaPjbqLKCZEyoDmPbWsyszdfMOXTHOWFbKXX0wvUwxeOi
	 VGt9a/xb6/vcGOkgmChvGckdUAgwyTvOwJPHOd6HK0ZipKsM8yjype6YPs3rkXJDI32u+
	 8c/N7D/2hUHWgOg6p4eKxdAPR0m3My0/LTuy0P3QSGYINIZSfAyyFEc/ebzESKdCgVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vrF0Z5ZJGcHZ5BmyGAgfktXxg0aC5fQRGlS7PeVikUg=;
	b=AlH7kNqkJ9M0dQBqKMZl5qLSlplZI2LwJ10BLcFVuHFUkNj/9BoMusm3dpMFr0MDcqQN
	 qWKueEPMvZViib/ZDxogZ9utljl9aVgj25tNt8iW/drbnakDuoWmc7art6AVj+BDLkEUa
	 frlZ40lnFwRQy5IfS2ZNwlg1X37hxD4ModNEOpcpjcuNZKd/zXGHbS8rI9bP2Ttara0Al
	 LxLlToibd7crcO0qFPyX+hcAOEHdaAiKql5b6KTHb+10VEos9qMGh+ZWGDOtxKjtKO6MF
	 G0gdEiTnSAcZYlgqo3KjZ2XxCz+wZdzG2QfGZHTuvqztl9i69DpL0KdZl7IA263HTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ZoD/DUbc";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07906606A31A;
	Thu, 24 Dec 2026 05:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07906606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZoD/DUbc
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ULic1461823;
	Thu, 24 Dec 2026 05:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=vrF0Z5ZJGcHZ5BmyG
	AgfktXxg0aC5fQRGlS7PeVikUg=; b=ZoD/DUbcNfDCs/mZ07ImcnyLR+ee1wK2F
	GXtrbv1PrdkR3+zmeCXc6lSwqFtViCl61E67HExd6zIauHh/9feVTWh/Mt/gc5XT
	Qsgl/pkaSAlE4e3FzoB/fXM9QMdga0qXdiStk/TehIs0TGMKLSZm/rqMH6EpI+bh
	nZopNJ8b4HscW2unyeibU/xze/AKhjQY1W9mx8UIvATXlwe5qzY4Lm1sLTNw+4CW
	dPAFptdTVMlzQFjrbfJIFuFV2miAKR3tjAJS7yJxc9tjOFcCyhHNNUbNXc7KzNX3
	thyvPtH8yfuApuP+SrDNPis3MYpe7mkEr482Pa/7Z2kiP2eAj8W1A==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkmtqh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:34:48 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YTcW2635486;
	Thu, 24 Dec 2026 05:34:48 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgjwk7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:34:48 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO5YmZl14418524
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 05:34:48 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E992058058;
	Thu, 24 Dec 2026 05:34:47 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E88C5805D;
	Thu, 24 Dec 2026 05:34:41 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 05:34:41 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
        stable@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
Date: Thu, 24 Dec 2026 11:04:39 +0530
Message-ID: <20261224053439.95347-1-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261223190050.2063989-2-bestswngs@gmail.com>
References: <20261223190050.2063989-2-bestswngs@gmail.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: -gfkLRdkT8sYwlbgqLVya62ZFT2x_H7G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMSBTYWx0ZWRfXxFe+ySSAOBjM
 uuIHW7SfEDC87nxYYvNnL+qZexCZIvQwc95CX+tlmHSdCmvwFXhcHa1phIGqsLEUjlA3OwFUXKx
 ZnGTBAtEGWJQce0bzIF/sgCV3W3OyNA=
X-Proofpoint-ORIG-GUID: _GzCgUeZa6C8whsE23BoEShA6AOTC7Yy
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2caef9 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=A3MlXXJNmTKIc76MHysA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMSBTYWx0ZWRfX/O+c7MXEPiSv
 aF4HK1ct8C08LU3i0hKTJ7kxKJVH6Q38aLpUQ9Z7gt8q1IzAT0x4qfz1EsM50RlbqPkxbP+goJP
 I35tSq7gC6N+xvm5jRrMQrOMJnNu2Q6UqUWQFWHgRErGNLoh3UjmUkxeHFD9TnWjsOrBXCg3mzk
 lYgGjf0LHC2Z2n7buaguXLLqI+p/8uwZofLFt3kGVONNB6x1/zAV9KkyV3yoZ8YI6jzBUSANRPZ
 twTqmO6PMduvwNRcJTFIv3M4T7rexBwL4sUq80doD+pirP9hPBhgh3HH7iwn5YeDbBN8zHhemfI
 eB5Z4GABVAx1NDMGYT/L17Ch5wlp2maxQyyItSOaxOYs9R+EADm+TU1AdtFGjQIX+m39kYZtGHK
 Sw0qFrhSvkSe2AjolDXOFxAbZJZwqv/D8xmqmO7IGn0wirJZH+7RnZEDxW/fZNnWtm6Ds1TkD1+
 7g0yUw/FaTTvbAujmkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240021

On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df321..499a2473b79b 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
>  	sock_hold(&smc->sk);
>  	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!smc->conn.freed)
> +		smc_cdc_msg_recv_action(smc, cdc);
>  	bh_unlock_sock(&smc->sk);
>  	sock_put(&smc->sk); /* no free sk in softirq-context */
>  }

This closes the reported rmb_desc UAF, but the failover_validation path
still bypasses the new guard. smc_cdc_rx_handler() calls
smc_cdc_msg_validate() directly for those messages, and that function can
queue abort_work without checking conn->freed.

In the close path, smc_conn_free() holds lock_sock() and calls
cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
work before the cancel, the work can be cancelled without running, leaking
the sock_hold() taken in smc_cdc_msg_validate(). If it is already running,
smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
for it, which deadlocks.

Can you cover this path too, or clarify that it is out of scope?

> Reported-by: Xiang Mei <xmei5@asu.edu>

Please add a Closes: or Link: tag with the report URL here.
