Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729796;
	b=vsmht4yXu2z2J4E/JbaLxrbd5BKlzbIMBfyiU9rZgOY9xXg2e+9Jw2gU06Vho11xdu1e
	 DaWL1l2Lx9tTlsk+jL1DcXgrmrYDfkBI6GJaVase7KDoVbW7dXJQh3O7cNReGJ/sl6vb4
	 kXXpnMsZsocLE38+sBKPYjritj47fYMxcU1MyxfXCEPxwSLRba3cpg/tCqa3mfTaFgLu6
	 pymqGvP9LfHhCvtJiTPLHlvkOKJt1/wMh9h8mY3G0VvGdsWkUATfnVcA81/Wcwo44z1jc
	 7JD/Mmh5oBbdlP6TYKRZ5T/IAjstItY9kuVcmR6gVoioHUAOhVkzA65zK8l0ULt2YnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FumC3TSm1ATxWDQB1kCjFzzazLWPj6mvwe2OD2EAhx4=;
	b=yIcCCiKL+oR2NcCeS14ugjUixQK8h68wWThYuKQRULGVSKqhRgUVIpDyxA+MME9HwXKp
	 ZTgFMI/Imq7vnuG+gxELn2u62rJWr0eNHUSeLV3MMgj1JpA4JDL8DiwH2Q7a6p2FmDKYw
	 ooHtR5tLEUc1IQ1caAnLaOVgXHDp5BBrm3+MmIrIwQBEi0bflEfqSplvwJMgVbHpmetJL
	 1RhQ7CkNShM4p4M/1vB1qihk/6kVwfZ/D/fNuHN2HbW4jokhAtaG1ZRJjTQ3lQK3jdhO4
	 L0jeU7a79vWsWaobrHMkTwZZJTkblRlTKpyW+AX/pW0XU10xl/zhgVNk3O3JjBl9w6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMF8nxrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EB8606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 11:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMF8nxrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3791F0092B;
	Tue,  8 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729796;
	bh=FumC3TSm1ATxWDQB1kCjFzzazLWPj6mvwe2OD2EAhx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IMF8nxrs8Ql8WZ+EyBJWKaNOcDhdfgPCpcwu2EqiOO/QWzNs9HRFvcL4YsNJM/9qA
	 FrmRbY3TRW5ICPMHvhQAytAXof8Rxm5h1men6llKKagWUp4mUzpZXI2hVb25rvFj78
	 1lpUmXBZmbh4qPsukHvMoZuZmuAnaQX6O5e8IhlmyXwOUpSC4MBkNd5s/IkqHT7iPe
	 2wL4Wan7Kv4cRZyPrnvh9Fqi32/Pl9IBUnekMAU0n3ZE6nPfqGpnS10C79AQWYqY1/
	 0arCjSQ2B3GwpIODJpjsKElAHsrpyPHz2hAILEhscEeA/pi/LJJOQc4gYcRp2lnyfs
	 rQkVLLBiRIGbA==
Message-ID: <sashiko-outbox-256298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent
 is an IPoIB device
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
References: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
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
Date: Tue, 08 Dec 2026 11:36:35 +0000

> Hi Jason, Leon,
>=20
> This is v2 of the IPoIB parent check patch.
> v1 -> v2: fixed the Signed-off-by format; no code change.
>=20
> v1: https://lore.kernel.org/linux-rdma/CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4B=
zavcg8no4=3DHUi-FhQ@mail.gmail.com/
>=20
> The patch is attached as a plain text git format-patch file, because
> Gmail web turns tabs into spaces inline. It applies with git am on
> mainline 36727e33dc6a.
>=20
> Thanks,
> Sanghyun Park
>=20
> ipoib_new_child_link() only checks that the IFLA_LINK device has type
> [ ... ]
> real IPoIB parent was not tested.
>=20
> Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJ3pJaUWWGZ2FLHNDD=
m2i=3DnbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com?part=3D1
