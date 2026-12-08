Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755260;
	b=RE11EsGiWw02CobQ6oxZsceO7+yHa48SaLhDpy4vVtyPvKfep3HsMaqzDSI70j1aNaZI
	 FBAPUxw5VkoIYT3KXqQZpY8wJkbcvxUB7oiOEPHv4y+vSnMeixgaoFoPIz3xG731uvAwQ
	 0Rr35plNWncgKQciBiLbFw4VMstCRRi0Ayu+PO1Z9+paYhOuHnyFu6mSLafUeSH6wKq42
	 4u6OmQ5N8LlFP3e5y2WEQjByvafuBXXm5txJ8afkNRuXbdVACHO3mH//eEKgeBEdz4N0e
	 1HPTozqV/1GMf6i0Fv0aNJhwsMiX07504UpEC4dIPQ0ecGTo3OB4R8O1hiIgtdrlwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755260;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=emp8SN9EuD2mraHqE+td4GWGMKssrwOmByCti4fSZPM=;
	b=ekhfLedUGLtNRvedxY8WuNx7YK1RRVMweTXxYtlzxCE3/kSZynx8lK4ljaqrGYgBS4fs
	 TmjCcJMKEbM0tvoHt0odLYAJMUh+SrjpPVcOUBsg8Mgrm51BahjzjWSyjGyF0sf9JQ8WJ
	 VKD2MP9wFhs/3++C8jCBjJOpFl1YZbVgEE5Jk7DHO0kbfPuq9P5WP55+J9k7waj2G2/1f
	 dEPkRg619sNszz6V6AjFGkOC37nDVphSPg3zJcN7fKlOLsb1jarAEEoUj8ue00QtoEsvn
	 4a3BteLst5/CTzZ6WFFe8+OdiuZzW24Hfju8+4hyyPjCH9ZrCMV7C38zQVMLeY9x5Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QeZZ4lan;
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00858606A330
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 18:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00858606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QeZZ4lan
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z+utLCnH3ovl2EgYtTsDoi968SYkkzQm/QCdKX19NAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796755258; v=1; x=1797360058;
 b=QeZZ4lanXzMCz/LH+1G8fTSE9mJEp3c0lhsZ174duFGCLTEJci8ONtF3ZaOiWNeu2AzyvbmA
 789adKoEyMHE2Vi2XdgChoJa+adS+9rhR05nIQIGAjn83d/+yZ4EQAVqSTdFJYuzuCwZUBlE7rh
 fiqRJKey9Wykgg8gIH5Gu8mA=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a99d761d282be3c9;
	Tue, 08 Dec 2026 18:40:58 +0000
X-Mizu-Trace-ID: a99d761d282be3c9
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2f17ab2-9c8c-4bd7-a3a7-fa8e4869b482@linux.dev>
Date: Tue, 8 Dec 2026 10:40:55 -0800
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
Subject: Re: [PATCH] RDMA/rxe: Fix lost send task wakeup when throttling on
 in-flight skbs
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Zhu Yanjun
 <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>, linux-rdma@vger.kernel.org
