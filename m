Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012686;
	b=nVzvv3/KtgQKxUL1EXRMvduShpg2oO0plZzliIODMvLrb+qZR1SMDUpnOXWJItcSL7YA
	 e4y7VYtItVXCEsKCmHkPhUx+8e/ZbdHV8xDJy/5zOtFeXBHEUfZYqZ7UWVVo/5be1cNw6
	 kXgwoZLNZynmgMHa5MbuWS6P3Br7tALNX53JubprJQ4r61kytzV6SnBRVWmotdQzGtLrj
	 r07vAcYdGw8MQeKtZBUjCVrAkI8HMEqAxULk+mh+gFvwlXi9REQRARi7yDNjFmyfNMF0h
	 hVo6z/h8tPWVsG2sn1bgir2LxhOHXzdHTSWceeGY9yB2IBcO+eIZOS4U9UCKjLB4fdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012686;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4EIONLEAuyrgssieGeAwyppX9fDeKGyXeMYw9BucIF4=;
	b=zyGxDywBMQA1aHYMs3C8fqao8PZJj4TC4v8ynBxx6uuBIsose60n3cuY3WJ5c/8efajq
	 6byUR5pDdkZyYqb+u6JWGoZAy6ZgiiqSo/f9Vh7nuRYabPa6mY1/4aCRv/aoTLe0u/XAg
	 G2uCM8W0Q75UG3aa818kHowHY/Di6XMjhuQwU8fLmvqxcSO3DQiTDd19B1gRuU3HAu4Cn
	 Aake9CYEoGMLnbQAkoM8tfeP/2yDZYGLq+0GDoMT2Nl42zjLAdISkjVpxvT28nVoShSNU
	 kZ6zdDUE0o508NARb5/tuOSm/pY9uBiGxxstOiAPMMJbBcLV6f5+pAeRhCA+6ebvM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmdT11we;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59701606A333;
	Wed, 23 Dec 2026 07:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmdT11we
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8131F000DA;
	Wed, 23 Dec 2026 07:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012686;
	bh=4EIONLEAuyrgssieGeAwyppX9fDeKGyXeMYw9BucIF4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FmdT11wesVdlMJKoJwbH4uI/ssIHBMNvpHgBnZ5WvVSnX9Bgx1y+WDWlt/ZZ2DnVP
	 C/8XemC2f+H653MDRl+kcwSRYxp3Q4K9VRRbxLlumATolUsY2zR5ghppmS78PmttvF
	 ZX7NzRzwFd1KftqZC3gAMeouwLfmxwwow7+m/vCNPOUwq/4fK0vkrDEmav9/j3hHsD
	 CPJFVjaRHcrVhFnOhAsecph/CzdpzQ/HNY1j23FztIzUR8rIhZ4IWavjhkhs6yK+yk
	 CHrvnAq5MkH9dbdroufWEsFcIOP3AtxBmaxGPMvcTv8XV5DXcpQ+hnsxgs1cY1txn/
	 GNXxdoPF+CS2Q==
Date: Wed, 23 Dec 2026 09:58:01 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success
 without its data
Message-ID: <20261223075801.GA119829@unreal>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221074355.GB15982@unreal>
 <20261221220347.48906-1-evanfengff@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221220347.48906-1-evanfengff@gmail.com>

On Mon, Dec 21, 2026 at 02:03:47PM -0800, Yifan Feng wrote:
> On Mon, 21 Dec 2026 09:43:55 +0200, Leon Romanovsky wrote:
> > I don't see these patches in the ML.
> 
> Sorry about that. The SMTP connection was closed right after the cover
> letter, so the three patches were not delivered. They are sent now, in
> this thread.

Please send new thread.

Thanks

> 
> Thanks,
> Yifan
