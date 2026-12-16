Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461748;
	b=zRKfQV+RfRYRafC2zy8Jaa9b0ZNElCZ4ng8/d0QdTzav75xfy2NI0AdCIhoZD132pPuW
	 iMmcKkjlUmLOP4oOOe6w0pu2eyj8RwxOz3essFo+Ue9h5So4VEgbUeWtiAJxvgQyR+En3
	 VDELaAKu5zhPR6YanhV/jzyVaZk4DLQ+rE3m58joks+lV9MuOS5dwNOSuNn674tSu8DS5
	 XCjaL3U/woUmfFK9ZIdqz0qzlJFyc05ywtChsbx9uSoTE3TmXM6J0aORF3CL7O1MuE94A
	 imSAnxf2/98RYH+sUweFEOXsg142gB6nx5yTTIO5tqTqXTo2Ubk5kWzENRH3ZIhVf1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461748;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G4QUMPThriTFxtbEV1NxUjIiayPl5VXC8FTWnHD91rY=;
	b=X23nv7ZpV+9zK+f3W6faaEqgdTf2qAqkvEl7s+66bfKG97g0aDyoYnQ7JI2Yd2OHGTnE
	 etdDWo7MEXaYk1lrJOO1yisD/JIv/SFVQ5h4meS4JCWfdBvXE+mFOpTeKNa8hz0kLSbIe
	 uu/8mGbQ+aaasGDPz+R/TI1Xbjzo7kmO3rB18JzhnBZcBMwREq/xn3IYoYqxZjM+WQT9L
	 iKWH4JVyHcHKPmC2fEchWj0pH7c4RSLNXpWYJEDvl0AbI14WhoH6Lnqft0gDUEcIxIH8o
	 bQhg4OBp8SVfxDHz6Di9gjBGoDiqDXNARI1nvFvv8/doYpNJ+EYD22WzQTgREm7xYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1+1xmiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922A0606A31D;
	Wed, 16 Dec 2026 22:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1+1xmiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8DE1F00936;
	Wed, 16 Dec 2026 22:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461748;
	bh=G4QUMPThriTFxtbEV1NxUjIiayPl5VXC8FTWnHD91rY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B1+1xmiNTJQrH+tpiZpXY5lrIoEjAgoiVHGHh3QKXTOw4hc+rWD1vWcCDp3q0kfaz
	 oIZxMnGF0BSVOlZl7Ceb2rDfO3ku/RmY3ESgnG4+irmm0WnyYkXhsG7zTTdAYbez3f
	 0RzbESLWEK/cUVkpy0Qe7SWnbbe+KCyg9GvILCKbDP+mnbg1wVXWNq7gussk4nvQua
	 WzTCH1cNfWTmKEQoBkvKi94if/j+w7asgXyxjhPKSUvM+2HSHqJsP2q3ZyFt0qZf80
	 aIGzDhbpiMycWH/+N+oremk1U1f+lOdqFjXd9fNF6QvUm9cNV9AYuzU0f8UA73qQ2F
	 +ncUHn5VOgmHw==
Subject: Re: [PATCH net-next 2/4] net/mlx5e: TC, match IPsec decrypted packets
 in postdecrypt_chain
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 22:55:46 +0000
Message-ID: <179746174627.3136.18381422082264046112@kernel.org>
In-Reply-To: <20261214195423.1399212-3-acassen@corp.free.fr>
References: <20261214195423.1399212-3-acassen@corp.free.fr>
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

- [Medium] This patch lets mlx5e_tc_postdecrypt_attr_init()
  (drivers/net/ethernet/mellanox/mlx5/core/en_tc.c) tag any NIC-mode…
- [Medium] net/mlx5e: mlx5e_add_offloaded_nic_rule() creates tc->t for
  postdecrypt

--

net/mlx5e: TC, match IPsec decrypted packets in postdecrypt_chain

