Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885556;
	b=D6itR+xrFNaeki3w3nGzOiR7RwdOAgtpbUlsDUaCQRu0ajp5iJkFu+VKPdRnosWJ22Gv
	 v+dSLnL8Us3za7TCdeAYKjYESraJlPg6uoRzh/B5WXmF3qY/5q/MnZ+VS4tHicgVg1VYZ
	 HMLSwFLodqY5jGBxH2fPwZACAudngJSNyLkXakNpzAEwq6i4x+e6FmevZu4gH4YgomH0r
	 b8ECcPf3lLZhfVmJSi++JigVK18eFhCavnVVPPZ1V+tGIM5grl+qf94+eBVFYul7Qb2L2
	 pl2jG35Czskvxt5pcD5/evP6+Hl116BgqQt+g5wP77bAeEgUQvB8Yq8CngZklBB3Hig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885556;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9Z4YlY/LHBj8hc/HL4eLxK5Hv/JlsSvmWM7Al31HVKs=;
	b=HLjjo77XhR2Qsed5LrAlw7DqawuoCPcD5nGNB3f2IL1kFR6cZfP6kjHZzQEwIOA0soGt
	 fBVS8FJjNBWCo443pax/p+UOEwbH1kUNIxmY+2fgz62TZT6oIkKpd5gg3FdkhJMDxoXG2
	 1ntmHFxKi9CwdJD+0fzsf/MTFIu/1QMeUZobugGNzp4c3U7vqrsXPVFFXrw21HMsoD8Ba
	 GW0HWuG051nwNkEz7adNJ0szgI9p9iYOz6tb/QcRQGT0Cg6z389TQrpf6cORrcck3+qYM
	 7725inD79NaziMtpzKgC/gV25u9N9MNLujJed7TVrUhTkkBKOs/n8+GbMk1/Xp2RpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guvl2vVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E6F606A685;
	Mon, 21 Dec 2026 20:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guvl2vVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB861F008B3;
	Mon, 21 Dec 2026 20:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885556;
	bh=9Z4YlY/LHBj8hc/HL4eLxK5Hv/JlsSvmWM7Al31HVKs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=guvl2vVlj8XNWmIcC8l4slNApqdkaRVS1vJMyxjxXQmbJtaBX3Q+srRpMCFR04MZL
	 7u7UpdwkW1lfFbTPs39iHgOiIQA+ZldNjZFCawucBvE0mi+2ltSwJQ3EIH9RnW4w1n
	 YHw2O9LxzQP/Zorlv0/EXAHEwufntm/gYT9vxayzFl0MVFJZFskdPmfhH4Fl+IencJ
	 ca+Ma2aH9Zh4eefZzvjndUNYDpbB6IT9lXf77C+RAUOO4EkjlSHsrOYUs/I7q9FlZ1
	 vD0xbwT7MxdXSidxEwPOe8zPyUtz+AXo7xUXBHrM5jj58+z6f8GnxejEkeM1jSKFUH
	 JqfnKjlAzkunQ==
Subject:
 Re: [PATCH net-next v3 12/15] net/mlx5e: Receive into AF_XDP memory providers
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
Date: Mon, 21 Dec 2026 20:39:13 +0000
Message-ID: <179788555318.3133.5729192796412631236@kernel.org>
In-Reply-To: <20261218133846.1145413-13-bjorn@kernel.org>
References: <20261218133846.1145413-13-bjorn@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/mlx5e: devlink eswitch switchdev change causes xsk_mp UAF on
  unbind
- [Medium] Once an AF_XDP memory provider is bound to an mlx5 striding
  RQ, nothing stops the user from turning on PTP RX, TX port timestamps…

--

net/mlx5e: Receive into AF_XDP memory providers

This lets mlx5 striding RQs that have an XDP program take AF_XDP memory
providers, and it allows queue restarts while an XDP program is attached.
It refuses with -EBUSY two changes while a provider is bound: leaving the
striding RQ, and growing the RQs of a down device. It also closes a
refused new channel in mlx5e_queue_mem_free() under state_lock.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 23e4f440e9651..e3d751c19d4d3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c

[ ... ]

> @@ -5950,10 +6002,9 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
>  
>  	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
>  	    chs->params.ptp_rx   ||
> -	    chs->params.xdp_prog ||
>  	    priv->htb) {
>  		netdev_err(priv->netdev,
> -			   "Cloning channels with Port/rx PTP, XDP or HTB is not supported\n");
> +			   "Cloning channels with Port/rx PTP or HTB is not supported\n");
>  		err = -EOPNOTSUPP;
>  		goto unlock;
>  	}

