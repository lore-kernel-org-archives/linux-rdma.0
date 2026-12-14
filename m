Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236696;
	b=5s1OrgqV3lO5+/IhwGKAWOgWM335sruM/z61v19AY0O8WKLD4Qr1URvEXGBm4zO/Gtxz
	 /GCteRJaKxi79Iyh90vCoBGVFNRDwM+rEw0xEdxVIn9utpEg3VQGsv8XxIzQhfcztUctm
	 JLn9pBbSr5nbdO6u6ctKwK/MTPxHI/c+piFrWhPV6wQH6il8UWSaupM5Q4ZUK6Xe1uwVW
	 Gd49r3By1w3YccA9bSN4pzKtaUqQkjtV5CYVfMXgOShBl6b2rLvGewO63EM+n74fabcFK
	 +CCOdlAgrcjNR7QEAQ91NSj33FbWD+go0SeGsWbNYNPVQ0y0sRm42kUnzJUioB/xZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CM1X/qt/wLDaXriMRfbIObQMmC7T5cjDMaCKAaRQflg=;
	b=SmDzKyygQV8i5zWaIathjlwWuW1sjRJjMEQub6912lE0vIWbfMeYvE+zVCzDV0Zu+WaB
	 gFde/xDmTPOdC87E/jPvq2esO9KEVe/GgggHqYcnY1EbK96zbY33yBCuUL5WrsZkJ++BQ
	 IxB3n5dDsC9EoYLDyR9dyZ8bnfrUIAltb3y6NCLjhDnn4nDg0Vb4KO+Cm+7XZP3DCOPKs
	 UB3fh62IBWJntpOMPhnUp7sfodAiNhroshyt1TBkUeaZyUm+4CY3qLXdyYtXi+dtyhA96
	 k2177csEM2D5qbrS4qiAzSUFrNFMVWXg0SzWPntVYABJSii4wcmZjl8E6U1ij0Z6YOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TKGGkP51;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD00606A327;
	Mon, 14 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD00606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TKGGkP51
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UuGN3858706;
	Mon, 14 Dec 2026 08:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CM1X/q
	t/wLDaXriMRfbIObQMmC7T5cjDMaCKAaRQflg=; b=TKGGkP51qzSvoCa/bMC4IT
	UoglIHtOTWpLVvZ/GnGJcSO+tYejpEEhoDd0mxS7NsrkoHvcuKygSLaCiVGDMyqT
	1ef4mWzQMXhUaG15UIQUb2/6Rxfn6ApTNFJTQK95ADEEJOCA0sxm7FQz34I55M/0
	SWYce+8PGc6LIuGctwidQF+CfnozC3dh16scB3yLWLoP88B7r5jbPr+TD9WrMNi0
	qyzj15euyQSA8ypLr8xp4SSdzsyiY4YFr/Dpo9/77Tp1V/mSxLr+AEkeOVa8brES
	H/+SbAdsByrVOVgYPumPXwB/7udBYxnCkkMW0zN0dUSbUWWyuNY5cXiT3Bj7q/Rw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfftt8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:24:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJ3l569317;
	Mon, 14 Dec 2026 08:24:40 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ybv5v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:24:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8Oe8h2556774
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:24:40 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D2325805D;
	Mon, 14 Dec 2026 08:24:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFDAA5805F;
	Mon, 14 Dec 2026 08:24:33 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:24:33 +0000 (GMT)
Message-ID: <8f6d1beb-7ef5-434f-acd1-0ecacd6a2653@linux.ibm.com>
Date: Mon, 14 Dec 2026 13:54:32 +0530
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
Subject: Re: [PATCH net] net/smc: reject CLC ACCEPT with version greater than
 SMC_V2
To: Yun Wang <arsenova@a7snv.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond
 <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        furina.see.fun@gmail.com
References: <20261212181528.2778191-1-arsenova@a7snv.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261212181528.2778191-1-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: vCyy4A7P9e4IE9re8YrtBds7IZuwqIMg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX7hPyQL1cCUIR
 F2VEW5aYyiDT5ElrFwNc1f0APk1ldFgxZjMR9Ncfpi9MVFGxs9Kk2Ij6+7XarvKazoBlselONO3
 BRn7IDVczMS41X4y3SnTm0K19UsZzvU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX3jETWLi1dood
 ONnEs+m5PtJmUHvfD6+yrrqZtwD/CDWeMkTkTPWllznTzBVhQqf8tAnD48SwWoTPdfkJKa75hZG
 0TjNsSoROEt+7PQ164iwvQ8MAw91oAUKcAT74LqyLdj+t5M1WS5XIxQYsi7sq27ScgUpiYvg37U
 u7UmqwA4z/pr8IgyCBTzUheKHrKp7p/L57FPLZTXpzK59VBpEbXsNw2dVjQNODGQTiaZvecXJsf
 JUIp8W5OahcpChIUXbNTPzCOVSEZW0Oc1q3F5cHZeiVCrArCVdh9k4Y9Qa8FyzdAmv+rtNovNwq
 C/98IHzSN8NG53BvhtPp6DROS1TM3NeyiU3JbLLl5HE0EaPgDdRjilPu6uu207fsVuzX7KOncjn
 Ifcn5B7GGtKh4kItrAXluXkBL9a0Oj193mtj6CiaAtdg7mpa+QYUpd0yyBs7bsM1hhgDndJo0Sz
 MF4QVX5SUpM6sJB7oqQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fa7ca cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=UesIb45MAAAA:8 a=VnNF1IyMAAAA:8 a=Gwkytnba2vScwfAIgFkA:9 a=QEXdDO2ut3YA:10
 a=B6xz-9WTQmNpfOyiTEHM:22
