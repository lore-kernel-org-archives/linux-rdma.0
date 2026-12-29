Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548281;
	b=RJGNh/1U6tCLabHFsNQDQZ5sVEm+ZYxWeFbQaKqlwdYujANGmmOzbP2xmwDHGFkNgMxN
	 S+c5EaX3WUW62+Sl+hmSs7F5iexji+qwfBIsnD1y0UoJf9svwc+CJE6d1k8s8qt77blaL
	 O4wsu9nKABSQv/1nOiop9IVDUP3ncdM5pJris5AMi0nAfySMYncrtnr+yMOHh2Qpbrb1k
	 +xb0L4GRMIPhrVrX7hIf+fLp35qQ8ajhG/V4V8nSyKnP7BTZnarKlxcQ4qGy3cSeFN5OI
	 JG4x1MQnbH/yEWJIjcBjRijozjawQfZbOTGGSsSsCdavmc0fuL/1Q1fBSZcv2uI35Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548281;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DOYpDCd8QyOR2FM+EE3DlITJ1hGfB5PeRcsD/IeOOkQ=;
	b=mckXOJuFvLlmE2HIP5y3gXcv1ASCl2r/REiyIiRiZ8Xx7I2ie85+UpgeccDi8RLA7+jX
	 /aOAMLtlj8Xbi9to1CPge8VG7zoCDeqkUD14FpkmJzpsC/OSCFCDB+Hbr3psnJBeZ5PvO
	 YMoleX9b/Neh0DSK5Kh3n+meEMbg3UjRTwfvFbqYXXI1jNQiteCupcKHAzjMs3FDgU7zS
	 ku8yH4CcxPQ/scwGW3WkmhV9NkXEKbJ/+G/tPt01otXYTbh4J7EejqAwHL9g4kozEVmAU
	 HxIF49nbZyIcC9jruzlNYWSL19w8RINDLthEnBHm1An3ymRUN+7MdL8/TL/ZxqN4QjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvTzWXl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6E1606A68A;
	Tue, 29 Dec 2026 12:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvTzWXl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB5B1F000E7;
	Tue, 29 Dec 2026 12:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548281;
	bh=DOYpDCd8QyOR2FM+EE3DlITJ1hGfB5PeRcsD/IeOOkQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kvTzWXl8aqYCxSCLHrLerSiBfZl8+/8uX25IEv+sVxC9McC/S5wTmqeQY1k9gj758
	 rraRNOtxVQQ7ZDnbYIrSpuqc96LccQYXH6oAHkovUvCeAfhKIdMOPcuBTkgbL+4pzW
	 PJkx3UCpzKURY+t/KNbXenF4II96uR9DXFATbcC84j2h9+EqeJZLFlxaJMufRsTTI4
	 ZqFQuWarDLX0HcnojHJDKZjvnl+WhiwSG0WRNxnMLY8fepwuzh9avr5nTGPRGeCFOz
	 giO5TxDscvijgA+d/VhTYmNBvayQH8qwIbqIMXgGVyqkQJJWCiBbHY8DvH3M+c8eQy
	 fdMQCFB3UyAVQ==
Subject: Re: [PATCH net 4/4] net/mlx5e: TC, Reject encap destinations in more
 than one flow attr
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 jianbol@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, roid@nvidia.com, saeedm@nvidia.com, shshitrit@nvidia.com
Date: Tue, 29 Dec 2026 12:44:40 +0000
Message-ID: <179854828009.2435140.6666022375312464098@kernel.org>
In-Reply-To: <20261228124217.1137271-5-tariqt@nvidia.com>
References: <20261228124217.1137271-5-tariqt@nvidia.com>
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

Critical: 0 · High: 1 (3) · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not cover the other way encap destinations end up
  on a second attr: flow->extra_split_attr.
- [Low] The new extack in tc_act_can_offload_mirred(), "encap before and
  after a multi table action is not supported", is wrong for one of the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mlx5e_clone_flow_attr_for_post_act() also copies…
- [High] This problem wasn't introduced by this patch, but
  flow->encaps[idx] can still be overwritten and re-linked while already…
- [High] This problem wasn't introduced by this patch, but a flow with
  encap in a single post-action attr, which is still accepted, can…
- [Medium] This problem wasn't introduced by this patch, but the new
  comment "A cloned attr has the dest flags of the first attr" documents…

--

net/mlx5e: TC, Reject encap destinations in more than one flow attr