References: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/7 21:38, Jiayi Zhang 写道:
> When more than RXE_INFLIGHT_SKBS_PER_QP_HIGH skbs of a QP are in flight,
> rxe_requester() sets qp->need_req_skb and stops. rxe_skb_tx_dtor()
> schedules the send task again once the count drops below
> RXE_INFLIGHT_SKBS_PER_QP_LOW, but only if it sees need_req_skb set.
>
> The requester reads skb_out before it sets the flag. If every in-flight
> skb is freed between the two, each destructor sees need_req_skb == 0
> and does not schedule the send task. The requester then sets the flag
> and stops, and no skb is left whose destructor could wake it:
>
>    rxe_requester()                  rxe_skb_tx_dtor(), for each skb
>    atomic_read(&qp->skb_out) == 65
>                                     atomic_dec_return(&qp->skb_out)
>                                     need_req_skb == 0: no wakeup
>    qp->need_req_skb = 1
>    goto exit
>
> The send queue then waits for something else to run the send task. On
> RC that is the next ACK or response from the peer, an ACK this QP sends
> for an incoming request, or the retransmit timer if the QP has a timeout
> set. On UD and UC it is only the next post_send or a move of the QP to
> the error or SQD state, so a consumer that waits for send completions
> before it posts more work waits forever.
>
> Commit 9cc6290991e6 ("RDMA/rxe: Get rid of pkt resend on err") removed
> a resend path that waited on need_req_skb in the same way, and noted
> that "the skb may be sent to the destructor before the requester can
> set the need_req_skb flag". The throttle in rxe_requester() has the
> same race.
>
> Set the flag, issue a full barrier and read skb_out again. If it is
> still at or above the low mark, the destructor that takes it below sees
> the flag: the smp_mb() after the store pairs with the full ordering of
> atomic_dec_return() before the destructor reads need_req_skb, so either
> the requester sees the lower count or the destructor sees the flag.
> Otherwise the requester keeps sending. need_req_skb becomes an atomic_t
> so that every access to it is marked.
>
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> ---
> Found by KCSAN while running SMC-R between two network namespaces over
> a veth pair, with an rxe device on each end, on 292ac9b693fa: "data-race
> in rxe_requester / rxe_skb_tx_dtor", the write of need_req_skb in
> update_state() against the read in rxe_skb_tx_dtor(). That pair alone is
> harmless, since the requester clears the flag only after it has sent a
> packet and will run again. The lost wakeup is in the skb_out check and
> flag set at the throttle in rxe_requester().
>
> Tested in QEMU on 292ac9b693fa with syzbot's upstream config (KASAN,
> lockdep), with a test-only mdelay(20) between the skb_out check and the
> flag update and a print when the requester stops while none of the QP's
> skbs is in flight. Without this patch, three of four 150-second runs
> reached the throttle and the print came up 2, 1 and 2 times. With the
> patch the requester never stopped with nothing in flight (0 prints in
> the three of four runs that reached the throttle). Traffic kept going in
> both cases; on RC the next ACK or the retransmit timer restarts the send
> task. The lost wakeup was seen only with the delay; with udelay(300) a
> 150-second run showed none. Two more runs with only this patch gave no
> lockdep, KASAN, WARNING or hung task reports. With syzbot's KCSAN config
> the KCSAN report above came up 11 times in a 150-second run without the
> patch and 0 times in a 150-second run with it. The UD and UC case, where
> only the next post_send or a move to the error or SQD state restarts
> the send task, was not tested.
>
> need_req_skb is only set and read after this patch. If int with
> READ_ONCE()/WRITE_ONCE() and smp_store_mb() is preferred over atomic_t,
> that can go into a v2.
>
> AI tools assisted with the analysis, the code and the changelog.
>
>   drivers/infiniband/sw/rxe/rxe_net.c   |    4 ++--
>   drivers/infiniband/sw/rxe/rxe_qp.c    |    1 +
>   drivers/infiniband/sw/rxe/rxe_req.c   |   11 ++++++++---
>   drivers/infiniband/sw/rxe/rxe_verbs.h |    2 +-
>   4 files changed, 12 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
> index c572cda..9265e9b 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -458,8 +458,8 @@ static void rxe_skb_tx_dtor(struct sk_buff *skb)
>   	int skb_out;
>   
>   	skb_out = atomic_dec_return(&qp->skb_out);
> -	if (unlikely(qp->need_req_skb &&
> -		skb_out < RXE_INFLIGHT_SKBS_PER_QP_LOW))
> +	if (unlikely(atomic_read(&qp->need_req_skb) &&
> +		     skb_out < RXE_INFLIGHT_SKBS_PER_QP_LOW))
>   		rxe_sched_task(&qp->send_task);
>   
>   	rxe_put(qp);
> diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
> index fea55bc..db60907 100644
> --- a/drivers/infiniband/sw/rxe/rxe_qp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_qp.c
> @@ -230,6 +230,7 @@ static void rxe_qp_init_misc(struct rxe_dev *rxe, struct rxe_qp *qp,
>   
>   	atomic_set(&qp->ssn, 0);
>   	atomic_set(&qp->skb_out, 0);
> +	atomic_set(&qp->need_req_skb, 0);
>   }
>   
>   static int rxe_init_sq(struct rxe_qp *qp, struct ib_qp_init_attr *init,
> diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
> index 4f353ab..c17b94d 100644
> --- a/drivers/infiniband/sw/rxe/rxe_req.c
> +++ b/drivers/infiniband/sw/rxe/rxe_req.c
> @@ -593,7 +593,7 @@ static void update_state(struct rxe_qp *qp, struct rxe_pkt_info *pkt)
>   		qp->req.wqe_index = queue_next_index(qp->sq.queue,
>   						     qp->req.wqe_index);
>   
> -	qp->need_req_skb = 0;
> +	atomic_set(&qp->need_req_skb, 0);
>   
>   	if (qp->qp_timeout_jiffies && !timer_pending(&qp->retrans_timer))
>   		mod_timer(&qp->retrans_timer,
> @@ -746,8 +746,13 @@ int rxe_requester(struct rxe_qp *qp)
>   	/* Limit the number of inflight SKBs per QP */
>   	if (unlikely(atomic_read(&qp->skb_out) >
>   		     RXE_INFLIGHT_SKBS_PER_QP_HIGH)) {
> -		qp->need_req_skb = 1;
> -		goto exit;
> +		atomic_set(&qp->need_req_skb, 1);
> +		/* Ensure need_req_skb is visible before re-checking skb_out */
> +		smp_mb();
The key part of this fix is the smp_mb() after setting need_req_skb and 
before re-checking skb_out, pairing with the full ordering of 
atomic_dec_return(&qp->skb_out) in rxe_skb_tx_dtor() so the store-load 
ordering prevents the lost wakeup. This function is needed on the 
architecture x86_64 and ARM/64.

Switching need_req_skb to atomic_t looks fine to me as well (and 
READ_ONCE()/WRITE_ONCE() with smp_store_mb() would also work if you 
prefer that).

Since this block is already inside an unlikely() branch, the inner 
likely() isn't really needed, though keeping it is fine too—no need to 
respin just for that.

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

Zhu Yanjun

> +		if (likely(atomic_read(&qp->skb_out) >=
> +			   RXE_INFLIGHT_SKBS_PER_QP_LOW))
> +			goto exit;
> +		atomic_set(&qp->need_req_skb, 0);
>   	}
>   
>   	opcode = next_opcode(qp, wqe, wqe->wr.opcode);
> diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/sw/rxe/rxe_verbs.h
> index 80df376..6b93de3 100644
> --- a/drivers/infiniband/sw/rxe/rxe_verbs.h
> +++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
> @@ -275,7 +275,7 @@ struct rxe_qp {
>   
>   	atomic_t		ssn;
>   	atomic_t		skb_out;
> -	int			need_req_skb;
> +	atomic_t		need_req_skb;
>   
>   	/* Timer for retranmitting packet when ACKs have been lost. RC
>   	 * only. The requester sets it when it is not already

-- 
Best Regards,
Yanjun.Zhu

