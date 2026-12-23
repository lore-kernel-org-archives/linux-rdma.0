Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051415;
	b=NoqNYpJUPzQc8M1NRR2xcEi+fW19iquHfGoCqxRUH/Bb/Gopju16HFPxxtPBI33h3nrj
	 xLl5MUeZ1TB3jxqUaXWc1TcKRRdV+sCPRENErASvnb1YsWBymPbbAx7kG/nA4bx/UC7Mo
	 iktt2CGSQcPaZkakb7YsdrD0pzLhztUnwRFB9Gvms3Lc8XfaLGjJ2yI5yg27bKD4xehLG
	 Itcl7a/qCFp0GUBmUCKOj1hIiP+ezNd/5uQsCUg+siAWNL4ur0v8yPrpGpkaCwOBi0uXA
	 eKRpYd8bqp3Kd1p/rSgAvLwciJnd5Ifu0EOKWZ3+WfbpT+MHIoKF+RBPPc0yzBLyKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051415;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GzaJjikEmM9bsLXvsbLRgPz93vFRZ3gysL8QNqXTRXQ=;
	b=3KPApDCvfOCtO/ew9s2rwT6D4SSD5/i9XSXacQn6iyGCfppZzN8JYJ+PA4bGpY8DwMUG
	 jtr9suB+IHLP9CeKPwHlvk2P0zF9QzUENWio38+ZH92DryrQKlaI00ZQC0/BuJUBREGZs
	 Tfg5jLsw/+GgFou2/RKhowTKjfTtrBxwfpVW4pB4nbvDKGwHNWLYrJcCQ9k1feSAG8YDR
	 k3V+YOKX4jSJ16VPlD8luAROmXiYylcB3x+9bYE5PC4hlwFByM5ER1CuQkf5ckLMf05cg
	 2O+jlSffku2NLIDeu2NXpyeWc5e02IaKWCPmf8kAi3yG9dV3NACPiXE8pq2Aj9QjPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRpajtye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC1B606A31A;
	Wed, 23 Dec 2026 18:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRpajtye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D3A1F000D9;
	Wed, 23 Dec 2026 18:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051414;
	bh=GzaJjikEmM9bsLXvsbLRgPz93vFRZ3gysL8QNqXTRXQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TRpajtyec7KZl2bqgW0pz20iPq7osI1IgZ+vgvXucUtUm88R5pk/YFZNWAfUTsVlY
	 SQQG3amj34ZkA7ZSvNW2XUkBY1yoKqo593H2rkpk45Oe7xjM07L3pQmC0MI3GS79ue
	 Iv/nxur7Uw/7HmZvDpDFNxWF737bdsaxGlScOOAN4V9r+xzDZwNZKStI9kvubRK1r9
	 AgKR7N1wgJ+FCAnSRO8HPsVwU7qCE8iRKuvzg9ImJo9ltS4FAqJCebjY9AILEHQN9x
	 lnjmiQH1Jyae8YPlcJRSbztLFnoOvvu1rb0akMBHd8t8uxTWqEppBuKxNy4Pw6pT2Q
	 uBScBob1yJcQQ==
Subject: Re: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr sharing
 across flows
From: netdev-bot+sashiko@kernel.org
To: 1762197443@qq.com
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, leonro@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, linux-rdma@vger.kernel.org,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 18:43:33 +0000
Message-ID: <179805141373.179043.4760590197992660763@kernel.org>
In-Reply-To: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
References: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This fix makes every offload of a sample flow build its own pre-
  rule modify header from attr->parse_attr->mod_hdr_acts…
- [Low] The commit message understates the impact of the bug being fixed.

--

net/mlx5e: TC, Fix sample restore modify_hdr sharing across flows

This patch moves the sample pre-rule modify header out of the shared
mlx5e_sample_restore object and into each mlx5e_sample_flow. The restore
rule is still shared per obj_id. The goal is for each flow's pre-rule to
carry its own FTEID_TO_REG and pre-sample actions.

> Once the old flow is deleted, its post_act rule is unoffloaded, and every
> packet of the remaining flow misses the post_act table and is silently
> dropped.

[Severity: Low]
Does this understate the impact of the bug being fixed?

mlx5e_tc_sample_offload() derives obj_id from mapping_add() using only
group/rate/trunc_size/tunnel_id. Because of that, any two coexisting
filters with the same sample parameters share one restore->modify_hdr. That
header carries the first flow's FTEID_TO_REG and pre-sample pedits.

