Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362754;
	b=lLqDEzfk1Sl7cTco8OF+BCYYanf85ohY0qETE4eJnYac+UsIoRgBo9UN+IP3B+fgly8w
	 0dnCD6OKtOCqG3i7bjaXIlrqDGX85klsYw4wSCzyLWPIxNcn15rHXTOl1cjUJb6wEDThd
	 3Wgt37acPeC2wFUD8BUvMwlJkrX2kylboDLkfiE3Zwxmu9SskdGL5xme7n2HkW+pI0348
	 dP/WVDLkQo4vinWKffUY9W5E6ICjDRnpUiXqEopfbciYa5Ko+/JB9/Swsrug0X7ovW3n7
	 CUWO0MZsjrYTLUeTVJm4mazKRhsSfYRwBNWRMg3SQVMwOqK+4ouwH2h9R8QQRTcpKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362754;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UCsFmvA0G9jkvrJb0DK3lMNl0weIMjTIqKN84coN1qw=;
	b=C0W6vt7eiDr0n3DY5jdsvEatqFro9C2Qnx/TMhRQOuXIOeyPK51vrfvHMSS3Pq4KwSay
	 l4dImnrqJkbD0dkOkzIuLvnAK4WAI/k4Cn1lHf44LwUsujCdCIUEAtL0krQoMrp9sTWKH
	 mcXoDYy/5chOPSmpRO/PA7T0X2wDEMRcjjmBk8cA0JX76GJQ0xP4JmlQFbIJtoaiwYcb3
	 WPueh0sp6jHxxNyCivZz+PQ6fc+RTp0EQbTAsMolRHyvlcWfW61rVM7IW10pzckRIncXD
	 YEzjl8yrkqnfStzqd8gk0kEgvgdIRCTBG6jE7Cu/ty/CbJ+Sc3EZBUKPRQrPf8AnRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRjw1oi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A465606A33B;
	Tue, 15 Dec 2026 19:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRjw1oi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE48D1F00936;
	Tue, 15 Dec 2026 19:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362753;
	bh=UCsFmvA0G9jkvrJb0DK3lMNl0weIMjTIqKN84coN1qw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mRjw1oi4JdDignxaDzaX1/e9ltf+aCYxIh+uIJEbYY+hZLhwWepDL8Vvl7G2j66gG
	 NwuZGcz3KaLSlunk5nHcXyQE34lT0SwM4yvEI6HDH68iTIaS5bXrFreOlPiLHXE6vj
	 PgWoBOZnWvYZNapl7x0Iw6A8Hf9Bgh1JuaHrrJK+tLGVSll9pDEsNQftli9adbmOYB
	 rm8R+Ko4X2pXyI/VkwT4xpNrycKNkgOqas97Fbrofvk8d0KxX+GGbqs5kEEhmLaSBb
	 9vMdd7JMxJMNYSd24PaooZo8XLAzj6Rmlj85CVhziC76KMdBsNyVnyuMsKpXr1d/7M
	 0jfXPMhemZwZw==
Date: Tue, 15 Dec 2026 21:25:48 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: serialize the request queue peek in
 get_req()
Message-ID: <20261215192548.GF32164@unreal>
References: <20261209083010.315263-1-mjambigi@linux.ibm.com>
 <sashiko-outbox-258321@kernel.org>
 <723b86b6-59c1-4cf6-a40e-5594e9b946a8@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <723b86b6-59c1-4cf6-a40e-5594e9b946a8@linux.ibm.com>

