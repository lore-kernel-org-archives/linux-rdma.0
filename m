Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562161;
	b=CGxUlKv55F1JksaX0gXMovCX+IuI90W/18Y4ybjafuRSrzR9O0sYfynOoVsfi3PgM/b8
	 igsrtpjCvpqTWrXV6NbMM4qPcqGjwkXf/IP4rseu9TAGvQzaAAMiftzWlotD0TGIAqrcb
	 9Ou83WP4WfAo70T3OHLa8Xr+nh5ckE0gL0PmxAtYnnPjxVeKwnRP/Pmk2xc++MMV/NHDF
	 WjXZUyTS5E7WfPr4C9vENQEn/GT3uU1Nb83b7REOFzDVITK2tDmG0uN3rSKCG1R0kSJn2
	 YpV8X/MoB1cJrJJWaWqrtl4LiNIFNzfdH6UxvB/ZE1nSnAcmlUUrSeozt9YADVl1X6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CCQ1AhwJwRWXMriHpgyU7PSgaIVribb9wv25y/6okDc=;
	b=lc+F5i415I8YZcQP4CQRGIbno8AX4Zeo+DDteEn++fiBOy/p4YI/qyDoR2im9pV4Li9O
	 /m/4B09poKr1GYBVX2KyDb8YHn3i32vYO/3rY8ohMnvJ/FFDa/NZnbcQVeYBKCa5X0iFC
	 nUT6tAOQF6Nfrh+hO2tehJusRi0MVpv4IGl3XsyEsT024ImmZs8/yK5SfKzhB8WKMsarZ
	 l6orFuh+Fq6x1oz/lVO0n6kk5BsbWsOBtHbAsJpzEfMtHSTB3bzXRc7NupL3oOjRkelLw
	 hQrup9jv3sn6iLty0VMLQ9jFdubhyvxfSs8cYWnYP6WQtKLRdWJs0N3phuYNOmCpd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMQVfCJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB21606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMQVfCJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF711F000D9;
	Fri, 18 Dec 2026 02:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562160;
	bh=CCQ1AhwJwRWXMriHpgyU7PSgaIVribb9wv25y/6okDc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eMQVfCJkf07bcClKOXgJ8C3c9SEKYTboiwWeNige7s0COd1JBWE/Ge/+Ifh0x3Awz
	 LPD96Y//ZN0y5EY0v3r977GFUxFKRu0o4wiTejfPxcdxx48VzrY69QluxgHfP1Qduk
	 jZd+zfZEew7932Di2Ze+GqKSG4XB9VIIk9dVExqHaOAEKgXWYIOiAWPu1aa1GMbDam
	 okARIZUkzhA0pjsplwMUYvVSftW70hXZ25ezV/pMTPXHtSKxpm7qRJCp4zgAjPIgLE
	 pzSUIisb24dTPrUihOlcw4S1nx4s+Xm/KDqNuiTlwnm4/8FW9hkI0I80qOm713PULd
	 ZURYNU3BqdrVQ==
Message-ID: <sashiko-outbox-276591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-rc 0/4] RDMA/hns: Some fixes for hns RoCE driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junxian Huang" <huangjunxian6@hisilicon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
References: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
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
Date: Fri, 18 Dec 2026 02:49:20 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("RDMA/hns: Fix hung task in drain QP flow"): 8 potential
  issues (3 High, 4 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218022341.2029=
344-1-huangjunxian6@hisilicon.com
