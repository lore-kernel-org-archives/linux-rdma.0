Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435959;
	b=cOfZvAuHyVB0PJJSDE9bgz9rxNTEd3Y14P+nysVupAF+WJXhShIMJ7B2jjAz+L3SMUF7
	 m6Q0Zu9PwtVZkmQR64upBi4g8vFnBCiawdyJmnuUR19Wg7NW7panbQ0WVZYdgEZCKxl1G
	 SP2QRy8NMO58nRnDI5Df97FuqFlRgd00kvAzppfM7Y2keBjqE/X2fnGsmGGpkxlx+aQpQ
	 Wj5YvlSaDtoKyMvzTmY13uMNaVxmGmiTxHbysYkIxFEOkpo4k6UxcXZvNjV5QyPJQQtRY
	 rWLA5Gwx8NcHpYGskboF9o+Zs9yL4V+ua6Oban0F3eYqyGR4eeFExX2Dno3pFixm+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435959;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lOpYiqUOKDmrrQsBXkzqiPesLKqfKpS5mF79W/x/QTk=;
	b=h9XeRvc+FC6x9piUlOZsFkUHLfdHLCGnaakO/Vc7KJJ4mgGotwK0TApk/2lsCueGFz9w
	 AGWfDwH7Ow8YJDv+7B8z2UFGVCAV5LJ/IUmrlcKKdcpDLb8su8cUiQE+W0wQqTQW7KfI/
	 lXnoTcMRP6vbDkBAtr0f/KSywZ1LLSVP81EqEAWs6XWAkCDNH026RcqPuhQ85M33NWxJ9
	 qNPCj8+6YKUtAlBcEDPnoJ6CV+evygRd690L7BWfQwcu7NneZ7F9UagVtiHN/ZelFGUVt
	 H/XAj1jlEkaWH7LV5gkW3UK4tD7CF3CBA13vs2IhzwclJosyeTGcmHmOPawj26myJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdXP6zgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDB7606A68C;
	Wed, 16 Dec 2026 15:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdXP6zgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915991F01562;
	Wed, 16 Dec 2026 15:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435959;
	bh=lOpYiqUOKDmrrQsBXkzqiPesLKqfKpS5mF79W/x/QTk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LdXP6zgSsj04OPPwrpcLZVEasBrvi+X4zgp5Vb+gXs12zNsMqjj13+0F1rZ9sI/Cc
	 rbLhELpusPrv/ehLo9tno7Q6LhPMT7MDyHXNRd2hNO4AWMwmv8FbRfpbkGgAMGJsdj
	 1l56aB2A1jjEebOsbXXMQLDZRQnHLEwPi7Wc6BKPL9HQs6U1h9PVhfzgx7zHSR1B+y
	 WKzYYJBy5/38mg2sm9ypMjMhR5Rds3M0wLBw1d49PGxKADqAfFhg5EPJUr3Rb9ANdw
	 ryxjUXcJ4JjHI93J5pLKqJspOpFVtLRL3IqgqXvKmIy6lOAtLgiudKQvqxCDzcJifj
	 QWR2GIcZt3d/Q==
Subject: Re: [PATCH net RESEND 3/3] net/mlx5e: IPoIB, open PKEY child with
 max_nch channels
From: netdev-bot+sashiko@kernel.org
To: eaujames@ddn.com
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
 mbloch@nvidia.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 feliu@nvidia.com, davem@davemloft.net, guillaume.courrier@cea.fr,
 jean-francois.lassignardie@bull.com, kuba@kernel.org
Date: Wed, 16 Dec 2026 15:45:58 +0000
Message-ID: <179743595810.3136.18285546802852797938@kernel.org>
In-Reply-To: <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
References: <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/mlx5e: RTNL PKEY child creation still fails above 128
  parent channels
- [Medium] net/mlx5e: unconditional max_nch channels per PKEY child in
  mlx5i_pkey_init()

--

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> @@ -307,6 +307,9 @@ static int mlx5i_pkey_init(struct mlx5_core_dev *mdev,
>  	/* Use dummy rqs */
>  	priv->channels.params.log_rq_mtu_frames = MLX5E_PARAMS_MINIMUM_LOG_RQ_SIZE;
>  
> +	/* make sure: child num_channels >= parent num_channels */
> +	priv->channels.params.num_channels = priv->max_nch;
> +
>  	return 0;
>  }
>  

[Severity: Medium]
This makes every PKEY child open priv->max_nch channels, whatever the
parent actually uses. mlx5e_build_nic_params() deliberately caps the
default at MLX5E_MAX_NUM_CHANNELS / 2, and the parent normally stays
there. So on the large hosts this patch targets, each child now opens
up to twice as many channels as before. Yet only the parent's rq->ix
range is ever used to index the child's channel_stats[].

Those extra channels have real costs:

- mlx5e_open_queues() creates the ICOSQ, TX SQ and RQ with their CQs.
  The RQ is a dummy, but it still gets a page_pool and posted buffers.
- mlx5e_open_channel() calls mlx5_comp_irqn_get(), which lazily
  creates completion EQs for vectors that would otherwise stay unused.
- Activating and deactivating the channels calls synchronize_net()
  per channel, and several times per channel on close, all under
  rtnl_lock. With RTNL held, each call is an expedited RCU grace
  period.
- IPOIB_FLUSH_HEAVY events repeat this stop and open for every child
  interface.

Multiplied by the number of PKEY children, this adds up.

mlx5i_set_channels() already refuses to change the parent's channel
count while ipriv->num_sub_interfaces > 0. Would it be enough to size
the child from the parent's current real_num_rx_queues where the
parent is known, instead of always using max_nch? Another option is
to decouple the channel_stats[] sizing from the number of channels
actually opened. Which approach do you prefer?

[Severity: Medium]
This only helps children whose netdev was allocated with more than
128 rx queues. priv->max_nch is computed by mlx5e_calc_max_nch(),
which clamps it to netdev->num_rx_queues.

That works for the legacy sysfs path, where the queue counts come from
mlx5_rdma_rn_get_params() and can reach MLX5E_MAX_NUM_CHANNELS. It
does not work for a child created with ip link add ... type ipoib
pkey .... There, rtnl_create_link() allocates the netdev through
ipoib_link_ops. Its get_num_rx_queues and get_num_tx_queues callbacks
both use ipoib_get_max_num_queues(), which returns
min(num_possible_cpus(), 128).

Take the >128 channel setup described in the commit message. An
rtnetlink-created child still ends up with max_nch, and therefore
real_num_rx_queues, of at most 128. mlx5i_pkey_dev_init() then still
rejects it with -EINVAL because that is below the parent's
real_num_rx_queues. Unless userspace explicitly passes
IFLA_NUM_RX_QUEUES and IFLA_NUM_TX_QUEUES, the problem this patch
fixes is still there on the netlink path.

Should the netlink path be raised as well, either in
ipoib_get_max_num_queues() or via the rdma netdev params? Or is it
intentionally out of scope? If it is, please say so in the commit
message, so nobody assumes the >128 case is fully covered.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797345886.git.eaujames%40ddn.com
