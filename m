Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831118;
	b=msOi2s8khgoI6Yaks+nssrdIoZsSBUQR/RdF9pBGIMzBLmftvTsDm1xm62co0DPGKaWd
	 0KW5uN6YpvJTurc3DRUqZ9klT3l6+70xxg7aW9XUq2K3LOU/WwDsk6zEjZ5/LLAI53ZqD
	 9h37UEU/E9aWg/Y2wT6WA48woGfoegOSa729VIaCiyERDGQ1U6viiZTIMffs6AFQ4nOOo
	 REzkBh+7hgxEB3hmfin48h/Ug2we+oQVxycDY7tuVQoLdzRrBw3v6AGBFH0d4IMkXat1E
	 0SfbnSpJZetEjhQSSsiiUxa9j9jdOtYi2025GnriERDAptwkXoLyMUxBWpR4Bt3sThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V4RGJOU/79Lfg7CIagYrhbCwbpcDqaBVjGUrkOvWQyc=;
	b=2F3Nn9/n5vOI4jaYNiTJCCzMfusOdkko6ZSKZyHTO6seuW7IjiWoqOV4qsBnINLTaVZ4
	 ce9z+6FdfJDpw4ukYeUxkuYm2ckWEXJAo/+4xue4/QV2m0Jnk901EVKvbgYYsTQVIZdhk
	 7IK70lXeKgvItFnOljc1w68r5t/Tp2QGlafPd4Ke1CDhulNa0gmKbK2uErnqtfdFsQjO5
	 42GwAOWbZQON4BYrGNOtH3068ICdAbIpU04wmn42uqcpUx4dgtfekVCHkDmJa5G1DIIo4
	 PC+K/TjhOib/juZeDiAxuEjK/tzn+DKtqFIOk2oscJuCERS7q/tptp8VbobKIVOafKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0tsKpyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9F9606A339
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 05:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0tsKpyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58DE71F000DA;
	Mon, 21 Dec 2026 05:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831118;
	bh=V4RGJOU/79Lfg7CIagYrhbCwbpcDqaBVjGUrkOvWQyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A0tsKpyOixUN7dEK+SuB3MfhqcubOYqS5SND/V3jTyrYzQeB26d6RjQNxdpRzOSsA
	 ZYIk9dad/KQOByd7l3G3zdUFZ41hwUTXvF5E03iVOvZ3zpY4TVk0cgHQSutCxrTrD/
	 TyUdKSh/oHFnZ+vOsK/wqjGm9apzRrJgaxBrUUiWZ+GYnRs3A2MsVhA22c4abOEXGo
	 bSqc8vPJEF0IRGN0r1JJmugcg/zgTuVl3ySA1SlpoRwHAbjNHydpGXLVCdxK3iT59F
	 30Fc1H0GIY1zbAYiH1QBMOQbWVo4edsrAXoRRCHoQbz/4IbSviosB9Olh3eLBUYStD
	 p+1Dskeh8tvcA==
Message-ID: <sashiko-outbox-280962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/rdmavt: replace orphan smp_mb__before_atomic()
 with smp_mb() in rvt_qp_is_avail()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>
References: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:31:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/rdmavt: unnecessary smp_mb() on hot path in
  rvt_qp_is_avail()
--

commit 0a2b6ef234308500122a93fc4a3a141faef50e20
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

RDMA/rdmavt: replace orphan smp_mb__before_atomic() with smp_mb() in rvt_qp=
_is_avail()

This commit replaces smp_mb__before_atomic() with smp_mb() at the start
of rvt_qp_is_avail() in drivers/infiniband/sw/rdmavt/qp.c.

> diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rd=
mavt/qp.c
> index 3602b9ff2196a..ac8ba74fde9ea 100644
> --- a/drivers/infiniband/sw/rdmavt/qp.c
> +++ b/drivers/infiniband/sw/rdmavt/qp.c
> @@ -1911,7 +1911,7 @@ static inline int rvt_qp_is_avail(
>  	u32 reserved_used;
> =20
>  	/* see rvt_qp_wqe_unreserve() */
> -	smp_mb__before_atomic();
> +	smp_mb();
>  	if (unlikely(reserved_op)) {
>  		/* see rvt_qp_wqe_unreserve() */
>  		reserved_used =3D atomic_read(&qp->s_reserved_used);

[Severity: High]
Should this smp_mb__before_atomic() be removed instead of promoted to
smp_mb()?

Commit 4a9ceb7dbadf ("IB/{rdmavt, qib, hfi1}: Convert to new completion
API") noted that the reserved_op path needs no barrier and ordered the
slow path via smp_load_acquire(&qp->s_last) paired with
rvt_qp_complete_swqe(), leaving this barrier behind by mistake.

On the common fast path where qp->s_avail is non-zero, rvt_qp_is_avail()
reads neither qp->s_last nor qp->s_reserved_used.

Because CONFIG_INFINIBAND_RDMAVT depends on X86_64, where
smp_mb__before_atomic() is a no-op and smp_mb() emits a full hardware
fence, this adds a barrier to every work request in rvt_post_send() ->
rvt_post_one_wr() under qp->s_hlock, regressing transmit performance.

Deleting the leftover barrier and the stale "see rvt_qp_wqe_unreserve()"
comments avoids both the LKMM issue and the hot-path regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992657.385236=
8.3396930963042413174@otcaix.iscas.ac.cn?part=3D1
