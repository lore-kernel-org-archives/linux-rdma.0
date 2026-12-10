Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896366;
	b=KhBFaw4rZzIeknrPhpjfLB+HZKVWo7tMVNpzXBwE77RVOQFy0xEsuejxeDCelvWcuO+a
	 e5Ml2d+8xmx39HLFu+3p197/w4pGD+Jiig7wWiFCipCnjdAqJ8XUyCb1xfcpxzcaQwIi5
	 4AgasVO80dHeFflajoPGp14sZlsITkCuMf5/qDlYqeYVXHKmd0//y52wpv9VOxTW4dTey
	 ihyf1lEyQ37w15E+uLfuFHrJGHVp7/Xe9dVk32rt8CcCKxKsNi7SJJ0MRMps9vTj6Urf+
	 QIkkIWfaScKfH1hNJUNhBfHPMlY8ax1h0b8torhfrjW2JZzkXvphY1EbjcCOMoyw8CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GgoARYC15xa7ecvqxd1WfcF2vfMklMSiOpqG/43Qw78=;
	b=fvCGp8sFHIHVKlBrFkp1lvKKcvTxNf8sFWS7/3nSpVgTFcXtynjgSB8anov29qPkc+OB
	 mx2nO5QQ/AG2ToRs8/Rp21KUIvigQhgl983snZHDGqWCZ/0GY3EtOfeiLc5zq6Hc3JG6y
	 VYihwcEbLLP1V9s32Tw7mPFSFK5wXQ+MhTq2ZdX4eJ3Hq0LM/ZZ1ugpVUwItBpyDafF1S
	 YfDXmASCjaM/KriIOo7J7SGzUS6IbVEboJpDllv4uJ8XEfzMJ4/t0WfS2eu9jpncuUCdV
	 HlyJs/5woOg98E2CkRU+UJ4rNYZ7LjE2o55a3FMDkn3dws/P6LXXGJup07wLdj71oPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BAMPc3g5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B3A606A323;
	Thu, 10 Dec 2026 09:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B3A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BAMPc3g5
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9N28GR3645478;
	Thu, 10 Dec 2026 09:52:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=GgoARY
	C15xa7ecvqxd1WfcF2vfMklMSiOpqG/43Qw78=; b=BAMPc3g5qe1sf9Is2dUTVt
	sac7wXkmA3mdlEmbziDyV7otX+cfojs2CYezkWc0yN5hVLGbO2KdIsWsgVyPShIl
	gvGHfegCut4M6HhP9WytOHiOC+/TAZaoYObzpzF+oCXbzAeDVny5xKIpwfbq9bME
	uFJXXVAlSJy83Fqh7xkFHw6VBIJe56lcJYLxmFb1ZiG5Zxko1HnU3dXRBxz02cqP
	2QzOQa998AVcnmSRwnA81G+tNpce6OxFBEbQ3ctuHmvIG7m6gw1876DH3mCsm6s9
	2YXO/cNX57jg/tvW8zK94muqELM1/x2R17xT+IhTpER7vVaW0PNoqG13QFrsuPMQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43gmhf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:52:36 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6s8sG655960;
	Thu, 10 Dec 2026 09:52:35 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84pjyh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:52:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA9qXVv64684496
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 09:52:33 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE83458090;
	Thu, 10 Dec 2026 09:52:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75AFF58059;
	Thu, 10 Dec 2026 09:52:26 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 09:52:26 +0000 (GMT)
Message-ID: <48144d1f-e575-4e81-a5b7-b5f4eccaf582@linux.ibm.com>
Date: Thu, 10 Dec 2026 15:22:24 +0530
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
Subject: Re: [PATCH net v9 6/6] net/smc: bound the link failover cursor
 advance to the send buffer
To: hexlabsecurity@proton.me, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>,
        "D. Wythe" <alibuda@linux.alibaba.com>
Cc: Ursula Braun <ubraun@linux.ibm.com>, Wenjia Zhang <wenjia@linux.ibm.com>,
        Stefan Raspl <raspl@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
        Hidayath Khan <hidayath@linux.ibm.com>
