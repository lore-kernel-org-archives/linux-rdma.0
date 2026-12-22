Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980758;
	b=UY6WHBZlxaffCJZ1dR8EtK8/B9+VDHP6SdDLVe6Ke2OTXppI4XpcOSViNjU+7ESVMM8U
	 x4JABrEC/3a8luLtWH177TOzKq48fJKQCyloUTE/G6tpNok+RvMlnS3JbIYaQHXV1coJ8
	 ycVh4PC7mvE5lVmi9fRXxJFG/wx4NYHlzNtvWEBoCTZoSTBAAg225RkSU2sFKdv08gUTa
	 BbgfdlIHPuPWZ7CafTyO+KcbDxpIBzJH459SI9oi4mVV6ZjG3DV+LRWkqopSXlW3wbTGt
	 5xDpg4EtDqgyBpySUlQ9AWT+8QQmAZXKLe9BvmBdQisTm3gdpJtPz9cUplIP0xsrf3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7SnNpYIhaWUhVGYYQEic2mKiUnqWq/xu1dVfUHkHQd0=;
	b=m5DlQCaWQz6RR++iJDjuuCXNMAdY2kLU4esbVdaXjx/WW//EJDX+r/z/MJNF30Qd9C5/
	 IpUt3MBU10lQUrsSsRdZCuukSvQCZ7tbKkMxwF67kAcM+EIYr/TDGvypyVaOvzbjZ1mdL
	 ju1WH7FITV2KtffgmIJ7IbSs6mm0A17P+PcBIc5KoztGTFgYlQ1hfiNBNcPj3w2Im3XIL
	 Q9GjzFUDmSWZSBzSjYqfNqMpLGtbaipIQeDyEPqV1sOiX5gd7MoSTwzC1tliipYqwf9tj
	 InvMYr6Nnw2czK+K/qBqGFsvjEVLOOTxjGm807wnpR61nGV2OXeQAuhrliknVCA+zew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmultvPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4D5606A333
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 23:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmultvPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D06C1F000D9;
	Tue, 22 Dec 2026 23:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797980757;
	bh=7SnNpYIhaWUhVGYYQEic2mKiUnqWq/xu1dVfUHkHQd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cmultvPrAM7gkWgQYfaMG0a80Uec91XVPue4URrit0v0lBhdv5dBVrTONu8q4JRUO
	 Mp7dY+HcFg79+SzJYRXkHoGg3HbUhHlg2GMgE1b+sNVyONVVjkBYPak+IdT/WOqYrH
	 FkNTUo8ZK6BlyxHj8pZornN494VPct9IhjtfrvxrriayAZTC5b/uxM1gG13kDqLT9r
	 pGT9vVTG8q59b5EStWj32jMpl6Cb9IZE0Tf/p0Z1NMWHOQqBxMhKxiTOxNWb8M5THy
	 GffsqpjqeJJ9l+/2mi4NgR4aUMBfq4Y1io/jQYUYfVYy+l250y85sTjgoxjwJzGPXC
	 r7eTer8CQM4MA==
Message-ID: <sashiko-outbox-285126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in
 transmit work requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261222044323.48920-1-evanfengff@gmail.com>
References: <20261222044323.48920-1-evanfengff@gmail.com>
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
Date: Tue, 22 Dec 2026 23:05:57 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222044323.4892=
0-1-evanfengff@gmail.com
