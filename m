Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517334;
	b=xByqBaoCHL3nUO5TNP29QvVmCXoFOeS3q376KTeawOn0/lTgVEooRjqCVZlUoZrDGFKS
	 sPQdz4ii+fq5A1cyICp/Ql5+k1kYDuofVxUxHmBmxHqNitQntk59ogZ0DJ5rptqWIm311
	 /aETYwdtb4pEW2phanHhvsCv6i28weCQtnyfEB4Wz7ZsGblx9kdHyEjwQKk2R+pHvD17h
	 J3iJ3EwLjRY8vV9wya3ssUsZdqwqSXocTR0U0WvSm3t1Arv3p8IdAcgAKl4HWR2l+KTY3
	 64tfn5uD3VK69cAWT3N5L1cs9nxepP3v/Dx3nC4nh8LHR69AzT/IcWZxJBwek7KcdMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517334;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=pxEYXbKj47bTnIzxRQ7sPLzg8LNu+3oJ++7Q6Bk+/3U=;
	b=z4W5ZwUTdjNU4OYdt19KjzA/6nlDVP0vzIkqjNB33yLg4seVHFkhNGtKkQV1StvhliDG
	 69XjkMtGhgB8wr0UGy15Z0HoYE6Xp+/lzygzZmBtjSLWc+77a1PbwFfIG/D+3uqym3czy
	 5EnrR6aNHcY9S9jH96CoPWfBpyXATPO9JPH3Ezvqw1oNJe1Nh2DeTmB4oHbeX3GBT0+gm
	 9kT/vdwe25aiwvcTiBmh2EUBXY6qYcpHdVq69Irp1z6iUNkdsHXud2sm049l/anYjqRQi
	 kOcMVCDS1cW6bauLKeOfH0mNEV/gTRsf+AZQQ3qR9rZLPmMWaqeWFDF1pNCy8Hg83bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MydT1e3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEF606A31F;
	Tue, 29 Dec 2026 04:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MydT1e3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4FDF1F000D9;
	Tue, 29 Dec 2026 04:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798517334;
	bh=pxEYXbKj47bTnIzxRQ7sPLzg8LNu+3oJ++7Q6Bk+/3U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MydT1e3GDFRlAhY8+aQQ2l8HjQ2BrFecB/W1WznoTUAoEZpk2mcE8RVHmaRAa63XU
	 GVrEc/7PFSE47y+J7+dqfFDXzUXnJuskzhv0QVkPAw4RPNApsqVYqe5L0OazPoAphP
	 FPKMYcjvqmLfhBacr22IEZDkwnvkZDkdBVR3wGrWRLQtWJaN0wqc7aGpUUhRzije6M
	 yGfat/U+i/UNUZm/fmlcSzlr1IEOh/j+68cI1FOKM25Y5m2CaYoebgHF3tf5XGHEYV
	 jtf2JVMwxjSR0QFtePJDPsgDv/2zaVBh5LWMgM0sHU4qh5HyKIPAitNB3ra04k2uT5
	 XNCpXac9EWvDw==
Message-ID: <39ca29ae441270bcbefb497fcec295b33cde1b22.camel@kernel.org>
Subject: Re: [PATCH net v2] RDS: IB: fix missed wakeup in
 rds_ib_flush_mr_pool()
From: Allison Henderson <achender@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>, "David S. Miller"
	 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com,  linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 21:08:53 -0700
