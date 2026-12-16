Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464427;
	b=gBU6ea3dRxOC+QyAbwk04OH/p0UrP4MVmn/muiYjxTNEecAxQ9ZI9OBUYL4ouNhFf6hu
	 cltaW3/SMwKW5o8CDfTsxjrlnWf+Cd5I3ROvdNX07X1n8qZnuTBycheVwOOhMnHeldefL
	 l78uPTwlotZgE3EAs05ksRpR70iww58u2ioGM/55hzIRVKfmFqSDKKKTZnG76aK6jo2L9
	 cXCchCHqTMII1uG03AKZlGcTmrSJMOE8ZKF2nI1H+/4WXE1oDfnRJabGzqNbY4wRn0Jih
	 W1bszpV+kuDi81lOZvBwTzC45zKqhit/zBK+tLTqvaNfjblYkeSZkhEBhJ0EUpySPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464427;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8T1wor3AGtBjmdp1g8xlx9EEBMj72roLYmvJkXf1W2U=;
	b=LgiaCWYsMnfwcBO1s+Z2B/7CKAYv2u+9/lHCVqf0JDoq49JzB+OYSwTrsVBD20HJ0QYa
	 qMTJpGIfepDSSp8OYPxcsvYXSIDjha9+R8dPE4rzt/0Irdg2qOD+yCTa8B6nHD/BO9zRn
	 lVcTuRZ8NMA4i745ZXptdH2cfYJpj245ST4AAhSzz+VSuAV9vjUBHaTPFboy7HXxs+JVL
	 3KYd0QEYn9lbOaeOjLibCIli7GttG46+YF1I7l4wu4+mGz6DR8LfoQj5x4pdMQAQOhGwx
	 Uhc9dn9kb+Ve0XJp7uns33HicTpcqLIQb5rKh5XgZI55JDSkVrmGjupEFpdmnWuBFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fELB3p0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2A4606A332;
	Wed, 16 Dec 2026 23:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fELB3p0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60121F01562;
	Wed, 16 Dec 2026 23:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464426;
	bh=8T1wor3AGtBjmdp1g8xlx9EEBMj72roLYmvJkXf1W2U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fELB3p0qVt7z0Vdy8zzxOJ2WEx2qEaks4Rcaq42LFh2CnKoR9J6I17WdldJYSxEie
	 s5dCi0NtJO/aXvwbFdYYRE2qING1T/UIlcF6znytMQjA40030owBf1IpyJbFh13nIL
	 6+JjIMB/oNYiDrrJ/XUyMMbb2m5vBJ4Jok1SkyS0YPh2RM+MKLQtTk8ADjYBz/ueti
	 KVG49PYCjJHzSWTC+6voQBs2caND6Ysa7A/gWRcQ07D9J030AEGyHcD8mPNDH1C6pG
	 nqPOfkMpaGvXL+B2d0ZkE0TBgmEM7pM54tSMXtUtOgUtHDNwoe4o7EOlRf/DFe6MqU
	 D/60pZjotVRoA==
