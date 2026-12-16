Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411534;
	b=QK4we5MDeWJsIYIz7DdQAkAlGPxthZJdE3n7NIXzwP6jFlXUiw2GkvQSvugq9twyPWl3
	 Lns0txo8nTbkgZUzuMvsb6+z61PH7GflxkSSOTUA5dt7htGc+ZZt9UL9WgdKchED6sU0K
	 fgrBtApI1Ex5smrPcmSu1MNN2HHWSdOiwIebpflGfSMyzK+VvW/snuGA8oDfBdSu7JriS
	 BT/nqxjqjzvDComszihpqeVSuGbD9mK1WMa1qzKho0j+AGwGHrdza+WAcw1GGXSIDcknu
	 XApipKBQ9kv8/E6WesJKKVydb+nTI2yPAR8t0TiBv61b5wGJWvfZ23BQK37ZO8njfcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oNd+Lww9I3lyDNAR3OpkVVJO3HyAYfDC9mxYS98f0ww=;
	b=ktBlNs1riE2QGE0wnkkE26q8o+5V30K+7oSOfRzB18CPmv5wDPU3l1Xnj1WvbhPfyH3g
	 +VjrCBKP4JGCZV6q1OGeqv+w/BuRl5174y7xQHt1CSBjym8SAi6nPTrLBStvAbkojumUj
	 qxI7sqqtGfSFIvzpuFZC70l8P80vWajqZ0A6ZtNL3hmFICRsaaKq71rlhsZ/GHQSfrbuA
	 wp8sf8IzK4yEjyH1m24TRE3EJ6YObvvyFcF/pa16WdJojwF11QjnIF3drtdVgzy2ovZXI
	 JPiefeIBDMupUhzWkD4d1KFnSkTstyg8HeCF1XUwSUwM2DFz+zZ2/JOGC9wEgz5oghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxZkZ4r2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35F5606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxZkZ4r2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97B6C1F00936;
	Wed, 16 Dec 2026 08:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411534;
	bh=oNd+Lww9I3lyDNAR3OpkVVJO3HyAYfDC9mxYS98f0ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxZkZ4r23nuwgowVzQyFvy5rr35UTgtin+FuWteOxG/YEa3jWVYfetZihPBC9/4HH
	 r36cGedstXHXvmNCJl+aT+xZfpSPjrJG1BHRUm8pa70iDY1+sAyRmID6k3amxFSvbw
	 oFFMSrhGUom4StHVu4P5SFwojvfpq64pwBzgJj2xD0O44mwWjW4LFypDolFLdSBWhj
	 le4Wm91lf3dt7MHNDkCmiBIzHaMtgkCsfuSdBkLk1CguUNeN5YhydVc4amsNgQCUry
	 /qf/juWfoVkdQMuiG72gkxF9lcCytGIsz0j/xFmVTgF2cbW4/HSseLBEzyqBiBsAQ8
	 GpFBr5Onkstow==
Message-ID: <sashiko-outbox-272593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V2 2/2] net/mlx5: Add controller number for SF
 and ECVF phys_port_name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215085734.835083-3-tariqt@nvidia.com>
References: <20261215085734.835083-1-tariqt@nvidia.com>
 <20261215085734.835083-3-tariqt@nvidia.com>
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
Date: Wed, 16 Dec 2026 08:58:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net/mlx5: local self-PF SF falsely marked external in devlink
  port attrs
- [Medium] net/mlx5: ECVF and SF ports before shared FDB keep stale
  controller 0
- [Medium] net/mlx5: unsynchronized phys_port_ctrl_num race with SF and
  ECVF add
- [Medium] net/mlx5: mlx5_sf_new_check_attr() rejects self-PF controller
  on non-ECPF
--

commit 54cb820ea4f4ca89b1dfe214a6412e8f21fa4995
Author: Chris Mi <cmi@nvidia.com>

net/mlx5: Add controller number for SF and ECVF phys_port_name

