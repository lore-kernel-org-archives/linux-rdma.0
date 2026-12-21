Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851913;
	b=pic3W624wyCkB5mEQ/uMg9G4EKOsUg9LmG31qf6ichsPpLHSt70LEQyOQgk7WA7yCq4+
	 YwIqfQSFMWZ1+UutS1CN/lPTgnxcaIO5+pdM1Szn8ZpscUlsc/7LyArntUzIt/smL75eZ
	 wu58KwtTe0gYUE7XQ5YMln0Zfjuci7YhVBO/I7rf+8+/4ZpAJQWoze7ndEh/0K4AsKt8l
	 H43bpxnYrzWI8tqRmMini5+/a71Y3ASHDcN/+CqKhPsAPFa6eGxmO48xjBrVnx61b6Dad
	 QireiRVhlg0RIgooDYEeg6uN7hzUrtywe3YotH+RLD+taSor70z49ilh46BVzT758rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851913;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZJaehoUjh7bpJIpZpvTwhRv6jwroys4aMkt6lQ7/rxA=;
	b=qYg9uGWb/zjwDubJwTqTXkUKcnQU4G6z/7GvwdK83jmjuY4mx6LXIxhydb34/eFZf5Vx
	 Rvd/8X4b0xZsI8QichZfpn1dhYsrnp5IO/LHVfzysoxa71bKaqa7xHrfeuDmnj8RTi41R
	 he9xK85ZJFlzIDc5FpoaStRb+c/nqqKiVZfDJzbwJovGEzLn0hj6m/83MjQoh9x+QKO5y
	 Jh7Gu11mNKHefIqVncHe6qR0vZBoNrfRnWdEv7sJGAgC66CEaV/i83YpKDeF71f+pVa9g
	 vsbWgR4Kx00oBt38nif3dK70GH7ACGu8Y5MK8JKi7mY0KQ+ufkMpCBSBwreh11LoaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhKHFfS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122ED606A333;
	Mon, 21 Dec 2026 11:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhKHFfS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9931F000D9;
	Mon, 21 Dec 2026 11:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851912;
	bh=ZJaehoUjh7bpJIpZpvTwhRv6jwroys4aMkt6lQ7/rxA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dhKHFfS1KV4w3EHGwzOvlRMiW1esXcFtSDFqpzjPCSD9T3QZrVDMbrOvH71FPdzxh
	 9TTYWzyJueK2W1NBlbkA5Dny4TD4uezLxPn+GEBpsLeI6IcxxTL9YNqoc1P6LiFjqH
	 Mzo9YCeKuGkydqa1gsoa8SYuz/yVp76JQ/9XV0A5LBvZxzDwmHHb2erI5sfVs5Cfw9
	 53i6scwLLSZgxTwKDk/NBYftKDWqp7O20jWGS8tkClSwd7FKMcTOEyGcud/tts0XsP
	 6eyGuj/kyofJ6NVZ0ESgn0wUjosEDDV9BmTXQfHH2YRchU2PzBc6H9QRD2U/e2XF0Y
	 amTOaztue55hQ==
Subject: Re: [PATCH net v2 2/2] net/mlx5e: TC, Use the NIC CT context when
 deleting a CT action
From: netdev-bot+sashiko@kernel.org
To: fuwh1120@163.com
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 11:18:31 +0000
Message-ID: <179785191151.3147.13010538571083672572@kernel.org>
In-Reply-To: <20261217105932.3833168-3-fuwh1120@163.com>
References: <20261217105932.3833168-3-fuwh1120@163.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers only one of the paths it is meant to close.
- [High] net/mlx5e: NULL deref in mlx5e_tc_action_miss_mapping_put() on
  mode switch
- [High] net/mlx5e: slab OOB in mlx5_tc_rule_delete() during NIC CT entry
  flush

--

net/mlx5e: TC, Use the NIC CT context when deleting a CT action

