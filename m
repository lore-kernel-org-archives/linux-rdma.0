Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935035;
	b=VMd6/bHSFZY4DJV+4qnsl48eAqjThxTz5zBMIadSLITEDtINXQUF1NNK6W5Yqla8wPML
	 vtcmH3C7bwCxQsl9DBC7zhS1EI0I6H5y3vSI+cjWO7EangvRbOzeE3YnWFORWCZxcKh3W
	 oYoZLt1IkScgsoq3KRmD1qiZJ+ceGghHumIcRTTma+TzK2x1XC9lEQGmy1MbB+piuPSVv
	 sO1Zf6HEN/txBzWA1HmT70BzYtsSTCzt9y87wpn4CgaR4Rwb2lkJ3E2/OB8yhQDYXlCzs
	 bWXDKAIiQi3JjhefaWMdHFx3Lu5tJTMuUTfcBNW7Jk85+P9hZer10zcSlc7lTKSF5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935035;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vICYMt5P2Nt4KaQlNEjir5fLSJVtXL5X85eVcs2+Rww=;
	b=a64iJzyJLyoNsfYPSc+K3mONW0zr1S+eIhT8gq2ogLhElg3oDUVCakn8WHAejpzuLauD
	 hr76K6gNlziNk5WVEMWJLZ+O46ib+H37tcIaKtypAk/t3VISe4wfmlkAKsJ0nOvxANqGl
	 wJORhoTa/0h+N8+cYjUssVvzzuU7sMJL/8Urk1shQvz3j70bEbLb/te3MJhwL3jNkdJPG
	 KM0vpmwxVdzOZjG09b2tYrl6Gh0l9IKCm8/2kQZOQMahS9r3wq3YVezVRYsPFoa3DS8Cm
	 cRw1U89zFdKhTVzUClCRN+DxrQglrhqZvjSpyGTf3l7RwUhtTiKhVGdHywcTLWPRdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjHiphfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B999D606A691;
	Thu, 10 Dec 2026 20:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjHiphfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84FAF1F00A13;
	Thu, 10 Dec 2026 20:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935035;
	bh=vICYMt5P2Nt4KaQlNEjir5fLSJVtXL5X85eVcs2+Rww=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KjHiphfX4LcUmua7sfrwNuUaRkNhUfK0WyWI8SXML54UVfa9NWbE0QEC/HdkOkxLl
	 Wcwo+6CorCxBUOvxwjmGKi1AT2NUf8amSdzplJFIc78HEzrGiLpETDHyGH49LeGHue
	 ObVlniiMQuEqA9y9ePKNWefHiZUgrlzy7hA5MklSPc+g8Ljh9vFTKI6slDuuUsITo7
	 WKBNmRGExhxAIpPWoA6zZHX+sUOmE/oGLs6DPk0tcz7jiaHU8rQE94/33r9mJ4p3YM
	 tMVPqoNa9GMKZ7ane59UgVf3FOAJNi0JC9Q55MfmVl/caZXm3wanp3lB2EIcF+i7H5
	 ZgSgyBmmlReuA==
Subject:
 Re: [PATCH net-next V5 4/7] net/mlx5e: psp: Decapsulate RX PSP packets in HW
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:13 +0000
Message-ID: <179693503309.3148.5264159139168720576@kernel.org>
In-Reply-To: <20261207203614.1309090-5-tariqt@nvidia.com>
References: <20261207203614.1309090-5-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mlx5e_fix_features() now drops NETIF_F_LRO while
  mlx5e_psp_rx_decap_is_active(priv) is true, which means…
- [Medium] One capability bit, MLX5_CAP_FLOWTABLE_NIC_RX(mdev,
  reformat_del_psp_transport) via mlx5e_psp_rx_decap_supported(), turns…
- [Low] The commit message attributes the SPI copy to the wrong steering
  table.
- [Low] net/mlx5e: accel_psp_fs_rx_decap_ft_create() omits autogroup
  max_num_groups

