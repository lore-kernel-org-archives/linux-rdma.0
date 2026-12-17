Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533955;
	b=LpFAQs+CvCoapkmwZ5gH0Yh19VljtnSFJ3vuWdgqX4pSDWp9Bk6J8FL42jlS938SOh+M
	 Fw7c3FbfwVMxpz0j7FRdubSu3yUIk8xMqNndB/JS//AQTzcca67Fg/b9CJYXGaeR7fbCm
	 iQPxlpUH7aa6PHljkKgUQLphcl81XxZ6RT9QiHMgQMc/j+vXz6KYNkx2SH1McWU+mFv5O
	 oQTn8FygNf9ZcbDXx0uGWzU1upfcyjb5ChGaC224qsyZViWlsrktXpmnBYSJltYFcq8+W
	 NKCtDISGMZhLq3diyY267gfrx/NWrNMKmxfnuwESmXyZIQCSMMv5KZu0feZ0nrPY7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XEKOgCZ+Ad8i+BudrZG22IWlV9ErDERPPBR4yd1mxkA=;
	b=NafluN2JrZbvRzVXgD4pjKkI2tryWai49jrivHvVvfD/ufAuIKLXYsI09nC6n4yvrqpY
	 T9U/9BdeuYmh1UFTZezr2kgp6TOlcFYSiyxxTaDy3n3tio8uO6NwfwOjQjzNdzvyl45Q7
	 Iktdu+RPZkciQaSF5RjsGR9E104QhGt34fey+quVT9Mu/BkdBfU/MEr69b00mHJh8QtLZ
	 kWxFGxg0uXzycgadQYaRsdTnImbFXEuYK/GmwVeXZxXm084dFzT6AZYZqKH+mfHKDHe+8
	 I9qX2FZPgijhMoe62U1AIzjpIu1/fKRfuOlCzX1+Gk1mfp3qtCF0S/HmEQkYYfxNbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx+y5Buk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE46606A6AB
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx+y5Buk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75431F000E4;
	Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533954;
	bh=XEKOgCZ+Ad8i+BudrZG22IWlV9ErDERPPBR4yd1mxkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dx+y5BukeP8gtBob4qdwn07ukjkefBA+IjIdikhsKlDp5sbdRO1nqCm2qGEqYQ3sN
	 MrVX8HXMZyzSNIRwmcgC6Nw4GUamM3uwUtGxw2ZF17J2aHece7uya9XthQD7/dGRmw
	 dvBc9HlwtUgY1YRp6rFDh11R1K0Z6RNHW78kiCgt1xgoOa6J0FaiimOgUsMsnMeZJv
	 xXtY4fm6N4qE1/1nv48HjbffDia2Xq/33DG7W0vdnAh/QuPCcrBYDLk8dSv8r1kXmp
	 pm8YSv8B8qnPG8dQeUqgfC1divIDpj7N7swD+MmsYXZax58AX6owQMFwkTYbVSrSiL
	 Uksv5cRxTOGGg==
Message-ID: <sashiko-outbox-275969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 04/14] RDMA/core: report the reliable
 unconnected device capabilities
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-4-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-4-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 18:59:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/core: IB_UVERBS_DEVICE_RU decouples jobs against
  maintainer objection
--

commit 5ba2b500fa2fbcbb3151ffcc0f1e1e0a4d146ec9
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: report the reliable unconnected device capabilities

This commit adds device capability flags for reliable unconnected
transports and exposes job, job key, and address table limits through
ib_uverbs_ex_query_device().

> diff --git a/include/uapi/rdma/ib_user_verbs.h b/include/uapi/rdma/ib_use=
r_verbs.h
> index 5653015946345..46da6d6850800 100644
> --- a/include/uapi/rdma/ib_user_verbs.h
> +++ b/include/uapi/rdma/ib_user_verbs.h

[ ... ]

> @@ -1370,6 +1374,29 @@ enum ib_uverbs_device_cap_flags {
>  	IB_UVERBS_DEVICE_ATOMIC_WRITE =3D 1ULL << 40,
>  	/* CoCo guest with DMA bounce buffering required */
>  	IB_UVERBS_DEVICE_CC_DMA_BOUNCE =3D 1ULL << 41,
> +	/* Reliable unconnected QPs. Jobs are optional, see max_job_ids */
> +	IB_UVERBS_DEVICE_RU =3D 1ULL << 42,

[Severity: Medium]
As reported by Jason Gunthorpe on v3 [1], should IB_UVERBS_DEVICE_RU
decouple jobs as an optional feature signaled by max_job_ids =3D=3D 0?

On v3, he objected to reshaping the UET verbs model around non-UET devices
without jobs and suggested exposing a singleton job object for devices like
EFA instead.

This locks optional jobs into permanent UAPI and propagates optional job
handling across QP creation and MR registration in later patches, so it
needs explicit maintainer resolution before merging.

[1] https://lore.kernel.org/r/20261116144830.GN2532299@ziepe.ca

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D4
