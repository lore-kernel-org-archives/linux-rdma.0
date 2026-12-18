Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588606;
	b=4WRxSrukPMZePG2TPH8I2fQ6PQFknfe3O6L/T390i+XFx/2DSEIdoBUOXtF1z4qTAuBu
	 4v2oM8xc09SdWS6jFIDFArJBo1NfyCVJN9i5FJlmGGI+GN87xj36XH6piquFfAgX9ksyL
	 ewnw4OcSH69rkE4avIaa3iZlvp1avNlwatqJDJLYS6mytSkByC1LMzT3HHP0GASWblIk4
	 SIF78TLw1tGXogO7TbU7lvWhopxrJiS2r8WNzP8+jtv+1vtSK7t+igv1dxtuAYyT4ENQi
	 0o4adFv4MXc1lNP2mg/w9jE1Nse8bJpGRTA4UzWSfXRb52nhljaKkQB6CK+eLK3oLsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Ds7yn6Z5EnvzMqgMjRDM1Y+y5rt25EO/Oau56Xgzc8=;
	b=Zcb/WeAbih2d7MmA8m9cKfyw44IFGGQCfxINBck/zT4tUgua7rheB1KAQICJzr+FbxSl
	 V5qtzeD4OjHvxiYXEz2ObQ9T/4/PCVTcFQO+8ZNPjOwlVY9KQpRs50RxDa25+mJSyMUjU
	 pAo5UTxgJLfgA0F1gcYCTHfJtQhMEMDn8nzdZwuMAQueRCtpB+smJ0kjYy85ThH+hCgYA
	 xn09mLd1SPvp1H/szSQAG2sCltbfPwG2r/xfDPGvkqM1SyIzNTurriYpyVTClQWsqGFG8
	 41bFS8lfc/dexEWCZMjMhoWryGXW9GQic7U64cpi6jgVEsWetfBvKpeVoNKckR+bgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMPG5YBW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B10606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMPG5YBW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A391F000D9;
	Fri, 18 Dec 2026 10:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588606;
	bh=1Ds7yn6Z5EnvzMqgMjRDM1Y+y5rt25EO/Oau56Xgzc8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QMPG5YBWQAd3ZjLxmrVSQB7r3cPbs0tbgNiMMkoD3j2EXpRzwuNTqhVKD2qrXh6t2
	 W+5ronofNVBGX3BsRufPod1bv8oboMA5HKkBHyj44SU8t8Ucw6yuPSMqnN0aWrRTeo
	 K76QD4puoRaW4vXznN59KuO/7oDyG0VDGpvyhdNV/NA5u3nvtcqFQKSyKbHM3cGv8j
	 hoyyIGdZkPo03thVibobBNnQ6e+VrxlvK8R8WbOpw9ENvMYvF37m3F6NQvAYS/1d1w
	 5AncoNhRvNTP6HttRRa5ZoYifHXaALMWKs9DnaXNTjD0rpQacXKh8o1649yaeyG4+f
	 HqYerq9wVm66g==
Message-ID: <sashiko-outbox-277263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 2/7] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217100953.1155893-3-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-3-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 10:10:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/mlx5e: data race on real_num_rx_queues in
  tc_act_can_offload_rx_queue()
--

commit d6593174f31524c5ecf107c9a2aa8cf0d9eb1a3c
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, offload RX queue mapping in NIC flows

This commit adds TC offload support for FLOW_ACTION_RX_QUEUE_MAPPING in
mlx5e NIC flows, directing matching packets to the target channel's
direct TIR.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c=
 b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 0000000000000..23b115afe5822
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

[ ... ]

> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{
> +	struct net_device *netdev =3D parse_state->flow->priv->netdev;
> +	struct flow_action *flow_action =3D parse_state->flow_action;
> +	struct netlink_ext_ack *extack =3D parse_state->extack;
> +
> +	/* The direct TIR takes over the destination of the rule */
> +	if (!flow_action_is_last_entry(flow_action, act) ||
> +	    !tc_act_rx_queue_is_reachable(flow_action, act_index)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "RX queue mapping must be the last action and cannot follow a ter=
minating action");
> +		return false;
> +	}
> +
> +	if (act->rx_queue >=3D READ_ONCE(netdev->real_num_rx_queues)) {
> +		NL_SET_ERR_MSG_MOD(extack, "RX queue index out of range");
> +		return false;
> +	}

[Severity: Low]
Can this READ_ONCE() on netdev->real_num_rx_queues race with concurrent
channel count changes?

mlx5e_setup_tc() sets unlocked_driver_cb =3D true, so tc_setup_cb_add()
invokes tc_act_can_offload_rx_queue() without holding rtnl_lock(),
netdev_lock(), or priv->state_lock.  On the writer side,
netif_set_real_num_rx_queues() in net/core/dev.c updates
dev->real_num_rx_queues with a plain unmarked store rather than
WRITE_ONCE():

CPU0 (TC flower add)                CPU1 (ethtool -L)
tc_setup_cb_add()                   mlx5e_ethtool_set_channels()
  ...                                 mlx5e_num_channels_changed()
  tc_act_can_offload_rx_queue()         netif_set_real_num_rx_queues()
    READ_ONCE(real_num_rx_queues)         dev->real_num_rx_queues =3D rxq
                                          <-- data race (unmarked write)

With no common lock and no matching WRITE_ONCE() on the writer, this
causes KCSAN data race reports when TC filter additions run concurrently
with ethtool -L.  Updating netif_set_real_num_rx_queues() to use
WRITE_ONCE() or synchronizing the read with priv->state_lock would avoid
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100953.1155=
893-1-acassen@corp.free.fr?part=3D2
