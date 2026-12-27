Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380860;
	b=hvXk9XPW/8+zGhz1GfG2hT+UAUTH8uBTXekHCAVNPW81QoihE5FR8q2zc/M2n4RXJoH2
	 b+v51Amca5cgPcLeUUr0fKf3TF05ut7wO/H5Jhk/1AeyBk6jr+Une0XRLPpZAtpGkp+cJ
	 m4WHyPxQbySDvLSRf+X8mO6x0XMyorqxPFek6ncO3yTtImNtlkuoB7uxxnV2TvyFc3vlF
	 IgoG90GZLF9/vW6waOXWIWbWHneRHf5VopaB7JULStm9vuiNm3fN4eprCepimSkZRBMFP
	 USVpSdHxGaRr1+6xxLjZXJ5NbaIWWhQs7FoYgXhiZZ5zz+jmDichJMXG2+SkMm1E67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uRhBdtmKHGsbp/UIWwukt6nRwt707QV4SQiUIlUVQUE=;
	b=3pClcTl5FCXrqqrKIAn3TaFp/tjH392aPvZtMJXZsHN8isNJCQ6KRNIiD+l4wLkuGx/K
	 T59F2Q3lHgDnLgytzSgQQ0kyFBGacHXaNrG0mexNJmfTXMuyKcctdDuChmI3qkuneHy8m
	 o1SiCqAxvADnJPPAnu7dPh+ui2cM9RQccbHAwiADkZapbNUiMJEPRX9JOLGmJEXDKNdyW
	 yimR7P9C9h5BiKC5BVkbw+9lsIgXjwDxJ3XfRJnjihv2gDFSi/JdS9Spx9E4iRSIRXkBY
	 V63j79yw+kOCqF+NpFPiPlXMrq3Pap6N5pnf+4HTbLJN0r2U0Tqq574ooE/sWVcYz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYolzr9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB0B606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 14:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYolzr9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0281F000D9;
	Sun, 27 Dec 2026 14:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380859;
	bh=uRhBdtmKHGsbp/UIWwukt6nRwt707QV4SQiUIlUVQUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CYolzr9cN79jLdze8rzNFAqTSsUTK9R5u65d1fO3mFUm3/GFKGWRAaAUOJqwkNMf+
	 qau3vXYscnRtB11H5SVRnlFK0PGuETGveaxLVFJZmtvrIzmuhpot8nofIb/rjwjGIh
	 JHf8yPl7aKkABbewIamMEVfcudtWidm2KibKibTA7o6MRrwmguuY5Iz3TlPLAS+IHl
	 V17fr76zGXNtZutrQRUOgVgIhbacrCC34Do1m4T2rYKCcS6Z5+7Asu6oUhIgLnWsUv
	 eLw/tsA9fbj9x/AxKjUAN4iwT4//IPx6BoznCXc70WDyUNSopZSmra1ZJewypN3Wmw
	 UGr9WGMtuJLfQ==
Message-ID: <sashiko-outbox-289600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/core: Fix use after free in the PKey
 security recheck
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227140058.3384878-1-sashal@kernel.org>
References: <20261227140058.3384878-1-sashal@kernel.org>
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
Date: Sun, 27 Dec 2026 14:14:18 +0000

> Changing the port or PKey settings of a QP while its PKey permissions
> are rechecked can make the recheck read and write freed memory. The
> recheck runs when a PKey table, a subnet prefix or the LSM policy
> changes. The bug needs an LSM that denies one of the PKeys:
>=20
>   BUG: KASAN: slab-use-after-free in ib_security_cache_change+0x4d7/0x950=
 [ib_core]
>   Read of size 8 at addr ff110001119a2030 by task kworker/6:0/52
>   Workqueue: infiniband ib_cache_event_task [ib_core]
>   Call Trace:
>    ib_security_cache_change+0x4d7/0x950 [ib_core]
>    ib_cache_update+0x76a/0xb00 [ib_core]
>    ib_cache_event_task+0xac/0x190 [ib_core]
>   Allocated by task 423:
>    ib_security_modify_qp+0x1e5/0xaa0 [ib_core]
>   Freed by task 423:
> [ ... ]
> Found while analysing a report from slockdep, a static lock-order checker.
>=20
> Fixes: d291f1a65232 ("IB/core: Enforce PKey security on QPs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227140058.3384=
878-1-sashal@kernel.org?part=3D1