References: <20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me>
 <20261112-b4-disp-0287c16e-v9-6-e5e8fa688177@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261112-b4-disp-0287c16e-v9-6-e5e8fa688177@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfXw9E8V8MruUP5
 Bx8N6amNprBNQYaBVizTTIGbNpztIQFwXg96lrfSClYEoLcQmtXMjuyD7p5OYij8fTJGRBQ2bdn
 t8k60HTR/yaUckH5lKOVeVZ+V4KSi6r9DWKvHhSW3jxTSg4OD3rXeSg2Vx5IcwUfvpLx2n81N66
 2+gMoV2Z8T+8wZTJPcBzhDG5vBUHfHGTiqcviLHOLfa4UR/lztcvClSnT5WXAZKt0reCYA+HPwi
 TQPcugpISFCa1I8S0zd678uHlxpU8h5w2VXs9islYqi2Hkn+JQwCF3pl2CgXL+9srjG+a7hAhot
 YwN5+ZCsUq6xToSqg7cx2pFGM59EgnTYDyu+xtH0AGdi9KvvhCL0kiy1AkO4cOcFE3uJyX2hkUV
 cJo9XqE/qNYLLZaTQzNpStDHqVyqq3NLlXL983XEcLhJaGe4PoGmMJfm5+zEQq0DtHIA2pZnV4r
 Kvlnh4Iv4IY3I7cNobA==
X-Proofpoint-GUID: 2jUuMwj9pJjCQt_b52UnAzrzb35QNT4V
X-Proofpoint-ORIG-GUID: DyU3CYLMqLf5tM5aETVv00nIK_L4_MW4
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a7666 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=BWBHUgkusWZkuyUG_JMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX+UGvPhB4xMZs
 ZJP8vw7CcQ4q5xC5h5+Y8R9ajYGGYlPRXgaMxhShnylOE/YWSIu9eOFp0UlrWeTUal+8P1AGjE/
 zZisSrh4U549yDsWadaC58sk63CCNXM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100037



