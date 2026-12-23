Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015127;
	b=hurlnIaC3cZtmDr6KF74lB019cXB4B9lK9XK/bhxQBXNeRvJfrs73ri2mF5bvrmY/X29
	 hurb2kYimyVb79MgSEYdc1OhPI+phghyjMxC5766btL25Ommj02fHt92s2JnkYNYZENgX
	 kScFokY1LviDn6zQ4AzBRXwZAQ2yhMj4hmaEA5edlzHt9KXPVuVZZ3VluxLOlgrT796NQ
	 9la/8p+KBSbo1vhDEOV7z//D8Dlds1h85+lKbzbgsDhKQ4tUdIysKKJ4gJRT8ubj9ur4I
	 42SJno1khcfGihZtqtCwki3etxSG84Vg/nPG6ts+j+QXBimplakmGbJDxtyhHH3W75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015127;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6erbLlYrx4fA+L/fJ7+3tkp0JkX7Lk9Ki6UjO4kAoIo=;
	b=LATPWMfVwzElrTikgRkyCo/ThbR1m+rqf8FN6IfRISYUC06zMaCVnc7C5ZmED0+XAKQ9
	 SWBmGlJUgc41jpxKua9+C2G5BymwWlBEk9B6abc/y6mLGlV+swhREvyCvS7mmmACHBwD9
	 NH/dd95spW5wFLcDU9KsUTfhSuWrOHzkkgCZnrt5EM6mn2Ro9oETtYHU3P6nWfMlUB8/x
	 c6+6+CEy9IfHo4o2WQgwNWTYxxih/8pykglGbeXxdAlHmWp+D8jFmt1hoUP7BKlpbBwfA
	 +Sc1bwcsI0SIZZ831q7s4C1Jau/vqBkaIuYncfG5jK4bTWlZChcKzj1Z26HHKj3EWQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDRRtbTz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83979606A31A;
	Wed, 23 Dec 2026 08:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDRRtbTz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A20A1F000D9;
	Wed, 23 Dec 2026 08:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015127;
	bh=6erbLlYrx4fA+L/fJ7+3tkp0JkX7Lk9Ki6UjO4kAoIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JDRRtbTz0anzEoUG/bRcmgZ0oKk/95LHXxvlm8veI05oSv/QWbbQ771G6xxp0UeYD
	 MN5pkgcxWzT4aa06glHsWpashNTGOE1p5jirhe5RtMXJFjVsj09N09c1go0vkSS2SO
	 CdmNWOGL9Y2IP+0Bpd5JH0F3l92hX/7hpq/PUUGTwicwiDMB1IkZbIqzwgPfcD0lIU
	 J4RQRltyprZICZ+l8OAyoUOpSc4ZLyX2JLs2mkLAoL4MWWeUv1pJcpP4dCfYkvAxpD
	 hKYH8OASSyn6fkAKZtbtPcdZhZQmTHZDMsQojf+khs+ESd4xD1mbW8pqDBceSRCMmh
	 P2DuGU1LZnzMg==
Date: Wed, 23 Dec 2026 10:38:43 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD
 QPs
Message-ID: <20261223083843.GC119829@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
 <20261217123922.GU32164@unreal>
 <20261221062547.894540-1-zhangjiayi1014@gmail.com>
 <20261221091240.GE15982@unreal>
 <20261222091311.3184508-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261222091311.3184508-1-zhangjiayi1014@gmail.com>

On Tue, Dec 22, 2026 at 09:13:11AM +0000, Jiayi Zhang wrote:
> On Mon, Dec 21, 2026 at 11:12:40AM +0200, Leon Romanovsky wrote:
> > On Mon, Dec 21, 2026 at 06:25:47AM +0000, Jiayi Zhang wrote:
> [...]
> > > ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
> > > warns and returns while QPs still use the CQ. So the patch cancels the
> > > CQ work before the QPs are destroyed. If a helper in cq.c is preferred
> > > over using cq->work in mad.c, a v2 can add one.
> >
> > Your AI got it wrong, MAD can't hit these WARN_ON_ONCE() in ib_free_cq().
> 
> With the current code it can't, because the QPs are destroyed before
> ib_free_cq() is called. That sentence was about a different fix: calling
> ib_free_cq() before destroy_mad_qp(), so that it stops the CQ work
> first. Sorry, that was not clear.
> 
> As a test, ib_free_cq() was moved before destroy_mad_qp() in 7.4-rc6.
> Deleting an rxe device then hits the usecnt check, because the MAD QP
> still uses the CQ, and ib_free_cq() returns before it stops the work:
> 
>   atomic_read(&cq->usecnt)
>   WARNING: drivers/infiniband/core/cq.c:325 at ib_free_cq
>    ib_mad_port_close
>    ib_mad_remove_device
>    remove_client_context
> 
> That is why the patch leaves ib_free_cq() where it is and calls
> cancel_work_sync() in ib_mad_port_close(). Is that fine, or should v2
> add a helper for it in cq.c?

I want a patch that fixes the existing issue, along with a description.
Do not use hacks or AI-generated synthetic tests that corrupt the code
to support the claim.

Thanks

> 
> Thanks,
> Jiayi
