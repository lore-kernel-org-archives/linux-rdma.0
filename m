Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435195;
	b=S8hnOO3NSqWl8WEMMvDZsv55fSc8QEKHSShO9HnTdZBLOn2cmYzU4wvF/R/ch2DoMCfA
	 YmM6Cd3lQs6EhcwsB8VUA2Vygd6gENLDWNqMLfqT/NhvUTAtFtTfNKzBe2pcI1NPgfYGm
	 drUvR39mfEBn6phdeVCL+IRKhUiQPmuH364Dn0ow/WxwaoywrTFVhYRWe1Ed0CKzlCiWU
	 P2ywAPId5YocALnLIq2F8Gr4PuCvlwML9KhNTarCxYJbd1oMplHKs8Ez/m8RslpkZ0ox/
	 hGOoI1gGFFWMT7W5El7QiOtAJDpylzz+DIeZcI0o/2XF572BZBZfVUT3PQwnYhSEPjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435195;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N0Q68X58X/EBhmsaIPWfUHQvkvXZxZf97tNf8IGlYLg=;
	b=ZQjDG1Wd5UQSuJga16aKVkFipaCxR+IxEdCy0IebTjdHrMtYLVLDHEOsZct0tY9F1G8k
	 0uGgmEoXm6o6pkPIJu7g/eJHqfIxEUZR4CWIR9MxxrBHStbDHFtPPc6NLA1o132L/yjtR
	 u2kAwEheMn33yaugFnPz5jCwHkxJD4J7r5M8wUpC8AY+PnL2/4ETUfirlj+VYW+YW7GR6
	 +rmkseapGI0aZZEmpMo555RGCVtjH4fFW9dgawVBhByNHGjSC3yl8wlOY7a8of9mnTM7W
	 V65+p9BIHgF2FZ4sXnfpVCXsuO9OvckvDvRRFJ7cOVZoAjYDMNsHc1igSvhCbky6Exw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YncyIglE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC48606A31D;
	Wed, 16 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YncyIglE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E6F1F01567;
	Wed, 16 Dec 2026 15:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435195;
	bh=N0Q68X58X/EBhmsaIPWfUHQvkvXZxZf97tNf8IGlYLg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YncyIglEePQ244PVHywKHSdChCwQ2Ad9ebu55tZsOYhxHZTGO6EBD1M+jubTyliLg
	 rhiDRR4TJqkR1tvcRkr0HA0Qb8zcKKtQeGQDucA+17fcZdCeZ2RSVw0so3olmvERol
	 qxS6dGh23C8IkY/ichXjmZrs1zFuWEDy9wU+R85IVm+4bU4AzMz/9u1sObli/K/1An
	 ckw2cqI9WBQlbXxuQNzxmqJq2mn9k8RSlMjS5HSOe+xk6TX3+kQ5s47raFpGKJ/zoX
	 MLRXfua9bu2hm987m0yNBaEp+9KzBYi/VISBldB+CYm19n+WcOBcX6PqY6o1LR6F6t
	 ODW6S59TWrtMA==
Subject: Re: [PATCH net] net: annotate data-races around dev->flags
From: netdev-bot+sashiko@kernel.org
To: manbing3@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, jgg@ziepe.ca,
 leon@kernel.org, matanb@mellanox.com, dledford@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Date: Wed, 16 Dec 2026 15:33:14 +0000
Message-ID: <179743519427.3136.2634335705668958258@kernel.org>
In-Reply-To: <20261215152734.1478335-1-manbing3@gmail.com>
References: <20261215152734.1478335-1-manbing3@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete on the reader side.
- [Medium] The commit message says it converts 'the remaining plain
  stores in netif_set_up() and __dev_change_flags()'.
- [Low] net: commit message misstates dev->flags locking and cites
  __dev_set_allmulti()

--

net: annotate data-races around dev->flags

This patch changes the plain stores to dev->flags in netif_set_up() and
__dev_change_flags() to WRITE_ONCE(), and adds READ_ONCE() to
netif_is_bond_master(). It addresses a KCSAN report where the RoCE GID
workqueue reads dev->flags under rcu_read_lock() only, while __dev_open()
updates it under RTNL.

Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 6c0c38d8884a4..1847dbf3a7871 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5626,7 +5626,8 @@ static inline bool netif_is_macvlan_port(const struct net_device *dev)
>  
>  static inline bool netif_is_bond_master(const struct net_device *dev)
>  {
> -	return dev->flags & IFF_MASTER && dev->priv_flags & IFF_BONDING;
> +	return READ_ONCE(dev->flags) & IFF_MASTER &&
> +	       dev->priv_flags & IFF_BONDING;
>  }
>  
>  static inline bool netif_is_bond_slave(const struct net_device *dev)

[Severity: High]
Should netif_is_bond_slave() get the same READ_ONCE()? It still does a
plain load of the same word:

static inline bool netif_is_bond_slave(const struct net_device *dev)
{
	return dev->flags & IFF_SLAVE && dev->priv_flags & IFF_BONDING;
}

The RoCE GID work handler from the syzbot trace calls it without RTNL. On
NETDEV_UP, NETDEV_REGISTER or NETDEV_CHANGEADDR, netdevice_event() queues
work that uses is_ndev_for_default_gid_filter() as the filter:

netdevice_event_work_handler()
  ib_enum_all_roce_netdevs()
    ib_enum_roce_netdev()
      is_ndev_for_default_gid_filter()
        netif_is_bond_slave(rdma_ndev)

