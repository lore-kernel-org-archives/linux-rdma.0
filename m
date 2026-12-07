Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674907;
	b=Cl5XM9s1xWAwEgD5kKyxOjkvpgpEv+Zq6Iza9X8dQZSW4tRmQOtwWH+B2GDubIQ2BiMt
	 cCBv3D6GbS0N3zW6G2QmRrMY4JJtAuG24IoAWFZD2meHDGFQqZai1HBCQfIdfJWmRGbcQ
	 6ktr0I1/7udiNosdGPeO5I429uWJ+Z/XzFYa3+lv4nMvX3gLsAtWRd7HsqvOqrKBWOfpO
	 0NdN+FyGH2vVucS6ApdBLsUDzeuh5r8bo/Pbrizt61DM/Widxq/uA12SKyUM7uTS2rr3+
	 VDDjbFo5eSCaOMSua//Bo5iNIRDJKhvKl+6KTXeXLUwW7huclJEV2OhuH/OpZ+e6ymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v7L3uvWt4xrn3Cati2YYQAYx5zfWaGlJlG439NtvdDs=;
	b=RpErqp0jVDdaDWGk4m7C2KtL8zLPOVXRROoXW4Y233pyjuBLmTaMpGtvUR7Fd0bPbrSP
	 fZ7A2m/PVtOVKVsZ6WBAR4W6w2khZ3hidRX0nV8Yc2pdO6RQYkR6uvhdfzdF/iRusTFbg
	 Y3ytLrMttTJFxBvSdr3cBsvMJAD5fEc2wyBvM+Ik6xt2AAW6462ut4YzEJf6PXOja0Y8y
	 5zE8NnpINKzK75CeWeZzg2Uc5r7edoWqEdgh+StqYkCuDFBdBbh+ueAHPNg3LuldGZCND
	 bdGMEQh9ghm/YOCeHDoF0RMJ+AeZRPVc+4g1Xv34AgypPDxJWkUNILcaWVoKliZk3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ6C5Uga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A5B606A335
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 20:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ6C5Uga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0190E1F00936;
	Mon,  7 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674907;
	bh=v7L3uvWt4xrn3Cati2YYQAYx5zfWaGlJlG439NtvdDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZ6C5Uga0v8q9iGYn9icKZD3n9a1/vBuqr9oASzHhRYh+LU1qdMmLS5kgpQHH7kVL
	 YUrrcmuOsczRZDqziRwh2j49nlr13iRa6rJu7jFHjq0RUi1Df9S2hKHws03WT4fccR
	 i82P9v7H3qfL6sfh8vX87qfaeHKnHxoVHIjxqQf7Rwg25e7AQquXkeV3mexVlgNj/z
	 d/own3lFvnu7Av0LeWf79qrqj2wdq3j8YQBt/gr7DhtqKHxw+vWVDN82lRY0pU4yLH
	 mnAblp6Bq/dM/lSJOT0pFEX2GsvOloiVyazYasdqkHN6sMfWdTixLuOTgcxbjmChXA
	 Rpd7gDZFCz+pA==
Message-ID: <sashiko-outbox-255006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/irdma: Fix PBLE size overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207193113.3151137-1-jmoroni@google.com>
References: <20261207193113.3151137-1-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:21:46 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> get_lvl1_pble() computes the allocation size as total_cnt << 3 in 32
> bits. Registering a non-contiguous MR of 2 TiB or more with 4K pages
> makes the shift wrap, so only a small (or empty) PBLE allocation is
> made and irdma_copy_user_pgaddrs() writes past the end of the chunk.
>=20
> Fix this by doing the shift in 64 bits. Also, have irdma_get_pble()
> reject a count of 0 or a value greater than the PRM can ever provide.
>=20
> Fixes: e8c4dbc2fcac ("RDMA/irdma: Add PBLE resource manager")
> Signed-off-by: Jacob Moroni <jmoroni@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207193113.3151=
137-1-jmoroni@google.com?part=3D1
