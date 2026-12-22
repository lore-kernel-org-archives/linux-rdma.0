Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944923;
	b=k1KYFfycDxtuptlCb+gjtrtxXm+MOrxQnUwMmuLgm8fhaMSgiDdDq9GJN/tjQJeZB8pI
	 pm3NAaHjXtNxBm3TkhZKBe8bdR/KpROd0BvJbHNHTOqQBbIT8gYsSADfT1N0fPHXrKhyl
	 pWZ1KQMs0FYmGtcTBnnjCZPM2HmoxvyM34Tvn/aefKldksfsYM2iAbnfOK9/eZOGFPLJe
	 nLfyS7gLAkbVSszmTZ+fLD6ctaZ8n6PwI3WBA7J4LRoI2Jgd0W2/tn7NIof4L+vtn8s/c
	 jicQd2RMcXm6/9+FiUTrz//bUwufHhshhzLdKOUrKJhxSUm8zQq/9iohoIE+Q5+smAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3kRROiWjQYdSlI/egzWqBks6eLkM2IypRJk6m1CS7jk=;
	b=rt33xSjhak3b7t/lms5YCsiMZmnQHNVE+jfsz1MjhKwlgf1SfHo0bJzOb8WeGhPDN7lJ
	 /iVqsRrED9YvESsPzoZKrn+U6A7k0xtV/KMSlVzQCkse4lylJ8yepDIwadNTCCNzASvys
	 Ne1bCAgpkRBtx+h5VEL322YwudjjX2UVavI6OC4eLmKk189PobY/R57x2iW7j51DLsZ+k
	 NDMdAr8yewMBq/tJATpFyGLYHoibV98PFLt1a0wBiaKlefIkZSvpilV8p21dFOZFAD9XF
	 gRJblglTxsuXyQTHh/m7f6/iEGPDjzvicZJXgS4/K60JxQ0+WNEuUDmPkthlSGIvYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0CWTKaY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27473606A31A;
	Tue, 22 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0CWTKaY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4379B1F000D9;
	Tue, 22 Dec 2026 13:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944922;
	bh=3kRROiWjQYdSlI/egzWqBks6eLkM2IypRJk6m1CS7jk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Z0CWTKaYCYjE1VrI29gld83/TtqKFG4SQUZ16AyPzzCTAvZsizWEaim/eroUl9l4l
	 u1mK4ciK1iME75Q5EEkHNlKb21XK6NkRCfFWYGHki52oKHzWicjaRWU4Jl+esBdiEx
	 HvWkZNZvGZTn5EnxZ0h31K2ye8qWAij/d0B6XgDO3/Rs/d1sSqeELQ38Hk2pV6tjUQ
	 npjKaITw4EhXOo+zKFA0z1zKHQyCaJTassCe7hpXHEWiC7v3j8GkPE7pAoAOMlo9iz
	 wZ5YQWBkzsiERk/PKgUJ2Yh8bUTrAy7Ba64B1hyu5YLrUvS9arINbyBaOwRUlbI0UV
	 JeCtLC9HRSQNA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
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
Subject: Re: [PATCH net-next v3 05/15] xsk: Back a queue's page pools with
 UMEM chunks
In-Reply-To: <179788554348.3133.15115888943748036040@kernel.org>
References: <20261218133846.1145413-6-bjorn@kernel.org>
 <179788554348.3133.15115888943748036040@kernel.org>
Date: Tue, 22 Dec 2026 14:08:40 +0100
Message-ID: <87tsk5laxz.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> [Severity: Medium]
> xsk_mp_take_fill() moves up to PP_ALLOC_CACHE_SIZE entries from FILL
> into pp->alloc.cache. xsk_mp_take_released() then tops up to
> min(XSK_MP_RESERVE, PP_ALLOC_CACHE_SIZE), which is the whole cache on
> 16K and 64K page kernels. When xsk_mp_alloc_netmems() then hands out
> cache[n - 1], pp->alloc.count can be left at PP_ALLOC_CACHE_SIZE - 1.
>
> The page pool makes the cache twice PP_ALLOC_CACHE_REFILL so that a
> refill leaves half of it free for direct recycling from NAPI. The
> other refillers all stop at PP_ALLOC_CACHE_REFILL:
> __page_pool_refill_alloc_cache(), the slow path, devmem and io_uring
> zcrx.
>
> With the cache filled to the top, page_pool_recycle_in_cache() finds
> it full after a single recycle. Every further XDP_DROP then goes to
> the ptr_ring under its producer lock. For this provider that is the
> hot path, because the core turns every verdict that would build an skb
> or a frame into a drop.
>
> It also doubles the burst of dma_sync_single_range_for_device() calls
> per refill on non-coherent devices.
>
> Was the full cache intended?

No, it should stop at PP_ALLOC_CACHE_REFILL like the others. I'll change
it (if the numbers agree).

[...]

> [Severity: Medium]
> xsk_mp_stop() waits in synchronize_net() every time, and all its
> callers hold RTNL and the instance lock.
>
> On unregister, dev_memory_provider_uninstall() calls
> xsk_mp_uninstall() for each bound queue. That is one grace period per
> queue, after unregister_netdevice_many_notify() has already waited for
> one.
>
> The NETDEV_UNREGISTER notifier then runs xp_clear_dev() and
> xp_clear_dev_all(). Since xsk_mp_uninstall() leaves pool->mp set,
> __xp_clear_dev() goes through xsk_mp_unbind() and xsk_mp_detach() into
> xsk_mp_stop() again. It waits once more, even though mp->rxq and
> mp->fq are already NULL by then.
>
> Now put a socket on each queue of a 64 or 256 queue NIC. Unregister
> holds RTNL across two grace periods per queue. Closing the sockets
> adds one more per queue in xp_release_deferred(), also under RTNL.
> devmem, io_uring zcrx and the classic zero-copy teardown do not wait
> for a grace period on these paths.
>
> Is the second wait needed only for readers of pool->mp in xsk_wakeup()?

Ya, rxq, fq and xs are already NULL by then. There's no need to wait
twice. I'll free the provider with RCU instead.

[...]

> [Severity: Medium]
> If netif_mp_open_rxq() fails, xsk_mp_detach() undoes the provider and
> the DMA map. It does not clear the XDP_RING_NEED_WAKEUP bit that
> xsk_set_rx_need_wakeup(pool) set in pool->fq->ring->flags a few lines
> up, so that bit stays set.
>
> pool->fq is the socket's fq_tmp. On this error xsk_bind() only
> destroys xs->pool, which leaves the socket in XSK_READY with its FILL
> ring still attached.
>
> Now take a later bind of the same socket, say with a regular UMEM in
> copy or classic zero-copy mode. It gets a fresh pool with
> cached_rx_need_wakeup of 0, while the ring still advertises
> NEED_WAKEUP. xsk_clear_rx_need_wakeup() returns early when
> cached_rx_need_wakeup is 0, so the stale bit is never cleared. From
> then on the ring flag and the cached state disagree.
>
> Should this error path call xsk_clear_rx_need_wakeup(pool) before
> xsk_mp_detach()?

Yes. A socket with its own UMEM can only rebind with explicit return,
which sets the flag anyway. After a failed shared UMEM bind it can end
up in copy mode with the flag stuck, though. I'll clear it.


Bj=C3=B6rn
