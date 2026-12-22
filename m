Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945557;
	b=Ust3cQkO2URNcUrtC/I4KFk/izfSwf569you7hRSSSg0wA13I+JOK2Einvl7IwWxh6eU
	 HA8EaSCt7BeQMLmZ2WmC4jCZ6xJvvaCOXQcrqpgWsXQx+9XPphLxEb6kUH9ivU2xuwYd1
	 alUiokdN1YHXWkjHPbP1Mm5iqyJlqbA8YpxwMueghF397G9UVABnVE9SuTgT9mQtAYMrH
	 MPt3R7iLbO3ZkIQ6nbjiR8LtuvAMTIAeOzFUUQVnQi8tRhepRudxCHhCZkRuYNnkEcTym
	 b9VfqCVLrwOpTbLIhBUy2N9aDabuRHMRdWAMTJaQSBkmeyYCYSeNBn4lMoTDjZ7OOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vv64WcrG41TjtCKW2sP4I1hQD14XhI9lebYx3Tn90yU=;
	b=zdGpmdt4q194XE+icvTbn9f9eyY9AQp7SbdfIBwF0tNhW4KyxrS7KxSOI7vhsxOjRVsK
	 Kf/eeuift83GtUQIwvhit9AoOxJxFL5F069sI7/W9e+BklAhlcIT4QrEU2Ydqa274KVCK
	 7G155/zqPumaxpTxedGjwOSxtYcV+S6Y0dnAKPHYpeqW6yZOrr91x/5puQ0aDZaw7qc5z
	 NamgooCh8oHnLd46UbgRsDzGbY/Fzj3BI1qm099mev8Izemc2cY/GWd0APmVK2/0K/zK6
	 vMYxWNorRbz92z24gPdY934Zzg4AGhsN4C2YuRyvxv0IByJHp3xN+EkaOtckYYow+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCp6kIcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC3D606A31A;
	Tue, 22 Dec 2026 13:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCp6kIcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711EC1F000D9;
	Tue, 22 Dec 2026 13:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945557;
	bh=Vv64WcrG41TjtCKW2sP4I1hQD14XhI9lebYx3Tn90yU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=HCp6kIcft3NA5KF+/C9M5YfG2w6VrY7wq1JWU3VLx2rS4oHp8ZDBrsHOIV3/tR2Ry
	 qeyto5LnDoxrUxwM8K6Qcp4Jc+r4fMs1oeF9JfTS656Y4yQBXa+Cl+okq7fLWMcqnp
	 Eg0ZztTEpIKJayH4rR4fvieB2OwzR9XbiwDgIzi/piioCnBQQurtWtS7mACrjG6B/h
	 3+TmkJMuMZqIXYI/vXr9b6ULGo+xd6h080ErW9tkO2QtSlYs1UC0ok/jI1OjmOm6sF
	 S7r7V+XIoji4OW2giVXb5b1G4gy9XUIleotyr3K9k/MuXXYr7b+vyJlB5AVrul3VPg
	 WgXAiINVMvQlA==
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
Subject: Re: [PATCH net-next v3 12/15] net/mlx5e: Receive into AF_XDP memory
 providers
In-Reply-To: <179788555318.3133.5729192796412631236@kernel.org>
References: <20261218133846.1145413-13-bjorn@kernel.org>
 <179788555318.3133.5729192796412631236@kernel.org>
Date: Tue, 22 Dec 2026 14:19:14 +0100
Message-ID: <87cxqtlagd.fsf@all.your.base.are.belong.to.us>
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

