Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114906;
	b=UUkcn91eMBiRp+VB7rXm2v/ZUQ283nxnwCzsv1PoD0rsKYPN+DbGWAJj60nCL1q49MrJ
	 YpzsVHD1Ib0w61BSl6XsTRSS11Fyja8OzrGQVsb68izhNs+d/VtQ7gTvSG7Y0C8xXu0eD
	 LaVFaCvSlTHFgnuoxFqUEmYD94P3PPlVsUOsccjd2mxaPUFhCE457xvtRjeieePs96/Rf
	 4dKhiwtUII0T+iJ76MwYNzjev6pTg0Bn5LnKSMtGuLJWa3SpP+vYXWcdefLr1yEVDFXG/
	 h5G87dxr7VKo8K4LBk1kKhFAgQfadGDj3SoVmjAlt6fj989yQ1ledcEbiRhXxQV3ngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CBqnQv2lrSMOoek2fkmtiV9WGO14Yxu8GnVyLZSyVYQ=;
	b=WQufwAl1CDyP9UnHwVdUnBz3/t61nWQQwTO2qgS26HP+s77Ss2E7FPKQa/wTaTjf32Hh
	 NI0tRZeMakeAj+LM/iWzPwmRXPw4OJc/C3bBFcr3NE2zxvPhdX1Nceo2kZSB0zZPSfdei
	 ukBdYSCyZ3dd23I+EXamAkVR9xrF6Rt6PKNu29D6f4rZ1o2HPZvpJcY9tZFI7vpsCoUuY
	 NW/9oArO8psl61Cxkor3+fjuGuoJimxnl0FgbpHAJvkEGYhOy6tVfFNd2mlY4NVwhDtMg
	 X/P29STzflq6A8kKl04HrejETQowpGr4J7+uH5Wyp7MsOkvdYBfPbvi5rTI/YH/d6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XtbJY070;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348F2606A320;
	Tue,  1 Dec 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XtbJY070
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12ZCxE599650;
	Tue, 1 Dec 2026 08:48:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CBqnQv
	2lrSMOoek2fkmtiV9WGO14Yxu8GnVyLZSyVYQ=; b=XtbJY070pPxoyDN3Q3r/IK
	hLYp7NYZRRhu7COGww7BkSjWeOHYW660iYUKw/P1DaUwJe+7U+uJD/0ccEhMqXBA
	9pPFT/u6j4VqyaYr9Uuw8lA8BLG0Uaex5L7vvTVhXg3G/9O6qcjLoA4i8eyIjfDW
	VNDpWLD5V5cj5liTuqVO9EaX2tWcSX0kYu4+szscW+5u3oppO1BByZUhsKAKcimM
	M9dEFA4WF+q5o1t3/pM0ju0iwvOQcWjhSfcIc8RvQlXuSoBFcCAOjOhXFjGvYHrN
	esN2MyDNKK3LtWMh2S9MRxHq9Y/TCzDTw/77jwF+glMRQUyBg0TfS1nxrMneQUfA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckbjqc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:48:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17jw8V1997950;
	Tue, 1 Dec 2026 08:48:08 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgrc4v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:48:08 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B18m2GV30671336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 08:48:02 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C3C962004B;
	Tue,  1 Dec 2026 08:47:59 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 60BA320043;
	Tue,  1 Dec 2026 08:47:56 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 08:47:56 +0000 (GMT)
Message-ID: <2cc6f066-3a82-4175-be88-b1eb1984ebba@linux.ibm.com>
Date: Tue, 1 Dec 2026 14:17:55 +0530
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/6] net/smc: take the socket spinlock across the
 failover cursor switch
To: hexlabsecurity@proton.me, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>,
        Dust Li <dust.li@linux.alibaba.com>
Cc: Stefan Raspl <raspl@linux.ibm.com>, Simon Horman <horms@kernel.org>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        Wen Gu <guwen@linux.alibaba.com>, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
        Ursula Braun <ubraun@linux.ibm.com>,
        Hidayath Khan <hidayath@linux.ibm.com>,
        Wenjia Zhang <wenjia@linux.ibm.com>
