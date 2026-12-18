Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603113;
	b=ZHL8z8G//O4bSa2X0PhB/4AZ8r1Im0NL/zTPaiODuPSm+X54L2RqMb1uqWwE7hCwVCgN
	 QJKZN2mYaNwr/VdGsdGMehx5tYLCmgTSN6BXg5cSjxrS6GwF63JOlq3EKEMNaUjUkZ15A
	 +09Dm2YpAQta1LOsKb6VyQoFhwwgk31XN2cWmxPpEXQLgrNodmno9CZ2KrK/I9Hv8JHaJ
	 puBl9y+KOksxT6xMcZn9dTgfjGWVXWMbqPkqCUvOBirhROF2riXF4SOYdKA84QivyJFHC
	 azAoXWGKwwihiH3pQVJsq+gB3pFOiDlzfed/vq2ACYDGoj1uUPbBEl0L4UArJ++W32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603113;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ukz3UUsLwruJ+MCl2H/GIj2MmhyE+D9XAiRp3lkCg2o=;
	b=W2FOI+Nzz8VSahxJS8OXQQIK1D5lcAnCQJLuepPio68gnPzE+TJaWCanZMz24fcbSkg0
	 XlKA8zcilM/JfS/MmVNUNvBJrtuMaIsemHxg6lxfwtByBzgR8IyHtjdWBPvSCvDp25C30
	 QQ37QzdfoDwFa6p1HuRcnq1NFiD/hAteUA9DLwuTCywzn260KYYqWj8vr2Q9nCyjdKJrF
	 AHT7GaAlU70XefPaXqOWc6+hiHpNl2sJamdIQZcHx4pAtLekI0e+HaRSGUWKTzPcuQUNj
	 UlPStNvjqaiSx7Ws/4RtJwVY7PoKudCMRpkvOZ+MuIVjT8dCqW1PU4VLFpAho4Lz46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxyhNmmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E855E606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 14:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxyhNmmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86E5D1F000DB;
	Fri, 18 Dec 2026 14:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603112;
	bh=ukz3UUsLwruJ+MCl2H/GIj2MmhyE+D9XAiRp3lkCg2o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CxyhNmmZ96xggtEuqvgKx7TQllHNlVoSRhkA9AP88xiIeN7uPwx31q8b1Eap1cQ21
	 oGWKTdWkknu1CXLSqK7TW08E1B0BOMOD74qrG1fSkM7pN5M76BVc7cNVtncOLEvLV2
	 rbhl+Sh/KXC2KeEiSySSjyqLvTbxIbSfZQoCTXJCiMgHaGSfYIajeVLyO9sr0dxVem
	 BKMdac/W8Ye7Z0QX4FlbQCZfn+WelZ9CqvJ9TSQv4PRHCEyIhLG5FOGrZt9hru4W2j
	 tAYPj6MCSbyDTFT7pfUAZAkmoLMVA/fAuqV9/B9US7qef9VwiFRHM1m4eADen7Tyei
	 TPX823FKIE/ug==
Message-ID: <sashiko-outbox-277869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/cxgb4: Fix use-after-free of ep via
 iw_cm_id->provider_data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showrya M N" <showrya@chelsio.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218135324.6286-1-showrya@chelsio.com>
References: <20261218135324.6286-1-showrya@chelsio.com>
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
Date: Fri, 18 Dec 2026 14:11:52 +0000

> From: Anumula Murali Mohan Reddy <anumula@chelsio.com>
>=20
> Dumping cm_ids with "rdma res show cm_id" can crash in
> c4iw_fill_res_cm_id_entry():
>=20
>  BUG: unable to handle page fault for address: 00007ffc37c14f4c
>  #PF: supervisor read access in kernel mode
>  #PF: error_code(0x0000) - not-present page
>  Oops: 0000 [#1] PREEMPT SMP PTI
>  RIP: 0010:__mutex_lock.constprop.0+0x209/0x6a0
>  Call Trace:
>   c4iw_fill_res_cm_id_entry+0x94/0x280 [iw_cxgb4]
>   res_get_common_dumpit+0x2ca/0x4a0 [ib_core]
>   netlink_dump+0x19f/0x3d0
>   netlink_recvmsg+0x1cf/0x290
> [ ... ]
>=20
> Fixes: 116aeb887371 ("iw_cxgb4: provide detailed provider-specific CM_ID =
information")
> Signed-off-by: Anumula Murali Mohan Reddy <anumula@chelsio.com>
> Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
> Signed-off-by: Showrya M N <showrya@chelsio.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218135324.6286=
-1-showrya@chelsio.com?part=3D1
