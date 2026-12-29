Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569210;
	b=ZDdLB2DU05YgoF3T0Qzk3/+wh1W0khBBCjs8LEsyZ0UbBonFUVADEF6F5p/dD1cNYW06
	 edHABIJbz2I74iuJWUYKhQwDpA8OVV9oMpf85V9hvqZQa81+T2nlmyW2+WA7q3z2L7QpK
	 hj3uAsyifX/nQbvtzaMKUK33FwDVzRhwqZtzpPZD0E9iKMiN81/GS9Ahda6bksHkt7Ht0
	 HweaH5KFWTVPu5dGAigPNFTVmQPENrEtYtniMLPux9YU3kfDDqfXgS6qxXtDnOMVKKQJw
	 dIqAJuQPRUcGawCh7x8FUL8lykfE4d8BLi6v0zKu/PK4WpnGq/IMyU/p25o6lr4AXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x2RBlI6bg5gRy6WR9RwVXDFdkEu/LTFQ63SEDHBvjI8=;
	b=mxwDlTICMXrhw154z7+DMby5UlN1iccsI/TRQu96dBoVfjqrZyPSDRh0KiSjo0qwg3cB
	 WACwwB/bf16PERCewK0XQo1daseEi9QyFJTYXyHBrvlvVj3A+J0DLuCM4eoYuts7HUXoK
	 0Iwv1aEXMwuMrJFWJOohiOwfvWa2dxn5fAXD+Fz1wtFensWKz/LDJNuJUUMdoZvYBqyId
	 SKkJKyNq6IZmSdn+kW6SdRqlCp007OhU9/dCGGWo8zmSfRlKLXG2QYmO0Uv/ISImwQnWr
	 GdJV8YYHHrg5leDlpPX2QStT5vVZnklpPZqc9o7trDudR6srTCg8drTiH4Kd9YmmeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="S/G4vTWi";
	arc=none smtp.remote-ip=95.215.58.108
Received: from out-108.mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02F8606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 18:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S/G4vTWi
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7xyC8xGyEWWdxXMORXqNNO/3DxfmbhExJig2XyneSvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798569207; v=1; x=1799174007;
 b=S/G4vTWiqUxK4AsjXkIt5QFwl2gqRxj199lVNMOUnBbbUkhhAeZ+d95sOzIDud/RyxsUXsvT
 Q7i78lFS//XfOGM4Geb9uoB2CuXDUdR9Dk/CuoNqA+JzQQ3z5atigtD7kKPnlxXBWo0qd/1Olt+
 rjq8vLss1KF9wdoBRKfeI1A4=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 06414ac9ddf75b84;
	Tue, 29 Dec 2026 18:33:27 +0000
X-Mizu-Trace-ID: 06414ac9ddf75b84
X-Migadu-Flow: FLOW_OUT
Message-ID: <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev>
Date: Tue, 29 Dec 2026 10:33:24 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before
 dev_mc_add/del
To: Haoxiang Lin <1328216639@qq.com>, linux-rdma@vger.kernel.org,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Shirong Qu <qc_n3ep@outlook.com>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/29 2:53, Haoxiang Lin 写道:
> rxe_mcast_add() and rxe_mcast_del() allocate a 6-byte stack buffer
> ll_addr[ETH_ALEN], populate it with ipv6_eth_mc_map(), and pass it to
> dev_mc_add() or dev_mc_del().
>
> However, dev_mc_add() and dev_mc_del() read ndev->addr_len bytes from
> the supplied address buffer. When an rxe device is bound to a non-Ethernet

Normally, an RXE device is built on top of an Ethernet device, such as a 
physical NIC, TUN/TAP, netkit, bonding, or veth device.

However, in this commit log, you mentioned that an RXE device can be 
bound to a non-Ethernet device.

Could you share a concrete example of such a configuration? It would be 
helpful if you could provide:

1. The name and type of the non-Ethernet device.
2. How to bind an RXE device to it (including the relevant commands or 
configuration steps).
3. A typical use case or scenario where this configuration would be useful.

A practical example would help us better understand the intended use and 
the motivation behind this support.

Thanks a lot.

Yanjun Zhu