This commit refuses to offload a TC flow that has encap destinations on more
than one flow attr. The encap entries of a flow are kept per destination
index, so an encap on a second attr could replace the entry of the first one
and corrupt the list walked by the neigh update handler. The check is added
to tc_act_can_offload_mirred() through a new is_encap_in_another_attr()
helper.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
> index 1b418095b79a3..29677a53bba37 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/mirred.c
> @@ -75,6 +75,26 @@ is_duplicated_output_device(struct net_device *dev,
>  	return false;
>  }
>  
> +static bool
> +is_encap_in_another_attr(struct mlx5e_tc_flow *flow,
> +			 struct mlx5_flow_attr *attr)
> +{
> +	struct mlx5_flow_attr *iter;
> +	int i;
> +
> +	list_for_each_entry(iter, &flow->attrs, list) {

[Severity: High]
Does this walk miss the encap destinations that end up on
flow->extra_split_attr?

The commit message says the neigh and route update handlers "assume that all
the encap destinations of a flow are on one attr" and "Do not offload such a
flow". The helper only looks at flow->attrs at parse time.

Later, extra_split_attr_dests() in en_tc.c moves part of the destinations to
a new attr, offloads it at once, and stores it only in
flow->extra_split_attr:

	for (i = split_count, j = 0; i < esw_attr->out_count; i++, j++)
		esw_attr2->dests[j] = esw_attr->dests[i];
	...
	err = mlx5e_tc_post_act_offload(post_act, handle);
	...
	flow->extra_split_attr = attr2;

For example, this flow has a single parsed attr and is accepted:

  tunnel_key set, mirror to vxlan A, pedit, mirror to uplink,
  tunnel_key set, redirect to vxlan B

It then has encap A on flow->attr and encap B on extra_split_attr. A simpler
flow leaves its only live encap destination on extra_split_attr:

  mirror to rep, pedit, mirror to uplink, tunnel_key set, redirect to vxlan

mlx5e_tc_get_encap_attr() never returns extra_split_attr. So
mlx5e_tc_encap_flows_add(), mlx5e_tc_encap_flows_del(),
mlx5e_invalidate_encap() and mlx5e_reoffload_encap() only update the unused
copy in flow->attr.

If the neighbour is unresolved when the rule is added, is the extra rule
programmed as a plain uplink forward for the tunnel destination, and never
corrected once the neighbour resolves?

If the neighbour goes away or its MAC changes, can
mlx5_packet_reformat_dealloc() free the reformat while the extra rule is
still installed and references it?

> +		if (iter == attr)
> +			continue;
> +
> +		/* A cloned attr has the dest flags of the first attr */

[Severity: Medium]
This isn't a bug introduced by this patch, but could the inherited flags be
cleared in mlx5e_clone_flow_attr_for_post_act() instead of being worked
around only in this helper?

The clone copies esw_attr->dests[] and resets only out_count and split_count,
while its parse_attr is zeroed. MLX5_ESW_DEST_ENCAP can then be set with no
tun_info or mirred_ifindex behind it.

Take a flow with encap only before the multi table action:

  tunnel_key set, mirror to vxlan, ct, redirect to a representor

parse_mirred() fills dests[0] of the clone without clearing the flag, so
has_encap_dests() returns true for it. mlx5e_tc_tun_encap_dests_set() then
does:

	if (!(esw_attr->dests[out_index].flags & MLX5_ESW_DEST_ENCAP))
		continue;

	mirred_ifindex = parse_attr->mirred_ifindex[out_index];
	out_dev = dev_get_by_index(dev_net(priv->netdev), mirred_ifindex);

With an ifindex of 0, is this flow refused with -ENODEV and "Requested mirred
device not found"? The new extack text suggests that encap only before the
action would work.

[Severity: High]
This is a pre-existing issue, but the same memcpy() in
mlx5e_clone_flow_attr_for_post_act() also copies esw_attr->dest_int_port. Can
this drop more references on the mlx5e_tc_int_port than were taken?

If the first attr mirrors to an OVS internal port, parse_mirred_ovs_master()
calls mlx5e_set_fwd_to_int_port_actions(), which takes one reference and
stores the pointer. A following ct or police action clones the attr, so both
attrs hold the same pointer.

mlx5_free_flow_attr_actions() then does a put for every attr that has it set:

	if (esw_attr->dest_int_port)
		mlx5e_tc_int_port_put(mlx5e_get_int_port_priv(flow->priv),
				      esw_attr->dest_int_port);

free_flow_post_acts() reaches this for the clone, and mlx5e_tc_del_fdb_flow()
reaches it again for flow->attr. The branch_true and branch_false attrs made
by alloc_branch_attr() can add further puts.

If this flow is the only user, does the second put touch a freed int_port? If
other flows share the port, can it be freed under them?

Would clearing dest_int_port in the clone fix this?

> +		for (i = 0; i < MLX5_MAX_FLOW_FWD_VPORTS; i++)
> +			if (iter->parse_attr->tun_info[i])
> +				return true;
> +	}
> +
> +	return false;
> +}

