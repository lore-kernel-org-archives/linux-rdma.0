Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235621;
	b=5tF1l9nQa4TP7EjBBUhYrU4nwi/Uyva568XiYbY1OmlqsPl+9FGBn36FgZijc1X/EDV+
	 8k9HGVowF8bwsNHoyTPkZj0rK8SB44IJqF2HSGAYZVKq665XWk+KN4MPulNbvkc1E9H/0
	 25fEjuTTiJtpLIW2z/ooUvmWpUVEXW5FKQfVL3dMNAdtkO3snOvxkPvi0nZwAecQ3Ujy5
	 B/m1qTL+khdeeK+1Kl7dpFvnn32AYPQfgI2w4F1SaC3AVE1eRPM1GDGU7d+5cLxZ7COwD
	 LbiwXsIK4JxKI2m9jDBsFxYINPUn4u1b9MAt6CxaN9+9De9Ar3VA+iLjBgxp95ySBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MR52wc84pebWDcQO+NgrVvA6Ur398CjCKF35fX+/2vQ=;
	b=lrfSYLMSqATYG6MXx4EbYf/h1YxCgevZ+AHpe9UR2G6s9o2MInpBP6XbcD3hfdUMz8wr
	 q221/3c4heC0p6v2yDgvMH2Ry0kgjKshADyR4L/ni1ub/P1RI9f5LkSnlqGVTpf70MYm+
	 dCJaLRuvkTTq8Xo6YCRTCOCV9T/UKK0kggBd/XBy5dCkf3s49fzTVr1+umOPVSTRbrNuX
	 PZWclGTeTZxMtY+f69wd6NJP//WW2udAzoQAzWl6VEkumj8YUg6QJgSLs9/utX18N5S4n
	 1IfKwZBPBwc8al4ltLUnUnwdvvFXaPMLJR4LFIxhCcaI1rjB1rHZjYRwvvi8xQBQhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MQR+uJeE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D950606A31D;
	Mon, 14 Dec 2026 08:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MQR+uJeE
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UR62900752;
	Mon, 14 Dec 2026 08:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MR52wc
	84pebWDcQO+NgrVvA6Ur398CjCKF35fX+/2vQ=; b=MQR+uJeEmX2c/q8ZLbCaQ2
	EEERAgok3iUvFTPMdPkWa78TG1RHqYkTTVzAFdwQDGvjpBQXL4TmWKpIUYC1yOxX
	7e/oWtvejksoUGfeXitj4y9GlbCstfoEGeoU0YJCfVDfQfZOXtpIgkFwoKN6ntVa
	i4VyiYPs3SZDuGsUYS7pXyZ/3O9Hal5n13DMWrCd62mW/d+a+wzyxGlrxatdS/Gq
	t6xb53hzetE6er7k56SrXqKP1yO9+ifPzqj711+eBqv9uIhJ7a6TCtcE1txwgwcz
	9JtrT5qIO+IAGz9B3Rr5bMG5WKknQxrrSv/P/sKb/4yGwPxau61iXlpdFChbxdXg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw051b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:06:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YGDS1671464;
	Mon, 14 Dec 2026 08:06:55 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3guywa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:06:55 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE86rcJ9962190
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:06:53 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A44B5805E;
	Mon, 14 Dec 2026 08:06:53 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 35F3C58062;
	Mon, 14 Dec 2026 08:06:46 +0000 (GMT)
Received: from [9.39.28.144] (unknown [9.39.28.144])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:06:45 +0000 (GMT)
Message-ID: <31e7d6f6-4516-46b3-aa5b-648dae4771ed@linux.ibm.com>
Date: Mon, 14 Dec 2026 13:36:44 +0530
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
Subject: Re: [PATCH net v2] net/smc: kill the SMC-D receive tasklet when
 terminating a link group
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>,
        Karsten Graul <kgraul@linux.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        pasic@linux.ibm.com, stable@vger.kernel.org