--

net/mlx5e: psp: Decapsulate RX PSP packets in HW

This commit adds a PSP decap steering table between the PSP check and rx
tables. PSP packets without header extensions are now decapsulated in HW,
which lets HW GRO work on them. Packets with extensions still take the SW
decap path, unsupported PSP versions are dropped, and LRO is made mutually
exclusive with PSP when HW decap is supported.

> Refactor PSP to decapsulate ingress packets in HW by adding a decap
> steering table between the PSP check and rx tables, containing:
> - one rule per supported PSP version, for PSP headers without
>   extensions (hdr_ext_len == 1), which:
>   - copies SPI into REG_B (which ends up as cqe.ft_metadata)

[Severity: Low]
Is this description accurate? The decap rules built in
accel_psp_fs_rx_decap_ft_create() only reformat, set the flow_tag and
forward:

    flow_act.action = MLX5_FLOW_CONTEXT_ACTION_PACKET_REFORMAT |
                      MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
    flow_act.pkt_reformat = reformat;

The SPI copy (PSP_HEADER_1 -> METADATA_REG_B) is attached to the decrypt
rule in accel_psp_fs_rx_decrypt_ft_create() through fs->decrypt_modify_hdr.
That rule matches every UDP packet to PSP_DEFAULT_UDP_PORT. This includes
packets with extension headers and packets that the check or decap tables
later drop.

The message also leaves out one change. When HW decap is supported, the
decrypt rule no longer sets the MLX5E_ACCEL_FLOW_TAG_PROTO_PSP flow_tag,
so the PSP marker comes only from the decap table rules.

Could the commit message say where the SPI copy and the flow_tag are
actually set?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
> index 0999755b3d92c..01cbffc46550a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c

[ ... ]

> @@ -527,6 +768,7 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
>  				  struct netlink_ext_ack *extack)
>  {
>  	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
> +	bool decap = mlx5e_psp_rx_decap_supported(fs->mdev);
>  	int i, err;
>  
>  	err = mlx5e_accel_block_tc_offload(fs->mdev);
> @@ -541,11 +783,30 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
>  		goto err_unblock_tc;
>  	}
>  
> +	/* Without HW decap, all PSP packets are decapsulated in SW. */
> +	if (decap) {
> +		err = accel_psp_fs_rx_decap_ft_create(fs, &fs->decap);
> +		if (err) {
> +			NL_SET_ERR_MSG(extack,
> +				       "Failed creating RX decap steering table");
> +			goto err_ft;
> +		}
> +	}
> +
>  	err = accel_psp_fs_rx_check_ft_create(fs, &fs->check);
>  	if (err) {
>  		NL_SET_ERR_MSG(extack,
>  			       "Failed creating RX check steering table");
> -		goto err_ft;
> +		goto err_decap_ft;
> +	}
> +
> +	if (decap) {
> +		err = accel_psp_fs_rx_spi_modify_hdr_alloc(fs);
> +		if (err) {
> +			NL_SET_ERR_MSG(extack,
> +				       "Failed allocating RX SPI copy action");
> +			goto err_check_ft;
> +		}
>  	}

[Severity: Medium]
Is one capability bit enough to cover everything this layout needs?
mlx5e_psp_rx_decap_supported() only checks:

    MLX5_CAP_FLOWTABLE_NIC_RX(mdev, reformat_del_psp_transport)

The HW decap path also relies on two other things:

- NIC RX matching on the misc6 psp_version and psp_hdr_ext_len fields,
  in setup_fte_psp_version()
- a modify header COPY from MLX5_ACTION_IN_FIELD_PSP_HEADER_1 into
  METADATA_REG_B, in accel_psp_fs_rx_spi_modify_hdr_alloc()

No capability check covers either of these.

psp_hdr_ext_len also came into the ifc in a later commit (12da9ec44209
"net/mlx5: Add PSP header extension length match field") than
reformat_del_psp_transport and psp_version (bee40a7d0bd1).

