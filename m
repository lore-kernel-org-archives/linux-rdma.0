Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465719;
	b=Evt+VU7F74Ry3Izq/5KcRhj+REnyVp+4BqzneYkPkihqEeElJdHNLqSKVwwHK6gw3uDH
	 xMoVx+cfPRJg6YRsspSx6Wjh5Dxvl69uIkcjhy6X2gQSXRYQRIBroatvJO0f09Gs6Uqaw
	 BEn48OS0niRx2/u8JA7ypjszvCQ0oEUZNlRLZRB2MKEjH/J8L4+gPjYvKvyfylXpBW8hV
	 nHBdWo0scvrGFwln0578SfDf6UTwmlxoYn8iuJ5jQhQiqpviIhDkat1px5rYpbB+Xg7OO
	 cG+OOy1euIiE0yLUMbVYQ6nP7UWSOsPWt26YNvCUdUyi3qUyzEsdf9J6tr+C+lBd+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465719;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=soJmfzEY0C7pmOQTGMhtzwCVRF0vLdsI2+Zc6njhE/Y=;
	b=IyIWC+Kg40Cd3rNOK4n7C5yvkLg2fE/ePd9XCREXIasvhaUzV/8XovKaSJ7EScZHsfGS
	 mMK7h8GtpCjfNk1KmZXofe+NdVJOoI9qHrrAi19hMolBuh9yeVcGwGI/BAG/0QfkBOiHb
	 y+049mhY4QcXNxlsAhGB09Y4/sDu1h/B6knGXQeBs0gNyTk7p39MkMUAFkN6hzanI3qER
	 /lnNV0JQvu+W1cERErICyAtvI/XCPPifXcwkQ/IHKqjz/tSmhFIaAjjMO3SHfTEHvPuIC
	 nLvr7bT/cdHlo5uxEAFYL8by0ajYCteeg4l4MibOLaKqpADBPqjJhEIiIL7jfMFlqbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7rn0mRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D857606A31D;
	Thu, 17 Dec 2026 00:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7rn0mRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F5A1F00936;
	Thu, 17 Dec 2026 00:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465719;
	bh=soJmfzEY0C7pmOQTGMhtzwCVRF0vLdsI2+Zc6njhE/Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d7rn0mRVibCEUDxpl+PN6EHOpizX9sxGgE2XeaowIX7m1WoLvIhHpBhbIb7qO7ViZ
	 x+DeL956ovYEKpSsT1/WzHtGBWGMoGXPhckbs3eocA/V7x8scOH7JQ46/M0Arcn4Dp
	 38uqa4MAZbtSrWghxAw/2ipsXQ/EfwPfo4sObTt/oO7gL6TsLiv2tafbKsVdYhhjwx
	 jDPoh2vThfI1uldDx+RDLu/7Xpsh8KEJVVJbjtKn+5+9kHMniWi5PZlsNkNUkhDwH5
	 RvktUhuS2laaDE0XqyCcVVLNoghUG7O07j58/MoDxCde4QUYSzH0xWoO+CkfXgKfhc
	 Wne1r5PYBmRZw==
