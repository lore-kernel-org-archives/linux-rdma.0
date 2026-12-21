Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844365;
	b=0MEoTNh8Fweh9QCCzQi+rI2u3Sp4hCBw+oOJJ78+/EUhPnnNYDQ671NVnfV/XSwEq9F+
	 wzyZ6DCAF3AXi4GDGJDDfvY7yyrRBIKfSjnKHcwStXIXdHzGDo9mVXlVHcD0L0JHVOq5B
	 if0/49AJqeWNZOP7RQcFd1Y7//uZPmE8BEeKAdFuoRFEIP7QQvC6BzwX2lgBWT59Li5mE
	 gY4YCGvkWpMadk6hgmMV0H4pzlkCGT0sii4ZxkDGZwjcKmUhN/gJ8KRGLcx+2HcStexgQ
	 OFu6CPEIRyebaszsIbRaNVOi5f+62CSQNzoWP1wqGRQGor08yXldav9ZKsCjlnsMbDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G93KUleqZjxbxmYrEHYOu9l/x4i+L9jnj/mA0vC2jcQ=;
	b=4+qyGrpwF4bGJNmbH75DWaspekdXc2qAa/skjS1n1JoMvlIGKn8IAOgOQQVBj+f+HFSo
	 Po433P1FOkvy2zOpL/knosE42OqUMcD+JycVI1IdDndEC4Bhq+LblU4a1tabDmRO4PEZG
	 HLMXNQUXrh24sY6sAw2XzpgfHZS6tWWgbwI2JxubmsFwEOTMFA9lCDgtVDj1sMwrpxNqM
	 QuO4Fv0Q/Oi1iARCsY5c+TSx1un7Nsjaw9Qj8kEjHcEP5yr/0KXK40pN+JJe3EEjGH4ed
	 Q4H2Qhe3kL3gyGV3bOTbl/qMxUdLtDJRdmY0splQUYoYEjDlZ53aC7R+j8KWotdUgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moQXLLGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06BF606A31A;
	Mon, 21 Dec 2026 09:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moQXLLGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA261F000D9;
	Mon, 21 Dec 2026 09:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844364;
	bh=G93KUleqZjxbxmYrEHYOu9l/x4i+L9jnj/mA0vC2jcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=moQXLLGflIcRP8+DXHMMN9HLiicWK1tctN+x7z7z48BaMZvNppwwk7N46GQgFXDy7
	 vZVwpqubuhZXW4pK5VZSFC+D2iU82NSZnEEuGzbZlFFEJsbrYHD3m7+azuZqxI/Svo
	 iDIV0NFi/mFLKwxRq4tN8XrzmRWOBRQXIJzK8gAI+NQgPoICxZHi/S+uyVOXNxNtGm
	 sYju7xAVp/KBUt6SXjEr6VPr/4SqgLew6GVtakuJjH1C7fd9aZt8U+QTYCGjqu0O4r
	 /lACST0WL5T7Ei3rdlrtAep3MmTVJG5YWIKd7sGzDPdUk+lrtHS8j81cD1gKA/WNZ7
	 fHQSU1zocxNoA==
Date: Mon, 21 Dec 2026 11:12:40 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD
 QPs
Message-ID: <20261221091240.GE15982@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
 <20261217123922.GU32164@unreal>
 <20261221062547.894540-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261221062547.894540-1-zhangjiayi1014@gmail.com>

On Mon, Dec 21, 2026 at 06:25:47AM +0000, Jiayi Zhang wrote:
> On Thu, Dec 17, 2026 at 02:39:22PM +0200, Leon Romanovsky wrote:
> > On Mon, Dec 14, 2026 at 05:06:57PM +0000, Jiayi Zhang wrote:
> > > When an RDMA device is removed, ib_mad_port_close() destroys the MAD
> > > QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
> > > so a receive completion can still be handled in ib_mad_recv_done() at
> > > that point.
> [...]
> > Why is this a MAD-layer fix rather than an RXE fix? RXE was expected to stop all
> > activity at that point.
> 
> rxe does stop new work: rxe_flush_qps() moves the QPs to the error
> state when the netdev goes away. The problem is a receive completion
> that was polled before that. ib_mad_recv_done() handles it in the
> core's CQ work, and at the end it reposts the receive buffer with
> ib_post_recv() on the same QP. ib_mad_port_close() can destroy that QP
> at the same time:
> 
>   CQ work                         ib_mad_port_close()
>   ib_mad_recv_done()
>     (successful completion)
>                                   destroy_mad_qp()   /* frees the QP */
>     ib_mad_post_receive_mads()
>       ib_post_recv()              /* uses the freed QP */
>                                   ib_free_cq()       /* stops the CQ work */
> 
> The flushed completions are not a problem, because ib_mad_recv_done()
> returns early for them.
> 
> This is not specific to rxe. ib_destroy_qp_user() frees the ib_qp in
> the core, so the same handler uses freed memory with any driver. On
> rxe, WARN_ON_ONCE(!qp->valid) in rxe_post_recv() only makes it
> visible. Commit 770b7d96cfff ("IB/mad: Fix use-after-free in ib mad
> completion handling") fixed the same ordering problem for the PD in
> 2019. Its KASAN report, on mlx4, was also in
> ib_mad_post_receive_mads(): CQ work was still running when the PD was
> freed.
> 
> ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
> warns and returns while QPs still use the CQ. So the patch cancels the
> CQ work before the QPs are destroyed. If a helper in cq.c is preferred
> over using cq->work in mad.c, a v2 can add one.

Your AI got it wrong, MAD can't hit these WARN_ON_ONCE() in ib_free_cq().

Thanks

> 
> thanks,
> Jiayi
> 
