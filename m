Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749844;
	b=QKSuyMIXGjgE+NbqnC3GcMubsIoSek71+XX6WPL5Hcsp4vASNeOb2B7iMQWR8BZdptDB
	 83a7iV0IKh9o4JblUDaUrhf4Pd8rczHsxVWdp/fjhnUUjg/QUqDP/vglBNv+U3X2en9lf
	 ITpSgeL0KXtjeBSVb/AybsavuKFyhZIzcD/K9ZqTfYL9HDpVuFFXNGJz6fVm9l5UV315k
	 Oh2vkqMpUkZHYT/B03A4SKWy1B7PSjvwBVGpMUVzt2GiH7I1dMtXQLLFep4Jmj6FGXNMY
	 JlxuqD7h7okRzvVeFQ8kkzirOPsByFgPJw/SlT11GjS2kwd6krJVOPUmnXRwyWYgUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4CUKEhHHtf7ZHpxmLey4l91/gbK/uQl3BpAY6LTSlRY=;
	b=nAcQvi7Tt/DPjT+yhJDR8ZH6OZ6KTDgAq2VaFwh7H/aPm9pvBNl2xXZpligd9Ojb67Id
	 LEKAAtfrCeCgTGS91TCPqbP0epiBPYZ3NxKsmwrtk10qedBN+TVlyJ3za2PiM+36xOO62
	 k+PFGT0yD0UTZZxzN8PHh8Dc974U61K+dw4d5z1A20XL4v7U5IPyIANLHaDtn+LSHtN+H
	 B0mtzLQhvxZiHBG4RDn1kIX2ihnBwpjpY04xMO49nS/BzM/td8Ii7YMJ2XI4J3NascNXo
	 pL/6j3gkODDYpQgyvmKM1UVTBtX7KzSrOkSJGqLwYpDCnaGcnJ8YBInttVtT3Ch56HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6UwTo6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29B4606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 17:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6UwTo6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B15A1F00936;
	Tue,  8 Dec 2026 17:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749844;
	bh=4CUKEhHHtf7ZHpxmLey4l91/gbK/uQl3BpAY6LTSlRY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W6UwTo6sAFjiCAoYwha64KggLO6ESispqB6a6pZimgCHsVzh3L7R+mQlhhH2PaEPC
	 7toGvpdCjkneikWVszW5yIGiXi9K/DddFuDFAft3T8U4BjAAQ6BYqccMvGy3mxLcWc
	 k1m0TL5FhIeWlYIoYal9bYbotIkKXfOaHVgxM8PbGCInaemUCA011pPH+wYV1pIIJM
	 VKWAc9LtT3QJBBbiYICr11bd8lG93dz3XHtMq1ypLRT8+wXkY+x1YWvf3nwbUoiQXD
	 7XQFbC7V4Q/Ifxa2RHZf2H74qxNlX2cG/1E6fqieQF+/W9Kpq9DiAyJwW1GAPK7Mbe
	 oK23aXXlPo7Tg==
Message-ID: <sashiko-outbox-257144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next 0/7] RDMA: Introduce Completion Actions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Margolin" <mrgolin@amazon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208163818.18476-1-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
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
Date: Tue, 08 Dec 2026 17:10:44 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 3-7: no issues found.
- Patch 1 ("RDMA/core: Rename Completion Counters object to Comp..."): 1
  potential issue (1 High)
- Patch 2 ("RDMA/core: Allow work requests to trigger Completion..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208163818.1847=
6-1-mrgolin@amazon.com
