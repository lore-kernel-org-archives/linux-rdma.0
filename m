Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548280;
	b=unk0OgteFXg9bbhJt5oZWNn0U3s7tC/J8jfewtrCYUcLu0KWfYtaBwBgBFXd7zzB2iJ8
	 sJ8rUCWXJ5uP/sAeQGGviFoWNEFq57b7mjiivgkHUHnr0sFhD119FxCBVGytswg2K2PBI
	 0Tx43CNK2oGLjNzdDzHSU6mQH3C+RhkknaeNswmXpKZbatzrG+L2incYJci0LPzAe47u7
	 5+DndA59uamwXW8SiU7qYMfRx/e3WsxYO6MfZirouVNE4ikB9hiBT39HOryf9sEqn5ahA
	 ag2qK+XmAUl6vj2ubIhdT4Wr0k3V/XS2v0pmH/tJepyUqlU2Mhpbpegdlzm3BGs+NIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548280;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZMMuXsCjjLNaIz+6Yb++o3odBZJlYmQmRM27jbfikhg=;
	b=AZzQguouW8EMbFo1J9Vr1oP23arz9Tn0BXKJFTF/gfNawcHtFJyXgMzBpv9G2S6nQvW6
	 NmZI+HF/wbe3WUNe2+Dj6s4tOjgJiUv2KJiI5nKZkl9z41uJrTE14h8sb/ksELqYn0vSN
	 3ldta9V3NhYWxsbH73dZMXNYnR/n/qJWXC8E0/U42dd+K2DDhU2PB7sF70WTg+TB03sUv
	 +E7tVvL9KBOrCpZXP5DPbb666IvaT/eIcZnNzer07Wg2lhygFijGLGIZNkMyN+n8OMVKd
	 5ndKlQuOoEOezYRfQSYmq/SySDrUM5Iav6iLXqo7KlCwcJTJRppSmYkrqJDeBXDuROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hks/Mcea";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131C4606A691;
	Tue, 29 Dec 2026 12:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hks/Mcea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114BF1F000D9;
	Tue, 29 Dec 2026 12:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548279;
	bh=ZMMuXsCjjLNaIz+6Yb++o3odBZJlYmQmRM27jbfikhg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hks/MceaAJGm1tOeURGgYbVdksCN6qiTk+mMgvbH1xAySJjGzolK0KjjLfBvFNhJ2
	 1t/nKsGdp1IeZmVkgtQt97NiETCaTBA38U/u6x7ULHmMRDyJzFwZh6W6ZAwekpWxnJ
	 8uN8FHlEaKYkTXtDrJVtWJ5sXY2Bc/d65a7e0fj6dtNVosYddXIXK+lTP+AeZV/P70
	 lBOhei1PTMxEKHXJJxz01vJwtZAfvCrVJJd7xV3KQqw6Zf/jV+R7mcc8GpthJvAP+e
	 e8P+JnmzxFwCbhPmget8zHLOHUihf6IjRbMvz4ZA1aUXbEkhtxhFfj1d2Z89uHh1Y2
	 Rhx4uE7Tc7ihw==
Subject: Re: [PATCH net 3/4] net/mlx5e: TC, Keep the mod header actions of a
 sampled flow
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 jianbol@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, roid@nvidia.com, saeedm@nvidia.com, shshitrit@nvidia.com
Date: Tue, 29 Dec 2026 12:44:38 +0000
Message-ID: <179854827864.2435140.13369986520224888016@kernel.org>
In-Reply-To: <20261228124217.1137271-4-tariqt@nvidia.com>
References: <20261228124217.1137271-4-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not cover flows that share a sample restore
  context.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but a failed
  re-offload of a sampled flow leads to a use-after-free and a double…
- [High] This problem wasn't introduced by this patch, but the patch
  extends it to every re-offload.

--

net/mlx5e: TC, Keep the mod header actions of a sampled flow

