Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454737;
	b=voILvnCAJ+kA/5fSAYBm0zIYRrxlmYd7NVfBePHTRW6lSLIS76j0l4n7+4QX0hKYp7Nk
	 zBWk8aUrM73sm+BgqpX4HLNeLCpmsCN1Qehb3tMAB0Dj+LKs9fopP4sL/S/e9/Fwd7iLF
	 ROKljsZEkTyQrvizkF/Jczc6/1UMebuKvf3dFK22svDzxGI8zENcZ16zx+b/qeQUZetYf
	 OFS0/wCLsEF4aBYjcCfZnoT9pJVvuRRpuOF0v7aFjdtKGmjMsrm3Y7osIEzCD/KGaMMi6
	 z9TH/QHbPSqMdRksqJnqPkdzsy/zMKfiPi++u/A5N+JVK/CaEOGfJbPXTcXNDmDgyjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454737;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tA7VZ7isLPycwkMZXR+0eCBEf/pWWY3QjTxWV8b2hYw=;
	b=UBusMeWd7DFTcl9lAzQQ36wxR+Rr7bn6LiYndtAXFO39qQUHWvoz20wGzTqiYXltqCYP
	 JtaCafw/PUksysTHRNKdPqnDz7x2K8mVGj54Y7m9b5WR4d4pzg7lQH06M39r/3fnwVky/
	 h1Oi43HemoMhmRfv4g+dLnxHS0PYjpARzsiuFAvjgj69iBNXmUdwNTcoYQSiWSCAFHfXr
	 evQQbmWeblP5cbembLsCzgXsbZAw5zt1xLP191IhIlbnGziv68mTJH2MwNS95woqR4pWs
	 7zho5omMAOx7TQ8hu8U63kHXkJHpkNFo9jnXwL7t0ftk13HckOj/jsFy8BMKZAasJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khLnBJ2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD036606A320;
	Wed, 16 Dec 2026 20:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khLnBJ2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589BD1F00936;
	Wed, 16 Dec 2026 20:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454737;
	bh=tA7VZ7isLPycwkMZXR+0eCBEf/pWWY3QjTxWV8b2hYw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=khLnBJ2xmwklXj/FmgdTwuBkVAKA8GwgoFBTLqNIJd7AZahpX5fPA1MHfuaZmag9O
	 LvD5r06vkdY6nZ8qR2AckrUQ2z/G3hiKbmkRDPBrUVle4rHU42W9sBSkUSUbyDnsCP
	 Gls0zhGu9MiGtyxyQ4Fp1JIaJJmE0/RSy+y9XHdK2b4eIqdT0oNC3RbnSXbTzcxRhn
	 v2jGHY+sR9nPNuvu0yR8kgjJC2eGkSzUVo+xeEHJSN6sGPId/J4M94DkTkXbrDD5Lm
	 Nh4FNmOhBtHHUsAxPU9skqodWhtkDIyf//2MdgitXP+RbKEPjeIBiGL4cMLv/TFd7+
	 V3rzbq2yomjgw==
Subject: Re: [PATCH net-next V2 2/2] net/mlx5: Add controller number for SF
 and ECVF phys_port_name
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cmi@nvidia.com, cratiu@nvidia.com,
 gal@nvidia.com, kees+treewide@kernel.org, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 ohartoov@nvidia.com, parav@nvidia.com, saeedm@nvidia.com, shayd@nvidia.com
Date: Wed, 16 Dec 2026 20:58:55 +0000
Message-ID: <179745473589.3136.137455777184369298@kernel.org>
In-Reply-To: <20261215085734.835083-3-tariqt@nvidia.com>
References: <20261215085734.835083-3-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The controller prefix in EC VF and SF devlink port attrs depends
  on the order in which ports are created, so the duplicate…
- [Medium] No common lock protects esw->esw_funcs.phys_port_ctrl_num.
- [Medium] mlx5_self_controller_set() publishes phys_port_ctrl_num in two
  passes, so a wrong non-zero value is briefly visible.
- [Low] On a non-master device, whether 'devlink port add' accepts an
  explicit 'controller 0' now depends on the current LAG/shared-FDB…
