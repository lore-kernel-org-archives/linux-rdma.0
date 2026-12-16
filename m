Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411535;
	b=SB+BjA665I+yFaFfAa0kFzNFBJtS3dQMNO912BmOhpzf72US6a+8CCD9WoAoBmokHgQI
	 Qs/cWaVL0cdLMAERJg1yNPA4RpTQO3NdOa3M9Hpix+Fzx0bgSXvJ8mqLApkGME7wKnWq6
	 leIz8Fq1uRjDSGAH2qbw9NZTO6LRXfQghoShyrZDI2Kst6x/IQ9TMwuT2EC2Uht8WJC6f
	 bkwJxo2Pw6H97B1FrI+Sfjln84waT5jIo7iYg9yHlkiDBG5H6/3QQiyI+G2mfb7xaeawf
	 FtG1XExwov0d5EuvbFajUsapYCGriVx07ug7+VdwuOCl4rm3X35yHwh8dkM+K9GLMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DbzuT/KukRYz6+dU0bjh6Wz3aFsQ2mIX3/UQcs4ZQFo=;
	b=EehW69HJIMnr06884gcm5MsvVVsLvn/5XSq17eeOAeHvBNkTDFrEHhXBPy44ivceVpMU
	 XxomnsDyFpmNUyM1L4qpnFVQinfLCeSIlLE0zlSoNBHXozfi6uGiuO0qiFBuTYqopNQHr
	 RQxFZBlwyS8SP34IFuyOjwN1w+45oJZGrCIOYRbfdfIbaWJhhkZroih9pu/VFe2eJabrI
	 WlSKim6DUeN71+dYCigTFTtd/VReATBx61xpYuB4YPOiu/tXvzYOefaF2DtvjgLRekdgD
	 29K/QWE021sZ4u0dt+WRRBb6+HRBBI1iI7hov84YMkFJ25WIEaWZFVpRCka7Ow6qEyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TB7SGA/Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C36606A326
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TB7SGA/Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286171F00936;
	Wed, 16 Dec 2026 08:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411535;
	bh=DbzuT/KukRYz6+dU0bjh6Wz3aFsQ2mIX3/UQcs4ZQFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TB7SGA/Zpc6/myEhhItDlYkqxk8t6oIwkOqH6dZvI9VCJsaUoDy2urOZ+GH+jzdNO
	 cFEbcpmVYhIzB/I1QQCOaEGmfMdcABHSb9qLxVoc6r8KxlNGwHcGw2KBXyPOjPQO8d
	 wcn1SdwDJvgn1sTti4ZJmQOleicfPxuwZ9Qx2Mh/ybbDmeaZjPhebMGrmfs7HP4X1H
	 J0ECr14UytTZ3UNBK4mF3L0GyaoR5iJUZSroiG2CgvKnCGSx5g681xA7poS8jnIrbs
	 dTEz9exBbGlPr4j6L0tJF8w3oelJC5ycEOBKI5Xo336j0SPRt4FKPbnLK8hmx0HrYh
	 dMmqYJrOS3qtg==
Message-ID: <sashiko-outbox-272594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V2 0/2] net/mlx5: Add controller number to SF
 and VF phys_port_name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215085734.835083-1-tariqt@nvidia.com>
References: <20261215085734.835083-1-tariqt@nvidia.com>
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
Date: Wed, 16 Dec 2026 08:58:54 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5: Add controller number for SF and ECVF phys..."): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215085734.8350=
83-1-tariqt@nvidia.com