> [Severity: High]
> The commit message says a devlink eswitch mode change bypasses the
> new checks and leaves the queue on system pages that the socket
> drops. Is that the whole story when the provider is bound on a queue
> other than 0?
>
> mlx5_devlink_eswitch_mode_set() does not look at dev_has_xsk_mp(), so
> a switch to switchdev goes through esw_offloads_start() ->
> mlx5e_vport_uplink_rep_load() -> mlx5e_netdev_change_profile(). The
> uplink rep profile then runs mlx5e_build_rep_params(), which sets
> params->num_channels to MLX5E_REP_PARAMS_DEF_NUM_CHANNELS. After that,
> mlx5e_attach_netdev() -> mlx5e_num_channels_changed() shrinks
> real_num_rx_queues to 1.
>
> Nothing touches dev->_rx[q].mp_params for q >=3D 1 along the way, so
> mp_priv still points at the struct xsk_mp. Because dev_has_xsk_mp()
> only scans up to real_num_rx_queues, it now returns false. The XDP
> detach and cyclic RQ guards from this patch therefore stop applying
> as well.
>
> When the AF_XDP socket is then closed:
>
> xsk_mp_unbind()
>   netif_mp_close_rxq()  <- WARN_ON_ONCE(rxq_idx >=3D real_num_rx_queues)
>   netif_close()
>   xsk_mp_detach()
>     xsk_mp_put()
>       xsk_mp_free()
>
> netif_mp_close_rxq() returns -EINVAL before it clears mp_params, but
> xsk_mp_unbind() frees the struct xsk_mp anyway. That leaves
> dev->_rx[q].mp_params.mp_priv dangling.
>
> real_num_rx_queues can later grow back above q, for example through
> ethtool -L or a switch back to legacy mode. Opening queue q with an
> XDP program then reaches page_pool_create() -> xsk_mp_init() with the
> freed mp_priv. Unregistering the netdev reaches
> dev_memory_provider_uninstall() -> xsk_mp_uninstall() ->
> xsk_mp_stop() on the same freed object. Either path is a
> use-after-free.
>
> This needs CAP_NET_ADMIN, but it is a deterministic sequence of
> ordinary admin commands. The result is heap corruption, not just
> dropped packets.
>
> Should mlx5_devlink_eswitch_mode_set() refuse with -EBUSY while a
> provider is bound, the way the other paths in this patch do?

I think so, and you're right that the commit message only holds for
queue 0. I'll fix that. I think devmem and io_uring zcrx have the same
problem, so this should be a net fix for all providers.

Nvidia/Mellanox folks: would refusing the mode change work for you?

> [Severity: Medium]
> This check runs on bind, and it also runs on the restart that removes the
> provider when the AF_XDP socket is closed. What happens if PTP RX, TX port
> timestamps or HTB offload is turned on after the bind?
>
> The new mlx5e_xsk_mp_busy() guard is used only in
> set_pflag_rx_striding_rq() and mlx5e_xsk_mp_rq_grows(). I don't see a
> similar check in mlx5e_hwstamp_config_ptp_rx(), set_pflag_tx_port_ts() or
> the HTB setup path. So it looks like these features can be enabled while a
> provider is bound.
>
> If the socket is closed after that, the unbind goes through:
>
> xsk_mp_unbind()
>   netif_mp_close_rxq()
>     __netif_mp_close_rxq()
>       netdev_rx_queue_reconfig()
>         mlx5e_queue_mem_alloc()  <- returns -EOPNOTSUPP
>
> __netif_mp_close_rxq() treats only -ENETDOWN as benign:
>
> 	err =3D netdev_rx_queue_reconfig(dev, rxq_idx, &qcfg[0], &qcfg[1]);
> 	if (err =3D=3D -ENETDOWN)
> 		return 0;
> 	WARN_ON(err);
> 	return err;
>
> xsk_mp_unbind() then takes the whole interface down:
>
> 	if (READ_ONCE(mp->rxq) &&
> 	    netif_mp_close_rxq(pool->netdev, pool->queue_id, &p))
> 		netif_close(pool->netdev);
>
> Can a CAP_NET_ADMIN user trigger a WARN and a forced netif_close() this
> way? Two examples would be SIOCSHWTSTAMP enabling PTP RX, or "ethtool
> --set-priv-flags tx_port_ts on", run between the bind and closing the
> socket.
>
> The commit message says:
>
>     Binds fail with -EOPNOTSUPP while PTP RX, TX port timestamps or HTB
>     offload is on.
>
> It does not say what happens when these features are enabled after the
> bind. The v3 changelog also notes that the AF_XDP-only PTP, TX port
> timestamp and HTB checks were dropped.
>
> Should enabling these features also be refused through
> mlx5e_xsk_mp_busy() while a provider is bound?

Refused, yes, but for any provider. devmem has the same problem. I have
a patch for that [1].


Bj=C3=B6rn

[1] https://lore.kernel.org/netdev/87h5gcovkv.fsf@all.your.base.are.belong.=
to.us/
