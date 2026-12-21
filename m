Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885543;
	b=k4+uPIA18BYcgqFwLA3u8TaDquNN32rMu2LUISqpn41/EyStc4zS6Lmt+dKWykvSXqWx
	 x4ikJBtUzpwxspJN9e5Kq8S0jkpKMgK8JpIiYfwoDzKZCxnMvuRsu9AMchHYTBRp32WxE
	 /MndEIzqjGX1FhqEnbTyxEnnYQE61ECrCAwgzmbOMHB6YcQHrLDv/MBrnJz78B4AoR8TP
	 f2MthEgJG5LbfUoO5w1mINMosH3Gj2BcOv/CrMsNqJwtF0LJoFdloBg57Gfk8kmhm3hdq
	 j6cZ2k1TaG0Yc9yvf1yIK/MnRoiBGJ1ITp0K5DtwCZnmFLi+gH9R5SELz8AnxIlTQvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885543;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VV5utiNiIZHuYQMK3SHY/u40Jl5XVa+mizAYrcwcSzI=;
	b=bnUAEmHkX2HMzYzMPZg/9ZGZuokX4wgfWhOpMpdS86MaTUeYOxuOeAkAHv998ipF43FX
	 kl3+ndGNWTVe0qlBk/UNiHrEiyfHlYgDQU0QLv+SDTsjBC2URg3EkKNfMS5zCEESQkQiN
	 C9o0Vt75AH/0G7aw/h/38JaAgXi51ez4wr+FTeuYclAk7N+3tgxeRQ9W3AN0s1+FaoEWh
	 u/4vwm9xGIEyglVG8sByDCLYhiUgsoJbY9UkG8lfFREbb70nagZLaeTW/UgzkWk4Lw6hi
	 OWBfuWKr9zWnAwPYwMjAn8xlcuEfdP+oU/QvovqWP7L+vxhxMro6kYAmBlCDp9uepLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtLKW8XX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D5606A31A;
	Mon, 21 Dec 2026 20:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtLKW8XX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9F71F000D9;
	Mon, 21 Dec 2026 20:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885543;
	bh=VV5utiNiIZHuYQMK3SHY/u40Jl5XVa+mizAYrcwcSzI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AtLKW8XX7y3x1Vpm8j2NKPlVPq3J0F8NUPgm2D28hgA+JGSIpsA2cYFe14YSk2BbP
	 fHlTdC4y+9pznwPKdcK8V0aG8W7D3JZOc+WaFhSC+yOVwfcFzJ/M4sBK0h0T6WZLAj
	 +xndPDVErAU64VYo8fPgm5R7efvo9nEFKOyzvv3WounBR1sG0xQWs2ALrDdWUPlXk7
	 k2lZd6bMOL3642ju5RroYcQn6lGeN4EJhjlFloCtszGOs3AzR8i+8k6zeUY6zemaIx
	 ui48GGuTkry1lInbvZIL/ZfyR1TtA9cUymQBbdGcSK1siAXgefUBT5uro5+JWThGIU
	 Vp7+stmPnnpTg==
Subject: Re: [PATCH net-next v3 03/15] page_pool: Let memory providers take
 back net_iovs
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, donald.hunter@gmail.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, corbet@lwn.net,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, alexanderduyck@fb.com, daniel@iogearbox.net,
 razor@blackwall.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 ast@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stuclar@meta.com, ripatel@wii.dev, horms@kernel.org,
 sdf@fomichev.me, almasrymina@google.com, dtatulea@nvidia.com,
 skhan@linuxfoundation.org, rdunlap@infradead.org, kernel-team@meta.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mike.marciniszyn@gmail.com, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 20:39:00 +0000
Message-ID: <179788554042.3133.12321049884450664259@kernel.org>
In-Reply-To: <20261218133846.1145413-4-bjorn@kernel.org>
References: <20261218133846.1145413-4-bjorn@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] page_pool: missing release-acquire ordering in
  net_mp_release_page_pool()
- [Low] The new memory_provider_ops::hand_off callback has no documented
  contract, but several new comments send the reader to it as the…

--

page_pool: Let memory providers take back net_iovs

This adds a memory_provider_ops hand_off() callback. A memory provider
can mark a net_iov so that its last put goes to the provider instead of
the page pool cache. It also adds net_mp_release_page_pool() and
net_mp_hold_page_pool(), which let a provider account net_iovs off their
page pool and back on in bulk.

> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index 2cdfdd8fd6e6c..90c62bad9146f 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h

[ ... ]

> @@ -190,6 +197,15 @@ static inline struct net_iov *netmem_to_net_iov(netmem_ref netmem)
>  	return NULL;
>  }
>  
> +/* A provider takes the netmem back at its last put, see
> + * &memory_provider_ops.hand_off. Never true for pages.
> + */
> +static inline bool netmem_mp_hand_off(netmem_ref netmem)

[ ... ]

> diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
> index bceb5f7740e2f..7ae173751f5e4 100644
> --- a/include/net/page_pool/memory_provider.h
> +++ b/include/net/page_pool/memory_provider.h
> @@ -22,6 +22,7 @@ struct sk_buff;
>  struct memory_provider_ops {
>  	netmem_ref (*alloc_netmems)(struct page_pool *pool, gfp_t gfp);
>  	bool (*release_netmem)(struct page_pool *pool, netmem_ref netmem);
> +	bool (*hand_off)(struct page_pool *pool, netmem_ref netmem);

[Severity: Low]
This isn't a bug, but could this member get a comment or kernel-doc
describing its contract?

Several new comments send the reader here as the reference. The struct
net_iov @mp_hand_off kernel-doc points to netmem_mp_hand_off(). The
comment above netmem_mp_hand_off() points to
&memory_provider_ops.hand_off. So do the comment above
page_pool_hand_off() and the updated comment on
net_mp_niov_set_page_pool(). But the member itself has no comment, and
nothing under Documentation/ covers it. That is still the case at the
end of the series.

The patch creates obligations for a provider that are written down only
in the commit message, or not at all:

- What true and false mean: taken, or declined so that normal recycling
  continues.
- The calling context: never hard IRQ, and for the AF_XDP provider only
  the single owner of the queue.
- The callback is required once a provider sets niov->mp_hand_off,
  because page_pool_hand_off() calls pool->mp_ops->hand_off without a
  NULL check.
- pp_ref_count is left at 1.
- The core skips page_pool_dma_sync_for_device() for a handed-off niov,
  so the provider has to sync it before reuse.
- The provider must later call net_mp_release_page_pool(). Otherwise the
  pool's inflight count never reaches zero, and page_pool_release_retry()
  keeps reporting a stalled shutdown.

The only provider in the series, xsk_mp_hand_off() in net/xdp/xsk_mp.c,
does follow these rules. A future provider author would have no in-tree
statement of them, though.

[ ... ]

> diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> index 1624c3f4f93db..78a1873db406e 100644
> --- a/net/core/page_pool.c
> +++ b/net/core/page_pool.c
> @@ -836,6 +836,15 @@ static bool __page_pool_page_can_be_recycled(netmem_ref netmem)
>  	return likely(page_ref_count(page) == 1 && !page_is_pfmemalloc(page));
>  }
>  
> +/* A memory provider takes back a free net_iov it marked, see
> + * &memory_provider_ops.hand_off
> + */
> +static bool page_pool_hand_off(struct page_pool *pool, netmem_ref netmem)
> +{
> +	return unlikely(netmem_mp_hand_off(netmem)) &&
> +	       pool->mp_ops->hand_off(pool, netmem);
> +}

[ ... ]

> @@ -1347,7 +1364,8 @@ bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr)
>  }
>  
>  /* Associate a niov with a page pool. Should follow with a matching
> - * net_mp_niov_clear_page_pool()
> + * net_mp_niov_clear_page_pool(), or net_mp_release_page_pool() for a niov
> + * that its provider takes back, see &memory_provider_ops.hand_off
>   */

[ ... ]

> @@ -1368,3 +1386,36 @@ void net_mp_niov_clear_page_pool(struct net_iov *niov)
>  
>  	page_pool_clear_pp_info(netmem);
>  }
> +
> +/**
> + * net_mp_release_page_pool() - account niovs that left their page pool
> + * @pool: page pool that the niovs were taken from
> + * @nr: number of niovs
> + *
> + * Accounts @nr free niovs that only the provider holds, as a hand-off
> + * leaves them, as released from @pool, as page_pool_return_netmem() would,
> + * without calling the provider. They keep their page pool info: the
> + * provider gives them to a page pool again with net_mp_niov_set_page_pool(),
> + * or to @pool with net_mp_hold_page_pool(). Not traced per niov.
> + *
> + * @pool may go away at once, as the niovs may have been its last.
> + */
> +void net_mp_release_page_pool(struct page_pool *pool, u32 nr)
> +{
> +	atomic_add(nr, &pool->pages_state_release_cnt);
> +}
> +
> +/**
> + * net_mp_hold_page_pool() - account niovs that their page pool takes again
> + * @pool: page pool whose info the niovs still have
> + * @nr: number of niovs
> + *
> + * Accounts @nr niovs that net_mp_release_page_pool() released from @pool as
> + * held by @pool again, as net_mp_niov_set_page_pool() would. Called where
> + * @pool allocates, from &memory_provider_ops.alloc_netmems. Not traced per
> + * niov.
> + */
> +void net_mp_hold_page_pool(struct page_pool *pool, u32 nr)
> +{
> +	pool->pages_state_hold_cnt += nr;
> +}

[Severity: Medium]
The kernel-doc says @pool may go away at once after this call, as the
niovs may have been its last. atomic_add() is a void RMW, though, and
it has no ordering at all (see Documentation/atomic_t.txt).

On weakly ordered machines such as arm64, powerpc or riscv, the
provider's earlier accesses can become visible after the increment of
pool->pages_state_release_cnt. Those accesses include reads of
pool->mp_priv and stores to provider and niov state. Examples are
niov->mp_hand_off, niov->mp_state, and the returned-list bookkeeping
that the AF_XDP provider does later in the series.

On another CPU, page_pool_release_retry() calls page_pool_release(),
which reads the counter with a plain atomic_read() in
page_pool_inflight(). The producer_lock lock/unlock that follows gives
no synchronization edge here, because net_mp_release_page_pool() never
takes that lock. If inflight reads as zero, __page_pool_destroy() calls
pool->mp_ops->destroy() and frees the pool. The releasing CPU may still
have accesses in flight to the pool, or to provider state that
destroy() tears down. That is a use-after-free window on teardown.

This mirrors the existing atomic_inc_return_relaxed() in
page_pool_return_netmem(), so the same question may apply there. The
new helper widens it, though: it is called from provider code that
touches shared state right before the release.

Would atomic_add_return_release() work here, or smp_mb__before_atomic()
ahead of the atomic_add()? It would need to pair with acquire ordering
on the inflight check before __page_pool_destroy(). Or is there an
ordering edge in the AF_XDP provider that I am missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