[Severity: High]
The commit message says a devlink eswitch mode change bypasses the
new checks and leaves the queue on system pages that the socket
drops. Is that the whole story when the provider is bound on a queue
other than 0?

mlx5_devlink_eswitch_mode_set() does not look at dev_has_xsk_mp(), so
a switch to switchdev goes through esw_offloads_start() ->
mlx5e_vport_uplink_rep_load() -> mlx5e_netdev_change_profile(). The
uplink rep profile then runs mlx5e_build_rep_params(), which sets
params->num_channels to MLX5E_REP_PARAMS_DEF_NUM_CHANNELS. After that,
mlx5e_attach_netdev() -> mlx5e_num_channels_changed() shrinks
real_num_rx_queues to 1.

Nothing touches dev->_rx[q].mp_params for q >= 1 along the way, so
mp_priv still points at the struct xsk_mp. Because dev_has_xsk_mp()
only scans up to real_num_rx_queues, it now returns false. The XDP
detach and cyclic RQ guards from this patch therefore stop applying
as well.

When the AF_XDP socket is then closed:

xsk_mp_unbind()
  netif_mp_close_rxq()  <- WARN_ON_ONCE(rxq_idx >= real_num_rx_queues)
  netif_close()
  xsk_mp_detach()
    xsk_mp_put()
      xsk_mp_free()

netif_mp_close_rxq() returns -EINVAL before it clears mp_params, but
xsk_mp_unbind() frees the struct xsk_mp anyway. That leaves
dev->_rx[q].mp_params.mp_priv dangling.

real_num_rx_queues can later grow back above q, for example through
ethtool -L or a switch back to legacy mode. Opening queue q with an
XDP program then reaches page_pool_create() -> xsk_mp_init() with the
freed mp_priv. Unregistering the netdev reaches
dev_memory_provider_uninstall() -> xsk_mp_uninstall() ->
xsk_mp_stop() on the same freed object. Either path is a
use-after-free.

This needs CAP_NET_ADMIN, but it is a deterministic sequence of
ordinary admin commands. The result is heap corruption, not just
dropped packets.

Should mlx5_devlink_eswitch_mode_set() refuse with -EBUSY while a
provider is bound, the way the other paths in this patch do? Or should
the core keep the provider from outliving its socket when
netif_mp_close_rxq() fails on a queue that is now out of range? In
either case, the commit message's description of the eswitch case
would need updating.

[Severity: Medium]
This check runs on bind, and it also runs on the restart that removes the
provider when the AF_XDP socket is closed. What happens if PTP RX, TX port
timestamps or HTB offload is turned on after the bind?

The new mlx5e_xsk_mp_busy() guard is used only in
set_pflag_rx_striding_rq() and mlx5e_xsk_mp_rq_grows(). I don't see a
similar check in mlx5e_hwstamp_config_ptp_rx(), set_pflag_tx_port_ts() or
the HTB setup path. So it looks like these features can be enabled while a
provider is bound.

If the socket is closed after that, the unbind goes through:

xsk_mp_unbind()
  netif_mp_close_rxq()
    __netif_mp_close_rxq()
      netdev_rx_queue_reconfig()
        mlx5e_queue_mem_alloc()  <- returns -EOPNOTSUPP

__netif_mp_close_rxq() treats only -ENETDOWN as benign:

	err = netdev_rx_queue_reconfig(dev, rxq_idx, &qcfg[0], &qcfg[1]);
	if (err == -ENETDOWN)
		return 0;
	WARN_ON(err);
	return err;

xsk_mp_unbind() then takes the whole interface down:

	if (READ_ONCE(mp->rxq) &&
	    netif_mp_close_rxq(pool->netdev, pool->queue_id, &p))
		netif_close(pool->netdev);

Can a CAP_NET_ADMIN user trigger a WARN and a forced netif_close() this
way? Two examples would be SIOCSHWTSTAMP enabling PTP RX, or "ethtool
--set-priv-flags tx_port_ts on", run between the bind and closing the
socket.

The commit message says:

    Binds fail with -EOPNOTSUPP while PTP RX, TX port timestamps or HTB
    offload is on.

It does not say what happens when these features are enabled after the
bind. The v3 changelog also notes that the AF_XDP-only PTP, TX port
timestamp and HTB checks were dropped.

Should enabling these features also be refused through
mlx5e_xsk_mp_busy() while a provider is bound?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
