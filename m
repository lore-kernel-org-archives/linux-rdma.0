Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398044;
	b=axmKrdh1hcmNKHAS3NaWpnlqBTjDhB2iz/JUprZwnSP3FZpsi0zxjPY8RQlYFdLFoOtn
	 Wl28IeEDMBUJKaB9HA36mlnnnHoHNlael8HnkI7XmfIedm4eqgTzZaikN0gUl/lMCYHOz
	 oxPWlVIprSecJ0LyixHRhwKtzFMXMBi3FV3lNlP0s4XJrTAgjRqd5f/EMh6OgcOlRjIjv
	 FiFEj4Ph1B+ETPCO7ltPG3pqTtlIjUXZNNmnQvgxDyyJQ/g1wuQxLYtBzrVddCWUgS6hP
	 hUZ3iaiVs7koR1/2k2/xJGKWS8sxrGWxgZ9DIXcc+Mv5aH6xdfqMdUThJTdu/8LlHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4ub19Gb+O9cDixj1DdtsL2/Rqbfy+S3wh1no9tKkxkk=;
	b=QO9bOoCD2cIfa4Uah+GaotH2UUlPBee1TmgTWycs1fl6RajRFLIEiHSAEI1dBp9yAI2j
	 UjcVggpy8GEdesVCuU71CgrfszlSIMtyonbc/TXkUV6smk0rs8Hub9up8ZxvSuJNvv6o9
	 lZEdaK/OwT0Kr5OebzpZgi4x8TBudeZDEmvOPIb72/PazC8R7XmGtoOAs677xgsumPl9g
	 CpCchrs8CWNWQ0vzo2+lzM712hpV7/IFkvnK+vwqFNLPd1h9Jxzo05KfeafBmuQF/c/MF
	 v4AFF1lDvjbv0c4aLQQlzZIwHqpniDd4AZyBTOOpMYdDdfyoCQGtBuh05Vql+2+Sv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsC5oMyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0B1606A32E
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 19:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsC5oMyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056EA1F000DE;
	Sun, 27 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398044;
	bh=4ub19Gb+O9cDixj1DdtsL2/Rqbfy+S3wh1no9tKkxkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KsC5oMyzBM2flZRI33gFK65GsUDcIfAzAMwilRpU0VTsC0H94/JyVi7RfLV4KI2XS
	 A6INQrNp2ZEEogigQu4R4iWc6sbP64pi1XFb4PI0rnP7SRRO5ZSsQdcPnG2h3X07jD
	 izX1pLd417gL9KCCmW6fXwz/3VROj7CVdVzLJrJS22a4KRVRZ2Lfh5rIbWrcjarfwk
	 xQi32JdUQmvA/tM7Kmj2drYne1PNYx9h42S5tB1BCWAZZk+1rjx4Nw+TulgGRIC5D0
	 ujBWDw9i79YvDlxLGK3uBMb7xpejB0dmYlCLZR9oT67dPI8wP/8/WTVkx79vzIj96I
	 xv9O4reL9zuqA==
Message-ID: <sashiko-outbox-289761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/rdmavt: fix ABBA spinlock deadlock in
 rvt_ruc_loopback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Gushchin" <roman@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227185040.2868137-1-roman@kernel.org>
References: <20261227185040.2868137-1-roman@kernel.org>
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
Date: Sun, 27 Dec 2026 19:00:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] IB/rdmavt: inaccurate Fixes trailers for rvt_ruc_loopback() lock
  inversion
--

commit 6c618ba47ff524722976d19bfde4f88650ec8045
Author: Roman Gushchin <roman@kernel.org>

