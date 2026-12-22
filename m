Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945305;
	b=UnsKKtbhTtiMr+g4mN4DNVwBiEiZ5iLB8K+DFCRxZPX7vt9hlpEhHNlQ9fLfJPzOjwqJ
	 DI3Fq9gmiTP1ibrURcnq6ttXkNPrJ5HF1sHQmfJdM/g5+cHBJiE1CbUxJBf866YfyBIyr
	 +ncUnT4iTuivY2oH9qoGlvq3/zSlUSpi8ydcCKjNwfvC0ZKAAAimJ9JpCFxWnuF6vnutW
	 XOdA1GlQ6EFlQfxCUD2ocSRQYOn8urwAjGBCQRMBlRRsu9FQAfLBuyzoJw5MbDJYUw+vx
	 4bsWCXazdvZwjQMBx77giFf5GTdmwg1mplji0osZUONpK2mWsHnxbN86PzSJoSzBGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ev5LMwP8cESudifsoKomLmYk1ZShH8Tswg+FFCUyjRk=;
	b=q1BSuX5tbpxRmO8Ywv6y4kRFgt3RjAkPGsKq0l/HexMC7a1v6Wu304ThwI6HuiORzf5u
	 qA66Fe0Efzwd1jg6caVzThk2hyAbhMQKvPMj3ETNt/FNMfxq7P0qBRwRF1BPOlFws5Jun
	 T7jFQZgsNKf9AdDQ19wSuEbmUFPp4zueuuwbueMONhNiGasT4zD0Raio1/3tLQ0LI0MMy
	 PoNEXF+KWeM58arWoQclcLp9KOY1B5H/MCWE0jGI744FxWeUeNLaBqWuJ4fO0VnGFi7ax
	 5QVL4vw1keL6lIS/JtVIqHlazXoyB02oBna3Gr76rUZFDdXxL28GVxw9eKOsIhhSDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le281H0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6F3606A336;
	Tue, 22 Dec 2026 13:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le281H0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2510B1F000D9;
	Tue, 22 Dec 2026 13:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945304;
	bh=Ev5LMwP8cESudifsoKomLmYk1ZShH8Tswg+FFCUyjRk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Le281H0FcxyxYYCXohekge17t8/NK3IgnZDZ3ZMdXZ0fKkdtjDuDuZrUcqAyqz6FA
	 2KDcqaYlClsWLelNINU5IqmvmX5shpvH6ZTTpqUg2WlvrP8F0WkCbGHfRU3pk5f4YT
	 RShXVI6zi/68xikoPhOhwPrLvjrMi7V1qRBjioMD+O3+1u0OkFReRD3T+AC1DwxIAa
	 R8N7ulfw9UHsjnA0KzclVydp/d4cu6OaxZWhnH3C8skplaWYdYKh72MOlrQLZYFdaE
	 KZ2WocAl7XHwyPSg6SLU6zii4JIoOUGE71V2XqAPIzM5DYiS58A8BKRRhtLv81lcNG
	 5GkJi6aWaLuQw==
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
Subject: Re: [PATCH net-next v3 09/15] eth: fbnic: Receive into AF_XDP
 memory providers
In-Reply-To: <179788554971.3133.4930149003914901422@kernel.org>
References: <20261218133846.1145413-10-bjorn@kernel.org>
 <179788554971.3133.4930149003914901422@kernel.org>