[ ... ]

> @@ -153,6 +173,12 @@ tc_act_can_offload_mirred(struct mlx5e_tc_act_parse_state *parse_state,
>  		return false;
>  	}
>  
> +	if (parse_state->encap && is_encap_in_another_attr(flow, attr)) {

[Severity: High]
This is a pre-existing issue, but can flow->encaps[] still be overwritten and
re-linked while attached, with all the encap destinations on one attr, when
an unready multipath flow is retried?

Suppose a flow has two encap destinations in multipath LAG mode. The first
one attaches and the second one fails with -ENETUNREACH.
mlx5e_tc_tun_encap_dests_set() returns without undoing the first attach, and
__mlx5e_add_fdb_flow() keeps the flow:

	if (!(err == -ENETUNREACH && mlx5_lag_is_multipath(in_mdev)))
		goto err_free;

	add_unready_flow(flow);

On a port affinity event, the same flow is added again:

mlx5e_tc_reoffload_flows_work()
  mlx5e_tc_add_fdb_flow()
    ...
      mlx5e_tc_tun_encap_dests_set()
        mlx5e_attach_encap()    <- index 0 for the second time

mlx5e_attach_encap() takes another encap entry reference and does:

	flow->encaps[out_index].e = e;
	list_add(&flow->encaps[out_index].list, &e->flows);

is_duplicated_encap_entry() only checks indexes below out_index, so it does
not catch this.

Does the second list_add() of the already linked item corrupt e->flows, which
the neigh and route update handlers walk, and is the extra encap entry
reference leaked?

[Severity: High]
This is a pre-existing issue, but can a flow with encap in a single
post-action attr, which this check still accepts, deadlock against the neigh
and route update handlers?

alloc_flow_post_acts() attaches the encap while the actions are parsed. This
puts the flow on e->flows well before __mlx5e_add_fdb_flow() completes
flow->init_done:

CPU0
__mlx5e_add_fdb_flow()
  parse_tc_fdb_actions()
    alloc_flow_post_acts()
      post_process_attr()
        mlx5e_tc_tun_encap_dests_set()    <- flow is now on e->flows

CPU1
mlx5e_rep_neigh_update()                  <- holds rtnl
  mlx5e_rep_update_flows()
    mutex_lock(&esw->offloads.encap_tbl_lock)
    mlx5e_take_all_encap_flows()
      mlx5e_take_tmp_flow()
        wait_for_completion(&flow->init_done)

There seem to be two ways for CPU1 to wait forever.

In the first, CPU0 needs encap_tbl_lock again before it completes init_done.
This happens in mlx5e_attach_decap_route() for a flow that matches on a
tunnel, and in mlx5e_detach_encap() on the alloc_flow_post_acts() error path.

In the second, parse_tc_fdb_actions() fails after the attach, and init_done
is never completed:

	err = parse_tc_fdb_actions(priv, &rule->action, flow, extack);
	if (err)
		goto err_free;

	err = mlx5e_tc_add_fdb_flow(priv, flow, extack);
	complete_all(&flow->init_done);

> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "encap before and after a multi table action is not supported");

[Severity: Low]
Is this message accurate when the attr was split because of a jump target?

parse_tc_actions() starts a new attr in two cases:

	if (jump_state.jump_target ||
	    (tc_act->is_multi_table_act &&
	    tc_act->is_multi_table_act(priv, act, attr) &&
	    i < flow_action->num_entries - 1)) {

Consider this flow:

  police (conform-exceed jump 3), tunnel_key set, redirect to vxlan A,
  tunnel_key set, redirect to vxlan B

The split between the two redirects comes from jump_target, which
dec_jump_count() sets after the first redirect. The only multi table action,
police, comes before both encaps.

The rejection itself is correct, but the text describes an action layout that
was not configured. Would something like "encap destinations in more than one
branch or on both sides of a multi table action are not supported" cover both
cases?

> +		return false;
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228124217.1137271-1-tariqt%40nvidia.com