> IB/rdmavt: fix ABBA spinlock deadlock in rvt_ruc_loopback()
>
> Every other multi-lock site in drivers/infiniband/sw/rdmavt/qp.c
> (including rvt_qp_mr_clean(), rvt_reset_qp(), rvt_modify_qp(), and
> rvt_destroy_qp()) acquires the QP locks in the canonical order:
>
>   r_lock -> s_hlock -> s_lock
>
> However, rvt_ruc_loopback() acquires sqp->s_lock before sqp->r_lock in
> both its normal completion/flush path (flush_send:) and its error path
> (serr_no_r_lock:).  This creates an ABBA spinlock deadlock when RDMA
> loopback traffic on a QP runs concurrently with MR deregistration
> (rvt_qp_mr_clean()) or QP state transitions (rvt_modify_qp()), as
> confirmed by Lockdep on v7.4-rc5:
>
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
>   WARNING: possible circular locking dependency detected
>   7.4.0-rc5 #1 Not tainted
>   ------------------------------------------------------
>   swapper/0/1 is trying to acquire lock:
>   (&sqp->r_lock){....}-{3:3}, at: rvt_ruc_loopback+0x740/0x920
>
>   but task is already holding lock:
>   (&sqp->s_lock){....}-{3:3}, at: rvt_ruc_loopback+0x180/0x920
>
>   which lock already depends on the new lock.
>
>   the existing dependency chain (in reverse order) is:
>
>   -> #2 (&sqp->s_lock){....}-{3:3}:
>          _raw_spin_lock+0x2b/0x40
>          rvt_qp_mr_clean+0x49/0x1f0
>
>   -> #1 (&sqp->s_hlock){....}-{3:3}:
>          _raw_spin_lock+0x2b/0x40
>          rvt_qp_mr_clean+0x3d/0x1f0
>
>   -> #0 (&sqp->r_lock){....}-{3:3}:
>          check_noncircular+0xb1/0xd0
>          __lock_acquire+0xb95/0xfd0
>          lock_acquire+0xe9/0x200
>          _raw_spin_lock+0x2b/0x40
>          rvt_ruc_loopback+0x740/0x920
>
>   Chain exists of:
>     &sqp->r_lock --> &sqp->s_hlock --> &sqp->s_lock
>
>    Possible unsafe locking scenario:
>
>          CPU0                    CPU1
>          ----                    ----
>     lock(&sqp->s_lock);
>                                  lock(&sqp->s_hlock);
>                                  lock(&sqp->s_lock);
>     lock(&sqp->r_lock);
>
>    *** DEADLOCK ***
>
> Fix both flush_send: and serr_no_r_lock: to acquire sqp->r_lock before
> sqp->s_lock without adding any extra spinlock acquisitions on the
> loopback hot path:
> - At flush_send:, acquire sqp->r_lock then sqp->s_lock, call
>   rvt_send_complete(), and drop sqp->r_lock while keeping sqp->s_lock
>   held for the jump back to again: (on the error-flush entry jump to
>   flush_send:, drop sqp->s_lock first; RVT_S_BUSY keeps the send loop
>   single-threaded).
> - At serr_no_r_lock:, hold sqp->r_lock and sqp->s_lock across both
>   rvt_send_complete() and rvt_error_qp(), dropping the redundant second
>   sqp->r_lock acquire.
>
> Verified under Lockdep on v7.4-rc5 across normal multi-WQE loopback,
> error-state flush, and serr_no_r_lock paths with zero warnings.
>
> Fixes: 15703461533a ("IB/{hfi1, qib, rdmavt}: Move ruc_loopback to rdmavt=
")
> Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
> Signed-off-by: Roman Gushchin <roman@kernel.org>

[Severity: Low]
Should the Fixes tag for 15703461533a ("IB/{hfi1, qib, rdmavt}: Move
ruc_loopback to rdmavt") be replaced with:

  Fixes: 4d809f69695d ("IB/rdmavt: add lock to call to rvt_error_qp to prev=
ent a race condition")

Commit 15703461533a ("IB/{hfi1, qib, rdmavt}: Move ruc_loopback to rdmavt")
never acquired r_lock in rvt_ruc_loopback(), so it did not introduce the
sqp->s_lock -> sqp->r_lock inversion.  The inversion around
rvt_send_complete() came from 22cbc6c2681a ("IB/rdmavt: add missing locks in
rvt_ruc_loopback"), and the one around rvt_error_qp() came from 4d809f69695d
("IB/rdmavt: add lock to call to rvt_error_qp to prevent a race condition").
Updating the tag would give accurate stable backport targeting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227185040.2868=
137-1-roman@kernel.org?part=3D1
