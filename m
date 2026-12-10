Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918982;
	b=jMrT9PQHsXhy2GWFvd6yOEl3EtlsJiG+wYq/WmvKWKtQ4u7EfqwI4RQIEtLpwY8HWQyU
	 YMTgREP37AEHZ129TmTSr20OyYWbLUeE8jG9ZQPJYvjqemHx0FKlbxSi0JiAHog1tL715
	 XPSYr+zcS/rXz9G4xobPrwiporL6xyU64OdMjyGo9SY5VV3bsLeBkpvMgY8yXkT3RjO8H
	 dKEPm+B8fZ0idSZdVL+/MVeIlKi2zBDTB+h/c1Ai9L5skzA78EKxFxo9tMpc6w/5GdIDJ
	 Oc3ShULT0zBxET1QijBmKo2eJmfQgG1HG/UnIXISPGwfP1Ieo8goClqLh+hUZRiDVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H4EtGUvAweKGj3/iykP/KPTpm9a7GwbLAvH30Ek798g=;
	b=x9fP0E0E2DCXjyao0J8UX1kER2P59fwLeYYR8/DJSOtTAvXlqmlRElnPr4RgLHazvfJH
	 r/a+haTqQUV54nE7kgYHBBMb2aUQYPpF+r4ZR9QblM8zISNIVXDoyqJkys3uxcDbCHo6h
	 EuT2e+V4EvgMuVRZJYPmwuYxO+UZ/9QXZ6pGavgBfaRy5RYVhSmMcPQY7IJJ4/1loj8PU
	 joK5QXJ9Q1jnh++kgDP26I/SvABqjrLm4y43ZHhGE0prFSHjTHHEMqO5hn8axIoNUK4ov
	 YKbHE8XyUwwd1ZDOuQIo9mcEu0Nm8/9oCfLoO7heYP1Sb/uywXZXZ7h/v8eqjlDyuXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opa3LgRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8089606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opa3LgRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401D31F0092B;
	Thu, 10 Dec 2026 16:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918982;
	bh=H4EtGUvAweKGj3/iykP/KPTpm9a7GwbLAvH30Ek798g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opa3LgRNS8YQnnjdpTz314o19qSeNSjbEyWqkEG76Zds/q8OAcVn6jK1p/IPz3QDF
	 i+aRH+gTP0MWDYIFnEnApVhQOI5ZbpMJCIaC5Z7zedFJ0HiRbu0jTzJ37iTgYlWARr
	 G551egioCqHk/JooPp3hpYPowbUQbfkd/Oon3bzkhGEBsKot5dwdDigAYgU47yOY4+
	 PW5POQHgjSl1mDKh6Q3MWEP4IkAbE/Ues3sX9duK4noK2MaC42JIsNtFJTaEsyXNap
	 PsWqz8Sty/s9EzhbEU9szEHYNRnrK23r/gVL3T0wawOcdZgtim/BbHNWf2Tfpe6pCf
	 fpSmqLjUoqm1A==
Message-ID: <sashiko-outbox-261550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209160921.274900-2-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <20261209160921.274900-2-acassen@corp.free.fr>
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
Date: Thu, 10 Dec 2026 16:09:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/mlx5e: unlocked num_channels read in
  tc_act_can_offload_rx_queue()
- [Medium] net/mlx5e: TC rx_queue offload bypasses NIC VLAN and L2 MAC
  filter tables
--

commit 20791ed14040d0741b7426c9eceaf81023f842b7
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, offload RX queue mapping in NIC flows

This commit adds TC offload support for the skbedit queue_mapping action
on mlx5e NIC flows by steering matched traffic to the target channel's
direct TIR.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c=
 b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 0000000000000..32598a2163009
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> @@ -0,0 +1,67 @@

[ ... ]

> +	if (act->rx_queue >=3D flow->priv->channels.params.num_channels) {
> +		NL_SET_ERR_MSG_MOD(extack, "RX queue index out of range");
> +		return false;
> +	}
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
> +	attr->nic_attr->rx_tirn =3D mlx5e_rx_res_get_tirn_direct(priv->rx_res,
> +							       act->rx_queue);
> +	attr->action |=3D MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +
> +	return 0;
> +}

[Severity: Medium]
Can this unlocked read of params.num_channels race with a concurrent
channel change and allow an out-of-bounds read in
mlx5e_rx_res_get_tirn_direct()?

mlx5e_setup_tc() sets f->unlocked_driver_cb =3D true, so
tc_act_can_offload_rx_queue() runs without rtnl_lock() or
priv->state_lock.  Concurrently, mlx5e_ethtool_set_channels() overwrites
priv->channels.params and priv->channels via whole-struct assignments.

Besides being a KCSAN data race, a byte-wise struct copy (such as rep
movsb) transitioning u16 num_channels between MLX5E_MAX_NUM_CHANNELS
(256, 0x0100) and 255 (0x00ff) can transiently expose 0x01ff (511):

CPU0                               CPU1
mlx5e_ethtool_set_channels()       mlx5e_setup_tc_block_cb()
  mutex_lock(&priv->state_lock)      ...
  mlx5e_safe_switch_params()         tc_act_can_offload_rx_queue()
    priv->channels =3D *new_chs
    (byte copy 0x0100 -> 0x00ff)       read params.num_channels (0x01ff)
                                     tc_act_parse_rx_queue()
                                       mlx5e_rx_res_get_tirn_direct()
                                         &res->channels[ix]
                                           <-- out-of-bounds read

Since mlx5e_rx_res_get_tirn_direct() indexes res->channels[ix] without
bounds checking, a rule with act->rx_queue >=3D res->max_nch can read past
the allocation and program garbage as a TIR number.

Synchronizing the read of num_channels (for example under
priv->state_lock) or bounding act->rx_queue against the immutable
mlx5e_rx_res_get_max_nch(priv->rx_res) would prevent this.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 707af8f014e87..336b3c8bbb5bd 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1270,6 +1270,10 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *pr=
iv,
>  		dest[dest_ix].type =3D MLX5_FLOW_DESTINATION_TYPE_TIR;
>  		dest[dest_ix].tir_num =3D nic_attr->hairpin_tirn;
>  		dest_ix++;
> +	} else if (nic_attr->rx_tirn) {
> +		dest[dest_ix].type =3D MLX5_FLOW_DESTINATION_TYPE_TIR;
> +		dest[dest_ix].tir_num =3D nic_attr->rx_tirn;
> +		dest_ix++;
>  	} else if (attr->action & MLX5_FLOW_CONTEXT_ACTION_FWD_DEST) {
>  		dest[dest_ix].type =3D MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
>  		if (attr->dest_chain) {

[Severity: Medium]
Does forwarding straight to the channel direct TIR bypass the NIC VLAN
and L2 MAC filter tables?

NIC TC tables run at MLX5E_TC_PRIO, ahead of MLX5E_NIC_PRIO where the
VLAN and L2 filter tables live.  Unlike other host-bound TC actions that
forward to mlx5e_vlan_get_flowtable(vlan), steering straight to
nic_attr->rx_tirn skips both tables and their devlink drop traps.

With a rule that does not match dst_mac or VLAN (such as an L3/L4
steering rule), frames carrying foreign DMACs or unconfigured VLAN IDs
are delivered to the host RX queue and reach XDP or AF_PACKET sockets
instead of being dropped in hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209160921.2749=
00-1-acassen@corp.free.fr?part=3D1
