Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403595;
	b=FDhU/jeAg1IkZW4s6z+aIz5nNlKfttpmhWCqy25DhJwA1s6nDhARu4EiupjyS8aIlWgF
	 33d5Wwdtbl75TARn6faZpKUG1VozZGeH310vO8l2M2QVWQ6Jw5OQEv4jVuy5bJFmToH2x
	 8ozKhZKAgJ4+HflN9OE69dCbg3J7XN6Ev1wGYnj6/1LsIjxwjcTwc/5y1gzeLjc1fpwNP
	 ppSz/2Dpx0189fuOv3DB7IkQllWnC6gaufFbzEhkAWmMzf7wVrC4YjVVqza/eku8rMgH9
	 7bJOZAkcQRNYwNhepJBIBa5raHFCWBEGGNcp0ehW98z76oW4EZ+kIxQdJGwbnnokyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VQ9ePWPxQlUnt2sXdz62AvPtleoG4qFNBzYoYE031Mc=;
	b=eoQXFrXmNoQ6r6S7zho5Y3Tovab2W30DLzHTwNMoudLmPDX0QUIcGMIxqvfjvcT9k4BU
	 PvLc0bfFpF9Kdgtr+3mNbgQZzo0u1ssOwp+v18XL1WZMfdDtgUjoFu4zib+ioiCaME5YJ
	 E9uwycPdaQfMhvUYwEkUhzVFHWatFSbBwpw5TubpeOt0coeqkymHV+xP2F5n01G6ixp/8
	 ZsK4qRenJIfIfNJYn/2GxA9ROWCDut4EhVTLiMyLFQ14z4B9zPJ9PF2/idAwJftAVp9xS
	 0qKhGPRcF40Yc4SyZwWIjE+OlTxyeFzM9PMecyM4e4/1anTT1sMLly1ItfCo4c+T8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIS14DKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC465606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 06:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIS14DKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A600D1F00936;
	Wed, 16 Dec 2026 06:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403595;
	bh=VQ9ePWPxQlUnt2sXdz62AvPtleoG4qFNBzYoYE031Mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dIS14DKR8CwnXA/IwP1Bdj+tyXRl+K3NPmCGDrQQqRRdeSE7XmcQ/LW9a32cb1vnJ
	 azZuoXxjopv60SKc0HOqxzSP7psCbfrueRGzPDa02BSZz8/Sxhq+YjbNycj8QMTg6P
	 iFxTdZ0wLGD+KHzSCyg+SZZn42vbsAd7dsG89KsuCYYDkcSyh56s/z5SnsCAwHEtXm
	 E0i77nWXxzilI+lFAxGdZ6hMi9rzA2NNfg6r547b5v4AlkqySJuv+FolknEb0/qw02
	 QLWQGlw40Y2HRt8b15M2fYdYayCUAMCG7I3+RqtctBgp0Kn0gncwC5r+JTdqndbnWP
	 zHy1xxtLh8qfw==
Message-ID: <sashiko-outbox-272332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP
 counter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216063236.83899-2-mjambigi@linux.ibm.com>
References: <20261216063236.83899-2-mjambigi@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 06:46:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/counter: KCSAN data races on qp->counter and
  port_counter->mode.mode
--

commit 24705141e1face98dc1e3a9e06ffab6558944882
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

RDMA/counter: fix a double unbind of a QP counter

This patch looks up the counter by id in rdma_counter_unbind_qpn() and
revalidates qp->counter under counter->lock in __rdma_counter_unbind_qp()
before running the driver unbind and dropping the binding reference.

> diff --git a/drivers/infiniband/core/counters.c b/drivers/infiniband/core=
/counters.c
> index a2c85840c501a..0d148e11190f4 100644
> --- a/drivers/infiniband/core/counters.c
> +++ b/drivers/infiniband/core/counters.c

[ ... ]

> @@ -616,15 +628,25 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, =
u32 port,
>  		goto out;
>  	}
> =20
> +	counter =3D rdma_get_counter_by_id(dev, counter_id);
> +	if (!counter) {
> +		ret =3D -EINVAL;
> +		goto out;
> +	}
> +
>  	port_counter =3D &dev->port_data[port].port_counter;
> -	if (!qp->counter || qp->counter->id !=3D counter_id ||
> +	if (qp->counter !=3D counter ||
>  	    port_counter->mode.mode !=3D RDMA_COUNTER_MODE_MANUAL) {
>  		ret =3D -EINVAL;
> -		goto out;
> +		goto out_counter;
>  	}

[Severity: Low]
Does this unlocked read of qp->counter trigger a KCSAN data race when two
STAT_DEL requests run concurrently? While one request checks qp->counter
here without counter->lock, the other can be clearing qp->counter with a
plain store in the driver's counter_unbind_qp() callback.

The new qp->counter !=3D counter check in __rdma_counter_unbind_qp() also
races with a concurrent bind to a different counter under that second
counter's lock, and port_counter->mode.mode is read here without
port_counter->lock while paths like rdma_counter_set_auto_mode() update it.

Using READ_ONCE()/WRITE_ONCE() for qp->counter (and reading
port_counter->mode.mode under port_counter->lock or with READ_ONCE())
would avoid these data races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216063236.8389=
9-2-mjambigi@linux.ibm.com?part=3D1