References: <20261214075303.39352-2-mjambigi@linux.ibm.com>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261214075303.39352-2-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fa3a0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=vzoaWSAqHvHHLjuV3eEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: KurAeIODGSw3Ol2DUQzqPXuZY8CinnOt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX+4rScUYC6Vxt
 A7yeHvSWDI093K+dx4U4GRki9rbExEzhtoQqrC+bem/mxKIs5q9Ritfz/M/TTO9x9hbKii3CKM2
 Ecl/E5OXBjn1DjU7VXf+kVVv8NCqAMk=
X-Proofpoint-GUID: cKELLeE6N07ryJlQUU_lGEOEFDuzdEW7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX+OpuB14yMZav
 kYFVUi3uBOm1aCYnavvT4TvyfqsORm7bvmzPesqUgAmKxlus0bUk2+cnxbezEsIErtDClgEI4Jx
 r7HaQSP7MKmP4X2qVl4I+lJTddvD97izd3CY56Re0IgPkmMdmpl29dPVp7863J+8MRr55QCLnEH
 ujpl2GPBNjb+EHnmmDQFbUEK99R6brmm9hdmv8J88Rf3WPypgIVjgYu1UxXofqsgGbqgkLyA7m5
 vme6YAiB5fcmNzasyk+wo1vmqdJ17coaDQhwhHhOB1VC9v+QHe+xY69HXQPIfSe0ah/j0YPJSP3
 MAzwbqf9llQrfNp5ecKo+LmgZLjp6J198cD0i03tflCTHnmB6d5d4LM6dZEkNmxl8O/FWg+XtbU
 WkQErRe9wf6eSNWpX325Qu91DwfJkUqNtSERlm1vYV/BrJsWHqEBbOKKTfhgS5JQ5/YBIC91gPG
 /om77Ik9gkbXgyP30eA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140031

Thanks Mahanta, the patch looks good to me.

Reviewed-by: Hidayath Khan <hidayath@linux.ibm.com>