This commit reads each PF's controller number from QUERY_ESW_FUNCTIONS and
assigns a non-zero phys_port_ctrl_num to non-master PCI links in shared FDB
mode so their SF and EC VF representors get unique phys_port_name prefixes.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c b/d=
rivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> index 90209e4b99f78..6cd613a3baa47 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> @@ -192,6 +192,44 @@ void mlx5_lag_destroy_single_fdb(struct mlx5_lag *ld=
ev)
>  	mlx5_lag_destroy_single_fdb_filter(ldev, MLX5_LAG_FILTER_ALL);
>  }
> =20
> +static void mlx5_self_controller_set(struct mlx5_lag *ldev, u32 filter)
> +{
> +	struct mlx5_core_dev *dev, *master_dev =3D NULL;
> +	struct mlx5_esw_functions *esw_funcs;
> +	struct mlx5_eswitch *esw;
> +	int i;
> +
> +	mlx5_lag_for_each(i, 0, ldev, filter) {
> +		dev =3D mlx5_lag_fn(ldev, i)->dev;
> +		esw =3D dev->priv.eswitch;
> +		esw_funcs =3D &esw->esw_funcs;
> +		if (!mlx5_lag_is_master(dev))
> +			esw_funcs->phys_port_ctrl_num =3D esw_funcs->ctrl_num;
> +		else
> +			master_dev =3D dev;
> +	}
> +
> +	if (!master_dev)
> +		return;
> +
> +	mlx5_lag_for_each(i, 0, ldev, filter) {
> +		struct mlx5_esw_functions *master_esw_funcs;
> +		u32 host_ctrl_num, master_host_ctrl_num;
> +		struct mlx5_eswitch *master_esw;
> +
> +		dev =3D mlx5_lag_fn(ldev, i)->dev;
> +		esw =3D dev->priv.eswitch;
> +		esw_funcs =3D &esw->esw_funcs;
> +		host_ctrl_num =3D esw_funcs->ctrl_num;
> +
> +		master_esw =3D master_dev->priv.eswitch;
> +		master_esw_funcs =3D &master_esw->esw_funcs;
> +		master_host_ctrl_num =3D master_esw_funcs->ctrl_num;
> +		if (host_ctrl_num =3D=3D master_host_ctrl_num)
> +			esw_funcs->phys_port_ctrl_num =3D 0;
> +	}
> +}

[Severity: Medium]
Can concurrent SF or EC VF port creation race on phys_port_ctrl_num with
mlx5_self_controller_set() and mlx5_self_controller_reset()?

Both writers hold ldev->lock without taking each PF's devl_lock, while
mlx5_devlink_sf_port_new() holds only devl_lock and
mlx5_eswitch_load_ec_vf_vports() (when FDB is already created) holds only
devl_lock and reps_lock.  Because mlx5_self_controller_set() publishes
ctrl_num in the first loop and clears same-host non-master PFs back to 0 in
the second, a concurrent reader can observe the transient value:

CPU0 (shared FDB create)          CPU1 (devlink port add)
mlx5_self_controller_set()
  phys_port_ctrl_num =3D ctrl_num
                                  mlx5_devlink_sf_port_new()
                                    mlx5_sf_get_self_controller()
                                      reads ctrl_num  <-- transient value
                                    mlx5_eswitch_load_sf_vport()
  if (host_ctrl_num =3D=3D master)
    phys_port_ctrl_num =3D 0

A concurrent SF or EC VF add on that PF then permanently registers with a
bogus non-zero controller number.

In addition, mlx5_devlink_sf_port_new() reads phys_port_ctrl_num without
locking or READ_ONCE() across mlx5_sf_new_check_attr(),
mlx5_sf_get_self_controller(), and mlx5_esw_offloads_controller_valid(), so
a concurrent mlx5_self_controller_reset() can cause a spurious -EINVAL in
mlx5_sf_alloc(), and mlx5_eswitch_load_ec_vf_vports() can register EC VFs on
the same PF with mixed controller numbers.

[ ... ]

