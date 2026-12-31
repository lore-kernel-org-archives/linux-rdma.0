Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758498;
	b=OctM1ZUM3CX10TFhvBsiPPZRUvc/SZDWhBhtA0o3CvhPvdq6C6SWf8xtUej+8QHIfuIf
	 FnuRMw9oEuEDEOQSSESMW67dqMhc/RSrVSJz5koeqMgwcxqVJB0cIb+LPneRQ2lMyIec0
	 2qFtKpSn5Sgvm6IYSXars6SUrP51K33UqZFRGjrEbu3kyc/IKf7PDmk7TUYQCoQNmmvMn
	 GvXHPRLcTvzpuYzhq6pmtheuVKtwelF+gx1q1MUCDBx2wOayws/tbZ/eb2OAr8Kf/iWiE
	 zUZbJrGEbFp7Y/Kwj732CKDOAmeOTlKToTox/PMkRBw+Yo/gpDJCYun3ai7PjvBeptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFVsfTpdwGp7q7MrQbhyq59QOSYw0wk7N5IpHkND8jY=;
	b=h70XDYHMlZ+GTxKl6Ze/SImMN9ceHa7rhv2XvTag6RsleAkJTuSpq+l9RJj1M1xqWd4u
	 HFNw2f/Uh83sBg4+O+M1T3rSKmv876B81wVe7rxw92nUzvyjt1bOQQPcw7qiXbbSpSEFZ
	 YdOLnvuNpCoEZk9ZKFqb/Hy3k2xFT29uWdMJwkXuF/w6t3a12opXItvj3ZJrYssNYtohb
	 PAMT3w9u1Ny1M0GpvLcEf6KearUoe8S1cuRLFHsDCB4klAPBy0S2tgrqWWqAefCMoHwFu
	 P+9VbGdCurv1L1MZRQwVjSBvqOKezq8z9qjfa5JzadquNvvotXboHgLmGpDNf3n8Z0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBYyvANd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0D0606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 23:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBYyvANd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D121F000C4;
	Thu, 31 Dec 2026 23:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798758497;
	bh=CFVsfTpdwGp7q7MrQbhyq59QOSYw0wk7N5IpHkND8jY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cBYyvANdq1nuDD+f6rG4UVFLL4gkNy7BcRQTDw9kDNI+qSTN2iZNYRwrY8JWRzhpF
	 2Y2GDpN6thzozzQZydeE4eIS9K9zrcqFlP5x8XW4h9wTR51SX+rRKPPeaxUckX32em
	 Mb641R8GJVxkaAMgbvu64XZyL60xCXWTKoY6Vjpt2qGlBMr/jvqYOjt08alyydKPz+
	 NijBijK93rRnZ7SXAeZ1wmBHs0M0kEJwEZ5R+qWNSnIsnJ0Jhl1Ds0ZQz1gtOkCmFX
	 gM7SPRxcVKqBMTzcYF5L9O//L2qLOPdS8iGjEB89ktQkfAXAbq2VQIJHtWR+ZhbOx5
	 OGkkiEzGcCYPA==
Message-ID: <sashiko-outbox-294299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: Do not flush the QPs when the
 netdev is only set down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231225740.64644-1-evanfengff@gmail.com>
References: <20261231225740.64644-1-evanfengff@gmail.com>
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
Date: Thu, 31 Dec 2026 23:08:17 +0000

> From: Yifan Feng <yifan.feng@bytedance.com>
>=20
> Since commit 19881618ffa4 ("RDMA/rxe: Hold netdev reference for
> transmit skbs") rxe_notify() moves every QP of the device to the error
> state on NETDEV_GOING_DOWN.  That event is also sent for a plain
> "ip link set veth1 down", and nothing takes the QPs out of the error
> state when the netdev comes up again.  One of them is the GSI QP of
> the MAD layer, so the RDMA CM can no longer use the device:
>=20
>   # ip link set veth1 down; ip link set veth1 up
>   # rdma res show qp link rxe1
>   link rxe1/1 lqpn 1 type GSI state ERR sq-psn 0 comm [ib_core]
>=20
> rping to and from this host then gets no answer until the rxe device
> is deleted and added again.
>=20
> The flush is there to start draining the QPs before the netdev
> disappears.  Do it only when the netdev is closed as part of its
> unregistration, which sets dev->dismantle.
>=20
> Fixes: 19881618ffa4 ("RDMA/rxe: Hold netdev reference for transmit skbs")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231225740.6464=
4-1-evanfengff@gmail.com?part=3D1
