Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753277;
	b=Hw0M/FjarHki6GJ3WJCHqNDyWTYdv7x4D+n1MknORrgP0AwEqldQPqfFj0p+qo+wLgoO
	 jHDAr82AQYDrmteKjt+p/RWD9fRfHXCvprcP24VhZnWiBsAD4N0xidy1t4znnu8+P+Gz3
	 wqkf/M8ZNzey17km0VUwuLWiB0YkkrJ3sLfcuTx2v7xaLnk+Y/dbkZjTDQ8ZMMDdcTZG5
	 UeVlE7khk0O9UdUsE8sWEe55SokliLUc2VojmuT9Ijog5A7s2pPDbEUEUN2axWp3y8yYu
	 iufUZHeOeE6q8FlFyUt5wQ4u1oyAmGyCzu9NP9wjvW6IE/JNC5xVAnYYz69qKHFjmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FMz9o8xQXfHAhe7prqEhL3HpwIYgvB6oWkXsyshapJg=;
	b=yBqdYv/GQaX72I24oMXdgTLTRoQCU8WeqrxM3DOg+oCWT2klRaqD2UylL1VJRj/4Sd9I
	 5t45aWie8bwDzNE9tiUuBOLOIN86LDnzZttwhuTi64zxoFxOZacrC2IvQ2Ose7m37I1YL
	 Kwz2QUeWaJwhZ01GjDGVs8e6bP8h2uKYfy2jrOkC+PlIzWO+QlFsh6YTiRS3x71DPsMZr
	 oVeBFodyaJ7Be0ZmDBq/Y1B5Q4m5yKCd7Kd+LNjDF+xNsoYYkx7dfOUrS68BLoM/zu4NH
	 Wli+qhbJMzmgOejSP0PgNBojZ5hRr05Lf6PrdZbqK76ECiBSZjZaT/AQGHVg+FyAWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIVuXrRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95A5606A32D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 18:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIVuXrRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698051F0092B;
	Tue,  8 Dec 2026 18:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753276;
	bh=FMz9o8xQXfHAhe7prqEhL3HpwIYgvB6oWkXsyshapJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nIVuXrRORKY+0ABEbb5y9Y3uVFRgAy7rHh4zVbveJIS8Rldl/OeZGiv+oHRI+q/m8
	 cURKTvBYvlnkI5H5/SScsXL+e5AVbVSAyN68kwftDjsqF4q7ygaGMDrHJvnCCCLaEm
	 i4BBU/j0PyMx6kVnTiSNfvWO4Z2zvZ9jGzyMNHDCGI5H6STer+FqBryPRpAowsVz5f
	 Scodg/Xz08dtsOSfChz+YrU1KXJDZLagnZ0+ZF64ERbyXuYbrO2AKILglQuoVjXMFp
	 IgWvemOYJXcz3YPkwzfop15dlgl74pRcW2gqr587tGHGk5QCnxKDXd0q0nsElpBvRI
	 rN4LM/xUXjetg==
Message-ID: <sashiko-outbox-257222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/siw: Order the RQE flags load before reading the
 RQE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208173435.1606638-1-zhenwenliang@google.com>
References: <20261208173435.1606638-1-zhenwenliang@google.com>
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
Date: Tue, 08 Dec 2026 18:07:56 +0000

> siw_post_receive() fills a receive queue entry, issues smp_wmb() and
> sets rqe->flags to SIW_WQE_VALID, but siw_rqe_get() checks the flags
> with a plain load that does not order its later loads of the entry.
> On arm64 and POWER it can then accept a newly posted entry but use the
> old entry's SGEs: the SEND data lands in a buffer the consumer already
> got back, and the new receive completes with its buffer not fully
> written. Use smp_load_acquire() for the flags.
>=20
> Reproduced on an arm64 VM (Google Axion) with Ubuntu's siw module and a
> test module: 58 receives used stale SGEs in 1.2 million iterations; 0
> with only this change applied to the same source.
>=20
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>=20
> Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208173435.1606=
638-1-zhenwenliang@google.com?part=3D1
