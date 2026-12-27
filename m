Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331535;
	b=3B21s6xn9rsiDNf+AV5UpbDiq0FPXLiSXgMYnt3mdtgecJJ/pTk/fvdEYdAXlz2cWrnZ
	 o1fALRRrMyLgEpOTpr/ocYP3q12ORWDXAun9bxgczJw0dKNoxBJqM9SZh0dS3iY3hruBa
	 /ikPPeUPLDaIguvziSZ1W/9qHT5WvzcJo007mWyfm+n/ry9VmWRlJf2468K67lrde1G5r
	 RMatLHJ0mJnh0angruIomE2Ndlcx1Ly6GnB7lnaCC2foJJUgDQcWed2btCSgDZ9hM8xZr
	 grXh59+FwZazEeGIBpnIT9UUqGfGoisogjn5sKbwQL5E79YXbUijN+mMiQuBhiCjS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331535;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b+BA7v3d/gaKUjVVKZzn1hNFRaUapa/KusxWHQivyX4=;
	b=063O+qOZ+4WBCDNGtVE2I3L5xkQ5JQ7nyoC3/ILQXaJsx1O2+KbpMOu1QtSpCUA7PDQe
	 HzxzutX9Fy8zk5YwRewMSVp9Z/mi18L5swP1CatHfkv4E6NHv+a8ufj+2LAD/lNUBzWwm
	 im9AP1Gl7iLkKtmo4Kcg8ueDy/qL6LxOwAlqmIQv2HLcFnF8h9GhAoRmti1pUCORIJRbM
	 zjAcnYQCfVsIuY6WV5DQi8GvG7Z0adlRQbuB32bPDJ/9g5kQJDzewdl5SRNtdmY/L98TF
	 1bsF1eZBGdoPdwNHecfvwaoZW8tZwAFLRTNSkMTjVnMixxIc1ewIoBJ2QNmr8lqf8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYsrQArY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997C0606A31A;
	Sun, 27 Dec 2026 00:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYsrQArY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564C61F000D9;
	Sun, 27 Dec 2026 00:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798331535;
	bh=b+BA7v3d/gaKUjVVKZzn1hNFRaUapa/KusxWHQivyX4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fYsrQArY1evz48O27H0kztYvzTO/o4/imdRbgRjfYB/85MZb9VnFRHqkAMw6VZSXG
	 p0nnc/aH5FMrm58CEgxH5kcjQVTnq9L3z587wr99dHVlIANWD5i7BBD4mnvExpwHMn
	 qXzljpVjKZMH6BU8GCVMZYof82Kx6hvWPIq4w7cUlZGwaNZUSu2oJDg2FCassYXQZx
	 hNxOTYYjrE1Eh89OHy1ygdaw1joeqmw5fu+NDAefjsu27AjDJeBcl/dkStuMNVxUbB
	 5FTh8EF5pYaFQqS8xOxboQYnToDJdSrex5cSoDpwWO3BaXhHRSy2KbdcF8/rYQvK51
	 7rz8CFDSv8eQA==
Subject: Re: [PATCH net v3] net: annotate data-races around dev->flags
From: netdev-bot+sashiko@kernel.org
To: manbing3@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, linux-rdma@vger.kernel.org, jgg@ziepe.ca,
 leon@kernel.org, jv@jvosburgh.net, dledford@redhat.com,
 linux-kernel@vger.kernel.org,
 syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Date: Sun, 27 Dec 2026 00:32:13 +0000
Message-ID: <179833153389.179043.16609227279096761377@kernel.org>
In-Reply-To: <20261223001140.1940787-1-manbing3@gmail.com>
References: <20261223001140.1940787-1-manbing3@gmail.com>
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

- [Medium] After this patch, netif_is_bond_master() and
  netif_is_bond_slave() in include/linux/netdevice.h read dev->flags…

--

net: annotate data-races around dev->flags

This patch changes the remaining plain stores to dev->flags in net/core
(netif_set_up() and __dev_change_flags()) to WRITE_ONCE(). It also makes
netif_is_bond_master() and netif_is_bond_slave() read dev->flags with
READ_ONCE(). The goal is to fix a KCSAN report between __dev_open() and
the RoCE GID code in is_eth_port_of_netdev_filter().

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

[Severity: Medium]
These two helpers only test IFF_MASTER and IFF_SLAVE. The net/core
writers converted in this patch only change other bits, such as IFF_UP.
The only code that sets or clears IFF_MASTER and IFF_SLAVE is in the
bonding driver, and it still uses plain read-modify-writes:

drivers/net/bonding/bond_main.c:bond_master_upper_dev_link() {
    ...
	err = netdev_master_upper_dev_link(slave->dev, bond->dev, slave,
					   &lag_upper_info, extack);
	if (err)
		return err;

	slave->dev->flags |= IFF_SLAVE;
    ...
}

drivers/net/bonding/bond_main.c:bond_upper_dev_unlink() {
	netdev_upper_dev_unlink(slave->dev, bond->dev);
	slave->dev->flags &= ~IFF_SLAVE;
}

bond_setup_by_slave() and bond_setup() do the same for IFF_MASTER:

	bond_dev->flags |= IFF_MASTER | flags;
	bond_dev->flags |= IFF_MASTER;

The RoCE GID filters still call these helpers under rcu_read_lock()
only, for example in is_ndev_for_default_gid_filter():

	res = ((cookie_ndev == rdma_ndev && !netif_is_bond_slave(rdma_ndev)) ||
	       (netif_is_bond_master(cookie_ndev) &&
		rdma_is_upper_dev_rcu(rdma_ndev, cookie_ndev)));

is_eth_active_slave_of_bonding_rcu() and bond_preserves_gids() also call
netif_is_bond_master() this way.

KCSAN does not apply CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC to compound
accesses. Can a report like "data-race in bond_master_upper_dev_link /
is_ndev_for_default_gid_filter" still fire on the same field and with the
same RoCE readers? That race falls under the same Fixes: target
(238fdf48f2b5).

This pair seems the most likely to race. netdev_master_upper_dev_link()
emits NETDEV_CHANGEUPPER, which queues the RoCE
netdevice_event_work_handler. bond_master_upper_dev_link() then sets
IFF_SLAVE right away:

bond_enslave()
  bond_master_upper_dev_link()
    netdev_master_upper_dev_link()  -> NETDEV_CHANGEUPPER, RoCE work queued
    slave->dev->flags |= IFF_SLAVE  (RTNL only)

netdevice_event_work_handler()
  ib_enum_all_roce_netdevs()
    is_ndev_for_default_gid_filter()
      netif_is_bond_slave(rdma_ndev)  (rcu_read_lock() only)

The commit message says the bonding writers in
bond_master_upper_dev_link(), bond_upper_dev_unlink(),
bond_setup_by_slave() and bond_ether_setup() will be handled in a
separate patch. Nothing in this submission converts them yet. Would it
make sense to send the bonding conversion together with this patch, so
the READ_ONCE() readers are paired with marked writers for the bits they
actually test?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223001140.1940787-1-manbing3%40gmail.com
