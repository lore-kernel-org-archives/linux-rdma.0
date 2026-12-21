Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847107;
	b=vvJAJx+v/wfLAtW3RlvlHD5YyF0SrIHl2Se9WCofUOyr8PfdA3GVGxEW3X2cc65c8yU3
	 9BZEkEjPRg7jGoXv9lTIYBmXiQ+94CUNl5zjwQRi3eWDQwqsP4P/r5DTX1V2P29AEWuf2
	 IKG1pyijwF30DQz7+K2O1dQGuKc6dHUVuntVMPx2v/NcTdAYh7qPq6nETsrZ6C20IfRUM
	 d4T37VAWsAm8uxeEBBZLmT1N3dN7sgKWOaWT7SDW3e+AebGi5Nt3eYGJ2juZrX0EyZUi/
	 d9Zka3q7RLKKrG8RbMK82eQLvYl7fB1EZRlV9g2Fi/rZxQ8xj3cong4amweVd0W61Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xX/jnr9afMbobRCs9JUwMxL+edGsftdcJEYh/xQcQUA=;
	b=qEWMLGnXW2HHVf6pobwIuU0DpVVW3s3Wm4qnbkLQxib77yOUKOKQ9trTe4/DSzHumk4q
	 Qln9pVHbScDNPG0enj4bGkK2p3BAiQ1JUa0vXCBlskAuw49Splua48YzLtgudhx8ZLcdA
	 +MOnkCleLgLixsbXHP2v7dZxxQT0VJ4sDTQoj8kVeH6uG7IN/o/ceFEZPWKEXOAaYTQ1z
	 gNEosDB165ehHmyUY1kbHW4WFhi83aRzcJW7zdkCQdhfk1/XDvhTVdtOafOUOqgKySFPR
	 pgb+2Z0qbkX8xM4JF4a7cMI5XOjykPuhnYe76A8Xf1Jh9c8sStOUj73IhdK2UscvImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZQ29Iax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C35606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 09:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZQ29Iax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F171F000D9;
	Mon, 21 Dec 2026 09:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847106;
	bh=xX/jnr9afMbobRCs9JUwMxL+edGsftdcJEYh/xQcQUA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WZQ29IaxJGf2WIrVNj2wy6O8CSbGUosb5XE/vb2VXu1hyOxBvvmbvJ/Xr56W/GgZb
	 dxDTCDjTjE8QeodbutClbj4tSoUIKGqFVgI++l51vF3mM+FH84h+sha3ohDAyGZKrF
	 bkK26GyuPW11VEYM5N/c3X0sBz2nxNakvtQQxjgJ7cBCVqmo+Y6XSRYecqw9f1heHz
	 PxE3gkwL2h9Gm4CKZH76bzRq3R84NLbH+1r5P41Uf9tweWh1JuQ8GRkEDuAsztqlLW
	 /txazt4h/m1TyAHzowW4T7QAr7pcsee4URZdhLe9yheqyn+oTB7P6KYrDxJWo8sF5z
	 +vdU8lidW496Q==
Message-ID: <sashiko-outbox-281391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix some feature inconsistencies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221094359.3187621-1-tariqt@nvidia.com>
References: <20261221094359.3187621-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 09:58:26 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221094359.3187=
621-1-tariqt@nvidia.com