This commit changes mlx5e_tc_del_nic_flow() to pass tc->ct to
mlx5_tc_ct_delete_flow() instead of get_ct_priv(flow->priv). When the
eswitch switches from legacy to switchdev, get_ct_priv() returns the
uplink CT context before it has been initialized. Taking control_lock on
that context then dereferences NULL.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 7810de566564b..ea4cfa791162c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1457,7 +1457,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>  
>  	free_flow_post_acts(flow);
>  	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
> -	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
> +	mlx5_tc_ct_delete_flow(tc->ct, attr);

[Severity: High]
There is a second mode-dependent dispatch further into the same call.
After the miss mapping put, __mlx5_tc_ct_delete_flow() calls
mlx5_tc_ct_del_ft_cb(). When the last NIC flow using a CT zone is
removed, the ft refcount drops to zero and the zone's entries are
flushed:

mlx5_tc_ct_del_ft_cb()
  rhashtable_free_and_destroy(&ft->ct_entries_ht,
                              mlx5_tc_ct_flush_ft_entry, ct_priv)
    mlx5_tc_ct_entry_put()
      mlx5_tc_ct_entry_del()
        mlx5_tc_ct_entry_del_rules()
          mlx5_tc_ct_entry_del_rule()
            ct_priv->fs_ops->ct_rule_del()
              mlx5_ct_fs_dmfs_ct_rule_del()
                mlx5_tc_rule_delete()

For the NIC ct_priv (ns_type MLX5_FLOW_NAMESPACE_KERNEL), the entry
attrs come from mlx5_alloc_flow_attr(MLX5_FLOW_NAMESPACE_KERNEL), so
the trailing union only has room for struct mlx5_nic_flow_attr.

However, mlx5_tc_rule_delete() chooses between the NIC and eswitch
paths with is_mdev_switchdev_mode(). That is already true during the
legacy to switchdev teardown, so it would hand a NIC-sized attr to
mlx5_eswitch_del_offloaded_rule().

__mlx5_eswitch_del_rule() treats attr->esw_attr as a struct
mlx5_esw_flow_attr, which leads to several problems:

- It reads split_count and walks dests[].termtbl well past the end of
  the allocation.
- It can pass whatever it finds there to mlx5_eswitch_termtbl_put().
- It runs esw_cleanup_dests() on the same out-of-bounds data.
- It decrements esw->offloads.num_flows for a rule it never counted.
- mlx5e_del_offloaded_nic_rule() is skipped entirely, so the NIC chain
  table references taken for the CT entry rules are leaked.

Before this patch, the NULL dereference on control_lock kept
mlx5e_tc_del_nic_flow() from reaching this path. With tc->ct passed
in, it becomes reachable.

Should the CT entry rule deletion use ct_priv->ns_type, or the
namespace the rule was added in, instead of the live eswitch mode? Or
would it be better to flush the NIC tc table before esw->mode is
switched to MLX5_ESWITCH_OFFLOADS, so none of these helpers see the new
mode while tearing down legacy NIC state?

[Severity: High]
With tc->ct passed in, mlx5_tc_ct_delete_flow() no longer faults on
control_lock and continues into __mlx5_tc_ct_delete_flow(). The first
thing that does is call mlx5e_tc_action_miss_mapping_put(), and that
helper still picks its behaviour from the live eswitch mode:

    struct mapping_ctx *ctx = mlx5e_get_priv_obj_mapping(priv);

    if (is_mdev_switchdev_mode(priv->mdev))
        mlx5_del_flow_rules(attr->act_id_restore_rule);
    mapping_remove(ctx, act_miss_mapping);

On the legacy to switchdev path from the commit message, esw->mode is
already MLX5_ESWITCH_OFFLOADS by the time mlx5e_tc_nic_cleanup() walks
tc->ht, so is_mdev_switchdev_mode() returns true.

The NIC flow was offloaded in legacy mode. There,
mlx5e_tc_action_miss_mapping_get() returns before calling
esw_add_restore_rule(), so attr->act_id_restore_rule is NULL.
mlx5_del_flow_rules() dereferences handle->rule[0] without checking
handle. Doesn't this just move the NULL dereference from control_lock
into mlx5_del_flow_rules()?

