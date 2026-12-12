Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078746;
	b=P0GcY6v1Ud98HX5WTwoU2UoF3Z+yNeSsJI0dwhBEBZlLi4dUNEvEZSTxImdWXc3KpVrV
	 aeN7ITkKXo8PGNgRn2Gn5HYbOCxuPGAlWDbgQ4g4CSZ+v33JHH7aE3sYNWruCn8ableb7
	 hjaRTsNIEHooQXkuhcQkdIHB2eq5kaGjyi2uWEu3i9NRPdGUfSf7eCP46S5UzGoHNZzAN
	 2pPCeTOOxnTA62Mih6QcqncPJylwmr2J33XpPLWxXqDBJjLGV/LEhxyIB4JCR2B2qPdNI
	 3O53aV7UpQlmjKpToheC/klwHLgY/+vFdV0LXcEYNQQhYhgRk/1dfi73DTbaNNRK0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hP/3S1igItR1VHeC370ts/cSEpjOQvx3+x+9JeVp7Eo=;
	b=Vit+KWhSffp9lBNJtqyaJ52/5WbEQblVEU/yGDC8yXIqK3Z61AEIme9AhylIiQTQ+LQ9
	 J1XOsds6Byg7xYiktlQIGfBmxQKnVZki991WwW/Kn8aVR5pl20vOuBgqYrhy/3PHD8fdK
	 PegaZl9WCThli6gspdwkrE0man9lUXdWnvXHG6u0bb+Y2Se9vltDI2u4H5YCxlKJLeOby
	 tDjahh7E9/UKFSkCQseggRxXwYIOa4/1+c/uzd4YyKjsjnLbrKys2+GGZVe03iDCcTMNx
	 1Wu0mIoPHIUHqdMCbxnbDOMw78Tzf59mVwi9Q/lqCBM2cfJjfRB+seJX0RzImmsr5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTiDS7Ha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD79606A31A;
	Sat, 12 Dec 2026 12:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTiDS7Ha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D051F00936;
	Sat, 12 Dec 2026 12:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078746;
	bh=hP/3S1igItR1VHeC370ts/cSEpjOQvx3+x+9JeVp7Eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YTiDS7Ha4GsLRxMj2jGb9Sum1BFGoagZaFBhI0bvM+ERhr3B8C1CTmEYwDN364mrF
	 0VgT6KqWDfv6wP+tIs7j36SWUD6LTY3LYZzcTht4Bx7j29U8ftalxEKBi+taKxLXuv
	 lmfKqPxVFMnqsWUFNjbqkm+EP1GAjXXLZnR++5gcsgkqBFwz9TzRI3RFb4Peb4C3OJ
	 81VnVGQ5UlYJccgWPQHrwFG/lUecZiLAaOHwahHh/qJM12x5Jc4aciUrEoYMLOWxKC
	 QrPxWn1NYMXckhcqB6K8zhQunlMeRPbVyYM5LmrAJG701y1T0PvLrgvcHxbETIaPY9
	 P2DLw0pvzJxhQ==
Message-ID: <sashiko-outbox-265537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: kill the SMC-D receive tasklet when
 terminating a link group
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211123156.43047-2-mjambigi@linux.ibm.com>
References: <20261211123156.43047-2-mjambigi@linux.ibm.com>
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
Date: Sat, 12 Dec 2026 12:32:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/smc: Fixes trailer cites 61f434b0280e instead of
  5421ec281df9
--

commit fc27867e53c6e95aa1e0b205c02ebdf85e117c27
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

> net/smc: kill the SMC-D receive tasklet when terminating a link group
>
> smc_conn_kill() waits for the SMC-D receive tasklet with
> tasklet_unlock_wait() when a link group is terminated immediately, for
> example when an ISM device is removed. That only waits for a running
> tasklet and leaves a scheduled one pending. The connection is then
> unregistered, which clears alert_token_local, so the later
> smc_conn_free() on socket release skips tasklet_kill(). If the pending
> tasklet runs after the socket has been released, it reads conn->killed
> from freed memory.
>
> Use tasklet_kill() for the immediate termination as well. It runs in
> process context under the socket lock, and a tasklet that has not
> started yet returns immediately because conn->killed is already set. The
> soft flag selected only between the two tasklet calls, so drop it.
>
> Found by manual code inspection, not from a reported crash. The race was
> not reproduced at runtime and no selftest covers it.
>
> Fixes: 61f434b0280e ("net/smc: Resolve the race between link group access=
 and termination")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

[Severity: Low]
Should the Fixes: tag point to 5421ec281df9 ("net/smc: abnormal termination
of SMCD link groups") instead?

Commit 5421ec281df9 ("net/smc: abnormal termination of SMCD link groups")
added tasklet_unlock_wait() in smc_conn_kill() while clearing conn->lgr in
smc_lgr_unregister_conn(), so smc_conn_free() already returned early and
skipped tasklet_kill().

Commit 61f434b0280e ("net/smc: Resolve the race between link group access
and termination") only changed that early-exit check from !lgr to
!conn->alert_token_local.  With Cc: stable@vger.kernel.org, citing the
later commit can prevent automated backporting to older LTS trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123156.4304=
7-2-mjambigi@linux.ibm.com?part=3D1
