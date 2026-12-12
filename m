Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100084;
	b=B9/VDvE7v9ZO5zx+XtcxIXM/8FE5PYvP1U3sEvxZVcGl1af7rggC83chU2jrjMvRowxj
	 NjN5kCkVPJTZ9cuniMkxZ+KniS1sDCamy15bqtlB18h2OYJSMFAY/fpZYL4KmRBV7DYX+
	 hc7vc8AOX3CIkjYTVus+DmBmBvMYroRTU5EYtullJA0xBLBDZNF5UuVdFL6KMlve2Rfxb
	 VJUreyPu2qJ3t/JPhvc08Siq+QgJmElgte+vIeNQvHE6cWDhsUO6VfgRi3csVccQIu6y8
	 E8bgecksGMPpMjijLVhealJYwiNLc/uenpucgTbw6yfz9bERSZKVtlR0Wwd6u0b69HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J98oyVPK4hdio2pvryUN7O6Snef9mwgHRgJBM97Fk4I=;
	b=YRvXg5rWo1zcdjnnXl4Ooh0q7fPO5E//75yeuKt+HS6Kh9VWa5y9v14m7rstotXaAXtQ
	 8fR3Y+pS7GoIR2gXgdNvzdv+l1XT3tBXJY9eqAoJKHxAsAxuHm6CZLtTPm2UE0T6U+uL2
	 T27Lk3MB8Q/LGOoB1R0vEd2kWBTrhHagTxhT6akWbHt75ZByxTHpohYajN8DCSYxq3Vyl
	 sgwrEEpp5aoRZXtn37WhDlPNJCCsDFeKZiJMJ7lN0xkY2mDUsojqwYYNAAf1pIYK56D16
	 OfmvIhhHqjOnfCsxS+GvIvJtX2LlyjRkvsErOy6v3I8vXGYkW7rToTYTSAeRSz+CVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKHpXBXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07518606A31D;
	Sat, 12 Dec 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKHpXBXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B5F1F01564;
	Sat, 12 Dec 2026 18:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100083;
	bh=J98oyVPK4hdio2pvryUN7O6Snef9mwgHRgJBM97Fk4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKHpXBXrsBHTwJPRrhguRcnhsQWnsIBtIMX7C7fEsWMDbKv9U+Pm1MBw2Acj5ZIf4
	 FWnqDFbNuNpB6jctyhqC9YuQEYRMim90saTYEXPoyS5TYAza7TaxONSPBW9zp2GsZx
	 xXf0pLvKc10bcvlh65CUGn72DdsHGmljVPlrEyBmcrRoKQZALhoJZWtnqysjzb4CI3
	 jp9IfF0ouIMBZ1v3MThxmeCTmHcmYX1d2I7+97BHNKk8DDhZ6lnMnDXMoQyiJK7tG+
	 WROmDoJ5zPmB6cFA6KleGHWGpYdj8li6uNpzd4PIiYGgkxZbsh6yRpNXqk5D7vJIH/
	 eu+pj0SkYXVeA==
Message-ID: <sashiko-outbox-265884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: reject CLC ACCEPT with version greater
 than SMC_V2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yun Wang" <arsenova@a7snv.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261212181528.2778191-1-arsenova@a7snv.com>
References: <20261212181528.2778191-1-arsenova@a7snv.com>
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
Date: Sat, 12 Dec 2026 18:28:03 +0000

> A malicious or misbehaving peer can send a CLC ACCEPT with
> hdr.version > SMC_V2 (3..15) and typev1 =3D=3D SMC_TYPE_D. Because
> smc_clc_wait_msg() only rejects version < SMC_V1 and
> smc_connect_check_aclc() checks aclc->hdr.version >=3D SMC_V2, the
> message is accepted and passed to smc_connect_ism() with
> ini->smcd_version clamped to SMC_V2.
>=20
> Inside smc_connect_ism(), however, the V2 setup block is guarded by
> aclc->hdr.version =3D=3D SMC_V2, so smc_v2_determine_accepted_chid(),
> gid_ext, and first-contact extension handling are skipped entirely.
> This leaves ini->ism_selected at its default value of 0, which is the
> V1 device slot. On clients with only V2 ISM devices (such as
> CONFIG_DIBS_LO=3Dy loopback ISM or any PNETID-less V2-only ISM device),
> ini->ism_dev[0] is NULL, leading to a NULL pointer dereference in
> smc_conn_create() / smc_lgr_create():
> [ ... ]
>=20
> Fixes: a7c9c5f4af7f ("net/smc: CLC accept / confirm V2")
> Cc: stable@vger.kernel.org
> Assisted-by: DeepSeek:deepseek-v4.1-flash-1017
> Signed-off-by: Yun Wang <arsenova@a7snv.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181528.2778=
191-1-arsenova@a7snv.com?part=3D1
