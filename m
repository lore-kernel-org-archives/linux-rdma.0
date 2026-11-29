Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952023;
	b=KV2WkBKMT1/SlYdFqW+jANrDbfwtcaye2COAA6giYY10/MxuiQXb3+ewSHsvAIMmTqEP
	 wTwLrSY9A6nxvSWQUI/BAOJ0Kh0UA1HHiO5xGwasiyecO1tCP3KsA99Q9MUWOWtMkKr1E
	 aNwzXDywH29sIP1gIazX+1U/L9wG/KJDTfw+aAoW2xrOuVuO4k4U6MOkeZWXcFH8QA8uc
	 ALiVVdxwCnG8eYgjpxpud24Dw0skm8ZeG7hUpYX/83nfb4vBSAtlJdZl9Dj5Bo77+Zy3j
	 r8+AKa9GHU8D0LMa6zBAZYUWkByBiD2cWQuHY/ki7zbl0okyVaKHRcpHi4DquVag1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EOUjZMSUyUEQLCRLjSLVcQkB7fVmGGF9kM8aYep0Bhk=;
	b=RiTGBQ04ov1Q1WzdJ7JVkgLKlf6IxQMtaC53Sml4olkiVGbsgopyUU3v+07jRMz8xIae
	 N+3X2IYcYW1e4DWXq4tk0Sx6oAuqeTJ+0m4bdgR1y4ky9GG6zOq1/7coXyP0pVXXwlfdm
	 nPoi9DeUz4f+Om5vixN4ixpCAqZfYW4TiIECaf0orNn1tes3Eg4H9YRHmuswj3EFQwBbl
	 qRmGMoOsbnIiW+i3I07R61FcxE4eGY/nPa/W4QHrOiBU8/x8osDc/coPFWKpj+qyi3Pw3
	 TFfurAziWDXozpz0q9oBvASrkGU0zGK/CCU6CuueLkqJkfIObHWCah0XTX9aIfF6XZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrhHFjby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E598606A31C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 11:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrhHFjby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFE21F000C1;
	Sun, 29 Nov 2026 11:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795952022;
	bh=EOUjZMSUyUEQLCRLjSLVcQkB7fVmGGF9kM8aYep0Bhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrhHFjbyHqRs5XdGsaqiLdp/PZito2uFynd8bLixeFP6l/N7JVOYhvvbALxPWSeak
	 lhGB1v3kjzuTFg9nOl//NY13swSV25eMmjvj9WL+zCirHnXkrxeZgwIeY3Tj3aN8K6
	 /fcdsUJ2WCPxCYAlTztJFTFhE3DDgkd9VQQ8uDE1i040X3SMtNpZo2LGzcOTUb7gRQ
	 LJg9/mDwJdeU2yUXfTG1xRP3IA9YHspuv18d2PXvSS6MwwhbuAKMqsUUjUaEwqz/oc
	 wjaKD7BC2UJbk7ZtvXnC1pCcFiLmv8NgR6R6hUbnEr6wstJ6Unqs5Df5v61ECixesj
	 7JWm7qboGc4BQ==
Message-ID: <sashiko-outbox-239548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/2] net/mlx5: Speed up device teardown by
 avoiding RCU grace periods
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129112706.1797994-1-tariqt@nvidia.com>
References: <20261129112706.1797994-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 11:33:42 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129112706.1797=
994-1-tariqt@nvidia.com
