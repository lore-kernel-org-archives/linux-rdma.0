Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229937;
	b=OwZlm2fnEpjPztfU5F6VgEyKgHtCPBrsGN4fuIwYCuI9GJSkf6JTIFt0SP4D9VuBzSpo
	 Bdp6pls8FzRR0tvI1kj+MJ46WKSqxvk3aGmaA8Yp6mre6GTjsH039cizzLmNCZXLI19hJ
	 aSkT1latW6e0B9zBcSo3GMpM99jxe5ItqNq3G+R2/P9QTrRPYmNPHehFZqWsANfl1MaaB
	 x9sq4owId5WqwWQm5ns36lSnHXqzuPon5lsxUmut7uWwaeJtvyA0VjYWRY8Qc5Ul7QqCH
	 hPzTtD0xnh1rC6nzcrKpBXpbLYoPDgNLyQo6iBN+NCV0DeVJjbos+D113DNtTsYn1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8gxXkYnCfGBZTMl3linMmdKvgMk81RMysC4joLNNpNw=;
	b=KYdtWMLw92Rq1x7IrXVx2FsB86fhNT7oDY4GYXgK9eg5ujprlMuqjD7k/C6aDu7JbONE
	 WL3I4QUXGLvmBwZmJEyQmoaFqHP2l+i06MP/5ouWpeyYdxhGVWQVyylLa968fLIcl1x06
	 oL++FBJUfgiDqQRhtikEzlDpi0CuB0cgvdt+T9DOvIHKqQRTto+CR5Q0MJz9Z1ZAMCknB
	 v3ztGzVq0ipExvk0YPrDhVJfA3BwUP+Gkw7mslBe+wUrp7ETT43evWIj8aDxfWLbAc4do
	 aSPJlWoEUNvXc5jEfwm8acjYcQF8e+Rqtav830se8XCYI0oz3EzfmiTWEkZuxxrb/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Of4zKQEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF58606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 16:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Of4zKQEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A521F000C1;
	Wed,  2 Dec 2026 16:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229937;
	bh=8gxXkYnCfGBZTMl3linMmdKvgMk81RMysC4joLNNpNw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Of4zKQEFGHl/aeffGERcFkm8H1uSSvuCVtbjPH/bJOlAn0shIgDRoxNaoDYg2LXfK
	 G1q6mAQi0UR5NjXzgwVlnearbngemE5iV/lm1YMse6WR+EQ9eFh5lrnsNU43rPufV0
	 N09rOoN7F49nk8JYKRwzS/YxdU9a0iQexg6zHHR5vfjg6aXXb84CzxCe/ARGPXlTZJ
	 bzpadg248PlYGQ01McOfWtdvUGqJKnLu780oc0dQKEvV8KOpMHJR8XwiEwNQvXg/Um
	 84Q7aq15eNpaiXvMiFpMYgMP8ZTKmXxGoORm85s7fBtPHyApANmrTdT2pnF59SQ9Yx
	 sqmNq2qLizafg==
Message-ID: <sashiko-outbox-246246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next] RDMA/efa: Report device node description
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Margolin" <mrgolin@amazon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261202164210.4904-1-mrgolin@amazon.com>
References: <20261202164210.4904-1-mrgolin@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:45:37 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Query the node description from the device when supported and expose it
> through the node_desc sysfs attribute.
>=20
> Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
> Signed-off-by: Michael Margolin <mrgolin@amazon.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202164210.4904=
-1-mrgolin@amazon.com?part=3D1
