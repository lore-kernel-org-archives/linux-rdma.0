Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915921;
	b=IOf6oW4O+gBGx+Xg36yd+VgIXUc+PuPdBzUEnPcZqNHPJsjbFFacvQNdy/sFQzcgYuOI
	 lITxbBel0qQZNJJHXnihAPio2bXcwRra1k3I/YnO42bSLc/sZF2Kdxs5R83iq2nfK6Dff
	 RDbJL4M3HHku0PiTdY2emxXDN+/GKPyntWRnUOiQQ22tFIBf4uoZ7zvbctORJWpralUv7
	 62L1AqNct5aZFiWADWLKMDKbKx0EzDUBIKyfiYMJrciIaY/sxjtqeUahCnk+6fs8rtSWU
	 F/qWk6QRswfwIoPX6qyxCz6CiB+H1eDoA6JGRIq2FCACD3pkL6XzNAhdtXANTunBCvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1uoYpiS4uh1ZFLFamtgIfvRck+n+0zBoKx1wJNNAUac=;
	b=VCWUgAnyFmyfkuqvJMUj28UUFR1r6eUhmhjDqKs8nh8b8xoHslLeFpP2llBz+W+dwKIg
	 SVR5UMEqYC0/jzfTdJ80RE9gSiKF7G+30kDficKs3qnggvbxufmwfrl/MWazaK2x8Cvi1
	 rrsf7Eh63nJEAlbo1i60IN60XpcYfVzXGdV9GsrKvWM2hgaH8ymdCl7DSiD+uom2K4fTz
	 gRTwDSZLBvPlGk+rU1aNRWH9YJJosrTIjtqgmegAZW0wlFdBiq8PWZoyschkNp0ZHy21x
	 wSBiOLE8OcolOc0g4JGi/ejc870vWzAdrYMT+vPHWK+jKR61A8QRB9lhe/mUycVF2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGjTucIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97194606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 05:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGjTucIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB3C1F000D9;
	Tue, 22 Dec 2026 05:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915921;
	bh=1uoYpiS4uh1ZFLFamtgIfvRck+n+0zBoKx1wJNNAUac=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TGjTucIuIUmH1MV95lvL0TVLCA8zxGLs6nYm50TxWJ/MH4NoKHQ11joFEPebsHApF
	 Cjel8qykPxkT6eWTOJmA6+3qLL8OSBDhA2++ghgcPFXiJWoyES9IWExGfzjHp5AOZR
	 XFenGP06f9t3YuHso+1i18r3YPTrRQk5MTviEvUeNw5DGfb88jYWLrRsspUPtvK90e
	 6LpP5bDSxXtnIifiklYIa19HspOIP1pRnurWw2Gvb8XhUbXzHeqF8C2wO+SSkQrhwT
	 uV3zUEgfttnyygyNQ0wc8oy2QPhJ55uC0fPFvcWbqyMGy0yrT1iUek+robylCDNPyC
	 /JpnW5zKe9C9Q==
Message-ID: <sashiko-outbox-283781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb__after_atomic() before
 waitqueue_active() in ib_frmr.c
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, linux-rdma@vger.kernel.org
In-Reply-To: <179782946959.3834726.17763956132490940743@otcaix.iscas.ac.cn>
References: <179782946959.3834726.17763956132490940743@otcaix.iscas.ac.cn>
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
Date: Tue, 22 Dec 2026 05:05:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net/rds: extra barrier in rds_transition_frwr_state() vs
  atomic_dec_and_test()
- [Low] net/rds: commit message mischaracterizes atomic_dec() as
  release-only clear
- [Low] net/rds: missing Fixes trailer for rds_transition_frwr_state()
  bug fix
--

commit 16bfd04a1d31a0c9e4ef06f0ea101d7f3146d1e5
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> RDS: IB: add smp_mb__after_atomic() before waitqueue_active() in ib_frmr.c
>
> Insert `smp_mb__after_atomic()` between `atomic_dec(&ibmr->ic->i_fastreg_=
inuse_count)` and `waitqueue_active(&rds_ib_ring_empty_wait)` in `rds_trans=
ition_frwr_state()` (`net/rds/ib_frmr.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `net/rds/ib_frmr.c:48`
>
> ```c
>             old_state =3D=3D FRMR_IS_INUSE) {
>                 /* enforce order of ibmr->u.frmr.fr_state update
>                  * before decrementing i_fastreg_inuse_count
>                  */
>                 smp_mb__before_atomic();
>                 atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
>                 if (waitqueue_active(&rds_ib_ring_empty_wait))
>                         wake_up(&rds_ib_ring_empty_wait);
>         }
> }
>
> static struct rds_ib_mr *rds_ib_alloc_frmr(struct rds_ib_device *rds_ibde=
v,
>                                            int npages)
> ```
>
> Analysis:
> missed-wakeup defect in `net/rds/ib_frmr.c:46-49` (`rds_transition_frwr_s=
tate`).
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Does the verification description match the code being changed?
rds_transition_frwr_state() executes smp_mb__before_atomic() followed by
an unordered atomic_dec() (relaxed stadd on AArch64 LSE or ldxr/sub/stxr
on LL/SC), not a release-only clear.

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a standalone missed-wakeup bug introduced with
rds_transition_frwr_state() that can hang shutdown indefinitely on older
stable kernels lacking 16f48efaeb69 ("net/rds: Don't sleep inside
rds_ib_conn_path_shutdown").  Should this include:

  Fixes: 3a2886cca703 ("net/rds: Keep track of and wait for FRWR segments i=
n use upon shutdown")

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac8..6b4e24b1abc18 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -45,6 +45,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
>  		 */
>  		smp_mb__before_atomic();
>  		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
> +		smp_mb__after_atomic();
>  		if (waitqueue_active(&rds_ib_ring_empty_wait))
>  			wake_up(&rds_ib_ring_empty_wait);
>  	}

[Severity: Medium]
Can this use atomic_dec_and_test() instead of bracketing atomic_dec()
with two explicit barriers?

rds_transition_frwr_state() runs on every FRMR invalidation completion in
poll_scq() -> rds_ib_mr_cqe_handler().  On AArch64 and RISC-V, both
barrier macros expand to full fences around the relaxed decrement, and
the global rds_ib_ring_empty_wait cacheline is still read when non-zero.

rds_ib_conn_path_shutdown() only waits for i_fastreg_inuse_count to reach
zero.  Using atomic_dec_and_test() before waitqueue_active() gives full
ordering in one instruction (ldaddal on AArch64 LSE, amoadd.w.aqrl on
RISC-V), skips non-zero waitqueue checks, and matches rds_ib_sub_signaled().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946959.383472=
6.17763956132490940743@otcaix.iscas.ac.cn?part=3D1
