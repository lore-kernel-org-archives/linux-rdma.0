Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152464;
	b=b2xiRa6dHJigVtkxCxNkj8wJyPOW3r7zTAkKPrjpplpqsQccxnR41TdrqZYNX3Lhz3un
	 ed9gRfhvdzfDvwZ6mWD161OTPrCzD3dFdJhpvg4OqXQ5B8hyroGSm/Xn9vw5cRCo7qJnL
	 p8VhlqDoQ+gOxkeCsXxH0FqAKQuZvWMNV8gk5XkKF/4f5l6wx0EeGEQgwYb2Jqur8oBCh
	 +GlEdL9Yoer2kl7XO6SSJNtY9aYm/jJZP6IxlBrxCXGsuFaJE4rX4+F88pbW9fvJbzin6
	 ClpwES4ezCd/ULIm6jlVUPhtb1zTQxT5CJ7YM+LRhi/8YccRymrDV5C/4sYCsUI6GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152464;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=K57kBcbCZIvJ4ECmUhAoySOqeW9dY4/7A2VUXzag3SU=;
	b=rwdpv853WhgmxzeypFFj2Zgw7gmej2VVLv7kFA/GoIcgjdzryLrS3prB9CFP9QlzfTbk
	 NihgypHX5bdsbHBkvmY7kxbOCMc01nXfSnHR4fJVChVfsMRxeRAR6HdtsbvTyePijnYFg
	 qo9l+7Km5hHm15US+zH1blBebOjiL+19+lQ+Kkp9YJwGG/t+ozmS42IUuPsnBtdnyPJuN
	 uyZ6fxQ3gbjYVdqH5PfBgfW11yC95jxCbrzYQyyGZ7FGREjc2PeEa5cr4wzSUjCwoL7+3
	 WYc/jY1vvlusf1PNy+ZqfjMahrJEoncKd3fKnAvTH/lM8rwfKcsDjNwBGFKFzAodjfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ax7Fq7xv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54A0606A32C;
	Tue,  1 Dec 2026 19:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ax7Fq7xv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD121F00898;
	Tue,  1 Dec 2026 19:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152463;
	bh=K57kBcbCZIvJ4ECmUhAoySOqeW9dY4/7A2VUXzag3SU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Ax7Fq7xvWtR/lXeIj24mMKXR2jQQsyS4xpIW36eoIvZ1Jb2xbERWSaoicQtYMdiha
	 vjKFjNdrpfHsqgBbSOKWRBR7+XwAuJsIAWuOPqqFlv8j7EMq1dJZSiDus+XSzqo7KK
	 HxL4wYWij6GNmhXrsCAlVWKxzOiX1NTmcVI2xWCzQ5viOzssRIRoA3Sil8pVsEdJDE
	 6QWJ8UAOQI0O//KpJgu+3QDunn9TQqg+mpljX6n6cYtvgAGdchAJHluhazu+kvpLPN
	 2XSF4Ny3+I0A9ci+QZYZriONqe7gRVjPHrimRjsbp566pTlIJp3IOLwMjRnX9rC5cB
	 ZGVI/kgkW1UHQ==
From: Leon Romanovsky <leon@kernel.org>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128202452.45307-1-bugs@stellman-greene.com>
References: <20261128202452.45307-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v2 rdma-rc] RDMA/siw: Fix NULL dereference when
 disconnect races the RTR callback
Message-Id: <179615245989.444380.168056766109941395.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:14:19 +0200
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


On Sat, 28 Nov 2026 15:24:52 -0500, Andrew Stellman wrote:
> siw_rtr_data_ready() releases sk_callback_lock and then calls
> siw_qp_socket_assoc(), which reads cep->sock->sk before it takes the
> write lock. A concurrent disconnect can disassociate the socket and
> clear cep->sock in that gap.
> 
> In QEMU (arm64) on mainline as of 2026-11-28 with KASAN, a test server
> accepted an MPA v2 connection that waits for the peer's RTR frame. The
> server calls rdma_disconnect() when it gets the ESTABLISHED event. The
> peer sent an incomplete RTR header. With a test-only one second delay
> added after the callback unlock, this oopsed:
> 
> [...]

Applied, thanks!

[1/1] RDMA/siw: Fix NULL dereference when disconnect races the RTR callback
      https://git.kernel.org/rdma/rdma/c/068e263fb4aeaa

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

