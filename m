Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220586;
	b=X1GGmYBVMAjQaPamDPkaFlO7mDz7gkfl2+PXh0ah/jfUzp4el2GVgJAHRL4Vt51o0Vsp
	 J6k/wW0cGpSOymNog28oK1MJrdUv13V+IYO+veksFqJIORQYOX/mZRWZBkB/c0pdRxEgC
	 Ta7rRgG0xaRGztkeRw8NP/lol19nh3Fa3fQAGsb8UsK6eVnFp5P2gOJuFTHqEnjP9RCPI
	 LJaMuF7Doijrk19kfyK/V3Icc8KNWH0UHdfIH4sAq1NZvYETOl5i01Y7a7zKDzZvotJC7
	 4fIFb4qZpbo+KcrJPHdwdZ5SSfOg8QDM81N06gVpoxWKCIveQReVgU1wAhTLOzoPwhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220586;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=EN85NP5IMBQI66n37AT8AHGB1vWJOfxcvAaH64JrhUg=;
	b=qkW3NDp8Pu3u4ezU3ec3mAycQ+d+9NL0hXzzELj3aYRLpKGoRixzENkxOtJLL3lpQmk9
	 kkvR/xCIMrgnEXdw9+ERYxYcCmr/kR7M9WUMdmJ/4nr0sjVNYyoVfxrvlbUxaiv5nPk0L
	 +0ahFn8nfi0PkkNB1/1C3iTnctCs6JkiWfSCwgxcH4Vt5ngsBA3ritS8R1ZOKdMZ4ZfDE
	 Ki6NZu+p9Nh7VUeKhkMkg6K9kZkqueXr5BTGnjk7YYQZxbYkgznvNUNjYkQJbu2iUgmYj
	 TXUJY/p8ZN9xkiQpj8uR3E0FtZx5cor5k06KLDFxX/CibklF5htY9T6VaPC9302Flig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zzljbvms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139EF606A327
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 14:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zzljbvms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBEE1F00893;
	Wed,  2 Dec 2026 14:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220585;
	bh=EN85NP5IMBQI66n37AT8AHGB1vWJOfxcvAaH64JrhUg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZzljbvmsbpaqcoGGMQJJIHYUvt8sZSXlD5P+nTCIa/cFF+BqM+f7YF1wbPa0sbY1T
	 exOQdFtKUlxmJK9uJd+kn7maLX5BzFA6jc1ISZwbn2aMjuED7gMj3iO2xKbYW2IJxU
	 056AvGaqEW7eku4D5xyEr9FnBz2mnUZNNniDQK6CjiefFpRgG9etJ1DJmTuUuV9TnH
	 Sh2GmURnx2JQ1QWXikm4TlitwpHhgctuz6uBzMdeStraIKUGM2EKKEnELEt5bQcK/M
	 thH2dtS5F8Bh8sY5v8XT4n8rft8zP8mD6AjkKTccStFy8TjYUkJdciEfwX4FKcK/uV
	 7pV7C2F04CXGw==
From: Leon Romanovsky <leon@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Abhijit Gangurde <abhijit.gangurde@amd.com>, 
 Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andrew Boyer <andrew.boyer@amd.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261201093543.6922-2-fourier.thomas@gmail.com>
References: <20261201093543.6922-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH] RDMA/ionic: unmap query QP buffers with their mapped
 size
Message-Id: <179622058221.680265.11034195189265786352.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:09:42 +0200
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


On Tue, 01 Dec 2026 10:35:41 +0100, Thomas Fourier wrote:
> ionic_query_qp_cmd() maps query_sqbuf and query_rqbuf with PAGE_SIZE but
> unmaps them with sizeof(*query_sqbuf) and sizeof(*query_rqbuf). This may
> lead to leaving part of the buffer mapped.
> 
> Unmap both buffers with PAGE_SIZE.
> 
> 
> [...]

Applied, thanks!

[1/1] RDMA/ionic: unmap query QP buffers with their mapped size
      https://git.kernel.org/rdma/rdma/c/dbdfbc3279f441

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

