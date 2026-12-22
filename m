Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897920;
	b=XFKDiBkqJBWpwuOAl5SyTUGW1uZCt4j2Kq8lNqKeFXizYSflGrrbVsZ4cJ8Qy0yrv5j+
	 HwzRQeD5rtHDRW+998YPFzuW5RZ/v8i5FF421zYLPTR+uUjLf57dieYDAWsiIPtK7D2fZ
	 JNvkN6cSfE9HFv75CkUDax0z6J315+MZJa7hT0TU4pa0ioQxJtRy0Rjxd6npyBquJP8to
	 M7hZbw9DUPcKBK/p9OqmwC1Dp/v7jxVpguete4vkJ7hiJbRyfOjU2hoEAClvvtQWy7Fg1
	 43mikVhkH6S6zFLtAo1rHLRu2JDPE98z7nmWEV0FzDT0mB/wkGy/WKrcJgPsZTp2KFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CqZdHv5/aZzqakebhlIlGpYllGvtnsHKwSUJg691+jU=;
	b=Qd9Ncm5yaUOvVCzlIn7QlP+1Rw7bYRqTyPvgDbeco36Ts1+LrKacFNMF6QAHP/f4/uza
	 gixXaiXMzAc+VLcO2MshrP6Jv08jzZ4V0OIarJdO7mz7Rmez2YS3nRjnMPOHMlyRIjBb/
	 PsKZQNGEcIciz9aPWHbRoROm7MaqhkBe5zYEbFUSj8f2FXtTVftZtxl+7MjqggvGXBjQ1
	 CUlwSmgqiOUV9DeTEhLCca890g1QzdkQyqcFHmljE/jZJivNfls81qiApS/lNHyQ6/k/K
	 Cf3YFweAgOT/52ykcTAX4XvuhWE9qNCiOOGPjS6cbfY29zEEUa36517QMmRU6adM5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4R8yGoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7055F606A333
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 00:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4R8yGoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA6D1F000D9;
	Tue, 22 Dec 2026 00:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897920;
	bh=CqZdHv5/aZzqakebhlIlGpYllGvtnsHKwSUJg691+jU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4R8yGoj9PmgonXp7J9Drlks3VZR9QOBhkl7nnUG8KBKJ8JQhOIDtLBjLBmTzfsx6
	 p0JHdKRYFclk5rVDxCcwJms3A5bbgi6k6huxtpVBJSjmMpOh+pI9IV9SuaE9qH4IHL
	 uOSUsMMel7TnPoVYg+zfp5zOX0R+wDkteztYXt1cUTc7lXb6Ytv8AcZyLMUNqBXfHU
	 ahFKp5Kceb/hA8oGPtR9Spo8paJ4Rg5FgOC0bQdfmWjcitsZefarqGJjmPuL8inXzS
	 QktdJS9XkNtkCWgfEgPwuFagTRaknFo0yYvGlGwmtEcCTDnOB5HY4WBUAx7lwUCRVk
	 wus6GAiekBqUg==
Message-ID: <sashiko-outbox-283509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Fix unbalanced fmsg binary nest on dump
 create error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221235657.1021300-1-bailuyao1997@gmail.com>
References: <20261221235657.1021300-1-bailuyao1997@gmail.com>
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
Date: Tue, 22 Dec 2026 00:05:19 +0000

> mlx5e_health_rsc_fmsg_dump() starts a binary pair nest with
> devlink_fmsg_binary_pair_nest_start() and then creates the resource
> dump command. If mlx5_rsc_dump_cmd_create() fails, with -EOPNOTSUPP
> when the resource dump menu of the firmware does not list the requested
> segment type or with -ENOMEM, the code jumps to free_page and skips
> devlink_fmsg_binary_pair_nest_end().
>=20
> fmsg->putting_binary then stays set. Since commit d17f98bf7cc9
> ("net/mlx5: devlink health: use retained error fmsg API") the callers
> ignore the return value and keep writing to the fmsg (before it they
> returned the error and the dump was abandoned), so the next nest start
> or end records -EINVAL in it and the whole dump of the tx or rx reporter
> fails: "devlink health dump show" returns -EINVAL, and no dump is stored
> when an error is reported. The other failures in this function do not do
> that. Without resource dump support it returns before the nest is
> [ ... ]
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: d17f98bf7cc9 ("net/mlx5: devlink health: use retained error fmsg A=
PI")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221235657.1021=
300-1-bailuyao1997@gmail.com?part=3D1