X-Proofpoint-GUID: 0qyUgxgWFRA3w_El1OkmGTICipH1dsU_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140031



On 12/12/26 11:45 pm, Yun Wang wrote:
> A malicious or misbehaving peer can send a CLC ACCEPT with
> hdr.version > SMC_V2 (3..15) and typev1 == SMC_TYPE_D. Because
> smc_clc_wait_msg() only rejects version < SMC_V1 and
> smc_connect_check_aclc() checks aclc->hdr.version >= SMC_V2, the
> message is accepted and passed to smc_connect_ism() with
> ini->smcd_version clamped to SMC_V2.
> 
> Inside smc_connect_ism(), however, the V2 setup block is guarded by
> aclc->hdr.version == SMC_V2, so smc_v2_determine_accepted_chid(),
> gid_ext, and first-contact extension handling are skipped entirely.
> This leaves ini->ism_selected at its default value of 0, which is the
> V1 device slot. On clients with only V2 ISM devices (such as
> CONFIG_DIBS_LO=y loopback ISM or any PNETID-less V2-only ISM device),
> ini->ism_dev[0] is NULL, leading to a NULL pointer dereference in
> smc_conn_create() / smc_lgr_create():
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000060
>   #PF: supervisor write access in kernel mode
>   #PF: error_code(0x0002) - not-present page
>   Oops: Oops: 0002 [#1] SMP NOPTI
>   RIP: 0010:_raw_spin_lock_bh+0x1c/0x30
>   Call Trace:
>    <TASK>
>    smc_conn_create+0x392/0x9c0
>    __smc_connect+0xcf8/0x1320
>    smc_connect+0x1bc/0x230
>    __sys_connect+0xc9/0x130
>    __x64_sys_connect+0x18/0x20
>    do_syscall_64+0xd1/0x4c0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Even when ini->ism_dev[0] is non-NULL, skipping the V2 block selects
> the wrong device slot and skips gid_ext and first-contact validation.
> 
> Note that commit 277740023def ("net/smc: reject CHID-0 ACCEPT that
> matches an empty ism_dev slot") added a check inside
> smc_v2_determine_accepted_chid(), which only covers version == SMC_V2
> and is bypassed when hdr.version > SMC_V2.
> 
> Since a Linux SMC client never proposes a version higher than SMC_V2,
> reject any CLC ACCEPT with aclc->hdr.version > SMC_V2 in
> smc_connect_check_aclc() with SMC_CLC_DECL_VERSMISMAT so the client
> sends a CLC DECLINE and falls back to TCP. Leave smc_clc_wait_msg()
> unchanged so servers can continue to accept higher-version PROPOSAL
> messages and downgrade them to SMC_V2.
> 
> SMC-R ACCEPT messages with version > SMC_V2 will now also decline and
> fall back to TCP instead of proceeding as SMC_V2. That is intentional:
> smc_connect_rdma() passes aclc->hdr.version straight to
> smc_clc_send_confirm(), so proceeding would echo an undefined CLC
> version back to the peer in the CONFIRM message.
> 
> Validated without modifying the kernel in a QEMU VM (CONFIG_SMC=y,
> CONFIG_DIBS_LO=y, CONFIG_TUN=y). The reproducer is a plain AF_SMC
> client and a userspace TUN peer doing:
> 
>  1. create a TUN device with 10.99.0.1/24; the peer address
>     10.99.0.2 is emulated by the userspace process itself,
>     which reads and writes raw IP/TCP frames on the TUN fd
>  2. echo the SMC TCP option in the SYN-ACK
>  3. read the CLC PROPOSAL (192 bytes) and reply with a 78-byte SMC-D
>     ACCEPT with hdr.version = 3, typev1 = SMC_TYPE_D, typev2 = 0 and
>     d1.chid = 0
>  4. connect() to 10.99.0.2:12345 via AF_SMC; with the bug the client
>     panics, with the fix it sends a 44-byte V2 DECLINE and falls back
>     to TCP
> 
> The fix was tested against this reproducer in the same QEMU VM (no SMC
> selftests exist under tools/testing/selftests/net/): the client now
> replies with the V2 CLC DECLINE (peer_diagnosis 0x030c0000,
> SMC_CLC_DECL_VERSMISMAT), falls back to TCP, and completes data
> transfer with no Oops or warnings.
> 
> Fixes: a7c9c5f4af7f ("net/smc: CLC accept / confirm V2")
> Cc: stable@vger.kernel.org
> Assisted-by: DeepSeek:deepseek-v4.1-flash-1017
> Signed-off-by: Yun Wang <arsenova@a7snv.com>
> ---
>  net/smc/af_smc.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12..7f97bbda4c59 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -1504,6 +1504,9 @@ static int smc_connect_ism(struct smc_sock *smc,
>  static int smc_connect_check_aclc(struct smc_init_info *ini,
>  				  struct smc_clc_msg_accept_confirm *aclc)
>  {
> +	if (aclc->hdr.version > SMC_V2)
> +		return SMC_CLC_DECL_VERSMISMAT;
> +
>  	if (aclc->hdr.version >= SMC_V2) {
>  		if ((aclc->hdr.typev1 == SMC_TYPE_R &&
>  		     !smcr_indicated(ini->smc_type_v2)) ||

Hi Yun,

Looks good to me. I verified the path: smc_clc_wait_msg() only checks
the lower version bound, check_aclc() accepts >= SMC_V2, and the clamp
to SMC_V2 in __smc_connect() leaves smc_connect_ism()'s V2 block
unexecuted, so ism_dev[0] is used with ism_selected == 0. The early
reject covers both SMC-D and SMC-R, and the positive VERSMISMAT return
keeps the DECLINE and TCP fallback. a7c9c5f4af7f is the right Fixes
commit.

Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

