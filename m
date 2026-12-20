Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796001;
	b=mI68sCWvNiuPYZ+XHlLfsOcUs04EYjpokmERIbtQAyerjnvdwzJWIt63GxL+n6/yX2al
	 4BZT6mw5do+HLZWzY/YoBfOcZVD2buXE4/foH3OGXpOBxcRnVy1gAeiciNpPnezPxb7ww
	 TgV3xQutYQOtp89yrkThcYKbPVmz5wxD0AksauhWcDbJHZoEZ3rvaKXm7X5LWodGOwCWR
	 cWkM8bhy5aUzph+xTQuZkMYSO4EW8ThNwM8317zh8hWXfcAZpIz1OMVSYCVlax9stolM9
	 8gKJdtsY0ZhJ8db0D9OKXawNgyBeP8EDnjGGhZJkZR1fDLwczsv0Hmt+rGBUIRi8Rpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TP9UrNNQSAi1kmPLnehlg4HKKJ/Fk+kOXZKHjlvQC4I=;
	b=LkCS5eXrysQ9CNRR5HgzNMqdl35t05j2WkADBtjOTABaE93r9ONj/ZAsp68NhJvMC/O6
	 dw2onM77zTNNo8yX3pxKT5xkaudO7iddcZ7xOZ+SNmEuvC5ZLrQm1AaT0lSMSTQ/MN/HV
	 AL69QGCP3Wa2HP/h/UZ0X03sHld96UWvxaro1qptCXtrkM6sIKRWgg3HX6mNRi2G47taQ
	 UUOLeqVzhjSQxoYIkeZrK95yEi789qS5+9ixG7ge/MltlNsTbTFg8lTDGSb3RDF2gnKM/
	 Ff4d1aEBZ1roh8LMIxx/0ic7ctu7DrdqWgW1L/con9tCgaAXiyyBmNo0pVOtFMD9Lsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSE12njL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AC2606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 19:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSE12njL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06AB31F000DA;
	Sun, 20 Dec 2026 19:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796000;
	bh=TP9UrNNQSAi1kmPLnehlg4HKKJ/Fk+kOXZKHjlvQC4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cSE12njLZ8Ux1XNC9yKj70l66sWrNDXJyUpVPstt1IqV+uPywJE0+y5eJvwICpstX
	 ZaHUxY0tOrs7Lj/acG4ZbD/S2u+HsCqPvXA8tHi7wv6DnFJWZSBzP/UCPPZ/BTQBtq
	 0zHHRwnkrvMjv3d+pCvaGTj9/qjqm7dUpISeP/Xfq9aFZ+c98C5W+MrdvIHQMYi3tM
	 h5/B475HNh+5qMt1fDFEaRxHGI1Wewg7KwwgyVgccCWanHWjxsB+VyXGIS7zo4oeDr
	 BrTHND/rNPEibn0v5r/STTwMBDCmXjEoybEH988bENP0Tj5QixOxe5gPfDZKdiZleA
	 rWq1eD/nnYoug==
Date: Sun, 20 Dec 2026 21:46:30 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()
Message-ID: <20261220194630.GK21659@unreal>
References: <20261219235046.3711200-1-sashal@kernel.org>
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
In-Reply-To: <20261219235046.3711200-1-sashal@kernel.org>

On Sat, Dec 19, 2026 at 06:50:46PM -0500, Sasha Levin wrote:
> rvt_ruc_loopback() takes the sending QP's s_lock and then its r_lock
> around rvt_send_complete() and rvt_error_qp(). rvt_modify_qp(),
> rvt_reset_qp(), rvt_qp_mr_clean() and rvt_rc_timeout() take the same
> two locks in the opposite order. A looped send that completes while
> another thread modifies or destroys the QP, or deregisters an MR of its
> PD, can leave both CPUs spinning with interrupts disabled: a hard
> lockup. On hfi1 this path handles every RC and UC QP whose destination
> is the local port, unless the loopback module parameter is set.
> 
> Take r_lock before s_lock wherever rvt_ruc_loopback() locks the sending
> QP, and keep both held while the send queue is walked and completed, so
> rvt_send_complete() and rvt_error_qp() still run with both locks held.
> 
> Found with slockdep.

What is it? 