Subject: Re: [PATCH net-next v5 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:01:57 +0000
Message-ID: <179746571739.3147.17121266187633463565@kernel.org>
In-Reply-To: <20261214180145.1290933-2-acassen@corp.free.fr>
References: <20261214180145.1290933-2-acassen@corp.free.fr>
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

- [Medium] Nothing keeps the RX queue index of a TC skbedit queue_mapping
  rule valid once the rule is added, so the flow's traffic can be…
- [Medium] The range check and the array index read different snapshots
  of the RX resources.

--

net/mlx5e: TC, offload RX queue mapping in NIC flows

This adds hardware offload of TC skbedit queue_mapping to mlx5e NIC
flows. A new rx_queue action points the rule at the direct TIR of the
target channel, which bypasses the VLAN and MAC filters. The action
must be the last one, and it cannot follow a terminating action.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 0000000000000..4a3f46f134e15
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

[ ... ]

> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{
> +	struct net_device *netdev = parse_state->flow->priv->netdev;

[ ... ]

> +	if (act->rx_queue >= READ_ONCE(netdev->real_num_rx_queues)) {
> +		NL_SET_ERR_MSG_MOD(extack, "RX queue index out of range");
> +		return false;
> +	}

[Severity: Medium]
Does anything keep act->rx_queue valid after this one-time check?

The check runs without rtnl or priv->state_lock, because mlx5e sets
unlocked_driver_cb. tc_act_parse_rx_queue() then stores a fixed direct
TIR number. mlx5e_add_offloaded_nic_rule() installs that number as a
MLX5_FLOW_DESTINATION_TYPE_TIR destination, and nothing re-targets it
later.

A later shrink with ethtool -L <dev> combined M, where M <= rx_queue,
seems to succeed. mlx5e_ethtool_set_channels() refuses channel changes
when HTB or MQPRIO channel mode depend on the channel layout. It has no
equivalent check for TC rx_queue rules. ethtool_check_max_channel() in
the core only knows about rxnfc and rxfh users.

mlx5e_rx_res_channels_deactivate() points every direct RQT at drop_rqn.
mlx5e_rx_res_channels_activate() then only re-points the remaining
channels:

	for (ix = 0; ix < nch; ix++)
		mlx5e_rx_res_channel_activate_direct(res, chs, ix);

That leaves the rule's TIR on the drop RQ.

There is also a window between the check and the install.
mlx5e_num_channels_changed() raises real_num_rx_queues with
netif_set_real_num_rx_queues(netdev, count). If
mlx5e_update_tc_and_tx_queues() then fails, it rolls the value back to
old_num_rxqs. A concurrent flower add can pass this check during that
window with rx_queue between the old and new counts.

Other users of the same direct TIRs are protected. ethtool ntuple
validate_flow() checks priv->channels.params.num_channels, and the
ethtool core will not shrink channels below a referenced ring. aRFS
re-targets its rules with mlx5_modify_rule_destination().

Software skbedit with an out-of-range rx queue does not drop the
packet, so the offloaded behaviour also differs from the software path.

The commit message says:

  "Removing the channel of a rule drops its traffic until the channel
  returns. ethtool refuses such a change for its own rules, not for TC
  rules."

Could mlx5e_ethtool_set_channels() refuse the shrink while a TC rx_queue
rule references a channel that would be removed, as it already does for
HTB and MQPRIO? Alternatively, could these rules be re-targeted the way
aRFS rules are?

> +
> +	return true;
> +}
> +
> +static int
> +tc_act_parse_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +		      const struct flow_action_entry *act,
> +		      struct mlx5e_priv *priv,
> +		      struct mlx5_flow_attr *attr)
> +{
> +	attr->nic_attr->rx_tirn = mlx5e_rx_res_get_tirn_direct(priv->rx_res,
> +							       act->rx_queue);

[Severity: Medium]
Can this index past the end of priv->rx_res->channels[]?

The range check in tc_act_can_offload_rx_queue() reads
netdev->real_num_rx_queues. This line reads priv->rx_res separately.
mlx5e_rx_res_get_tirn_direct() has no bounds check against
res->max_nch:

	return mlx5e_tir_get_tirn(&res->channels[ix].direct_tir);

TC flower adds run without RTNL. The only guard against detach is the
unlocked netif_device_present() check in mlx5e_setup_tc_block_cb(), and
it runs before the add starts.

A devlink reload or suspend/resume can run at the same time. In that
case mlx5e_cleanup_nic_rx() does the following without changing
real_num_rx_queues:

	mlx5e_rx_res_destroy(priv->rx_res);
	priv->rx_res = NULL;

mlx5e_attach_netdev() then recomputes max_nch ("max number of channels
may have changed"). It creates the new rx_res with that size, which can
be smaller.

For example, the check could pass against an old real_num_rx_queues of
64. Then a re-attach could set max_nch to 32 before this parse runs. In
that case res->channels[50] is read past the end of the array, and the
value goes into a firmware flow rule as a TIR number. If the parse runs
while the device is detached, priv->rx_res is NULL.

The commit message says:

  "real_num_rx_queues never exceeds the number of direct TIRs."

That holds at any single instant. It does not hold across these two
separate reads if rx_res is re-created between them.

The window is narrow. The TC thread would have to be preempted across a
full detach and attach between can_offload() and parse_action(). The
hairpin path in en_tc.c also reads priv->rx_res without a lock, so the
race between unlocked adds and detach is not new. This patch adds an
indexed access that can go out of bounds, which the existing code did
not have.

Would it make sense to bound the index against the rx_res that is
actually being indexed, or to take one snapshot for both the check and
the lookup?

> +	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214180145.1290933-1-acassen%40corp.free.fr
