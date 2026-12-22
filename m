Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945062;
	b=0/KFIcUAN9hitxzik+mhdEiYjiC1D0dxH1F53iEsuamHAVYwplWXp1mOc9hSB4SUi+0a
	 mQG+APcBEmtANehzKpfjEdU1AfLZAI+h6hQkId/nxge+wub8oVbblkluNUErJswW3SP5Q
	 EH32+Wep/RQFzLz7NemXHORW9P7ua/ZAGsca8zjLHOq+lsliDNB64VphUkovm03yTpnI7
	 Cokh3xwV33f/6QqKGYtm2qRzPHZS8m1FC8wsVYKxT8OxNFYWfNVq9jAJo97vpc1hTf8rS
	 b/qaN5U43tLFHdN2MW1WFS3lCkUNGSAoKODfjgYd5n+xv2uIMAb+nRtv5RbupR+D39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eZGEUMQXDU1lc9qLAZPCnwldIrsevuOONFV1xFp4MNs=;
	b=Td858bynUfpBd2yABtYJjOdZlAp0JccZqZvurcPBKmRb/D5ygrNbP3t206a/cWDnA9fw
	 8V046BsAqA7n7r2bNEljqzhoBrwsIglhaYlS4o1BticdFcB4lyv5BIz7HC1Z+o9/3niGX
	 s3YeybGbFr1lnuzhAhOf4B3JWq7pHNNB207FEgwtoohMaL9u3Jwgr4kedMRxIgzRgsmSF
	 PF+51hmuzZWBE8dt6wLTPrnt5g1DIFW2zxuvg9HY/sPX7uwka5TlrbjgGAS3p5AIyGgIW
	 WZSrVllZWolrywkdQhcGSWKE+Zwe5Zppp8uqOdXC9NxBxN8el15eZJpqcbv3iJSBaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXgFwvOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00575606A33A;
	Tue, 22 Dec 2026 13:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXgFwvOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC331F000D9;
	Tue, 22 Dec 2026 13:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945061;
	bh=eZGEUMQXDU1lc9qLAZPCnwldIrsevuOONFV1xFp4MNs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=mXgFwvOI41zwT7nbjgiUa1w7tUv9j+R+6rbqovCjp4AegHC34ZWa+4MsBd6/QURjS
	 pHRfDXwHLylQCalmlcIAt7SQKSNBOZ1M0xAtzg5pO7Wf1lGRfNOXqgfyxsC22SoO97
	 qkqBNNYKIaZu+8L5OjMJdi8t6ZThawKo6S4CoLNRSuiwxVpEro5lBeuouzkbpaU7GG
	 InrXLaX9MIukLWft0O2apsJLhTGboXmE3iNepUveVc6x9vvTzP3jta65stt8V5DPTe
	 Op4yPoTtz9KVXZ4g6duGsbXssUBih+dhy9beDbQT798QdqOg8RRmP4ry6YhyIG6adP
	 kHUWi8JN6/JAQ==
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
Subject: Re: [PATCH net-next v3 07/15] xsk: Receive with explicit chunk return
In-Reply-To: <179788554652.3133.4550513923982764833@kernel.org>
References: <20261218133846.1145413-8-bjorn@kernel.org>
 <179788554652.3133.4550513923982764833@kernel.org>
Date: Tue, 22 Dec 2026 14:10:58 +0100
Message-ID: <87o6adlau5.fsf@all.your.base.are.belong.to.us>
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
> Is WRITE_ONCE() enough here, now that rxq->napi has a lockless reader
> that dereferences it?
>
> xsk_mp_wakeup() loads rxq->napi with READ_ONCE() under
> rcu_read_lock() and passes it straight to napi_schedule(). That reads
> and updates napi->state and links napi->poll_list into the per-CPU
> poll list.
>
> The comment added to struct netdev_rx_queue says when the NAPI may be
> freed. It does not say what orders the NAPI's initialization before
> the pointer becomes visible. WRITE_ONCE() only keeps the compiler from
> tearing the store; it does not order earlier stores before it.
>
> netif_napi_add_weight_locked() sets NAPI_STATE_SCHED,
> NAPI_STATE_NPSVC and NAPI_STATE_DISABLED with plain set_bit(). The
> release in list_add_rcu() inside netif_napi_dev_list_add() orders
> those stores before the dev->napi_list update. It does not order them
> before a later store to rxq->napi.
>
> Drivers then publish the NAPI with netif_queue_set_napi(), some of
> them before napi_enable(), as bnxt_init_one_rx_ring() does. On arm64,
> powerpc or riscv a waker could see the new pointer while napi->state
> still reads stale, which is zero for a freshly allocated NAPI.
> napi_schedule_prep() would then succeed and queue a NAPI that is not
> set up yet.
>
> A similar question applies to driver state set just before the
> publish. One example is MLX5E_RQ_STATE_ENABLED, set in
> mlx5e_activate_rq() just before mlx5e_activate_channel() calls
> netif_queue_set_napi(). If a wakeup schedules the NAPI before that bit
> is visible, can the refill it asked for be lost?
>
> The window is narrow and needs CAP_NET_ADMIN to set up. Still, this
> patch is what turns the pointer into a lockless publication.
>
> Would smp_store_release() in netif_queue_set_napi() be enough here,
> pairing with the address dependency after the READ_ONCE() in
> xsk_mp_wakeup()? Alternatively, rxq->napi could become __rcu, using
> rcu_assign_pointer() and rcu_dereference(), though that touches every
> reader of the field. Either way, could the comment in struct
> netdev_rx_queue state the ordering rule too?

I think so. I'll do that, and add the ordering rule to the comment...

> [Severity: Medium]
> Does this need to wait out the grace period with RTNL and the instance
> lock held?
>
> xsk_mp_release() takes rtnl_lock() and netdev_lock_ops(dev) and then
> calls xsk_mp_del_sock(). That function clears mp->xs and calls
> synchronize_net(). With RTNL held, synchronize_net() takes the
> expedited path:
>
> net/core/dev.c:synchronize_net() {
> 	might_sleep();
> 	if (from_cleanup_net() || rtnl_is_locked())
> 		synchronize_rcu_expedited();
> 	else
> 		synchronize_rcu();
> }
>
> So every close of a receiving socket on an explicit-return UMEM sends
> expedited grace period IPIs to all CPUs. Meanwhile every other RTNL
> user on the host, and every ops-locked operation on this device, waits.
>
> Right after the locks are dropped, xsk_release() calls
> xsk_unbind_dev(), which calls synchronize_net() again. Each close
> therefore pays for two grace periods back to back.
>
> An application with one socket per queue pays this once per queue on
> exit, serialized on RTNL. With 64 or 128 queues the stall adds up.
> Before this patch, xsk_release() never took RTNL and waited for a
> single normal grace period.
>
> Once mp->xs is NULL, mp->rx_taken stays set, so xsk_mp_add_sock() can
> never install another receiver. Could xsk_mp_del_sock() only clear
> mp->xs under the locks?

Hmm, yes. Nobody looks at mp->owed once mp->xs is NULL. If the notifier
already unbound the socket, xsk_mp_stop() has cleared mp->xs and waited.

So I think both the wait and the mp->owed =3D 0 can go.


Bj=C3=B6rn