Firmware could advertise the reformat bit but reject the misc6 match or
the PSP_HEADER_1 copy. In that case mlx5_add_flow_rules() or
mlx5_modify_header_alloc() fails, accel_psp_fs_rx_create() unwinds, and
accel_psp_fs_create() fails. PSP then can't be enabled at all on a device
that ran PSP with the SW decap path before this patch.

Could the code check those capabilities too? Or could it fall back to the
SW decap layout when the decap table or the SPI copy can't be created?

A related question about the commit message. It says the reformat
"recomputes iph->tot_len" and "recomputes IP checksum". PSP4 and PSP6
traffic share the decap table: both decrypt tables forward to
fs->check.ft, and the check table forwards to fs->decap.ft.

Does the REMOVE_PSP_TRANSPORT reformat also update the IPv6 payload_len?
If so, could the message describe that case?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 8be8810659596..ac3c402d6412a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -4718,6 +4718,11 @@ static netdev_features_t mlx5e_fix_features(struct net_device *netdev,
>  		}
>  	}
>  
> +	if (mlx5e_psp_rx_decap_is_active(priv) && (features & NETIF_F_LRO)) {
> +		netdev_warn(netdev, "LRO is incompatible with PSP\n");
> +		features &= ~NETIF_F_LRO;
> +	}
> +

[Severity: Medium]
What re-runs feature resolution when PSP is toggled?
mlx5e_psp_rx_decap_is_active() depends on priv->psp->fs->decap.ft.
mlx5e_psp_set_config() creates and destroys that table:

    netdev_lock(priv->netdev);
    if (!psp_enabled && enable_psp)
        err = accel_psp_fs_create(priv, extack);
    else if (psp_enabled && !enable_psp)
        accel_psp_fs_destroy(priv);
    netdev_unlock(priv->netdev);

mlx5_accel_psp_fs_cleanup_rx_tables() destroys it too. None of these
paths call netdev_update_features() or schedule mlx5e_update_features().

For example, with PSP active, "ethtool -K <dev> lro on" puts LRO in
wanted_features and this check strips it. If PSP is then disabled through
the PSP netlink family, LRO stays off ("off [requested on]"). It stays off
until some unrelated event calls netdev_update_features().

The XDP and hwtstamp constraints in this function are followed by a
features update. For example, mlx5e_xdp_set() does:

    /* Need to fix some features. */
    if (!err)
        netdev_update_features(netdev);

The XSK refcnt constraint has the same gap, so not every constraint here
follows this pattern.

mlx5e_psp_set_config() runs under the netdev instance lock without RTNL,
and __netdev_update_features() asserts RTNL. Would this need a deferred
update such as mlx5e_update_features()?

[ ... ]

