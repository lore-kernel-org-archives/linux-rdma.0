Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462661;
	b=lUZMhW2tzBd6d2tKdsrb6mJ8BGJ0gOkb93VRZA8RiKHmdC6nVjjPlqULeCaOEzyQ0rzt
	 KLu7bcK0YafiE7Z3/w0jrmwZ6liCrfT2zZzPMj4WLdO1tnxrAgXVF+GYewecHBmxC3G1q
	 3jfTMtaSIUVteVYKTmrGoi+qR5JaxH1JmpbqjKbwZEiS4LShkfbZctB1AXRAwEiTERCtz
	 ym03zzqUn8VPuIKcUmCsNvSwAu4QkEcSzTx5FJJ0dcfVPttlipjrKeCEXd8kJN1si0LKx
	 xqdfgZH8mvytorM3mDKqrgkileBLZ2/1lE6z2S9DSzG+P70PPzWxa+kche4puLRzABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5hlLkNUIOqkAzA7oJB2zmUXfKG6YTI3XLJPGEMi0+PQ=;
	b=WtGWqxQ9IdGA+lnj208ZP9pgDAS2gF6liUnbBK3JqamDsRrh9ei6+pXi7a1A390xHqOm
	 +r330YTnVVm0v0Tzr8k0QKdHnZY3Q1zc7a0C5Bke2UQHL05qOdxSdSXaHuO34XIk+r4lu
	 w6kUh6z8vVT8+5BGyPNHjNC8jrCYHx2Tmn2s3yKK/8Ks8eIIaEe89ySKK2f3CqAGh6S2v
	 PiWLR5RTGu4HYItQwjgiC/5gadp9oRq2duNaKN+b50okk+XTX9jhQDnFuA9ZLQZW2aHcw
	 lXhn0I6Bw9NxwC7wG3xh7Cl8tLscS3SK3A642n4kDbeTon5LkwWhM+ZoUxLvh274v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx4Jzpyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7C2606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 12:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx4Jzpyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106F31F000D9;
	Mon, 28 Dec 2026 12:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462661;
	bh=5hlLkNUIOqkAzA7oJB2zmUXfKG6YTI3XLJPGEMi0+PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wx4JzpyzoB15voI5GziNcQvRMhIj5IzTQYlSu2Z2G7PNKX1kDWyV1Hb3NbeKgd3gO
	 8oRVZMje/cAallGMmBI5lL87wMFxi/SvMwpWlJnK/zfpKPed9E12Sy/7i9OKVemRCL
	 OAqemjeD33E5rYiP4Qzt/3xU5UyknT7Pv73Q9m+Fe++QTq/knmA7EADn2ZypTsp/EV
	 HwE/v4pN+sW0C5U9hfttGIOnYUDzBFHmc3dhOd5kHY+nMkvqmp8twQTCsrMGzlJL6F
	 LZJHUJ56ajoUw+Rck301YDDGaxcnQL9mWTzB4M/jsO2Rv4LDFwqrtjO/H8iSSz+v6Q
	 rGpYgaAQL8Gng==
Message-ID: <sashiko-outbox-290396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/4] net/mlx5e: TC, Fixes for flows with more than
 one flow attr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228124217.1137271-1-tariqt@nvidia.com>
References: <20261228124217.1137271-1-tariqt@nvidia.com>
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
Date: Mon, 28 Dec 2026 12:57:40 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228124217.1137=
271-1-tariqt@nvidia.com
