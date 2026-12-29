Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542487;
	b=pLo6WUU3J+8I/M+td4scIKpBhdxLZuc5YrAnXBmcLTC0y22NXe+dFY+0Z6LPV39O/oiw
	 +h+4zGvKcaGgbxZwOHanOZs4kdjQ7xpgnzS8wfJ/QCWhb5K54m/CQuft0fIX47rzYov7Q
	 3CSklANtSA8gKgsm0vPLod1zP1LOqEAxouKNLpY64V2Skgf+ArZG/JQJQIwEFb9W/I32+
	 jNqBEg1UO+0Qvhzm/gXAL6WLzJItcryxj+De855aGSVts+83OOWa7o4uEcIRKMnpda9X0
	 LTpIFfH3byBvgcswP1iVo2j9wh1e5cmr7XfkEGOE2rMgVaZG/Ba0wui0OtmK7EK38fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U/xmGelDIZ/uEpYvEouIHx76TVVbaJ0nwQhu1d5Nkjs=;
	b=snF24pcSqXQBP14QlkGjFwy+ePFmIoK4xnqPYWQzLaN1enNjKDi0NAX6/LiRg4qDHW3Z
	 ckacwjhcLIM/AyO+YoL9+3r/aesqz7ORuYD+sK/ogJvFnZ+iaufc5Dv5oMRjPlorWX/ef
	 pzo2F+aHs3IqTl1UTSch4wDZlb0U52pcFmY1QfHsRYWixeXDEiGpIuyACL4OcLZMWB7Ue
	 EvKh291q62HcbzTpAQ3Wc9VvEir3GNQm5tNcyga9/zrMEtN1GThUvFboXpKIefiDSyCUt
	 iiflVZKCo4cyAYZDz+qbgOuZfruqkI5zNPhlpZxk2s197Wt55DsMTzQa9b/9LmKkJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1MM+lJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DC6606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1MM+lJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CD21F000D9;
	Tue, 29 Dec 2026 11:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798542486;
	bh=U/xmGelDIZ/uEpYvEouIHx76TVVbaJ0nwQhu1d5Nkjs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qb1MM+lJgM7AzTsHdfsReoFl/A42i3q9gCKiGMz6DSm536kJHpK1LRHiT8u/OoAJX
	 WulPd0S+iZFvJ96zLJevRq1srCbLD4Qfw90DqD5PR3PRLQcoR2MIxWm1gJosQLykhx
	 A4MT54fBiiRoZ7Egyi7a/yL8dfWLeATpr+oJKXnxLV5iGdBbLEG9CCR0batWDgvl8h
	 KKdLydiBImvDkEWtrKcgfA2onhnMRxNCiW+93EulyeIXfxUtY56G2yEBT6vWgdZFjX
	 XOyqwbxNTg3zQPgp8/2zrtT8Pa9FuKtvDuYgMoXRN2NpjugO+L4Xy+308vt/xJ3FRG
	 3tYmKrhXco16g==
Message-ID: <sashiko-outbox-291398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before
 dev_mc_add/del
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Lin" <1328216639@qq.com>, linux-rdma@vger.kernel.org
In-Reply-To: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:08:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: rxe_newlink() races with NETDEV_PRE_TYPE_CHANGE and
  addr_len check
--

commit c1dcd25f3e3fe1749cd97514351c5d4429c0ec7e
Author: Haoxiang Lin <1328216639@qq.com>

RDMA/rxe: check ndev->addr_len before dev_mc_add/del

This commit sizes and zero-initializes ll_addr to MAX_ADDR_LEN in
rxe_mcast_add() and rxe_mcast_del(), checks that ndev->addr_len equals
ETH_ALEN before calling dev_mc_add() or dev_mc_del(), and rejects
NETDEV_PRE_TYPE_CHANGE in rxe_notify().

[ ... ]

> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/=
rxe/rxe_net.c
> index 9265e9b29249e..b4137b8b7df12 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -771,6 +771,7 @@ static int rxe_notify(struct notifier_block *not_blk,
>  {
>  	struct net_device *ndev =3D netdev_notifier_info_to_dev(arg);
>  	struct rxe_dev *rxe =3D rxe_get_dev_from_net(ndev);
> +	int ret =3D NOTIFY_OK;
> =20
>  	if (!rxe)
>  		return NOTIFY_OK;
> @@ -785,6 +786,10 @@ static int rxe_notify(struct notifier_block *not_blk,
>  		ib_unregister_device_queued(&rxe->ib_dev);
>  		rxe_net_del(&rxe->ib_dev);
>  		break;
> +	case NETDEV_PRE_TYPE_CHANGE:
> +		/* Refuse underlying device to change its type/addr_len. */
> +		ret =3D NOTIFY_BAD;
> +		break;
>  	case NETDEV_CHANGEMTU:
>  		rxe_dbg_dev(rxe, "%s changed mtu to %d\n", ndev->name, ndev->mtu);
>  		rxe_set_mtu(rxe, ndev->mtu);
> @@ -805,7 +810,7 @@ static int rxe_notify(struct notifier_block *not_blk,
>  	}
> =20
>  	ib_device_put(&rxe->ib_dev);
> -	return NOTIFY_OK;
> +	return ret;
>  }
> =20
>  static struct notifier_block rxe_net_notifier =3D {

[Severity: Medium]
Can rxe_newlink() race with NETDEV_PRE_TYPE_CHANGE and let ndev->addr_len
change while an rxe device is bound?

nldev_newlink() calls rxe_newlink() without rtnl_lock(), and
rxe_get_dev_from_net() returns NULL until ib_register_device() sets the
device refcount in enable_device_and_get().  During that window,
rxe_notify() returns NOTIFY_OK for NETDEV_PRE_TYPE_CHANGE:

CPU0                                CPU1
----                                ----
                                    rxe_newlink() -> rxe_register_device()
                                      ib_device_set_netdev(..., ndev, 1)
                                      ib_register_device()
                                        /* refcount still 0 */
bond_enslave() /* rtnl_lock */
  call_netdevice_notifiers(
    NETDEV_PRE_TYPE_CHANGE)
    rxe_notify() -> NOTIFY_OK
  dev_mc_flush(ndev)
  bond_setup_by_slave()
    dev_close(ndev) /* sleeps */
                                        enable_device_and_get()
                                    rxe_mcast_add()
                                      READ_ONCE(ndev->addr_len) =3D=3D 6
                                      dev_mc_add(ndev, ll_addr)
    ndev->addr_len =3D slave->addr_len  <-- addr_len grows (e.g. 16 or 20)

Because __hw_addr_create() allocates ha with kmalloc() and only copies
6 bytes into ha->addr, increasing ndev->addr_len afterward exposes
uninitialized slab bytes via /proc/net/dev_mcast and RTM_GETMULTICAST.

Later rxe_mcast_del() calls then see addr_len !=3D ETH_ALEN and return
-EOPNOTSUPP without calling dev_mc_del(), leaking the multicast entry (the
same leak happens if addr_len changes between READ_ONCE() and dev_mc_add()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_13872C527AB=
C63B2FD0DD9DE949EC7C7240A@qq.com?part=3D1
