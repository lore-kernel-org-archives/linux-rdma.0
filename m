Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116144;
	b=WG4rLbeuR3sQp8RiUREptRPsGVmvFy9GLRXKE54994TYOS0EsVHWlmaauO2EBVQ6GbJr
	 pLbRoCvWQ2SedLbNvMaoODbIyFS4lGYdJ9xxETdB5HeQXQueJ+kVTDKQP/SBWdrqFFnkr
	 7VTk46aXGXAJyCDJbdYfIrPdTL+yvL2t1eCi5KP0KW0NczTUM7Gz+C8EtbxNc3NV3/8rd
	 C2rOcLyPSbpcVDbcdFTvpIEzmWa68Q8VWxF57ayb9gskznitAKLU0BgrQeaS8Oc8JZfrU
	 KkbO0z0Bj8irDoGyX9VO5t6KBNpdd11v1k6B9a64EnVUl4DRwongVhj2pMoWcnd3xBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116144;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EcVdUbK+rAgfakVVWiCuAP6+0U4nTJFpca7p4R1KXbc=;
	b=cYzHEyeeHKkqe8FaU68FkKyG4HoMWPlVqbz+B09U031tPm6Vb0DW0kq64TdADzv5hdSH
	 MO6GIWmm7CigztjShVbUVVfqfkcZDXzA+jmjxZZoUdusOHUciMt8l+qYGHgbjzxwxNfX1
	 F+rGnLZu6TntWhNUxN48ZMqLpgpfo++A7Z5zNL08UMHu17kpU0uhZW63x3OHhOgIqUwZL
	 Icylzo24zkTSE5+jNqCPFtF6WNeHuQ0uvjvKZf6AOujKm4FOVbHzZWyYpI/wQpa5sixzu
	 ofpSS2lzOBMtnNZAQuOgiFQLNDyQS5AkatiTJ6OewJhw2K7J0a6+VYmyThyZaiXiAVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=h1Djbr0x;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E79606A327
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 22:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=h1Djbr0x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797116142; x=1797375342;
	bh=EcVdUbK+rAgfakVVWiCuAP6+0U4nTJFpca7p4R1KXbc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=h1Djbr0xA4SbiDfx/6oVxDVayvcFw2dExIxq1BDIB/U93unEGEypw2gfHYMql9Set
	 19uK+4X9fEwMe4VWCex99Sb3AmtHc79bh5CV3k4oXzmY0uLjrKuaoFBT2bjLiDuX1J
	 doDD9SpyREdQjBjnKtTHq3OlVHnv5rslnwf40ZLWIeu3N9HBIcKWeERHi7OJ5Luqw8
	 hdd3QAijqZ6J4U5IjmTg3DpZHsY1ZB4rmnneXBn/GtdNi/4mpHwTcVq60XZc+dApRM
	 QPFD5LAPYr7I3j+IwlCXyJq59FLki0b2C3TZ+nhMz+vJGVuX2hgqkPR5M3OaecpcCN
	 ctacJFJUvFeaQ==
Date: Sat, 12 Dec 2026 22:55:34 +0000
To: Sidraya Jayagond <sidraya@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Mahanta Jambigi <mjambigi@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, "D . Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, Ursula Braun <ubraun@linux.ibm.com>, Wenjia Zhang <wenjia@linux.ibm.com>, Stefan Raspl <raspl@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>, Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>, Guangguan Wang <guangguan.wang@linux.alibaba.com>, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>
Subject: Re: [PATCH net v9 6/6] net/smc: bound the link failover cursor advance to the send buffer
Message-ID: <20261212225527.1457675-1-hexlabsecurity@proton.me>
In-Reply-To: <48144d1f-e575-4e81-a5b7-b5f4eccaf582@linux.ibm.com>
References: <20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me> <20261112-b4-disp-0287c16e-v9-6-e5e8fa688177@proton.me> <48144d1f-e575-4e81-a5b7-b5f4eccaf582@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: da875720a7f5be9db4023cb06be47e1b8dd7bfc2
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 15:22:24 +0530, Sidraya Jayagond wrote:
> This conflicts with the failover cursor switch series (v4) and is
> superseded by it.
[...]
> Please drop 6/6 when the two series meet; 1/6-5/6 still apply cleanly.

Agreed, 6/6 is dropped. 1/6 is now posted on its own, as Dust Li
asked, so this series is down to 2/6-5/6.

Thanks,
Bryam

