Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915922;
	b=ZfWr/UwOhnTSl/EpTXgr9V2q97HHm3ol9G0/xfx5sx8JL77WcYRJI0MEeDxUwUYFYKkY
	 N20NOc82LMF5vchCD7P8yP1x1hYVVCw48HGUbc/WmvgbiNL9yBK6IjOIDUOVPEq9WWFVH
	 EROVkdLg5iIovoAPgVq7ySh8hcGM5Y5IY1WeB8I6ur5vz7x78xSZ/O8U4EZfra4BTZlq3
	 svysU6GFpncyVTGGveIL758qAMyeTz/mxmffgS/pvdrEMKlQPXKopaiz/1oW0LOukFhCZ
	 z9WZjEGWTXVWo/EU47vnfIE8UD8M3fIhEieGvc6BL7ILV/dh7LLFKusj+zO2RERhJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qDsZdfvi3ecuOVZWnhCTzH3zB/8LCK/pHxklLcAeL9o=;
	b=b1fCHs2u8btZ2eoi2zT6ufWFT29/J16Nj3a+4Yh3kZEiXtIk7BeeYYtJZdc3Di/aEO3k
	 R2mqTv426NNk2oyiIBVjvg28riROJH2Ml8YKIwGJeh0hYIvpq3wY6Ze+WX39pIu/Gq8Lu
	 6ROBQae4xmN1WjGmgYGV9Av4ItA//MyY8o4b7/eEubAvcwRogaasb1BwQP+C3cl2jP6rP
	 ovAmSV3s91XlNErMfDYTfDNxREfuGdKRpXbNF/bFZP5N6dScc3WdMuIi4jYEvBdN2MRU+
	 wrzw9++U//7/2VwPM07X7V8ejCYJLZcvMDIkAaRqf+ba+pQX60OUHfArJ1/zjyFbh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1cuAjIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949B2606A334
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 05:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1cuAjIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D701F000D9;
	Tue, 22 Dec 2026 05:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915922;
	bh=qDsZdfvi3ecuOVZWnhCTzH3zB/8LCK/pHxklLcAeL9o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D1cuAjIkddha/zdbNy70Zh3cgJav3CCLZ3L1Sl1buuWH5hL9YLA4wQtm8XLbji9B1
	 gegp7Odc5Y4j4mhLEXrWRfnVNaepy6uC5cVCybasdyd47+WNJ4qSQpney/U59SMUTJ
	 Wm7I2Ja+ClwkyrYRR7Js1zPoKXyL5iUaoWCANjk391uWucJhky8rPKomlzLJ7fsGQ6
	 gxlfkRyjjCFGscZjd213Z7mFjncK32PJvLoZH40oVfaqqSxXXF8HBrkU2Ll0Ir6NPf
	 +G/BNU++f9sRGiDm0ZHaBv1j6NvNZia5nkPSwZleb0DU9RQn8rbPV+onqq0NmEK1dn
	 SyJPP4dECtzPA==
Message-ID: <sashiko-outbox-283784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb__after_atomic() before
 waitqueue_active() in rds_ib_ring_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, linux-rdma@vger.kernel.org
In-Reply-To: <179782946960.3834726.10799948048744227623@otcaix.iscas.ac.cn>
References: <179782946960.3834726.10799948048744227623@otcaix.iscas.ac.cn>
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
Date: Tue, 22 Dec 2026 05:05:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rds: unconditional smp_mb__after_atomic() on hot path in
  rds_ib_ring_free()
- [Low] rds: commit message misdescribes atomic_add() as AArch64
  release-only clear
--

commit 6bfb221c7b54910a8caf700f53ebaa824ab60c2c
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

RDS: IB: add smp_mb__after_atomic() before waitqueue_active() in rds_ib_rin=
g_free()

This commit adds smp_mb__after_atomic() after atomic_add() in
rds_ib_ring_free() to prevent missed wakeups on waitqueue_active().

> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Is the verification description accurate for rds_ib_ring_free()?

The code precedes waitqueue_active() with atomic_add(), not a release-only
clear.  On arm64 LSE atomic_add() emits a relaxed stadd with no release
ordering, and on RISC-V it emits a relaxed amoadd.w.

> diff --git a/net/rds/ib_ring.c b/net/rds/ib_ring.c
> index 006b2e4414188..1a340e1404403 100644
> --- a/net/rds/ib_ring.c
> +++ b/net/rds/ib_ring.c
> @@ -118,6 +118,7 @@ void rds_ib_ring_free(struct rds_ib_work_ring *ring, =
u32 val)
>  {
>  	ring->w_free_ptr =3D (ring->w_free_ptr + val) % ring->w_nr;
>  	atomic_add(val, &ring->w_free_ctr);
> +	smp_mb__after_atomic();
> =20
>  	if (__rds_ib_ring_empty(ring) &&
>  	    waitqueue_active(&rds_ib_ring_empty_wait))

[Severity: Medium]
Can smp_mb__after_atomic() be moved inside the __rds_ib_ring_empty(ring)
check?

Placing it unconditionally adds a full hardware barrier (dmb(ish) on arm64,
fence rw,rw on RISC-V) to every completion in rds_ib_recv_cqe_handler() and
rds_ib_send_cqe_handler().  Under normal traffic, rds_ib_ring_low() refills
the receive ring at 50%, so it is rarely empty outside teardown.

Moving smp_mb__after_atomic() inside if (__rds_ib_ring_empty(ring)) right
before waitqueue_active() still orders atomic_add() against the waitqueue
check while keeping the barrier off the non-empty fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946960.383472=
6.10799948048744227623@otcaix.iscas.ac.cn?part=3D1