> 
> Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
> Fixes: 4d809f69695d ("IB/rdmavt: add lock to call to rvt_error_qp to prevent a race condition")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Based on rdma.git for-next; qp.c is the same in mainline.
> 
> This was reported in 2022 ("[BUG] infiniband: sw: rdmavt: possible ABBA
> deadlocks in rvt_ruc_loopback()") and in 2025 ("[BUG] IB/rdmavt: Potential
> deadlocks in function rvt_ruc_loopback()"). The 2025 fix "IB/rdmavt: Fix
> lock dependency in rvt_send/recv_cq" called a plain swap overkill; it was
> not taken and has not been reposted. The current code already takes
> r_lock around every looped completion, so this adds one r_lock
> acquisition per call and one on the RNR retry path. This change adds no
> helper that drops a lock its caller holds. r_lock is now also held while
> the send queue is scanned and while an error-state batch is flushed, so a
> sender in a pair of loopback QPs sending to each other can now also wait
> for the peer's copy at entry, not only at completion.

I don't know, you are adding extra lock to the module which is not very
actively used.

Thanks

> 
> The hfi2 series posted for for-next (v5) also sends RC and UC traffic to
> the local port through rvt_ruc_loopback(), and its TODO folds rdmavt into
> hfi2 only after hfi2 is accepted, so hfi1 and hfi2 both need this until
> then.
> 
>  drivers/infiniband/sw/rdmavt/qp.c | 27 ++++++++++++++-------------
>  1 file changed, 14 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
> index 3602b9ff2196a..ba2c496db7bf6 100644
> --- a/drivers/infiniband/sw/rdmavt/qp.c
> +++ b/drivers/infiniband/sw/rdmavt/qp.c
> @@ -2922,7 +2922,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  	qp = rvt_lookup_qpn(ib_to_rvt(sqp->ibqp.device), rvp,
>  			    sqp->remote_qpn);
>  
> -	spin_lock_irqsave(&sqp->s_lock, flags);
> +	spin_lock_irqsave(&sqp->r_lock, flags);
> +	spin_lock(&sqp->s_lock);
>  
>  	/* Return if we are already busy processing a work request. */
>  	if ((sqp->s_flags & (RVT_S_BUSY | RVT_S_ANY_WAIT)) ||
> @@ -2954,7 +2955,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  		if (++sqp->s_cur >= sqp->s_size)
>  			sqp->s_cur = 0;
>  	}
> -	spin_unlock_irqrestore(&sqp->s_lock, flags);
> +	spin_unlock(&sqp->s_lock);
> +	spin_unlock_irqrestore(&sqp->r_lock, flags);
>  
>  	if (!qp) {
>  		send_status = loopback_qp_drop(rvp, sqp);
> @@ -3123,13 +3125,12 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  
>  send_comp:
>  	spin_unlock_irqrestore(&qp->r_lock, flags);
> -	spin_lock_irqsave(&sqp->s_lock, flags);
> +	spin_lock_irqsave(&sqp->r_lock, flags);
> +	spin_lock(&sqp->s_lock);
>  	rvp->n_loop_pkts++;
>  flush_send:
>  	sqp->s_rnr_retry = sqp->s_rnr_retry_cnt;
> -	spin_lock(&sqp->r_lock);
>  	rvt_send_complete(sqp, wqe, send_status);
> -	spin_unlock(&sqp->r_lock);
>  	if (local_ops) {
>  		atomic_dec(&sqp->local_ops_pending);
>  		local_ops = 0;
> @@ -3152,7 +3153,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  	if (sqp->s_rnr_retry_cnt < 7)
>  		sqp->s_rnr_retry--;
>  	spin_unlock_irqrestore(&qp->r_lock, flags);
> -	spin_lock_irqsave(&sqp->s_lock, flags);
> +	spin_lock_irqsave(&sqp->r_lock, flags);
> +	spin_lock(&sqp->s_lock);
>  	if (!(ib_rvt_state_ops[sqp->state] & RVT_PROCESS_RECV_OK))
>  		goto clr_busy;
>  	rvt_add_rnr_timer(sqp, qp->r_min_rnr_timer <<
> @@ -3182,19 +3184,17 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  serr:
>  	spin_unlock_irqrestore(&qp->r_lock, flags);
>  serr_no_r_lock:
> -	spin_lock_irqsave(&sqp->s_lock, flags);
> -	spin_lock(&sqp->r_lock);
> +	spin_lock_irqsave(&sqp->r_lock, flags);
> +	spin_lock(&sqp->s_lock);
>  	rvt_send_complete(sqp, wqe, send_status);
> -	spin_unlock(&sqp->r_lock);
>  	if (sqp->ibqp.qp_type == IB_QPT_RC) {
>  		int lastwqe;
>  
> -		spin_lock(&sqp->r_lock);
>  		lastwqe = rvt_error_qp(sqp, IB_WC_WR_FLUSH_ERR);
> -		spin_unlock(&sqp->r_lock);
>  
>  		sqp->s_flags &= ~RVT_S_BUSY;
> -		spin_unlock_irqrestore(&sqp->s_lock, flags);
> +		spin_unlock(&sqp->s_lock);
> +		spin_unlock_irqrestore(&sqp->r_lock, flags);
>  		if (lastwqe) {
>  			struct ib_event ev;
>  
> @@ -3208,7 +3208,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  clr_busy:
>  	sqp->s_flags &= ~RVT_S_BUSY;
>  unlock:
> -	spin_unlock_irqrestore(&sqp->s_lock, flags);
> +	spin_unlock(&sqp->s_lock);
> +	spin_unlock_irqrestore(&sqp->r_lock, flags);
>  done:
>  	rcu_read_unlock();
>  }
> -- 
> 2.53.0
> 