- [Low] The patch also changes where the self-PF pfnum comes from on
  every ECPF eswitch manager with query_host_net_function_v1, with or…
- [Low] The ECPF gating differs between default and explicit SF
  controller selection.

--

net/mlx5: Add controller number for SF and ECVF phys_port_name

This commit reads the host_number of each PCI link from the QUERY_PF
entry of QUERY_ESW_FUNCTIONS. When a shared FDB is created, the non-master
PCI links get a non-zero phys_port_ctrl_num, so their SF and EC VF
representors carry a controller prefix in phys_port_name. SF
controller/pfnum validation and the hwc table lookup are also updated so
the self PF can use a non-zero controller number.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
> index faf022a4f170c..4c255a6831797 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
> @@ -81,7 +81,9 @@ static void mlx5_esw_offloads_pf_vf_devlink_port_attrs_set(struct mlx5_eswitch *
>  
>  		memcpy(dl_port->attrs.switch_id.id, ppid.id, ppid.id_len);
>  		dl_port->attrs.switch_id.id_len = ppid.id_len;
> -		devlink_port_attrs_pci_vf_set(dl_port, 0, pfnum,
> +		controller_num = mlx5_esw_get_self_pf_ctrl_num(esw);
> +		pfnum = mlx5_esw_get_self_pf_pfnum(esw);
> +		devlink_port_attrs_pci_vf_set(dl_port, controller_num, pfnum,
>  					      vport_num - base_vport, false);

[Severity: High]
mlx5_esw_get_self_pf_ctrl_num() returns esw_funcs.phys_port_ctrl_num.
That field is non-zero only between mlx5_self_controller_set() and
mlx5_self_controller_reset().

It is read once here, when the EC VF vport is loaded, and the value then
stays in the registered devlink port. mlx5_sf_get_self_controller() does
the same when an SF is added. Nothing refreshes these attrs when the
shared FDB comes or goes.

On the SD path, aren't the EC VF ports created before the shared FDB
exists? In mlx5_devlink_eswitch_mode_set() the vports are loaded first:

mlx5_devlink_eswitch_mode_set()
  esw_offloads_start()
    ...
      mlx5_eswitch_enable_pf_vf_vports()
        mlx5_eswitch_load_ec_vf_vports()
          ...
            mlx5_esw_offloads_pf_vf_devlink_port_init()
              mlx5_esw_offloads_pf_vf_devlink_port_attrs_set()

and the shared FDB is only created after that:

mlx5_devlink_eswitch_mode_set()
  mlx5_sd_eswitch_mode_set()
    mlx5_sd_activate_shared_fdb()
      mlx5_lag_shared_fdb_create()
        mlx5_self_controller_set()

mlx5_self_controller_set() is the last step of
mlx5_lag_shared_fdb_create(). It runs after the IB reps and aux devices
are reloaded. The eswitch vports are not reloaded.

If so, EC VFs present at switchdev entry keep controller 0. So do SFs
created on the non-master before the shared FDB forms. Their pfXvfY and
pfXsfY names would still collide across the two PCI links under the same
switch_id. That is the duplicate the commit message says is fixed.

The reverse case also looks possible. mlx5_lag_shared_fdb_destroy()
calls mlx5_self_controller_reset() first. This happens on bond changes,
and on MPESW teardown and restore of the SD FDB. Ports created while the
FDB was up still keep cN.

After the reset, mlx5_esw_sf_controller_to_pfnum_valid() rejects
controller N with the self pfnum. N no longer equals phys_port_ctrl_num,
and it only matches an SPF with a different pf_num:

	for (i = 0; i < esw_funcs->num_spfs; i++) {
		if (controller != esw_funcs->spfs[i].host_number + 1)
			continue;
		known_controller = true;
		...
	}
	...
	if (known_controller)
		return false;

Ports created after the reset get no prefix. One device can then have a
mix of cN and c0 ports, depending only on when each port was created.

mlx5_sf_controller_to_hwc() already notes "If shared fdb is destroyed,
phys_port_ctrl_num is reset to 0" and uses ctrl_num instead. Could the
devlink attrs and validators also use a stable source, such as ctrl_num
plus the topology? Or could the port attrs be re-initialized when the LAG
changes?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
> index 40e81d5d35476..105404cf7c0ca 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c

[ ... ]

> +u16 mlx5_esw_get_self_pf_pfnum(struct mlx5_eswitch *esw)
> +{
> +	struct mlx5_core_dev *dev = esw->dev;
> +
> +	if (mlx5_core_is_ecpf_esw_manager(dev) &&
> +	    MLX5_CAP_GEN(dev, query_host_net_function_v1))
> +		return esw->esw_funcs.self_pf_pfnum;
> +
> +	return PCI_FUNC(dev->pdev->devfn);
> +}

[Severity: Low]
This changes where the self PF pfnum comes from on every ECPF eswitch
manager with query_host_net_function_v1, with or without a LAG.

mlx5_esw_self_pf_init() overwrites self_pf_pfnum with pci_device_function
from the firmware QUERY_PF entry. That value now feeds two places:

- the EC VF devlink port pfnum in
  mlx5_esw_offloads_pf_vf_devlink_port_attrs_set()
- the controller 0 check in mlx5_esw_sf_controller_to_pfnum_valid()

Is pci_device_function guaranteed to equal PCI_FUNC(dev->pdev->devfn)?
If the two can differ, EC VF phys_port_name changes on non-LAG BlueField
systems. "devlink port add ... pfnum <PCI_FUNC>" would then be rejected
where it was accepted before.

The commit message only says host_number is read from the QUERY_PF entry.
Could it also mention that pfnum now comes from firmware?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> index de6af2b99400f..9b15b2aaffae3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> @@ -4255,7 +4255,12 @@ bool mlx5_esw_offloads_controller_valid(const struct mlx5_eswitch *esw, u32 cont
>  	const struct mlx5_esw_functions *esw_funcs;
>  	int i;
>  
> -	/* Local controller is always valid */
> +	/* User specifies correct non-zero self PF controller number */
> +	esw_funcs = &esw->esw_funcs;
> +	if (esw_funcs->phys_port_ctrl_num &&
> +	    controller == esw_funcs->phys_port_ctrl_num)
> +		return true;
> +
>  	if (controller == 0)
>  		return true;

[Severity: Low]
This check runs before the mlx5_core_is_ecpf_esw_manager() check further
down. Neither mlx5_esw_self_pf_init() nor mlx5_self_controller_set()
requires ECPF:

- ctrl_num is filled in for any query_host_net_function_v1 device whose
  firmware reports a QUERY_PF entry.
- ctrl_num is copied to phys_port_ctrl_num for any non-master member
  whose ctrl_num differs from the master's.

On a non-ECPF device, "devlink port add" without a controller gets
controller N from mlx5_sf_get_self_controller() and passes this check.
However, mlx5_sf_new_check_attr() still rejects an explicit controller N:

	if (new_attr->controller_valid && new_attr->controller &&
	    !mlx5_core_is_ecpf_esw_manager(dev)) {
		NL_SET_ERR_MSG_MOD(extack, "External controller is unsupported");
		return -EOPNOTSUPP;
	}

Is it intended that the user cannot pass back the controller that the
driver assigns and reports? The commit message presents the default form
and the "controller 4" form as equivalent.

mlx5_esw_get_self_pf_pfnum() is also inconsistent here: it ignores the
stored self_pf_pfnum unless the device is ECPF.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> index 90209e4b99f78..6cd613a3baa47 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/shared_fdb.c
> @@ -192,6 +192,44 @@ void mlx5_lag_destroy_single_fdb(struct mlx5_lag *ldev)
>  	mlx5_lag_destroy_single_fdb_filter(ldev, MLX5_LAG_FILTER_ALL);
>  }
>  
> +static void mlx5_self_controller_set(struct mlx5_lag *ldev, u32 filter)
> +{
> +	struct mlx5_core_dev *dev, *master_dev = NULL;
> +	struct mlx5_esw_functions *esw_funcs;
> +	struct mlx5_eswitch *esw;
> +	int i;
> +
> +	mlx5_lag_for_each(i, 0, ldev, filter) {
> +		dev = mlx5_lag_fn(ldev, i)->dev;
> +		esw = dev->priv.eswitch;
> +		esw_funcs = &esw->esw_funcs;
> +		if (!mlx5_lag_is_master(dev))
> +			esw_funcs->phys_port_ctrl_num = esw_funcs->ctrl_num;
> +		else
> +			master_dev = dev;
> +	}

[Severity: Medium]
What serializes phys_port_ctrl_num between this writer and the devlink SF
add path?

The writers here and in mlx5_self_controller_reset() run under devcom and
ldev->lock. They are reached from mlx5_do_bond_work(),
mlx5_sd_activate_shared_fdb() and the MPESW paths. None of them take the
devlink instance lock of the other member devices.

The readers in the SF add path hold only that device's devlink lock. They
read the field three times with plain loads:

mlx5_devlink_sf_port_new()
  mlx5_sf_new_check_attr()                /* controller 0 rejection */
  mlx5_sf_add()
    mlx5_sf_get_self_controller()         /* default controller */
    mlx5_sf_alloc()
      mlx5_esw_offloads_controller_valid()

For example:

CPU1 (devlink port add ... controller 0 on the non-master)
  mlx5_sf_new_check_attr() sees phys_port_ctrl_num == 0 and passes

CPU0 (bond work or SD activation)
  mlx5_self_controller_set() stores ctrl_num

CPU1
  mlx5_esw_offloads_controller_valid(0) returns true
  the LOCAL hwc is used and the port is named pf0sf0

Wouldn't that leave a pf0sf0 SF on the non-master while the shared FDB is
active? That bypasses the new rejection and brings back the duplicate
name.

Teardown has the same window. mlx5_self_controller_reset() runs before
mlx5_lag_remove_devices_filter() and mlx5_deactivate_lag(). None of these
accesses use READ_ONCE()/WRITE_ONCE().

> +
> +	if (!master_dev)
> +		return;
> +
> +	mlx5_lag_for_each(i, 0, ldev, filter) {

[ ... ]

> +		master_host_ctrl_num = master_esw_funcs->ctrl_num;
> +		if (host_ctrl_num == master_host_ctrl_num)
> +			esw_funcs->phys_port_ctrl_num = 0;
> +	}
> +}

[Severity: Medium]
The first loop stores ctrl_num into every non-master device, and this
loop clears it only afterwards. A reader that doesn't hold ldev->lock can
therefore briefly see a non-zero controller for a device whose final
value is 0.

This also affects ordinary shared FDB LAGs where all members share one
host_number, such as a BF-3 two-port LAG. The patch should otherwise
leave those unchanged.

In that window, a "devlink port add" without a controller would get
controller = ctrl_num and be named c<N>pf..sf.. for the life of the
port. An explicit "controller 0" would be rejected with -EOPNOTSUPP.

Could the final value be computed first, and then stored once per device?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
> index 2002b7f376ee6..bd2ed57495fc1 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c

[ ... ]

> @@ -295,9 +311,16 @@ mlx5_sf_new_check_attr(struct mlx5_core_dev *dev, const struct devlink_port_new_
>  		NL_SET_ERR_MSG_MOD(extack, "External controller is unsupported");
>  		return -EOPNOTSUPP;
>  	}
> +	esw = dev->priv.eswitch;
> +	esw_funcs = &esw->esw_funcs;
> +	if (new_attr->controller_valid && !new_attr->controller &&
> +	    esw_funcs->phys_port_ctrl_num) {
> +		NL_SET_ERR_MSG_MOD(extack, "Invalid controller supplied");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Low]
On a non-master device, whether an explicit "controller 0" is accepted
now depends on LAG state.

It is rejected only while phys_port_ctrl_num is non-zero, which is
between mlx5_self_controller_set() and mlx5_self_controller_reset(). It
is accepted before the shared FDB forms, and again after it is torn down.

When no controller is given, mlx5_sf_get_self_controller() quietly picks
phys_port_ctrl_num. The stored controller therefore also depends on LAG
state at creation time.

The commit message says "if user specifies an invalid controller number,
command fails". Could it also say that controller 0 is invalid only while
the shared FDB is active? Tooling that always passes "controller 0" would
start failing on BF-4 SD systems once the shared FDB forms.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085734.835083-1-tariqt%40nvidia.com