> @@ -403,6 +432,181 @@ int accel_psp_fs_rx_check_ft_create(struct mlx5e_psp_fs *fs,
>  	return err;
>  }
>  
> +static
> +void accel_psp_fs_rx_decap_ft_destroy(struct mlx5e_psp_fs *fs,
> +				      struct mlx5e_psp_rx_decap_table *decap)
> +{
> +	int i;
> +
> +	accel_psp_fs_del_flow_rule(&decap->unsupported_rule);
> +	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
> +		accel_psp_fs_del_flow_rule(&decap->ext_rule[i]);
> +		accel_psp_fs_del_flow_rule(&decap->rule[i]);
> +	}
> +	if (decap->reformat) {
> +		mlx5_packet_reformat_dealloc(fs->mdev, decap->reformat);
> +		decap->reformat = NULL;
> +	}
> +	accel_psp_fs_destroy_flow_group(&decap->drop_group);
> +	accel_psp_fs_destroy_ft(&decap->ft);
> +}
> +
> +/* Match a PSP version and, with @no_ext, a PSP header without extensions. */
> +static void setup_fte_psp_version(struct mlx5_flow_spec *spec, u8 version,
> +				  bool no_ext)
> +{
> +	void *misc_c, *misc_v;
> +
> +	memset(spec, 0, sizeof(*spec));
> +	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_6;
> +	misc_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
> +			      misc_parameters_6);
> +	misc_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
> +			      misc_parameters_6);
> +	MLX5_SET_TO_ONES(fte_match_set_misc6, misc_c, psp_version);
> +	MLX5_SET(fte_match_set_misc6, misc_v, psp_version, version);
> +	if (no_ext) {
> +		MLX5_SET_TO_ONES(fte_match_set_misc6, misc_c, psp_hdr_ext_len);
> +		MLX5_SET(fte_match_set_misc6, misc_v, psp_hdr_ext_len,
> +			 PSP_HDRLEN_NOOPT);
> +	}
> +}
> +
> +/* Decapsulated packets continue to the rx table.
> + * Packets with PSP header extensions are not decapsulated.
> + * Unsupported PSP versions are dropped, per the PSP spec.
> + */
> +static
> +int accel_psp_fs_rx_decap_ft_create(struct mlx5e_psp_fs *fs,
> +				    struct mlx5e_psp_rx_decap_table *decap)
> +{
> +	struct mlx5_pkt_reformat_params reformat_params = {};
> +	struct mlx5_flow_table_attr ft_attr = {};
> +	struct mlx5_flow_destination dest = {};
> +	struct mlx5_core_dev *mdev = fs->mdev;
> +	struct mlx5_pkt_reformat *reformat;
> +	struct mlx5_flow_handle *rule;
> +	struct mlx5_flow_spec *spec;
> +	int i, err = 0;
> +
> +	spec = kvzalloc_obj(*spec);
> +	if (!spec)
> +		return -ENOMEM;
> +
> +	/* Create FT */
> +	ft_attr.max_fte = 1 + 2 * MLX5E_PSP_NUM_SUPPORTED_VERSIONS;
> +	ft_attr.level = MLX5E_ACCEL_FS_PSP_DECAP_FT_LEVEL;
> +	ft_attr.prio = MLX5E_NIC_PRIO;
> +	ft_attr.flags = MLX5_FLOW_TABLE_TUNNEL_EN_REFORMAT;
> +	ft_attr.autogroup.num_reserved_entries = 1;
> +	err = accel_psp_fs_create_ft(fs, &ft_attr, &decap->ft);
> +	if (err) {
> +		mlx5_core_err(mdev, "fail to create psp decap rx ft err=%d\n",
> +			      err);
> +		goto out_spec;
> +	}
> +
> +	/* Create drop group */
> +	err = accel_psp_fs_create_miss_group(decap->ft, &decap->drop_group);
> +	if (err) {
> +		mlx5_core_err(mdev,
> +			      "fail to create psp decap rx drop_group err=%d\n",
> +			      err);
> +		goto out_err;
> +	}
> +
> +	/* Add default drop rule */
> +	err = accel_psp_add_drop_rule(decap->ft, NULL, fs->rx_bad_counter,
> +				      &decap->unsupported_rule);
> +	if (err) {
> +		mlx5_core_err(mdev,
> +			      "fail to create psp decap unsupported versions drop rule err=%d\n",
> +			      err);
> +		goto out_err;
> +	}
> +
> +	/* pkt_reformat: decap PSP transport */
> +	reformat_params.type = MLX5_REFORMAT_TYPE_REMOVE_PSP_TRANSPORT;
> +	reformat = mlx5_packet_reformat_alloc(mdev, &reformat_params,
> +					      MLX5_FLOW_NAMESPACE_KERNEL);
> +	if (IS_ERR(reformat)) {
> +		err = PTR_ERR(reformat);
> +		mlx5_core_err(mdev,
> +			      "fail to alloc psp decap reformat err=%d\n",
> +			      err);
> +		goto out_err;
> +	}
> +	decap->reformat = reformat;
> +
> +	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
> +	dest.ft = fs->rx.ft;
> +
> +	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
> +		u8 version = psp_supported_versions[i];
> +		struct mlx5_flow_act flow_act = {};
> +
> +		/* match(version, no ext) => decap, fwd to the rx table */
> +		setup_fte_psp_version(spec, version, true);
> +
> +		/* Set the PSP decap marker and version in the flow tag. */
> +		spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
> +		spec->flow_context.flow_tag =
> +			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
> +				   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP) |
> +			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PSP_VER_MASK, version);
> +
> +		flow_act.action = MLX5_FLOW_CONTEXT_ACTION_PACKET_REFORMAT |
> +				  MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +		flow_act.pkt_reformat = reformat;
> +
> +		rule = mlx5_add_flow_rules(decap->ft, spec, &flow_act, &dest,
> +					   1);
> +		if (IS_ERR(rule)) {
> +			err = PTR_ERR(rule);
> +			mlx5_core_err(mdev,
> +				      "fail to create psp decap rule err=%d\n",
> +				      err);
> +			goto out_err;
> +		}
> +		decap->rule[i] = rule;
> +	}
> +
> +	/* Added after the decap rules, which thus take precedence. */
> +	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
> +		u8 version = psp_supported_versions[i];
> +		struct mlx5_flow_act flow_act = {};
> +
> +		/* match(version) => fwd to the rx table without decap */
> +		setup_fte_psp_version(spec, version, false);
> +
> +		/* Set the PSP marker in the flow tag. */
> +		spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
> +		spec->flow_context.flow_tag =
> +			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
> +				   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);
> +
> +		flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +
> +		rule = mlx5_add_flow_rules(decap->ft, spec, &flow_act, &dest,
> +					   1);
> +		if (IS_ERR(rule)) {
> +			err = PTR_ERR(rule);
> +			mlx5_core_err(mdev,
> +				      "fail to create psp no decap rule err=%d\n",
> +				      err);
> +			goto out_err;
> +		}
> +		decap->ext_rule[i] = rule;
> +	}
> +	goto out_spec;
> +
> +out_err:
> +	accel_psp_fs_rx_decap_ft_destroy(fs, decap);
> +out_spec:
> +	kvfree(spec);
> +	return err;
> +}
> +
>  static void
>  accel_psp_fs_rx_decrypt_ft_destroy(struct mlx5e_psp_fs *fs,
>  				   struct mlx5e_psp_rx_decrypt_table *decrypt)

