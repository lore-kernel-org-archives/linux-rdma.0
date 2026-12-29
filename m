Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581369;
	b=wiseazNLvH0wOD5iSyjVF/4X/rrvCPHYKYGouqebNwJm19LxRhsttXb9Hpo/nPbSwFs6
	 lgjbVL75JgOxJt2vV8j2AwA1pkWhA/LaSbjC3l6uh3ZDw1eBXqXs4tKG0cAuG/8wLHRGD
	 rnPhaLfXJ+JKrdol43ND96w5/Lyidhzvd9vknWHFa4PyvqnWkkr0qmJMqxutW4LvVHLeq
	 fyfd8FqAY661V5+QJbkB4aiZt7uovRsP3BqCuzZABDpID8bOHVPzusACL7Si7894EH9V5
	 vOwa3tdblwWwND9Ov3PS3PebS6Uj6juWFyRP7tW9/LmrZFo2+blnZ02Pm5TFOvE+elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DX8huZwmcuztc44/AmaqYG/IzCDtj1Zf9ocMGWMCXrw=;
	b=FDoc1JZoqlWO1ijmmGpCN/I+N9QN5iKfCh4P/cPslNEKQqYnZH/odVYQ6wpuKW5p9PrS
	 wSYloseV/SsZtQVSyMsRBYfph+wFONvE0n2t6arlymgDcNVWhJ7JUs28KZGABl7JHnavh
	 vpP14S06OIUu/J+RijbDk4/DSdwFFF2cf9/BPmxugXuBYhqfWxSsIHMpTzecSMwcbpMsj
	 kcumgFoKrGs95arAAcA+YqBKh2tDmizmiQJFgi5RZU1fJNoEfKr/BPlGQSYwNZebmRXb3
	 r4zEZ0Il/sp+WhAfNnNgVR6gG9c3bxiu66AIOuNvgyyBk5xXA4xvSjVHcFYijUCLleQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJvyv0Xl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FE9606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 21:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJvyv0Xl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FB01F000D9;
	Tue, 29 Dec 2026 21:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581368;
	bh=DX8huZwmcuztc44/AmaqYG/IzCDtj1Zf9ocMGWMCXrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJvyv0XlVa0v8n1HmTXeRxPo0MRKJ6k7Vp0fraURV9XkmQMqz4l+mKxVxO3llFdIB
	 kxIgVr9zK3YvUk2kFqgp7cGu6hA9LWlVZ6TYRttNYTKpR/1bSB6sKktBM+bzonCiPq
	 7/Ge8NVpq6sDo/tceO7S/xYTLi9/KqUNPP24Fen3rmrMihOCnpxAc5NmZsHkiG84Ts
	 6OR6gKLXBbnsd6SK6DRmj3+RiM/Pj+jowZSqkoRbq1asVOH0ZkrDW7FcRWpxD6E4T+
	 XvMXtz8+Ob6adFXAuxjHSFoRav30utdpqk1+wA2HtUrXnlEVptnwm8mHZ3vJmhIW5y
	 T8/jkJE5kAmbQ==
Message-ID: <sashiko-outbox-292117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/mad: Skip RMPP receive processing for non-RMPP
 classes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yun Wang" <arsenova@a7snv.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229214701.66060-1-arsenova@a7snv.com>
References: <20261229214701.66060-1-arsenova@a7snv.com>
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
Date: Tue, 29 Dec 2026 21:56:08 +0000

> find_mad_agent() routes a response MAD to an agent using only the high
> 32 bits of the TID (hi_tid) and does not check mgmt_class. Agent
> registration and ib_post_send_mad() both reject a non-RMPP mgmt_class
> for an RMPP agent, but ib_mad_complete_recv() calls
> ib_process_rmpp_recv_wc() without checking ib_is_mad_class_rmpp().
>=20
> The is_kernel_rmpp_data_response() check from commit d2e52d610b9b
> ("IB/mad: Drop unmatched RMPP responses before reassembly") only covers
> RMPP-capable classes. A remote peer can bypass it by sending a response
> with IB_MGMT_RMPP_FLAG_ACTIVE set and a non-RMPP class, such as
> IB_MGMT_CLASS_BM (0x05).
>=20
> A DATA segment of this kind with FIRST set and LAST clear reaches
> start_rmpp(), which adds a struct mad_rmpp_recv to agent->rmpp_list.
> The entry holds a receive buffer and an ib_ah until the 40 second
> [ ... ]
> CVE-2026-68425, and this patch was drafted with LLM assistance.
>=20
> Fixes: fa619a77046b ("[PATCH] IB: Add RMPP implementation")
> Cc: stable@vger.kernel.org # needs commit d2e52d610b9b ("IB/mad: Drop unm=
atched RMPP responses before reassembly")
> Signed-off-by: Yun Wang <arsenova@a7snv.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229214701.6606=
0-1-arsenova@a7snv.com?part=3D1
