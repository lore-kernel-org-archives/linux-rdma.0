Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856765;
	b=dEpM/7pwDZMlBEd7QFOYAtii2BYKKQ+alQNHk3o1Pc6E9bmUNlRQPSVoEyg0yOVZuOT/
	 RyVKOd0bNzf1BVTJhk7M3cP+2GWfsFIZWVY3XN9JexIUI0mt39ywO2+q4PClblgelCFV1
	 pxzOtGMfEjEEkgtiR1R02yF/y9KrEydAfzuk7+8ub+oYWzNvSE/XpSn7b5E8fPBybKeTR
	 mSWYIvZNJoF0smmcYkYb7GK1KiHZi7QE3gx5VqYDeEv0YVpfyqWdf1lRpNUhCu4a9GtSS
	 1Crrif09Nxaqj75QaZjujMew4L8XRz0nfnqw3N2n7sAV1jgo1kgYxTeH6gk/3utS7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856765;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jXxAw80AlgrPrXn3jh+VoIZYwMzIKUGzRAiiEEXdxeY=;
	b=d0LhStgySAqKSXqHuRYJoby+bbtu6UP5aPPORZXg6bWs7X5LMqohkcbf+AloN1mJsESh
	 yvt3NnTIqQgpIjdpdsXj+wh16pSy4dVL7bnsOM8zqMFngCP72OniHjwIdf3HxM1G54OKC
	 iDQX8RXst+Su9C658y4c8bCuS8wPMI21XDfv5S+PSuNNP8D7iEJj7eSU/ysAbE/uvV7df
	 SERzZN0Qw5r8rzz8jtzYePMp8EIcaMfHWcqKHK5LuW4oxKs8CC3DMsxMuIAO7U1x8uLfL
	 7flq3BbJ28JPs53vmm+hbscdZ+/ImTAEJqmkI5mylVZRsBSm0kVPX7rMm5ezC4SESrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tu/2OjR4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A8F606A334;
	Mon, 21 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tu/2OjR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3242D1F000D9;
	Mon, 21 Dec 2026 12:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856764;
	bh=jXxAw80AlgrPrXn3jh+VoIZYwMzIKUGzRAiiEEXdxeY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tu/2OjR48XSRKoEZ0drd8f7V2FBQObNWHobYN556BkHXSkA/dDbRLXS7hew7s/OuZ
	 OMLCnfb7yEzF37O5f/TJQil6PJtO+lAOHPeYQpGvzubgtg5x9pdVD4RimiZTnDgLRu
	 R2rHhzE38la7CWj7VM4TEqYPL5DIEsHsMIYOgcvBpFopfrUM/lXDktdBwnFaRIjEIU
	 p59OFkP2ojIvjh6rI1ZyLdkpdtvv84rpUwCRbRgNSuLOUWDrgnNjgTrLHLbKzlxe2F
	 YbtxP+cXn8NqlozO4xLO3m+A7x4iPh4CatWFNhzikL1BOE5mSIZAWDPJi5bIzEeqDy
	 ouCuizSk9txbg==
Subject: Re: [PATCH net-next v6 7/7] docs: networking: describe GTP-U TEID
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
Date: Mon, 21 Dec 2026 12:39:22 +0000
Message-ID: <179785676271.3147.2697800755443099604@kernel.org>
In-Reply-To: <20261217100953.1155893-8-acassen@corp.free.fr>
References: <20261217100953.1155893-8-acassen@corp.free.fr>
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

- [Low] This patch adds an mlx5-specific caveat to the RX `skbedit
  queue_mapping` item in Documentation/networking/tc-queue-filters.rst,…

--

docs: networking: describe GTP-U TEID partitioning in TC queue filtering

This commit documents GTP-U TEID partitioning in tc-queue-filters.rst. In
this scheme a flower filter with a mask on gtpu_teid steers a block of
sessions to an RX queue. It also adds an mlx5 note: when the channel of an
RX queue_mapping filter is removed, that filter's traffic is dropped.

> diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
> index 6b417092276f6..d33148f8a8ff7 100644
> --- a/Documentation/networking/tc-queue-filters.rst
> +++ b/Documentation/networking/tc-queue-filters.rst
> @@ -35,3 +35,21 @@ queues and/or a single queue are supported as below:
>     devices, TC filter directing traffic to a queue have higher
>     priority over flow director filter assigning a queue. The hash
>     filter has lowest priority.
> +
> +   On mlx5 devices, removing the channel of a queue drops the traffic
> +   of its filters until the channel returns.

[Severity: Low]
This adds one mlx5 caveat to the receive side skbedit queue_mapping item.
Should this item also describe two other restrictions that earlier patches
in this series add to the same action?

The first one is in tcf_skbedit_init() in net/sched/act_skbedit.c. It now
refuses ingress queue_mapping with any control action other than pipe or
pass:

net/sched/act_skbedit.c:tcf_skbedit_init() {
    ...
    if (queue_mapping && is_tcf_skbedit_ingress((*a)->tcfa_flags) &&
        parm->action != TC_ACT_PIPE && parm->action != TC_ACT_OK) {
            NL_SET_ERR_MSG_MOD(extack, "\"queue_mapping\" option on receive side only supports \"pipe\" and \"pass\" control actions");
            err = -EOPNOTSUPP;
    ...
}

A rule such as "action skbedit queue_mapping 1 drop skip_sw" used to be
accepted and reported in_hw. It now fails with -EOPNOTSUPP.

The second one is in tc_act_can_offload_rx_queue() in the mlx5 driver. It
refuses a queue_mapping that is not the last action, or that follows a
terminating action such as ok, goto or mirred:

drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c:tc_act_can_offload_rx_queue() {
    ...
    if (!flow_action_is_last_entry(flow_action, act) ||
        !tc_act_rx_queue_is_reachable(flow_action, act_index)) {
            NL_SET_ERR_MSG_MOD(extack, "RX queue mapping must be the last action and cannot follow a terminating action");
    ...
}

The updated text covers the mlx5 channel removal behaviour from that same
mlx5 commit, but neither of these rules. Could both be added here?

> +
> +GTP-U TEID partitioning splits the TEID space into blocks. One filter with
> +a mask on gtpu_teid steers a block to its own queue. This helps with

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217100953.1155893-1-acassen%40corp.free.fr
