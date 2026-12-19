Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687738;
	b=HtMWo9fD3QbwIdBcKoklyQ33NnCuG8+lJy7+vBB8H+NzE3X2c6JXNK1pXdFDKzLMft1z
	 GXKtzUcEtLUmRqGJ1z2FkDVAN6s+lM2mR8Q8BHUPwnF39avZRXAWfCfXvaMbFdCJTcWFB
	 SGNSeS10SzZA24JG6XhDytzWjD8SCT2VJCNPPPuvqSxYQ5EsksNIEr3nFmIciIcZNPqXW
	 4V7ulW+hQvtmd/C+If1QTSCK8fcBvL9Nv9uUupgNCcaINZsIRFaIaWB34qzfMljSfaWQ/
	 vIaxxUgEjnoQDvMaV1SQmrRkOErLBDl3i2tm4aowRlGTUMQj/koNz65Pv7VlXQKVadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wG67MkBWUIGAEdYKQ5LxxOZHt2ayhuujWBjly27EgTk=;
	b=ixkJSHl0zXxrnlIhDaoy8mK8wVaSZnkilCuIxzNZhhhCAimVnkiv8cqur3OEmWX0ecCy
	 x6PVBsGlu8ex3sJDTaNOlF6aQx7nqbYJ1XRQtGAz4nlaR9cohw66qU6U+9ocvRKnhTa+J
	 kqvzi2OayUTrn9tRsIQQWZ77XipgQDIc1EDRCoygErpFJ6C4PaScNvS2kR/hfQpfjlBC8
	 3PCirIZQeRheNGT7yWuA+ijL/nhBpZ+LoKZHNhydefvBtfJQflsG2VQ5732+XIMFc8iLr
	 3K1R8LZauMFLA7YHSaXPDYLTNVAruFbhvMiP9tFMURTfYtZz6hApQxg4JVmU27iZw3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9DKOW8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3E9606A32F;
	Sat, 19 Dec 2026 13:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9DKOW8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962D51F000D9;
	Sat, 19 Dec 2026 13:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687737;
	bh=wG67MkBWUIGAEdYKQ5LxxOZHt2ayhuujWBjly27EgTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S9DKOW8QT0moHrHOtyz53Zx4jo7yFKTo6OyjMNn6pOkzj/Evw04F/VFcL7u9GH+Mn
	 PqVNIrScM0shLcTzPfZG3q1yFHy3pOHfwfNl4YmrVQqLMi/uU55BdhzAsfpicWgUWZ
	 ljG/eQyq5uNCzENhcVQn0NfbqIGdh5SdNEba03mxuUG/d4wwx1uqd5vYN6TmY0QVL2
	 yr1vVw+hUPIhAOm39QwuKqLPeXj5v1ZzF/29jEpnxdQ2CgEEu2tqtG/+2uVH4SRlco
	 B72H0QiewvW3czJ9gCPaMhaTEV8Cr8xY4YNNxlmNQqUxDLuWbhKeII+ihprhxP++MR
	 AwJM1XhviYF9A==
Message-ID: <sashiko-outbox-279489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 03/15] page_pool: Let memory providers take
 back net_iovs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-4-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-4-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] page_pool: missing release-acquire ordering in
  net_mp_release_page_pool()
- [Low] page_pool: unmarked write to pages_state_hold_cnt in
  net_mp_hold_page_pool()
--

commit 0c371c7cc37c576b218bc13bdfffed83ff99ecac
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

page_pool: Let memory providers take back net_iovs

This commit adds a memory_provider_ops.hand_off() callback so a memory
provider can reclaim marked net_iovs on their last put, along with
net_mp_release_page_pool() and net_mp_hold_page_pool() to account
net_iovs off and back onto a page pool in bulk.

> diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> index 1624c3f4f93db..78a1873db406e 100644
> --- a/net/core/page_pool.c
> +++ b/net/core/page_pool.c

[ ... ]

> @@ -1368,3 +1386,36 @@ void net_mp_niov_clear_page_pool(struct net_iov *n=
iov)
> =20
>  	page_pool_clear_pp_info(netmem);
>  }
> +
> +/**
> + * net_mp_release_page_pool() - account niovs that left their page pool
> + * @pool: page pool that the niovs were taken from
> + * @nr: number of niovs
> + *
> + * Accounts @nr free niovs that only the provider holds, as a hand-off
> + * leaves them, as page_pool_return_netmem() would,
> + * without calling the provider. They keep their page pool info: the
> + * provider gives them to a page pool again with net_mp_niov_set_page_po=
ol(),
> + * or to @pool with net_mp_hold_page_pool(). Not traced per niov.
> + *
> + * @pool may go away at once, as the niovs may have been its last.
> + */
> +void net_mp_release_page_pool(struct page_pool *pool, u32 nr)
> +{
> +	atomic_add(nr, &pool->pages_state_release_cnt);
> +}

[Severity: Medium]
Can net_mp_release_page_pool() allow a concurrent page_pool_release() to
free pool before prior accesses to pool or provider state complete on
weakly-ordered architectures?

atomic_add() is unordered, and page_pool_inflight() reads
pool->pages_state_release_cnt with an unordered atomic_read().  Taking
and dropping pool->ring.producer_lock in page_pool_release() does not
synchronize with net_mp_release_page_pool(), which never takes that lock.

CPU0                              CPU1
/* accesses pool / mp state */    page_pool_release_retry()
net_mp_release_page_pool()          page_pool_release()
  atomic_add(nr,                      page_pool_inflight()
    &pool->pages_state_release_cnt)     atomic_read(...release_cnt)
                                      /* sees inflight =3D=3D 0 */
                                      __page_pool_destroy(pool)
                                        pool->mp_ops->destroy(pool)
                                        kfree(pool)  <-- use-after-free
/* reordered pool/mp access */

Using release ordering in net_mp_release_page_pool() (for example
smp_mb__before_atomic() before atomic_add()) paired with acquire ordering
before __page_pool_destroy() (such as atomic_read_acquire() in
page_pool_inflight()) would prevent the reordering.

> +
> +/**
> + * net_mp_hold_page_pool() - account niovs that their page pool takes ag=
ain
> + * @pool: page pool whose info the niovs still have
> + * @nr: number of niovs
> + *
> + * Accounts @nr niovs that net_mp_release_page_pool() released from @poo=
l as
> + * held by @pool again, as net_mp_niov_set_page_pool() would. Called whe=
re
> + * @pool allocates, from &memory_provider_ops.alloc_netmems. Not traced =
per
> + * niov.
> + */
> +void net_mp_hold_page_pool(struct page_pool *pool, u32 nr)
> +{
> +	pool->pages_state_hold_cnt +=3D nr;
> +}

[Severity: Low]
Can this plain +=3D on pool->pages_state_hold_cnt cause a data race with
concurrent netlink readers?

net_mp_hold_page_pool() runs on the NAPI allocation path, while
page_pool_nl_fill() concurrently reads pool->pages_state_hold_cnt via
READ_ONCE() in page_pool_inflight(pool, false) under page_pools_lock
without NAPI exclusion.  This triggers KCSAN and allows store tearing on
the reported inflight count.

Using WRITE_ONCE(pool->pages_state_hold_cnt,
pool->pages_state_hold_cnt + nr) pairs with the READ_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D3
