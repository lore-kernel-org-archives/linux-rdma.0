Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916972;
	b=dIGL5wBAexoUq7jltMB9VG6IIaiSoDKFK2Rmf7gg0gwpw0nksSOvBBeXz1pKclbpm35h
	 Yvh/0A4R+9Oew0x2+aw9EKcf6WZpzDljbEGB7P8d70GqM0BubCEoK61nwaYGHnaa7TB9g
	 NxAdxpQG2Jb1UtPTTIYw3C5Etn/1NB1Fa3u6l2IVJnXRkJFfTPulz0yKS6dBIbDMlQ+LL
	 cDyZAIK2cgfVxWUXzRbhLhb0lUU4njcQxZpUn5P7oxgnzblyIteNYd2z9g963Ek1BXX60
	 vlk9mP130JwgsSxQOxkmz+bHINfvIMRadiB+eQpugA3bHcyAG9Vrjk+tyDBYKmL2QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wtEcIausTs6VAGT8/45kn7PIIMy2RE/V1C/4KN0QwGs=;
	b=kJK4DUT/2Ze+2miWT/1ezn48QAsiwUYgOBL3MFyUSTQajYP1aUg+GU20fO3CCs2FZQ9p
	 /520KlU9kphRLUS4BxNY/4UtTsIgFEm5dhI5bACzrbywjoaE73nrTCylgMkdIXep6zFFd
	 kRqF3Q2hbJ84cklZBObp1vcmabKqpmve9ux+Oln8F95x7k918XHhYvsvUeHvRMvHHaYjm
	 W4RqQZaTvWr5yZFpKN1JLcIlKDR+kOJtRvUzjPGmtTyRdiXEttrD7tCJX9yOLsBYqBYgP
	 6/U2kGzvxM18MQ3y8L/dswk8zL4Xkpa7+Ioef0+tRoq1hCxgZzQzOlHQ63SXosJaPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuM+8GPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB648606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 05:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuM+8GPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877921F000D9;
	Tue, 22 Dec 2026 05:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916972;
	bh=wtEcIausTs6VAGT8/45kn7PIIMy2RE/V1C/4KN0QwGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BuM+8GPE0S/CnP4hhi/XGi+O3ZuMQ0K5+5QVrc5EmPe19zsArnge6dCrt8YnS/RyF
	 98ccVHR2FcMnOeF+tuX5S+xwOfBC6Z/EncvAcgFnVJ5HkXb5N8V7TQoFvrJ7ZIM11Y
	 d2JW5ImEnGBu4iId6Iv+JWJLsaO9PNFvhRv5g8UoSKB+Aqys+5OliNH5xOwuOk1fNr
	 +St+G7xi+EMSZvZJNRVoJyq2hyE/x1DT2Kpb6P2h/h5FOHG6QwZ8NHgr/FP5Ycueey
	 P9SVh0iJnAuDqMpTFArPblGrAxnl4wpfkzcpysRdaWVk8tRHZivQkJvMmB6LFdOQbw
	 fC1UvxDgolP/w==
Message-ID: <sashiko-outbox-283800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/uverbs: Move UCAP FD parsing out of
 ib_init_ucontext
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <A668865D983CA06D+20261222051442.2809352-1-peiyang_he@smail.nju.edu.cn>
References: <A668865D983CA06D+20261222051442.2809352-1-peiyang_he@smail.nju.edu.cn>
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
Date: Tue, 22 Dec 2026 05:22:52 +0000

> RDMA uverbs allows userspace to invoke legacy write commands through the
> RDMA_VERBS_IOCTL ioctl using the UVERBS_METHOD_INVOKE_WRITE method. When
> that method is used to call IB_USER_VERBS_CMD_GET_CONTEXT, the kernel is
> supposed to create a legacy ib_ucontext and return async_fd and
> num_comp_vectors via UVERBS_ATTR_CORE_OUT.
>=20
> Currently, ib_init_ucontext() is *shared* by both
> UVERBS_METHOD_GET_CONTEXT and ib_uverbs_get_context(). When called
> via UVERBS_METHOD_INVOKE_WRITE, the handler forwards the INVOKE_WRITE
> attribute bundle straight into ib_uverbs_get_context() and then into
> ib_init_ucontext(). Inside ib_init_ucontext(), the kernel checks whether
> UVERBS_ATTR_GET_CONTEXT_FD_ARR is present in the bundle.
>=20
> The problem is that UVERBS_ATTR_WRITE_CMD and
> UVERBS_ATTR_GET_CONTEXT_FD_ARR both have attribute ID 2 in their
> [ ... ]
> ib_alloc_ucontext().
>=20
> Fixes: fe9d7822baee ("RDMA/uverbs: Add support for UCAPs in context creat=
ion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/A668865D983CA06D+20=
261222051442.2809352-1-peiyang_he@smail.nju.edu.cn?part=3D1
