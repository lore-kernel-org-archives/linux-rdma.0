Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891560;
	b=JlWWSxgSEFlQLR35qsO4taJCkBur2ymP2Z24gLztoA0mRCB51mlj8Ruh/8BKSxuW6Cso
	 L9m6RVFoD8zfzMkl2amJbhWToV+gpLVn5MJ9JLnkhHyryPO80HA42hUJL1qIQO0qrkvIn
	 w8qM4xMbq/cetYAQuEKvEJSjvJO6w5ez0nKB7ARvoRN/u8bPDFXiyLlKhHd4PVUMqyGev
	 TgU9Zan+kvOYuqbwRKcWaKs35zssKzfNyHkden4gZd2/XTJ8/cd2XmlZFe9zO9PXLp/y4
	 Eg7duHNTymtpHC3aSAHsxFrzXk9qvWGBynavahb/vvpRFUnRaYjCet+T5CqMgcaFtFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891560;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yQfdfEWRdmv6a9YvDDlzhC56hAKyXR0nzu/y6kZkXS8=;
	b=DNA/IJyY76BviSH4+c6LTBQ6A7cOkxxaX25FEkmGyNAiB0DaEZUxQnCzpdnAa46B1UZZ
	 MmTotDMUi9LHU5OrCNIZ1U3EQ4Ifk7/xSGsigAIld49Y25diD75//0R2IsD+DUHO3Fq6Q
	 nmtyEkFU76JGJrdEo64M+JVaySocUGh/AqEck+PghryQ2dwz0bbq71IBZLynVvEcwFHG5
	 J74TPNXrLtmDj+ims+t5EQwOkO5FQXRNerp0DJI1/dznI0JMf/uJAFLtWy1gyyrroSM8j
	 6E/87o87D7wiwusQkImH6h6UmWCG6Ls4yW0Baf0SPDHHdl4fPVPmIV8aYHGE2mBKggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvWxIDdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CD2606A31A;
	Mon, 21 Dec 2026 22:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvWxIDdj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BEE81F000D9;
	Mon, 21 Dec 2026 22:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891560;
	bh=yQfdfEWRdmv6a9YvDDlzhC56hAKyXR0nzu/y6kZkXS8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RvWxIDdjlCZ7QK5jat4YtucbUqUxaGSlS2Xlymm1V5CrmyQFCEDbaWh2c3kY8Hqie
	 j0BD4DPoRevL6Q/szMj4GyG42WjCD4SLw8H7Fm9tzYxgy9ujyOUkprJXNdV9S6Fkd9
	 ZFLZ85pZJLVEFSRERexvH8rSVuKvrSBeUl7xR740uSeLrKISMWxgZ4MofC2tSsP29a
	 oG2ulybW8nrwZlrNRhHsubZkwmh/z8HwHz63J0T6bxDTEDAEJyWrtnYmBjBlWcCUMA
	 AkMpFIHYOOoGlLn/UeTO24RwvSOeY2msleIrLHQu9L5z28cm00VpowAY0hzRsQmO3s
	 c4ZomnS4k9mJg==
Subject: Re: [PATCH net-next v2 2/4] net/mlx5e: TC, add a table for IPsec
 decrypted packets
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Mon, 21 Dec 2026 22:19:18 +0000
Message-ID: <179789155861.3133.7739032575366039442@kernel.org>
In-Reply-To: <20261217214412.1857499-3-acassen@corp.free.fr>
References: <20261217214412.1857499-3-acassen@corp.free.fr>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Each side retargets the postdecrypt rule under its own
  condition, and the delete-side check is not synchronized with rule…
- [Low] Concern: with TC and IPsec RX offload mutually exclusive, the
  postdecrypt table can never send decrypted packets to chain 0 in this…

--

net/mlx5e: TC, add a table for IPsec decrypted packets

This adds a one-entry NIC RX table at the TC priority. IPsec decrypted
packets are steered to it instead of directly to the TTC table. Its rule
points at the chain 0 root table while NIC TC filters are offloaded, and
at the TTC table otherwise.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> index b6b81f1335667..9fdaece133d9f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c

[ ... ]