> net_device whose hardware address length exceeds ETH_ALEN (for example
> ip6tnl0 with addr_len == 16), dev_mc_add() and dev_mc_del() read past the
> end of ll_addr on the kernel stack and copy those bytes into the device's
> multicast list.
>
> Fix this without taking global rtnl_lock():
> - Size ll_addr to MAX_ADDR_LEN and zero-initialize it (matching
>    igmp6_group_added()), so dev_mc_add()/dev_mc_del() can never read
>    uninitialized or out-of-bounds stack bytes.
> - Check READ_ONCE(ndev->addr_len) != ETH_ALEN before calling
>    ipv6_eth_mc_map() and dev_mc_add()/dev_mc_del(), returning -EOPNOTSUPP.
> - Refuse NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound net_device
>    (such as tun/tap via TUNSETLINK) cannot change its link type and
>    addr_len while attached to an rxe device.
>
> This issue was found via manual code inspection assisted by AI/LLM
> analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
> attaching a multicast group on an rxe device bound to ip6tnl0 and
> observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.
>
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Haoxiang Lin <1328216639@qq.com>
> ---
> Changes in v3:
> - Drop rtnl_lock() from rxe_mcast_add()/rxe_mcast_del() to avoid global
>    rtnl_mutex contention from ib_uverbs_attach_mcast() (Sashiko AI review).
> - Use zero-initialized ll_addr[MAX_ADDR_LEN] = {} alongside
>    READ_ONCE(ndev->addr_len) != ETH_ALEN, keeping NETDEV_PRE_TYPE_CHANGE
>    rejection in rxe_notify().
> - Link to v2: https://lore.kernel.org/linux-rdma/tencent_47230F33FF6FCDF6AA54307E21996B91C805@qq.com/
>
> Changes in v2:
> - Reject NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound netdev cannot
>    change addr_len after rxe_mcast_add() succeeds.
> - Link to v1: https://lore.kernel.org/linux-rdma/tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com/
>
> Note: AI assistance was used during problem analysis and draft preparation;
> all code changes and commit text were reviewed by the authors.
>
>   drivers/infiniband/sw/rxe/rxe_mcast.c | 14 ++++++++++++--
>   drivers/infiniband/sw/rxe/rxe_net.c   |  7 ++++++-
>   2 files changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
> --- a/drivers/infiniband/sw/rxe/rxe_mcast.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
> @@ -30,7 +30,7 @@
>    */
>   static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
>   {
> -	unsigned char ll_addr[ETH_ALEN];
> +	unsigned char ll_addr[MAX_ADDR_LEN] = {};
>   	struct net_device *ndev;
>   	int ret;
>   
> @@ -38,6 +38,11 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
>   	if (!ndev)
>   		return -ENODEV;
>   
> +	if (READ_ONCE(ndev->addr_len) != ETH_ALEN) {
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>   	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
>   
>   	ret = dev_mc_add(ndev, ll_addr);
> @@ -55,7 +60,7 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
>    */
>   static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
>   {
> -	unsigned char ll_addr[ETH_ALEN];
> +	unsigned char ll_addr[MAX_ADDR_LEN] = {};
>   	struct net_device *ndev;
>   	int ret;
>   
> @@ -63,6 +68,11 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
>   	if (!ndev)
>   		return -ENODEV;
>   
> +	if (READ_ONCE(ndev->addr_len) != ETH_ALEN) {
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>   	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
>   
>   	ret = dev_mc_del(ndev, ll_addr);
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -771,6 +771,7 @@ static int rxe_notify(struct notifier_block *not_blk,
>   {
>   	struct net_device *ndev = netdev_notifier_info_to_dev(arg);
>   	struct rxe_dev *rxe = rxe_get_dev_from_net(ndev);
> +	int ret = NOTIFY_OK;
>   
>   	if (!rxe)
>   		return NOTIFY_OK;
> @@ -785,7 +786,11 @@ static int rxe_notify(struct notifier_block *not_blk,
>   		ib_unregister_device_queued(&rxe->ib_dev);
>   		rxe_net_del(&rxe->ib_dev);
>   		break;
> +	case NETDEV_PRE_TYPE_CHANGE:
> +		/* Refuse underlying device to change its type/addr_len. */
> +		ret = NOTIFY_BAD;
> +		break;
>   	case NETDEV_CHANGEMTU:
>   		rxe_dbg_dev(rxe, "%s changed mtu to %d\n", ndev->name, ndev->mtu);
>   		rxe_set_mtu(rxe, ndev->mtu);
>   		break;
> @@ -805,7 +810,7 @@ static int rxe_notify(struct notifier_block *not_blk,
>   	}
>   
>   	ib_device_put(&rxe->ib_dev);
> -	return NOTIFY_OK;
> +	return ret;
>   }
>   
>   static struct notifier_block rxe_net_notifier = {

-- 
Best Regards,
Yanjun.Zhu