In-Reply-To: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
References: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 08:29 +0000, Yang Wang wrote:
> In rds_ib_flush_mr_pool(), a caller with a non-NULL ibmr_ret retries
> mutex_trylock(&pool->flush_lock) in a loop and sleeps on
> pool->flush_wait when another task holds the lock. However, after
> prepare_to_wait(&pool->flush_wait, &wait, TASK_UNINTERRUPTIBLE), the
> waiter only checks llist_empty(&pool->clean_list) before calling
> schedule(), and never re-checks pool->flush_lock.
>=20
> Several paths holding pool->flush_lock release it and jump to out
> without adding anything to pool->clean_list (e.g., an early
> rds_ib_reuse_mr() hit, an empty unmap_list, rds_ib_unreg_frmr()
> freeing all entries, or a single flushed entry returned directly in
> *ibmr_ret). This allows a missed wakeup even under sequential
> consistency:
>=20
>   Task A (waiter)                      Task B (flusher)
>   mutex_trylock(&pool->flush_lock) -> 0
>   rds_ib_reuse_mr() -> NULL
>                                        mutex_unlock(&pool->flush_lock)
>                                        waitqueue_active() -> false
>   prepare_to_wait(..., TASK_UNINTERRUPTIBLE)
>   llist_empty(&pool->clean_list) -> true
>   schedule() /* stuck in D state */
>=20
> In addition, at label out, waitqueue_active(&pool->flush_wait) is
> called immediately after mutex_unlock(&pool->flush_lock) without a
> full memory barrier, which on weakly ordered architectures allows
> the waitqueue_active() load to be reordered before the unlock store.
>=20
> Close both windows:
> - After prepare_to_wait(), re-try mutex_trylock(&pool->flush_lock)
>   and break out of the loop (where finish_wait() cleans up the wait
>   entry) if the lock is now acquired.
> - Replace waitqueue_active(&pool->flush_wait) after mutex_unlock()
>   with wq_has_sleeper(&pool->flush_wait), whose smp_mb() pairs with
>   the smp_store_mb() in prepare_to_wait().
>=20

Hi Yang,

Thanks for working on this, the fix its self looks right to me.
Reviewed-by: Allison Henderson <achender@kernel.org>

> Found by static analysis and manual code review. Verified with LKMM
> herd7 7.58 (missed-wakeup outcome changes from Sometimes to Never)
> and by cross-compiling net/rds/ib_rdma.o for arm64 and riscv64 SMP
> (disassembly confirms the post-prepare_to_wait mutex_trylock() and
> the wq_has_sleeper() dmb ish / fence rw,rw barrier after
> mutex_unlock()). Not tested on real RDMA hardware. AI assistance was
> used for review triage and drafting.

Thanks for being clear on the testing.  Per the rules in
Documentation/process/generated-content.rst,=C2=A0could you include which
static analysis and AI tools you used?  Just a reply here is fine, no
need for a v3.

Thanks!
Allison

>=20
> Fixes: 6fa70da6081b ("rds: recycle FMRs through lockless lists")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>



> ---
> Changes in v2:
> - Fix the waiter side by re-trying mutex_trylock(&pool->flush_lock)
>   after prepare_to_wait() so early/empty flush exits cannot strand a
>   waiter in TASK_UNINTERRUPTIBLE.
> - Use wq_has_sleeper(&pool->flush_wait) instead of an open-coded
>   smp_mb() + waitqueue_active(), with pairing comments.
> - Add Fixes tag, clean up commit message formatting, and verify with
>   arm64 and riscv64 Kbuild builds plus LKMM herd7.
>=20
> Link: https://lore.kernel.org/netdev/179782946960.3834726.175652112270011=
55962@otcaix.iscas.ac.cn/
>=20
>  net/rds/ib_rdma.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> index f0e7d116b..63b484bc3 100644
> --- a/net/rds/ib_rdma.c
> +++ b/net/rds/ib_rdma.c
> @@ -411,6 +411,13 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool=
,
> =20
>  			prepare_to_wait(&pool->flush_wait, &wait,
>  					TASK_UNINTERRUPTIBLE);
> +			/*
> +			 * Re-check flush_lock after enqueuing so we cannot
> +			 * miss an unlock on an exit path that does not add
> +			 * to clean_list. Pairs with wq_has_sleeper() below.
> +			 */
> +			if (mutex_trylock(&pool->flush_lock))
> +				break;
>  			if (llist_empty(&pool->clean_list))
>  				schedule();
> =20
> @@ -476,7 +483,8 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool,
> =20
>  out:
>  	mutex_unlock(&pool->flush_lock);
> -	if (waitqueue_active(&pool->flush_wait))
> +	/* Pairs with prepare_to_wait() in rds_ib_flush_mr_pool(). */
> +	if (wq_has_sleeper(&pool->flush_wait))
>  		wake_up(&pool->flush_wait);
>  out_nolock:
>  	return 0;
>=20

