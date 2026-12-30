Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617829;
	b=LJxYOSN+ZbN5vLNz0T6zxqUK8EqagYUJekFNhoJLPZnkXK+LTVPgENAuf4B6PvupxhZS
	 PQrgSCWRokvppTTT4rW+UJftYbK97DRtVVdwTZROebHQl5Jl6b7clPHhwY7T5Qkkr4WVj
	 0zf/6yeqm/pdV1jn1YmEOP1ezW/yveAiGLb9AxkynWKUwyOmAjk7UTCP/N+Sse0i3Qa/t
	 TRHCNEyMFPkzai3qr7X/Hz1rljupb3+tqBvxH1/noM9zO6blzF5DpKcIjgDvlaOAExW/I
	 amjzFkjiiKE+5jWsn8T9zRszCbVhf7CkSPkdMtBwuOVHO8u05ihZjReKFuyZl48+Q3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LL/Cr4ScuMU3IL5M5jjJCYfQ8oi5x2SNJKvrVH6nvNc=;
	b=cXM2NohuRkhsTdngYixIzrsvZhp49TRYsZsoitn3WyCv9DYfBxaxoKA464h3gT5VFrhJ
	 J8n/dNyuu7KhR61ebhRxqecgKdG6U7NrnnsIen/Jy4ij2JxJjU8ToJiQU8iBRr2DvPThT
	 TBhLXMWLw7LlOwKFSaCaSTTn8zY+vgYSuCFSKJ4KB/kJ5v6wYW3KGcZxve/s6N6HyEXUQ
	 ZA0/tFnTOTTnzDHPbmyghYdBro72ZQ+hnvEEyUbyuNm2BIpuRbkRyCyglq4kIChVKecMs
	 pGhej6endaZyw+ZylfMoA8cqWq/GDQyD38hvnHaCf375vY3vG22p/pip30qDqGU9/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTKwzptO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE0B606A683
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 08:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTKwzptO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A431F000D9;
	Wed, 30 Dec 2026 08:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617828;
	bh=LL/Cr4ScuMU3IL5M5jjJCYfQ8oi5x2SNJKvrVH6nvNc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mTKwzptO2wMT8GKV4fgfGurlN2NQYO4jThT0HsO4t2e0OJ58S9q9EVIxtEWI55pMf
	 ke66kxAYiZ6+QGXuwZDWxU009iQ6zrOmGgxbI+1Hbe/f25t6/4EY07yMJfMcSWdJGM
	 Fd4IkYDoifgBjYoc3WkDFN6qD2Od8No2UNgx0Clpb5ZAy4aFWFtEkic9YrFQJt9GQP
	 WTQzHQj2nYayb8ndXALafqtP/KVwoxE4MaBjbSFeAltA0dTWpEL7U5+uaIUeO4TP+J
	 lVSOuVvSAel6wMCMJ2xdRbE/rv8gs3luGvDugrj1IGeaue88vTduW7K+t5GgudHeHZ
	 fiQ8lTXAK8uVg==
Date: Wed, 30 Dec 2026 10:03:44 +0200
From: Leon Romanovsky <leon@kernel.org>
To: GeunSoo Son <soovwv@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/cma: Fix a use-after-free in
 cma_ib_req_handler()
Message-ID: <20261230080344.GE20225@unreal>
References: <20261227040310.891478-1-soovwv@gmail.com>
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
In-Reply-To: <20261227040310.891478-1-soovwv@gmail.com>

On Sun, Dec 27, 2026 at 01:03:10PM +0900, GeunSoo Son wrote:
> cma_ib_req_handler() can use an rdma_cm_id that is already freed.
> 
> cma_ib_id_from_event() finds the rdma_cm_id for a connection request under
> the global lock, but returns it without a reference. The handler uses it
> after the lock is dropped. This is safe only if destroying the rdma_cm_id
> waits for the handler. In two cases it does not wait:
> 
> - It is a listener that shares its IB CM ID. Listeners on the same device,
>   port space and port number share one, for example when they listen on
>   different addresses. When one of them is destroyed, ib_destroy_cm_id()
>   only lowers the share count and returns.
> 
> - It is bound to the port but not listening. The lookup can return it too,
>   and it has no IB CM ID. Such a request is still rejected; this patch
>   only fixes the lifetime.
> 
> rdma_destroy_id() can then free it while the handler still uses it:
> 
>   BUG: KASAN: slab-use-after-free in cma_ib_req_handler+0xf3f/0x1f48
>   Read of size 4 at addr ffff8881055201d4 by task kworker/1:0/25
>   Workqueue: ib_cm cm_work_handler
>   Call Trace:
>    cma_ib_req_handler+0xf3f/0x1f48
>    cm_process_work+0x39/0x136
>    cm_work_handler+0x3516/0x8235

Please include the full stack dump in the commit message and resend.

Thanks
