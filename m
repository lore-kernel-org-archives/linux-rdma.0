Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568547;
	b=KPfjGYweuKSXx/lQc3iFJDJCBmaN3wBEcxh8EwbwZqSn7hXoqhmccyVjtEGZRvvJQRHF
	 y33pq93vhW8rEZeCd81YZ5NwXp9qcI8WWb/53yq27epmsZEKPFrddR/Ro2woJTrtsBYJn
	 bIpuaD1lcUjChR1nSGuCmdS4uYQTY69Cl9Yc0RDAYvQU8jL+92mF1GT5zPgjmSeublXeL
	 wmLMsmCI35dryez3nOt79IBhWZ68lJRRCXjbAHNX+YCrOVDV7Rp5eoRd8+5wAh68+1oHd
	 csGnsrPrp0P9GAe20uTjG7V/v+hfhfNogEyzPFqw8Uk8D13jB4Yh+ef+lxiUNWAj3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568547;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l2dfhEtJJnuHkUUIzmg83HHpSeYjys/cipg4KHf+9IM=;
	b=IL/leHbKW/lXc/N3Pn2TB4QFfcBxepUCnsS7wlWrJT1R889pOYpU5X0ti4O9Ml/DHpBU
	 aL+fRYwCROYarVbNIuD+wwPKq6Xkox3iBkNzA9wDN12AXhYUYvlphJN8NWofhTHSGu5Jj
	 UR3QU+WLfYYQvDtzbR3ZJAHj+gJl9CaemMT24+vyAb1zhfSqUsrhvkKVwhNhC4ayQDoSy
	 VPw1NVzQQBmPvES/sU4++dFPzBPeo6syPUagD6dDs0lWm51moeVZkNrxwQp9G6cNF8tKu
	 5cN1Tk7YzRPVbmALBsCNmshk0VVVqLBpJVUq6AKV+PXvMRigBQoSYSn7SfqtLyATnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RM7YG6Pd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DBA606A32C;
	Fri, 18 Dec 2026 04:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RM7YG6Pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FA11F000D9;
	Fri, 18 Dec 2026 04:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568547;
	bh=l2dfhEtJJnuHkUUIzmg83HHpSeYjys/cipg4KHf+9IM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RM7YG6PdoCCfgmf+hLWL09rpQeyRlWyvqJkG6hzJwf27saZNUsau7/3Uiw2mIIrCV
	 iX7ytNQqmsA9Bh/HY/1I979QcyEBQji1Y/II+XnLFaijzv446xLOszdy4ckghNvIwL
	 z0ySRTXvSvMM4rbi8v/CLbM1S4nYRZSCqTJ20sMBWIrMvuq/sNmzcUSBdo/yVzv+Kk
	 kLA+RlnRqAc5etI6Dv+VFu1ps+2KfpTJgklkq9ONdK/SxbTyK6m8H6DxEmpxSXm6W7
	 cDkrNZ2KTnumzvDkg4+0hGDJ8+vSiM7suf8VESe/wTwEbJ3kHBkM84IlbjHqz3j8lY
	 NMu3qOQRTxczQ==
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
From: netdev-bot+sashiko@kernel.org
To: samsun1006219@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org,
 bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev,
 jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de,
 mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net,
 razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 maoyixie.tju@gmail.com, xmei5@asu.edu
Date: Fri, 18 Dec 2026 04:35:45 +0000
Message-ID: <179756854528.3144.17912419392224309999@kernel.org>
In-Reply-To: <20261216151816.29692-3-samsun1006219@gmail.com>
References: <20261216151816.29692-3-samsun1006219@gmail.com>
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

- [Medium] This commit hardens rtnl_dev_link_net_capable() so it checks
  the netlink socket opener as well as the sending task, through…

--

net: rtnetlink: Check request credentials in cross-netns newlink/changelink

This commit adds a request skb argument to rtnl_dev_link_net_capable().
With it, the cross-netns checks in newlink and changelink callbacks use
netlink_ns_capable(), which tests both the socket opener and the sender.
Callers without an skb fall back to ns_capable() on the current task, and
the rmnet ndo_add_slave and ndo_del_slave callbacks pass NULL.

> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> index 8158380e7e4d0..93f868755b2f8 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c

[ ... ]

> @@ -446,7 +446,7 @@ int rmnet_add_bridge(struct net_device *rmnet_dev,
>  	struct rmnet_port *port, *slave_port;
>  	int err;
>  
> -	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev))) {
> +	if (!rtnl_dev_link_net_capable(NULL, slave_dev, dev_net(real_dev))) {

[Severity: Medium]

The commit message says:

  In-kernel callers without an skb keep the ns_capable() fallback.

and:

  RMNET ndo_add_slave and ndo_del_slave callbacks are outside this series:
  they have no request skb, pass NULL and retain the existing check.

Are rmnet_add_bridge() and rmnet_del_bridge() actually in-kernel callers?
As far as I can tell, the only way to reach them is a userspace
RTM_SETLINK or RTM_NEWLINK request that carries IFLA_MASTER:

  do_setlink()->do_set_master()->ops->ndo_add_slave()
  do_setlink()->do_set_master()->ops->ndo_del_slave()

The newlink create path also calls do_set_master().

do_setlink() has the request skb in scope, but it doesn't pass it on:

net/core/rtnetlink.c:do_setlink() {
    ...
	if (tb[IFLA_MASTER]) {
		err = do_set_master(dev, nla_get_u32(tb[IFLA_MASTER]), extack);
    ...
}

So the skb is only missing here because do_set_master() and the
ndo_add_slave/ndo_del_slave signatures don't carry it.

Is the same confused-deputy bypass still reachable through rmnet? Suppose
a privileged task sends on a NETLINK_ROUTE socket that an unprivileged
process opened. rtnl_dev_link_net_capable(NULL, ...) then checks only
ns_capable() on current.

In that case the opener could attach or detach an rmnet bridge slave whose
real_dev is in a netns where the opener lacks CAP_NET_ADMIN. The same
applies to rmnet_del_bridge(), which also passes NULL. Neither caller
changes in the later patches of the series (ipvlan, macvlan
bc_queue_len).

Could the skb be passed through do_set_master() to the rmnet callbacks?
If not, could the commit message, and the new comment above
rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
userspace rather than as in-kernel callers?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216151816.29692-1-samsun1006219%40gmail.com
