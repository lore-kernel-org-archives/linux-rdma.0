Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412082;
	b=WejFZjhYONMfdCsuQN/2weATurEcU+qAyGOlAKkwT3xTq2yVM6yEDTEQ1alDfxP04vJu
	 vbhL8IZ9z2vtJNzj5Cv8seCJRKKNx68gH+fI3ODlPimcVFjy4VaE3fvbyqqJBPdcqgilR
	 PQopVyk9BT2TYsFxkVDb365XcggubIxYK4oRK7xs/U+I5rf1ar7v6uBQojBNhKEtmMeVG
	 QjYkKr2H9i61it4CH9uWih+M16Fa0vrnZ8HCM3JJhb+9xAlH32ll5+wvTZ0rFMgKbh9mQ
	 uZM4EEU9Ovfd5IH++lGzlHyTvJPRgr8gxooZxoHhDbmfBdd0BGXCTZJnd9JpLqnE7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hpJEVP1/vcEYqqvnpEQvFl6Vf6CoIhp6PZmVdF3DLTI=;
	b=vkYYtI2b/sx0yuyUb9O4AlXgiQHQFAYJZ5tfl7qtXOioecdha5iyKspR7OVlqwhlVp0l
	 MzxyBMqx44L+MjRyD9P34z3UhcQhcrMdRGkReHe1nOW5Dl0WFuyNqtt3PZDtZ07wf5ltD
	 04GkMOCFEWHje8y4XXJ8vAPOm8AFhS6NQsroQXQEvrdvfa2OK9vteymBqpaw852ILoltP
	 K3HzPsmdsN+oN650niobNMoChm1Lty2QDlm55g08+FK61jTYLsPGeyY2RGL3wG7pGuGiI
	 Sl9l1lSLeqFq7PmbNDF3AqE9EyPCTkq3MTXrcFFtc4w7cVjbvUiLspmckXfsjLE/cMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQ+bSEOU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405F7606A32D
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 19:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQ+bSEOU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB21C1F00A06;
	Fri,  4 Dec 2026 19:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412081;
	bh=hpJEVP1/vcEYqqvnpEQvFl6Vf6CoIhp6PZmVdF3DLTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQ+bSEOUsxKMmITrG4xASbCXVUOlUWZ6yVThgA0qFw64YOclhDxPxWJ+3FtZ5/94C
	 NC4dDVVCWV9rZ3TNzOLRr10X/eKbrd4wibc83ECfrL4B6VulA0MXoxik5eJx4+vKzf
	 WDkEAnfaglpmdyA1CIDG5QPEfKiJfBs1owh2zsY2HTOT2DL7fX0cIfOQvbV46TTFIi
	 j5aexJrUjef6oe5F+AhgNSWPX6w7iESdQb9pvQmwlH3zsR/z7RRDfalKSFcsOBksRo
	 LGppwMEDgs/pMTO7l7QDr6IwCsKxGsn8gH1vfWWgEanwMWCWZVqZw6cxN+akDf49QB
	 tPeAPPUOHkYTw==
Message-ID: <sashiko-outbox-250527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] net/mlx5: Use generic power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vaibhav Gupta" <vaibhavgupta40@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261204185308.6819-1-vaibhavgupta40@gmail.com>
References: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
 <20261204185308.6819-1-vaibhavgupta40@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:21:21 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Switch to the generic power management and remove the usage of legacy
> (pci_driver) hooks.
>=20
> Signed-off-by: Vaibhav Gupta <vaibhavgupta40@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204185308.6819=
-1-vaibhavgupta40@gmail.com?part=3D1
