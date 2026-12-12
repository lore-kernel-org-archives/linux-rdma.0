Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046889;
	b=Uis+7opOZJMPT4pH0DsqIaJKJ9LQDCleLqepmCaL8EL7eU/+mztHps7owA4XDhFHU4J/
	 w0v4Wa5LNkJonzukwrf7/fvKhxwPbxI0S8s80w7Xgxzey4DeeN7SIMOMbR5W4eqBjGS9u
	 I862ggm6w9SdbkRwmmsALwIVBnDfePiACrWkp3CTgBfwipsKip+QEKa17xVAXuwVYQ+nb
	 G2cuB0tWuAUbO3AS9QJaHRMUIqfUD/C2fleOVbB8F/6k3sXv0Bj904DD1Aswy/WF63l8k
	 XAOtdbYOBY+L/DziOVfOYqEwYdUAjVZiAJwBOoWQAcVOIyH5j7yE4NBXXP7u5MbpHsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i8lynCN2SU4ytPx5TCkBZS5s3RRUH01OaNI0hy3Ne6U=;
	b=dBgxocC5tCAv5xXpeR+YXQAzZVG+puYuY8gccgw6sDLjugc6F+XB2xLkAifEYJB2407T
	 JS56v47PdZZ5IvcCxKutp5tFGX2YIOJWSCAdqSwIyIdzK35Mxb595aGQqDv9kV974Gbeh
	 fvQ6HGcdBTj2NP+VSctrpxCeK0SxohAOERJYajh3570HEyZytcyXZE3dgpRKSqCff96Kx
	 Xn0wmX/tk3y/xx8m7RP9m+eLXntkju6JgbWoEFmRLSxzKCYF40x6zHZQIuwv4ffphaDe+
	 N+5aJRIoLEeHtgoZPt3oqCwGLd5tfQ0GqZoPNQuMWuRZ4+wrc0L8n+O8YLcENUBOu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCpQl3TR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74467606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 03:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCpQl3TR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9D41F00936;
	Sat, 12 Dec 2026 03:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046889;
	bh=i8lynCN2SU4ytPx5TCkBZS5s3RRUH01OaNI0hy3Ne6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DCpQl3TRdAVEv3wwmJWY0NW+ml3UG18N14z/wEGGQ+nM/yOWP92oZVSrBwVcrILBU
	 HiU/3dz+OUQ+aJu/YWxgdPZX3+ZRmI80iBX0LIQbF1tCPkJdUd5gIZFYJBic6RYBGM
	 KFePhW7F7KHma7y97XeP31fDp5f6osbxVV0fjV8B4RFkXyAxldCQSF9P10EeJqSUiH
	 S3Yczk0i+fgECysuUACKoYy0YqAB+ftO+jm9b6tw0xbp/lpUnTBZwrirSPlhlltBxH
	 msZGt8KwLhi1QF5T6fTZV9fCUDluRQ5S9kTG1rAoReamrBcrQek/MU4835rJV+j7Fv
	 KXYt/KpMdEvUw==
Message-ID: <sashiko-outbox-264947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-rdma: reject inline data on admin queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212032435.8982-1-bugs@stellman-greene.com>
References: <20261212032435.8982-1-bugs@stellman-greene.com>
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
Date: Sat, 12 Dec 2026 03:41:28 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
> doesn't check whether the command is on an admin queue before mapping
> inline data. In testing, this caused a kernel Oops in
> nvmet_copy_from_sgl():
>=20
> [   37.875755] Unable to handle kernel paging request at virtual address =
ffff700200000000
> [   37.875758] KASAN: probably wild-memory-access in range [0xffff8010000=
00000-0xffff801000000007]
> [   37.875760] Mem abort info:
> [   37.875760]   ESR =3D 0x0000000096000005
> [   37.875761]   EC =3D 0x25: DABT (current EL), IL =3D 32 bits
> [   37.875763]   SET =3D 0, FnV =3D 0
> [   37.875763]   EA =3D 0, S1PTW =3D 0
> [   37.875764]   FSC =3D 0x05: level 1 translation fault
> [ ... ]
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
>=20
> Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target dri=
ver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212032435.8982=
-1-bugs@stellman-greene.com?part=3D1