mlx5e_get_priv_obj_mapping() makes the same check and returns
esw->offloads.reg_c0_obj_pool instead of tc->mapping. The miss mapping
id was allocated from tc->mapping, so mapping_remove() would look it up
in the wrong pool and the entry in tc->mapping would be leaked. If
reg_c0_obj_pool has not been created yet at this point, or has already
been destroyed, mapping_remove() would also take ctx->lock on a NULL or
stale pointer.

ct_priv already records its namespace in ct_priv->ns_type. Could
mlx5e_tc_action_miss_mapping_put() key off that, or off the namespace
the flow was added with, rather than is_mdev_switchdev_mode()? Without
something like that, the NIC teardown here still seems to crash during
the mode switch.

[Severity: High]
Does this cover every path that can reach the uninitialized uplink
contexts?

free_flow_post_acts() runs just before the patched line. It calls
mlx5_free_flow_attr_actions() on each cloned post-act attr of the NIC
flow, and that function still uses the mode-dependent lookups:

drivers/net/ethernet/mellanox/mlx5/core/en_tc.c:mlx5_free_flow_attr_actions() {
    ...
	if (attr->post_act_handle)
		mlx5e_tc_post_act_del(get_post_action(flow->priv), attr->post_act_handle);
    ...
	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);

	free_branch_attr(flow, attr->branch_true);
	free_branch_attr(flow, attr->branch_false);
}

During the mode switch, the teardown path is:

mlx5e_vport_rep_load()
  mlx5e_vport_uplink_rep_load()
    mlx5e_netdev_change_profile()
      mlx5e_detach_netdev()
        mlx5e_cleanup_nic_rx()
          mlx5e_tc_nic_cleanup()
            rhashtable_free_and_destroy(&tc->ht, _mlx5e_tc_del_flow)
              mlx5e_tc_del_nic_flow()

On this path is_mdev_switchdev_mode() is already true. Also,
rep->rep_data[REP_ETH].priv already points to the zeroed rpriv. But
mlx5e_tc_esw_init() has not run yet, so uplink_priv->post_act and
uplink_priv->ct_priv are both NULL.

parse_tc_actions() splits a NIC flow after any non-clear CT action that
is not the last action. So a common rule like "ct zone X pipe goto
chain Y" gets a cloned post-act attr. In legacy mode,
alloc_flow_post_acts() registers it with
mlx5e_tc_post_act_add(tc->post_act, attr).

On teardown, would mlx5e_tc_post_act_del() then get a NULL post_act?

drivers/net/ethernet/mellanox/mlx5/core/en/tc/post_act.c:mlx5e_tc_post_act_del() {
	if (!IS_ERR_OR_NULL(handle->rule))
		mlx5e_tc_post_act_unoffload(post_act, handle);
	xa_erase(&post_act->ids, handle->id);
	kfree(handle);
}

That NULL dereference would happen before the line fixed here is reached.

A later CT action can also end up in a post-act attr, for example with
"ct zone 1 pipe ct zone 2 pipe goto chain 1". In that case the
get_ct_priv() call in mlx5_free_flow_attr_actions() passes the NULL
uplink ct_priv to mlx5_tc_ct_delete_flow(). That function calls
mutex_lock(&priv->control_lock) without a NULL check, which is the crash
the commit message describes. Branch attrs freed through
free_branch_attr() seem to reach the same code.

On the add side, tc_act_post_parse_ct() offloads CT with
parse_state->ct_priv, which is tc->ct for NIC flows.

Could the NIC-owned contexts (tc->ct and tc->post_act) also be passed
through free_flow_post_acts(), mlx5_free_flow_attr_actions() and
free_branch_attr() for NIC flows? Another option would be to record the
owning ct_priv and post_act when the flow is added.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217105932.3833168-1-fuwh1120%40163.com
