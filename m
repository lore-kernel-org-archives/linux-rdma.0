Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646354;
	b=mwfprQ6GpAK6H48Bbd99mSMmHFSlR4/eHsM/NccBECpraVayFzNssgPzXsoKLE1mHHrB
	 mLbJyn65obm+cvz73YljafbqagWkqZ5CXPlvAjF7Y255DEyPs4H7IBnTyBlDujzzL6cwp
	 /TseXutsD/2t0mFBm5rKSBPPJIUABRcIPssPL7tvoMaeU9Mm9D3MJXG3jTlVGND9JX5UL
	 r+cnkf1TiSHILIYLXmb5/mxz9mBt8O+WDfnHNl9kZSBYVvLZ18JuhfrYKhfTn7DzIduGO
	 lsTMrT8JRQ7seI7d/a1kszwri/7INrbMw2bZwyP/YbE4OVbFbv8oXs+ei118QEAgEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646354;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=evjy9xiKoHaWGlsl4qOvLRsyuV2CwY0S2xomSrsmKn4=;
	b=nhgJa50UqM69W/29irUCRA6uzfRbWtNESiLLWU6IwNGIpFvGF2E9shlX6Yr74zeJuAT2
	 R9wnrJT9Ohlue9Hhyo1iJirhm65vfahuYD7q/CLCYqN38C6Ip0n3lw1IucmlpwiLh9ElH
	 J7Jk3FZBuSS2ylzl1VtbHTaDzup+nzdBSdi0XJj1O6CD0Q5/W/75O3WchgVnYCxHQ1cXR
	 Gmuy/2sUB/FdOiukMsMZa66Tq3VgY5UfhC6tMR/LD0Wch9Q9X8YNAvgEG3ouWeeOyaLLA
	 mQ4qnW7tj9s9jvLROgcpHFM3zvDW/I8KxGFBpwhd8lTriDS808M0ytHPeTbc/yM3Teg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSc9xydl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82521606A31F;
	Wed, 30 Dec 2026 15:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSc9xydl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F751F000DA;
	Wed, 30 Dec 2026 15:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646354;
	bh=evjy9xiKoHaWGlsl4qOvLRsyuV2CwY0S2xomSrsmKn4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WSc9xydl1NpSN/jJoHiRPQfNKxfHUHvb7eNZs1OOtSlV5jC/Lg93jUWu490ptQbWS
	 rU7vw3aGUt7VdYqeqv1Us7Ic9TQk21gTSuLUr48pCybGKlqleCVZTcC701pYDNTKa4
	 TnCRz01SIBHM1mj7D9sNyP056H/ZL1jULNqRF6CW9tSwuI/m7qkW+M3OSzMW3rNqpK
	 9uWihkm/hptpqTiTWa5F44FuUcPnH7+se4v68Xzo51BUSLm/U+iyTjMIH/jpwliwUi
	 34P1V+Y7PhbTWw+G0uhog8zQswNPEYq1npFw0uXQICQ4fqsulpfF/83WwT+DGPh3tL
	 y+stRQg666d8w==
Subject: Re: [PATCH net v4 1/2] net: annotate data-races around dev->flags
From: netdev-bot+sashiko@kernel.org
To: manbing3@gmail.com
Cc: netdev@vger.kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sdf.kernel@gmail.com, kuniyu@google.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com
Date: Wed, 30 Dec 2026 15:59:12 +0000
Message-ID: <179864635279.2435140.15289032493037168808@kernel.org>
In-Reply-To: <20261227145811.1464203-2-manbing3@gmail.com>
References: <20261227145811.1464203-2-manbing3@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The subject says "annotate data-races around dev->flags", but
  on the reader side only netif_is_bond_master() and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but dev->flags on
  an ops-locked bond slave is modified under two locks that do not…
- [Low] This problem wasn't introduced by this patch, but
  netif_is_bond_master() and netif_is_bond_slave() still read…

--

net: annotate data-races around dev->flags

This commit addresses a KCSAN report between __dev_open() and
is_eth_port_of_netdev_filter() on dev->flags. It converts the remaining plain
stores in net/core, in netif_set_up() and __dev_change_flags(), to
WRITE_ONCE(), and uses READ_ONCE() for dev->flags in netif_is_bond_master()
and netif_is_bond_slave().

Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..9fb525d103524 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5656,12 +5656,14 @@ static inline bool netif_is_macvlan_port(const struct net_device *dev)
>  
>  static inline bool netif_is_bond_master(const struct net_device *dev)
>  {
> -	return dev->flags & IFF_MASTER && dev->priv_flags & IFF_BONDING;
> +	return READ_ONCE(dev->flags) & IFF_MASTER &&
> +	       dev->priv_flags & IFF_BONDING;
>  }
>  
>  static inline bool netif_is_bond_slave(const struct net_device *dev)
>  {
> -	return dev->flags & IFF_SLAVE && dev->priv_flags & IFF_BONDING;
> +	return READ_ONCE(dev->flags) & IFF_SLAVE &&
> +	       dev->priv_flags & IFF_BONDING;
>  }

[Severity: Low]
This isn't a bug introduced by this patch, but can KCSAN still report a race
inside netif_is_bond_master() and netif_is_bond_slave() in
include/linux/netdevice.h, on dev->priv_flags instead of dev->flags?

The priv_flags operand is still a plain read, and priv_flags is changed at
runtime with plain read-modify-writes. On a live bond master, a slave feature
change event reaches:

bond_slave_netdev_event()
  netdev_compute_master_upper_features()
    dev->priv_flags &= ~IFF_XMIT_DST_RELEASE;

