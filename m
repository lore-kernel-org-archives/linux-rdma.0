Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152292;
	b=0kH6XDAt427lH0RDCusdsmEgFQU28iKjKL5ag0E834jZg/xvrPCkLtpPYuc5MQLQFH9y
	 K1MXrPCCnkW0VoDFS9JHYUDnElhysQgN3snXZzWLewGBrK39YzjOTCgYiX0PNdTCwjCLh
	 4VM4bUwdtppGxZIN8vtvzU6J9bxBL/oMyJIoCpE2qQ6mbvmhkWm0560dX95iTWOxrjI6u
	 oEJlY2KP+K8M2GT/TmrVckugTJI+AIZWP/rKSi+UsDQKvTHvQDX2ILryHQna9zNsSB/8C
	 I+RsGq/fvZhx7czQljDT/hmwfXBY2q02bLUHn/Dog0zoKSpLrwlgE1Vn2wVW0aAla9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152292;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VxeZZiOPKQvFuj8AX/wMuuI7QggmpSH1T+Cdx/Pkedo=;
	b=jrPvZIjRsmmYU9uTea/OVQ/ntDAYgKUmnKNDi2QK8HS4Y31lWGBHQhnvPJ7/YUgoQAx4
	 1GQmO/gXtbiXErw9HrehphfulkAvJy+gnHdSqkea+UFIDLe6B/FVGATL0jSnPvzWJatjN
	 UMX9dBLpiwCgclbqGLrIJq7sIttdk/oWFZ26gmazrEpX5D6w0PWijfWRo3drEjfEdI6cD
	 hTwVxyeQDREJ7vTn4b/0KU4MYWI3akkv9yMkGVppLsb7kIxjGLEQNrDy0bgjccYhoxYRT
	 U8Oj/fZcpNXc4JkgYYVPJYCyLiVwzJJUZsc6AdnnXEOUqrPxA0mwQfqZMxh95ZfCAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1IcLsTE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D606A606A325;
	Tue,  1 Dec 2026 19:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1IcLsTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A24B1F00897;
	Tue,  1 Dec 2026 19:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152292;
	bh=VxeZZiOPKQvFuj8AX/wMuuI7QggmpSH1T+Cdx/Pkedo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=D1IcLsTEIB42OqD8OyLu/rcCfe5oqB8ET6AHLYVcYR5jiT4htFiMMOj2Aaut4YgfZ
	 NFPOrJFgL6PfU6nWnSvW+pY8qhNEerbo2jF+3sHqwqJ7n9tAz7vxAbwvP0RxtAkqBi
	 YQhdxAbOBUBoH1rrGBZtr/NCw1HZ1zjUNvrbFLJ2H4iCcrxA8ADAawR5aNvuTROrO+
	 r4UzBeVmWNJCo45EkjSHvHl0ARwcDu6h0PMrwdKgPgdE8YAR+LURdXB09BKvIqO43+
	 UV9syM8gOH9FTpLieDJWb0ce0rCAuV9FvfR0G6sEOGI78L8NIhL0VP7CONOpf+45sU
	 4v6yZhxY787kg==
From: Leon Romanovsky <leon@kernel.org>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128140838.58976-1-bugs@stellman-greene.com>
References: <20261128140838.58976-1-bugs@stellman-greene.com>
Subject: Re: [PATCH rdma-rc] RDMA/siw: Reject an MPA reply too short for
 the IRD/ORD block
Message-Id: <179615228902.442966.6043810302184476330.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:11:29 +0200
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


On Sat, 28 Nov 2026 09:08:38 -0500, Andrew Stellman wrote:
> When a siw initiator uses enhanced connection setup (MPA v2),
> siw_proc_mpareply() reads the IRD/ORD block from the reply's private
> data without checking that the responder sent one. The responder
> chooses the PD_Length of its reply.
> 
> With a PD_Length of 0 there is no private data buffer and siw
> dereferences NULL:
> 
> [...]

Applied, thanks!

[1/1] RDMA/siw: Reject an MPA reply too short for the IRD/ORD block
      https://git.kernel.org/rdma/rdma/c/d0249cf2185a0c

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