References: <20261128-b4-disp-360e65c5-v2-0-d9c05004d430@proton.me>
 <20261128-b4-disp-360e65c5-v2-1-d9c05004d430@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-360e65c5-v2-1-d9c05004d430@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX3sMi4RnjVzhc
 QL5ow+1nOns0NuQJ06sciSZoWDaWpFcu55yyQlBkCHihBiRHw6bhm8cTSMuupwTktjHBl5naQJL
 ojy4quQttbqRmY2FQkjbJLEctIFRBNY=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0e89c9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=9R54UkLUAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=F6xNVwzn7cuI6SLmTYoA:9 a=QEXdDO2ut3YA:10
 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7yaBt9X3G29K
 GMGmkiMCF/4muhL50SSd29w51mP+HNmvrxdK+fB2SfUW7SN3JzjUZck0UrnHIjs48mIbp6VvhI6
 53ZyZ+cdxqXpnjaoRIjVwDRGEHz9ntOdx5Er0A+Bq08RCE1xcrZfyy77yrnrb2PccDa1i07opU2
 8bLOjafQlawvK5+s+aNG4j/KfKL+AoRRKeqeiJvJQzPh3u8RXrH5RbkODFbBzAbIC3HG1ofE/RO
 Pl5mB8AkPNiSgvM0R0ukyJpqvhh1CJpGXD9qHW5wunPAK54VdsdRAKUQpHr057blz8QfV4xuugR
 gZq9jB80xuB70XhNOsgmOXaW29MYXUmqcr4qcO+j+jGgqoFdpuhNCXgFxSSEVoBhl1a2rsw/2PN
 97dk5T/9mkc+amGc/hj31ja6ui/kBM2GVlbEZmiWUjOtCRQ5r0hcGYl4ypiFedK4peJmYlgBLgS
 FrLKVk7/ykk8ThgUrLg==
X-Proofpoint-GUID: xZxl3QnihKZmeh2RdV7RIRueZZVBsKxR
X-Proofpoint-ORIG-GUID: Nij836dqPOvzC9FcTpQoRoeVVV-OLFwC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034



On 28/11/26 7:53 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smc_switch_cursor() rewrites the send cursors, sndbuf_space and
> peer_rmbe_space under send_lock only. smc_cdc_tx_handler() updates
> tx_curs_fin, local_tx_ctrl_fin and sndbuf_space, and
> smc_cdc_msg_recv_action() updates the peer's consumer cursor and
> peer_rmbe_space, under bh_lock_sock(). A CDC completion handled during a
> link switch can credit its bytes twice and leave tx_curs_fin ahead of
> tx_curs_sent, or leave tx_curs_sent and the producer cursor out of step,
> so the resend writes at the wrong RMB offset. A CDC received at the same
> time can be counted twice in peer_rmbe_space.
> 
> Take bh_lock_sock() around the link change and the cursor switch, in
> the order the receive path already uses (the socket spinlock, then
> send_lock).
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261029-b4-disp-33001ace-v8-0-f9bb96e17827%40proton.me?part=4
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc_core.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a3164201c142..73e86100e6db 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1171,11 +1171,18 @@ struct smc_link *smc_switch_conns(struct smc_link_group *lgr,
>  		/* pre-fetch buffer outside of send_lock, might sleep */
>  		rc = smc_cdc_get_free_slot(conn, to_lnk, &wr_buf, NULL, &pend);
>  		if (!rc) {
> -			/* avoid race with smcr_tx_sndbuf_nonempty() */
> -			spin_lock_bh(&conn->send_lock);
> +			/* the CDC completion handler and the receive path
> +			 * update the same cursors under the socket's spinlock,
> +			 * smcr_tx_sndbuf_nonempty() under send_lock
> +			 */
> +			local_bh_disable();
> +			bh_lock_sock(&smc->sk);
> +			spin_lock(&conn->send_lock);
>  			smc_switch_link_and_count(conn, to_lnk);
>  			rc = smc_switch_cursor(smc, pend, wr_buf);
> -			spin_unlock_bh(&conn->send_lock);
> +			spin_unlock(&conn->send_lock);
> +			bh_unlock_sock(&smc->sk);
> +			local_bh_enable();
>  		}
>  		sock_put(&smc->sk);
>  		if (rc)
> 

The lock order matches smc_cdc_msg_recv() -> smc_tx_pending() ->
smc_tx_sndbuf_nonempty(), which takes send_lock under the socket
spinlock. I found nothing that takes them the other way round.

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>

Thanks,
Sidraya

