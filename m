Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435958;
	b=rxn7oEkkYQX0WgXYZMx5FCuhPDaITHjZ1WG16SPTQLYELOFmhWgTzKvJAoJS+87DNw/g
	 qlyJbvUFz5hg5bTMFLU2AkkyleyVlkuDc1PePoopi02yFLR7iHA9wUjfRBo7f9b7KfJHU
	 L8L56CD/QjFUIubKHPOB6IelfWq3tpFRzjyj1Djn9NHTCkgtwvlMtrI5IwQ9MvFpwdg2n
	 9lIUuRVFMlvFY84tGtI2v8Z0hXtpXH4v/pYxRuDpUZOWrfqhbeqa9vwNbjpwAsgwApqW6
	 aAnL6hdnIudL/wEHp9nCm46zZLJmlVB0n9za/gwdNPPCTyHtR1Ue5sCgxct3ZCytIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435958;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XEpDINbb/DMzJHklw3JBz2IR7kjcjRbY1w7/f3jVmAc=;
	b=TBwSEWzjWy/Yx5Jq6BK4twY+xgxhzQZWO7O9yVWSOGVqlcNXCTIr8VvNFxe0Ipv/M6xL
	 ZIc28c6xg7MiSwFL8ipdgSBBT5bRdCU0X3PllbcdgTOZFS8kgc3O8pj2bLGpxsrAE3FKl
	 QpgKpGq8zrEecyUiFE7ZLQIu+8rj4tvv2WyMRWbM1kllimaMNSlQB/ve7GM01kyzUL0j8
	 ga8Gwyio8CygGw6wQQhIDXU7CX1G7h9PNhErGGg6YAt/6Msb9QIyfrR6DY2OQlAwGvjk7
	 oe2wPJ0gVU9Hm7SIqinjS5kvM4iE0M/akelqlm7RK/VuX/S6ZEmfaph/D9rDMMDRrlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEkQy9KQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A73F606A327;
	Wed, 16 Dec 2026 15:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEkQy9KQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38A1A1F01565;
	Wed, 16 Dec 2026 15:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435957;
	bh=XEpDINbb/DMzJHklw3JBz2IR7kjcjRbY1w7/f3jVmAc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IEkQy9KQw5YqOXyTfTrStlMe5b0NJLAEQXN5z5K/wMW+gLLaUWFS5qpM07jTBstrp
	 9Wf6sSkJcHbBzb75liuAWZoFMPAAUtjMVRNKJ2Ar4ZvrZuD6ld/hOSnv+yvrSlt8Ij
	 oBZ+u1z4gcS4eyne3mEpMAy8b1rFkOVWyJZM0m4lRPq6nYJOBaLqJhdMVD1pFbE6cK
	 zOlKcyUAccLB2EcZgbedjy43SZlbatWfowr/q1+npGJYtKqbObaIk/I6SSIsSMF7WJ
	 eNYybeOcMUKp63qvAjsYht3Q3J+X+Bmvf0wuoyxoht3NLln4BijrcE3AqdyfwdBfol
	 Y/XY1tjouzErg==
Subject: Re: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues
 when creating a PKEY child
From: netdev-bot+sashiko@kernel.org
To: eaujames@ddn.com
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
 mbloch@nvidia.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 feliu@nvidia.com, davem@davemloft.net, guillaume.courrier@cea.fr,
 jean-francois.lassignardie@bull.com, kuba@kernel.org
Date: Wed, 16 Dec 2026 15:45:56 +0000
Message-ID: <179743595677.3136.5567375763989414108@kernel.org>
In-Reply-To: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
References: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/mlx5e: default netlink IPoIB PKEY child creation fails with
  -EINVAL
- [Low] The code change in mlx5i_pkey_dev_init() (ipoib_vlan.c) is
  correct: it now compares dev->real_num_rx_queues with…

--

net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child

This commit changes the check in mlx5i_pkey_dev_init(). The child's
real_num_rx_queues is now compared against the parent's real_num_rx_queues,
in place of the child's num_rx_queues. The goal is to reject PKEY children
that open fewer channels than the parent has rx queues.

> mlx5i_pkey_dev_init() checks this against the child's num_rx_queues,
> which is only the number of queues allocated for the netdev. The
> channels the child opens are capped by max_nch, and mlx5e_calc_max_nch()
> also bounds max_nch by the TX queue count, so the child can open fewer
> channels than num_rx_queues. The check then passes, and the parent's
> rq->ix overflows the child's channel_stats[].

[Severity: Low]

The code change looks right. Does the commit message describe the trigger
and the failure accurately, though?

