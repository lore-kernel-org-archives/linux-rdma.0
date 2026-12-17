Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543436;
	b=D+VlRx80+LzQO2cMFPyKloKztzh19SdxlY0MS9E6ekroJIRiBW1bHif9mEFgQ+c6WMiU
	 w6ZWweGc4BnwKlap9lCQ2Hquuq12Qj9wl8DPf80UJ8+3U9lMeCUbTlG8NhOwjkT3Rcmdd
	 YXksTJ+EaxY/BQ6gz32RskIvI6+cB83+UyWFtd1xUP81QUfVLxKAPUs8pUSJ9uHnxj3Op
	 dj5SfoRfYN4iovD6bhpKbLdQRHOm8RrShfYr5w1JyDV6lKQmJmlrPPz+qvFz8LM+TuEqd
	 soN8OdTvwMAJJFHVXZPWG+Yp0gqFN7eCAC5B+Z332ZuxVqwf4NGszqWm0l6gcQp+OyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Ro3EuMxOhX77tM7dYnx/kQ0g+CqF4khFkgXokzCFD0=;
	b=CG2Hb1AXNr7gJ2609GB//LWgyyVj7L566eMGmPZAqwrAbzP4ZoYjpoFUGD3aTc5krHT5
	 BylIeZETX1kl/PGMGAOQOC51PkQfn6Hf4bhHzm4C2lvtAjjetmMdiMDqeZRSllErn/d/V
	 6Bq8ajy8VDox1kMNyAdY5ojLXE1Ux8FH4OZSwMCCLlcQ/O+aIwtzF0XjLSWWOZHkLalVi
	 r1k3gWpq3IRhuHcCdJ+NwL4cO8LkNTuzAoFK2/NMyEK+kX8lSe0pJoQGyLjoGhn6kH8mD
	 YgPfzOE11MMF0CuGrrqOPxNa2b24qpNggBJfM4nQtDg3me1YwWP/2gvAObPCZDr5RHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n55roTSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7804D606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 21:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n55roTSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419E81F000D9;
	Thu, 17 Dec 2026 21:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543436;
	bh=1Ro3EuMxOhX77tM7dYnx/kQ0g+CqF4khFkgXokzCFD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n55roTSzdIKjjH4ex7rATBUZgLEF3FiGVq5N9SeojTZejelFs8UrHSrWvSewSQmcu
	 EuIxH4ZVu0i7g7/r8fBwRhBeilFoCY5lCLDWlNIKWsc9SUs/e8MUEqMq6WxJgdfeWv
	 fM4mRDk3pT4dd98To8jevYYC91T9EINA1D5h6uyEN55xya/vcNE1Avgl6GYhpBtySH
	 L2rDb19vTUAluCUMB1/mQrR6hgLEyG7TcU5fHa8biTJ04e22rG3cHsu1gqm/nVUEAc
	 pRlUDiWBDv77qvMFkzMr8+1VIdLiyCMPU6HnE9env5hpWIJ8dT4QDVoNstSFI+Tb72
	 VvqCJw7XiFlFA==
Message-ID: <sashiko-outbox-276269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217212006.1833772-1-acassen@corp.free.fr>
References: <20261217212006.1833772-1-acassen@corp.free.fr>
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
Date: Thu, 17 Dec 2026 21:37:15 +0000

> found while running non-regression tests for TC offload with IPsec
> packet offload. A TC ingress filter that redirects an IPsec decrypted
> packet in software passes it to xmit with the secpath of its RX SA.
> The TX data-path takes any secpath for a crypto offload request. It
> calls sa_entry->set_iv_op, which only a TX crypto offload SA has.
>=20
> xfrm sets XFRM_XMIT on each packet that the device must encrypt. Handle
> only these packets as crypto offload on TX. The driver then sends the
> redirected packet without IPsec offload.
>=20
> Reproduce with a 2 nodes setup:
> [node1]
>   ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
>       reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
>       0x000102030405060708090a0b0c0d0e0f10111213 128 \
> [ ... ]
>    tcf_classify+0x161/0x440
>    tc_run+0x95/0xf0
>=20
> Fixes: cb01008390bb ("net/mlx5: IPSec, Add support for ESN")
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217212006.1833=
772-1-acassen@corp.free.fr?part=3D1
