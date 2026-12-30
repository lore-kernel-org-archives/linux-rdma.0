Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646355;
	b=5DhZYYpqFcRq2mf6VFFyN15jKxJcKsIKWwr6ffYP3TcE5IrRyu+gLstgJp1tH6xk5ILd
	 FmUHSPwqleVxsWZ+6goMIsD5WpUvde0mv+LC99cc3xhVpVN2YZs77OZtJ+EcF386WXqMx
	 KAMVfhrYPJvZ2YkncUczMoaa17qfhlNM1tElYMuMqUrjOQgdf+Q+MxJoBpAJIOrLvbxjc
	 3pm06x4B36GINUQmNYXQlL0emWgVqED47H7Lp+PxCQfiCDhX2gBg7SMQzisGGF0ZVVlOv
	 VTYaMj4qsOvz7NY2YUovcZ7lkFDVDP+r15WurfHtS+zbGh/zDkH5+PWfmGjXKQA5x5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646355;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WWI3tBjd0vRlAYr5gd0KhFHrZwcikTIBlGgJw5Vgcco=;
	b=5MTvxGcWoJCQdLPEc2jankBs9OpZJmIM/1DVG4FVolsZ2aKxYkgUIWD7HcG48wev2wH0
	 3hF2GYGvhzkW6VwtGZ5+ILEjgHo5Xvmj2Q9uKbbQFjMPZzzGbB4+aKEXiNIof1ods/sF3
	 tqAz6hcUySxfBlXVSrZwn54dRKaKglrUTxi/IR4t2IcBgbqSVtbSGStXslWYbRMc3H0HF
	 oDqN188jw5TDfcEb6VJgZFIMZKp+fymWQVxaSZ4D4pLhF+r6Bbgsn7gW9PmM4HLINySyZ
	 fEmmKs8bTfnXXgOYI5oa7vdKMbkN/pxilLkUwFJqi8LMN9G0EyBOKepLQoWWOGRqmug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9MgNqae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB71B606A68E;
	Wed, 30 Dec 2026 15:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9MgNqae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0921F000D9;
	Wed, 30 Dec 2026 15:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646355;
	bh=WWI3tBjd0vRlAYr5gd0KhFHrZwcikTIBlGgJw5Vgcco=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B9MgNqae4ArKbKbk5ai5NvoKAyXCH9IAUHhwVaJyPio6KHHwxjZqZF4J1tozb9awe
	 LC3igLKvwkVpt+nasP+e9NkC0o0ekCa/iftz1VgLZG9r9Oeb0tYgbpUEPLKsoWJBmb
	 UeDPcJALJIaNWdIzTAKhD7+/qBye9cw+IIqZD+1OPWX20lujlU+81j4KP0rKX8nOhm
	 VSWMVgrSVBymZQkD0rkQgMU4w736sqdl5VuMmAqvdTvTR0BdK6mXdaTHiE1ae4cwW6
	 8YMbVd896CLBVl8Wmz+gc08fae0AEdx+QTmKD6Ogk3SF6nthQTzszFeFR/5Ca71Qco
	 DF8c5Ift8t5iw==
Subject: Re: [PATCH net v4 2/2] bonding: annotate data-races around dev->flags
From: netdev-bot+sashiko@kernel.org
To: manbing3@gmail.com
Cc: netdev@vger.kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sdf.kernel@gmail.com, kuniyu@google.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com
Date: Wed, 30 Dec 2026 15:59:14 +0000
Message-ID: <179864635428.2435140.8754598958963280361@kernel.org>
In-Reply-To: <20261227145811.1464203-3-manbing3@gmail.com>
References: <20261227145811.1464203-3-manbing3@gmail.com>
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

Critical: 0 · High: 1 · Medium: 2 (4) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] bond_master_upper_dev_link() and bond_upper_dev_unlink() do a
  read-modify-write of slave->dev->flags while holding RTNL but not the…
- [Medium] The commit message names the wrong trigger for its main
  example race.
