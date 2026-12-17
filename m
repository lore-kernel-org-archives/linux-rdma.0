Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535891;
	b=ymqpKBdmKQybxy8OEM+9MjQntpanhPXQkOrWJJZ6wQAJwaeSWJUix75v05o7vwXPaYgC
	 pQcftnPh8sEJipUhaNAz8An4Ft3SsmBDbll6Nao7NpSm43n5jGpgbWyMz1NNq0InUx/M2
	 JBbE6lbjpbaCmLsT+fqB8VA8TVHK12/SAJZn3/J0GJIaa+xrAKF3Aect2E2vNlv447gof
	 s/SHxc+x2a1+VaVrMLmF52vMId7iLOlpxxnIfCsC3Y8X6opI0wOd8q7lDyjiZeVArOCNo
	 GIMIj7VCBugVgM1OdOWyucVMdIQP8kyvlQeKKty7hXsXV9e1frS/YJNPAzch8pcO0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PK7LN+mEWdTp0+MQkqG6wAWrCuMpIj+YxJjedOoqXMA=;
	b=EEE1Ln9qE0/H0SLAarqfXZrGq3aJCQPr6ZVYIho73cdRqu7WfhWvPF0Bb/hubTuqL9Zt
	 aQ8rZLQVedLBnnxz1hP7bLEi1PJoO4//00q1BdJB28QwQf5Z15zOYPVhz3vFrLGHvT5n8
	 AUHEhcypYeClC6FPrye11GHPMItJw+KyHaPNy52ko9EfI6jcKJ6L1RC7dLXUNkdgMtBd6
	 PP+rxLZZ4X/pp3wbz7fMFWwB7QhFtM5W0tV4GDiQolb+GBRD0d94cmrr++62idQw1Hfo/
	 P4C2HTJ+9kDyEDS0yLbjDgZ6a2YcF/D9ux8rNyEEfVJ298Az8UuYIJNnJ9R7VXvyiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdxWtyfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7C0606A33B
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdxWtyfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000E41F000D9;
	Thu, 17 Dec 2026 19:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535891;
	bh=PK7LN+mEWdTp0+MQkqG6wAWrCuMpIj+YxJjedOoqXMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdxWtyfsPEyIQ6C5YccCjbOHmM6pgwlRvhJzQ1lLrpuPhs/suQKthLR6UEHjDuOwV
	 uJ2qqCo61u21Km3qeQjy2h6r7uEn8wiIuxo3rcH3rBXFEC1kQEYZx3ITAnYH3fNs9i
	 QwZKQkRu1YIHsBS/QIxHTl0+b9k71OaW+nvP/6aanL/1oHalcZ/sydYAf1JmZB6/j2
	 9vlxw4J/PSbO/7bJwJQaY/HKcffFfttCM54iPT/Az1v0hP1Q/NYn7zeExdje8UT2x8
	 vxSKg1hbEtiamI+hXW2a0Ta7dRHFcY4UR9IKZ7YCgzuQqrPKMrSoc6MwbHrkcY79eM
	 ovLJpJ52EqxTg==
Message-ID: <sashiko-outbox-276054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 14/14] RDMA/core: attach a memory region to
 a queue pair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-14-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-14-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:31:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/core: missing release ordering when clearing
  mr->attached_qp
- [Medium] RDMA/core: missing acquire ordering on mr->usecnt in free and
  rereg paths
--

commit 160bc472e9ecd40c5539f47012181f477523ea2b
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: attach a memory region to a queue pair

This commit adds uverbs methods and driver callbacks to attach and detach a
user memory region to a single RU queue pair, tracking attached regions in =
an
xarray on struct ib_qp and holding mr->usecnt until detach or QP destructio=
n.

> diff --git a/drivers/infiniband/core/uverbs_std_types_mr.c b/drivers/infi=
niband/core/uverbs_std_types_mr.c
> index a285455f7f807..0059ddb14d4c8 100644
> --- a/drivers/infiniband/core/uverbs_std_types_mr.c
> +++ b/drivers/infiniband/core/uverbs_std_types_mr.c
> @@ -42,7 +42,7 @@ static int uverbs_free_mr(struct ib_uobject *uobject,
>  {
>  	struct ib_mr *mr =3D uobject->object;
> =20
> -	/* regions derived from this one still use it */
> +	/* regions derived from this one, or the QP it is attached to, use it */
>  	if (atomic_read(&mr->usecnt))
>  		return -EBUSY;

[Severity: Medium]
Should this use atomic_read_acquire(&mr->usecnt) to pair with
smp_mb__before_atomic() before atomic_dec(&mr->usecnt) in
ib_destroy_qp_user()?

ib_destroy_qp_user() releases attached MRs without holding the MR uobject
lock, so mr->usecnt is the only synchronization with a concurrent deregiste=
r.
With a relaxed atomic_read(), weakly ordered CPUs can reorder loads in
dereg_mr() before mr->usecnt reads zero and see stale driver state.

ib_uverbs_rereg_mr() in drivers/infiniband/core/uverbs_cmd.c has the same
relaxed atomic_read(&mr->usecnt) check before invoking rereg_user_mr().

[ ... ]

> diff --git a/drivers/infiniband/core/uverbs_std_types_qp.c b/drivers/infi=
niband/core/uverbs_std_types_qp.c
> index de1b56e7de0f2..0493ecef080af 100644
> --- a/drivers/infiniband/core/uverbs_std_types_qp.c
> +++ b/drivers/infiniband/core/uverbs_std_types_qp.c
> @@ -709,12 +709,130 @@ DECLARE_UVERBS_NAMED_METHOD(

[ ... ]

> +	ret =3D qp->device->ops.qp_detach_mr(qp, mr);
> +	if (ret)
> +		return ret;
> +
> +	xa_erase(&qp->attached_mrs, mr->attach_id);
> +	WRITE_ONCE(mr->attached_qp, NULL);

[Severity: Medium]
Can releasing mr->attached_qp with a relaxed WRITE_ONCE() let a concurrent
attach on another QP observe NULL before teardown finishes?

Attach and detach only take UVERBS_ACCESS_READ on the MR, so detaching mr
from qp1 can race with attaching mr to qp2.  Because xa_erase() only does an
acquire/release on xa_lock, weakly ordered CPUs can reorder the plain load =
of
mr->attach_id and prior qp_detach_mr() stores past WRITE_ONCE():

CPU0 (detach mr from qp1)         CPU1 (attach mr to qp2)
qp_detach_mr(qp1, mr)
WRITE_ONCE(mr->attached_qp, NULL) [reordered early]
                                  cmpxchg(&mr->attached_qp, NULL, qp2)
                                  qp_attach_mr(qp2, mr)
                                  mr->attach_id =3D id2
xa_erase(&qp1->attached_mrs,
         mr->attach_id)           <-- reads id2, leaves id1 in qp1

Leaving mr in qp1->attached_mrs lets a later ib_destroy_qp_user(qp1) clear
qp2's attachment and over-decrement mr->usecnt or touch a freed ib_mr, and
qp_attach_mr(qp2, mr) can also see stale driver state from qp_detach_mr().

The error unwind in UVERBS_METHOD_QP_ATTACH_MR and the teardown loop in
ib_destroy_qp_user() have the same issue; using
smp_store_release(&mr->attached_qp, NULL) at all three sites orders teardown
and the mr->attach_id load before cmpxchg() on another QP can claim mr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D14
