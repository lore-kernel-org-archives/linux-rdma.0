Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661041;
	b=JddDbjmCOw1eHgAjX7oKdnfgksaz5q3rKhLUEvuGW2VnwDFssM+hhaNoOCxqWTIdmpGK
	 SRaWQAidPNZi53bp+cbRCpTlkSa2ObrpGLe7Yoy825jo6zk2x4Y448kfwssSg4Rr0apYG
	 LocvcQcwLYXaKVYgdaV6fuPqgKUJ+9DGHTFJRLIcDsvWNxBi8XZvqp3Tm3kX9ddul9vIw
	 r2OCPlCPN3+wrvRQlV2LJS7xX5pTSuifC51w2ofU0T1nEgNpAetY26IYH6IVCFZUWtS19
	 mRnsCv0pEKX5ffpimjVQuLgd0VE5z/4+lbJyFz9KHoB+9h8WAfW9f+cb8rJLxzE1gfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9oEqX7Cf32s2lPWuCIak0hoMzgq7lutjARIoJ/W/QCM=;
	b=Q0I9spfKuVfN2XWKv3J5XO8QuwrASpyGOj1J22DWHf9UkF5cY4ekmeGvpxBnThddqjgm
	 INbFM3cWSk/1NF3Z906leuME5sX491v9rNsQgzIop6kHIXwpWog3Jvz5HNY7Jwj9WW5re
	 8Mu7ZQ5WY66RkZLvAg+LKfMv9TrFjIZh4TmQDT+rA1BB07tjWPydD3j8QfMNlCa/RaBUF
	 eBhJ75xT9Yta9+oiA5OA+jtGmwiMZvXIt9hJITnvXgYHquAcCnBoSxop2GSay7ZaWsM+F
	 5+lz78farqb2h1E5g7h2IEfsG07koFJr53qPEpFbfDJyWrPlFbn+D2Im0q9z9iJ2iSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPMCRwh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBDE606A331
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 06:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPMCRwh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8348C1F000DA;
	Sat, 19 Dec 2026 06:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661041;
	bh=9oEqX7Cf32s2lPWuCIak0hoMzgq7lutjARIoJ/W/QCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VPMCRwh8E5ev8MHZEa9pYRdbG++FflJVglhWf/kk9TH9f2HhhTatte2dUcSRTkECh
	 Dp8CmgmK+DIOM/NAbW6UemfQyhVbX4xpRasOitKEIDog7O5/ux1/dbQ2Q9kQLKl5jM
	 dcdl43B4v3O4NQT69DRcFzwAOkGSJC6lFx5Vra9NtN9MH7G0Gk5VWSVpRSJrLnWA3H
	 FJGF+uKIdo7BQdaSU2qDUoM344Gc4GZnoH6aOnFmxGIhOEfc6AF5BDv9om+g6PV9a/
	 +FqRTm9xXA9Sk9zqVCJ4cXOWcT9+k2sf2bGNgUpv6Rbu3MApMtwyaj9Z4dFyNLwvSW
	 b4cPsxeU/OcJA==
Message-ID: <sashiko-outbox-279096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2 0/3] devlink: Shared devlink locking fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218061616.2263829-1-tariqt@nvidia.com>
References: <20261218061616.2263829-1-tariqt@nvidia.com>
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
Date: Sat, 19 Dec 2026 06:17:21 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("net/mlx5: qos: Make locking consistent with devlink_..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218061616.2263=
829-1-tariqt@nvidia.com