drivers/infiniband/core/roce_gid_mgmt.c:is_ndev_for_default_gid_filter() {
    ...
	res = ((cookie_ndev == rdma_ndev && !netif_is_bond_slave(rdma_ndev)) ||
	       (netif_is_bond_master(cookie_ndev) &&
		rdma_is_upper_dev_rcu(rdma_ndev, cookie_ndev)));
    ...
}

The filter runs under rcu_read_lock() only, and because of the
short-circuit, rdma_ndev is the device that raised the event. If that
device is brought up or down again, or has its flags changed while the
work runs, __dev_change_flags() and netif_set_up() write the same 4-byte
word on another CPU.

Could KCSAN still report this pair, for example as "data-race in
__dev_open / is_ndev_for_default_gid_filter"?

There is also a plain read of IFF_UP under rcu_read_lock() in
cma_ib_id_from_event() in drivers/infiniband/core/cma.c:

	rcu_read_lock();
	if (*net_dev) {
		...
		if (((*net_dev)->flags & IFF_UP) == 0) {
			id_priv = ERR_PTR(-EHOSTUNREACH);
			goto err;
		}

That is the bit netif_set_up() now writes with WRITE_ONCE(). Should this
read be annotated as part of this change too?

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
The commit message says:

    Do the same for the remaining plain stores in netif_set_up() and
    __dev_change_flags(), and use READ_ONCE() in netif_is_bond_master().

That is true within net/core. The bonding driver, though, still updates
dev->flags at runtime under RTNL with plain read-modify-writes:

drivers/net/bonding/bond_main.c:bond_master_upper_dev_link() {
    ...
	slave->dev->flags |= IFF_SLAVE;
    ...
}

drivers/net/bonding/bond_main.c:bond_upper_dev_unlink() {
    ...
	slave->dev->flags &= ~IFF_SLAVE;
}

drivers/net/bonding/bond_main.c:bond_setup_by_slave() {
    ...
		bond_dev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
		bond_dev->flags |= (IFF_POINTOPOINT | IFF_NOARP);
    ...
}

drivers/net/bonding/bond_main.c:bond_ether_setup() {
    ...
	ether_setup(bond_dev);
	bond_dev->flags |= IFF_MASTER | flags;
    ...
}

Here ether_setup() first does a plain overwrite:

	dev->flags		= IFF_BROADCAST|IFF_MULTICAST;

Can these writers still race with the RoCE readers? In bond_enslave(),
dev_open(slave_dev) emits NETDEV_UP, which queues the roce_gid_mgmt work
with slave_dev as the cookie:

bond_enslave()
  dev_open(slave_dev)
    -> NETDEV_UP queues work (is_eth_port_of_netdev_filter,
       is_ndev_for_default_gid_filter)
  ...
  bond_master_upper_dev_link()
    slave->dev->flags |= IFF_SLAVE;

The queued work runs on gid_cache_wq without RTNL. It reads the same
slave_dev->flags word through netif_is_bond_master() (now READ_ONCE) and
netif_is_bond_slave() (plain).

KCSAN does not treat compound writes as atomic, even with
CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC. The original report already shows
a read-write access coming from the |= in netif_set_up().

Should the bonding writers also be converted to WRITE_ONCE()? If not,
could the commit message say that only the net/core stores are covered?

Separately, this isn't something introduced by this patch, but
bond_ether_setup() briefly clears IFF_MASTER on a live bond between
ether_setup() and the |=. The READ_ONCE() in netif_is_bond_master() does
not stop a lockless reader from seeing that intermediate state.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -9826,11 +9826,12 @@ int __dev_change_flags(struct net_device *dev, unsigned int flags,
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
>  
>  	/*
>  	 *	Load in the correct multicast list now the flags have changed.

[Severity: Low]
A few statements in the commit message don't match the current tree.
This patch is about documenting who may touch dev->flags without a
lock, so it would be good to get them right.

The log says:

    All writers of dev->flags are serialized by RTNL, but some readers
    do not hold it.

That does not seem to hold for ops-locked devices. When
netdev_need_ops_lock(dev) is true, netdev_work_proc() in
net/core/netdev_work.c takes netdev_lock_ops_compat(dev), which only
acquires dev->lock. It then calls netdev_work_run(), which reaches
__dev_set_promiscuity() through netif_rx_mode_run(). That path reads
and writes dev->flags without RTNL held.

This is also why __dev_change_flags() and netif_set_allmulti() assert
netdev_assert_locked_ops_compat() rather than ASSERT_RTNL(). The
writers are serialized by the instance lock: RTNL for devices without
the ops lock, dev->lock for the others. It is not RTNL in general.
Could the message describe the locking in terms of
netdev_lock_ops_compat() instead? Otherwise someone auditing the
remaining unannotated accesses may assume that holding RTNL is enough
to exclude every writer.

The log also says:

    __dev_set_promiscuity() and __dev_set_allmulti() already update
    dev->flags with WRITE_ONCE().

There is no __dev_set_allmulti() in the tree any more. The existing
WRITE_ONCE() is in netif_set_allmulti() in net/core/dev.c.

Finally, "the remaining plain stores in netif_set_up() and
__dev_change_flags()" overstates what is covered. As mentioned above,
the bonding driver still does plain read-modify-writes of dev->flags
on registered devices, in bond_master_upper_dev_link(),
bond_upper_dev_unlink(), bond_setup_by_slave() and
bond_ether_setup(). If those are intentionally left for a follow-up,
could the message say that only the net/core stores are converted
here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215152734.1478335-1-manbing3%40gmail.com