This patch offloads NIC mode ingress flower filters into a separate chains
instance when their chain index equals the postdecrypt_chain devlink
parameter. In hardware, IPsec decrypted packets enter that instance
directly. These filters cannot use goto or connection tracking, the IPsec
marker is kept in the flow_tag, and the offload happens whether or not
skip_sw is set.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 06aaf15a6f910..395702bb751f3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> +static int mlx5e_tc_postdecrypt_attr_init(struct mlx5e_priv *priv,
> +					  struct flow_cls_offload *f,
> +					  struct mlx5_flow_attr *attr)
> +{
> +	struct mlx5e_tc_table *tc = mlx5e_fs_get_tc(priv->fs);
> +
> +	if (!is_postdecrypt_chain_filter(priv, f))
> +		return 0;
> +
> +	if (!tc->postdecrypt.chains) {
> +		NL_SET_ERR_MSG_MOD(f->common.extack,
> +				   "postdecrypt_chain is not available");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* IPsec RX rules write the CT zone and state register */
> +	if (flow_rule_match_key(flow_cls_offload_flow_rule(f),
> +				FLOW_DISSECTOR_KEY_CT)) {
> +		NL_SET_ERR_MSG_MOD(f->common.extack,
> +				   "ct matching is not supported in postdecrypt_chain");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* postdecrypt_chain is chain 0 of its own chains instance */
> +	attr->flags |= MLX5_ATTR_FLAG_POSTDECRYPT;
> +	attr->chain = 0;
> +	return 0;
> +}

[Severity: Medium]
If a filter on postdecrypt_chain does not have skip_sw, can it give
different results in hardware and in software?

This code tags every filter whose chain_index equals postdecrypt_chain,
whether or not skip_sw is set. In hardware, every decrypted packet enters
this chain without a goto, through
ipsec_rx_decrypted_pkt_def_dest()->mlx5e_tc_postdecrypt_get_ft(). In
software, chain N is only reached through a goto.

For example, take a filter like this with no skip_sw:

  tc filter add ... chain N ... action drop

It drops all decrypted traffic in hardware, but the software datapath
never evaluates it.

In software, the only way to get the same behaviour is a goto chain N in
chain 0. validate_goto_chain() now refuses to offload that goto:

	if ((attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT) ||
	    mlx5e_tc_is_postdecrypt_chain(tc, dest_chain)) {
		...
		return -EOPNOTSUPP;
	}

The goto therefore exists only in software. The driver also does not
restore the chain for these packets. mlx5e_add_offloaded_nic_rule() now
forces the IPsec marker into the flow_tag, and mlx5e_cqe_regb_chain()
returns false when that marker is present:

	if (flow_tag != MLX5E_ACCEL_FLOW_TAG_PROTO_NONE ||
	    (reg_b >> (MLX5E_TC_TABLE_CHAIN_TAG_BITS + ESW_ZONE_ID_BITS)))
		return false;

With that setup, each decrypted packet would go through these steps:

  1. The chain N filter runs in hardware.
  2. The packet goes on to the TTC table.
  3. Software TC starts again at chain 0 and takes the goto.
  4. The chain N filter runs a second time.

Wouldn't that apply counters and actions that are not idempotent, such
as pedit ttl dec or header rewrites, twice?

The commit message says "This does not depend on skip_sw". mlx5.rst only
notes that reachability differs.

Should offload into postdecrypt_chain require skip_sw? If not, could the
documentation explain how filters that are in both hardware and software
behave?

The later patches in the series do not appear to change this.

[ ... ]

> @@ -1400,7 +1459,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
>  	mutex_unlock(&tc->t_lock);
>  
>  	if (attr->chain || attr->prio)
> -		ft = mlx5_chains_get_table(nic_chains,
> +		ft = mlx5_chains_get_table(attr_chains,
>  					   attr->chain, attr->prio,
>  					   MLX5E_TC_FT_LEVEL);
>  	else

[Severity: Medium]
Does a postdecrypt_chain rule need tc->t at all?

When MLX5_ATTR_FLAG_POSTDECRYPT is set, the rule goes into
tc->postdecrypt.chains. Its root table, tc->postdecrypt.t, already
exists from init. Even so, the block just above still creates tc->t
with mlx5_chains_get_table(nic_chains, 0, 1, MLX5E_TC_FT_LEVEL) if it
does not exist yet. Nothing in the postdecrypt path appears to use
tc->t, but a failure to create it still makes the postdecrypt_chain
offload fail.

The table also stays around. mlx5e_tc_del_nic_flow() releases tc->t
only when mlx5e_tc_num_filters(priv, MLX5_TC_FLAG(NIC_OFFLOAD))
reaches zero. That count comes from tc->ht, which also holds the
postdecrypt_chain filters.

An empty tc->t is not free in the datapath. tc->chains sits at
MLX5E_TC_PRIO, in front of the VLAN/L2/TTC tables, and it has a
chains_mapping. Creating chain 0 therefore allocates a non-zero chain
mapping ID. mlx5_chains_add_miss_rule() then attaches
chain->miss_modify_hdr, which writes that ID into reg_b and forwards
to tc->miss_t.

With only postdecrypt_chain filters installed, every RX packet on the
interface would then:

  1. Miss the empty tc->t and run the modify header action.
  2. Pass through tc->miss_t before reaching the VLAN table.
  3. Arrive with a non-zero chain ID in cqe->ft_metadata.

For plain non-IPsec traffic the flow_tag is
MLX5E_ACCEL_FLOW_TAG_PROTO_NONE. As a result, mlx5e_cqe_regb_chain()
returns true in both mlx5e_handle_rx_cqe() and
mlx5e_handle_rx_cqe_mpwrq(). Each packet then goes through
mlx5e_tc_update_skb_nic() and a mapping_find() lookup in NAPI, only
to find chain 0 and do nothing.

With IPsec packet offload, the later patch in the series does not
seem to allow regular pre-decrypt NIC filters alongside these. That
would make this cost apply to every setup that uses the feature.
Neither later patch changes this code.

Could the tc->t creation be skipped for postdecrypt rules? And could
the release check in mlx5e_tc_del_nic_flow() leave them out of the
count? Or is there a reason the pre-decrypt root table is needed
here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214195423.1399212-1-acassen%40corp.free.fr
