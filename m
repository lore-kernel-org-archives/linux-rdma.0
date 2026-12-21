Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839652;
	b=TTttutsSZgZe9GFI45P22FORROeutwDj1LCGuSDY3M9M0Dgv23aUzGfiHnwiNutPMr9i
	 mWmNkBEoX/bsk+3lwTRj7HamboIv8UbS3Ft7VbkoIyJeWWvvxR2UzdrFFS+Gz+xByR8jw
	 yHKn+YBojXV8pafQxXXfPsJTGtXb8Vc6k8DPXKQ0tmc2CvxakPse6SPSJ2ag61DzBh9QG
	 +HQKXJtGmxmC7O3+uxTLPYHYHynd0/a20oTL9s8eye14X125GyCHPh/yZITO5fYSvnPkZ
	 0B3y9O8ZRvFVFvOhOMzjVrbTzM8BvJ/R337EFZbEAiEtyuX5Jgufe45gYtVdZnmfMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OUQ0+s7zED4/xbApiaM4DjfHy+iJS3m9mIgGx9DZgwo=;
	b=A0wNOW+42rsMTlcZ4xq3DD7P1pZfNnub2PlyGQ4NIZnrqu8fcx5oNypnd08mcFKPFM9s
	 RLoBK/umUoYieTSZlWSXSiCCgI5X7rP6YHYIapWuw+1w8i+BBgODwAGsABNirbBvgvNq8
	 /VnS9mg+R7B9Iky8YYf44RLQZfY8d01VPKMAI12yO9I9328Ltad/5ZmPvxg4xO0zglOLY
	 eSLYjmBZ1ZsLgMaMo6tWOYnZZtuAmawBgk3dNVkNI0ZSSx7fEzXq2KyGH5pHxqqOZP5EG
	 b0+hQXV08KxopS048+o+C5DU28GtJ3EHl4OcO3ZywtwAsMaG6z5+teCD8Awt4CBWqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq2r3+8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0978606A68C
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 07:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq2r3+8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145E81F000D9;
	Mon, 21 Dec 2026 07:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839651;
	bh=OUQ0+s7zED4/xbApiaM4DjfHy+iJS3m9mIgGx9DZgwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gq2r3+8U0ZJ4F+9hdxJaz5xkyWjCFngveG/UP+8sVVNWdQ2yaGUDv1suWF0jIyI5r
	 U8X7nrdnbG8Be00tOdafQi+m9R8Je+4PGhNDtYxn8vuNsTUwaPUHQkPwtJE4Fj+Ery
	 zHsut947r+87eFrI6uZW9rU7RxrEnyB87hmrCqLszb8jq0MMx0o4MhJUWaffzpe2AV
	 1PM5yP96hJ/gsEqJqqT+lggvHJxWlm5zdwtwqgG9aEk6wVjX6RPqeGvy7XmDK9xcLB
	 tCNPruKNLvyLcH3ZKG8IZpeWcCfiX2J9lrLKx1Xc81Gkk2Jdo/coB+btYb6/Ro8xd2
	 CJtVKA/rkwjfw==
Date: Mon, 21 Dec 2026 09:54:08 +0200
From: Leon Romanovsky <leon@kernel.org>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/rdmavt: replace orphan smp_mb__before_atomic() with
 smp_mb() in rvt_qp_is_avail()
Message-ID: <20261221075408.GD15982@unreal>
References: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>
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
In-Reply-To: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>

On Mon, Dec 21, 2026 at 05:12:06AM -0000, wangyang wrote:
> Replace `smp_mb__before_atomic()` with `smp_mb()` in `rvt_qp_is_avail()` (`drivers/infiniband/sw/rdmavt/qp.c`) because the subsequent `atomic_read(&qp->s_reserved_used)` is not an atomic RMW.
> 
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/infiniband/sw/rdmavt/qp.c:1914`
> 
> ```c
> {
> 	u32 slast;
> 	u32 avail;
> 	u32 reserved_used;
> 
> 	/* see rvt_qp_wqe_unreserve() */
> 	smp_mb__before_atomic();
> 	if (unlikely(reserved_op)) {
> 		/* see rvt_qp_wqe_unreserve() */
> 		reserved_used = atomic_read(&qp->s_reserved_used);
> 		if (reserved_used >= rdi->dparms.reserved_operations)
> 			return -ENOMEM;
> 		return 0;
> ```
> 
> Analysis:
> LKMM violation in `drivers/infiniband/sw/rdmavt/qp.c:1914` (`smp_mb__before_atomic()` preceding non-RMW `atomic_read`).
> 
> Verification:
> Verified directly against the target source tree; full project build and hardware test were not executed in this environment.
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---

Please read Documentation/process/submitting-patches.rst first, address the issues,
and resubmit the patch with proper description.

Thanks


> diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
> --- a/drivers/infiniband/sw/rdmavt/qp.c
> +++ b/drivers/infiniband/sw/rdmavt/qp.c
> @@ -1911,7 +1911,7 @@
>  	u32 reserved_used;
>  
>  	/* see rvt_qp_wqe_unreserve() */
> -	smp_mb__before_atomic();
> +	smp_mb();
>  	if (unlikely(reserved_op)) {
>  		/* see rvt_qp_wqe_unreserve() */
>  		reserved_used = atomic_read(&qp->s_reserved_used);
> 
> 
