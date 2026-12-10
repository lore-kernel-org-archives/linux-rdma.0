Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937099;
	b=hjT+gT4T2DR5RQrN7cTnLWsWOjauMzrmjHvbunwBLQmWAK0RfBxs55SL6osLsnoHy7Bk
	 AuIV2MI76lJ9xjTmOsAwHvFbc8Yb4CeM8XQyhZ6MdDzrZXRMlPK08UbT1ypd1iSBYsw7D
	 Ha6d3CyHqEDaZzYKxHnKjCH+2RBHtcF+gMikajNf/iUEkirUWQnMBm5xn9rUNe51qoxgV
	 zCF/sW1AGnZSz08yYGwNYfDvyfEzZrqXYS+EiwLMk6zewrfU9qIVEL1FB4pdf9CgBVHzz
	 krSLGeGT1m314V0kdRU32YCh1R/3wTwgZHJfUPb2fuUBpG8OhpLSkqAXdDqu5K68jtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uUmMSgmHt23YWn06uQsQf+Z28QhP6KuBdafzCMraLzA=;
	b=30LP/FjjPYNRVpF6lkIbmr1sIaveNcib9cGW3RKjctER+W2JfGmBTNG+xyKH70SdPwAH
	 g2MH9WC27KI4R7i8V9H1QFv+KRKrMLhs80Q7DOzc9MsSjePZ5ogY783Vrn5w9HzB3EFZZ
	 msxc0vBfzqEnn6vs52cSW6ZDEKMR5DTKY4nNj8Oe2II4tM9UZEwiWS8ZdyJUC4Irlah77
	 ygGOHm6HEzW68rPzaJX21ZusbicWKucusUvCpTuJeE9Pbni0z7AQq7vKWsZWLiRM1Oc6k
	 lmpfutvdph76+XRNVaYQbCIaVor1UfZkORhTj90SrWdWDIj8zUnmlBgN5TG1HfAV2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNuIjHUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B818606A331
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 21:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNuIjHUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0619E1F00A04;
	Thu, 10 Dec 2026 21:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937099;
	bh=uUmMSgmHt23YWn06uQsQf+Z28QhP6KuBdafzCMraLzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNuIjHUCL8mSOKfh6Z3o/eRQPbLFid0Mf6pZfaCb7/4hYeIfDlFo3vpqhYdR0YV9z
	 rLM7FTBpbpysobPhjI2tnd9KmFik9sf9ShwIa1hnsA9eEtubk392xroM5pqcYLtKDG
	 gUK4VSxahGMGR/vGikRdjo4q0YFSKAQbEb9dmZyVeATkhqo4/KHsWgfs390h0tfoqi
	 rTbDv5FEuhP1MNkq0FqvBMQpjXe1izbf/LIw6iLCX/AfwEQz1sU2iISSQwOahfrj/I
	 Y4SAGZv0qjCu8sVoo8burkBGbSL5fSKytwwhLifOoJuMAiOtPwPeo+O366HdlehRfn
	 528fmwMVsLKDQ==
Message-ID: <sashiko-outbox-262073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP
 features on profile change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dimitri Daskalakis" <dimitri.daskalakis1@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
References: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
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
Date: Thu, 10 Dec 2026 21:11:38 +0000

> From: Dimitri Daskalakis <daskald@meta.com>
>=20
> Switching the eswitch between legacy and switchdev re-inits the
> registered uplink netdev, and mlx5e_nic_init() and
> mlx5e_build_rep_params() update its XDP features holding only RTNL.
> xdp_set_features_flag_locked() requires the instance lock, so lockdep
> warns whenever the features change across the switch.
>=20
> Take the instance lock inside RTNL, as mlx5e_attach_netdev() does right
> after profile init.
>=20
> This was verified on a host with a ConnectX-7 and lockdep enabled.
> With an XDP program attached, legacy -> switchdev -> legacy:
>   before: WARNING: ./include/net/netdev_lock.h:17 at xdp_set_features_fla=
g_locked+0x65/0x70
>   after:  no warnings
>=20
> Fixes: 8f7b00307bf1 ("net/mlx5e: Convert mlx5 netdevs to instance locking=
")
> Signed-off-by: Dimitri Daskalakis <daskald@meta.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210210429.3191=
091-1-dimitri.daskalakis1@gmail.com?part=3D1
