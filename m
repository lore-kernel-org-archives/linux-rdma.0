Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206341;
	b=RrC7HxAHBEiKD5D9vTVBO4RDOe4HxQgSJLLuvG3QMkA+gs2AJhwiZMZCMaSEZ44oQLq7
	 51slUXeuCoCG03R7lU785GzI7KjTz5pts02UnAavMJvcMRa14MFkNfmR1IuX5klr071BQ
	 GcIRAaYXZrQqeqVlTvCvTowFjNcU8SdBUdAGs+zMUFbMvBSfLA2h58vn6su/c500UB0Se
	 njw0qzTSB1AkhoCLJxzva1kvoaJ/qQGKxD4QHixo2CTB7ckalvPKLDfcXTMjwUj5SLKQa
	 +xW3nFb7rDAXI69En86m/IKFLs/6TPEbklW/eePsqtHNevN7IUsj8FG7PWMofA1kV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3H7WVUFRq/ZLx4Q4F1/xfeFJYGqNrf8R5meBjflYFrQ=;
	b=q70OIi+y/fQB2E+sP82+VFnf18U+eHMkDFGUuwTV2Hz2i5zv1Diot6ssamuQUVQ0wluj
	 ACwLFrSk2AynPiJSx8ofBhQoob7kPPu+oVe61V2Xfg+OMUSV76EE/5F9V9QKPRWGmkA8l
	 szWzJP8yALkiE97c9XArogcd+UM332u6fPp16rVqsDCR8SC9F9bbTn9rAa8Q22o+uIwZV
	 Z7aMUFLVi2Co73cTyJMCyCu8NNdRWSlC48lNcr3/Ob478JYFn3DDuE6xpX6YVKRcrCsNX
	 NWpXiOIZysv2A8rT/m0B1tk/VZt15QJL3rfjiqphU062Gs+ZnDLPYxVdygU+mK8JE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFrWvgvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C5E606A327
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 10:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFrWvgvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507621F00923;
	Wed,  2 Dec 2026 10:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206341;
	bh=3H7WVUFRq/ZLx4Q4F1/xfeFJYGqNrf8R5meBjflYFrQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XFrWvgvgGISl/f2V6a5dWQt1ohWMi3vBuSAmacXnBnV6i4Gzadyx5yuE8+dkJbhmb
	 AudPbPwUSWyqIOFJ/o878RL0MR6E4Kq8I/KOu5+iYJFNCv/E/gy7WlNMvpw+C+T7td
	 1S4ukJMa24IxAUVQnGvd4NIuYczFW+aDqAlxdg7qqkpP7Zu54gnlTIzKkt0eddVlil
	 1xl2hzQpl9oFhOKOMMz08NjA//qdevWGAKuiTHN91WTRiabpLewBQzNNJc/yNg3Q+W
	 FQZi7fi7S4KgunXeR/GUJ+/BscfhoY5KcrQ9W+xRP4egyXa1ODyNDeP7N2+i6wdhic
	 wezbzwXK3M4mg==
Message-ID: <sashiko-outbox-245399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/ionic: Revert the admin queue timeout
 increase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org
In-Reply-To: <20261202-b4-ionic-revert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com>
References: <20261202-b4-ionic-revert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:12:20 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Leon Romanovsky <leonro@nvidia.com>
>=20
> This reverts commit f3085f053e5e616e301190dc41c8c19afb953038.
>=20
> The RDMA change raised IONIC_ADMIN_TIMEOUT from two to five seconds.
> In linux-next this conflicts with net-next commit 54b7ae13fea9
> ("RDMA/ionic: Use the ionic command timeout for the admin queue"),
> which removes IONIC_ADMIN_TIMEOUT and uses the device command timeout.
> That timeout already defaults to five seconds.
>=20
> Drop the redundant RDMA change so linux-next can take the watchdog
> implementation from net-next without a conflict in ionic_admin.c.
>=20
> Link: https://lore.kernel.org/all/aw2ZzMlBrkJvRd-G@sirena.org.uk/
> Link: https://lore.kernel.org/all/80ec6718-608e-4d50-9d57-931be204737f@am=
d.com/
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-b4-ionic-r=
evert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com?part=3D1
