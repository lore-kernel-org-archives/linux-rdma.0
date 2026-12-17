Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511166;
	b=E/CHEmwPH64qtIXNKXaUIkcjUpW5G5AijqKhho2sVT8joQ4CxKU921i8EFKk121ETe0N
	 7F9U5AnQMp8/3dR/U+Qxj41L/rupCnZLyoiTfJOUQxPkRRMd2iFuwhXutqVdoUPUzdsH+
	 8HicC/S3ELXGVFc7KTKUREpyc/ehvuiFCZnTigo2ngQ0i4Si3UxVbokm4ufOxOrM5hrfL
	 /vO0bd1AIFyjhReN67nFCJpe7rkLfHNLfVe0gSEOnyezKQw2rxSEvbutAt2tqLk7YFNAB
	 El38GXhptWWpydHiCZbtJLiM5j7Lsgxu6fX7DvhV3sivqwuPwCD0cX3qDse9LeG7VEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JMQS8oTVgVbabWiFc3saxFYlGgD1nEWN9sc1l/FDPaM=;
	b=BnRCXm93OgqplxAsB+MyzGvSIJUpsLvheUvSJFTeKkthd8t3gcMzVYIGEWtKr7y/1DP4
	 j83MN3A+V4TaG3oXdONtNpQIoB1o2jHKYAoNuyc50ZoyAhmJoYmF+xPqbu3gHax1DV0ab
	 wzxZ6HJnj0V4A+ZYHvk1mSeP7iyp9i57maShx20VsFExL2wRmHPfjhe23Z2n/WBcgLiv0
	 5qfF6SC/G4aQq5umcIC/MuOI4wmNt7xjT4Sf+7v+0w1VZc52h+HdN99lQ6PMsr65W5U58
	 zPOcT1iapMo9fcf3sL/l6U/LN5hmccHpsKQ/HR1k4lzilYNJpFowBtR4FeOXTKF39hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/0OV1Yx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBF7606A31D;
	Thu, 17 Dec 2026 12:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/0OV1Yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B615F1F00936;
	Thu, 17 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511166;
	bh=JMQS8oTVgVbabWiFc3saxFYlGgD1nEWN9sc1l/FDPaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y/0OV1Yxf+2iaYzqpJmowKOb5KL46wXZyR/LPd/8FEAy0A1GTMQkie5RnvDxCpyfD
	 Tn4us2zoOCVbVPwtc4YbP601zzJKXsHWl2Ts6I16hNlFMMaXu6TjN5XWwEA24BYWQU
	 icr0qZ5x0YZk7V4S77svbi9FL8PDmlGDH/zoj7E2ZmG9MtnpcxoBr6UoajWlGjOnSp
	 /0YyKFTcHHgcxvU8SVvRTPKcs/CRSZuIVVGqWMd9zCkDYtXFyeVlRh8+yiBEaUrzJq
	 OHIKef6LLNe0jTeOuNBBUAnqG8IyfXibsa8LAr9UWDuA9db0iI3xxdGiiZpkApkFSP
	 kNez1VDhGxMMg==
Date: Thu, 17 Dec 2026 14:39:22 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD
 QPs
Message-ID: <20261217123922.GU32164@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261214170657.977974-1-zhangjiayi1014@gmail.com>

On Mon, Dec 14, 2026 at 05:06:57PM +0000, Jiayi Zhang wrote:
> When an RDMA device is removed, ib_mad_port_close() destroys the MAD
> QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
> so a receive completion can still be handled in ib_mad_recv_done() at
> that point. That function ends by posting the receive buffer again on
> the QP, which has just been destroyed. On rxe this triggers the
> WARN_ON_ONCE(!qp->valid) in rxe_post_recv():
> 
>   WARNING: drivers/infiniband/sw/rxe/rxe_verbs.c:1021 at rxe_post_recv+0x1fd/0x4d0
>   Call Trace:
>    ib_post_recv include/rdma/ib_verbs.h:4161 [inline]
>    ib_mad_post_receive_mads+0x6ab/0xdb0 drivers/infiniband/core/mad.c:3013
>    ib_mad_recv_done+0x2c90/0x3e60 drivers/infiniband/core/mad.c:2433
>    __ib_process_cq+0x21d/0x5a0 drivers/infiniband/core/cq.c:110
>    ib_cq_poll_work+0x51/0x150 drivers/infiniband/core/cq.c:183
>    process_one_work kernel/workqueue.c:3507 [inline]
> 
> If the QP has already been freed, the post is a use-after-free. KASAN
> reports it on rxe when a delay is added in ib_mad_recv_done().
> 
> The race comes from commit d53e11fdf053 ("IB/mad: use CQ abstraction").
> Before it, completions were handled on port_priv->wq, which is
> destroyed before the QPs. That change also added a port_list check at
> the start of the completion handlers, but the check only stops
> handlers that start after the port is removed from the list. A handler
> that has already passed it is not waited for.

Why is this a MAD-layer fix rather than an RXE fix? RXE was expected to stop all
activity at that point.

Thanks