On a live slave, bond_enslave() and __bond_release_one() in
drivers/net/bonding/bond_main.c do:

	slave_dev->priv_flags |= IFF_BONDING;
	...
	slave_dev->priv_flags &= ~IFF_BONDING;

The RoCE GID worker evaluates these helpers under rcu_read_lock() only, so it
shares no lock with those writers.

READ_ONCE() can't be applied directly because priv_flags is a bitfield in
struct net_device:

	unsigned long		priv_flags:32;

Would data_race() with a justification, or a different representation of
priv_flags, be appropriate here?

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..5b73e4c9c9849 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10068,11 +10068,12 @@ int __dev_change_flags(struct net_device *dev, unsigned int flags,
>  	 *	Set the flags on our device.
>  	 */
>  
> -	dev->flags = (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
> -			       IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
> -			       IFF_AUTOMEDIA)) |
> -		     (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
> -				    IFF_ALLMULTI));
> +	WRITE_ONCE(dev->flags,
> +		   (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
> +			     IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
> +			     IFF_AUTOMEDIA)) |
> +		   (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
> +				  IFF_ALLMULTI)));

[Severity: High]
This is a pre-existing issue, but can an IFF_SLAVE update to dev->flags be
lost on an ops-locked bond slave?

For ops-locked devices, netdev_work_proc() in net/core/netdev_work.c takes
only dev->lock. The bonding updates in bond_master_upper_dev_link() and
bond_upper_dev_unlink() in drivers/net/bonding/bond_main.c run under RTNL
only, since do_set_master() drops the slave's instance lock before calling
ndo_add_slave() and ndo_del_slave().

Consider an ops-locked slave without IFF_UNICAST_FLT, such as dummy, that had
a unicast address added while it was down. bond_enslave() calls dev_open(),
which queues the rx_mode work and drops dev->lock without running that work
inline. Then:

CPU0 (dev->lock only)
netdev_work_proc()
  netif_rx_mode_run()
    __dev_set_promiscuity()
      old_flags = dev->flags;            /* no IFF_SLAVE yet */

CPU1 (RTNL only)
bond_enslave()
  bond_master_upper_dev_link()
    slave->dev->flags |= IFF_SLAVE;

CPU0
      flags = old_flags | IFF_PROMISC;
      WRITE_ONCE(dev->flags, flags);     /* IFF_SLAVE is lost */

After that, __bond_release_one() refuses to release the slave:

	if (!(slave_dev->flags & IFF_SLAVE) ||
	    !netdev_has_upper_dev(slave_dev, bond_dev)) {
		slave_dbg(bond_dev, slave_dev, "cannot release slave\n");
		return -EINVAL;
	}

bond_netdev_event() also skips bond_slave_netdev_event() for this device,
including for NETDEV_UNREGISTER. Unregistering the slave would then hit the
WARN_ON(netdev_has_any_upper_dev(dev)) check with the bond still linked, and
the reference held by the bond's adjacency entry could block the unregister
from completing.

WRITE_ONCE() here and in the follow-up commit "bonding: annotate data-races
around dev->flags" doesn't serialize these writers.

Should the bonding read-modify-writes be wrapped in
netdev_lock_ops(slave->dev) and netdev_unlock_ops(slave->dev)?

[ ... ]

> diff --git a/net/core/dev.h b/net/core/dev.h
> index 4e9e8cd156977..25f84922d3796 100644
> --- a/net/core/dev.h
> +++ b/net/core/dev.h
> @@ -200,9 +200,9 @@ void unregister_netdevice_many_notify(struct list_head *head,
>  static inline void netif_set_up(struct net_device *dev, bool value)
>  {
>  	if (value)
> -		dev->flags |= IFF_UP;
> +		WRITE_ONCE(dev->flags, dev->flags | IFF_UP);
>  	else
> -		dev->flags &= ~IFF_UP;
> +		WRITE_ONCE(dev->flags, dev->flags & ~IFF_UP);

[Severity: Medium]
Are the lockless readers of IFF_UP that race with this store in
netif_set_up() meant to stay unannotated?

The subject says "annotate data-races around dev->flags", but on the reader
side only netif_is_bond_master() and netif_is_bond_slave() are converted.
These readers are still plain loads at the end of the series:

include/linux/netdevice.h:__is_skb_forwardable()
	if (!(dev->flags & IFF_UP))
		return false;

net/core/dev.c:__dev_queue_xmit(), path for devices with no queue
	if (unlikely(!(dev->flags & IFF_UP))) {

net/core/gro_cells.c:gro_cells_receive()
	if (unlikely(!(dev->flags & IFF_UP)))
		goto drop;

net/core/filter.c:skb_do_redirect(), BPF_F_PEER path
		if (unlikely(!dev ||
			     !(dev->flags & IFF_UP) ||

For example, one CPU can bring a device up while another forwards a packet
to it through the bridge, without RTNL or dev->lock:

CPU0
__dev_open()
  netif_set_up()
    WRITE_ONCE(dev->flags, dev->flags | IFF_UP);

CPU1
is_skb_forwardable()
  __is_skb_forwardable()
    if (!(dev->flags & IFF_UP))

KCSAN can still report a marked write against a plain read, so similar
reports on dev->flags look possible after this patch.

The commit message says:

    Some readers hold neither lock. For
    example, the RoCE GID code reads dev->flags through
    netif_is_bond_master() and netif_is_bond_slave() from a workqueue
    under rcu_read_lock() only.

and later limits the scope for writers only:

    This patch only converts writers in net/core.

It doesn't mention that other lockless readers remain unannotated.

Could these readers be converted to READ_ONCE() as well, or could the subject
and commit message be narrowed to say that only the two bonding helpers are
converted on the reader side?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227145811.1464203-1-manbing3%40gmail.com