On Wed, Dec 09, 2026 at 02:53:09PM +0530, Mahanta Jambigi wrote:
> 
> 
> On 09/12/26 2:32 pm, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] RDMA/rxe: get_req() adds repeated req_pkts.lock irqsave
> >   acquisitions
> > - [Low] RDMA/rxe: mismatched syzbot extids in Reported-by and Closes
> >   trailers
> > --
> > 
> > commit fb34cfedb6da7220816fd0757a133c43242841b2
> > Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> > 
> >> RDMA/rxe: serialize the request queue peek in get_req()
> >>
> >> rxe_resp_queue_pkt() links request packets with skb_queue_tail() under
> >> qp->req_pkts.lock, while get_req() peeks the same queue with skb_peek()
> >> without the lock. syzbot reported a KCSAN data race on qp->req_pkts.next
> >> between the producer and the consumer:
> >>
> >>     KCSAN: data-race in rxe_receiver / skb_queue_tail
> >>
> >>     write: skb_queue_tail <- rxe_resp_queue_pkt <- rxe_rcv
> >>     read:  skb_peek <- get_req <- rxe_receiver
> >>
> >> Take qp->req_pkts.lock around the peek. The lock serializes the access
> >> and also publishes the skb and its rxe_pkt_info, which are initialized
> >> before the packet is queued.
> >>
> >> The queue lock is the one skb_queue_tail() and skb_dequeue() already
> >> take, so get_req() adds one lock/unlock per request on the receive path.
> >> A lockless load of qp->req_pkts.next would still race with the locked
> >> insert and would need producer-side release publication.
> >>
> >> I reproduced it with a KCSAN kernel on rdma/for-next (based on v7.4-rc2)
> >> and rxe SEND traffic: the unfixed kernel reports the race across roughly
> >> 2.9M messages, while the fixed kernel reports none and unrelated KCSAN
> >> reports still fire.
> >>
> >> Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
> >> Closes: https://syzkaller.appspot.com/bug?extid=6399057c18cbdc3e3605
> >> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> >> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> > 
> > [Severity: Low]
> > Do the Reported-by and Closes trailers refer to two different syzbot
> > reports?  Reported-by has extid 96410bbea3c2f06f292f, while Closes has
> > 6399057c18cbdc3e3605, which could close an unrelated bug or leave the
> > intended one open when this patch is merged.
> 
> The two hashes are different identifiers for the same report. The
> syzbot page for extid 6399057c18cbdc3e3605 gives exactly
> Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com;
> the Reported-by hash is not the extid. No trailer needs to change.
> 
> > 
> >> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
> >> index 1b7f317372259..3b312a9b15639 100644
> >> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> >> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> >> @@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
> >>  				       struct rxe_pkt_info **pkt_p)
> >>  {
> >>  	struct sk_buff *skb;
> >> +	unsigned long flags;
> >>  
> >> +	spin_lock_irqsave(&qp->req_pkts.lock, flags);
> >>  	skb = skb_peek(&qp->req_pkts);
> >> +	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
> >>  	if (!skb)
> >>  		return RESPST_EXIT;
> >>  
> > 
> > [Severity: Medium]
> > Does locking qp->req_pkts.lock in get_req() add more than one
> > lock/unlock per request on the receive path?
> > 
> > For multi-packet RDMA reads, read_reply() sends one MTU chunk and
> > returns RESPST_DONE while leaving the request skb queued.  do_task()
> > then loops back into rxe_receiver() -> get_req(), taking
> > qp->req_pkts.lock with IRQs disabled on every chunk.
> > 
> > Even for single-packet requests, cleanup() still acquires the same lock
> > in skb_dequeue(), and do_task() runs a trailing get_req() to see the
> > empty queue.  Each extra acquisition contends with RX softirq enqueues
> > in rxe_resp_queue_pkt().
> > 
> > Dequeuing the skb once in get_req() via skb_dequeue() (as
> > rxe_completer() does in COMPST_GET_ACK) and caching it in qp->resp
> > until cleanup() or drain_req_pkts() would fix the race with a single
> > lock acquisition per request.
> 
> On the lock frequency: correct, get_req() is called once per MTU chunk
> for a multi-packet read (read_reply() returns RESPST_DONE with the skb
> still queued), and there is also cleanup()'s skb_dequeue() and the
> trailing empty get_req(). The commit message's "one lock/unlock per
> request" should have said "per get_req() call".
> 
> I kept the lock as the minimal fix: it is the queue's own leaf
> spinlock, already taken by skb_queue_tail()/skb_dequeue(), and the
> critical section is a single skb_peek(). Dequeuing once and caching
> the skb in qp->resp would reduce the acquisitions but changes skb
> ownership and the cleanup/drain/replay paths, so it belongs in a
> separate change rather than this race fix.

There is same patch in the ML.
https://lore.kernel.org/all/20261209131052.1265957-1-omermetekaya0@gmail.com/

Thanks

> 
