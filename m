Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775848;
	b=LhJgZ1aNUYw/bT4R145MFKqfvgS2CdfB+3bMsC9udnTmBJ2TL72bA0kTf7Zkz8TUj/Kr
	 fsAnR3v85hRBd/y9jVtMIOhi6zpHpPnP2EixLdVABkjzUl449qlapqGjvx+/kjfqM+8Ca
	 Fl27C8NAIZq07p4xa2d9pNCF0fBQ4xRYkIYoHiUb3kCetImBwmbPafeel0sctsYV+tN+n
	 FNkJNGa58J3Luw1OZkmLYhkG99PgKfH9k/6+SB6WzZbeubDpPes1z85c+ulR32TTesiEU
	 VXwqJP1uXzR8/rL2JuZcKLjWlDD4qMtpAqUJZz+E3PKd2CtgcXdSjFwcgyG0ZFMk8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775848;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kb0GM6hKOcuSfFeall9/RMm+SxgJszC+CZ/TQKXUEJU=;
	b=xOkNAggM4Px5gFPCrqpCX9GDlSdM8uZhVLNBiaZn2E5svlDoAu7D7UX1GFNUkJRG0y+e
	 MJ3kdVFH4re0/FkygwwHKBNt4xJlLICQi6wSsI2hOhNwzeZGxjSgi0VOJ8CXh2yFJGm5y
	 Nt7NGlu/pSX604N9mxcydkENC2xI/lpycKO61CbwUuyicUOyx9kUmzTxwRdWoqHz186ko
	 HkAJXp1ZbnB5WnayQahAmBzGlXU8R+MN+Dv+Up6cZWdF1IZCoFxFnJG6eMJVXkyz1dF41
	 NBZGuHFZ2wA1JRm0YEQBbsN1cQFeF5nQffZf8UJE1wUrGE8vgEjhyysOyfii90Lqlbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d26rgypx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5D9606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d26rgypx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B501F000D9;
	Sun, 20 Dec 2026 14:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775848;
	bh=kb0GM6hKOcuSfFeall9/RMm+SxgJszC+CZ/TQKXUEJU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=d26rgypxU0s6SIN4VPSp3TarWOyDYzJl64zIxbIzzehARImdf66sTmKGRUZc311NF
	 pYozpYqfdV/zrov6KECEUO8SxNuvOcZEO+BX223KFa8J+p8bbyUDwnpqDcVOBkzx7e
	 UShPvhTzicgQH9l0inqcgvx8+a4p0rdvnhfEQfN9zXaqx5vJPEn4+XVRNdLehcW/pj
	 a1xVJntB3uImRwCENw2zyibqE2wkbkcPsRJHX0SAXAjCfrk/lXq1ZiY381ptuWaK/p
	 eGI8doim32rSNGRQYV4QSQSgfDd6jm8OSa+v6Ta0mIZGoe5gzhreSO6U+k7NrC3K9p
	 rXIYrgO+25geQ==
From: Leon Romanovsky <leon@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>, 
 Kalesh AP <kalesh-anakkur.purayil@broadcom.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Sasha Levin <sashal@kernel.org>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261219114343.1551469-1-sashal@kernel.org>
References: <20261219114343.1551469-1-sashal@kernel.org>
Subject: Re: [PATCH rdma-next v2] RDMA/bnxt_re: Don't sleep in the UD QP
 stall workaround
Message-Id: <179777584379.82004.16091873704619473930.b4-ty@b4>
Date: Sun, 20 Dec 2026 16:10:43 +0200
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


On Sat, 19 Dec 2026 06:43:43 -0500, Sasha Levin wrote:
> bnxt_re_post_send() runs bnxt_ud_qp_hw_stall_workaround() with
> qp->sq_lock held and IRQs disabled. On pre-P5 chips, when the WQE count
> of a UD or GSI QP reaches 0x400000, the workaround calls
> bnxt_re_modify_qp(), which can sleep in down() and while waiting for
> the firmware response. Callers can be atomic as well: ib_send_mad()
> holds its own spinlock around ib_post_send().
> 
> [...]

Applied, thanks!

[1/1] RDMA/bnxt_re: Don't sleep in the UD QP stall workaround
      https://git.kernel.org/rdma/rdma/c/b5b2dd5ed644b7

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