Subject: Re: [PATCH net-next 4/4] net/mlx5: SD, allow cross-PF flow table
 aliases for RX
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com
Date: Wed, 16 Dec 2026 23:40:25 +0000
Message-ID: <179746442547.3147.1900288956396368683@kernel.org>
In-Reply-To: <20261215084011.817099-5-tariqt@nvidia.com>
References: <20261215084011.817099-5-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mlx5_create_dest_alias_ft() connects the alias by building a
  zeroed stack `struct mlx5_flow_table next_ft = {}` with only `.id =…
- [Low] mlx5_create_dest_alias_ft() and mlx5_destroy_dest_alias_ft() are
  exported with EXPORT_SYMBOL from…
- [Low] mlx5_create_dest_alias_ft() issues ALLOW_OTHER_VHCA_ACCESS on
  remote_ft with a random access key (sd.c:706-711).
- [Low] sd_create_alias_ft() (sd.c:642-664), now reached from the
  exported mlx5_create_dest_alias_ft(), always sets alias_attr.vhca_id =…
- [Low] mlx5_create_dest_alias_ft() dereferences remote_ft
  (find_root(&remote_ft->node)->dev, ->uid, ->type, ->id) and sends…

--

net/mlx5: SD, allow cross-PF flow table aliases for RX

This commit adds mlx5_create_dest_alias_ft() and
mlx5_destroy_dest_alias_ft(). They create a local unmanaged flow table
whose miss action points to a firmware alias of a flow table on another
PF. The existing SD TX alias helper is renamed to sd_create_alias_ft()
and generalized to any pair of PFs so it can be reused here.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> index f843efbca660c..0695bd0c5595f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> @@ -639,13 +639,13 @@ static void sd_cmd_unset_primary(struct mlx5_core_dev *primary)
>  	mlx5_destroy_flow_table(sd->tx_ft);
>  }
>  
> -static int sd_secondary_create_alias_ft(struct mlx5_core_dev *secondary,
> -					struct mlx5_core_dev *primary,
> -					struct mlx5_flow_table *ft,
> -					u32 *obj_id, u8 *alias_key)
> +static int sd_create_alias_ft(struct mlx5_core_dev *dev,
> +			      struct mlx5_core_dev *owner,
> +			      struct mlx5_flow_table *ft,
> +			      u32 *obj_id, u8 *alias_key)
>  {
>  	u32 aliased_object_id = (ft->type << FT_ID_FT_TYPE_OFFSET) | ft->id;
> -	u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(primary, vhca_id);
> +	u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(owner, vhca_id);

[Severity: Low]
This helper now also backs the exported RX alias API. It always uses the
owner's HW vhca_id and leaves alias_attr.vhca_id_type at its default.

The other in-tree user of the same FLOW_TABLE_ALIAS object,
ipsec_fs_create_aliased_ft() in lib/ipsec_fs_roce.c, picks the SW
vhca_id when firmware supports it:

	if (MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id_valid) &&
	    MLX5_CAP_GEN(ibv_allowed, ft_alias_sw_vhca_id)) {
		vhca_id_to_be_accessed = MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id);
		alias_attr.vhca_id_type = VHCA_ID_TYPE_SW;
	} else {
		...
		if (MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id_valid))
			mlx5_core_warn(ibv_owner, "IPsec with migration isn't supported, ...");
	}

This behaviour comes unchanged from the SD TX alias code, and
mlx5_sd_is_supported() limits SD to PFs, so it may not matter in
practice.

Should the generalized helper use the same SW/HW vhca_id selection? Or
is the HW vhca_id always correct for the cross-PF RX case?

[ ... ]

> @@ -671,6 +671,74 @@ static void sd_secondary_destroy_alias_ft(struct mlx5_core_dev *secondary)
>  				   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
>  }
>  

[ ... ]

> +/*
> + * Firmware lets a table be opened to another vHCA only once, so call this once
> + * per remote_ft. After a failure, remote_ft can't be aliased until recreated.
> + */
> +struct mlx5_flow_table *
> +mlx5_create_dest_alias_ft(struct mlx5_flow_namespace *ns,
> +			  struct mlx5_flow_table_attr *ft_attr,
> +			  struct mlx5_flow_table *remote_ft, u32 *alias_id)
> +{
> +	struct mlx5_core_dev *remote = find_root(&remote_ft->node)->dev;

[Severity: Low]
What keeps remote_ft and the remote mlx5_core_dev alive while this runs?

The function reads remote_ft->uid, ->type and ->id and sends two
sleeping firmware commands to the remote device. It takes no reference
or lock on the remote flow steering root (chain_lock or fs node
refcount), and none on the peer device (devcom).

The returned unmanaged table holds no reference on remote_ft either. A
concurrent mlx5_destroy_flow_table(remote_ft) or a remote unload would
leave a dangling alias.

This matches the usual mlx5 fs rule that callers manage table lifetimes.
ipsec_fs_roce handles it in its caller with
mlx5_devcom_for_each_peer_begin().

There is no in-tree caller yet. Could the serialization requirement for
remote_ft be documented for users of this exported API?

> +	struct mlx5_cmd_allow_other_vhca_access_attr allow_attr = {};
> +	struct mlx5_core_dev *dev = find_root(&ns->node)->dev;
> +	struct mlx5_flow_table_attr attr = *ft_attr;
> +	struct mlx5_flow_table next_ft = {};
> +	struct mlx5_flow_table *ft;
> +	int err;
> +
> +	if (!ft_miss_alias_supported(dev) || !ft_miss_alias_supported(remote))
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	get_random_bytes(allow_attr.access_key, ACCESS_KEY_LEN);
> +	allow_attr.uid = remote_ft->uid;
> +	allow_attr.obj_type = MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS;
> +	allow_attr.obj_id = (remote_ft->type << FT_ID_FT_TYPE_OFFSET) |
> +			    remote_ft->id;
> +	err = mlx5_cmd_allow_other_vhca_access(remote, &allow_attr);
> +	if (err)
> +		return ERR_PTR(err);

[Severity: Low]
The access key exists only in the stack-local allow_attr and is lost
when the function returns. The comment above says firmware lets a table
be opened only once.

So after a failure here, or after mlx5_destroy_dest_alias_ft(),
remote_ft can't be aliased again until it is recreated.
mlx5_destroy_dest_alias_ft() can't undo the grant either, because there
is no revoke opcode alongside MLX5_CMD_OP_ALLOW_OTHER_VHCA_ACCESS.

Is this one-shot behaviour needed? Two existing paths keep the key:

- The SD TX path opens primary_sd->tx_ft once and lets each secondary
  create its own alias with the retained alias_key.
- ipsec_fs_create_aliased_ft() keeps alias_key so it can recreate the
  alias when from_event is set.

Keeping the key per remote_ft would seem to allow recreating the alias
here too.

If the restriction stays, could it be mentioned at the declarations in
include/linux/mlx5/fs.h and in the commit message? As exported, the
create/destroy pair looks symmetric to external callers.

> +
> +	err = sd_create_alias_ft(dev, remote, remote_ft, alias_id,
> +				 allow_attr.access_key);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	next_ft.id = *alias_id;
> +	attr.next_ft = &next_ft;
> +	attr.flags |= MLX5_FLOW_TABLE_UNMANAGED;
> +	ft = mlx5_create_flow_table(ns, &attr);

[Severity: Medium]
Does this work when ns belongs to a root that uses SW or HW steering
instead of firmware commands?

next_ft here is a zeroed placeholder with only id set. The FW command
backend uses next_ft->id as table_miss_id. The other backends read their
own table pointers instead.

In SMFS, mlx5_cmd_dr_create_flow_table()->set_miss_action():

	next_tbl = next_ft ? next_ft->fs_dr_table.dr_table : NULL;
	if (next_tbl) {
		action = mlx5dr_action_create_dest_table(next_tbl);
		...
	}
	...
	err = mlx5dr_table_set_miss_action(ft->fs_dr_table.dr_table, action);

In HMFS, mlx5_cmd_hws_create_flow_table()->mlx5_fs_set_ft_default_miss():

	next_tbl = next_ft ? next_ft->fs_hws_table.hws_table : NULL;
	err = mlx5hws_table_set_default_miss(ft->fs_hws_table.hws_table, next_tbl);

Both backends get a NULL table, program no miss to the alias, and return
success. Unmanaged tables are not termination tables, so
mlx5_fs_cmd_is_fw_term_table() doesn't send them to the FW commands.

In that case mlx5_create_dest_alias_ft() returns a valid table and
alias_id, but the miss never reaches the remote PF's table. By then
ALLOW_OTHER_VHCA_ACCESS has already been used on remote_ft.

SMFS and HMFS are only installed on FDB roots through
mlx5_flow_namespace_set_mode(). However, the commit message names
steering anchors as a user, and mlx5_ib can create anchors as unmanaged
tables on MLX5_FLOW_NAMESPACE_FDB_BYPASS.

The same placeholder pattern in ipsec_fs_roce.c is only used on NIC
namespaces, and those are always FW backed.

Should mlx5_create_dest_alias_ft() reject namespaces whose root doesn't
use the FW command backend?

> +	if (IS_ERR(ft))
> +		mlx5_cmd_alias_obj_destroy(dev, *alias_id,
> +					   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
> +
> +	return ft;
> +}
> +EXPORT_SYMBOL(mlx5_create_dest_alias_ft);
> +
> +void mlx5_destroy_dest_alias_ft(struct mlx5_flow_table *ft, u32 alias_id)
> +{
> +	struct mlx5_core_dev *dev = find_root(&ft->node)->dev;
> +
> +	mlx5_destroy_flow_table(ft);
> +	mlx5_cmd_alias_obj_destroy(dev, alias_id,
> +				   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
> +}
> +EXPORT_SYMBOL(mlx5_destroy_dest_alias_ft);

[Severity: Low]
This isn't a bug, but nothing in the tree calls mlx5_create_dest_alias_ft()
or mlx5_destroy_dest_alias_ft(), and the rest of the series doesn't add a
caller. The commit message describes the users in the present tense:

  With SD in RoCE LAG, the rules of a slave that are added on the master
  use it to reach a table of the slave, and the steering anchors of a
  slave use it to reach the anchor table on the master.

Could the callers be posted with this patch? If not, could the commit
message say where the users will come from, for example the mlx5-next or
RDMA tree?

Without the callers it is hard to check how they handle the
once-per-remote_ft rule, the cleanup ordering, and serialization against
the remote table.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215084011.817099-1-tariqt%40nvidia.com
