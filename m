Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023109;
	b=3RtFO4tR+zNtp82aEjI948a0KpuvCZuDD8y+UCA+kvBzlOczvK0TkSH05Lcb80m5xhol
	 nWvolLXU2OkQU12F+Qhe7JzNO5aM5XEyq/NPexYEhxn6aEX0Wkq8kDNGH4XOJK0qOFrr6
	 G2Fg4iI0Q1/UnkEJxt3alyCBTz/UCkw1QvFSndLm3UtKtl+hfren0tUlXKBHSQS6+dxg0
	 2IX5aXJftT+20iUQEAdzb/9ypdHX5IJyB8hGv9AP623to85Mnl29+pRuGgUWkwag+T1tk
	 ikgA/Dk44j0fAWN/iNpTR6Tk7yprlyQWRecN6+DQC6INSTXyShogiBq/bc/QuMP8XfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9Igf/RfrwtBtf0ityQ4UpVsfjC4awMGinQVbbJBjGqs=;
	b=jM+mXC9EhDhRiW1rMjrfpeQ9jvXOSRvEu8/gwft9PFRza0k5mUnXkZhctjXqYtTbi8Xx
	 EEZHZwtRnCxhyk2sk2thKSoj7HAw60IzE70BTRME/D/fJUvnabcxkUHWyxMxl4jaXc/do
	 Y8NgMp8IXQ7Ihhimado+D+yTMQLfZ/kO4niFTpGABmQgYq3b4dANZw4IIurZ9uqSQZZkX
	 b2gpOvME+j2zzUhKtfG2iQek0aPilh72ZtdnWOyMT5floiPlKvaHO6uEUu+1KsJGj1CBT
	 HL8fbKmNfDYGYFbxm5R54ujs/3dmn4xGsOCGbmG/gFseu0RETdAVIGZfXbJKLnp77eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUnva4Wo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF8B606A32F
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 07:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUnva4Wo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A07E1F00897;
	Mon, 30 Nov 2026 07:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796023109;
	bh=9Igf/RfrwtBtf0ityQ4UpVsfjC4awMGinQVbbJBjGqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUnva4WorbwFo4U5yVEqgbaNm7N5UEc78rQfmh+joKnQ+kzlYG4+24WM17CrYjRTs
	 nsy2S1bo9gotXkG5C1P7B53BAPkfyVTpU0j2F4SEdNlZGUXCCF4gunwqDtx7Gy0L0R
	 uffxGV8G7thowLNVfyJ7S7QZIoY9LDlVVxkWckYfnWFme7OZXd2fvysLMI55Os2d3Z
	 CJ4nNmDVl/pIXu1hWioDqiwBL40wFZ07SEjGZQh2h96qLYyMKC05S6Nt3hY8pGdqWI
	 V8J5uuu0iFlV5onNUykEdhaLGHppngVdFXZViUtj6dhDT/BMCK0qxH/X8BDatd7UtI
	 GpVwU0QlaYhXQ==
Message-ID: <sashiko-outbox-240577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/ocrdma: Free the local key when MR continuation
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130071131.2304978-1-fuwh1120@163.com>
References: <20261130071131.2304978-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:18:28 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> ocrdma_mbx_reg_mr() allocates a local key and stores it in
> hwmr->lkey. If ocrdma_mbx_reg_mr_cont() fails, this key is
> required to be released to prevent a resource leak.
>=20
> Fix it by calling ocrdma_mbx_dealloc_lkey on error path.
>=20
> Found it by a self-developed static analysis tool and
> compile-test passed.
>=20
> Fixes: fe2caefcdf58 ("RDMA/ocrdma: Add driver for Emulex OneConnect IBoE =
RDMA adapter")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130071131.2304=
978-1-fuwh1120@163.com?part=3D1
