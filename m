Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944691;
	b=XQRJ+IfMhu8ijzOdO8RFjyrBJNL/JrC2J3noYmYxcEHGyWxhRQ+U7OW3y4eF1MNzIBfu
	 dyp4OfQpbPXlTWV3KvchjUSF3gZQt7bfUvo6VH3+vtekHOIm9sVf6tM/3HGdAG8hDfRPm
	 tD/+ntcr91U5ylDnqFUGSbpnIdA4hl2pEIOAwi+ZyqyIRsFsB5IAXnK402i9p3xd92RGZ
	 HOz4S1JMLrVIGNn1uL/k+PBg6GfiUVDHZEhyI+PnZyh1SPcKi1ueAFfmPrsQryTthNJq/
	 5yN2WBwHjTSrxWwMplhRgzqy21PK5kXpm3OQIHxmeqE8FU3uAS/gbN6tdN9MA0sGU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N7rJg2IA7OC4ytAVSPlBzwDNwZqZ/Wh9xfewyYu4ECs=;
	b=4k1uG1eoEMmQRoATnjl9UYJSYyuQq/dylg7H6uUU5dmeWTV+XiIhSgcrKJnqnkFVzH1z
	 EYWMSfG2nkNY4PzdtGifdcIEE2//aSr/ap0Hd2fnvP035Buy3+PQhT8xWzdR0tQYwSKz0
	 nAoQXgsRQiMZonoMZBnN9VsmM17yXNEPJiYqsK5C4KzMndonfD2iPG9ShL0W+ijJVd99W
	 D5P7kx25vG6iQz2KrgwHmReleW/6lcViDwLujjbx455HiMqbJ44BDoABmPEL159v6c5X4
	 JUJ0Rz0/vQa6lmNbqfV48/6nuJ1WFKVJ0jJNagR+MjMEsRV4AY9bUIO7rpPEMkduihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtZMgW2t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D69606A31A;
	Tue, 22 Dec 2026 13:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtZMgW2t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E431F000D9;
	Tue, 22 Dec 2026 13:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944690;
	bh=N7rJg2IA7OC4ytAVSPlBzwDNwZqZ/Wh9xfewyYu4ECs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FtZMgW2t7AojKhlJCO9TRR+kDu6HrgMM95ezaDX51Jjw41bdLc5nINcTyD2TWAVqz
	 MNOrK7kDE+QFpS2ZHXefYiCRLwBBclfU3fODwmIHqpZGhEHd8mfTi5uHldCobXGwV1
	 oz+lc78c+1KPlHmcAhluz1hRon3kXB2Yqt1Z5J0Y+KabmR+cf4WkegEV+YzZqoq+s4
	 1l0ivS5hX3fZOsfN0F5znxDVALO3G7XfCfssL56bOEsq0nbQeAY9dbQJrYVgw3C0ry
	 lCvHhTgw6qSd9ypn0HA8dK3ZaSwMzMAIeC6hoxSanW9gpZBDbTL9mWoBn/V+g+bJJ/
	 X/BZq9Dc02qbA==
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
Subject: Re: [PATCH net-next v3 03/15] page_pool: Let memory providers take
 back net_iovs
In-Reply-To: <179788554042.3133.12321049884450664259@kernel.org>
References: <20261218133846.1145413-4-bjorn@kernel.org>
 <179788554042.3133.12321049884450664259@kernel.org>
Date: Tue, 22 Dec 2026 14:04:48 +0100
Message-ID: <874ic5mpov.fsf@all.your.base.are.belong.to.us>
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
> The kernel-doc says @pool may go away at once after this call, as the
> niovs may have been its last. atomic_add() is a void RMW, though, and
> it has no ordering at all (see Documentation/atomic_t.txt).
>
> On weakly ordered machines such as arm64, powerpc or riscv, the
> provider's earlier accesses can become visible after the increment of
> pool->pages_state_release_cnt. Those accesses include reads of
> pool->mp_priv and stores to provider and niov state. Examples are
> niov->mp_hand_off, niov->mp_state, and the returned-list bookkeeping
> that the AF_XDP provider does later in the series.
>
> On another CPU, page_pool_release_retry() calls page_pool_release(),
> which reads the counter with a plain atomic_read() in
> page_pool_inflight(). The producer_lock lock/unlock that follows gives
> no synchronization edge here, because net_mp_release_page_pool() never
> takes that lock. If inflight reads as zero, __page_pool_destroy() calls
> pool->mp_ops->destroy() and frees the pool. The releasing CPU may still
> have accesses in flight to the pool, or to provider state that
> destroy() tears down. That is a use-after-free window on teardown.
>
> This mirrors the existing atomic_inc_return_relaxed() in
> page_pool_return_netmem(), so the same question may apply there. The
> new helper widens it, though: it is called from provider code that
> touches shared state right before the release.
>
> Would atomic_add_return_release() work here, or smp_mb__before_atomic()
> ahead of the atomic_add()? It would need to pair with acquire ordering
> on the inflight check before __page_pool_destroy(). Or is there an
> ordering edge in the AF_XDP provider that I am missing?

Right, the comment promises more than atomic_add() gives. I don't see a
path where the provider goes away at that point today, but I'll add
smp_mb__before_atomic(). The destroy side frees only after it has read
the count, so that side should be fine.


Bj=C3=B6rn
