Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050045;
	b=YgInlAmFEuyygfHQSsM42qajeJwQozun9VTjvfuUpCv4Ph3HO3RTcdjz+h51f1hqcWLG
	 mXps7xMns1uk7TkVH/WpwdEzEs6yGFS8vHoi2/k2DgcKQI3Mmcl3EeBm/0P+k27oDcyIj
	 +m5KBYn5orCqXzsqBETWmDxFS6278Hka0olTFw1iuSu2ZoH2kj6WItuE7YNM+Il4QxhcU
	 Zd/j9enrHDPF6iHESZ2F7sVPAWOv0yv9C/OMHGwy/sewaTEaEgBr09uV0qQCpvnCiy13l
	 kSyIKHaKYic51jMYjJ8nmYI2bblVssy1CHeU7IY16BTHdbzJbtB0jtT2vHYTUkSu8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TXGNw6hYoc6jkH5PyoGV/I5cv0FQU3qA0NmBX4iqZS4=;
	b=IP1mHcXKHkLmBdYCzJhqGWY02GkFqq+jIDo7tpCH+kR2FhndseSXAZFw1VIdsT+3zzcK
	 wY3YJii4OUHOWWZkXBE6mm52pGmVD+SEp7SAPxOwrY6iJZppacJpcjXZqPhwuPQ8kwcFa
	 2000ACoaX7L+Glm3MQEVj+dyDzqsShRdi6+Y5Zo72/3O+2D4b4k9yaOpTX70CRg4yczd9
	 mZXXQ+QgT8xJHCQv9EnjqqPsHf62LZV70GxBtGSu+ziSiWxfocIk4viOizIgJ1C1eAq89
	 49gyYV0NLsAHpNlMzax8mrk/OKWpGJUwHT6RkUkO0/cG/XroGBexBEhzEvIQHrJNLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fca6lcvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA7E606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 04:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fca6lcvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A5E1F00936;
	Sat, 12 Dec 2026 04:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050045;
	bh=TXGNw6hYoc6jkH5PyoGV/I5cv0FQU3qA0NmBX4iqZS4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fca6lcvrD8trSIe64vRLCrntj87eCK8MQY189qS4F9kBO3dqqwUseyIPoCDKlQMRB
	 w5G63PXbHzsUl54ZZ51PJHNUVKszbbsh5wwChRix9OM38oXaKNa6c3cT5LyloAqGbB
	 DOvsQfaGXWFs9f5ceQXeDJrZJ+6zbXkJfxdwhJAToBaCCpAqrr5Q+Bj2Sb4kP/qgiW
	 bQmjw2EQuqeXvOt3wJDhKznYkRJfuuGQI7bABCi/lFXVD7heM05YzTCKq3t3V0AumZ
	 7wjlFU+YmDs8dLjsRQ2nGulPH2DVTSnWjTGX/7psUsOO9GojDGLzub9UOgNwVPn41v
	 sKnilIM8g5KYA==
Message-ID: <sashiko-outbox-265018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] mlx5: Propagate data direct notifier
 registration errors
Reply-To: sashiko-reviews@lists.linux.dev
To: lirongqing <lirongqing@baidu.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261212042819.1872-1-lirongqing@baidu.com>
References: <20261212042819.1872-1-lirongqing@baidu.com>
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
Date: Sat, 12 Dec 2026 04:34:04 +0000

> From: Li RongQing <lirongqing@baidu.com>
>=20
> mlx5_data_direct_register() ignores the return value of
> blocking_notifier_chain_register() and always reports success, hiding a
> failed registration from mlx5_ib_data_direct_init().
>=20
> Found by code inspection and only compile-tested.
>=20
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212042819.1872=
-1-lirongqing@baidu.com?part=3D1
