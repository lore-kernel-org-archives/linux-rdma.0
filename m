Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806945;
	b=Ht2IFLeXBVDiLGH1cE7gwxoV6ebpby7ENuVHQAJEUym65jX7Yo+wvXifXaPe6UH+k9uS
	 UxiprCIm/mhXxz+O4Qa8xC/bdszO8Nw/OLemADqF0Q2AuJ1e01X8yVZvED9QKoUfxHd1g
	 THqsbN55Q0V1NO27qM+Y/vv0oVyC8DxYv6+ces6k9+E+paWWwU+dvvIWUrMWRa/ceY60G
	 PtS1T295HWhtIyzVASmN8qquSEgyGANq2ue2pR0dfcMprXYPRyaaGJGuyp5rYsDwMb65h
	 wX0FMlZ5bM332xZEwKqVHbM5B+wtZSMGmwc0rQAVYx4cst5vonQ5EuE6F7WeqSLu70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p9KsbRz+QleZ3EajfQwvDtf/dGRSabMq1QruxyF/3OM=;
	b=20tKEMX6MZLRVw6FudKdMdnSdxr6CrVJ/m5rf4BXvIBjdvCNL7fFdwQjfDhoQnAM+R4m
	 u+ueo9M5D4e+p9T1pmwn+lQfp3w197eYKPs5CbSv4bXMzkUZjrJvyayhFnmZ3qujnClob
	 4zkGRH+fXj3GoGabfDDSCXO0To+53MU3JW3vxmVG9HR9l69XApFo6qC7GmyMrgltVF4x0
	 IeZ7DtBad/mg961khyzzmaMTs1s4L6+/GcC34eyjB+mfEcTqYeBHmL/YYBydWvb27AnKC
	 yr0O+Hv0xtmAFn1dMd9LsT+XBxDUtqXNqisWEwUiILeFyVuFc/Tg0ieHTx4QxOVcW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iskpb7em;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74098606A685
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 09:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iskpb7em
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0581F00A10;
	Wed,  9 Dec 2026 09:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806945;
	bh=p9KsbRz+QleZ3EajfQwvDtf/dGRSabMq1QruxyF/3OM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Iskpb7emp5weSmiqkiVAMXo2YLp/mqKrkeNGd40P+lk4cPahVDSeTLwY2Y/K9daxt
	 pHmojRyjI7u9SUGZPmwojgzurjyxGZYeMx6G6ygCcDmrSqkRxHQXabTbEjXoiwNp4n
	 Kk1KAwlpuWolUEUB061nK1arNU5sum7Wiio9IkMGMpK4Nlx6QymcY9Ig/raU2TZSHf
	 oHv+FPWrSDC00aURXk28bYMDfwIVXa+ecOkt5AWZQbaSlL0n2od71647eo7Zzb8aKE
	 dgD9ZhEq3HRcqKEhNVz8AR64csYPaIXA8SRtwuoryrPgR52OlKOZjAJE5lvh43AVVw
	 QxRCmnZpJemRQ==
Message-ID: <sashiko-outbox-258321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: serialize the request queue peek in
 get_req()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261209083010.315263-1-mjambigi@linux.ibm.com>
References: <20261209083010.315263-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:02:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/rxe: get_req() adds repeated req_pkts.lock irqsave
  acquisitions
- [Low] RDMA/rxe: mismatched syzbot extids in Reported-by and Closes
  trailers
--

commit fb34cfedb6da7220816fd0757a133c43242841b2
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

> RDMA/rxe: serialize the request queue peek in get_req()
>
> rxe_resp_queue_pkt() links request packets with skb_queue_tail() under
> qp->req_pkts.lock, while get_req() peeks the same queue with skb_peek()
> without the lock. syzbot reported a KCSAN data race on qp->req_pkts.next
> between the producer and the consumer:
>
>     KCSAN: data-race in rxe_receiver / skb_queue_tail
>
>     write: skb_queue_tail <- rxe_resp_queue_pkt <- rxe_rcv
>     read:  skb_peek <- get_req <- rxe_receiver
>
> Take qp->req_pkts.lock around the peek. The lock serializes the access
> and also publishes the skb and its rxe_pkt_info, which are initialized
> before the packet is queued.
>
> The queue lock is the one skb_queue_tail() and skb_dequeue() already
> take, so get_req() adds one lock/unlock per request on the receive path.
> A lockless load of qp->req_pkts.next would still race with the locked
> insert and would need producer-side release publication.
>
> I reproduced it with a KCSAN kernel on rdma/for-next (based on v7.4-rc2)
> and rxe SEND traffic: the unfixed kernel reports the race across roughly
> 2.9M messages, while the fixed kernel reports none and unrelated KCSAN
> reports still fire.
>
> Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D6399057c18cbdc3e3605
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

[Severity: Low]
Do the Reported-by and Closes trailers refer to two different syzbot
reports?  Reported-by has extid 96410bbea3c2f06f292f, while Closes has
6399057c18cbdc3e3605, which could close an unrelated bug or leave the
intended one open when this patch is merged.

> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw=
/rxe/rxe_resp.c
> index 1b7f317372259..3b312a9b15639 100644
> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> @@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *=
qp,
>  				       struct rxe_pkt_info **pkt_p)
>  {
>  	struct sk_buff *skb;
> +	unsigned long flags;
> =20
> +	spin_lock_irqsave(&qp->req_pkts.lock, flags);
>  	skb =3D skb_peek(&qp->req_pkts);
> +	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
>  	if (!skb)
>  		return RESPST_EXIT;
> =20

[Severity: Medium]
Does locking qp->req_pkts.lock in get_req() add more than one
lock/unlock per request on the receive path?

For multi-packet RDMA reads, read_reply() sends one MTU chunk and
returns RESPST_DONE while leaving the request skb queued.  do_task()
then loops back into rxe_receiver() -> get_req(), taking
qp->req_pkts.lock with IRQs disabled on every chunk.

Even for single-packet requests, cleanup() still acquires the same lock
in skb_dequeue(), and do_task() runs a trailing get_req() to see the
empty queue.  Each extra acquisition contends with RX softirq enqueues
in rxe_resp_queue_pkt().

Dequeuing the skb once in get_req() via skb_dequeue() (as
rxe_completer() does in COMPST_GET_ACK) and caching it in qp->resp
until cleanup() or drain_req_pkts() would fix the race with a single
lock acquisition per request.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209083010.3152=
63-1-mjambigi@linux.ibm.com?part=3D1