> @@ -587,14 +588,16 @@ static int ipsec_miss_create(struct mlx5_core_dev *mdev,
>  }
>  
>  static struct mlx5_flow_destination
> -ipsec_rx_decrypted_pkt_def_dest(struct mlx5_ttc_table *ttc, u32 family)
> +ipsec_rx_decrypted_pkt_def_dest(struct mlx5e_flow_steering *fs,
> +				struct mlx5_ttc_table *ttc, u32 family)
>  {
>  	struct mlx5_flow_destination dest;
>  
>  	if (!mlx5_ttc_has_esp_flow_group(ttc))
>  		return mlx5_ttc_get_default_dest(ttc, family2tt(family));
>  
> -	dest.ft = mlx5_get_ttc_flow_table(ttc);
> +	dest.ft = mlx5e_tc_postdecrypt_get_ft(fs) ?:
> +		  mlx5_get_ttc_flow_table(ttc);
>  	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;

[Severity: Low]
This isn't a bug, but can the postdecrypt table forward a decrypted packet
to chain 0 in this commit alone? TC and IPsec RX offload are still mutually
exclusive here. That seems to leave only the extra lookup per decrypted
packet.

The commit message says so:

  "Without filter, an IPsec decrypted packet takes one more table lookup.
  TC offload and IPsec offload are still mutually exclusive."

The last patch in the series ("net/mlx5e: TC, allow filters with IPsec
tunnel mode packet offload") removes the exclusion for tunnel mode packet
offload through MLX5_OFFLOAD_COEXIST in accel_ipsec_offload_class(). That
makes the chain 0 path reachable by the end of the series.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 6fff9a16b28ce..cc99d3d9fb7d7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -1310,6 +1395,16 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
>  			rule = ERR_CAST(tc->t);
>  			goto err_ft_get;
>  		}
> +
> +		err = mlx5e_tc_postdecrypt_set_dest(tc, tc->t);
> +		if (err) {
> +			mlx5_chains_put_table(nic_chains, 0, 1,
> +					      MLX5E_TC_FT_LEVEL);
> +			tc->t = NULL;
> +			mutex_unlock(&tc->t_lock);
> +			rule = ERR_PTR(err);
> +			goto err_ft_get;
> +		}
>  	}
>  	mutex_unlock(&tc->t_lock);

[ ... ]

> @@ -1443,7 +1539,8 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>  	 */
>  	mutex_lock(&tc->t_lock);
>  	if (!mlx5e_tc_num_filters(priv, MLX5_TC_FLAG(NIC_OFFLOAD)) &&
> -	    !IS_ERR_OR_NULL(tc->t)) {
> +	    !IS_ERR_OR_NULL(tc->t) &&
> +	    !mlx5e_tc_postdecrypt_set_dest(tc, mlx5_get_ttc_flow_table(ttc))) {
>  		mlx5_chains_put_table(mlx5e_nic_chains(tc), 0, 1, MLX5E_TC_FT_LEVEL);
>  		tc->t = NULL;
>  	}

[Severity: Medium]
Can this leave an offloaded NIC filter in place while the postdecrypt rule
points back at the TTC table?

mlx5e_tc_num_filters() just returns atomic_read(&tc_ht->nelems). However,
mlx5e_configure_flower() adds the flow to tc_ht only after
mlx5e_tc_add_flow() has installed the HW rule:

mlx5e_configure_flower() {
    ...
	err = mlx5e_tc_add_flow(priv, f, flags, dev, &flow);
    ...
	err = rhashtable_lookup_insert_fast(tc_ht, &flow->node, tc_ht_params);
    ...
}

In mlx5e_add_offloaded_nic_rule(), t_lock only covers creating tc->t and
retargeting postdecrypt. mlx5_add_flow_rules() runs after the unlock.

mlx5 sets f->unlocked_driver_cb = true, so flower add and delete can run
at the same time:

CPU0 (delete last filter F1)        CPU1 (add F2)
mlx5e_delete_flower()
  rhashtable_remove_fast()
  /* nelems == 0 */
                                    mlx5e_add_offloaded_nic_rule()
                                      /* tc->t != NULL, no retarget */
                                      mutex_unlock(&tc->t_lock)
                                      mlx5_add_flow_rules()
mlx5e_tc_del_nic_flow()
  mutex_lock(&tc->t_lock)
  mlx5e_tc_num_filters() == 0
  mlx5e_tc_postdecrypt_set_dest(TTC)
  tc->t = NULL
                                    rhashtable_lookup_insert_fast(F2)

After this, F2 is still offloaded, but decrypted packets skip chain 0. That
lasts until a later add finds tc->t NULL and retargets again.

Other callers of mlx5e_add_offloaded_nic_rule() can hit a similar case:
mlx5_tc_rule_insert() for CT entries and mlx5e_tc_rule_offload() for
post_act. If one of them recreates tc->t after the last flow is gone,
postdecrypt keeps pointing at an empty chain 0.

Before this patch, a NULL tc->t while rules existed did no harm. Now this
unsynchronized count decides where decrypted packets go in the datapath.

The final patch in the series lets COEXIST filters run alongside tunnel
mode packet offload SAs. With that applied, could installed TC filters,
such as skip_sw drop or redirect rules, silently miss the decrypted inner
packets? The later patches in the series don't seem to change this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217214412.1857499-1-acassen%40corp.free.fr