On 14/12/26 1:23 pm, Mahanta Jambigi wrote:
> smc_conn_kill() waits for the SMC-D receive tasklet with
> tasklet_unlock_wait() when a link group is terminated immediately, for
> example when an ISM device is removed. That only waits for a running
> tasklet and leaves a scheduled one pending. The connection is then
> unregistered, which clears alert_token_local, so the later
> smc_conn_free() on socket release skips tasklet_kill(). If the pending
> tasklet runs after the socket has been released, it reads conn->killed
> from freed memory.
>
> Use tasklet_kill() for the immediate termination as well. It runs in
> process context under the socket lock, and a tasklet that has not
> started yet returns immediately because conn->killed is already set. The
> soft flag selected only between the two tasklet calls, so drop it.
>
> Found by manual code inspection, not from a reported crash. The race was
> not reproduced at runtime and no selftest covers it.
>
> Fixes: 5421ec281df9 ("net/smc: abnormal termination of SMCD link groups")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> ---
> Changes in v2:
> - Point Fixes: at 5421ec281df9, which introduced the
>    tasklet_unlock_wait() path, instead of 61f434b0280e.
>
>   net/smc/smc_core.c | 28 +++++++++++-----------------
>   1 file changed, 11 insertions(+), 17 deletions(-)
>
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a3164201c..9d880c53c 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -51,7 +51,7 @@ static DECLARE_WAIT_QUEUE_HEAD(lgrs_deleted);
>   
>   static void smc_buf_free(struct smc_link_group *lgr, bool is_rmb,
>   			 struct smc_buf_desc *buf_desc);
> -static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft);
> +static void __smc_lgr_terminate(struct smc_link_group *lgr);
>   
>   static void smc_link_down_work(struct work_struct *work);
>   
> @@ -712,7 +712,7 @@ void smc_lgr_cleanup_early(struct smc_link_group *lgr)
>   {
>   	if (!smc_lgr_claim(lgr))
>   		return;	/* another context owns the termination */
> -	__smc_lgr_terminate(lgr, true);
> +	__smc_lgr_terminate(lgr);
>   }
>   
>   static void smcr_lgr_link_deactivate_all(struct smc_link_group *lgr)
> @@ -772,7 +772,7 @@ static void smc_lgr_terminate_work(struct work_struct *work)
>   	struct smc_link_group *lgr = container_of(work, struct smc_link_group,
>   						  terminate_work);
>   
> -	__smc_lgr_terminate(lgr, true);
> +	__smc_lgr_terminate(lgr);
>   }
>   
>   /* return next unique link id for the lgr */
> @@ -1537,7 +1537,7 @@ static void smc_sk_wake_ups(struct smc_sock *smc)
>   }
>   
>   /* kill a connection */
> -static void smc_conn_kill(struct smc_connection *conn, bool soft)
> +static void smc_conn_kill(struct smc_connection *conn)
>   {
>   	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
>   
> @@ -1559,10 +1559,7 @@ static void smc_conn_kill(struct smc_connection *conn, bool soft)
>   	smc_sk_wake_ups(smc);
>   	if (conn->lgr->is_smcd) {
>   		smc_ism_unset_conn(conn);
> -		if (soft)
> -			tasklet_kill(&conn->rx_tsklet);
> -		else
> -			tasklet_unlock_wait(&conn->rx_tsklet);
> +		tasklet_kill(&conn->rx_tsklet);
>   		if (smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
>   			smc->sk.sk_prot->unhash(&smc->sk);
>   			smcd_buf_detach(conn);
> @@ -1588,11 +1585,8 @@ static void smc_lgr_cleanup(struct smc_link_group *lgr)
>   	}
>   }
>   
> -/* terminate link group
> - * @soft: true if link group shutdown can take its time
> - *	  false if immediate link group shutdown is required
> - */
> -static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft)
> +/* terminate link group */
> +static void __smc_lgr_terminate(struct smc_link_group *lgr)
>   {
>   	struct smc_connection *conn;
>   	struct smc_sock *smc;
> @@ -1625,7 +1619,7 @@ static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft)
>   		 * link group by a retried handshake in the meantime.
>   		 */
>   		if (conn->lgr == lgr)
> -			smc_conn_kill(conn, soft);
> +			smc_conn_kill(conn);
>   		release_sock(&smc->sk);
>   		sock_put(&smc->sk); /* sock_hold above */
>   		read_lock_bh(&lgr->conns_lock);
> @@ -1688,7 +1682,7 @@ void smc_smcd_terminate_all(struct smcd_dev *smcd)
>   
>   	list_for_each_entry_safe(lgr, lg, &lgr_free_list, list) {
>   		list_del_init(&lgr->list);
> -		__smc_lgr_terminate(lgr, false);
> +		__smc_lgr_terminate(lgr);
>   	}
>   
>   	if (atomic_read(&smcd->lgr_cnt))
> @@ -1723,7 +1717,7 @@ void smc_smcr_terminate_all(struct smc_ib_device *smcibdev)
>   	list_for_each_entry_safe(lgr, lg, &lgr_free_list, list) {
>   		list_del_init(&lgr->list);
>   		smc_llc_set_termination_rsn(lgr, SMC_LLC_DEL_OP_INIT_TERM);
> -		__smc_lgr_terminate(lgr, false);
> +		__smc_lgr_terminate(lgr);
>   	}
>   
>   	if (smcibdev) {
> @@ -1788,7 +1782,7 @@ static void smc_conn_abort_work(struct work_struct *work)
>   	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
>   
>   	lock_sock(&smc->sk);
> -	smc_conn_kill(conn, true);
> +	smc_conn_kill(conn);
>   	release_sock(&smc->sk);
>   	sock_put(&smc->sk); /* sock_hold done by schedulers of abort_work */
>   }
