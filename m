Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183689;
	b=OxDWiPd5Cm5QFWPmWq3zMsYbex+ZkKL0Br1DXSfYThpClMINVZZ3QsxQDQM9UATEzLlQ
	 MEFTKjWjV4Pj1hWUbEaTrOag43RJh2OLEbeLtDdqUcI086de2jX5RefEh4TVBVj6EG1mf
	 REy1+7HP/LYnjo8ehvz6noTSvPJ4LdwsQpe1fdqiJHIAxQhyfjXvZg4X0H1EH165WFmVO
	 SQvxH2+ioUZn5z9doKiJwHen+wquGDpVNvzCStp5G+YRK1ze0JHn50HTtQnfi6cYvUGe7
	 GU1ehNTsjWUxAUBgrBP3RhVxcZCvepiMoS4LOSgc0wn28vrtJR1nY6WgoxD1jOTSd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183689;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KKkfG/sE3QZh2nMiEELdLQgX9+0XyV+Xx6AxZ27Prak=;
	b=xL7WOys8gIVlNFSXWKMtxnVErTbIJWZxYZm7H0vMS8WjLtJJPq1IFcDQg1Svoj1iHaE4
	 lUNyh1IYoWnLSWRobzNhwbaZOl8dmserIyIYJizm3oOLVCdolSa4ftaFu3sq5OP2D1FNe
	 89Z/lB1yk3a2TYOJKjM/u3gw6LCqoxx8odPS8k+NUPB/LQzbgwvWmn5BbgdKpn+uXOGs0
	 8mCfQF+hYk6rXFFSV5dhqRtW8kyb8sx79YixMV4MnZBG47i3iKxFrw9s+7uHAHH3LoZGV
	 aNb9WpvE+itT1kKJesQhi561RRb+zRBfedaOSK68R4Qu4F7xugaFSGd5Ze5iMsvhyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JR6qoVsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FCB606A32C;
	Sun, 13 Dec 2026 17:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JR6qoVsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8001F01568;
	Sun, 13 Dec 2026 17:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183689;
	bh=KKkfG/sE3QZh2nMiEELdLQgX9+0XyV+Xx6AxZ27Prak=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JR6qoVsUBAcXPmb/UfRUTdfz1M9rRdV+7Vsu736YQExx/g2kGYvLtEivDXlmHeEgC
	 wwcNh4Odb0ve/2Y7rr+jxkIs3RrpnjwEV5Lr3JiWjNOB5LSwwm70M+y5xMXMwHUsVi
	 5ad7d3bvahLxmernBxqoxu8SNKL63BHaSlZsE3b9b7uFY5Pfbkbtqho8N+Ph5zCCmv
	 tc4w2XNvQET9RKEj5XB7yB+42G3Ftq2hx5VgS9dlSmUZ5B3lYFDOf6HztF9aLLjuvu
	 VG5WpDV+qXPwmF9C/VwWfOuaH88cSKZbIh/TBLgIT7srLxP4+Ybd8KKfJMDZmPiuAw
	 oVEEY3IsJT9xw==
Subject: Re: [PATCH net-next v4 6/6] docs: networking: describe GTP-U TEID
 partitioning in TC queue filtering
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
Date: Sun, 13 Dec 2026 17:41:27 +0000
Message-ID: <179718368764.3136.5876449174719238814@kernel.org>
In-Reply-To: <20261209160921.274900-7-acassen@corp.free.fr>
References: <20261209160921.274900-7-acassen@corp.free.fr>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new section in Documentation/networking/tc-queue-filters.rst
  (lines 39-51) is in a driver-neutral document, but it presents GTP-U…
- [Low] The closing caveat in Documentation/networking/tc-queue-
  filters.rst (lines 53-54) reads 'Reducing the number of channels below…
- [Low] docs: networking: off-by-one channel count wording for 0-based RX
  queues

--

docs: networking: describe GTP-U TEID partitioning in TC queue filtering

This adds a section to tc-queue-filters.rst on GTP-U TEID partitioning.
A flower filter with a masked gtpu_teid key and an skbedit queue_mapping
action steers blocks of sessions to RX queues. The section also notes the
UDP port 2152 requirement and says mlx5 drops such a filter's traffic
while the channel count is below its queue.

> diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
> index 6b417092276f6..c664dda417546 100644
> --- a/Documentation/networking/tc-queue-filters.rst
> +++ b/Documentation/networking/tc-queue-filters.rst
> @@ -35,3 +35,20 @@ queues and/or a single queue are supported as below:
>     devices, TC filter directing traffic to a queue have higher
>     priority over flow director filter assigning a queue. The hash
>     filter has lowest priority.
> +
> +GTP-U TEID partitioning splits the TEID space into blocks. One filter with
> +a mask on gtpu_teid steers a block to its own queue. This helps with
> +traffic that RSS cannot spread because its hashed fields barely vary, such
> +as GTP-U tunnels between a few endpoints. The user plane of a mobile
> +network can then place a session on a queue by allocating its TEID from
> +the block of that queue::
> +
> +  # GTP-U TEIDs whose two top bits are 01 go to queue 1
> +  tc filter add dev eth0 ingress protocol ip flower skip_sw \
> +      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
> +      action skbedit queue_mapping 1 skip_sw

[Severity: Low]
Should this section say which hardware the example works on?

The document is driver neutral, and it already names Intel E810 for
skbedit queue_mapping offload. ice, hns3 and octeontx2 also offload
queue_mapping. As far as I can tell, though, only mlx5 handles
FLOW_DISSECTOR_KEY_GTPU in this tree. The filter and the action are both
skip_sw, so a user of one of those other drivers who copies this command
gets an "Unsupported key used" rejection.

On mlx5 there are two more limits in __parse_cls_flower() in
drivers/net/ethernet/mellanox/mlx5/core/en_tc.c:

	if (mlx5e_is_eswitch_flow(flow)) {
		NL_SET_ERR_MSG_MOD(extack,
				   "Matching on GTP-U TEID is only supported in NIC flows");
	...
	if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
	      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
		NL_SET_ERR_MSG_MOD(extack,
				   "Matching on GTP-U TEID is not supported");

The commit "net/mlx5e: TC, match the GTP-U TEID in NIC flows" states both
limits: "Only NIC flows take the key" and "GTP-U needs flex parser profile
3".

Could the document mention them too? As written, users in switchdev mode
or without flex parser profile 3 get errors the document doesn't explain.

> +
> +The gtpu_teid key requires UDP destination port 2152.
> +
> +Reducing the number of channels below the queue of a filter drops the
> +traffic of that filter on mlx5 devices until the channel returns.

[Severity: Low]
Isn't this off by one?

The sentence compares a channel count with a queue index. Channel counts
start at 1, but the queue given to skbedit queue_mapping is a 0-based
index. The mlx5 offload already treats it that way:
tc_act_can_offload_rx_queue() rejects a rule when act->rx_queue >=
channels.params.num_channels.

The same boundary applies on a channel change. If the count drops,
mlx5e_rx_res_channels_deactivate() points the direct RQTs at
res->drop_rqn. mlx5e_rx_res_channels_activate() then reactivates only
indices ix < nch. The direct RQT for ix == nch stays on the drop RQ.

Take the example just above, with queue_mapping 1. Setting the channel
count to 1 leaves only queue 0 active, so the filter's traffic is
dropped. Read literally, "below the queue of a filter" means going to 0
channels, and mlx5e_ethtool_set_channels() refuses that with -EINVAL.
So the documented trigger can't happen for the documented example,
while the case that does drop traffic isn't covered. A reader could
reduce to 1 channel expecting queue 1 to keep working.

Could this say "to or below the queue index of a filter" instead? Or
more simply, "so that the queue of a filter no longer exists"?

[Severity: Low]
Is this caveat really specific to GTP-U filters?

The commit message calls it "what happens to such a filter when its queue
goes away", and it sits right after the GTP-U paragraph. But the behaviour
seems to come from the mlx5 skbedit queue_mapping offload in "net/mlx5e:
TC, offload RX queue mapping in NIC flows". There, the direct RQT of an
inactive channel points to the drop RQ, and nothing tracks the queues of
TC rules.

That would make it apply to every mlx5 RX queue_mapping rule, whatever the
rule matches on. Would it fit better under item 2 ("TC filter with action
skbedit queue_mapping $rx_qid selects a receive queue")?

That commit also describes a second case: "A channel change racing with
the range check of a new rule has the same result." Should that case be
documented here too? ethtool -L is not refused when TC rules exist, so the
traffic loss is silent in both cases.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209160921.274900-1-acassen%40corp.free.fr
