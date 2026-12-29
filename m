Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537409;
	b=IX2kkjrhP6wUJTRLn1DGgLj8kTKzymwcrX06XEcxFm/A+H5dxI3v7XfDi9KNjkqCUhkS
	 yK/LlgTvJqcF1rXdK5U9DxvUFGg6/y+Li8nuKxQIVgMAFkkm12Qgf4fLTdwWw7VgLg88S
	 gERsztA3jYUowdgAv2iiIi0KyKJdmteckgD5/zLgLjaMX2P6PepRf3wxbYynAu50pETGZ
	 /xE/JNumanZY7RrZugmdNeyOo0HWrV09qiOTEo5cTljHXqD5vn3FdO31Qk2+DnBMuupOh
	 V3+lNd3dJe3EiAPGWtwVfuvaK4z6CRe3ceC+1T3WWW6rtWip+QZKDy7OS4Pp+AJ00XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4z2/AyrVgVqZgeSdW4kGe/KXiE9T5RuUvQJagHQSpVE=;
	b=KpLugCw417CraPPiif5kvYR7fZKWcKf8lTnP1nal/hrOPz5rvda3qLTvoc5xYPh09J92
	 WQ8mSfYjF1nh4w3ZRcgXg7x9cLAJnDMRuPtZp5UWPHDb+SAUDxZ+Vrh7XQWUTB4dRJL9e
	 wbNGoXa+g+tO4q6quzCq4M5/EMDKSGPAcif2uxW3f6g6+0i2LH1Z3PPUFaPyb/rpnGKIN
	 abyLRr1Tfuli9D1WisVfcMfOs2vOLp9Ybfpa3q1+LHKUQSjuNOVkEWuqgU/pTZyLd6uZc
	 Ewwx5J9HPuz6Ugyojr0d9Mqtt3rQHj1ZC3MjtJDdZveOcWL5m8+C/YDIrMLqLLZMaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1ny72tH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E383606A683
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1ny72tH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67681F000D9;
	Tue, 29 Dec 2026 09:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537409;
	bh=4z2/AyrVgVqZgeSdW4kGe/KXiE9T5RuUvQJagHQSpVE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=T1ny72tHwwcJkkD64OY/30njeOgiZTyzgu6F1xMUELs4ImMN8BtbvAvpoGRTqgZD0
	 GExJUTFVB/1v/oHynAhLVCxcmBOOQPod+5Yr7V0JUGTOyw7m5fr2YMUWFWeRzVRevw
	 pa27iBqpT0goM10eRK+sibj0qMll65+BezAayP+7yXJetKL3iLkIimENdYQdnAn9ok
	 5guhLc8/DxiEPsZEpzSFkl3aPs6nnuWXUzDs1TRD4PE+/qurE58L/hGVi7g1M6JT4c
	 Qy2KXHLUYBqeC7RmXH5FeBGl/QMxKKoXDPfWoEpDWCS4/fOdEG67o9tMsv+0u8Yo3Z
	 3byUbpq10uzUw==
Message-ID: <sashiko-outbox-291334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: check ndev->addr_len before
 dev_mc_add/del
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Lin" <1328216639@qq.com>, linux-rdma@vger.kernel.org
In-Reply-To: <tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com>
References: <tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com>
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
Date: Tue, 29 Dec 2026 09:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: TOCTOU race on ndev->addr_len in rxe_mcast_add()
  and rxe_mcast_del()
--

commit 41b93f0ccb01859f3e6961ec23a4a912e67a14b7
Author: Haoxiang Lin <1328216639@qq.com>

RDMA/rxe: check ndev->addr_len before dev_mc_add/del

This commit adds an ndev->addr_len !=3D ETH_ALEN check in rxe_mcast_add() a=
nd
rxe_mcast_del() before calling dev_mc_add() or dev_mc_del().

> diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/s=
w/rxe/rxe_mcast.c
> index 5ca9211ab33bc..753c8e97cfbab 100644
> --- a/drivers/infiniband/sw/rxe/rxe_mcast.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
> @@ -38,6 +38,11 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib=
_gid *mgid)
>  	if (!ndev)
>  		return -ENODEV;
> =20
> +	if (ndev->addr_len !=3D ETH_ALEN) {
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
> =20
>  	ret =3D dev_mc_add(ndev, ll_addr);
> @@ -63,6 +68,11 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib=
_gid *mgid)
>  	if (!ndev)
>  		return -ENODEV;
> =20
> +	if (ndev->addr_len !=3D ETH_ALEN) {
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
> =20
>  	ret =3D dev_mc_del(ndev, ll_addr);

[Severity: Medium]
Can ndev->addr_len change between these checks and dev_mc_add() or
dev_mc_del()?

rxe_notify() does not reject NETDEV_PRE_TYPE_CHANGE, so a bound net_device
such as a tun/tap interface can change ndev->addr_len under rtnl_lock()
without netif_addr_lock_bh().  Because dev_mc_add() and dev_mc_del() only
hold netif_addr_lock_bh() and re-read dev->addr_len, this races:

CPU0                              CPU1
rxe_mcast_add()
  ndev->addr_len =3D=3D ETH_ALEN
                                  __tun_chr_ioctl(TUNSETLINK)
                                    rtnl_lock()
                                    ndev->addr_len =3D 16
                                    rtnl_unlock()
  dev_mc_add(ndev, ll_addr)
    __hw_addr_add_ex(...)  <-- stack out-of-bounds read

If CPU1 increases ndev->addr_len before CPU0 enters __dev_mc_add() or
__dev_mc_del(), __hw_addr_create() and __hw_addr_lookup() read past the
6-byte ll_addr stack buffer and copy adjacent stack bytes into ndev->mc,
which are visible in /proc/net/dev_mcast.

If ndev->addr_len changes after rxe_mcast_add() succeeds, a later
rxe_mcast_del() also returns -EOPNOTSUPP and fails to remove the multicast
entry.  Holding rtnl_lock() across the ndev->addr_len check and
dev_mc_add() or dev_mc_del() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_0280C9528B2=
11E7B98027F8AB6B5A518F108@qq.com?part=3D1
