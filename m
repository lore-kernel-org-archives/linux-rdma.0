Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461746;
	b=GP+H0Edo5TyMGTYaqaKUaqm2B3NGlQLJoPMoeMQs/zlAODS8IIcdqc9qNHTk/cVFYWYP
	 cMdkmfX6bjCBM6YhGd4bXqeMNFs3hmoxGVY6fxT66iEKGN5d+sietdSZUqaYy84+l0bhY
	 0kpVcr5Xli2k5F3sQwGHCx4RBnDpC+GPj8RLtVp/mI6ZPYDEKjkep/vWwJKlj3ugO0vdv
	 zIjLvn4HSflq7XXNTPvtYpLeC7bC+CVla9n8/GgXOOJfrfZwTf9oxskvSlKJEP3lbO1Ht
	 Z8DCCBEpqxpNcfSLL6s8phjtRkaa7GOzHg6ZC70Ng6opXx/R69jIiLr1rHx5qfPWFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461746;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZO/3MLCaVGhP5x+5B670xf86vi54abr1kryPFSHEJRg=;
	b=Ln5HUJo9j0d21iR8t3S0MeQlC4SK+tct9RHleYuu3bZbKuMpT33xGIH77RIzioUvKSI4
	 GUBue5UAbpVjvwH6CnIlZTFI6CKl6Pou+zJm1PxT4kNewrI1YBx+O03zNnxqwKM6bExR5
	 /5kweMo+h8Xhb224ZiWX4zReDdG81pn7T7IDkc0RAXqH57dLa+07v4bILb77+ESnwoXLA
	 E4kjSKfVwpYfXJHD5FFESCiuX5qt7xeZ5tJg5joky9tlgOZCoSm0bfd80LM41jmm4+0xI
	 cMb8sZJXfPIAIxydjcCG3zt3foXRg7OqtYImzrs9cyf+etcM8gSRcmaMLNpdEjxUfmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lev8NfQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E10E606A320;
	Wed, 16 Dec 2026 22:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lev8NfQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58161F00936;
	Wed, 16 Dec 2026 22:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461746;
	bh=ZO/3MLCaVGhP5x+5B670xf86vi54abr1kryPFSHEJRg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lev8NfQcVBP3hBTEhYfy7wRQZQlzJx/L14WHqqXDRQFvTTKhzHwonItXwKxTPhjY/
	 4ZvVGC7FzixSn818NodfFroXKs1iPhGJlX/tQTfqSZnd5eQjnFqTw22/u+Esy2U3ef
	 i3BGI/cC/wvgxY3045gag2fjNrQf03hBFDnYGcjetOI/ZWbN8ggFcAnly79eBrgfDv
	 +lpjdCJADbMs/CV69Ir3F6FNSHtVudTvo0ywQdMC94PhjvgjSJTRGLp79YpG93YOtz
	 0H/skwbAwYytCjY4P6Ejc6u3d3lMli7txFgyJ/szWjmWbjeHIw/e8UNMt9KzirRTHv
	 zSOp8O7Q+ezLw==
Subject: Re: [PATCH net-next 1/4] net/mlx5e: TC, add a chain for IPsec
 decrypted packets
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 22:55:44 +0000
Message-ID: <179746174429.3136.4592979389291584324@kernel.org>
In-Reply-To: <20261214195423.1399212-2-acassen@corp.free.fr>
References: <20261214195423.1399212-2-acassen@corp.free.fr>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] At this commit only, the param does nothing useful.
- [Low] The patch adds MLX5E_TC_POSTDECRYPT_FT_LEVEL to the NIC-prio
  level enum in en/fs.h at line 98.
- [Low] mlx5e_tc_postdecrypt_init() sets tc->postdecrypt.index before the
  capability checks and table creation.

--

net/mlx5e: TC, add a chain for IPsec decrypted packets

This adds a devlink driverinit param, postdecrypt_chain, to mlx5. When the
value is non-zero in NIC mode, the driver creates a private fs_chains
object at a new NIC prio level. The default destination for IPsec RX
decrypted packets then points at its chain 0 table, which misses back to
the TTC table.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
> index aa370227b7bcc..db30275a30e8e 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
> @@ -95,6 +95,7 @@ enum {
>  	MLX5E_ACCEL_FS_POL_MISS_FT_LEVEL,
>  	MLX5E_ACCEL_FS_ESP_FT_ROCE_LEVEL,
>  #endif
> +	MLX5E_TC_POSTDECRYPT_FT_LEVEL,

[Severity: Low]

This isn't a bug, but should the comment above KERNEL_NIC_PRIO_NUM_LEVELS
be updated for the new level? That comment describes the NIC prio level
budget:

drivers/net/ethernet/mellanox/mlx5/core/fs_core.c:
/* Vlan, mac, ttc, inner ttc, {UDP/ANY/aRFS/accel/{esp, esp_err}}, IPsec policy,
 * IPsec policy miss, {IPsec RoCE MPV,Alias table},IPsec RoCE policy
 */
#define KERNEL_NIC_PRIO_NUM_LEVELS 11

With CONFIG_MLX5_EN_IPSEC, MLX5E_TC_POSTDECRYPT_FT_LEVEL is 9. fs_chains
puts the managed root table at fs_base_level (9). It puts unmanaged tables
at fs_base_level + 1 (10) in mlx5_chains_create_table():

    ft_attr.level = chains->fs_base_level + 1;

The IPsec RoCE MPV tables in ipsec_fs_roce_rx_mpv_create() use the same
levels:

    ft_attr.level = level + 2;
    ...
    ft_attr.level = roce->ft->level + 1;

The highest level is still 10, so this fits today. However, the overlap
with the MPV slots is not documented anywhere. Anyone who adds a level
after MLX5E_TC_POSTDECRYPT_FT_LEVEL would get no sign that the NIC prio
budget is exceeded.

>  #if defined(CONFIG_MLX5_EN_PSP)
>  	MLX5E_ACCEL_FS_PSP_FT_LEVEL = MLX5E_INNER_TTC_FT_LEVEL + 1,
>  	MLX5E_ACCEL_FS_PSP_ERR_FT_LEVEL,

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 707af8f014e87..06aaf15a6f910 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -168,6 +175,85 @@ struct mlx5_fs_chains *mlx5e_nic_chains(struct mlx5e_tc_table *tc)
>  	return tc->chains;
>  }
>  