This commit stops sample_modify_hdr_get() from freeing the mod header actions
of a sampled flow after building the restore context's modify header. Only the
obj_id action added by the sample offload is dropped, so the flow's own
actions are still present when the flow is offloaded again after a neighbour
change.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> index 93c62d3f3e5bd..baa9548ecd78a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> @@ -233,29 +233,22 @@ static struct mlx5_modify_hdr *
>  sample_modify_hdr_get(struct mlx5_core_dev *mdev, u32 obj_id,
>  		      struct mlx5e_tc_mod_hdr_acts *mod_acts)
>  {
> +	int num_actions = mod_acts->num_actions;
>  	struct mlx5_modify_hdr *modify_hdr;
>  	int err;
>  
>  	err = mlx5e_tc_match_to_reg_set(mdev, mod_acts, MLX5_FLOW_NAMESPACE_FDB,
>  					MAPPED_OBJ_TO_REG, obj_id);
>  	if (err)
> -		goto err_set_regc0;
> +		return ERR_PTR(err);
>  
>  	modify_hdr = mlx5_modify_header_alloc(mdev, MLX5_FLOW_NAMESPACE_FDB,
>  					      mod_acts->num_actions,
>  					      mod_acts->actions);

[Severity: High]
Can a flow still end up without its own post action id when it shares the
sample restore context with another flow?

The header built here in sample_modify_hdr_get() holds the actions of one
flow, including the fte id added by mlx5e_tc_act_set_next_post_act(). The
restore context that caches it is looked up by obj_id alone, and mod_acts is
ignored on a hit:

drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c:sample_restore_get() {
    ...
	hash_for_each_possible(tc_psample->restore_hashtbl, restore, hlist, obj_id)
		if (restore->obj_id == obj_id)
			goto add_ref;
    ...
}

The obj_id comes from mapping_add() in mlx5e_tc_sample_offload(). It covers
only group_id, rate, trunc_size and tunnel_id, and identical data returns the
existing id.

If multi-table flows A and B use the same sample parameters and A is offloaded
first, the pre rule of B gets A's header through:

	pre_attr->modify_hdr = sample_flow->restore->modify_hdr;

Wouldn't that lead to the following?

  - B's packets enter the post action table with A's id and execute A's post
    actions.

  - If the neighbour of A's encap destination becomes invalid,
    mlx5e_tc_encap_flows_del()->mlx5e_tc_unoffload_flow_post_acts() removes
    A's post action rule. B still holds the restore context, so B's packets
    miss in the post action table and B stops passing traffic.

  - If A is deleted, mlx5e_tc_post_act_del() erases its id. An unrelated flow
    can then reuse the id, and B's packets execute that flow's actions.

  - If both flows go to the slow path and back, only the one offloaded first
    gets a header with its own id.

The commit message says:

    the flow moves to the slow path and back, and its
    restore context is built again

Is that accurate when another flow holds a reference on the context, or has
already created it again?

The obj_id-only key dates back to a81283263bb0, the commit in the Fixes tag,
which dropped post_act_handle from the key. Should the context, or at least
its modify header, be keyed on the mod header actions as well, or be held per
flow?

> -	if (IS_ERR(modify_hdr)) {
> -		err = PTR_ERR(modify_hdr);
> -		goto err_modify_hdr;
> -	}
> +	/* Keep the actions of the flow, it may be offloaded again. */
> +	mod_acts->num_actions = num_actions;

[Severity: High]
This is a pre-existing issue, but should the pre rule header carry the flow's
rewrite actions at all when the sample action is not multi-table?

Without reg_c_preserve and without decap,
mlx5e_tc_act_sample_is_multi_table() returns false, and
mlx5e_tc_sample_offload() in en/tc/sample.c takes the add_post_rule() path.
That installs a second rule in the per-vport default table, which repeats the
original match and keeps the flow's rewrite:

drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c:add_post_rule() {
    ...
	memcpy(post_attr, attr, attr_sz);
    ...
	sample_flow->post_rule = mlx5_eswitch_add_offloaded_rule(esw, spec, post_attr);
    ...
}

The same mod_hdr_acts, including the pedit actions stored by
offload_pedit_fields(), are also passed to sample_restore_get() and end up in
the pre rule. The packet is then rewritten before the original match is
repeated.

For a filter with pedit, sample and redirect, can this cause the following?

  - If a rewritten field is also matched, for example match dst_mac A with
    pedit set dst_mac B, the packet misses in the default table and is not
    forwarded by the flow.

  - If the rewrite is an add, such as a TTL decrement, and the field is not
    matched, it is applied twice.

Before this patch the actions were freed after the first offload, so a
re-offloaded pre rule carried only the obj_id action, which is correct for
this layout. With the actions kept, each re-offload repeats the extra rewrite.

Could the non-multi-table case put only the obj_id action in the pre rule?

>  
> -	mlx5e_mod_hdr_dealloc(mod_acts);
>  	return modify_hdr;
> -
> -err_modify_hdr:
> -	mlx5e_mod_hdr_dealloc(mod_acts);
> -err_set_regc0:
> -	return ERR_PTR(err);
>  }

[Severity: Critical]
This isn't a bug introduced by this patch, but can a failed re-offload of a
sampled flow lead to a use-after-free and a double free of sample_flow?

mlx5e_tc_sample_offload() in en/tc/sample.c, which reaches this function
through sample_restore_get(), publishes the pointer before any of the steps
that can fail. The error unwind frees it without clearing the pointer:

drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c:mlx5e_tc_sample_offload() {
    ...
	sample_attr->sample_flow = sample_flow;
    ...
err_post_rule:
	kfree(sample_flow);
	return ERR_PTR(err);
}

On a route update, mlx5e_reoffload_encap() only logs the error and then marks
the flow as offloaded anyway:

drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c:mlx5e_reoffload_encap() {
    ...
			rule = mlx5e_tc_offload_fdb_rules(esw, flow, spec, flow->attr);
			if (IS_ERR(rule)) {
				mlx5e_tc_unoffload_flow_post_acts(flow);
				err = PTR_ERR(rule);
				mlx5_core_warn(priv->mdev, "Failed to update cached encapsulation flow, %d\n",
					       err);
			} else {
    ...
		flow_flag_set(flow, OFFLOADED);
    ...
}

The flow is now OFFLOADED and not SLOW, with no valid sample state. A later
flow delete, neighbour invalidation or route update then goes through:

mlx5e_tc_unoffload_fdb_rules()
  mlx5e_tc_sample_unoffload()
    sample_flow = attr->sample_attr.sample_flow;
    mlx5_eswitch_del_offloaded_rule(esw, sample_flow->pre_rule, sample_flow->pre_attr);
    ...
    kfree(sample_flow);

Would this read pre_rule, pre_attr, restore and sampler from the freed
sample_flow and then free it a second time? An allocation failure or a
firmware command failure in mlx5e_tc_sample_offload() during the route update
looks sufficient to trigger it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228124217.1137271-1-tariqt%40nvidia.com