[Severity: Low]
Should this table also set ft_attr.autogroup.max_num_groups?

accel_psp_fs_rx_decap_ft_create() leaves it at 0, so
mlx5_create_auto_grouped_flow_table() sets
ft->autogroup.required_groups to 0. That makes this check in
alloc_auto_flow_group() always false:

    if (ft->autogroup.num_groups < ft->autogroup.required_groups)
        group_size = ft->autogroup.group_size;

group_size then falls back to 1.

The two decap rules share the same match criteria (psp_version plus
psp_hdr_ext_len). The two ext rules also share theirs (psp_version
only). With 1-entry groups, the second rule in each loop gets
-ENOSPC in try_add_to_existing_fg(). Each time, a new auto group is
created with the same mask. The table ends up with four 1-entry
groups plus drop_group, instead of two shared groups plus
drop_group.

Rule ordering still works, because mlx5_ft_pool_get_avail_sz()
rounds the table size up. The extra groups still cost something:

- two extra CREATE_FLOW_GROUP/DESTROY_FLOW_GROUP firmware commands
- extra flow group lookups on the RX path for AES-GCM-256 packets,
  packets with extension headers, and unsupported versions

The sibling tables in accel_psp_fs_rx_check_ft_create() and
accel_psp_fs_rx_decrypt_ft_create() both set max_num_groups. Was
ft_attr.autogroup.max_num_groups = 2 intended here as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
