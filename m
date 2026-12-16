Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464393;
	b=GXbEhTm2qraenaszRbH8ViLMZGmNGUiMq8sfB0BEPzRQSDubiYDk3qBsoM+dyDQD1nMN
	 fAAnutwJDiW0x6HvHbFuarPpABUz227998Ts9mAGoCcKekWU7VvMcrMl4ignoNLrn+mdY
	 hnA90xZIiR4a7QOk82YfChuhZYGTYHAv/W0NX1LviTQLFT6mhuKRx3wwuhjHa92go6934
	 x/iBvDPj/kEtd3mFBizGjz/79qTKx4Oj8I6U8ztxErsrWd2zqBldcOEsGFwNg+k7mvklr
	 C0qPrtfH03VHj0W8LiFQdIgY1uHbN0KK3e4iPkzvSSSZX/BnAdIi9/fiOsanfjaya/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FMkmhmp9Y9s0brZeKNxNP21h+8pffUTCzhgRhFMHPeA=;
	b=z0REkrdEPxufW3qy0KCdSuEydhG7BZHl57aZW1NuJsa4Bec6e+Zim9irwuGsdYlI+SIK
	 1o4wkec1DWylzMQHCGu0CuShY7bsNkl+TOq6Rzue+4YcKvqSHXX6lb6YG4ZXztMwM+DjK
	 HxEat3n/dkx/CP1wcwLYUvLD+nQScxFoUxMqvuusUQuUTpgTY49W+0GuXXh+hALF3kzud
	 RW/uGWKXm2qoQ/gx8bUh0JD116wSgasiqlRSfwbJlhSOlesW6XCWPJAEsL5W5JDJxhZP8
	 9qULcYpT55yFvRr3teodHHouzPCNzXB8k7gIDxmdAeBXeB65dMri02VTbSdYGHmDzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMsmoanS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0611606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 23:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMsmoanS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFF81F00936;
	Wed, 16 Dec 2026 23:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464392;
	bh=FMkmhmp9Y9s0brZeKNxNP21h+8pffUTCzhgRhFMHPeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TMsmoanSVlmgkBrImAZGkqXVyCN5tOghXdl1iFqhTjKCKt3UfkIW84hYwGKEAJ/92
	 n2J8FIUi8IeuVTDOWxFCUSCnCm5CvCdSmIsVVGIq+V49bVJsrrKNNzOpelpflIaNWN
	 qOXNcCzm5kwlLveVXr9ucN+0iOyScXdAGayEGX/UnFXjMZlwyU2l0pq8wHcQK+nTIk
	 zvkh/ytKbNeys0ZGUQRJuSdjI6SRuXdpI6tb6gCysFK8Gpad1LOQRO6sRYiCA7qjpL
	 5X7h2CQgl9922idq/pbwlTfL8VflUPUoOCft35RABsQu4deoC2yWP7FsXMaZoSe4v6
	 R18zF8b1ZGTKQ==
Message-ID: <sashiko-outbox-274182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: annotate data-races around dev->flags
Reply-To: sashiko-reviews@lists.linux.dev
To: Eren <manbing3@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216232740.1787637-1-manbing3@gmail.com>
References: <20261216232740.1787637-1-manbing3@gmail.com>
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
Date: Wed, 16 Dec 2026 23:39:50 +0000

> syzbot/KCSAN reported a data-race between __dev_open() and
> is_eth_port_of_netdev_filter():
>=20
>   BUG: KCSAN: data-race in __dev_open / is_eth_port_of_netdev_filter
>=20
>   read-write to 0xffff8881178020b0 of 4 bytes by task 3644 on cpu 0:
>    __dev_open+0x354/0x550
>    __dev_change_flags+0x1c8/0x490
>    rtnl_configure_link+0x171/0x2a0
>    rtnl_newlink_create+0x219/0x4a0
>    rtnl_newlink+0x1255/0x1510
>    ...
>=20
>   read to 0xffff8881178020b0 of 4 bytes by task 12 on cpu 1:
>    is_eth_port_of_netdev_filter+0x8c/0x1b0
> [ ... ]
>=20
> Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
> Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd74535df2e7569594384
> Signed-off-by: Eren <manbing3@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216232740.1787=
637-1-manbing3@gmail.com?part=3D1
