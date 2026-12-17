Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501770;
	b=1/Nw/Dae3BgR9KMeCsBqPXR5BMFPriV/EcISjLn64GG2h40yrtecI9p+k89zkbLdlewr
	 7r2LVnVCg+6Bmf3LhAHw0+SgOciPUq4Y5yMzIqdgmvuEWRQXJHqBErPdWYxGjBe5EmUnY
	 p8/OSXlrqkC2LPRAoe2k0AGD6gXb8fEYsNoYJK+Lkakf4jKSrbfs4lP8gwbCl6f8hDxDH
	 4rJdBb74hkAnWtVin4ukKRcdSBrVltQsyJdmaCA+BmXcwDjlrhaKE/YHaitBXrJeHYNUR
	 8WGlxltBX0QpJeLZy4ERhGcj2XZTcorC1yh+Ltg/WZ9CbOsjLC9V0NHGYTPvJ2Q5F9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501770;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5rwcqQlIUDZ+cVQCTFajyL1Qq3Zg4j+zEk+rlo7PHTE=;
	b=1ydWqxVyuxL5j9jBR5esterKKRvdsRc5PLV4lE4oUTbQa08VTY814qIsRDTPoioOTHhT
	 oYyFMTbTdn8pANHOn/figWdfLTpAN23gfV3cyEd5dWyO9Npz+ZP9Yx1vdOAIPr6ONaxS/
	 NLdGlTq6c+hV9toaeM+ZDk2rLbzjspzIleWOFNn4XnhXR/fU+JdQ5giDEK/xuoL8yISVg
	 /4NWlf4ZV8bnvHb5BVuW3jXserchtr0PGEqaE7cqKYx4NLQZVkNy0Z87oGPkjFY1r+pfz
	 UYqLdMW61Q9Ft+O/cKkScTLnxSDJtGoOHJ2d5npVW9ZcyY+vJkPv3NubeQNd8Go+yJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKb2OHHG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F78606A336
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 10:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKb2OHHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067511F00936;
	Thu, 17 Dec 2026 10:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501770;
	bh=5rwcqQlIUDZ+cVQCTFajyL1Qq3Zg4j+zEk+rlo7PHTE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nKb2OHHG0anEIU05GsCAHJdr6podWx/1Hbd0OYew/YBK2y6ddpVEboMqhS//AdAEM
	 Zz4QlSaDQfI3po5F4gjWwzMCuvLAUHXNTU5vK5x6YBqjp5UUYuv0EB9cm3CHMTASdF
	 HUfOVXuKam9eJUX73MHLWCIXh98180AZL5W7yTdmO0Z0GGJLqp2A5yz7UpqV6BZrvE
	 WannATQ6N3KOXrNoIoAGzk5M34Pw+Hzu5XKydWo+NnLyUM9ZR3gqB50u+fYTEac8VT
	 Xijv2KooHn/VVuOSZVuZNwBJH9MAeVZ8D47XiOvydYHZKnoCnX0Gab9uq3ROFUzMRJ
	 L8daXK8x7m3QQ==
From: Leon Romanovsky <leon@kernel.org>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Zhenwen Liang <zhenwenliang@google.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208173435.1606638-1-zhenwenliang@google.com>
References: <20261208173435.1606638-1-zhenwenliang@google.com>
Subject: Re: [PATCH] RDMA/siw: Order the RQE flags load before reading the
 RQE
Message-Id: <179750176741.623234.4778776000613562966.b4-ty@b4>
Date: Thu, 17 Dec 2026 12:02:47 +0200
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


On Tue, 08 Dec 2026 17:34:35 +0000, Zhenwen Liang wrote:
> siw_post_receive() fills a receive queue entry, issues smp_wmb() and
> sets rqe->flags to SIW_WQE_VALID, but siw_rqe_get() checks the flags
> with a plain load that does not order its later loads of the entry.
> On arm64 and POWER it can then accept a newly posted entry but use the
> old entry's SGEs: the SEND data lands in a buffer the consumer already
> got back, and the new receive completes with its buffer not fully
> written. Use smp_load_acquire() for the flags.
> 
> [...]

Applied, thanks!

[1/1] RDMA/siw: Order the RQE flags load before reading the RQE
      https://git.kernel.org/rdma/rdma/c/396188940f9f8c

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

