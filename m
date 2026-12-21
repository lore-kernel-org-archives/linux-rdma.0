Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856756;
	b=F81jbcD+GEN2F64zi4N4ueOx5Ip+NGr6KW7gQErIvLXMotM1Os0J6R7D2npSOInsI9cU
	 DZewYsIyR1sVj8rCCWgh/SYv5U+lgtgGbeqXk5nfP3V9S17p4bUs4piGRcQQwertEdnHF
	 1HerWeS95JMxWWy+d0BSFRu0b9CIbXpMILhTnIuhKKQfASwkaLZE6EKcAzAt0sxZRzxy8
	 jW7gqMxSQd7EpAUnAG39kpPOGYhM2o/7UG1ugX4DwUuXwijwNX4pRj5I0PFXEZobKm8L4
	 ke/S69nEggv9gMJ1IwI55CSV8w5XIpKPk3+d3OeDfUnfgmquvTerf6oeCUdDAHeHhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856756;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jlKiW4oVrKzVIjFu5Idi13GkaXKSI0CrSLVZk1xATtI=;
	b=jngQZTGCXMTg1UD0KgI/qKMqdzeaKc+E5dVjsAe9rnADiwmrBA+u5LBv1bf+Zdc7ZmAJ
	 Xu/C3BTeHpVYx2Lx77GPzEdCye8Op/4MEdtAhW+ZGD4NttLiYr0OxZrY5LCYZo/ydI9PA
	 YsL0qXwwm5iMVxX2oW3qyzNMMUSsFI0kJ2K7+oWvRZ67x+j2dAbUFvAtX3mTx+pGLyF5v
	 9LfJvHhGeNkHAPbnBcjsa724AUu4I49IPZ1b8v0VsvQiVVor55RR8JEMM25KbW2EyL7c1
	 Jy+keHYs0e48LjlaJQY7xktGkHaqDOcfeBPHPl/JgoGJBsPPkckVPm1oGDESUNQJwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku7Bk1ie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC443606A31A;
	Mon, 21 Dec 2026 12:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku7Bk1ie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21EED1F000D9;
	Mon, 21 Dec 2026 12:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856756;
	bh=jlKiW4oVrKzVIjFu5Idi13GkaXKSI0CrSLVZk1xATtI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ku7Bk1ieeOdv0zp9paX2gf/lr6Z4+fQR/E4tg3WVc3lEQDcDCOK90K3wvwb4ObLTU
	 w3Bh18XJYB/J5YePOIFIZEAexwuEczlTjBxYizH4XeLM5Q/aWN61l4IEgOaHJL+HfR
	 Qb81Te5QDC3euAMgtflndPsHE8BvpeMk9z63wqfcTXnnm1anjNb1jE23l5zXQ/IJf1
	 bde/cLTvRLJ68XaUmMCUFOc0KFdwqU+/DBEwvYJrhV4+D9+OUg2CtyPQxr2q+o30sL
	 lO7ulUoFel0ee0roUPtpfdLKXNpoBQOuw8VcqN2aIeTjCTNVl05vw00qiyjoiDRyTt
	 b9kd4Q4ynIeyQ==
Subject: Re: [PATCH net-next v6 1/7] net/sched: act_skbedit: check the control
 action of RX queue offload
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
Date: Mon, 21 Dec 2026 12:39:14 +0000
Message-ID: <179785675463.3147.9833071761639395127@kernel.org>
In-Reply-To: <20261217100953.1155893-2-acassen@corp.free.fr>
References: <20261217100953.1155893-2-acassen@corp.free.fr>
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

- [High] The new check in tcf_skbedit_init() (net/sched/act_skbedit.c)
  lets TC_ACT_OK ("pass") through as safe for ingress queue_mapping.
- [Low] The commit fixes a user-visible bug but has no Fixes: tag.

--

net/sched: act_skbedit: check the control action of RX queue offload

With this patch, tcf_skbedit_init() refuses an ingress skbedit
queue_mapping action unless its control action is pipe or pass. Drivers
that offload FLOW_ACTION_RX_QUEUE_MAPPING never see the control action.
The check runs in init so that "tc actions change" cannot store a
control action the driver does not support.

> Suggested-by: Jianbo Liu <jianbol@nvidia.com>
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

[Severity: Low]
Should this have a Fixes: tag? Two pieces of code look like they come from
the same commit:

  - the ingress hardware-only queue_mapping handling in tcf_skbedit_init()
  - the FLOW_ACTION_RX_QUEUE_MAPPING branch in
    tcf_skbedit_offload_act_setup()

That commit is:

Fixes: 4a6a676f8c16 ("act_skbedit: skbedit queue mapping for receive queue")

Without the tag, stable and distro backporters can't tell which kernels
have the in_hw rule that ignores the control action.

This fix is also part of a feature series (mlx5 offload, GTP-U TEID).
Would it be better to send it to net on its own?

> diff --git a/net/sched/act_skbedit.c b/net/sched/act_skbedit.c
> index 52e999b142849..5d24de6680133 100644
> --- a/net/sched/act_skbedit.c
> +++ b/net/sched/act_skbedit.c
> @@ -237,6 +237,16 @@ static int tcf_skbedit_init(struct net *net, struct nlattr *nla,
>  			return -EEXIST;
>  		}
>  	}
> +
> +	/* Drivers never see the control action */
> +	if (queue_mapping && is_tcf_skbedit_ingress((*a)->tcfa_flags) &&
> +	    parm->action != TC_ACT_PIPE && parm->action != TC_ACT_OK) {

[Severity: High]
Is it safe to allow TC_ACT_OK here? "pass" only behaves like "pipe" when
the skbedit action is the last action in the list.

tc_setup_action() in net/sched/cls_api.c offloads every action and never
looks at the control action of the action before it:

	tcf_act_for_each_action(i, act, actions) {
		...
		err = tc_setup_offload_act(act, entry, &index, extack);

Take a rule like this:

  tc filter add dev X ingress protocol ip flower skip_sw ... \
      action skbedit queue_mapping 1 pass action drop

tcf_skbedit_init() accepts it, and it is offloaded as
[FLOW_ACTION_RX_QUEUE_MAPPING(1), FLOW_ACTION_DROP]. In software,
tcf_action_exec() stops at the first result that is not TC_ACT_PIPE, so
the packet should be accepted on RX queue 1.

In ice, ice_tc_forward_to_queue() sets fltr_act = ICE_FWD_TO_Q. The next
entry then overwrites it in ice_tc_parse_action():

	case FLOW_ACTION_DROP:
		fltr->action.fltr_act = ICE_DROP_PACKET;
		return 0;

octeontx2 does the same thing to req->op in otx2_tc_parse_actions(). The
FLOW_ACTION_RX_QUEUE_MAPPING case sets NIX_RX_ACTIONOP_UCAST, and the
later entry then replaces it:

		case FLOW_ACTION_DROP:
			req->op = NIX_RX_ACTIONOP_DROP;
			return 0;

Wouldn't the NIC then drop traffic that tc says should go to queue 1,
while the rule still reports in_hw? A second skbedit queue_mapping after
"pass" would also change the hardware queue silently.

This looks like the same control action mismatch the commit message
describes, reached with "pass" instead of "drop". Could "pass" be refused
entirely, or allowed only when skbedit is the last action? Another option
is to do the check in a place that can see the whole action list.

> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "\"queue_mapping\" option on receive side only supports \"pipe\" and \"pass\" control actions");
> +		err = -EOPNOTSUPP;
> +		goto release_idr;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217100953.1155893-1-acassen%40corp.free.fr
