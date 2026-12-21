Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856759;
	b=Czg+2AbzFfTgadSDh+FXxEec/EixGR0XVbQC3mLoz7rdblxbxA6mtv+aPEJpBwboSIen
	 rrn6Mj7gFwwchnQJSUBskShMa6j7XfW+EW7TfgXY117RSlGCZidiJmSUzP//gRfePDDGb
	 0jIsiU9bHnlTJ8op01KgTeW0UnuDSazRgwUfeiIkYqhbTPEXtMZsT7ODPANpgC5z2GNnf
	 oERqU47YY55uCtvyi64X9MPAxD+/x0XGgC3YdvonZNf3yL4uAqFBK0D2L4y3P/SPYUgjL
	 P2flNwL6yFbt/cQuhx3URxY3AB4BDs4E374dkOUEC+70NZgmkjpPgC4MRPBrp6lLuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856759;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ksRVfBKPyH6Bt75n3nWwKDYiSxWZ5KNsz+oDf15gyJQ=;
	b=nau1pqzMhxIIocT9rL+84ZHRJ9h9fvSvAoBAzzAx1way85hNGGbV22FfcSrcXhLAYEV3
	 Mnb75lfYoo2Ro5b5sc0membAehh7RF+bYLZMAIN2FPtpBNUgSA1qT1PpyeMNjQLlhg1YX
	 hQonYcAXZWoGR9aBV8GrA+GDuLo/gfbMTjd1JbJeyR6Q7FpbjsMVQjRm54JMSOGDDsboP
	 SQUBzokHoibMX8DXyz/qY4e29ewU2QiizZNQZu5EK5rq+nMDYmkJFMpnfNi3QyzPweQ9v
	 06YxouRc9pMh+/FVSO/77//+RnKawR4UdR2biQs/0tmBg7tlVEtDg8+ISoCSlf81HTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjieVSos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E016F606A337;
	Mon, 21 Dec 2026 12:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjieVSos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B7F1F000DC;
	Mon, 21 Dec 2026 12:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856758;
	bh=ksRVfBKPyH6Bt75n3nWwKDYiSxWZ5KNsz+oDf15gyJQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jjieVSosP36uPHK90ZLrX6r1U3eIBoTHPSNBNgYBvnwswxcxcTrfd0pEGTTalUPBl
	 xn61LG9Gi94HpgHG9rUKG1H9vMFxgEJv0JF2WonSShucf785sbPK6uwTfrRJBBJFQJ
	 GydEHaSNU/Azlaslx70Kz9kg8M7lSwcPaAU9q5Jm5h0BuZRTmrQqhU7p/CEvkGPfj9
	 0CW98IGncUWn/8yJLRkaB4ywljTJw1rJn2VPp2kq0Tl+Xx+N4NkD90AicoSkZGbKX6
	 H1skRLiCpQfq3ZmC/SgSfGKGtJ0cCDQ6kND1rD9z0MlW3f7a5+PZkoygnfN2XfePh9
	 TSAa3xzGvdOpg==
Subject: Re: [PATCH net-next v6 2/7] net/mlx5e: TC, offload RX queue mapping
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
Date: Mon, 21 Dec 2026 12:39:16 +0000
Message-ID: <179785675668.3147.9623755019123448330@kernel.org>
In-Reply-To: <20261217100953.1155893-3-acassen@corp.free.fr>
References: <20261217100953.1155893-3-acassen@corp.free.fr>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] TC skbedit queue_mapping rules offloaded by mlx5e send traffic
  to a black hole without warning once their channel goes away.

--

net/mlx5e: TC, offload RX queue mapping in NIC flows

This adds offload of the TC skbedit queue_mapping action to mlx5e NIC
flows. The rule's destination is the direct TIR of the selected channel.
The action must be last and cannot follow a terminating action.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 0000000000000..23b115afe5822
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

[ ... ]

> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{

[ ... ]

> +	if (act->rx_queue >= READ_ONCE(netdev->real_num_rx_queues)) {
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
Can this rule silently drop all matching traffic after a later channel
reduction?

The NIC flower block is registered with unlocked_driver_cb, so the range
check in tc_act_can_offload_rx_queue() runs without a lock. After that,
nothing ties the direct TIR stored in nic_attr->rx_tirn to the channel
count.

mlx5e_ethtool_set_channels() refuses a channel change while HTB offload
or MQPRIO channel mode is active, or when the change would break the RSS
indirection table. The ethtool core also refuses a change that would
orphan an ntuple rule. Nothing checks the queues that TC rx_queue rules
reference.

So "ethtool -L combined N" with N <= rx_queue succeeds. That holds
whether it runs after the rule is installed or between the range check
and mlx5_add_flow_rules().

On that path, mlx5e_rx_res_channels_deactivate() points the direct RQT
of every old channel at drop_rqn. mlx5e_rx_res_channels_activate() in
en/rx_res.c then only points back the first nch:

mlx5e_rx_res_channels_activate() {
    ...
	for (ix = 0; ix < nch; ix++)
		mlx5e_rx_res_channel_activate_direct(res, chs, ix);
    ...
}

The direct RQT behind this rule's TIR stays on the drop RQ until the
channel count grows back. The rule is never re-checked or updated. It
still reports in_hw, and the flow counter programmed in
mlx5e_add_offloaded_nic_rule() keeps counting hits. The only visible
sign of the loss is the drop RQ q_counter.

The commit message says:

    Removing the channel of a rule drops its traffic until the channel
    returns. ethtool refuses such a change for its own rules, not for TC
    rules.

and the notes below the cut line say:

    A lock would not help the range check. The channel count can still
    drop right after it.

That only holds because the channel reduction is never refused. A later
patch in the series documents this behaviour, but no later patch adds a
refusal or a re-check.

Could mlx5e_ethtool_set_channels() refuse a reduction below any queue
used by an offloaded rx_queue rule? With that in place, the range check
and rule insert could run under priv->state_lock, which would close
both windows.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217100953.1155893-1-acassen%40corp.free.fr