On 12/11/26 6:29 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> On SMC-R link failover, smc_switch_cursor() rewinds the send and
> producer cursors to the last completed CDC send, then advances them by
> the distance the peer's consumer cursor is ahead. That cursor comes
> from the wire: a forged one adds an arbitrary amount to sndbuf_space
> and to the cursors, and the next RDMA write takes its source past the
> send buffer.
> 
> Advance only for a count inside the peer's RMBE, and no further than
> tx_curs_prep; a conforming peer's cursor is inside both. For any other
> count the write that follows can end past the peer's RMBE and needs
> "net/smc: keep an RDMA write inside the peer's RMBE" to bound it. Set
> tx_curs_fin and local_tx_ctrl_fin from the advanced cursors instead of
> adding to them: smc_cdc_tx_handler() can rewrite both while the switch
> runs. The switch is still not serialized against the handler: a
> completion handled inside it is still credited more than once and can
> make the next write hand the peer bytes it has already read.
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Cc: stable@vger.kernel.org # see patch description, needs another patch
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
> v9: tx_curs_fin and local_tx_ctrl_fin are copied from the advanced
> tx_curs_sent and local_tx_ctrl.prod, which change only under send_lock,
> instead of being added to (second point of [1]). The write past the
> peer's RMBE that v8 introduced for a count past the RMBE is bounded in
> 5/6. The cap is tx_curs_prep and not the pre-failover tx_curs_sent: an
> earlier failover may have rewound that one below the peer's cursor.
> 
> rxe, two links (v7.4-rc2 plus d7900fa51642, KASAN), send buffer 64K,
> peer RMBE 16K: one byte and then 4096 confirmed; 12000 and 5000 sent and
> not confirmed, the 5000 in two writes, 287 up to the end of the RMBE and
> 4713; all read by a conforming peer. A hook holds the pending
> completions and hands the first one to smc_cdc_tx_handler() inside
> smc_switch_cursor(), after it has read tx_curs_fin and
> local_tx_ctrl_fin: unpatched and v8 leave local_tx_ctrl_fin at count
> 16713 (the RMBE is 16384 bytes) and tx_curs_fin 12000 bytes past
> tx_curs_prep; v9 leaves tx_curs_fin on tx_curs_prep and
> local_tx_ctrl_fin on prod. Without the hook, v8 ends the same run with
> the cursors v9 leaves.
> 
> The first case of the note under v8's 4/4 (cursor forged one wrap
> ahead at count 64, with 4096 bytes unconfirmed in one run and corked
> in another) gives on v9 what that note reports for v8: the advance
> stops at tx_curs_prep and nothing is written after the switch. v8 and
> unpatched were not rerun for it.
> 
> Not changed: the switch is not serialized against the handler. The
> handler takes send_lock inside the socket spinlock (smc_tx_pending())
> and the switch holds send_lock only, so keeping it out means taking the
> socket spinlock around send_lock in smc_switch_conns(). What remains,
> on unpatched, v8 and v9 alike unless noted:
>   - a completion handled inside the switch is credited to sndbuf_space
>     by the handler and again by the advance: in the run above
>     sndbuf_space is 77536 after the switch, for a 65536-byte send
>     buffer. The old-link completions that follow set tx_curs_fin back
>     and credit 4713 bytes once more: 82249. 3/6 keeps send() inside the
>     buffer, but send() can then overwrite data the peer has not received
>     (by inspection).
>   - a completion between the first two cursor copies of the switch
>     leaves tx_curs_sent behind local_tx_ctrl.prod. The next write starts
>     at tx_curs_sent and lands at prod, that far past its place in the
>     RMBE, so the peer is handed that many bytes a second time. In the
>     first case under 4/6 the peer reads 600 bytes twice on all three. In
>     the fourth case under 5/6, where the peer has read across the end of
>     its RMBE before the resend, unpatched and v8 have the write refused
>     and the connection lost; v9's goes out and the peer gets 600 bytes
>     twice there too.
>   - v9 only: the first case under 4/6 ends with sndbuf_space 1200 bytes
>     over the buffer, against 600 on unpatched and v8. v9 sets
>     tx_curs_fin back to tx_curs_sent, and the next old-link completion,
>     when it is handled before the validation message's, credits those
>     600 once more. Handled after it, all three end 600 over (by
>     inspection).
>   - the completion of the switch's validation message carries
>     tx_curs_sent and steps tx_curs_fin back to it whenever a completion
>     handled before it left tx_curs_fin ahead; across the end of the ring
>     that step is credited as more than a whole ring (the mechanism is in
>     3/6's message). In the fourth case under 5/6 it is credited 124472
>     bytes for a 65536-byte send buffer on every variant, and on v9,
>     where the last write goes out, sndbuf_space ends at 3x the buffer.
>     v9's smc_curs_copy() removes one route to that state, the switch
>     itself leaving tx_curs_fin ahead (by inspection); late old-link
>     completions are still one.
> 
> [1] https://lore.kernel.org/all/179364387382.3131.13471253186660322977@kernel.org/
> ---
>  net/smc/smc_core.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 0edbe6106c1a..b5625f1a8792 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1034,7 +1034,7 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn = &smc->conn;
> -	union smc_host_cursor cons, fin;
> +	union smc_host_cursor cons, fin, prep;
>  	int rc = 0;
>  	int diff;
>  
> @@ -1043,16 +1043,22 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  	/* set prod cursor to old state, enforce tx_rdma_writes() */
>  	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
>  	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
> -
> -	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
> -		/* cons cursor advanced more than fin, and prod was set
> -		 * fin above, so now prod is smaller than cons. Fix that.
> +	smc_curs_copy(&prep, &conn->tx_curs_prep, conn);
> +
> +	if (cons.count < conn->peer_rmbe_size &&
> +	    smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
> +		/* cons cursor advanced more than fin, and prod was set fin
> +		 * above: catch up. cons comes off the wire, so only for a
> +		 * count inside the peer's RMBE and no further than
> +		 * tx_curs_prep. smc_cdc_tx_handler() is not excluded and can
> +		 * rewrite the fin cursors meanwhile: set them, do not add.
>  		 */
> -		diff = smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
> +		diff = min(smc_curs_diff(conn->peer_rmbe_size, &fin, &cons),
> +			   smc_curs_diff(conn->sndbuf_desc->len,
> +					 &conn->tx_curs_sent, &prep));
>  		smc_curs_add(conn->sndbuf_desc->len,
>  			     &conn->tx_curs_sent, diff);
> -		smc_curs_add(conn->sndbuf_desc->len,
> -			     &conn->tx_curs_fin, diff);
> +		smc_curs_copy(&conn->tx_curs_fin, &conn->tx_curs_sent, conn);
>  
>  		smp_mb__before_atomic();
>  		atomic_add(diff, &conn->sndbuf_space);
> @@ -1060,8 +1066,8 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  
>  		smc_curs_add(conn->peer_rmbe_size,
>  			     &conn->local_tx_ctrl.prod, diff);
> -		smc_curs_add(conn->peer_rmbe_size,
> -			     &conn->local_tx_ctrl_fin, diff);
> +		smc_curs_copy(&conn->local_tx_ctrl_fin,
> +			      &conn->local_tx_ctrl.prod, conn);
>  	}
>  	/* recalculate, value is used by tx_rdma_writes() */
>  	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));
> 

Bryam,

This conflicts with the failover cursor switch series (v4) and is
superseded by it. v4 3/8 rewrites the same smc_switch_cursor() hunks
(the `cons, fin` locals, the `local_tx_ctrl.prod = fin` pre-copy, and
the catch-up block), so 6/6 no longer applies on top of v4.

v4 4/8 already caps the catch-up at tx_curs_prep, but on the signed
cursor distance (smc_curs_sdiff()) and smc_curs_advance(), so it also
fixes the u16 wrap rollover this patch leaves to smc_curs_comp().
Please drop 6/6 when the two series meet; 1/6-5/6 still apply cleanly.
