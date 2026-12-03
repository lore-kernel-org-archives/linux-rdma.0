Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299728;
	b=ovrMK3QSZ+pS2jUAsZl2Q8FmfzPOe27/y2It/1y4EcN1krlpWN3cNIEoM5zFZYBmR5kh
	 Jk49CaZacuaFUe0abHNBoPtRAcHNIzTwZSCYJ2NCkXM9fWdC2aWluKqtFD52zY4RCRyHc
	 Ws5+71G9m0YZnj5rX1ap0HLFiXTMV8QfaboYhlG+yVwMjP0dyFq3kG6aa6fv9JcLq5+/1
	 3lw6ai5og6HGtNZguOuggyHAS12MgvGLsx/KQ1IDIiIX7JOfBGRYJd9D2dZH/NVz3eqsb
	 Y+QQMDtSagfXY9WnZhqYE722p95DtuWXjhOwtnrv2B0waFuP+ykTcf+NMdgjxhGsEzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299728;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=i5FJZSgWsJ/xdk//2s+tax0kAVmIBXxwIsUDbh97BHA=;
	b=npXD39aRTkWVlNCq9/y6iMynfsxd5ldYZk48BjHO+LO5uULnC6lIg4uF67g9ah2J8gEy
	 19m0NC8Du1KGocyGItG82S9S2bCr9xN1l4dEUeYjWMpPlS2wUm2CcxobHom4acgKSiCMh
	 dLb5HvbgpwrKlMiiXX8/iqXkV4/AfFfeScL//lJHPQhNQg0ydsOoznFS2V7ZES/9uYGh7
	 FtbN5f4x+hyH4hP5WQRwVOJRrV2Nw6V2+KHiMCFsZcAajvwnJsOraYO9gW8JAdl4WygO+
	 odh67TM+KMzDuPCoinPWVpbdM/B4b4O4VnGC+aTmpkqEjFCV9gzsKSiWaXMkpqIqFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNWM1V89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499AD606A322;
	Thu,  3 Dec 2026 12:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNWM1V89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5661F0089A;
	Thu,  3 Dec 2026 12:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299728;
	bh=i5FJZSgWsJ/xdk//2s+tax0kAVmIBXxwIsUDbh97BHA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZNWM1V899CKhG6TJ80cT72jztrXTAxbwhD3U2qPEUVZ0ngqhHWPS6qZ1R10J2XwWc
	 6tH3u7IDKQ2y7UkVNDf4upYne9BHg/y46f1zygkBG6BWKFYoqn4YW0UJJy4EK4SfKl
	 eZteX1uep2bt3yV/a6wCgbyob4H24OWksFFxJ6rqpe8LAfUYYire8CV0g1lR48eUtr
	 /usiLU3OBpYq1d/eFIXIPCvuo5wRvxy0Xj0wwpOr/it+O1B/E4vwlzrnnqKitwgGGt
	 mXo1ZkDu8iGmtUz3MTNAM7Vq54Yl5iZc+OLdwjvm+ZiUyrPWtCJwAkGDwnIW0SIKQW
	 YmmNyatKQntGw==
From: Leon Romanovsky <leon@kernel.org>
To: Nelson Escobar <neescoba@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Ziheng Wei <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261202110328.1641413-1-zihengw03@163.com>
References: <20261202110328.1641413-1-zihengw03@163.com>
Subject: Re: [PATCH] RDMA/usnic: drop redundant kobject_get() in
 usnic_ib_sysfs_register_usdev()
Message-Id: <179629972492.973483.2751279671294796194.b4-ty@b4>
Date: Thu, 03 Dec 2026 14:08:44 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Wed, 02 Dec 2026 19:03:28 +0800, Ziheng Wei wrote:
> usnic_ib_sysfs_register_usdev() takes an explicit reference on
> &us_ibdev->ib_dev.dev.kobj before calling kobject_create_and_add("qpn",
> &us_ibdev->ib_dev.dev.kobj). However, kobject_create_and_add() already
> takes a reference on the parent kobject (and releases it when qpn_kobj is
> cleaned up), while usnic_ib_sysfs_unregister_usdev() only calls
> kobject_put(us_ibdev->qpn_kobj). The extra reference on
> &us_ibdev->ib_dev.dev.kobj is therefore leaked on every successful
> registration, preventing ib_dev release on unregister.
> 
> [...]

Applied, thanks!

[1/1] RDMA/usnic: drop redundant kobject_get() in usnic_ib_sysfs_register_usdev()
      https://git.kernel.org/rdma/rdma/c/3bd41caf564c58

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