> @@ -259,6 +297,9 @@ int mlx5_lag_shared_fdb_create(struct mlx5_lag *ldev,
> =20
>  	if (filter =3D=3D MLX5_LAG_FILTER_PORTS || filter =3D=3D MLX5_LAG_FILTE=
R_ALL)
>  		mlx5_lag_set_vports_agg_speed(ldev);
> +
> +	mlx5_self_controller_set(ldev, filter);
> +
>  	return 0;

[Severity: Medium]
Do EC VF and SF devlink ports registered before mlx5_lag_shared_fdb_create()
keep controller 0 permanently?

mlx5_esw_offloads_pf_vf_devlink_port_attrs_set() and mlx5_sf_add() snapshot
phys_port_ctrl_num once at port initialization, and devlink port attributes
cannot be modified after registration.  In mlx5_devlink_eswitch_mode_set(),
esw_offloads_start() loads EC VF devlink ports while phys_port_ctrl_num is
still 0, before mlx5_sd_eswitch_mode_set() activates shared FDB; since
mlx5_lag_shared_fdb_create() only reloads IB representors, those ports keep
controller 0 and still collide on phys_port_name with the master PCI link.

Symmetrically, mlx5_lag_shared_fdb_destroy() clears phys_port_ctrl_num via
mlx5_self_controller_reset() while existing EC VF and SF ports retain the
non-zero controller prefix, leaving mixed prefixes on the same PF.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c b/drive=
rs/net/ethernet/mellanox/mlx5/core/sf/devlink.c
> index 2002b7f376ee6..bd2ed57495fc1 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
> @@ -244,9 +256,11 @@ static int mlx5_sf_add(struct mlx5_core_dev *dev, st=
ruct mlx5_sf_table *table,
>  {
>  	struct mlx5_eswitch *esw =3D dev->priv.eswitch;
>  	struct mlx5_sf *sf;
> +	u32 controller;
>  	int err;
> =20
> -	sf =3D mlx5_sf_alloc(table, esw, new_attr->controller, new_attr->pfnum,
> +	controller =3D mlx5_sf_get_self_controller(esw, new_attr);
> +	sf =3D mlx5_sf_alloc(table, esw, controller, new_attr->pfnum,
>  			   new_attr->sfnum, extack);
>  	if (IS_ERR(sf))
>  		return PTR_ERR(sf);
> @@ -254,7 +268,7 @@ static int mlx5_sf_add(struct mlx5_core_dev *dev, str=
uct mlx5_sf_table *table,
>  	mlx5_esw_reps_block(esw);
>  	err =3D mlx5_eswitch_load_sf_vport(esw, sf->hw_fn_id,
>  					 MLX5_VPORT_UC_ADDR_CHANGE,
> -					 &sf->dl_port, new_attr->controller,
> +					 &sf->dl_port, controller,
>  					 new_attr->pfnum,
>  					 new_attr->sfnum);

[Severity: Medium]
Can passing a non-zero self-PF controller here cause a local SF to be marked
external in its devlink port attributes?

mlx5_eswitch_load_sf_vport() passes controller to
mlx5_esw_offloads_sf_devlink_port_attrs_set():

drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c:mlx5_esw_offload=
s_sf_devlink_port_attrs_set() {
	hpf_ctrl =3D mlx5_esw_get_hpf_host_number(dev) + 1;
	...
	devlink_port_attrs_pci_sf_set(dl_port, controller, pfnum, sfnum,
				      controller =3D=3D hpf_ctrl);
}

On a non-ECPF eswitch manager, mlx5_esw_hpf_info_init() returns early and
leaves hpf_host_number at 0, so hpf_ctrl is 1.  When the non-master PF has
host_number 0 (phys_port_ctrl_num =3D=3D 1), controller =3D=3D hpf_ctrl eva=
luates to
true and falsely reports the local SF as external to userspace.  Checking
mlx5_core_is_ecpf_esw_manager(dev) and mlx5_esw_sf_is_external(esw,
controller, pfnum) would avoid misclassifying local SFs.

[ ... ]

> @@ -295,9 +311,16 @@ mlx5_sf_new_check_attr(struct mlx5_core_dev *dev, co=
nst struct devlink_port_new_
>  		NL_SET_ERR_MSG_MOD(extack, "External controller is unsupported");
>  		return -EOPNOTSUPP;
>  	}
> +	esw =3D dev->priv.eswitch;
> +	esw_funcs =3D &esw->esw_funcs;
> +	if (new_attr->controller_valid && !new_attr->controller &&
> +	    esw_funcs->phys_port_ctrl_num) {
> +		NL_SET_ERR_MSG_MOD(extack, "Invalid controller supplied");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Does mlx5_sf_new_check_attr() reject a valid self-PF controller on a
non-ECPF eswitch manager?

Right above the new check, mlx5_sf_new_check_attr() rejects any non-zero
new_attr->controller when !mlx5_core_is_ecpf_esw_manager(dev) with
-EOPNOTSUPP.  Because mlx5_esw_self_pf_init() and mlx5_self_controller_set()
populate phys_port_ctrl_num on non-ECPF managers as well (and
mlx5_esw_offloads_controller_valid() explicitly allows it before the ECPF
check), passing any explicit controller attribute on such a manager=E2=80=
=94even its
own phys_port_ctrl_num=E2=80=94is rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215085734.8350=
83-1-tariqt@nvidia.com?part=3D2
