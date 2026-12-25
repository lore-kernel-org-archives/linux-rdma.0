Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227988;
	b=lmmxO7EMzP6q6ySMxuCMRr/hwGHcCIMrtWHtdEQ2ozZlmW+NB/BJvnO0YdvDKuR+4qWA
	 W2f85OlytAOHlJykiICj+k6TQna34wNXZpZe8lI63Zn3FbGLUElt3dVHCxFlEqq9abiF8
	 Mm62mYEFUz4lU0YF38BxAhPxf4HBsqjfq3uivppnOyqNfNo/oexEGVSHZuJIh9cRwbDFb
	 tJ8FdX/B20nyPjbZimv++CekSW6xjFoeBzzrbA4w/ZifdsujEiftd8WSlPB8HcxJw5Vl3
	 tlnPvfYVK3nEBD0CfcRV63SI6u0FTQv5IJrA3r0b77SYl22WF1TheEBzgODQM/CBk9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BzS/zsb3yeV0bOwKjICxXtlOAJcBjsUvsEykndoGLMk=;
	b=pu6Kk7fbcHhQu4SoTSzdoTIf2FSawgKgRbc9QNt7EKDCJKF0y0CFlU6cw0xcRAJeT3wj
	 oyrfrX8TQYj/xBWkqoYdq7KRAi+CdTgRABQ79ezC028pTHvJemJDg0vlFYsx+A+PZuzTb
	 YJgNMFMnIu1jiRv71sG0zMb0/5/5pbAvTEZGmyp6pX2ivODRjuGIAMmQE+PFgiv8L9Wpo
	 yCTj7Gin6ClSHmBIuW2/PJNoEFf54QyJJLUr1dJdbP/yy1LypZGrSikn9w0ZSenlST74s
	 /7FEjhX7sNVB3xI6Y2ToobokgdTBtqp0lEwxAeuLUN/+X+6VqtOVMP6KwQxPiZ9QwRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWHOTugp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5FA606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWHOTugp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14091F000DA;
	Fri, 25 Dec 2026 19:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798227987;
	bh=BzS/zsb3yeV0bOwKjICxXtlOAJcBjsUvsEykndoGLMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWHOTugpTwQyllcKgNulDbfwqu2dZaFpn1X0Wsps7rsGtd5x/YMYf3B8/L41M02FD
	 Zo4lCjb7Pl37nO5nVeBteDGpi32mFW2zV3Xg59E3R5x95JTYPHUP13b4KRLf6s1bkN
	 gDxTlzAsyf82wuQ/Yp90aUymG9Pea7mqy39HMapwtAI5A2Z2atbqNChgDDLF2/Iltm
	 ONJzxkgSfP7OE55o3mFhB3VOsQl5gjnTfvaOfTnVkEXxBsxBxx16XZyTZhpSmo/RhF
	 lLi0YrkRHEl8y+HaJCGWbv9RIfkPjLECGuvJnGLMYGk8oRZ+I9S7GO6YqChang4jKH
	 ScnZuej68YqiQ==
Message-ID: <sashiko-outbox-288405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: Translate ODP IOVAs to user
 addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261225193344.98893-1-evanfengff@gmail.com>
References: <20261225193344.98893-1-evanfengff@gmail.com>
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
Date: Fri, 25 Dec 2026 19:46:27 +0000

> From: Yifan Feng <yifan.feng@bytedance.com>
>=20
> An ODP MR can use an IOVA base different from its user address.
> RXE indexes the ODP page array and faults using the IOVA. With a
> shifted base, RDMA READ returns another page and WRITE modifies it;
> a zero-based MR fails remote access.
>=20
> Translate IOVAs to user addresses for ODP faults, copies, atomics,
> flushes and prefetches. The prefetch paths take the IOVA and the
> length from userspace, so check them with mr_check_range() before
> translating, as mlx5's pagefault_mr() bounds io_virt and bcnt
> against ibmr.iova and ib_umem_end().
>=20
> Fixes: 2fae67ab63db ("RDMA/rxe: Add support for Send/Recv/Write/Read with=
 ODP")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225193344.9889=
3-1-evanfengff@gmail.com?part=3D1
