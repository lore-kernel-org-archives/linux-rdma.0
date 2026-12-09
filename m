Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826173;
	b=iTCty9IRSCOkzf1u9v6CCluQS8zFeNF3pcxhigFcDj+W8jMURIIirgj+xgEHEiAQJclc
	 j+LHTvjzzs+wrcZ9WVuFy7c9BZOoEouN8xmhDJwzAmt4CYknx7d6iWZrznFVJxDw8YSt5
	 OVFaC2gQdVLlKRA/jaFKvcozfmt2+JF/tqR6WJOGUXeCsqtT5dI26w2+2wRV2qe9vGMx8
	 1zBQDKYTRBHHZx12PPm37YmtpYCtMsJkWYOeLIfhkD7NRtiKLtXDvOZ7zViuwUA+mPiQv
	 94ZDcCSgylb7UIAWKtKfAOO8aQLEBXkeakDDI8u0GKBPawANCbaXVhbpaQWwK3jEsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KhxGSAdGxGelqghOvxwhu28RTwYPwnV1znaXoZN5pek=;
	b=ghWE7TSeRsD93yQhcM3/Vc89FZmkpVQ35Vki5JwlsbU3pn2EWC2JMmst8silc6+l8lvN
	 rXihWq5XMmy8PPz0AvahcP7+8GMNbKv7oF/U4eQP7wqYINB1AxiXfBvWk2qGjWjS9N+l6
	 vZ8Wc87g1OAWusutVb64FJeFE1XAR7jmWETxNBnD0EEfAf1YyXaMCGPePLJcPd4X9qr5f
	 BZNipPh5FSS1yB6hudVEcaxtjNU53Tjkck7btLZ1dTDBU5ad0LF6HW6FHluyguxbZnQfb
	 /wV8ig2tOzBpjX+BWPqNrXsB6kXWaEWpt9SFmdbyWWs0syr4Clzsz5MsqXfd0pDFbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaGyafj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A1B606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 14:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaGyafj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13BF1F00A06;
	Wed,  9 Dec 2026 14:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826173;
	bh=KhxGSAdGxGelqghOvxwhu28RTwYPwnV1znaXoZN5pek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kaGyafj0L5u5Z8j3WAcaPISETkmWmzQyGHcrO9xify31TX2QEu/dvKcxus6w+RS5b
	 3AOZGXZs7P2jfyNDYXqcvsAr0NzxHLrDzYCGci/lr4YTipZTcn/XUjghTapBsY1JcG
	 MEC7codmU6ecLmQJGGjhugKBFUO/SG/0ZT63bC55AITvvBHdj/DzR0g5vpQeOWuOlF
	 uGozFsHPu4MYLQKomqV5am1L44OxSN5MFiHlGDn/4RN+yYK+5qWxpDULqu9nXdh5FA
	 XfSCCgrxF3ZCPnDmTdU2/89OboIkkaUkcuOVb3+nUC1wa58T/F0XYZaOqTYVHsvabT
	 iLLKSfmuu/Wxg==
Message-ID: <sashiko-outbox-258909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208142225.866279-1-omermetekaya0@gmail.com>
References: <20261208142225.866279-1-omermetekaya0@gmail.com>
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
Date: Wed, 09 Dec 2026 14:22:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] skbuff: READ_ONCE() in skb_peek() breaks locking contract and
  blinds KCSAN
- [Medium] skbuff: READ_ONCE() in skb_peek() adds hot-path barrier to
  __skb_dequeue()
- [Low] skbuff: Fixes trailer incorrectly cites commit d7d16a89350a
--

commit cb503ef66f4b0e50b5f7811587b5db859aade438
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

> skbuff: annotate skb_peek() with READ_ONCE()
>
> skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
> and other queue writers update this field under the queue spinlock using
> WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
> hold the queue lock race with these writers.
>
> This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
> calls skb_queue_tail() on qp->req_pkts while get_req() calls
> skb_peek() on the same queue without locking:
>
>   BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail
>
>   write to 0xffff88810cc353b8 of 8 bytes by task 578 on cpu 0:
>    __skb_insert include/linux/skbuff.h:2325
>    skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
>    rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53
>
>   read to 0xffff88810cc353b8 of 8 bytes by task 65 on cpu 1:
>    skb_peek include/linux/skbuff.h:2179
>    get_req drivers/infiniband/sw/rxe/rxe_resp.c:62
>    rxe_receiver+0x140/0x11a0 drivers/infiniband/sw/rxe/rxe_resp.c:1602
>
> Add READ_ONCE() to skb_peek() to match skb_peek_tail() which already
> uses READ_ONCE() for the same reason.
>
> Fixes: d7d16a89350a ("net: add skb_queue_empty_lockless()")
> Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D96410bbea3c2f06f292f
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