The TX queue bound in mlx5e_calc_max_nch() gives the same result for the
parent and the child. Both netdevs get their queue geometry from
mlx5_rdma_rn_get_params(). Both profiles use max_tc = MLX5I_MAX_NUM_TC, and
neither one sets max_nch_limit. So both end up with the same max_nch:

drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_calc_max_nch() {
    ...
	tmp = netdev->num_tx_queues;
	if (mlx5_qos_is_supported(mdev))
		tmp -= mlx5e_qos_max_leaf_nodes(mdev);
	if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
		tmp -= profile->max_tc;
	tmp = tmp / profile->max_tc;
	max_nch = min_t(unsigned int, max_nch, tmp);
    ...
}

The mismatch seems to come from the default set in
mlx5e_build_nic_params() instead:

	params->num_channels = min_t(unsigned int, MLX5E_MAX_NUM_CHANNELS / 2,
				     priv->max_nch);

By default the child opens at most 128 channels. The parent can be raised
past that with ethtool -L, through mlx5i_set_channels(), up to max_nch. The
mismatch only shows up when max_nch is larger than 128.

About "overflows the child's channel_stats[]": mlx5e_priv_init() sizes the
pointer array by max_nch. That value is the same for parent and child, so
the parent's rq->ix stays within the array:

	priv->channel_stats =
		kcalloc_node(nch, sizeof(*priv->channel_stats), GFP_KERNEL, node);

The entries themselves are allocated lazily by mlx5e_channel_stats_alloc(),
and only for the channels the child actually opens. Wouldn't the failure
then be a NULL pointer dereference in mlx5i_complete_rx_cqe(), rather than
an out-of-bounds access?

	stats = &priv->channel_stats[rq->ix]->rq;

The message also doesn't mention that the old check could never fire. The
child's num_rx_queues is mlx5e_get_max_num_channels(mdev), and that is
never below the parent's real_num_rx_queues. The check added by
31c70bfe58ef was effectively dead code.

A later patch in this series, "net/mlx5e: IPoIB, open PKEY child with
max_nch channels", does describe the case of more than 128 channels. This
patch carries its own Fixes: tag, though, and may be backported on its own.

Could the message describe the ethtool -L trigger and the NULL dereference,
instead of the TX queue limit and an array overflow?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> @@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>  		return -EINVAL;
>  	}
>  
> -	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> +	if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
>  		mlx5_core_warn(priv->mdev,
>  			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
> -			       dev->num_rx_queues,
> +			       dev->real_num_rx_queues,
>  			       parent_dev->real_num_rx_queues);
>  		mlx5i_parent_put(dev);
>  		return -EINVAL;

[Severity: High]
Does this break the default netlink path for creating a PKEY child?

Take a plain "ip link add link ib0 name ib0.8001 type ipoib pkey
0x8001". rtnl_create_link() sizes the new netdev through
ipoib_link_ops. Both get_num_tx_queues and get_num_rx_queues point at
ipoib_get_max_num_queues():

	return min_t(unsigned int, num_possible_cpus(), 128);

The child therefore gets N rx queues and only N tx queues. The parent
is allocated through mlx5_rdma_rn_get_params() and gets
nch * MLX5_MAX_NUM_TC tx queues.

mlx5e_priv_init() then runs mlx5e_calc_max_nch() for the child. That
function takes the tx bound from netdev->num_tx_queues. It subtracts
mlx5e_qos_max_leaf_nodes() when mlx5_qos_is_supported() is true, and
it subtracts profile->max_tc when ts_cqe_to_dest_cqn is set.

Unlike mlx5e_get_max_num_txqs(), it does not check
mlx5e_profile_feature_cap() for QOS_HTB or PTP_TX. mlx5i_pkey_nic_profile
sets neither feature, so the deductions apply anyway. The parent has
enough spare tx queues to absorb them. The child has none.

On an HCA with ts_cqe_to_dest_cqn, the child's max_nch drops to N - 1,
or lower when QoS is supported and the leaf count is below N.
mlx5e_attach_netdev() then sets the child's real_num_rx_queues to
N - 1.

With all CPUs online and enough MSI-X vectors, the parent's
real_num_rx_queues is N. The old check compared the child's
num_rx_queues, which is N, so it passed. The new check compares N - 1
against N and returns -EINVAL.

The default ip link add then fails on such hardware. So does an
explicit request with equal numrxqueues and numtxqueues. Patch 3/3
sets num_channels to priv->max_nch, which is still N - 1, so the
series does not recover from this.

Should mlx5e_calc_max_nch() gate those deductions on the profile
feature caps, as mlx5e_get_max_num_txqs() does, before this check is
tightened? Or should the IPoIB netlink path give the child more tx
queues?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797345886.git.eaujames%40ddn.com