- [Medium] bond_ether_setup() still changes a registered bond's
  dev->flags with a plain store.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bond_ether_setup() preserves only IFF_SLAVE and IFF_UP across…
- [Medium] This problem wasn't introduced by this patch, but
  bond_setup_by_slave() updates bond_dev->flags only when the new slave…
- [Medium] This problem wasn't introduced by this patch, but a failed
  attempt to enslave a first non-Ethernet device can leave a bond that…
- [Medium] This problem wasn't introduced by this patch, but
  bond_setup_by_slave() ignores the return value of dev_open(bond_dev,…
- [Low] This problem wasn't introduced by this patch, but
  netif_is_bond_master() and netif_is_bond_slave() also read…

--

bonding: annotate data-races around dev->flags

This patch converts the bonding driver's plain dev->flags updates to
WRITE_ONCE(), because netif_is_bond_master() and netif_is_bond_slave() can
be called without RTNL. The two updates in bond_setup_by_slave() are merged
into a single store.

> bond_master_upper_dev_link() is a likely case:
> netdev_master_upper_dev_link() emits NETDEV_CHANGEUPPER, which queues
> the RoCE work, and IFF_SLAVE is set right after that.

[Severity: Medium]
Is NETDEV_CHANGEUPPER the right trigger for this example?

On linking, ndev_event_link() in drivers/infiniband/core/roce_gid_mgmt.c
queues three commands, and all of them use the bond as the filter device:

	cmds[0].filter_ndev = changeupper_info->upper_dev;
	...
	cmds[1].filter_ndev = changeupper_info->upper_dev;
	...
	cmds[2].filter_ndev = changeupper_info->upper_dev;

The filters, is_upper_ndev_bond_master_filter() and
is_eth_port_of_netdev_filter(), then test the bond's dev->flags and not the
slave's, so they do not read the word that IFF_SLAVE is being set in.

The only netif_is_bond_slave() reader in that file is
is_ndev_for_default_gid_filter(). From the workqueue it is reached through
add_default_gid_cmd, which is queued for NETDEV_REGISTER, NETDEV_UP and
NETDEV_CHANGEADDR.

In bond_enslave(), the work that can race with setting IFF_SLAVE seems to be
queued earlier, by dev_set_mac_address(slave_dev) and dev_open(slave_dev).

Could the changelog name those events and that filter instead?

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 649741a9d8b31..0004df1965e30 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1576,8 +1576,9 @@ static void bond_setup_by_slave(struct net_device *bond_dev,
>  		slave_dev->addr_len);
>  
>  	if (slave_dev->flags & IFF_POINTOPOINT) {
> -		bond_dev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
> -		bond_dev->flags |= (IFF_POINTOPOINT | IFF_NOARP);
> +		WRITE_ONCE(bond_dev->flags,
> +			   (bond_dev->flags & ~(IFF_BROADCAST | IFF_MULTICAST)) |
> +			   IFF_POINTOPOINT | IFF_NOARP);
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but can the bond keep stale
point-to-point flags when it moves between two non-Ethernet types?

bond_setup_by_slave() in drivers/net/bonding/bond_main.c only updates
bond_dev->flags when the new slave has IFF_POINTOPOINT. Consider this
sequence on an active-backup bond:

  - enslave a GRE or TUN device, which sets IFF_POINTOPOINT | IFF_NOARP and
    clears IFF_BROADCAST | IFF_MULTICAST on the bond
  - release it; __bond_release_one() does not restore the type or the flags
  - enslave an IPoIB device; bond_enslave() calls bond_setup_by_slave()
    again and does not go through bond_ether_setup()

The IPoIB slave does not have IFF_POINTOPOINT and there is no else branch, so
the bond keeps IFF_POINTOPOINT | IFF_NOARP and does not regain
IFF_BROADCAST | IFF_MULTICAST.

With IFF_NOARP set, arp_constructor() in net/ipv4/arp.c marks neighbours as
NUD_NOARP and uses the device's own address:

	} else if (dev->flags & (IFF_NOARP | IFF_LOOPBACK)) {
		neigh->nud_state = NUD_NOARP;
		memcpy(neigh->ha, dev->dev_addr, dev->addr_len);

Would that break IPv4 neighbour resolution over the bond?

>  	if (was_up)
>  		dev_open(bond_dev, NULL);

[Severity: Medium]
This is a pre-existing issue, but what happens if this dev_open() fails?

bond_setup_by_slave() in drivers/net/bonding/bond_main.c closes the bond,
ignores the result of reopening it, and returns void. On a balance-tlb bond
that was up, the reopen can fail on allocation:

dev_open()
  bond_open()
    bond_alb_initialize()
      tlb_initialize()
        returns -ENOMEM

__dev_open() only sets IFF_UP after ndo_open succeeds, so the bond stays
down. bond_enslave() cannot see the failure and continues with
NETDEV_POST_TYPE_CHANGE and the rest of the attachment.

If the non-Ethernet slave implements ndo_set_mac_address, can bond_enslave()
then report success with the bond unexpectedly down?

[ ... ]

> @@ -1719,14 +1720,14 @@ static int bond_master_upper_dev_link(struct bonding *bond, struct slave *slave,
>  	if (err)
>  		return err;
>  
> -	slave->dev->flags |= IFF_SLAVE;
> +	WRITE_ONCE(slave->dev->flags, slave->dev->flags | IFF_SLAVE);
>  	return 0;
>  }
>  
>  static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
>  {
>  	netdev_upper_dev_unlink(slave->dev, bond->dev);
> -	slave->dev->flags &= ~IFF_SLAVE;
> +	WRITE_ONCE(slave->dev->flags, slave->dev->flags & ~IFF_SLAVE);
>  }

[Severity: High]
Can these two read-modify-writes lose an update, or have one lost, when the
slave is an ops-locked device?

bond_master_upper_dev_link() and bond_upper_dev_unlink() in
drivers/net/bonding/bond_main.c run under RTNL, but they do not hold the
slave's netdev instance lock. For devices where netdev_need_ops_lock() is
true, netdev_work_proc() in net/core/netdev_work.c takes only dev->lock, and
it can reach another writer of the same field in __dev_set_promiscuity().

For example, take a dummy device, which is ops-locked and lacks
IFF_UNICAST_FLT, with a unicast address added while it was down:

CPU0 (RTNL)                          CPU1 (dev->lock)
bond_enslave()
  dev_open(slave_dev)
    queues the rx_mode work
                                     netdev_work_proc()
                                       netif_rx_mode_run()
                                         __dev_set_promiscuity()
                                           old_flags = dev->flags;
  bond_master_upper_dev_link()
    stores flags | IFF_SLAVE
                                           flags = old_flags | IFF_PROMISC;
                                           WRITE_ONCE(dev->flags, flags);

IFF_SLAVE is then lost. WRITE_ONCE() marks the store, but it does not make
the update atomic. The old plain read-modify-write had the same window, but
the changelog relies on RTNL for these updates, and RTNL does not serialize
the writers here.

With IFF_SLAVE lost, __bond_release_one() refuses to release the slave:

	if (!(slave_dev->flags & IFF_SLAVE) ||
	    !netdev_has_upper_dev(slave_dev, bond_dev)) {
		slave_dbg(bond_dev, slave_dev, "cannot release slave\n");
		return -EINVAL;
	}

bond_netdev_event() also stops dispatching slave events, including
NETDEV_UNREGISTER. If the slave device is later unregistered, bonding does
not unlink it, and the adjacency reference on it is not dropped, so the
unregistration cannot complete.

In other interleavings IFF_PROMISC can be lost while dev->promiscuity is
non-zero, or IFF_SLAVE can reappear after release.

Should these updates be done under netdev_lock_ops(slave->dev) and
netdev_unlock_ops(slave->dev), keeping WRITE_ONCE() for the lockless readers?

[ ... ]

> @@ -1862,7 +1863,7 @@ static void bond_ether_setup(struct net_device *bond_dev)
>  	unsigned int flags = bond_dev->flags & (IFF_SLAVE | IFF_UP);

[Severity: Medium]
This is a pre-existing issue, but does this mask drop IFF_PROMISC and
IFF_ALLMULTI from the bond?

bond_ether_setup() in drivers/net/bonding/bond_main.c only carries IFF_SLAVE
and IFF_UP across ether_setup(), while dev->promiscuity and dev->allmulti
keep their non-zero values.

If promiscuous mode is enabled on an empty non-Ethernet bond and an Ethernet
device is then enslaved, later checks look only at the flags. For modes
without a primary, in bond_enslave():

	if (bond_dev->flags & IFF_PROMISC) {
		res = dev_set_promiscuity(slave_dev, 1);

For modes with a primary, in bond_hw_addr_swap():

	if (bond->dev->flags & IFF_PROMISC)
		dev_set_promiscuity(new_active->dev, 1);

Would the new slave then miss frames that promiscuous or allmulti users of
the bond still expect?

[Severity: Medium]
This isn't a bug introduced by this patch, but can a failed enslave leave a
bond down that was up before?

The err_undo_flags path of bond_enslave() in drivers/net/bonding/bond_main.c
closes the bond before calling bond_ether_setup():

	if (bond_dev->type != ARPHRD_ETHER) {
		dev_close(bond_dev);
		bond_ether_setup(bond_dev);
	}

dev_close() has already cleared IFF_UP when bond_ether_setup() saves the
flags, so IFF_UP is not restored, and the error path returns without
reopening the bond.

One trigger is enslaving an InfiniBand device to an up, empty Ethernet bond
in balance-rr mode. bond_setup_by_slave() changes the type and reopens the
bond, then the active-backup check fails with -EOPNOTSUPP and jumps to
err_undo_flags.

Should this path remember that the bond was up and reopen it?

>  
>  	ether_setup(bond_dev);
> -	bond_dev->flags |= IFF_MASTER | flags;
> +	WRITE_ONCE(bond_dev->flags, bond_dev->flags | IFF_MASTER | flags);

[Severity: Medium]
Can lockless readers still see a registered bond without IFF_MASTER here?

The changelog mentions this intermediate value, but it leaves the dev->flags
race reachable in bond_ether_setup() in drivers/net/bonding/bond_main.c.
Just before the annotated store, ether_setup() in net/ethernet/eth.c does a
plain store:

	dev->flags		= IFF_BROADCAST|IFF_MULTICAST;

Until the WRITE_ONCE() runs, netif_is_bond_master() returns false for the
bond, and a running bond also appears without IFF_UP.

bond_enslave() reaches this on a registered bond in two places:

  - when the first Ethernet slave converts a non-Ethernet bond back, without
    closing the bond first
  - in the err_undo_flags path, after a failed first enslave of a
    non-Ethernet device

Would it be possible to avoid publishing the intermediate value and store the
final flags once?

>  	bond_dev->priv_flags &= ~IFF_TX_SKB_SHARING;
>  }

[Severity: Low]
This is a pre-existing issue, but do the same lockless readers also race on
dev->priv_flags?

netif_is_bond_master() and netif_is_bond_slave() in
include/linux/netdevice.h annotate only the first of their two reads:

	return READ_ONCE(dev->flags) & IFF_SLAVE &&
	       dev->priv_flags & IFF_BONDING;

Bonding changes priv_flags on registered devices with plain
read-modify-writes under RTNL:

bond_enslave():
	slave_dev->priv_flags |= IFF_BONDING;

__bond_release_one():
	slave_dev->priv_flags &= ~IFF_BONDING;

bond_ether_setup():
	bond_dev->priv_flags &= ~IFF_TX_SKB_SHARING;

No harmful outcome was identified. IFF_BONDING is set before IFF_SLAVE, and
on release it is cleared only after IFF_SLAVE is cleared and
synchronize_rcu() has run.

priv_flags is a bit-field (unsigned long priv_flags:32), so READ_ONCE() and
WRITE_ONCE() cannot be applied to it directly. Is this something to address
in a separate patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227145811.1464203-1-manbing3%40gmail.com