mlx5e_tc_post_act_offload() matches only on the fte id:

	mlx5e_tc_match_to_reg_match(spec, FTEID_TO_REG, handle->id, MLX5_POST_ACTION_MASK);

So once the second flow is installed, and before anything is deleted,
wouldn't its packets already run the first flow's post_act actions
(destination, counter and pedits)?

The code change does cover this case. Could the commit message also
describe this cross-flow misforwarding, and not only the drop after a
replace or make-before-break update?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> index 93c62d3f3e5bd..b6d186d561219 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c

[ ... ]

> @@ -532,12 +519,22 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc_psample,
>  
>  	/* Create sample restore context. */
>  	mod_acts = &attr->parse_attr->mod_hdr_acts;
> -	sample_flow->restore = sample_restore_get(tc_psample, obj_id, mod_acts);
> +	sample_flow->restore = sample_restore_get(tc_psample, obj_id);
>  	if (IS_ERR(sample_flow->restore)) {
>  		err = PTR_ERR(sample_flow->restore);
>  		goto err_sample_restore;
>  	}
>  
> +	/* The modify header contains per-flow data (e.g. FTEID_TO_REG post
> +	 * action id and actions applied before the sample action), so it must
> +	 * not be shared between flows that reuse the same restore obj_id.
> +	 */
> +	sample_flow->modify_hdr = sample_modify_hdr_get(esw->dev, obj_id, mod_acts);

[Severity: High]
When the same flow is offloaded a second time, can this build the per-flow
modify header from an mod_acts that has already been emptied?

sample_modify_hdr_get() frees the buffer after the first FW allocation:

drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c:sample_modify_hdr_get() {
    ...
	mlx5e_mod_hdr_dealloc(mod_acts);
	return modify_hdr;
    ...
}

mlx5e_mod_hdr_dealloc() then leaves actions = NULL and num_actions = 0.

FTEID_TO_REG goes into attr->parse_attr->mod_hdr_acts only once, at flow
add time, through alloc_flow_post_acts()->mlx5e_tc_act_set_next_post_act().
The pedits before the sample action are also parsed only once.

Several runtime paths in tc_tun_encap.c re-offload the same flow->attr.
Each one reaches mlx5e_tc_sample_offload() again after
mlx5e_tc_sample_unoffload() has freed sample_flow->modify_hdr:

  decap route change:
    mlx5e_update_route_decap_flows()->mlx5e_unoffload_flow_list()
    mlx5e_reoffload_decap()->mlx5e_tc_offload_fdb_rules()

  encap neighbour flap:
    mlx5e_tc_encap_flows_del()->mlx5e_tc_unoffload_fdb_rules()
    mlx5e_tc_encap_flows_add()->mlx5e_tc_offload_fdb_rules()

  encap route change:
    mlx5e_invalidate_encap()->mlx5e_tc_unoffload_fdb_rules()
    mlx5e_reoffload_encap()->mlx5e_tc_offload_fdb_rules()

On that second call, mlx5e_tc_match_to_reg_set() starts from an empty
mod_acts, so the new modify_hdr holds only MAPPED_OBJ_TO_REG. The post_act
rule still matches the flow's own FTEID_TO_REG handle id in
mlx5e_tc_post_act_offload(). Wouldn't every packet of the flow then miss
the post_act table and be silently dropped?

That is the same symptom the commit message describes. It also seems to
go against this part of the commit message: "each flow's pre-rule carries
its own FTEID_TO_REG and pre-sample actions". Sample with DECAP always
takes the multi-table path in mlx5e_tc_act_sample_is_multi_table(). So
does any NIC that supports reg_c_preserve.

Freeing mod_acts this way predates this patch. Before it, a restore with a
single user was freed and rebuilt the same way. Now that the header is
rebuilt on every offload, should sample_modify_hdr_get() stop freeing
mod_acts, or work on a copy? Another option would be to keep the per-flow
actions or modify_hdr in the flow instead of rebuilding them.

> +	if (IS_ERR(sample_flow->modify_hdr)) {
> +		err = PTR_ERR(sample_flow->modify_hdr);
> +		goto err_sample_modify_hdr;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_C808CA81C14084116ED97F156E0303BB4505%40qq.com
