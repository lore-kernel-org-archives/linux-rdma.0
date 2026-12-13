Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183683;
	b=Hfpm7x5fFqTcWiM1qfYkKNPekO5syL53OWEI4DbO73BCfvVkfUTTv43fVgpAE0Qu+QWQ
	 Lt7iWck+XJ7ksJ6dr13Kozp6V2IldEzLWKJE3sWREMPfzJiUpcp3IDBJwDZ5LlgkbHnzv
	 gSZp5iw2mpyRnvcXKyr7E1COYMdxyJF8wZLmJS/rievgjYpLQFPej5LtHW047G3RmBE6s
	 IKWX/DyaYxttrGvnR218uhdHphTsLB5AYrOYDI2T37VeIyirsdhb3T+nJAmoiOaJSkdYZ
	 IoAaioECzmFmMQ/NjQrGD3Jl3rhcONgiTVKHw9ZRe+OzOmL/9GfK3L25Aa3YTO21BHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183683;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GncPLU7OBkxncIEx7AemtUycQm/2fY/+Lw6oAk12PHs=;
	b=zwi6wEMdQ28kY4Wh073VHJhTFIoTlayJpv8raM2xhSdwDiobfm9yMSts8Oz07zZCRyIz
	 deMp3i0Yd6HmAOi18TmtvVTY9ONzn92gH9Y6tFWo9QzcVw/vJBRNXNWdp1DrIe+sfT9f5
	 srUSb5itGZNN/apke7WzY16vl4pI0mQsqW4txCRKLsNHtdFDW+OPpKtYT4/8vkiQSEnI7
	 cR4CEVsdqpJ4sxSs6tfCCU5JPPNqV6XMFi4m0eeQAfMV70GXim2Xt57h18ne3XV5FGiAu
	 VdQSf7LMmKiWkrzxxqU1j9MYC1zPdXqQr3Ivom1XV5/1GxC5TwF9ALVj/JhbRT7hIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en3B4FQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB56606A31D;
	Sun, 13 Dec 2026 17:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en3B4FQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3401F01562;
	Sun, 13 Dec 2026 17:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183683;
	bh=GncPLU7OBkxncIEx7AemtUycQm/2fY/+Lw6oAk12PHs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=en3B4FQTuFyGmmVS1GZa9RXu4zXaeuV/gdaNObY4LymES/esER4dldnNpGnSAQPjk
	 1iwcqN2WGwRmx5W3fSBWRywZFGrhdtdSQsX3E+3qmETeRf84vUYpHWjEuldC85pGHw
	 8gm6VSZ5XrOh2qVW3PiYnEUb3k26oht6qojvWLBui0V5rVpoGNkzcbe/qpORnuEzhK
	 dn9Q9hcVcNGVSU+jSiA77ty4j4j6QU4B46fHfxcloFrmyxN6/Oi29/cTSEjDbu6jDH
	 Vum9i9xLI0zpnKXm5f8k5mMYjXZx8gwviB8EvjOuWv2AHp1RycQrh7egW+czzXapG9
	 yp8yQOh2f1Y7w==
Subject: Re: [PATCH net-next v4 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Sun, 13 Dec 2026 17:41:21 +0000
Message-ID: <179718368185.3136.3779714325008982948@kernel.org>
In-Reply-To: <20261209160921.274900-2-acassen@corp.free.fr>
References: <20261209160921.274900-2-acassen@corp.free.fr>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit note says 'num_channels never exceeds the maximum
  channel count.
- [Low] tc_act_can_offload_rx_queue()
  (drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c:42)…

--

net/mlx5e: TC, offload RX queue mapping in NIC flows

This patch adds offload of the tc skbedit queue_mapping action to mlx5e
NIC flows. Matching traffic goes to the direct TIR of the selected
channel, the same way ethtool steering rules do. The action must come last
and cannot follow a terminating action.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 0000000000000..32598a2163009
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

[ ... ]

> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{
> +	struct flow_action *flow_action = parse_state->flow_action;
> +	struct netlink_ext_ack *extack = parse_state->extack;
> +	struct mlx5e_tc_flow *flow = parse_state->flow;
> +

[ ... ]

> +	if (act->rx_queue >= flow->priv->channels.params.num_channels) {

[Severity: Low]
Is it safe to read flow->priv->channels.params.num_channels here without
a lock?

mlx5e_setup_tc() registers the flower block with
f->unlocked_driver_cb = true, so this path does not run under rtnl. It
does not take priv->state_lock either.

The writer is mlx5e_switch_priv_channels(). It copies the whole struct
under state_lock and can roll the copy back:

	priv->channels = *new_chs;
	...
	if (preactivate) {
		err = preactivate(priv, context);
		if (err) {
			priv->channels = *old_chs;
			goto out;
		}
	}

Apart from the KCSAN data race report, the check can accept a rule against
a channel count that never gets committed. Say ethtool -L moves from 4 to
16 channels and then rolls back to 4 because preactivate failed. A rule
with queue_mapping 10 could pass the check during that window. It would
then point at the direct TIR of an inactive channel.

The commit message covers a channel change that races with the check. It
doesn't cover a count that is never committed. rtnl serializes ethtool
ntuple rules against set_channels, but that doesn't apply here, and
mlx5e_ethtool_set_channels() has no record of TC rx_queue rules.

Would doing the check under priv->state_lock, or at least annotating the
read, keep it consistent with the committed channel state?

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
> +	attr->nic_attr->rx_tirn = mlx5e_rx_res_get_tirn_direct(priv->rx_res,
> +							       act->rx_queue);

[Severity: Medium]
The notes below the commit message say:

  num_channels never exceeds the maximum channel count. Any value read is
  a valid bound for the direct TIRs.

The commit message also says "The rule always points to a valid one."
Does the code actually guarantee this?

The range check in tc_act_can_offload_rx_queue() is the only bound on
act->rx_queue. act_skbedit accepts any u16 queue_mapping, and
tcf_skbedit_offload_act_setup() passes it through unchanged.

mlx5e_rx_res_get_tirn_direct() does no bounds check of its own:

	return mlx5e_tir_get_tirn(&res->channels[ix].direct_tir);

and res->channels has only max_nch entries:

	res->channels = kvzalloc_objs(*res->channels, res->max_nch);

The bound comes from a plain lockless load of a u16. The whole-struct copy
in mlx5e_switch_priv_channels() writes that u16. Such a copy usually
compiles to a memcpy (rep movsb on x86 with FSRM), which doesn't promise to
write the two bytes of num_channels atomically.

Take max_nch == 256 (MLX5E_MAX_NUM_CHANNELS) and ethtool -L going from 256
to 128 channels. A torn read could see 0x0180 (384).

Could an rx_queue in the range 256 to 383 then pass the check? If so,
tc_act_parse_rx_queue() would read past the end of res->channels[] and
program a garbage TIR number as the rule destination.

This depends on the compiler emitting a non-atomic write for
num_channels. That hasn't been confirmed in generated code.

Would it help to also bound act->rx_queue by
mlx5e_rx_res_get_max_nch(priv->rx_res) or priv->max_nch, or to do the
check under priv->state_lock? Either would remove the reliance on a
lockless read that is never torn.

> +	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +
> +	return 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209160921.274900-1-acassen%40corp.free.fr