[ ... ]

> +static void mlx5e_tc_postdecrypt_init(struct mlx5e_priv *priv,
> +				      struct mlx5e_tc_table *tc)
> +{
> +	u32 index = mlx5e_get_devlink_param_postdecrypt_chain(priv->mdev);
> +	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(priv->fs, false);
> +	struct mlx5_core_dev *mdev = priv->mdev;
> +	struct mlx5_chains_attr attr = {};
> +	struct mlx5_fs_chains *chains;
> +	struct mlx5_flow_table *t;
> +
> +	tc->postdecrypt.index = index;
> +	if (!index)
> +		return;

[ ... ]

> +	chains = mlx5_chains_create(mdev, &attr);
> +	if (IS_ERR(chains))
> +		goto err;
> +
> +	t = mlx5_chains_get_table(chains, 0, 1, MLX5E_TC_FT_LEVEL);
> +	if (IS_ERR(t))
> +		goto err_table;

[Severity: Low]

Does anything read tc->postdecrypt.index at this commit?

The commit message and the new mlx5.rst entry describe postdecrypt_chain
as the "Index of the TC chain for IPsec decrypted packets". However, TC
filter offload still goes through tc->chains via mlx5e_nic_chains().

The only table created here is chain 0, prio 1 of a private chains
object, and nothing populates it.

When postdecrypt_chain is non-zero, ipsec_rx_decrypted_pkt_def_dest() now
sends decrypted traffic into this empty table, and the traffic then misses
back to the TTC table. A filter added with "tc filter ... chain N" still
goes into the normal NIC chain N.

The next patch, "net/mlx5e: TC, match IPsec decrypted packets in
postdecrypt_chain", adds the chain index handling. It adds
mlx5e_tc_is_postdecrypt_chain(), mlx5e_tc_postdecrypt_attr_init() and
mlx5e_nic_attr_chains(). With the whole series applied this looks fine. At
this commit, the only effect is an extra empty steering hop.

Could the commit message say that the chain only becomes usable in the
following patch? Alternatively, could the param be added once filters can
actually reach the table?

> +
> +	tc->postdecrypt.chains = chains;
> +	tc->postdecrypt.t = t;
> +	return;
> +
> +err_table:
> +	mlx5_chains_destroy(chains);
> +err:
> +	mlx5_core_warn(mdev, "postdecrypt_chain %u is not available\n", index);
> +}
> +
> +static void mlx5e_tc_postdecrypt_cleanup(struct mlx5e_tc_table *tc)
> +{
> +	if (!tc->postdecrypt.chains)
> +		return;

[Severity: Low]

mlx5e_tc_postdecrypt_init() sets tc->postdecrypt.index before the
capability checks and before the table is created.

On each failure path the index stays non-zero, while tc->postdecrypt.chains
and tc->postdecrypt.t stay NULL. This early return also leaves the index
set.

Could a later user rely on the non-zero index and dereference the NULL
chains pointer?

In the final state of the series that does not seem to happen. In the
follow-up patch, mlx5e_tc_postdecrypt_attr_init() runs this check before
it sets MLX5_ATTR_FLAG_POSTDECRYPT:

    if (!tc->postdecrypt.chains) {
        NL_SET_ERR_MSG_MOD(f->common.extack,
                           "postdecrypt_chain is not available");
        return -EOPNOTSUPP;
    }

mlx5e_nic_attr_chains() returns tc->postdecrypt.chains only when that flag
is set. The users that look only at the index, validate_goto_chain() and
mlx5e_tc_offload_class(), never touch chains.

In effect, a non-zero index with no chains reserves chain N and rejects
filters on it. If that is intended, could a short comment in
mlx5e_tc_postdecrypt_init() say so?

> +
> +	mlx5_chains_put_table(tc->postdecrypt.chains, 0, 1, MLX5E_TC_FT_LEVEL);
> +	mlx5_chains_destroy(tc->postdecrypt.chains);
> +	memset(&tc->postdecrypt, 0, sizeof(tc->postdecrypt));
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214195423.1399212-1-acassen%40corp.free.fr
