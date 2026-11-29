Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964729;
	b=Ov40RwQiq7Q8lBatOBtE6aNeD7YnyZBiDbtCQlGfBHgoub5cM0MK/P0DkizTv610TaFf
	 +b+P6TzkT+y5vyUr5G4EoWuD/iyNadgsunqv9IvXV0GjYYzuzjwaEgPVHwv+zy9SumeWs
	 UK83kxBXbYkZUQRII2vfrE+AenQXMYJg6zda1gJFJ/9K231gbfVzFjvX1adNxgCVzP3s7
	 XuloCtpn/4MDE/Cg+E4pyEHCG4hb2d0rqxVelZRa+TwYxFs6buxnj2wcAQ0v93jgC4ZZG
	 vWAASbLuuWCdPpLdSA0ITcBW9NKKXhQdy/SB2E2ZuRrO3zVDbBljSHZptCAo64ki9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NgiygVLmi+7vmNGmq2q9SsCoTDQVLKVraetZPpgMyew=;
	b=Wxt6ufjGAu2NbSjoF447hoGY5OuBJcMP9mi7fkyzssRiYSv0zKoxmRo5rchZEVibbBlp
	 /JvljPeUobRbuhL5/x2cvFYZWp4e4FlFe4MRvYbPL1oyuSXKRPrHikntzRwOW83JmCk4N
	 zQJfrVldHYkZcJqW+2Vp8x2erOLEWCbKOOzv07MPc0yem9dADt7jyWsqPCoVWsH5reIvb
	 p0ymhBNnYv8NeV0yjc3jK8k/10uTyq8volrbOToM4Ask9urEnYnwe7jADFI+zgivur/Uf
	 nOm9jLq1pV2Qk2e1fpisYzobv9LhzTeyIscLnUePbiYsxmzSx0lfxsdn4Z+qqAn6WLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BteqPiBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5A2606A31C;
	Sun, 29 Nov 2026 15:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BteqPiBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F7F1F000C1;
	Sun, 29 Nov 2026 15:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795964729;
	bh=NgiygVLmi+7vmNGmq2q9SsCoTDQVLKVraetZPpgMyew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BteqPiBfhhCFYh9xaPnSLhdq0aZC3Iov8ALO8TcUv9fSS8pVTcTTwVgyOLYyG2GMN
	 i/hK/4HuBfuDO7XVXff5EC3C8NoNZpvKJe76rodHmOszP2Ct39aUFU3VQrcvFywJA0
	 PfRGltQuEnM2TM+Bl9wy9QbWirvzsYo8m9iNkhBiLDeV9UWTRGRT2zCZLsET+5pTlc
	 WQfus0tyBEDzi/7l9wJKndYkwM9kQ8XffxZV0cH0O3XxBAUwKvBAoEV/+Jyu/MCBsV
	 1uRMz3YkNFkFQuPehZYYErWifeJjajxHame7Br5iiAcfXAfkOyoHelKUGwx4yqW8GK
	 Cd0BjWpPjbrjg==
Message-ID: <sashiko-outbox-239732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/2] net/smc: do not reuse the DMB of a nocopy
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
References: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 15:05:28 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/smc: do not reuse the DMB of a nocopy device"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-disp-2c=
190c90-v3-0-c566f64196c8@proton.me