[Severity: Low]
Does this Fixes: tag cite the right commit?  Commit d7d16a89350a ("net:
add skb_queue_empty_lockless()") only added skb_queue_empty_lockless()
and WRITE_ONCE() in the queue mutators; it did not touch skb_peek() or
introduce any unlocked caller.

The unlocked skb_peek() in rxe_resp.c was introduced by 8700e3e7c485
("Soft RoCE driver"), so a fix in rxe_resp.c should cite that commit
instead.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..fb1b987a845eb 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -2195,7 +2195,7 @@ static inline struct sk_buff *skb_unclone_full(stru=
ct sk_buff *skb, gfp_t pri)
>   */
>  static inline struct sk_buff *skb_peek(const struct sk_buff_head *list_)
>  {
> -	struct sk_buff *skb =3D list_->next;
> +	struct sk_buff *skb =3D READ_ONCE(list_->next);
> =20
>  	if (skb =3D=3D (struct sk_buff *)list_)
>  		skb =3D NULL;

[Severity: Medium]
Does adding READ_ONCE() to skb_peek() mask unlocked callers without
making them safe?

skb_peek() requires callers to hold the queue lock or own a private
queue, and locked helpers in skbuff.h intentionally omit READ_ONCE() so
KCSAN catches missing locking.  Adding READ_ONCE() here silences KCSAN
tree-wide for unlocked skb_peek() callers, including concurrent-dequeue
use-after-free bugs, while leaving the rxe_resp.c race unfixed.

skb_queue_tail() acquires list->lock (acquire-only) and publishes
list->next in __skb_insert() with a relaxed WRITE_ONCE() before
spin_unlock_irqrestore() runs its release barrier:

CPU0 (rxe_resp_queue_pkt)         CPU1 (rxe_receiver)
rxe_rcv() initializes skb->cb
skb_queue_tail(&qp->req_pkts)
  spin_lock_irqsave(&list->lock)
  __skb_insert()
    WRITE_ONCE(list->next, newsk)
                                  get_req()
                                    skb =3D skb_peek(&qp->req_pkts)
                                    pkt =3D SKB_TO_PKT(skb)
                                    ... deref pkt  <-- stale skb->cb
  spin_unlock_irqrestore(...)

On weakly-ordered architectures (arm64, powerpc, riscv), prior writes to
skb and skb->cb can be reordered past WRITE_ONCE(), so get_req() can
dereference stale packet data.

Commit f8cc62ca3e66 ("net: add a READ_ONCE() in skb_peek_tail()") is not
an equivalent precedent because sk_wait_data() only compares the
returned pointer for inequality without dereferencing it.

The fix belongs in drivers/infiniband/sw/rxe/rxe_resp.c, by holding
qp->req_pkts.lock around skb_peek() in get_req().

[Severity: Medium]
Does adding READ_ONCE() to skb_peek() regress locked and private-queue
fast paths such as __skb_dequeue()?

__skb_dequeue() calls skb_peek(), so this puts READ_ONCE() into
per-packet loops across the networking stack, including private per-CPU
queues like process_backlog() in net/core/dev.c and locked qdisc paths
like dequeue_skb() in net/sched/sch_generic.c.

On arm64 with CONFIG_LTO, an 8-byte READ_ONCE() compiles to an
ldar/ldapr acquire load with a compiler memory clobber.

On all architectures, the volatile load prevents reusing list_->next
across back-to-back skb_queue_empty()/skb_peek() or
skb_peek()/__skb_dequeue() calls, which is why d7d16a89350a ("net: add
skb_queue_empty_lockless()") added a separate lockless helper instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142225.8662=
79-1-omermetekaya0@gmail.com?part=3D1
