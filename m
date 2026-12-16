Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434326;
	b=dPtnczpqWX12FhYa7bcv+ZzjcPJ1jnxzAJpYMx4xKfwm7pSFlD/hz7dzcQZg7xF3+zl4
	 rzHeokVQHGANBFaM+fUoMYPdV8g0R9HOZv8Dyv7ZQQyBn5zueVXUydbsUO3HQhfG1Yf72
	 rxH+PoYEjVIzc2Ayi5YNSJlSc/SCWUjkICTmPY0w8sakjZP+bXxAusKlo8Wz38FQqIxz1
	 KBpHcI2wwr3+7dF2kaKVI0H+bFYraQF75//e6gNUta3SBansk1sQby5wqrE6l8wQPmYYY
	 IvkPMivV1Rf7zjMNL3jz7a4NFYffJOBXE3OfoglfjNFPYTYXjr6QOIH94NZneHrfJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+v/91kEiVx5ACeRWEzrse2+eiJcdABaUn23jKmcDFWE=;
	b=B6KOPubzHwEcu6QTIhi9189tZK0OELloViuDOgDwrvqNUJpossUZA8hwZN6kb8t33Cv9
	 rbXqv+LZXogpQOKuY/ORV+PCpp3l/gKFnkRMGeKQl90j7mokousRXBF4ZnL4O8/YlW6iv
	 jBjqgLQLcN/1+OJ6KyGhT1e9Djf55/iAEB8YsbEOdLzxWTlhVLFpyBtMEfXvEDbBo8Lgc
	 toiEI81nxY0uuCYoe59zSsUZT09mE/n2yXMUQHF80e60mO7adg8QQYHBFfN2vy0C/unKF
	 NDaCj/GAdofH0KUp4C5GcmUtembYPrMbXGKwi3UEXlwO1ejnrFSA4U9HpSjNJxNz6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlCPFwNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B623606A687
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlCPFwNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9C71F01568;
	Wed, 16 Dec 2026 15:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434325;
	bh=+v/91kEiVx5ACeRWEzrse2+eiJcdABaUn23jKmcDFWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlCPFwNt5uSZqEfPQkO8oEqIhhR8Fenzf4YhJF9hkbZvNCgZLvxCXs1UIEXPPRhfR
	 Y/KgvsWZgAYROEvAknXWrpZqbEPEXkoldtV9CtxmHKu+lr2B8PcZix8EU1UAXmQeEa
	 a+OZNdMyahMzDF3TGw/BRAwgiG0JYPujYT6g0+yZzzabBU472cxQgKjyXVEMdabqc6
	 4uXG+248RaQ1it2VJqLodUT78ppP9776z6z+OOHcCeO5KH8m7Rz4X6NZbeMcBNr12I
	 5Wd/a6gJk2woN/HGXXRWSeskUGvFPo06UBMF7fppsdtIr04olLowZ/SoHTTlfnUzec
	 PO5joHHWrtEiw==
Message-ID: <sashiko-outbox-273291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net RESEND 0/3] net/mlx5e: IPoIB, fix PKEY child
 channel_stats handling on rx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Etienne AUJAMES" <eaujames@ddn.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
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
Date: Wed, 16 Dec 2026 15:18:45 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5e: IPoIB, compare real rx queues when creati..."): 1
  potential issue (1 High)
- Patch 3 ("net/mlx5e: IPoIB, open PKEY child with max_nch channels"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797345886.gi=
t.eaujames@ddn.com