Date: Tue, 22 Dec 2026 14:15:02 +0100
Message-ID: <87jyl1land.fsf@all.your.base.are.belong.to.us>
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
> This flag commits fbnic to refilling the rings only from NAPI softirq
> context or with the netdev instance lock held, as documented for
> PP_FLAG_ALLOW_XSK_NETMEM in include/net/page_pool/types.h. Does the
> netpoll path keep to that?
>
> fbnic does not set IFF_DISABLE_NETPOLL, so with netconsole attached,
> netpoll_send_skb() -> netpoll_poll_dev() -> poll_one_napi() can call
> fbnic_poll(napi, 0) with interrupts disabled from process or hardirq
> context, and without netdev->lock.
>
> fbnic_clean_twq() already skips its page pool work for a zero budget,
> but fbnic_poll() still calls fbnic_clean_rcq() with budget 0. That
> skips the completion loop, but then still refills both rings:
>
> 	fbnic_fill_bdq(&qt->sub0);
> 	...
> 	fbnic_fill_bdq(&qt->sub1);
>
> When a BDQ has free slots and the pool cache is empty, which is normal
> once the AF_XDP FILL ring has run dry, fbnic_fill_bdq() ends up in
> page_pool_dev_alloc_netmems() -> xsk_mp_alloc_netmems(). There napi is
> in_softirq() && !in_hardirq(), which is false here, and netdev->lock is
> not held, so the lockdep_assert_once() in xsk_mp_alloc_netmems() fires.
> That function also skips its rx_need_wakeup update on this path, so
> the flag userspace sees can be left stale.
>
> netpoll_poll_lock() still serializes this against the regular NAPI
> poll, so this looks like a lockdep splat and wrong wakeup accounting
> rather than corruption. Would it be enough to skip
> fbnic_clean_rcq(), or at least the BDQ refills, when fbnic_poll() runs
> with a zero budget?

Ya, and this is an existing issue with zcrx, so I'll send that fix to
net on its own.

> [Severity: High]
> With PP_FLAG_ALLOW_XSK_NETMEM set, an AF_XDP provider can now back an
> fbnic queue. Can that provider end up on a queue index above
> dev->real_num_rx_queues?
>
> While the device is down, fbnic can leave real_num_rx_queues larger
> than fbn->num_rx_queues. fbnic_netdev_alloc() allocates the netdev
> with FBNIC_MAX_RXQS queues and calls fbnic_reset_queues() with
> default_queues, but never calls netif_set_real_num_queues().
> fbnic_set_channels() on a down device also only updates
> fbn->num_rx_queues.
>
> xsk_mp_bind() and netif_mp_open_rxq() check queue_id only against
> dev->real_num_rx_queues. So with a native program attached and the
> device down, a provider can be bound to a queue_id with
> fbn->num_rx_queues <=3D queue_id < real_num_rx_queues. The temporary pool
> built by fbnic_queue_mem_alloc() through fbnic_alloc_qt_page_pools()
> accepts it, and dev->_rx[queue_id].mp_params is installed. The next
> fbnic_open() -> __fbnic_open() -> fbnic_set_netif_queues() then shrinks
> real_num_rx_queues to fbn->num_rx_queues without looking at that queue.
>
> When the socket is closed, xsk_mp_unbind() calls netif_mp_close_rxq(),
> which returns -EINVAL from this check and leaves mp_params in place:
>
> 	if (WARN_ON_ONCE(rxq_idx >=3D dev->real_num_rx_queues))
> 		return -EINVAL;
>
> xsk_mp_unbind() still goes on to xsk_mp_detach() -> xsk_mp_put(), which
> frees the struct xsk_mp. If the channel count is later grown past
> queue_id, page_pool_create() from fbnic_alloc_qt_page_pools() reaches
> page_pool_init(), which takes the stale mp_priv from
> __netif_get_rx_queue() without a real_num_rx_queues check, and
> xsk_mp_init() reads and refcounts the freed object.
>
> Even before the close, the hidden provider defeats the new checks.
> dev_has_xsk_mp() scans only below real_num_rx_queues, so
> dev_xdp_attach() lets the native program be detached, and the BDQ
> growth check in fbnic_set_ringparam() does not fire. In
> fbnic_set_channels() and __fbnic_open(), fbnic_alloc_resources() also
> runs before fbnic_set_netif_queues() raises real_num_rx_queues, so
> netif_rxq_has_xsk_mp() returns false here for such a queue and
> pool_size is not the fbnic_bdq_pages() value, while page_pool_init()
> still attaches the provider.
>
> Part of this sits in the core, but this patch is what makes it
> reachable on fbnic. Should fbnic keep real_num_rx_queues in sync with
> fbn->num_rx_queues while down, or refuse to drop below a queue with a
> bound provider?

The former. This is not new with the series, io_uring zcrx hits it too.
I have a fbnic fix for it [1] that needs a respin.


Bj=C3=B6rn

[1] https://lore.kernel.org/netdev/20261002125617.409447-1-bjorn@kernel.org/
