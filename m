Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333335;
	b=yFlIzSVyKc/1ygLsBlQSceahcx0UgHmUiQjElpaCIcDhMMNsHjXg6VRh3QPTEVDDh5F2
	 +It3hHSgBF+uks2UT2wKLSmEIA49N5Aa/os8qpWX/pxqX7fafT7Ei+OLOUEKrN2ii5p4v
	 vcBgjqdhgrRZjipgIlrYaz9QGr9q1Cuj8wulkunL0YBju7vTOfH5JUuipBRtiu6ntScnK
	 MSoCiYWX2F1VUj0uNPqbrVJJnxtq1ZuKbCA9Sx/SqCHOaCBGoCi0DhS20ewnj+9cCLk7g
	 AKS7N8+VCsDNcMdJD/uSfGAHpJf0cL2Gui7weSKkOxrWHKcvpJpOmvHwiNbZ4tP1ByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAIurAUiQz8MlUZCqr09N7oNVGCiScVViWC45af0TS0=;
	b=qtSTlDli4KVo54uNYmBnXXdCMiqUDnHSbNwOf5HJGiZQhy9quBo7dGI+pcbMgBOO2CC5
	 NJrR/HpUeLI94A1QjelfTHG8G6qcYTlBBNFGf+HaHEdMJkLNDypZAeEK5Hm3HsZn1xxtj
	 Cz82V0eqWU0IA4UR1dULTtU5Y1l1fqjSkUeGELFfcht0FUNdt5ErC7qVNnkV9UtTfYXRI
	 1TdU83FJdMwrGjs0CeZDd8XOeJzS5IAMJp1Uw/q39Y9DDCEGSIAmg2cbFqUkLd6OZBElc
	 6zL09PjtkYbjIgY8f/eBZdfVQzUK3KfuqlcBdh5aaDnyB6if5cbY3eoxEFUIKu9q2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbIkio3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60263606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbIkio3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF54C1F01564;
	Tue, 15 Dec 2026 11:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333334;
	bh=wAIurAUiQz8MlUZCqr09N7oNVGCiScVViWC45af0TS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FbIkio3quy/LiuNM2DST/IP0owOO+IkWjPAMc6lvU1bLYbnuwBB4IWVCKejgCsoxN
	 cFzO1sw0WIZnUNyjlWzOC2j25UDEFaWDiY7AYsU71iD8guhj/GFcmpgV+VP9fT4BJu
	 2Ltztucs4Drh69PO6oryd+eO+Sp3KyvtlhX5SlLqhaObjaoEn4G7I3xj7/EnKL2Xyv
	 iW7QgL1wUDAM4bCIA70/dAqvk7cA6wVqs9WKfr7Z0KRNkGxERdV/adfY4YmS1V5yKE
	 n3AW9tdT+rusPFTWfXmqtpyYctp8CkghE/HR44zVJW6VtblljeVqmJImginqo2yK/t
	 CweFA+IrFeS4Q==
Message-ID: <sashiko-outbox-270469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/uverbs: fix WQ lookup leak in modify_wq
 error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215111019.27806-2-mjambigi@linux.ibm.com>
References: <20261215111019.27806-2-mjambigi@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 11:15:34 +0000

> ib_uverbs_ex_modify_wq() takes a reference on the WQ with
> uobj_get_obj_read(), but an out-of-range curr_wq_state or wq_state
> returns -EINVAL without dropping it. The leaked reference keeps the WQ
> use count elevated, so a later destroy_wq fails with -EBUSY, and at file
> close WARN_ON(uverbs_try_lock_object()) in the ufile cleanup path trips.
>=20
> The bug is reachable only on mlx4, mlx5 and mana, the drivers that
> implement modify_wq. This was found by code inspection, not from a
> reported crash; reproduced on mlx5, where destroy_wq returns -EBUSY
> before the change and succeeds after it.
>=20
> Validate both states before the lookup so the reference is only taken
> for a valid request.
>=20
> Fixes: f97442887275 ("RDMA/core: Sanitize WQ state received from the user=
space")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215111019.2780=
6-2-mjambigi@linux.ibm.com?part=3D1
