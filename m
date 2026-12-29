Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549614;
	b=nIAHWkoScIQTSCFOqS0JniUq8BgmoCwULHR/1VS8oFcMGFvD5lUEraDgoakhgzx5zF90
	 VVeqb1QakuvHkM1ooJS0i6li11T1KTuF5Uu4nYISR/c8ZfExe4FD44mR5Hk7gIleYRHev
	 UffH1clKpLyYFSp5I856YgekxJDAs9dKrKEV7I7MbkYY5+VShS2+9SsjtXUSt7U2yVtng
	 iV9bT9wz5XZBGrsuA7SAWvwjo857GLENiNhvxGuSQbk7kC401KB+9ZP8Va+u8vv3ceI9A
	 ektxVUo2Sy3w0tNUWNpQ+vXgQ7zzVD6uYCWZNf5dpqhxzp4wDeEuiKkGfmVj/CqCT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AZL/armpsmnvLar4BaOUItna0aBzw/U1ZZxb7D9UksY=;
	b=VKh6CClLealmL+CGkjvVHR0RyXbYbspjHfaAKGpmsLJT7IR2AKkfiiKsebRaLPZWUFmV
	 CNtfa01oybg75QeWhAsya9wCxteUVmWtIC44MoxvQEp0+GyUTicQ58W/ZOb2qNs2joI25
	 6NnJmyQHU/ZkynjAvaFqKRj1gN3scQtpdtkNbCZSCqlcg0sSZX/EeyiJBJa5TRy6jpEPt
	 cc75X+PMdO4MKexcyvlJ/e9AV+M1RA0xFGiUZaJDEazgjWwI2D1A98y8/DQW+ZCIbRoqb
	 2HQkBmeljLUGloJYKrwwGiGQP1CGSEQI3T4KY3L+udhclBkqXkHEKVWiyZ4vupfEKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2bIkdRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EFE606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 13:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2bIkdRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04921F000D9;
	Tue, 29 Dec 2026 13:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549613;
	bh=AZL/armpsmnvLar4BaOUItna0aBzw/U1ZZxb7D9UksY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e2bIkdRUn9KjQHYS28Y+QrNZmpYFZFZBVVegjIVwUe/zVTACVukfcU0N9kNz26OAp
	 TjU57qbrDXpxeycpZ1iOSxc200uuvxuk2m+/injZ4sh5k76k2j5VWNZgA2i87TakoZ
	 a61cOmM5OefYa4scX8gMwfAN3gtpx6tkLu3ivjxlo4f8aNWdtNuaYLY96CruTPOx5+
	 Gao5Z5LpWVZ3FeMhS80MTg1FueLutCfLkQE5uSy9Bx+Z4g60RurAM3sUSgF281dMgj
	 8yNHeyTCNTCMy+49/m05HQiPPf2FT1bENIvP5fR47sWNahpy+wC0WV2+IDn0Q62wNz
	 qx2AuQp32pf4A==
Message-ID: <sashiko-outbox-291566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/siw: publish a new QP only after
 creation can no longer fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229-p-04-v1-1-894d9ce281ff@akamai.com>
References: <20261229-p-04-v1-1-894d9ce281ff@akamai.com>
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
Date: Tue, 29 Dec 2026 13:06:53 +0000

> From: Shahak Morag <smorag@akamai.com>
>=20
> siw_create_qp() still inserts the QP into sdev->qp_xa (siw_qp_add())
> before it writes the udata response. If that fails (udata->outlen too
> small, or ib_respond_udata() faulting), the error path erases the QP
> and frees its queues, and the RDMA core kfree()s it, ignoring any
> reference taken by QPN meanwhile.
>=20
> iw_cm_connect() and iw_cm_accept() take such a reference from the user
> supplied qp_num, and siw_connect()/siw_accept() store the QP in
> cep->qp. A local user can stall the response copy (e.g. on a FUSE page),
> connect with the QPN, then let the copy fail; the siw CM work and the
> cm_id teardown then use the freed QP.
>=20
> Only reserve the QPN in siw_qp_add() (xa_alloc() of a NULL entry, which
> xa_load() does not return) and store the QP once nothing can fail
> anymore. The existing xa_erase() on the error path frees the slot.
>=20
> Found with an AI-assisted code review.
>=20
> Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
> Co-developed-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-04-v1-1-=
894d9ce281ff@akamai.com?part=3D1
